# 01 · Windows 安装教程

目标：在 Windows 上装好 **Obsidian**、**opencode（Go 套餐）**，并建立你的第一个 **vault（笔记库）**，最后用 opencode 操作一篇笔记验证打通。

> 当前以**手动步骤**为主；一键脚本待确认后再提供（见 [`README`](../README.md) Roadmap）。每一步都尽量给出可复制的命令。

## 0. 前置条件

- Windows 10 / 11
- 终端：推荐 **Windows Terminal** / PowerShell
- 包管理器：系统自带的 **winget**（Win10 1809+ / Win11 默认有）

检查 winget 是否可用：

```powershell
winget --version
```

## 1. 安装 Obsidian

任选其一：

```powershell
# 方式 A：winget（推荐）
winget install -e --id Obsidian.Obsidian
```

或到官网下载安装包：<https://obsidian.md/download>

## 2. 创建你的 vault（笔记库）

vault 就是一个普通文件夹。建议放在用户目录下，便于后续做私有同步：

```powershell
# 在用户目录下建一个名为 notes 的笔记库
mkdir "$env:USERPROFILE\notes"
```

然后打开 Obsidian → **Open folder as vault（打开文件夹作为库）** → 选择刚建的 `notes` 文件夹。

> 笔记库的目录与命名规范见 [`02-vault.md`](02-vault.md)。

## 3. 安装 opencode

opencode 提供多种安装方式，Windows 上推荐其一：

```powershell
# 方式 A：npm（需先有 Node.js）
npm install -g opencode

# 方式 B：scoop
scoop install opencode
```

或参考官方安装文档（含 Windows 桌面版）：<https://opencode.ai/docs>

验证安装：

```powershell
opencode --version
```

## 4. 连接 opencode Go 套餐

1. 浏览器登录 OpenCode：<https://opencode.ai/auth>，订阅 **Go** 套餐，复制你的 **API key**。
2. 进入你的 vault 目录并启动 opencode TUI：

   ```powershell
   cd "$env:USERPROFILE\notes"
   opencode
   ```
3. 在 TUI 中执行 `/connect` → 选择 **OpenCode Go** → 粘贴 API key。
4. 执行 `/models` 查看可用模型，选择一个（Go 套餐模型 ID 形如 `opencode-go/kimi-k2.7-code`）。

> API key 属于敏感信息：**不要写进笔记、不要提交到 git**。opencode 会把它保存在 `%USERPROFILE%\.local\share\opencode\auth.json`。隐私细节见 [`05-privacy.md`](05-privacy.md)。

## 5. 验证打通（Hello World）

在 vault 目录里启动 opencode 后，直接对它说：

```
帮我在 00-inbox 目录下新建一篇笔记 hello.md，标题“我的第一篇笔记”，并写一句问候。
```

回到 Obsidian，应能看到这篇新笔记。至此「装机 + AI 操作笔记」已打通。

## 常见问题

- **opencode 找不到模型 / ProviderModelNotFoundError**：确认已 `/connect` 成功，且模型写成 `opencode-go/<模型名>`。
- **认证异常**：在 TUI 重新 `/connect`；必要时删除 `%USERPROFILE%\.local\share\opencode` 后重试。
- **配置文件位置**：`%USERPROFILE%\.config\opencode\opencode.jsonc`。

---

下一步 →  [`02-vault.md`](02-vault.md)：把笔记库的结构和记笔记规范立起来。
