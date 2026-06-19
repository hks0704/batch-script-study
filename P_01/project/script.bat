@echo off
cd /d %~dp0

set "fileCnt=0"
set "filePath=%~dp0backup"

@rem backup 폴더가 없으면 생성한다
IF EXIST backup (
    echo backup 파일이 이미 존재!
) else (
    mkdir backup
    echo backup 파일 생성!!
)

@rem 현재 폴더에서 .log 확장자를 가진 파일 찾기
FOR %%f IN (*.log) DO (
    set /a fileCnt+=1
    @rem 찾은 파일 이동
    move %%f %filePath%
    @REM echo log file: %%f
)

@rem 이동한 파일 개수 출력
echo founded files: %fileCnt%

@pause