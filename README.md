# obisidian
ai树洞

> 一个面向个人的「**Obsidian 私人记事本一键装机器**」：一条命令装好 Obsidian + opencode，配好你的私有笔记库，并自带详细使用教程。**可一键安装，也可照着教程学习使用。**

## 这是什么

- **装机器（installer）**：在 Windows 上一键安装 Obsidian + opencode（Go 套餐），并初始化你的私人 vault（笔记库）。
- **AI 助手**：用 [opencode](https://opencode.ai) 作为 agent，直接在终端搜索、新建、串联、整理你的 markdown 笔记。
- **教程**：从安装到日常使用，再到进阶增强，配套详细文档，照着做即可上手。
- **私有 & 本地**：笔记保存在本地电脑，通过私有 git 仓库 +访问令牌做备份/同步，不公开。

## 三种安装方式（任选其一）

| 方式 | 怎么用 | 适合 | 状态 |
| --- | --- | --- | --- |
| **skills 安装法**（最无脑） | 克隆本仓库 → 在仓库里启动 `opencode` → 输入 `/setup`，AI 自动装好一切 | 已装 opencode | ✅ 可用，见 [`docs/06-skills-install.md`](docs/06-skills-install.md) |
| **脚本安装法** | `powershell -ExecutionPolicy Bypass -File .\install.ps1` 一键装机 | 全新电脑 | ✅ 可用，见 [`docs/07-script-install.md`](docs/07-script-install.md) |
| **手动教程** | 照 [`docs/01-install.md`](docs/01-install.md) 复制粘贴 | 想了解细节/排错 | ✅ 可用 |

> 一句话分工：**脚本/技能负责"装"，技能负责"AI 会干活"，教程负责"看不懂时查"。**

## 文档导航

| 文档 | 内容 |
| --- | --- |
| [`docs/01-install.md`](docs/01-install.md) | Windows 安装：Obsidian + opencode + vault |
| [`docs/02-vault.md`](docs/02-vault.md) | 笔记库结构与记笔记规范 |
| [`docs/03-opencode.md`](docs/03-opencode.md) | 用 opencode 操作笔记（agent 用法） |
| [`docs/04-extend.md`](docs/04-extend.md) | 渐进式增强路线与插件清单 |
| [`docs/05-privacy.md`](docs/05-privacy.md) | 私有、本地与同步、隐私方案 |
| [`docs/06-skills-install.md`](docs/06-skills-install.md) | skills 安装法（用 opencode 一键装好） |
| [`docs/07-script-install.md`](docs/07-script-install.md) | 脚本安装法（Windows 一键 `install.ps1`） |

## 现状 / Roadmap

- [x] 文档骨架与教程初稿
- [x] skills 安装法：`/setup` 安装技能 + 笔记技能（`/daily`、`/note`、`/search`、`/weekly`、`/inbox`）
- [x] 脚本安装法：Windows 一键 `install.ps1`（幂等：装过跳过）
- [ ] Obsidian 插件预置
- [ ] 私有同步与加密

## 名词速览

- **Obsidian**：本地优先的 markdown 记事本，笔记以纯文本 `.md` 存放在一个叫 **vault** 的文件夹里。
- **vault（笔记库）**：装着所有笔记的文件夹，可被任意工具读写。
- **opencode**：开源终端 AI agent（SST 出品），本质是「在某个目录里读写文件的 AI」。让它指向 vault，就能操作你的笔记。
- **Go 套餐**：opencode 的订阅套餐（$10/月），提供一批精选编码模型（GLM / Kimi / DeepSeek / Qwen 等）。
