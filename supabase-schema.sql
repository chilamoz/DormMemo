-- Run this once in Supabase Dashboard → SQL Editor → New query.
-- Room members share a room code. The code is hashed in the database;
-- the table itself is never directly accessible from the browser.
create schema if not exists extensions;
create extension if not exists pgcrypto with schema extensions;

create table if not exists public.dorm_rooms (
  room_id text primary key check (room_id ~ '^[A-Za-z0-9_-]{1,40}$'),
  passcode_hash bytea not null,
  room_state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.dorm_rooms enable row level security;
revoke all on table public.dorm_rooms from anon, authenticated;

create or replace function public.read_dorm_room(p_room_id text, p_room_code text)
returns jsonb
language plpgsql
security definer
set search_path = public, extensions, pg_temp
as $$
declare
  v_hash bytea;
  v_state jsonb;
  v_exists boolean;
begin
  if p_room_id is null or p_room_id !~ '^[A-Za-z0-9_-]{1,40}$' then
    raise exception 'Invalid room id';
  end if;
  if p_room_code is null or length(p_room_code) < 10 then
    raise exception 'Room code must be at least 10 characters';
  end if;
  v_hash := digest(convert_to(p_room_code, 'UTF8'), 'sha256');
  select room_state into v_state from public.dorm_rooms
    where room_id = p_room_id and passcode_hash = v_hash;
  if found then return v_state; end if;
  select exists(select 1 from public.dorm_rooms where room_id = p_room_id) into v_exists;
  if v_exists then raise exception 'Room code is incorrect'; end if;
  return null;
end;
$$;

create or replace function public.write_dorm_room(p_room_id text, p_room_code text, p_state jsonb)
returns void
language plpgsql
security definer
set search_path = public, extensions, pg_temp
as $$
declare
  v_hash bytea;
  v_saved boolean;
begin
  if p_room_id is null or p_room_id !~ '^[A-Za-z0-9_-]{1,40}$' then
    raise exception 'Invalid room id';
  end if;
  if p_room_code is null or length(p_room_code) < 10 then
    raise exception 'Room code must be at least 10 characters';
  end if;
  if p_state is null or jsonb_typeof(p_state) <> 'object' then
    raise exception 'Room state must be a JSON object';
  end if;
  v_hash := digest(convert_to(p_room_code, 'UTF8'), 'sha256');
  insert into public.dorm_rooms as current_room (room_id, passcode_hash, room_state)
    values (p_room_id, v_hash, p_state)
    on conflict (room_id) do update
      set room_state = excluded.room_state, updated_at = now()
      where current_room.passcode_hash = excluded.passcode_hash
    returning true into v_saved;
  if not coalesce(v_saved, false) then
    raise exception 'Room code is incorrect';
  end if;
end;
$$;

revoke all on function public.read_dorm_room(text, text) from public;
revoke all on function public.write_dorm_room(text, text, jsonb) from public;
grant execute on function public.read_dorm_room(text, text) to anon, authenticated;
grant execute on function public.write_dorm_room(text, text, jsonb) to anon, authenticated;
