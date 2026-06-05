del mongod.lock
tasklist | find "mongod"
if ERRORLEVEL 1 start "MongoDB" mongod.exe -dbpath .