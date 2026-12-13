<#
用途：生成发布版。
注意：需要把工程都以release方式编译完成后，再执行这个脚本。
#>

param(
    [ValidateSet('Win32', 'x64', 'ARM64')]
    [string[]]$Platform = @('Win32', 'x64')
)

$ErrorActionPreference = "Stop"
$releaseDir = Join-Path $PSScriptRoot ("Release-" + (Get-Date -Format 'yyyyMMdd-HHmmss'))
$suffixes = @{ Win32 = ''; x64 = '_x64'; ARM64 = '_arm64' }

foreach ($folder in 'disk2vmdk', 'tools') {
    New-Item -ItemType Directory -Path (Join-Path $releaseDir $folder) | Out-Null
}

foreach ($arch in $Platform) {
    $source = Join-Path $PSScriptRoot "build\$arch\Release"
    $suffix = $suffixes[$arch]
    foreach ($name in 'disk2vmdk', 'd2vagent') {
        Copy-Item -LiteralPath "$source\$name$suffix.exe" -Destination "$releaseDir\disk2vmdk"
    }
    foreach ($name in 'bootdump', 'vsscopy') {
        Copy-Item -LiteralPath "$source\$name$suffix.exe" -Destination "$releaseDir\tools"
    }
}

Write-Host $releaseDir

if (!$PSBoundParameters.ContainsKey("Platform")) {
    Write-Host "按任意键退出..."
    cmd /c pause | Out-Null
}
