# 05 · 私有、本地与同步、隐私方案

目标：笔记**保持私有、放在本地电脑**，同时能安全地备份/同步。下面是推荐方案与取舍。

## 默认方案（推荐）

**本地 vault + 私有 git 仓库（PAT 鉴权）+ 可选加密**

- **本地**：笔记就是本地 `.md` 文件夹，本地使用不需要任何登录，天生私有。
- **同步/备份**：建一个**私有** git 仓库（GitHub/Gitee 等设为 Private），用「用户名 + 访问令牌（PAT）」鉴权来 clone/push——这就是你说的「在远端路由上加用户名、密码」，是标准且安全的做法。
- **静态加密**：开启 Windows 账户密码 + **BitLocker**；对特别敏感的笔记，可再用 **Cryptomator** 建加密文件夹。

## 配置私有 git 同步

1. 在 GitHub/Gitee 新建一个 **Private** 仓库（例如 `my-notes`）。
2. 生成一个 **Personal Access Token（PAT）**，仅授予该仓库读写权限。
3. 把 vault 初始化为 git 仓库并关联私有远端：

   ```powershell
   cd "$env:USERPROFILE\notes"
   git init
   git remote add origin https://github.com/<你的用户名>/my-notes.git
   ```
   推送时输入用户名 + 用 PAT 作为密码（凭据会被 Windows 凭据管理器记住）。
4. 想自动同步：在 Obsidian 安装 **Obsidian Git** 插件，设置定时自动 commit/push。

## 关于「路由上加用户名密码」的说明

- ✅ **推荐**：私有 git 远端 + PAT 鉴权 / Obsidian 官方 Sync / Tailscale 私有组网——访问都需要凭据，安全可控。
- ⚠️ **不推荐**：把笔记服务通过**家用路由器端口转发**暴露到公网再加 basic auth。这样攻击面很大，basic auth 也很弱，容易被扫描爆破。要远程访问优先用上面的私有方案。

## 必须避免的事

- **不要**把 API key、PAT、密码写进笔记或提交到仓库。
- **不要**把私有笔记仓库设为 Public。
- opencode 的认证信息保存在 `%USERPROFILE%\.local\share\opencode\auth.json`，不要外传。
- 如果本「装机器」仓库公开，请确保它**只含工具与教程**，私人笔记走单独的私有仓库。

## 备份小贴士

- 私有 git 远端本身就是一份异地备份。
- 重要笔记可定期再导出一份到加密网盘 / 移动硬盘，做多副本。

---

返回 →  [`README`](../README.md)
