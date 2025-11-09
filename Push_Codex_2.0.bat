@echo off
:: ===============================================================
:: Push Codex 2.0 Repository to GitHub (Full Auto-Setup)
:: ===============================================================
setlocal
set REPO=%~dp0
cd /d "%REPO%"

:: Path to Git Bash (update if Git installed elsewhere)
set GIT_BASH="C:\Program Files\Git\bin\bash.exe"
set SCRIPT="push_codex2_update.sh"
set GITHUB_REPO="https://github.com/amahnir55/VIC_3_CODEX_2.0.git"

echo.
echo ==============================================================
echo   Launching Codex 2.0 Git Push...
echo   Repository: %REPO%
echo ==============================================================

:: --- 1️⃣ Ensure the push script exists ---
if not exist %SCRIPT% (
    echo #!/usr/bin/env bash> %SCRIPT%
    echo git add codex_original VIC_3_CODEX_2.0_V_0 VIC_3_CODEX_2.0_V_1 CODEX_2.0_PROJECT_GUIDE.txt GPT_FIX_LOG.txt>> %SCRIPT%
    echo git commit -m "Codex 2.0: add/update all phases and logs">> %SCRIPT%
    echo git push>> %SCRIPT%
    echo git tag codex2.0_v1>> %SCRIPT%
    echo git push --tags>> %SCRIPT%
    echo echo "✅ Codex 2.0 successfully pushed to GitHub!">> %SCRIPT%
    echo.
    echo Created missing push script: %SCRIPT%
)

:: --- 2️⃣ If .git missing, initialize repo automatically ---
if not exist ".git" (
    echo.
    echo ⚙️  No Git repo found — initializing new one...
    %GIT_BASH% --login -i -c ^
    "git init && \
     git remote add origin %GITHUB_REPO% && \
     git add . && \
     git commit -m 'Initial full Codex 2.0 project upload' && \
     git branch -M main && \
     git push -u origin main && \
     echo '✅ Repository initialized and first push complete!'; exec bash"
    pause
    endlocal
    exit /b
)

:: --- 3️⃣ Run the normal push script inside Git Bash ---
%GIT_BASH% --login -i -c "bash %SCRIPT%; exec bash"

echo.
pause
endlocal
