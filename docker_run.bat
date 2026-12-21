@echo off
cd /d "%~dp0"
rem docker run blocks until the probe finishes, so no wait is needed before opening the report.
docker run --rm -v "%cd%:/out" filternet-go %*
if errorlevel 1 (
    echo docker run failed. Did you run docker_build.bat first?
    pause
    exit /b 1
)
start "" "filternet-report.html"
