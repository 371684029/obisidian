# 06 · skills 安装法（用 opencode 一键装好）

这是**最无脑**的安装方式之一：不用记命令、不用跑脚本，让 opencode 自己把记事本装好、配好。

> 前提：你已经装了 **opencode**（还没装？用 [`01-install.md`](01-install.md) 第 3 步，或等「脚本安装法」）。

## 三步搞定

1. **克隆本仓库**（装机器）：

   ```powershell
   git clone https://github.com/371684029/obisidian.git
   cd obisidian
   ```

2. **在仓库目录里启动 opencode**：

   ```powershell
   opencode
   ```

3. **输入 `/setup`**，按它的提示走即可。

opencode 会自动：
- 检查/安装 Obsidian
- 创建笔记库（vault）目录结构
- 部署笔记规范 `AGENTS.md` 到 vault
- 部署笔记技能（`/daily`、`/note`、`/search`、`/weekly`、`/inbox`）到 vault
- 部署日记模板
- （可选）初始化 git 私有同步
- 引导你连接 opencode Go 套餐
- 新建一篇 hello 笔记验证打通

## 装完怎么用（日常零门槛）

```powershell
cd <你的笔记库路径>   # 例如 %USERPROFILE%\notes
opencode
```

然后用大白话，或用部署好的技能命令：

| 命令 | 作用 |
| --- | --- |
| `/daily` | 记/打开今天的日记 |
| `/note <主题>` | 新建一篇永久笔记 |
| `/search <关键词>` | 跨笔记检索并汇总 |
| `/weekly` | 把本周日记汇总成周报 |
| `/inbox` | 整理收件箱并归档 |

## 这些「技能」是什么

- **`/setup`**：安装技能，定义在本仓库 `/.opencode/commands/setup.md`。
- **笔记技能**：模板在本仓库 `templates/commands/`，安装后位于 vault 的 `.opencode/commands/`。
- **笔记规范**：模板在本仓库 `templates/vault-AGENTS.md`，安装后是 vault 根目录的 `AGENTS.md`，opencode 每次会先读它。

它们全是 markdown，可自由修改、随 vault 一起进 git 共享。详见 [`03-opencode.md`](03-opencode.md)。

---

返回 →  [`README`](../README.md)
