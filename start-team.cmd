@echo off
rem Opens one Windows Terminal window with a pane for each agent.
rem First time only: run "claude" in this folder and accept the trust question.
setlocal
cd /d "%~dp0"

where git >nul 2>nul || (echo Git is missing. Get it from https://git-scm.com/downloads/win & pause & exit /b 1)
where claude >nul 2>nul || (echo Claude Code is missing. See docs\team-guide.md & pause & exit /b 1)
where wt >nul 2>nul || (echo Windows Terminal is missing. Get it from the Microsoft Store. & pause & exit /b 1)

rem Layout:  lead    engineer
rem          artist  qa
start "" wt -d "%CD%" --title lead --suppressApplicationTitle cmd /k claude --agent lead --name lead ; split-pane -V -d "%CD%" --title engineer --suppressApplicationTitle cmd /k claude --agent engineer --name engineer --worktree engineer ; split-pane -H -d "%CD%" --title qa --suppressApplicationTitle cmd /k claude --agent qa --name qa --worktree qa ; move-focus left ; split-pane -H -d "%CD%" --title artist --suppressApplicationTitle cmd /k claude --agent artist --name artist --worktree artist
