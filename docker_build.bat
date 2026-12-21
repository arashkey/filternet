@echo off
cd /d "%~dp0"
docker build --build-arg REGISTRY=docker.arvancloud.ir -t filternet-go .
