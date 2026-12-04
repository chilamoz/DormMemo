# 宿舍共享数据库设置

本项目用 Supabase 保存一份宿舍共享状态。室友打开同一网页并使用同一项目 URL、publishable/anon key、房间代号和共享口令后，会同步成员资料、状态、日历、便签、值日、共同伙伴和回忆照片。网页每 6 秒检查一次更新；新操作会延迟半秒写入。

## 1. 创建 Supabase 项目

在 Supabase Dashboard 创建一个新项目，记下数据库密码并选择离宿舍成员较近的区域。项目创建完成后，在项目的 Connect 对话框复制 Project URL 和 Publishable key；也可以从 Settings → API Keys 获取。浏览器端只填 publishable key 或旧版 anon key，绝不要填 secret/service_role key。

## 2. 创建共享表和安全接口

打开 Supabase Dashboard 的 SQL Editor，创建一条新查询，把本仓库 `supabase-schema.sql` 的完整内容粘进去并运行。脚本会创建宿舍状态表和两个 RPC 接口；数据库表本身不允许浏览器直接读写，接口要求共享口令。

## 3. 在宿舍网页连接

打开网页的齿轮设置，在“室友数据同步”填写：

- Project URL
- Publishable key 或 anon key
- 至少 10 位的共享口令（由室友自己定，并私下告诉同住成员）
- 所有人一致的房间代号，例如 `room-302`

点击“连接 / 同步”。第一个连接的浏览器会把现有宿舍内容写入数据库；其他成员填写相同配置即可看到共享内容。

## 注意

- 不要把 Supabase secret/service_role key 放进网页或发给室友。publishable/anon key 是给浏览器使用的公开 key，访问权限由 SQL 接口和共享口令控制。
- 当前实现用一条 JSON 状态记录保存整间宿舍，适合小规模原型。多人同时修改同一类内容时，较晚写入的状态可能覆盖较早写入；后续可拆成独立数据表来处理并发。
- 图片经过缩小后保存在宿舍状态记录中。大量照片会增加数据库用量；长期使用建议把照片迁到 Supabase Storage。
- 启用共享数据库后，该房间口令需要保密。任何知道 URL、key、房间代号和口令的人都能读写该房间。
