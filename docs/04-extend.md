# 04 · 渐进式增强路线与插件清单

设计原则：**每个阶段都能独立可用、向后兼容**，按需开启，不强制一步到位。

## 阶段路线（Phases）

| 阶段 | 目标 | 产物 |
| --- | --- | --- |
| **P0 极简可用** | 跑通最小闭环 | Obsidian + opencode + 空 vault + 基础 `AGENTS.md` |
| **P1 一键装机** | 降低安装门槛 | Windows 安装脚本 + 详细教程 |
| **P2 AI 技能** | 让 opencode 会操作笔记 | `.opencode/commands/` 自定义命令（/daily、/note、/search…） |
| **P3 编辑体验** | 强化 Obsidian 本体 | 预置社区插件 + 模板 |
| **P4 私密同步** | 多设备、安全 | 私有 git 同步 / Obsidian Git 插件 + 加密 |
| **P5 智能升级** | 更强检索与自动化 | MCP 语义检索 / 向量 RAG / 自动归档 |

> 当前进度：P0–P1 的**文档**已就绪，脚本与命令待确认后实现。

## 推荐 Obsidian 社区插件（P3）

| 插件 | 用途 |
| --- | --- |
| **Templater** | 强大的笔记模板（变量、脚本） |
| **Dataview** | 把笔记当数据库查询、生成动态列表 |
| **Tasks** | 跨笔记的待办管理 |
| **Calendar** | 日历视图，配合日记 |
| **Obsidian Git** | 自动提交/推送到私有仓库做同步与备份 |

> 插件均为可选，先用核心功能（Daily notes、Templates、关系图）即可。

## opencode 进阶能力（P5）

- **自定义命令**：`.opencode/commands/*.md`（P2 起步）。
- **MCP server**：接入外部工具/数据源，做更强的检索与自动化。
- **插件 / 自定义工具**：用 `@opencode-ai/plugin` 给 agent 增加专用工具（如向量检索笔记）。

## 跨系统扩展（后续）

当前以 Windows 为主，后续可扩展：

- macOS：`brew install --cask obsidian` + `brew install opencode`
- Linux：Flatpak/AppImage 安装 Obsidian + `curl -fsSL https://opencode.ai/install | bash`

装机脚本会按系统分支处理（`.sh` / `.ps1`），脚本编写前会先与你确认。

---

下一步 →  [`05-privacy.md`](05-privacy.md)：私有、本地与同步、隐私方案。
