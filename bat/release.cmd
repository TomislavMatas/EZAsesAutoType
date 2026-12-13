:: -- 
:: -- File: "release.cmd"
:: -- 
:: -- Arguments: %1 = VersionLabel (optional). If no value has been 
:: --            supplied, user will be prompted to enter a value.
:: --            %2 = pfx file password (optional). If no value has been 
:: --            supplied, user will be prompted to enter a value.
:: -- 
:: -- Revision History
:: -- 2026/12/13:TomislavMatas: Version "4.156.0"
:: -- * Always compile app exe from current source before creating packages.
:: -- * Add optional argument %2 "pfx file password" and pass it on to
:: --   "signReleaseBinaries.cmd", "createSetupMsi.cmd" and "createSetupMsix.cmd".
:: -- * Always perform build MSI and MSIX from current source before creating packages.
:: -- * Renamed this file from "createReleasePackage.cmd" to "release.cmd".
:: -- * Set "VersionLabelDefault=4.156.0"
:: -- * Set "PORTABLE_BIN_PATH=%PROJECT_ROOT%\src\EZAsesAutoType\bin\Release\net10.0-windows10.0.26100.0".
:: -- * Copy "EZAsesAutoType-Setup.msix" to "%RELEASE_DIR%" also
:: -- 2024/11/22:TomislavMatas: webdriver/131 Version "1.131.1"
:: -- * Change path from "net8.0-windows" to "net8.0-windows10.0.26100.0".
:: -- 2024/09/26:TomislavMatas: webdriver/129 Version "1.129.0"
:: -- * set "VersionLabelDefault=1.129.0".
:: -- * Implement usage of variable "VersionLabelDefault".
:: -- 2024/07/04:TomislavMatas: webdriver/126 Version "1.126.2"
:: -- * Initial version.
:: --

@echo off
setlocal
set "VersionLabelDefault=4.156.0"
  
:: cast batch file input arguments to variables with reasonable name.
set "VersionLabel=%1"
if "%VersionLabel%" == "" (
	echo VersionLabel: ^(hit enter for default %VersionLabelDefault%^) :
	set /P "VersionLabel="
)

if "%VersionLabel%" == "" (
	set "VersionLabel=%VersionLabelDefault%"
)

set "PFX_FILE_PASSWORD=%~2"
if "%PFX_FILE_PASSWORD%" == "" set /P "PFX_FILE_PASSWORD=pfx file password : "
if "%PFX_FILE_PASSWORD%" == "" (
  echo NO PASSWORD ENTERED
  goto failure
)

set "PROJECT_ROOT=%~dp0.."
set "BUILD_EXE_BAT=%PROJECT_ROOT%\bat\buildExe.cmd"
set "CREATE_MSI_BAT=%PROJECT_ROOT%\bat\createSetupMsi.cmd"
set "CREATE_MSIX_BAT=%PROJECT_ROOT%\bat\createSetupMsix.cmd"
set "SIGNAGE_BAT=%PROJECT_ROOT%\bat\signReleaseBinaries.cmd"
set "PORTABLE_BIN_PATH=%PROJECT_ROOT%\src\EZAsesAutoType\bin\Release\net10.0-windows10.0.26100.0"
set "SETUP_MSI_FILE=%PROJECT_ROOT%\src\EZAsesAutoTypeSetup\bin\Release\EZAsesAutoType-Setup.msi"
set "SETUP_MSIX_FILE=%PROJECT_ROOT%\src\EZAsesAutoTypeMSIX\bin\Release\EZAsesAutoType-Setup.msix"
set "RELEASE_DIR=%PROJECT_ROOT%\bin\release"

if not exist "%BUILD_EXE_BAT%" (
  echo "%BUILD_EXE_BAT%" DOES NOT EXIST
  goto failure
)

if not exist "%SIGNAGE_BAT%" (
  echo "%SIGNAGE_BAT%" DOES NOT EXIST
  goto failure
)

if not exist "%PORTABLE_BIN_PATH%" (
  echo "%PORTABLE_BIN_PATH%" DOES NOT EXIST
  goto failure
)

if not exist "%SETUP_MSI_FILE%" (
  echo "%SETUP_MSI_FILE%" DOES NOT EXIST
  goto failure
)

mkdir "%RELEASE_DIR%" 1>nul 2>nul
if not exist "%RELEASE_DIR%" (
  echo "%RELEASE_DIR%" DOES NOT EXIST
  goto failure
)

:: -- Always compile app exe from current source before creating packages.
@call "%BUILD_EXE_BAT%" Release
@echo off

:: -- make sure that the binaries have been signed
@call "%SIGNAGE_BAT%" "%PFX_FILE_PASSWORD%"
@echo off

:: -- The portable package is basically a zip file containing the build output.
:: -- Create the zip file in a dedicated release directory.
echo create portable package zip file ...
set "ZIP_FILE=%RELEASE_DIR%\EZAsesAutoType-Portable-%VersionLabel%.zip"
set "ZIP_CMD=powershell.exe -command"
set "ZIP_ARG=Compress-Archive -CompressionLevel Optimal "
set "ZIP_ARG=%ZIP_ARG% -DestinationPath \"%ZIP_FILE%\" "
set "ZIP_ARG=%ZIP_ARG% -Path \"%PORTABLE_BIN_PATH%\" "
set "ZIP_ARG=%ZIP_ARG% -Force "
@echo on
%ZIP_CMD% %ZIP_ARG%
@if ERRORLEVEL 1 @(
  @echo creation of zip file "%ZIP_FILE%" FAILED
  @goto failure
)
@echo OK
@echo off

echo create setup msi file ...
@call "%CREATE_MSI_BAT%" Release "%PFX_FILE_PASSWORD%"

:: -- The Setup msi file should have been created during build 
:: -- _without_ any version label in it's file name.
:: -- Place a copy _with_ version label into dedicated release directory.
echo copy setup msi file ...
set "MSI_FILE=%RELEASE_DIR%\EZAsesAutoType-Setup-%VersionLabel%.msi"
@echo on
copy "%SETUP_MSI_FILE%" "%MSI_FILE%"
@if ERRORLEVEL 1 @(
  @echo creation of setup msi file "%MSI_FILE%" FAILED  
  @goto failure
)
@echo OK
@echo off

echo create setup msix file ...
@call "%CREATE_MSIX_BAT%" Release "%PFX_FILE_PASSWORD%"

:: -- The Setup msix file should have been created during build
:: -- _without_ any version label in it's file name.
:: -- Place a copy _with_ version label into dedicated release directory.
echo copy setup msi file ...
set "MSIX_FILE=%RELEASE_DIR%\EZAsesAutoType-Setup-%VersionLabel%.msix"
@echo on
copy "%SETUP_MSIX_FILE%" "%MSIX_FILE%"
@if ERRORLEVEL 1 @(
  @echo creation of setup msi file "%MSIX_FILE%" FAILED
  @goto failure
)
@echo OK
@echo off


@goto done

:failure
 @pause

:done
