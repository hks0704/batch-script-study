@echo off
setlocal enabledelayedexpansion

cd /d "%~dp0"

set /p fileName=실행하려는 JAR 파일의 이름을 입력해주세요.

set fileFullName=%fileName%.jar

if exist %fileFullName% (
    echo %fileFullName% 실행 중...
    java -jar %fileFullName% > startup.log
) else (
    echo 오류: %fileFullName% 파일을 찾을 수 없습니다.
)

pause