@echo off
cd /d "%~dp0"
docker run --rm -v "%cd%:/out" filternet-go %*
