# 07 · 脚本安装法（Windows 一键 `install.ps1`）

适合**全新电脑**：连 opencode 都没装也没关系，脚本会自动补齐。**幂等**——装过的组件会跳过，重复运行安全，不会动你已有的笔记。

## 一键运行

1. 下载本仓库（或 `git clone`），进入仓库目录。
2. 打开 PowerShell，运行：

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install.ps1
   ```

脚本会依次：

- **Obsidian**：没装就用 winget 装（`Obsidian.Obsidian`），装过则跳过。
- **opencode**：没装就装（优先 scoop / choco；都没有则自动装 scoop 再装 opencode），装过则跳过。
- **笔记库**：在 `%USERPROFILE%\notes` 建好目录结构，部署笔记规范 `AGENTS.md`、5 个笔记技能、日记模板。
- **git（可选）**：初始化本地仓库。

## 可选参数

```powershell
# 自定义笔记库路径 + 关联私有仓库（推送用 用户名 + PAT 鉴权）
powershell -ExecutionPolicy Bypass -File .\install.ps1 -VaultPath D:\notes -GitRemote https://github.com/<你>/my-notes.git
```

| 参数 | 说明 | 默认 |
| --- | --- | --- |
| `-VaultPath` | 笔记库路径 | `%USERPROFILE%\notes` |
| `-GitRemote` | 私有仓库地址（用于同步/备份） | 空（只建本地库） |

## 装完怎么用

```powershell
cd <你的笔记库路径>
opencode
```

1. `/connect` → 选 **OpenCode Go** → 粘贴 API key
2. `/models` → 选模型（ID 形如 `opencode-go/...`）
3. 试试 `/daily`、`/note <主题>`、`/search <关键词>`

> 隐私与私有同步细节见 [`05-privacy.md`](05-privacy.md)。Windows 上若 opencode 命令不识别，多半是 PATH 没刷新，重开终端即可。

---

返回 →  [`README`](../README.md)
