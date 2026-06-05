del mongod.lock
tasklist | find "mongod"
if ERRORLEVEL 1 start mongod.exe ¨Cbind_ip 0.0.0.0
if ERRORLEVEL 1 start mongod.exe -dbpath .