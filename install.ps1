<#
.SYNOPSIS
    Obsidian 私人记事本 · Windows 一键装机器（幂等：装过就跳过，没装才装）。

.DESCRIPTION
    依次确保安装 Obsidian 与 opencode，并把笔记库（vault）结构、笔记规范、AI 技能、
    日记模板部署到位。可重复运行：已安装的组件会被跳过，技能/模板会刷新但不会动你的笔记。

.PARAMETER VaultPath
    笔记库路径。默认 %USERPROFILE%\notes。

.PARAMETER GitRemote
    可选的私有 git 仓库地址。填了会为笔记库关联远端（推送时用 用户名 + PAT 鉴权）。

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\install.ps1

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\install.ps1 -VaultPath D:\notes -GitRemote https://github.com/me/my-notes.git
#>
[CmdletBinding()]
param(
    [string]$VaultPath = (Join-Path $env:USERPROFILE 'notes'),
    [string]$GitRemote = ''
)

$ErrorActionPreference = 'Stop'

function Write-Info { param($m) Write-Host "[*]  $m" -ForegroundColor Cyan }
function Write-Ok   { param($m) Write-Host "[OK] $m" -ForegroundColor Green }
function Write-Warn { param($m) Write-Host "[!]  $m" -ForegroundColor Yellow }
function Test-Cmd   { param($n) [bool](Get-Command $n -ErrorAction SilentlyContinue) }

# 重新加载当前会话的 PATH，使刚装好的命令立即可用
function Update-SessionPath {
    $machine = [System.Environment]::GetEnvironmentVariable('Path', 'Machine')
    $user    = [System.Environment]::GetEnvironmentVariable('Path', 'User')
    $env:Path = ($machine, $user | Where-Object { $_ }) -join ';'
}

# ---------------------------------------------------------------------------
# 1) Obsidian
# ---------------------------------------------------------------------------
function Test-ObsidianInstalled {
    $known = @(
        (Join-Path $env:LOCALAPPDATA 'Obsidian\Obsidian.exe'),
        (Join-Path $env:LOCALAPPDATA 'Programs\obsidian\Obsidian.exe')
    )
    if ($known | Where-Object { Test-Path $_ }) { return $true }
    if (Test-Cmd winget) {
        $out = (winget list -e --id Obsidian.Obsidian 2>$null | Out-String)
        if ($out -match 'Obsidian\.Obsidian') { return $true }
    }
    return $false
}

function Install-Obsidian {
    if (Test-ObsidianInstalled) { Write-Ok 'Obsidian 已安装，跳过'; return }
    Write-Info '安装 Obsidian ...'
    if (Test-Cmd winget) {
        winget install -e --id Obsidian.Obsidian --silent --accept-source-agreements --accept-package-agreements
    }
    elseif (Test-Cmd scoop) {
        scoop bucket add extras 2>$null
        scoop install obsidian
    }
    else {
        Write-Warn '未找到 winget/scoop，请手动安装 Obsidian：https://obsidian.md/download'
        return
    }
    Update-SessionPath
    if (Test-ObsidianInstalled) { Write-Ok 'Obsidian 安装完成' } else { Write-Warn 'Obsidian 安装未确认，请手动检查' }
}

# ---------------------------------------------------------------------------
# 2) opencode（Windows 原生优先 scoop/choco；都没有则自动装 scoop）
# ---------------------------------------------------------------------------
function Install-Scoop {
    Write-Info '未发现 scoop/choco，自动安装 scoop（用户级，无需管理员）...'
    Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
    Invoke-RestMethod -Uri 'https://get.scoop.sh' | Invoke-Expression
    Update-SessionPath
}

function Install-Opencode {
    if (Test-Cmd opencode) { Write-Ok 'opencode 已安装，跳过'; return }
    Write-Info '安装 opencode ...'
    if     (Test-Cmd scoop) { scoop install opencode }
    elseif (Test-Cmd choco) { choco install opencode -y }
    else {
        Install-Scoop
        if (Test-Cmd scoop) { scoop install opencode }
        else { Write-Warn '自动安装 scoop 失败，请参考 https://opencode.ai/docs 手动安装 opencode'; return }
    }
    Update-SessionPath
    if (Test-Cmd opencode) { Write-Ok ('opencode 安装完成: ' + (opencode --version)) }
    else { Write-Warn 'opencode 已安装但当前会话未识别，可能是 PATH 未刷新，重开终端后再试' }
}

# ---------------------------------------------------------------------------
# 3) 部署笔记库（vault）：目录结构 + 规范 + 技能 + 模板（幂等，不动用户笔记）
# ---------------------------------------------------------------------------
function Deploy-Vault {
    $tpl = Join-Path $PSScriptRoot 'templates'
    if (-not (Test-Path $tpl)) { throw "找不到模板目录: $tpl（请在本仓库根目录运行 install.ps1）" }

    Write-Info "部署笔记库到: $VaultPath"
    $dirs = @('00-inbox', '01-daily', '02-notes', '03-projects', '04-areas', '99-templates', 'attachments', '.opencode\commands')
    foreach ($d in $dirs) { New-Item -ItemType Directory -Force -Path (Join-Path $VaultPath $d) | Out-Null }

    Copy-Item (Join-Path $tpl 'vault-AGENTS.md')  (Join-Path $VaultPath 'AGENTS.md') -Force
    Copy-Item (Join-Path $tpl 'commands\*.md')    (Join-Path $VaultPath '.opencode\commands\') -Force
    Copy-Item (Join-Path $tpl 'daily-template.md') (Join-Path $VaultPath '99-templates\daily.md') -Force

    # 笔记库自己的 .gitignore：忽略 opencode 运行时文件与凭据
    $vaultIgnore = Join-Path $VaultPath '.gitignore'
    if (-not (Test-Path $vaultIgnore)) {
        @('.opencode/node_modules/', '.opencode/package.json', '.opencode/package-lock.json', '.opencode/bun.lock', 'auth.json') |
            Set-Content -Path $vaultIgnore -Encoding UTF8
    }
    Write-Ok '笔记库结构与技能已就绪'
}

# ---------------------------------------------------------------------------
# 4) 可选：初始化 git 私有同步
# ---------------------------------------------------------------------------
function Init-Git {
    if (Test-Path (Join-Path $VaultPath '.git')) { Write-Ok 'git 仓库已存在，跳过'; return }
    if (-not (Test-Cmd git)) { Write-Warn '未安装 git，跳过笔记库版本管理（可选）'; return }
    Push-Location $VaultPath
    try {
        git init -q
        if ($GitRemote) {
            git remote add origin $GitRemote
            Write-Ok "已关联私有远端: $GitRemote（推送时用 用户名 + PAT 鉴权，切勿设为公开仓库）"
        } else {
            Write-Info '未提供 -GitRemote，已建本地仓库；以后可手动 git remote add origin <私有地址>'
        }
    } finally { Pop-Location }
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
Write-Host ''
Write-Host '=== Obsidian 私人记事本 · 一键装机器 ===' -ForegroundColor Magenta
Write-Host ''

Install-Obsidian
Install-Opencode
Deploy-Vault
Init-Git

Write-Host ''
Write-Ok '全部完成！下一步：'
Write-Host ("  1) cd `"$VaultPath`"") -ForegroundColor Gray
Write-Host '  2) opencode' -ForegroundColor Gray
Write-Host '  3) 在 opencode 里执行 /connect 选 OpenCode Go 粘贴你的 API key，再用 /models 选模型' -ForegroundColor Gray
Write-Host '  4) 试试 /daily 记录今天，或 /note <主题> 新建笔记' -ForegroundColor Gray
Write-Host ''
