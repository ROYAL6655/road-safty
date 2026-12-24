@echo off
set "PATH=C:\Program Files\nodejs;%PATH%"
cd /d "%~dp0"
echo Starting RoadGuard AI on http://localhost:3000 ...
start "" http://localhost:3000
npm.cmd run start
