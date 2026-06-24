---
description: 生成/打开今天的日记
---

在 `01-daily/` 下处理今天（系统当前日期）的日记，文件名 `YYYY-MM-DD.md`：

- 若文件已存在：读取并展示其内容，等待用户继续补充。
- 若不存在：套用 `99-templates/daily.md` 模板新建，并把 frontmatter 的 `created` 填为今天。

如果用户在 $ARGUMENTS 里给了内容，就把它追加到日记的合适小节（如「想法 / 灵感」或「今天做了什么」）。
