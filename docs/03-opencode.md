# 03 · 用 opencode 操作记事本（agent 用法）

核心思路：**opencode 是「在某个目录里读写文件的 AI」，把它指向 vault，它就能搜索 / 新建 / 改写 / 串联你的笔记。**

## 启动方式

在 vault 目录里启动 opencode 即可：

```powershell
cd "$env:USERPROFILE\notes"
opencode
```

opencode 会以当前目录为工作区，能看到并操作其中所有 `.md` 文件。

## 用 AGENTS.md 教 AI 你的规范

在 vault 根目录放一个 `AGENTS.md`，opencode 每次都会先读它，从而稳定地按你的约定办事。示例：

```markdown
# 笔记库操作规范

- 这是一个 Obsidian markdown 笔记库。
- 目录约定：00-inbox 收件箱、01-daily 日记、02-notes 永久笔记、03-projects 项目、99-templates 模板。
- 日记文件名为 `01-daily/YYYY-MM-DD.md`。
- 新建笔记时在顶部写 frontmatter（title / created / tags）。
- 用 `[[双链]]` 关联相关笔记，用 `#标签` 归类。
- 不要删除笔记，整理时改为移动到对应目录。
```

> 这份 `AGENTS.md` 是「装机器」会帮你部署到 vault 的关键文件之一（P2 阶段提供）。

## 常用对话示例

直接用自然语言指挥它：

- **搜索**：「搜索所有提到『对象存储』的笔记，列出标题和要点。」
- **新建**：「在 01-daily 建今天的日记，套用 99-templates/daily.md 模板。」
- **总结**：「把本周 01-daily 里的日记汇总成一篇周报，存到 02-notes。」
- **补链**：「给『对象存储选型对比』这篇笔记补充相关双链。」
- **归档**：「整理 00-inbox，把内容按主题移动到合适目录。」

## 自定义命令（即将提供）

opencode 支持把常用操作固化成命令：在 vault 下建 `.opencode/commands/*.md`，**文件名即命令名**，可随 vault 一起进 git 共享。规划中的命令：

| 命令 | 作用 |
| --- | --- |
| `/daily` | 生成今日日记 |
| `/note <主题>` | 新建带模板的笔记 |
| `/search <关键词>` | 跨笔记检索并汇总 |
| `/weekly` | 生成本周周报 |
| `/inbox` | 整理收件箱并归档 |

> 这些命令会在 P2 阶段随「装机器」一起交付，见 [`04-extend.md`](04-extend.md)。

## 安全建议

- opencode 会**直接改写文件**。建议把 vault 纳入 git，整理前后用 `git diff` 复查 AI 的改动，错了可一键回滚。
- 不要让 AI 把 API key、密码等敏感信息写进笔记。

---

下一步 →  [`04-extend.md`](04-extend.md)：渐进式增强路线与插件清单。
