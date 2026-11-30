@echo off
rem Builds GearHideWheel.asi (Release) with Visual Studio 2022's bundled CMake + Ninja.
setlocal
set VS=C:\Program Files\Microsoft Visual Studio\2022\Community
rem (else any install with the C++ tools, e.g. the Build Tools)
if not exist "%VS%\VC\Auxiliary\Build\vcvars64.bat" for /f "usebackq delims=" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set "VS=%%i"
call "%VS%\VC\Auxiliary\Build\vcvars64.bat" >nul || exit /b 1
set PATH=%VS%\Common7\IDE\CommonExtensions\Microsoft\CMake\CMake\bin;%VS%\Common7\IDE\CommonExtensions\Microsoft\CMake\Ninja;%PATH%
cd /d "%~dp0"
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release || exit /b 1
cmake --build build --target GearHideWheel || exit /b 1
echo Built: %~dp0build\GearHideWheel.asi
