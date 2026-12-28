@echo off
setlocal EnableExtensions

set "PLUGIN_DIR="

rem Prefer the newest installed SketchUp version.
for %%V in (2026 2025 2024 2023 2022 2021 2020 2019 2018 2017 2016 2015 2014) do (
    if not defined PLUGIN_DIR if exist "%APPDATA%\SketchUp\SketchUp %%V\SketchUp\Plugins\" (
        set "PLUGIN_DIR=%APPDATA%\SketchUp\SketchUp %%V\SketchUp\Plugins"
        set "SKETCHUP_VERSION=%%V"
    )
)

if not defined PLUGIN_DIR (
    echo No supported SketchUp installation was found.
    echo Checked SketchUp versions 2014 through 2026.
    exit /b 1
)

if not exist "%~dp0SU2XPlane.rb" (
    echo SU2XPlane.rb was not found next to this installer.
    exit /b 1
)

if not exist "%~dp0SU2XPlane\" (
    echo The SU2XPlane source folder was not found next to this installer.
    exit /b 1
)

echo Installing SketchUp2XPlane into SketchUp %SKETCHUP_VERSION%...
xcopy /E /I /Y /G "%~dp0SU2XPlane\*" "%PLUGIN_DIR%\SU2XPlane\" >nul
if errorlevel 1 (
    echo Failed to copy the SU2XPlane folder.
    exit /b 1
)

copy /Y "%~dp0SU2XPlane.rb" "%PLUGIN_DIR%\SU2XPlane.rb" >nul
if errorlevel 1 (
    echo Failed to copy SU2XPlane.rb.
    exit /b 1
)

echo Installation complete.
echo Restart SketchUp before using the extension.
exit /b 0
