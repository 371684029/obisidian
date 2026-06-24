# 笔记库操作规范（给 opencode）

这是一个 Obsidian markdown 私人笔记库。请按以下约定操作笔记。

## 目录约定

- `00-inbox/`：收件箱，随手记、待整理
- `01-daily/`：日记，文件名 `YYYY-MM-DD.md`
- `02-notes/`：永久笔记 / 知识卡片（原子化，一篇一主题）
- `03-projects/`：进行中的项目
- `04-areas/`：长期领域
- `99-templates/`：模板
- `attachments/`：附件

## 写笔记规则

- 新建笔记时在顶部写 frontmatter：`title`、`created`（YYYY-MM-DD）、`tags`。
- 用 `[[双链]]` 关联相关笔记，用 `#标签` 归类。
- 标题写清楚、可被关键词搜索。

## 行为约束

- **不要删除笔记**；整理时改为移动到对应目录。
- 改动较多时先说明计划再执行，便于用户用 `git diff` 复查。
- 不要把 API key、密码、PAT 等敏感信息写进任何笔记。
