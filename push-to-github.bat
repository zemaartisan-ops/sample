@echo off
cd /d "%~dp0"
git push -u origin main
if errorlevel 1 (
  echo Create empty repo first: https://github.com/new ^(zemaartisan-ops / sample^)
  pause
  exit /b 1
)
echo Done: https://github.com/zemaartisan-ops/sample
