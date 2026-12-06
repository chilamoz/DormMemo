# DormMemo | 像素宿舍状态墙

DormMemo 是一个把宿舍日常放进像素房间的轻量网页。打开页面就能看到房间；点击床位、桌面、墙画、窗户和绿植，即可进入相应内容。无需安装 App。

DormMemo is a lightweight web app that turns dorm life into an interactive pixel-art room. Open the page and click beds, the desk, wall pictures, the window, or the plant to explore. No app installation required.

## 可运行作品 | Live Demo

- 网页 / Live site: [https://chilamoz.github.io/DormMemo/](https://chilamoz.github.io/DormMemo/)
- 代码 / Source: [https://github.com/chilamoz/DormMemo](https://github.com/chilamoz/DormMemo)

## 为谁解决什么问题 | Who It Helps

**中文：** 面向同宿舍室友。宿舍状态、值日、临时提醒和共同回忆分散在聊天记录里，容易被刷走，也不方便异步查看。我们把这些高频小事放到一间可点击的像素宿舍里，让信息轻量、可见，也保留一点共同生活的个性。

**English:** Built for roommates sharing a dorm. Status updates, chores, small reminders, and shared memories often get buried in chat. This app puts these everyday bits in one clickable pixel-art room, making them easy to browse asynchronously while keeping a personal, playful feel.

## 怎么使用 | How to Use

1. 打开上方网页链接。 / Open the live site above.
2. 点击床位查看室友状态与个人介绍。 / Click a bed to view a roommate's status and profile.
3. 点击桌面写便签、回复话题；也可置顶、收藏或附图。 / Click the desk to leave a note, reply, pin, favorite, or add an image.
4. 点击窗户查看轮值打扫；点击墙上的画查看日历或回忆墙。 / Click the window for chores; click wall pictures for the calendar or memory wall.
5. 点击绿植共同照料植物或小猫。选择照顾者后，照料会记入本周记录；植物按连续照料天数成长，小猫会回应喂食和抚摸。连接共享宿舍后，可开启浏览器通知，在网页保持打开时提醒新便签、回复和状态变化。 / Click the plant to care for the plant or cat together. Choose a caregiver to log the action; the plant grows with consecutive care, and the cat reacts to feeding and petting. With shared sync connected, opt in to browser notifications for new notes, replies, and status changes while the site remains open.
6. 共享同步为可选项：在设置中填写同一 Supabase 项目、房间代号和共享口令。体验网页不要求评审者注册 Supabase。 / Shared sync is optional: enter the same Supabase project, room ID, and room passcode in settings. Judges do not need a Supabase account to try the public demo.

## 主要功能 | Features

- 像素宿舍场景与可点击床位 / Clickable pixel dorm and bed hotspots
- 室友个人介绍、在寝状态、今日心情与电量 / Roommate profiles, presence, mood, and energy
- 桌面便签：编辑、删除、回复、置顶、收藏和图片 / Notes with editing, deletion, replies, pinning, favorites, and images
- 轮值打扫、扫地与倒垃圾打勾 / Rotating chores with sweep and trash checklists
- 宿舍日历与回忆墙 / Dorm calendar and memory wall
- 全寝共同养护：照顾者记录、每周次数、植物成长阶段、小猫互动 / Shared care log, weekly counts, plant growth stages, and cat reactions
- 可选浏览器提醒：新便签、回复和状态更新 / Optional browser notifications for new notes, replies, and status changes
- Supabase 房间同步（可选） / Optional Supabase room sync

## AI 协作说明 | AI Collaboration

**中文：** 项目使用 OpenAI Codex 作为 AI 编程协作者，并使用豆包生成宿舍像素场景图。开发者通过自然语言提出宿舍场景、交互方式和功能迭代要求，检查结果并决定产品取舍。开发过程摘要见 [AI 协作日志](AI_COLLABORATION_LOG.md)。日志依据实际协作对话整理；提示词为摘要转述，不冒充逐字记录。模型：Codex（GPT-6）。

**English:** OpenAI Codex was used for coding, and Doubao generated the pixel-art dorm scene image. The maker described the dorm context, interactions, and feature changes in natural language, then reviewed the results and made product decisions. See the [AI Collaboration Log](AI_COLLABORATION_LOG.md). The log summarizes the actual collaboration; prompts are paraphrased rather than presented as verbatim transcripts. Model: Codex (GPT-6).

## 用户反馈与改进 | User Feedback and Changes

以下为两位真实体验者提供的反馈（2026-12-06 收到；实际体验日期未单独提供）。原话保留中文，英文为翻译。

The following feedback came from two real users (received on 2026-12-06; exact test dates were not provided). Original Chinese comments are preserved, with English translations.

| 用户 / User | 真实反馈 / Actual feedback | 对应改进 / Change made |
|---|---|---|
| 用户 1 / User 1 | “这个网页用着很方便，就算不在宿舍也能看到舍友状态，氛围特别温馨，像我们共同的小家。可以一起记录养植物、小猫的点滴，保存宿舍的难忘瞬间。希望能优化一下小猫和植物的形象，会更精致。” / “The site is convenient: I can check roommates’ status even when away, and it feels warm, like our shared home. We can record moments with the plant and cat and save dorm memories. I hope the cat and plant artwork can be refined.” | 已重绘小猫并细化植物成长阶段的像素图，增加叶片、花朵、花盆和猫咪面部细节。 / Refined the cat and plant-stage pixel artwork, adding leaf, flower, pot, and facial details. |
| 用户 2 / User 2 | “这个线上宿舍页面真的很有想法！平时不用反复在宿舍群里问谁在不在、要不要安静，随手就能看大家的状态，还能写便签、登记值日，回忆墙还能存宿舍合照。但是没有消息提醒，别人留了便签、更新了状态，不会通知到我，很容易错过留言。” / “The online dorm is a thoughtful idea. I can check everyone’s status without repeatedly asking in the group chat, leave notes, track chores, and save group photos. But without notifications for notes or status changes, it is easy to miss updates.” | 增加自愿开启的浏览器通知：共享数据连接时，网页保持打开即可收到新便签、回复和状态更新提醒。网页关闭时不提供推送。 / Added opt-in browser notifications for new notes, replies, and status changes while shared sync is connected and the site remains open. Notifications are not pushed while the site is closed. |

改进已发布至公开网页；回访确认结果待填写。 / Changes are published on the live site; follow-up validation is still pending.

## AI 工具与创作者说明 | Tools and Credits

- AI 编程工具 / AI coding tool: OpenAI Codex
- AI 图像生成工具 / AI image-generation tool: 豆包（生成宿舍像素场景图） / Doubao (generated the pixel-art dorm scene)
- 模型 / Model: Codex（GPT-6） / Codex (GPT-6)
- 人工参与 / Human contribution: 需求选择、产品取舍、反馈判断、验收与发布由创作者完成 / The maker chose requirements, made product decisions, interpreted feedback, reviewed, and published the work.
- 图片与素材 / Images and assets: 宿舍像素场景图由豆包生成；提交前请确认该素材可公开展示，并确认其他素材具有相应权限；不要公开真实室友的私人信息。 / The pixel-art dorm scene was generated with Doubao. Confirm it and all other assets may be publicly displayed before submission; do not publish roommates' private information.

## 技术 | Built With

HTML, CSS, JavaScript, GitHub Pages, and optional Supabase sync.
