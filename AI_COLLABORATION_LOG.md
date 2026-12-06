# DormMemo · AI 协作日志 | AI Collaboration Log

本日志按项目实际协作过程整理。下列提示词是对真实需求的摘要转述，不是逐字聊天记录；日期以可确认的项目阶段为准。没有记录到的用户测试结果不作推测。

This log summarizes the actual collaboration on the project. Prompts below are paraphrases of real requests, not verbatim transcripts. Dates are limited to what can be confirmed from the project timeline. User-test results that were not recorded are not inferred.

## 参与方式 | Roles

- **创作者 / Maker:** 选择宿舍场景，描述真实需求和视觉方向，判断轻量与个性之间的取舍，提出修改并决定发布。
- **AI 协作者 / AI collaborators:** OpenAI Codex helped translate natural-language requirements into UI, interactions, state handling, and implementation changes. Doubao generated the pixel-art dorm scene image used as the room visual asset.
- **模型名称 / Model name:** Codex（GPT-6） / Codex (GPT-6).

## 第 1 轮：定义宿舍像素状态墙 | Round 1: Define the Pixel Dorm

- **需求摘要 / Prompt summary:** 把宿舍日常做成网页像素房间；点击床位看状态与个人介绍，点击桌子写便签，点击窗户看值日；打开内容时保留房间背景。
- **AI 处理 / AI contribution:** 将交互映射为房间热点与独立抽屉页面，整理床位、便签、值日和资料等首批核心功能。
- **问题与判断 / Issue and decision:** 产品不做聊天室或匿名社区。创作者选择异步公告板和状态墙，让室友不必同时在线也能查看信息。
- **素材与结果 / Asset and outcome:** 创作者使用豆包生成宿舍像素场景图，并将其作为网页房间视觉素材；Codex 协助实现可点击的像素宿舍原型和核心信息结构。 / The maker used Doubao to generate the pixel-art dorm scene and used it as the room visual asset; Codex helped implement the clickable room and core structure.

## 第 2 轮：把反馈变成宿舍功能 | Round 2: Turn Requests into Dorm Features

- **需求摘要 / Prompt summary:** 让成员人数和宿舍名称可修改；书院是宿舍位置；增加日历、心情与电量、可回复和置顶的图片便签、自动轮值提醒、共同养护和回忆墙。
- **AI 处理 / AI contribution:** 把这些功能纳入现有宿舍页面，增加编辑交互、日历/回忆页面、值日状态、便签操作和共同养护入口。
- **问题与判断 / Issue and decision:** 书院一度容易被理解为个人资料。创作者明确它是宿舍位置，因此把它放到宿舍档案，而不是舍友介绍里。
- **结果 / Outcome:** 房间入口与各项宿舍功能建立对应关系，减少工具堆叠感。

## 第 3 轮：加入跨设备共享 | Round 3: Add Shared Room Data

- **需求摘要 / Prompt summary:** 让舍友可以共同看到并更新同一宿舍数据，讨论 Supabase 项目、共享房间代号和口令的设置方式。
- **AI 处理 / AI contribution:** 增加 Supabase 同步配置、共享读写流程和 SQL 初始化说明，并解释舍友无需各自注册 Supabase，只需使用相同房间连接信息。
- **问题与判断 / Issue and decision:** 共享配置需要简单且避免把服务端密钥放到网页。采用浏览器端 publishable/anon key 与房间口令方案，并说明不要使用 secret/service_role key。
- **结果 / Outcome:** 宿舍状态、便签和共同维护的数据可通过同一房间配置同步。

## 第 4 轮：让共同养护有记录和成长 | Round 4: Make Shared Care Visible

- **需求摘要 / Prompt summary:** 记录是谁照顾了绿植和小猫，汇总本周每人次数；绿植连续照顾七天后开花；喂食或撸猫后给出可见反应。
- **AI 处理 / AI contribution:** 增加照顾者选择、共享照顾日志、本周统计、植物成长阶段和小猫短暂互动反馈。
- **问题与判断 / Issue and decision:** 仅累计总次数无法表达集体照料。每次操作因此绑定到当前选择的室友，同时保留按周汇总。
- **结果 / Outcome:** 共同养护从一个按钮变成能看到参与者、频次和成长反馈的小功能。

## 第 5 轮：按参考图调整像素猫 | Round 5: Match the Pixel Cat Reference

- **需求摘要 / Prompt summary:** 根据创作者提供的像素猫图片，把当前小猫形象换成类似坐姿花猫。
- **AI 处理 / AI contribution:** 用 SVG 像素块绘制奶油色身体、灰棕色花纹、粉色脸颊和深色轮廓；保留喂食与抚摸的互动反馈。
- **问题与判断 / Issue and decision:** 采用网页内矢量图形绘制，避免依赖本地图片路径导致线上缺图，并保持缩放清晰。
- **结果 / Outcome:** 小猫形象可随网页一起加载，不再依赖额外图片文件。

## 第 6 轮：依据两位室友的真实体验继续改进 | Round 6: Iterate on Two Real Users' Feedback

- **反馈来源 / Feedback source:** 两位室友实际体验后的原话由作品发起人提供，收到日期为 2026-12-06；两位用户各自的体验日期未单独记录。
- **用户 1 原话 / User 1, original:** “这个网页用着很方便，就算不在宿舍也能看到舍友状态，氛围特别温馨，像我们共同的小家。可以一起记录养植物、小猫的点滴，保存宿舍的难忘瞬间。希望能优化一下小猫和植物的形象，会更精致。”
- **用户 1 改进 / Change:** 细化猫咪五官、花纹、尾巴和爪子；补充植物各阶段的叶片高光、花朵细节与花盆层次。
- **用户 2 原话 / User 2, original:** “这个线上宿舍页面真的很有想法！平时不用反复在宿舍群里问谁在不在、要不要安静，随手就能看大家的状态，还能写便签、登记值日，回忆墙还能存宿舍合照。但是没有消息提醒，别人留了便签、更新了状态，不会通知到我，很容易错过留言。”
- **用户 2 改进 / Change:** 增加可选浏览器桌面通知；共享连接期间，在网页打开时轮询新便签、便签回复和状态变化并提醒。由于当前版本没有 Web Push 服务，网页关闭后不推送，这一限制会在设置中说明。
- **状态 / Status:** 改进已发布至公开网页；请两位用户回访，记录实际验证结果。

The two roommates' feedback was relayed by the maker on 2026-12-06. Their exact test dates were not recorded. The original comments are preserved above. Artwork was refined in response to User 1; opt-in browser notifications were added in response to User 2. Since this version does not use a Web Push service, notifications work only while the site is open and connected. The changes are published on the live site; record follow-up results after the users retest.

## 参赛证据建议 | Evidence for Submission

- 保存项目从需求到实现的 AI 对话片段，至少覆盖三轮有效迭代；提交前核对内容与真实过程一致。
- 录制不超过 1 分钟的产品演示；若平台允许，可额外备份一份作为网络故障备用。
- 展示主房间、室友介绍、便签与共同养护流程；共享数据演示前确认没有出现私密资料或连接口令。
- Keep excerpts of the actual AI collaboration covering at least three meaningful iterations; verify they match the real process before submitting.
- Record a product demo no longer than one minute; if allowed, keep a backup copy for network issues.
- Show the room, a roommate profile, a note, and shared care. Check that no private information or room passcode is visible.
