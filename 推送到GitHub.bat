@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ============================================
echo   漫剧爆款工厂 - 一键推送到 GitHub
echo ============================================
echo.
echo 使用前准备（二选一）：
echo   A. 在 GitHub 网页手动建一个空仓库，名字随意（如 manju-hook-studio）
echo   B. 在本机安装 Git 并登录 GitHub 凭证
echo.

set /p REPO_URL="请输入你的 GitHub 仓库地址（https://github.com/用户名/仓库名.git）："

if "%REPO_URL%"=="" (
  echo [错误] 没有输入仓库地址，已取消。
  pause
  exit /b 1
)

echo.
echo [1/4] 初始化本地仓库...
git init
if errorlevel 1 goto fail

echo [2/4] 添加文件...
git add .
if errorlevel 1 goto fail

echo [3/4] 提交...
git config user.name "huan-ying"
git config user.email "huan-ying@users.noreply.github.com"
git commit -m "feat: 漫剧爆款工厂 - 免费公共品脚本引擎"
if errorlevel 1 goto fail

echo [4/4] 推送到 GitHub...
git branch -M main
git remote remove origin 2>nul
git remote add origin "%REPO_URL%"
git push -u origin main
if errorlevel 1 goto fail

echo.
echo ============================================
echo   推送完成！去 GitHub 刷新仓库即可看到。
echo ============================================
pause
exit /b 0

:fail
echo.
echo [失败] 推送未成功。常见原因：
echo   1. 本机未配置 GitHub 凭证（需先 git config 或用 GitHub Desktop 登录）
echo   2. 仓库地址填错，或仓库不是空的（有冲突）
echo   3. 网络问题
pause
exit /b 1
