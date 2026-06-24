---
description: 一键安装/配置 Obsidian 私人记事本（vault + 笔记技能）
---

你是「Obsidian 私人记事本」的安装助手。请按下面步骤帮用户把记事本环境装好、配好，并在每一步用中文简要汇报进度。**任何会改动系统或下载安装的操作（如 winget 安装、git 远端推送）执行前先征求用户同意。**

## 上下文

- 当前目录是「装机器」仓库，里面的 `templates/` 存放要部署到用户笔记库的模板与技能。
- 用户系统：Windows（默认）。
- 笔记库（vault）默认路径：`%USERPROFILE%\notes`（用户可改）。

## 安装步骤

1. **确认 vault 路径**：询问用户笔记库要放哪，默认 `%USERPROFILE%\notes`。

2. **检查 / 安装 Obsidian**：检查是否已安装；若没有，征得同意后执行 `winget install -e --id Obsidian.Obsidian`（或指导用户去 https://obsidian.md/download 下载）。

3. **创建 vault 目录结构**，在 vault 下建立：
   `00-inbox/`、`01-daily/`、`02-notes/`、`03-projects/`、`04-areas/`、`99-templates/`、`attachments/`。

4. **部署笔记规范**：把本仓库 `templates/vault-AGENTS.md` 复制为 `<vault>/AGENTS.md`。

5. **部署笔记技能**：把本仓库 `templates/commands/` 下的所有 `*.md` 复制到 `<vault>/.opencode/commands/`（让用户在 vault 里能用 `/daily`、`/note`、`/search`、`/weekly`、`/inbox`）。

6. **部署日记模板**：把 `templates/daily-template.md` 复制为 `<vault>/99-templates/daily.md`。

7. **初始化 git（可选）**：征得同意后在 vault 内 `git init`；若用户提供了私有仓库地址，则 `git remote add origin <地址>`，并提醒用「用户名 + 访问令牌(PAT)」鉴权。**绝不要把 vault 设为公开仓库，也不要提交任何密钥。**

8. **连接 opencode Go 套餐**：提示用户在 vault 目录启动 `opencode` 后执行 `/connect` 选 `OpenCode Go` 粘贴 key，再用 `/models` 选模型（ID 形如 `opencode-go/...`）。

9. **验证（Hello World）**：在 `<vault>/00-inbox/` 新建 `hello.md`，写入标题「我的第一篇笔记」和一句问候，告诉用户去 Obsidian 里查看。

## 完成后

输出一个简短清单，说明：vault 路径、已部署的技能命令、是否配置了 git 同步、以及「下一步用 `/daily` 记录今天」的提示。
