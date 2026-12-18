# Picturer 创作接力

一句话开始做新角色，或者给喜欢的主图换三种造型。家长用 **Windows 11 x64 + 桌面 Chrome**，不需要装 Codex。

**[下载家长包](https://github.com/Willa1m/picturer/releases/download/v1.17.0/Picturer-Windows-x64-1.17.0.zip)**　·　[四页安装图解](https://github.com/Willa1m/picturer/releases/download/v1.17.0/Picturer-Guide.pdf)　·　[下载 Skill](https://github.com/Willa1m/picturer/releases/download/v1.17.0/picturer-flow.zip)　·　[网页版 ChatGPT 指令](CHATGPT.md)

## 第一次使用

1. 下载家长包，右键「全部解压」到长期保留的位置。看 01 PDF，核对来源后运行「程序」里的 `install.cmd`。看到 Ready 后再继续。助手未签名，遇到拦截先核实来源，不绕过防护。
2. 打开 Chrome 地址栏，输入 `chrome://extensions`，开启开发者模式，点「加载已解压的扩展程序」，选择「程序」里的 **extension 文件夹**。固定 P。已有版本请先保留原文件夹和作品，勿重复注册。
3. 点 P → 其他工具 → 连接设置，核对「本机助手已连接 · 1.17.0」。在「提示词库 → 成功案例」可以看方向示意、复制实发摘录和通用范例。默认没有客户作品或账号数据。

## 说一句，选一款

| 你的想法 | 插件里怎么走 | 本批出图 |
| --- | --- | --- |
| 想从零做一只爱收集雨声的水獭 | 登录 Gemini，核对 Neon 中。在「开始创作」写下想法，选「新 IP」 | 1 张，无需主图 |
| 用定版图做三种不同的造型，保留脸和身材 | 登录 Gemini 和 Flow。在 P 的连接设置授权 ChatGPT，再选「一图三款」，选一张不超过 4 MB 的 PNG 或 JPG | Gemini 创意稿 3 张，ChatGPT 对照主图打磨，Flow 精稿 3 张，ChatGPT 合审 |
| 只改一处，或先讨论 | 让对话助手只给文字，核对锁定项与修改项 | 不启动生图 |

Flow 默认逐款画一张，不自动返工。保持 Chrome 在前台，避免切换标签或重复点击。候选图由你选。请点「保存原图」下载，选择本身不会另存。

## 让聊天助手帮忙

能安装 Skill 的客户端可导入 [picturer-flow](skills/picturer-flow/SKILL.md) 或上方 Skill ZIP。在已安装的 Codex 里举例说 `$picturer-flow 帮我检查安装，先不要画图`，或 `$picturer-flow 设计一只爱收集雨声的水獭`。首次安装见 [setup.md](skills/picturer-flow/references/setup.md)。安装脚本仅在获准的本机 Windows 会话运行，先校验固定 SHA256。

普通网页聊天也能使用。复制 [交接指令](CHATGPT.md) 或「提示词库」顶部的指令，补一句想法发给聊天助手。把回复的两行一起粘到 P 的「开始创作」。下面是可以直接粘贴的例子。

```text
Picturer｜一图三款
保留主图的五官和身形，允许变化服装、表情和动作。让视线跟随手里的物品，单人全身，背景简洁。
```

粘贴只预填并显示路线。用户选图、核对张数并点击开始后，本地插件才调度网页和本机助手。GitHub 链接、Skill 和网页版聊天都不会自行连接你电脑的 Chrome。只验收时，看到「开始三款 · 共 6 张」就停下。

## 费用、隐私与卸载

- 真实使用会将当批文字和所选图片发给对应服务，消耗各自的可用额度。只用有权上传的材料。不要粘贴口令或登录回调地址。平台、界面和模型可用性会变，0 点也可能有使用限制。
- Chrome 扩展会用本地存储、侧栏、脚本注入和 Native Messaging。按需申请 Gemini、Flow、Antigravity 三个站点的访问权。确认后助手可操作当前任务的 Flow 提交按钮。反重力是另选路线，默认流程无需运行 connect.cmd。
- 产品只整理本机登记的项目，不清理网页历史。提交状态不明请先回原批查看，不要重发。卸载前保存作品，从连接设置断开授权，再运行 remove.cmd 注销助手，最后在 Chrome 移除扩展。
- [下载校验清单](https://github.com/Willa1m/picturer/releases/download/v1.17.0/SHA256SUMS.txt) · [写词与审图经验](skills/picturer-flow/references/workflow.md)
