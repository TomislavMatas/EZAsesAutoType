:: -- 
:: -- File: "createSetupMsi.cmd"
:: -- 
:: -- Builds the signed setup package "EZAsesAutoType-Setup.msi" with
:: -- the project "EZAsesAutoTypeSetup.vdproj". Steps:
:: -- 1) Build "EZAsesAutoType.exe" and sign it.
:: -- 2) Build the setup project (platform "Any CPU", see its README.md).
:: -- 3) Sign the msi file.
:: -- Output: "src\EZAsesAutoTypeSetup\bin\Release\EZAsesAutoType-Setup.msi"
:: -- 
:: -- Requires extension "Microsoft Visual Studio Installer Projects"
:: -- and the Windows SDK "signtool.exe".
:: -- 
:: -- Arguments: %1 = Configuration (optional, default "Release").
:: --            %2 = pfx file password (optional, prompted if missing).
:: -- 
:: -- Revision History
:: -- 2026/12/13:TomislavMatas: Version "4.156.0"
:: -- * Initial version.
:: --

@echo off
setlocal

set "CONFIGURATION=%1"
set "PFX_FILE_PASSWORD=%~2"
if "%CONFIGURATION%" == "" set "CONFIGURATION=Release"

set "PROJECT_ROOT=%~dp0.."
set "VSWHERE_EXE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
set "SIGNTOOL_EXE=C:\Program Files (x86)\Windows Kits\10\App Certification Kit\signtool.exe"
set "CSPROJ=%PROJECT_ROOT%\src\EZAsesAutoType\EZAsesAutoType.csproj"
set "EXE_FILE=%PROJECT_ROOT%\src\EZAsesAutoType\bin\%CONFIGURATION%\net10.0-windows10.0.26100.0\EZAsesAutoType.exe"
set "SETUP_PROJECT=%PROJECT_ROOT%\src\EZAsesAutoTypeSetup\EZAsesAutoTypeSetup.vdproj"
set "PFX_FILE=%PROJECT_ROOT%\cert\MatasConsultingSelfSigned.pfx"
set "MSI_FILE=%PROJECT_ROOT%\src\EZAsesAutoTypeSetup\bin\%CONFIGURATION%\EZAsesAutoType-Setup.msi"

if not exist "%VSWHERE_EXE%" (
  echo "%VSWHERE_EXE%" DOES NOT EXIST
  goto failure
)

if not exist "%SIGNTOOL_EXE%" (
  echo "%SIGNTOOL_EXE%" DOES NOT EXIST
  goto failure
)

:: -- locate devenv.com of the latest Visual Studio installation
:: -- (vdproj can NOT be built with MSBuild)
set "DEVENV_COM="
for /f "usebackq delims=" %%i in (`"%VSWHERE_EXE%" -latest -property productPath`) do set "DEVENV_COM=%%~dpni.com"
if "%DEVENV_COM%" == "" (
  echo devenv.com NOT FOUND
  goto failure
)
if not exist "%DEVENV_COM%" (
  echo "%DEVENV_COM%" DOES NOT EXIST
  goto failure
)

if not exist "%SETUP_PROJECT%" (
  echo "%SETUP_PROJECT%" DOES NOT EXIST
  goto failure
)

if not exist "%PFX_FILE%" (
  echo "%PFX_FILE%" DOES NOT EXIST
  goto failure
)

if "%PFX_FILE_PASSWORD%" == "" set /P "PFX_FILE_PASSWORD=pfx file password : "
if "%PFX_FILE_PASSWORD%" == "" (
  echo NO PASSWORD ENTERED
  goto failure
)

:: -- remove stale output, so that a failed build can not go unnoticed
if exist "%MSI_FILE%" del /F /Q "%MSI_FILE%"

@echo on
dotnet restore --force "%CSPROJ%"
@if errorlevel 1 @(
  @echo restore failed
  @goto failure
)

dotnet build "%CSPROJ%" -c %CONFIGURATION% --no-restore
@if errorlevel 1 @(
  @echo build failed
  @goto failure
)
@echo off

if not exist "%EXE_FILE%" (
  echo "%EXE_FILE%" WAS NOT CREATED
  goto failure
)

@echo on
"%SIGNTOOL_EXE%" sign /f "%PFX_FILE%" /p %PFX_FILE_PASSWORD% /fd SHA256 "%EXE_FILE%"
@if errorlevel 1 @(
  @echo exe code signage failed
  @goto failure
)

"%DEVENV_COM%" "%SETUP_PROJECT%" /Build "%CONFIGURATION%|Any CPU"
@if errorlevel 1 @(
  @echo setup build failed
  @goto failure
)
@echo off

if not exist "%MSI_FILE%" (
  echo "%MSI_FILE%" WAS NOT CREATED
  goto failure
)

@echo on
"%SIGNTOOL_EXE%" sign /f "%PFX_FILE%" /p %PFX_FILE_PASSWORD% /fd SHA256 "%MSI_FILE%"
@if errorlevel 1 @(
  @echo msi code signage failed
  @goto failure
)
@echo off

echo OK: "%MSI_FILE%"
@goto done

:failure
 @pause

:done
