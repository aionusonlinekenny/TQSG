@ECHO OFF
TITLE TQSG Online by toandaik
COLOR A
set "file=engine.exe"
for /f "delims=" %%I in ("%file%") do set "image=%%~nxI"
:begin
tasklist|find /i "%image%"
if "%errorlevel%"=="1" start "" "%file%"
goto begin