@echo off
setlocal

cd /d "%~dp0"

set /p fileName=실행할 JAR 파일명을 입력하세요:

rem 확장자명(jar)까지 같이 입력했을 경우도 고려

for %%F in ("%fileName%") do (
    if /i "%%~xF"==".jar" (
        set "fileFullName=%fileName%"
    ) else (
        set "fileFullName=%fileName%.jar"
    )
)

rem >nul 을 활용해 수행 결과는 버림

java -version >nul 2>&1
if errorlevel 1 (
    echo Java가 설치되어 있지 않습니다.
    exit /b
)

rem 파일명 공백을 고려하기 위해 ""로 감싸기
if exist "%fileFullName%" (
    echo %fileFullName% 실행 중...

    echo ============================= >> startup.log
    echo [%date% %time%] Start >> startup.log

    rem 2>&1 : stderr를 stdout과 같은 곳에 출력(실행 실패시 오류도 출력)
    rem >> 를 활용해 로그 내용을 누적해서 기록
    java -Xms512m -Xmx1024m -jar "%fileFullName%" >> startup.log 2>&1
) else (
    echo 오류: %fileFullName% 파일을 찾을 수 없습니다.
)

if errorlevel 1 (
    echo 애플리케이션이 비정상 종료되었습니다.
) else (
    echo 애플리케이션이 정상 종료되었습니다.
)

pause