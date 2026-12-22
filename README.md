# jangrui/homebrew-tap

我的个人 [Homebrew](https://brew.sh) tap,收录一些**作者尚未做 brew 支持 / 作者的 tap 长期不更新**的 macOS 工具和 App。

## 用法

```bash
# 添加 tap
brew tap jangrui/homebrew-tap

# 安装 cask (新版 brew 可省略 --cask)
brew install --cask maccalendar

# 安装 formula
brew install wps365-cli

# 升级 / 重装 / 卸载
brew upgrade <name>
brew reinstall <name>
brew uninstall <name>
```

## 收录

### Casks (GUI App)

| 名称 | 说明 | 上游 |
|---|---|---|
| [deepseek-harness](./Casks/deepseek-harness.rb) | DeepSeek Harness 官方桌面客户端,AI Agent 开发工作台,仅 Apple Silicon | [deepseek-ai/deepseek-harness](https://github.com/deepseek-ai/deepseek-harness) |
| [easycliproxyapi](./Casks/easycliproxyapi.rb) | EasyCLIProxyAPI 桌面端,CLIProxyAPI 的 GUI + 主流 AI Agent(Claude/Codex 等)自动配置工具 | [router-for-me/EasyCLIProxyAPI](https://github.com/router-for-me/EasyCLIProxyAPI) |
| [easycolab](./Casks/easycolab.rb) | Google Colab 云端大显存多模态 AI 创作工作台,universal | [wy51ai/easycolab](https://github.com/wy51ai/easycolab) |
| [ego-lite](./Casks/ego-lite.rb) | ego lite,为 AI Agent(Codex/Claude Code 等)打造的浏览器自动化浏览器,共享已登录状态,提供 `ego-browser` 命令,双架构 | [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite) |
| [kite](./Casks/kite.rb) | 基于 Wails v3 的 K8S 多集群管理桌面工具,双架构 | [eryajf/kite-desktop](https://github.com/eryajf/kite-desktop) |
| [maccalendar](./Casks/maccalendar.rb) | 离线 macOS 菜单栏日历,支持中国农历/节假日/系统日程 | [bylinxx/MacCalendar](https://github.com/bylinxx/MacCalendar) |
| [magpie](./Casks/magpie.rb) | 开源本地 AI 网关,让 Claude Code/Codex 等 Agent 用任意模型供应商,订阅共享 + 智能路由 + 故障转移,双架构 | [yetone/magpie](https://github.com/yetone/magpie) |
| [marvis](./Casks/marvis.rb) | 腾讯 Marvis 马维斯,操作系统层级 AI 助手(本地知识库 + 跨端操控),仅 arm64 | [marvis.qq.com](https://marvis.qq.com/) |
| [mira](./Casks/mira.rb) | Mira(原 Mirasim),多人协作的编程智能体工作台,同一空间调度 Claude Code/Codex 等 Agent,双架构 | [mira.pro](https://mira.pro/zh) |
| [minimax-code](./Casks/minimax-code.rb) | MiniMax Agent 桌面端,多 Agent 协作 + 工作区文件批量处理 + 浏览器自动化 | [agent.minimaxi.com](https://agent.minimaxi.com) |
| [minimax-design](./Casks/minimax-design.rb) | MiniMax AI Agent 创作平台,覆盖调研、脚本、图像、视频、配音的完整内容生产链路 | [design.minimaxi.com](https://design.minimaxi.com/) |
| [mouser](./Casks/mouser.rb) | Logitech Options+ 开源替代品,HID++ 鼠标按键重映射 + 按应用配置 | [TomBadash/Mouser](https://github.com/TomBadash/Mouser) |
| [omlx](./Casks/omlx.rb) | oMLX,Apple Silicon 本地 LLM 推理服务器(连续批处理 + SSD 分层 KV 缓存,菜单栏管理),仅 arm64 | [jundot/omlx](https://github.com/jundot/omlx) |
| [opencodex-app](./Casks/opencodex-app.rb) | OpenCodex 桌面端(Tauri),本地 provider 代理与仪表盘的原生窗口版,带托盘和内置 ocx,universal | [lidge-jun/opencodex](https://github.com/lidge-jun/opencodex) |
| [openchatcut](./Casks/openchatcut.rb) | 本地优先的对话式 AI 视频编辑器,多轨时间线 + 自然语言剪辑 | [0xsline/OpenChatCut](https://github.com/0xsline/OpenChatCut) |
| [cfpilot](./Casks/cfpilot.rb) | Cloudflare Workers 代理微内核与真连接优选面板,一键部署 VLESS/Trojan/XHTTP,universal | [xmwengxing/CFPilot](https://github.com/xmwengxing/CFPilot) |
| [codexsplit](./Casks/codexsplit.rb) | CodexSplit(Codex Desktop)本地 AI 工作台,网关、语音、会话管理、第三方模型与 Agent 工具,仅 arm64 | [AITabby/opencodex](https://github.com/AITabby/opencodex) |
| [opensquilla](./Casks/opensquilla.rb) | OpenSquilla 桌面端,Token 高效的本地 AI Agent(SquillaRouter 模型路由 + 多工具 + 本地记忆),仅 arm64 | [opensquilla/opensquilla](https://github.com/opensquilla/opensquilla) |
| [oss-browser](./Casks/oss-browser.rb) | 阿里云 OSS 图形化管理工具(Electron,仅 x64、Apple Silicon 走 Rosetta;未签名,官方 cask 已禁用后的自维护) | [aliyun/oss-browser](https://github.com/aliyun/oss-browser) |
| [pi-agent](./Casks/pi-agent.rb) | Pi Agent 桌面端(pi coding agent),Claude Code 式 AI 编码代理,免环境配置与终端命令,仅 arm64 | [abcwyc/pi-agent-desktop](https://github.com/abcwyc/pi-agent-desktop) |
| [qoder](./Casks/qoder.rb) | 阿里 Qoder 国际版,以编程智能体为核心的智能体工作空间(qoder-cn 的海外版) | [qoder.com](https://qoder.com/) |
| [qoder-cn](./Casks/qoder-cn.rb) | 阿里云全新 Qoder CN,以编程智能体为核心的智能体工作空间 | [qoder.cn](https://qoder.cn/) |
| [qoder-cn-ide](./Casks/qoder-cn-ide.rb) | Qoder CN IDE(原通义灵码),为真实软件开发打造的智能体自主开发工作台 | [qoder.com.cn](https://qoder.com.cn/) |
| [qoderwork-cn](./Casks/qoderwork-cn.rb) | QoderWork CN,本地运行、自主规划、安全可控的 AI 工作搭子(上游已停更,新用户建议 qoder-cn) | [qoder.com.cn](https://qoder.com.cn/) |
| [qoderwake-cn](./Casks/qoderwake-cn.rb) | QoderWake CN,全天在线的数字员工 | [qoder.com.cn](https://qoder.com.cn/) |
| [quiet-md](./Casks/quiet-md.rb) | Quiet.md 原生极速笔记应用(Rust + GPUI),本地优先,兼容飞书 DocxXML,仅 arm64 | [s1dashu/quiet-md](https://github.com/s1dashu/quiet-md) |
| [qwen](./Casks/qwen.rb) | Alibaba Qwen(通义千问)国际版桌面端,Qwen Studio 多模态 AI 助手 | [qwen.ai](https://qwen.ai) |
| [recordly](./Casks/recordly.rb) | Recordly 创作者向屏幕录制工具,自动缩放、光标特效、背景与标注,免剪辑直出成品视频 | [recordly.dev](https://recordly.dev/) |
| [t3-code](./Casks/t3-code.rb) | T3 Code,AI coding agent 的极简 GUI 客户端 | [pingdotgg/t3code](https://github.com/pingdotgg/t3code) |
| [tencent-docs](./Casks/tencent-docs.rb) | 腾讯文档,支持多人在线编辑 Word、Excel 和 PPT 文档 | [docs.qq.com](https://docs.qq.com/) |
| [trae-work](./Casks/trae-work.rb) | byteDance TRAE Work 桌面端,AI agent 三模式(work/code/design),Web/Desktop/Mobile 跨端 | [trae.ai](https://www.trae.ai/) |
| [unsloth](./Casks/unsloth.rb) | Unsloth Desktop,本地运行与训练 LLM/扩散模型,仅 Apple Silicon | [unslothai/unsloth](https://github.com/unslothai/unsloth) |
| [wps-note](./Casks/wps-note.rb) | WPS AI 笔记,录音转写 + AI 智能助理(WPS AI)+ 多端云同步 | [ainote.kdocs.cn](https://ainote.kdocs.cn/) |
| [workbuddy](./Casks/workbuddy.rb) | 腾讯 WorkBuddy AI 办公工作台(自然语言下任务、多 Agent 执行、交付文档/PPT,打通腾讯文档/会议/邮箱生态) | [www.workbuddy.cn](https://www.workbuddy.cn/) |
| [zcode](./Casks/zcode.rb) | Z.ai 的 Agentic Development Environment,内置 GLM coding agent | [zcode.z.ai](https://zcode.z.ai) |

> **为什么自建?** 原作者 `bylinxx/homebrew-tap` 的 cask 长期不更新:
> 1. macOS 版本限制用了新版 Homebrew 已废弃的字符串语法,每次操作弹 deprecation warning
> 2. cask 里的版本号(1.4.0)和 dmg 文件名(`MacCalendar_#{version}.dmg`)都已过时,作者最新 release 已改名 `MacCalendar.dmg` 并升到 1.6.11
>
> 本 tap 跟踪上游最新版本,并修正了语法。

### Formula (CLI 工具)

| 名称 | 说明 | 上游 |
|---|---|---|
| [wps365-cli](./Formula/wps365-cli.rb) | WPS 365 命令行客户端(Rust 预编译二进制) | [wps365-open/cli](https://github.com/wps365-open/cli) |
| [qoder-cli-cn](./Formula/qoder-cli-cn.rb) | Qoder CN CLI,终端原生的 AI 编程搭档(预编译二进制) | [qoder.com.cn](https://qoder.com.cn/) |
| [lark-cli](./Formula/lark-cli.rb) | 飞书/Lark 官方命令行工具(预编译二进制) | [larksuite/cli](https://github.com/larksuite/cli) |
| [opencodex](./Formula/opencodex.rb) | OpenAI Codex 与 Claude Code 的通用 provider 代理,接入任意 LLM | [lidge-jun/opencodex](https://github.com/lidge-jun/opencodex) |
| [zcode-cli](./Formula/zcode-cli.rb) | Mira 分发的 ZCode 社区版 CLI，安装 `zcode` 命令，支持 macOS 双架构 | [kingsword09/zcode-cli](https://github.com/kingsword09/zcode-cli) |
| [deepseek-harness-cli](./Formula/deepseek-harness-cli.rb) | Mira 分发的 DeepSeek Harness CLI 候选版，安装 `dsh` 命令，支持 macOS 双架构 | [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness) |

```bash
brew install --formula jangrui/tap/zcode-cli
brew install --formula jangrui/tap/deepseek-harness-cli
```

两款 CLI 需要 macOS 13.5 或更新版本，版本跟踪 [Mira Agent 发布清单](https://cdn-assets.mirasim.ai/mirasim/releases/agents/manifest.json)。`deepseek-harness-cli` 与 Homebrew Core 的 `dsh`（Dancer’s Shell）都提供 `dsh` 命令，因此不能同时链接到同一个 Homebrew 前缀。
