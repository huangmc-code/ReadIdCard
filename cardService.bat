@echo off
chcp 65001 >nul
set SERVICE_EXE=card-proxy-service.exe

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo 请以管理员身份运行
    pause
    exit /b 1
)

if "%1"=="" goto usage
if /i "%1"=="install" goto install
if /i "%1"=="uninstall" goto uninstall
if /i "%1"=="start" goto start
if /i "%1"=="stop" goto stop
if /i "%1"=="restart" goto restart
if /i "%1"=="status" goto status
goto usage

:install
"%SERVICE_EXE%" install
echo 服务安装完成，开机自启已启用
goto end

:uninstall
"%SERVICE_EXE%" stop >nul 2>&1
"%SERVICE_EXE%" uninstall
echo 服务已卸载
goto end

:start
"%SERVICE_EXE%" start
goto end

:stop
"%SERVICE_EXE%" stop
goto end

:restart
"%SERVICE_EXE%" restart
goto end

:status
"%SERVICE_EXE%" status
goto end

:usage
echo 用法: cardService.bat [install^|uninstall^|start^|stop^|restart^|status]
pause

:end