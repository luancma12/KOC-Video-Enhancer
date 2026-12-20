@echo off
cd /d "%~dp0"
echo Use a COPY of your project. After pressing a key, switch to CapCut in 6 seconds.
pause
py -X utf8 agent.py --engine ollama --auto --steps 4
pause
