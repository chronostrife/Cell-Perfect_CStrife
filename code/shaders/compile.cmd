@echo off
setlocal

set "GLSLC=glslc"
if defined VULKAN_SDK set "GLSLC=%VULKAN_SDK%\Bin\glslc.exe"

if not defined VULKAN_SDK (
    where glslc >nul 2>nul
    if errorlevel 1 (
        echo glslc was not found. Add the Vulkan SDK Bin folder to PATH or set VULKAN_SDK.
        exit /b 1
    )
)

"%GLSLC%" -fshader-stage=frag -std=450core "%~dp0SpiritBombLight.frag" -o "%~dp0SpiritBombLight.frag.spv"
if errorlevel 1 (
    echo Failed to compile SpiritBombLight.frag.
    exit /b 1
)

echo Built "%~dp0SpiritBombLight.frag.spv"
