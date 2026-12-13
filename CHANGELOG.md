# Changelog
All notable changes to this project will be documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [v4.156.0]
* Use `chromedriver.exe@159.0.8154.59`.
* Use `msedgedriver.exe@156.0.4314.140`.
* Use `log4net@3.6.0`.
* Use `Microsoft.Windows.SDK.BuildTools@10.0.28000.3231`.
* Use `System.Text.Json@11.0.1`.
* Use `Selenium.Support@4.55.0`.
* Use `Selenium.WebDriver@4.55.0`.
* Use `System.Management@11.0.1`.
* Remove check for ASES SSO Page, because it is not displayed 
  anymore since ASES v18.
* Establish MSIX build and streamline build and release 
  process using batch files in "bat" directory.

## [v4.155.0]
* Use `chromedriver.exe` version "155.0.8059.39".
* Use `msedgedriver.exe` version "155.0.4283.45".
* Use `Selenium.Support` version "4.51.0".
* Use `Selenium.WebDriver` version "4.51.0".

## [v4.152.1]
* Use `chromedriver.exe` version "152.0.7977.82".
* Use `msedgedriver.exe` version "152.0.4191.100".
* Use `Selenium.Support` version "4.50.0".
* Use `Selenium.WebDriver` version "4.50.0".
* Use `log4net` version "3.5.0".
* Use `System.Management` "10.0.12".
* When creating browser instance, pass the bundled driver directory explicitly
  to prevent the Selenium Manager from attempting an online driver download,
  which can fail on proxy/firewall restricted clients.

## [v4.152.0]
* Use `chromedriver.exe` version "152.0.7977.64".
* Use `msedgedriver.exe` version "152.0.4191.53".
* Use `Selenium.Support` version "4.48.0".
* Use `Selenium.WebDriver` version "4.48.0".
* Use `log4net` version "3.4.0".

## [v4.151.0]
* Use `chromedriver.exe` version "151.0.7922.138".
* Use `msedgedriver.exe` version "151.0.4129.86".
* Use `geckodriver.exe` version "0.37.1".
* Use `Selenium.Support` version "4.47.0".
* Use `Selenium.WebDriver` version "4.47.0".
* Removed legacy "EZAsesAutoTypeSetup.vdproj" from solution
  "EZAsesAutoType-VS2026.sln". Use modern "EZAsesAutoTypeMSIX.wapproj"
  which also supports automated builds for future builds and deployments.

## [v4.150.0]
* Use `chromedriver.exe` version "150.0.7871.129".
* Use `msedgedriver.exe` version "150.0.4078.65".

## [v4.149.0]
* Use `msedgedriver.exe` version "149.0.4022.52".
* Use `chromedriver.exe` version "149.0.7827.53".
* Use `geckodriver.exe` version "0.37.0".

## [v4.148.0]
* Use `msedgedriver.exe` version "148.0.3967.20".
* Use `chromedriver.exe` version "148.0.7778.56".

## [v4.147.0]
* Use `chromedriver.exe` version "147.0.7727.117".
* Use `msedgedriver.exe` version "147.0.3912.86".
* Use `Selenium.Support` version "4.43.0".
* Use `Selenium.WebDriver` version "4.43.0".
* Use `log4net` version "3.3.1".

## [v4.41.1453]
* Use `chromedriver.exe` version "145.0.7632.117".
* Use `msedgedriver.exe` version "145.0.3800.82".
* Use `Selenium.Support` version "4.41.0".
* Use `Selenium.WebDriver` version "4.41.0".
* Use `log4net` version "3.3.0".

## [v4.40.1452]
* Fix waiting for main page in `ASESDoSingleSignOn`.
* Fix Single Sign On (SSO) flow control.

## [v4.40.1451]
* Fix Single Sign On (SSO) flow control.

## [v4.40.1450]
* Use `chromedriver.exe` version "145.0.7632.76".
* Use `msedgedriver.exe` version "145.0.3800.58".
* Use `Selenium.Support` version "4.40.0".
* Use `Selenium.WebDriver` version "4.40.0".
* Add Single Sign On (SSO) support.
* Default WebDriver is "Edge".
* Default To "Use SSO".

## [v4.38.1450]
* Use `chromedriver.exe` version "145.0.7632.45".
* Use `msedgedriver.exe` version "145.0.3800.53".

## [v4.38.1440]
* Use `chromedriver.exe` version "144.0.7559.133".
* Use `msedgedriver.exe` version "144.0.3719.115".
* Add Single Sign On (SSO) support.

## [v4.38.143]
* Use `chromedriver.exe` version "143.0.7499.40".
* Use `msedgedriver.exe` version "143.0.3650.46".
* Use `Selenium.Support` version "4.38.0".
* Use `Selenium.WebDriver` version "4.38.0".

## [v4.35.143]
* Use `Selenium.Support` version "4.35.0".
* Use `Selenium.WebDriver` version "4.35.0".

## [v4.34.143]
* Implement browser specific startup argument `disable-build-check`.

## [v4.34.141]
* Update "log4net" to version "3.2.0".

## [v1.139.0]
* Update "chromedriver.exe" to version "139.0.7258.66".
* Update "msedgedriver.exe" to version "139.0.3405.73".

## [v1.135.0]
* Update "Selenium.Support" to version "4.31.0".
* Update "Selenium.WebDriver" to version "4.31.0".
* Update "System.Management" to version "9.0.4".
* Update "System.Text.Json" to version "9.0.4".
* Update "log4net" to version "3.0.4".
* Update "chromedriver.exe" to version "135.0.7049.84".
* Update "msedgedriver.exe" to version "135.0.3179.54".
* Update "geckodriver.exe" to version "0.36.0".

## [v1.133.0]
* Update "chromedriver.exe" to version "133.0.6943.53".
* Update "msedgedriver.exe" to version "133.0.3065.39".

## [v1.131.2]
* Prevent browser teardown if an exception occurred during processing.
* Custom handling for Client="24-Cargo Zentrale".

## [v1.131.1]
* Adding "PlatformTarget=AnyCPU" explicitly solved the MSIX
  packaging error "MSB3270".
* WIP: Prototyping "EZAsesAutoTypeMSIX.wapproj".

## [v1.131.0]
* Update "chromedriver.exe" to version "131.0.6778.69".
* Update "msedgedriver.exe" to version "131.0.2903.51".
* Update "log4net" to version "3.0.3".

## [v1.129.0]
* Edit "RegistryHelper.cs": Make sure that version independent values from
  registry supersede/override version dependent values from "App.config" and
  implement more distinct handling of time pairs.
* Update "chromedriver.exe" to version "129.0.6668.71".
* Update "msedgedriver.exe" to version "129.0.2792.52".
* Update "geckodriver.exe"  to version "0.35.0".
* Update "log4net" to version "3.0.0".

## [v1.127.2]
* Assure that canvas has been sorted by date ascending before punching.
* Fix a bug while writing version independent UserSettings in Windows registry.

## [v1.127.1]
* Implement management of version independent UserSettings in windows registry.
* Add new UserSetting "ASESPunchDeviation".
* Add "--search-engine-choice-country" to "EZSeleniumLib.Browser.AdditionalOptions.Chrome"
  to avoid the nagging popup that appears after upgrading to Chrome version 127.
* Update "chromedriver.exe" to version "127.0.6533.88".
* Update "msedgedriver.exe" to version "127.0.2651.74".

## [v1.127.0]
* Update "chromedriver.exe" to version "127.0.6533.26".
* Update "msedgedriver.exe" to version "127.0.2651.31".

## [v1.126.4]
* Add checkbox "Do Logout" to main window.
* Implement handling of new command line arguments "/DoLogout".
* Removed input.Clear() call, because it was interfering with other
  implementations when punching in time pairs.

## [v1.126.3]
* Add input.Clear() call to improve editing of values already
  present in time pair entry panel.

## [v1.126.2]
* Improve fault tolerance on time slice entry.
* Force "repaint" when app has been startet with "/run" argument in order
  to show the correct driver versions.
* Fix a bug in edge driver version evaluation.

## [v1.126.1]
* Update "Selenium" libs to version "4.22.0".
* Update "chromedriver.exe" to version "126.0.6478.115".
* Update "msedgedriver.exe" to version "126.0.2592.68".

## [v1.126.0]
* Add handling of commandline argument "/close".
* Edit "EZAsesAutoType-UserManual.md":
  Added section "Program startup arguments".
* Increase default timeout values.

## [v1.125.0]
* Update "chromedriver.exe" to version "125.0.6422.26".
* Update "MicrosoftWebDriver.exe" to version "125.0.2535.13".
* Update "log4net" libs to version "2.0.17".
* Update "Selenium" libs to version "4.20.0".
* Add handling of commandline argument "/run".

## [v1.137.0]
* Update "chromedriver.exe" to version "137.0.7151.68".
* Update "msedgedriver.exe" to version "137.0.3296.62".

## [v1.131.0]
* Update "chromedriver.exe" to version "131.0.6778.69".
* Update "msedgedriver.exe" to version "131.0.2903.51".
* Update "log4net" to version "3.0.3".
* Update main dialog screenshot for "README.md"
  file to "Screenshot-MainDialog-v1.131.0.png".

## [v1.127.1]
* Merged content of "EZAsesAutoType-UserManual.md" into "README.md"
  to have a single point of reference.

## [v1.127.0]
* Update screenshot of main dialog within "README.md" file.

## [v1.126.4]
* Update screenshot of main dialog within "README.md" file.

## [v1.126.0]
* Update screenshot of main dialog.  

## [v1.124.0]
* Use "chromedriver.exe" version "124.0.6367.91".
* Use "MicrosoftWebDriver.exe" version "124.0.2477.0".
* Add subdirectory "EZAsesAutoTypeMSIX". MSIX deployment and publishing
  shall replace the legacy "EZAsesAutoTypeSetup.msi" deployment in future versions.

## [v1.123.4]
* Implement "second time pair" entry on main dialog.

## [v1.123.3]
* Implement singleton pattern for "WorkerConfig" and "Worker"
  within "AppHandler". Now when hitting "Cancel", the already
  loaded browser instance stays "active". Otherwise,
  when processing has not been canceled by user, the
  browser instance will be closed immediately after "logout".
* Add "Overview" section to "README.md" file.

## [v1.123.1]
* BugFix in "FormMain": Set WorkerSupportsCancellation = true.

## [v1.0.124]
* Update "chromedriver.exe"       to version "124.0.6367.29".
* Update "MicrosoftWebDriver.exe" to version "124.0.2478.19".

## [v1.0.123]
* Update "MicrosoftWebDriver.exe" to version "123.0.2420.65".
* Edit "App.config" defaults:
* Use "log4net.File=${UserProfile}\.EZAsesAutoType\EZAsesAutoType.log".
* Use "ASES.WaitBefore.Logout=2".
* BugFix in "FormMain.SaveUserSettings".
* Change product name from "EZAsesAutoType" to "EZ ASES AutoType".
* BugFix: Refactor "ms:edgeOptions" to work with selenium v4.
* Tidy~Up in "InitializeExtended": Change "Log.Info" to "Log.Debug".

## [v1.0.0]
* Using "chromedriver.exe" version "123.0.6312.58".
* Using "MicrosoftWebDriver.exe" version "122.0.2365.106".
* Using "geckodriver.exe" version "0.34.0".
* Initial version.
