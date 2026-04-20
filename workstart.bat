
@echo off
:: ==========================================
:: Daily Workspace Startup Script
:: Edit the URLs below to match your workflow
:: ==========================================

echo Starting daily workspace...
:: Core systems
start https://company.service-now.com/
start https://wiki.company.local/

:: Short pause to prevent browser freeze and let SSO token load
timeout /t 3 >nul

:: Security and monitoring
start https://passwords.company.local/

timeout /t 3 >nul
start https://wallboard.company.local/

:: Long pause before opening the final dashboard (e.g., waiting for VPN)
timeout /t 30 >nul
start https://monitoring.company.local/

echo All systems go master!