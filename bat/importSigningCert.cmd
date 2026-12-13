:: -- 
:: -- File: "importSigningCert.cmd"
:: -- 
:: -- Makes the self signed certificate, which signs 
:: -- "EZAsesAutoType-Setup.msix", trusted on this machine. 
:: -- Steps: 
:: -- 1) prompt for the password of "MatasConsultingSelfSigned.pfx"
:: -- 2) export the public certificate (*.cer, no private key) from the pfx
:: -- 3) import the *.cer into the store "LocalMachine\TrustedPeople"
:: -- Without that, installing the msix fails with error 0x800B010A.
:: -- Requires an elevated command prompt (run as administrator).
:: -- 
:: -- Revision History
:: -- 2026/12/13:TomislavMatas: Version "4.156.0"
:: -- * Export the public certificate from the pfx file.
:: -- * Initial version.
:: --

@echo off
setlocal

set "PROJECT_ROOT=%~dp0.."
set "PFX_FILE=%PROJECT_ROOT%\src\EZAsesAutoTypeMSIX\MatasConsultingSelfSigned.pfx"
set "CER_FILE=%TEMP%\EZAsesAutoType-SigningCert.cer"

net session 1>nul 2>nul
if errorlevel 1 (
  echo ADMINISTRATOR RIGHTS REQUIRED. Run this file from an elevated prompt.
  goto failure
)

if not exist "%PFX_FILE%" (
  echo "%PFX_FILE%" DOES NOT EXIST
  goto failure
)

set /P "PFX_FILE_PASSWORD=pfx file password : "
if "%PFX_FILE_PASSWORD%" == "" (
  echo NO PASSWORD ENTERED
  goto failure
)

del /F /Q "%CER_FILE%" 1>nul 2>nul

:: -- The password is handed over via environment, not via command line.
:: -- Export type "Cert" writes the public part only.
echo export public certificate ...
set "PS_CMD=$c = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2($env:PFX_FILE, $env:PFX_FILE_PASSWORD); "
set "PS_CMD=%PS_CMD% [IO.File]::WriteAllBytes($env:CER_FILE, $c.Export('Cert')); "
set "PS_CMD=%PS_CMD% Write-Host ('Subject: ' + $c.Subject + '  Thumbprint: ' + $c.Thumbprint)"
powershell.exe -NoProfile -NonInteractive -Command "%PS_CMD%"
if errorlevel 1 (
  echo export of public certificate from "%PFX_FILE%" FAILED
  goto failure
)

if not exist "%CER_FILE%" (
  echo "%CER_FILE%" WAS NOT CREATED
  goto failure
)

@echo on
certutil -addstore TrustedPeople "%CER_FILE%"
@if errorlevel 1 @(
  @echo import into LocalMachine\TrustedPeople FAILED
  @goto failure
)
@echo off

del /F /Q "%CER_FILE%" 1>nul 2>nul
echo OK: certificate imported into LocalMachine\TrustedPeople
@goto done

:failure
 @pause

:done
