@echo off
setlocal enabledelayedexpansion

for /r lib %%f in (*.dart) do (
    set "filepath=%%f"
    set "relpath=!filepath:%cd%\=!"
    echo // !relpath! > temp.txt
    type "%%f" >> temp.txt
    move temp.txt "%%f" >nul
)

echo Done.
