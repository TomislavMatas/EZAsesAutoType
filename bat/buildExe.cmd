:: --
:: -- File: "buildExe.cmd"
:: --
:: -- Builds "EZAsesAutoType.exe".
:: --
:: -- Arguments: %1 = Configuration (optional, default "Release").
:: --
:: -- Revision History
:: -- 2026/12/13:TomislavMatas: Version "4.156.0"
:: -- * Initial version.

@echo off
setlocal

set "CONFIGURATION=%~1"
if "%CONFIGURATION%" == "" set "CONFIGURATION=Release"

set "PROJECT_ROOT=%~dp0.."
set "CSPROJ=%PROJECT_ROOT%\src\EZAsesAutoType\EZAsesAutoType.csproj"

@echo on
dotnet build "%CSPROJ%" -c "%CONFIGURATION%"
@if errorlevel 1 @(
  @echo build failed
  @exit /b 1
)
@echo off

echo OK
exit /b 0
