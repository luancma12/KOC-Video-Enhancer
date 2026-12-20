param(
    [string]$Video,
    [string]$Preset = "$PSScriptRoot\Natural.json",
    [string]$App
)
$ErrorActionPreference = 'Stop'
if (!$App) {
    $App = @(
        "$env:LOCALAPPDATA\Programs\Open Video Enhancer\open_video_enhancer.exe"
        "$env:ProgramFiles\Open Video Enhancer\open_video_enhancer.exe"
    ) | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } | Select-Object -First 1
}
if (!$App) { throw 'Cần cài Open Video Enhancer hoặc chỉ định đường dẫn bằng -App.' }

# Đọc lại cấu hình mỗi lần chạy.
$Preset = (Get-Item -LiteralPath $Preset).FullName
$config = Get-Content -LiteralPath $Preset -Raw -Encoding UTF8 | ConvertFrom-Json
if (!$config -or $config -isnot [pscustomobject]) { throw 'Cấu hình phải là một đối tượng JSON.' }

if (!$Video) {
    Add-Type -AssemblyName System.Windows.Forms
    $dialog = New-Object System.Windows.Forms.OpenFileDialog
    try {
        $dialog.Title = 'KOC • Chọn một video'
        $dialog.Filter = 'Video|*.mp4;*.mov;*.m4v;*.mkv;*.avi;*.webm|Tất cả|*.*'
        if ($dialog.ShowDialog() -ne 'OK') { return }
        $Video = $dialog.FileName
    } finally { $dialog.Dispose() }
}
$clip = Get-Item -LiteralPath $Video
if ($clip.PSIsContainer) { throw 'Hãy chọn một file video.' }
$temp = Join-Path $clip.DirectoryName ("koc-" + [guid]::NewGuid() + ".mp4")
try {
    Write-Host "Đang xử lý $($clip.Name)..."
    $arguments = '-s "{0}" -o "{1}" "{2}"' -f $Preset, $temp, $clip.FullName
    $job = Start-Process -FilePath $App -ArgumentList $arguments -NoNewWindow -Wait -PassThru
    if ($job.ExitCode -ne 0 -or !(Test-Path -LiteralPath $temp) -or !(Get-Item -LiteralPath $temp).Length) {
        throw "Xuất video thất bại. Mã thoát $($job.ExitCode)"
    }
    # File.Move bảo vệ file đã có kể cả khi hai lần xuất kết thúc cùng lúc.
    $base = Join-Path $clip.DirectoryName ($clip.BaseName + '_KOC')
    $dest = "$base.mp4"
    for ($i = 2; Test-Path -LiteralPath $dest; $i++) { $dest = "${base}_$i.mp4" }
    [IO.File]::Move($temp, $dest)
    Write-Host "Đã lưu $dest"
} finally {
    if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp }
}
