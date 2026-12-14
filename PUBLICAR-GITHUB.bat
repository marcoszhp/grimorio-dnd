@echo off
setlocal
cd /d "%~dp0"
where git >nul 2>nul || (echo Instale o Git: winget install --id Git.Git -e & pause & exit /b 1)
where gh >nul 2>nul || (echo Instale o GitHub CLI: winget install --id GitHub.cli -e & pause & exit /b 1)
gh auth status >nul 2>nul || gh auth login --hostname github.com --git-protocol https --web
if errorlevel 1 goto fail
for /f "delims=" %%i in ('gh api user --jq .login') do set "OWNER=%%i"
if /i not "%OWNER%"=="marcoszhp" (echo Conta incorreta: %OWNER%. Entre como marcoszhp. & pause & exit /b 1)
gh repo view marcoszhp/grimorio-dnd >nul 2>nul
if not errorlevel 1 (echo O repositorio ja existe. Nada foi sobrescrito. & pause & exit /b 1)
if exist .git (echo Pasta ja possui historico Git. Use uma nova extracao do ZIP. & pause & exit /b 1)
gh auth setup-git || goto fail
git init -b main || goto fail
git add index.html app.js data.js rules.js style.css tests.js assets .nojekyll .gitignore README.md AGENTS.md DESIGN.md RULES.md SOURCES.md PUBLICAR-GITHUB.bat || goto fail
git -c user.name=marcoszhp -c user.email=230232695+marcoszhp@users.noreply.github.com commit -m "Publica Grimorio DnD 5e" || goto fail
gh repo create marcoszhp/grimorio-dnd --public --source=. --remote=origin --push || goto fail
gh api --method POST repos/marcoszhp/grimorio-dnd/pages -f "source[branch]=main" -f "source[path]=/" >nul
if errorlevel 1 (
 echo Repositorio publicado. Ative Pages manualmente na pagina aberta.
 start "" "https://github.com/marcoszhp/grimorio-dnd/settings/pages"
 pause
 exit /b 1
)
echo Pages configurado. Acompanhe a compilacao em:
echo https://github.com/marcoszhp/grimorio-dnd/actions
echo URL esperada: https://marcoszhp.github.io/grimorio-dnd/
pause
exit /b 0
:fail
echo Falha na publicacao. Confira a mensagem acima antes de tentar novamente.
pause
exit /b 1
