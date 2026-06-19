@echo off
REM 루프문에서 변하는 변수값 갱신
setlocal enabledelayedexpansion

cd /d "%~dp0"

set "fileCnt=0"

REM backup 폴더 생성
if not exist "backup" (
    mkdir "backup"
)

REM 로그 파일 이동
for %%f in (*.log) do (
    echo Moving: %%f
    move "%%f" "backup" >nul
    set /a fileCnt+=1
)

echo.
echo Total moved log files: !fileCnt!
echo.

pause
