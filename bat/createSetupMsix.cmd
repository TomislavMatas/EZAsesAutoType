:: -- 
:: -- File: "createSetupMsix.cmd"
:: -- 
:: -- Builds the signed setup package "EZAsesAutoType-Setup.msix" with
:: -- the project "EZAsesAutoTypeMSIX.wapproj". 
:: -- Output: "src\EZAsesAutoTypeMSIX\bin\Release\EZAsesAutoType-Setup.msix"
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
set "WAP_DIR=%PROJECT_ROOT%\src\EZAsesAutoTypeMSIX"
set "WAP_PROJECT=%WAP_DIR%\EZAsesAutoTypeMSIX.wapproj"
set "CSPROJ=%PROJECT_ROOT%\src\EZAsesAutoType\EZAsesAutoType.csproj"
set "PFX_FILE=%PROJECT_ROOT%\cert\MatasConsultingSelfSigned.pfx"
set "MSIX_FILE=%WAP_DIR%\bin\%CONFIGURATION%\EZAsesAutoType-Setup.msix"

if not exist "%VSWHERE_EXE%" (
  echo "%VSWHERE_EXE%" DOES NOT EXIST
  goto failure
)

:: -- locate MSBuild.exe of the latest Visual Studio installation
set "MSBUILD_EXE="
for /f "usebackq delims=" %%i in (`"%VSWHERE_EXE%" -latest -requires Microsoft.Component.MSBuild -find MSBuild\**\Bin\MSBuild.exe`) do set "MSBUILD_EXE=%%i"
if "%MSBUILD_EXE%" == "" (
  echo MSBuild.exe NOT FOUND
  goto failure
)

if not exist "%WAP_PROJECT%" (
  echo "%WAP_PROJECT%" DOES NOT EXIST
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
if exist "%MSIX_FILE%" del /F /Q "%MSIX_FILE%"

@echo on
dotnet restore --force "%CSPROJ%"
@if errorlevel 1 @(
  @echo restore failed
  @goto failure
)

"%MSBUILD_EXE%" "%WAP_PROJECT%" /t:Restore /p:Configuration=%CONFIGURATION% /p:Platform=x64
@if errorlevel 1 @(
  @echo msbuild restore failed
  @goto failure
)

"%MSBUILD_EXE%" "%WAP_PROJECT%" /p:Configuration=%CONFIGURATION% /p:Platform=x64 /p:AppxBundle=Never /p:AppxBundlePlatforms=x64 /p:UapAppxPackageBuildMode=SideloadOnly /p:AppxPackageSigningEnabled=true /p:PackageCertificateKeyFile="%PFX_FILE%" /p:PackageCertificatePassword=%PFX_FILE_PASSWORD%
@if errorlevel 1 @(
  @echo msbuild failed
  @goto failure
)
@echo off

if not exist "%MSIX_FILE%" (
  echo "%MSIX_FILE%" WAS NOT CREATED
  goto failure
)

echo OK: "%MSIX_FILE%"
@goto done

:failure
 @pause

:done
