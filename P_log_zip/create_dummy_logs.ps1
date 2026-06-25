
$baseDate = Get-Date
$daysBefore = 7
$daysAfter = 7
$logDir = ".\logs"

# function New-SampleLogs {
#     param(
#         [int]$BeforeDays = 7,
#         [int]$AfterDays = 7,
#     )

#     $baseDate = Get-Date

#     for ($i=-$BeforeDays; $i -le $AfterDays; $i++) {
#         # ...
#     }
# }
# New-SampleLogs

if (-not (Test-Path $logDir)) {
    New-Item -ItemType Directory -Path $logDir | Out-Null
} else {
    Write-Output "New-Item : directory already exists"
}

# 실행 날짜를 기준으로 이전 7일부터 이후 7일까지 샘플 로그 생성

# ex: app-20250601.log
for ($i = -$daysBefore; $i -le $daysAfter; $i++) {

    $currDate = $baseDate.AddDays($i)
    $fileName = "app-{0}.log" -f $currDate.ToString("yyyyMMdd")
    $filePath = Join-Path $logDir $fileName
    
    $file = New-Item `
        -Path $filePath `
        -ItemType File `
        -Force
    
    $file.CreationTime = $currDate
    $file.LastWriteTime = $currDate
    $file.LastAccessTime = $currDate

    Set-Content $filePath @"
[$currDate] INFO Application Started
[$currDate] INFO User Login
[$currDate] ERROR Database Timeout
"@

    Write-Host "Created: $fileName"
}

pause