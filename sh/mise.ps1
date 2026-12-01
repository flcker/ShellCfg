################################################################################
# mise 配置
# 将 mise 全局配置目录指向 submodule/mise：
#   - mise.toml        共享清单（随本仓库同步）
#   - config.local.toml 设备私有依赖（.gitignore 排除，不提交）
# 仅当 submodule 已初始化、目录存在时才设置，否则回落默认 ~/.config/mise/。

$profileRoot = Split-Path $PSScriptRoot -Parent
$miseDir = Join-Path $profileRoot "submodule\mise"
if (Test-Path $miseDir) {
    $env:MISE_CONFIG_DIR = $miseDir
}

# ── activate ─────────────────────────────────────────────────────────────────
# 原在 $PROFILE 末尾，迁入此处集中管理；须在 PATH 相关配置之后加载。
if ((Get-Command "mise" -ErrorAction SilentlyContinue)) {
    if (-not (Test-Path variable:global:__HerdrOriginalPrompt)) {
        $global:__HerdrOriginalPrompt = $null
    }
    (&mise activate pwsh) | Out-String | Invoke-Expression
}
