@echo off
cd /d "%~dp0"
py -X utf8 agent.py --engine ollama
pause
