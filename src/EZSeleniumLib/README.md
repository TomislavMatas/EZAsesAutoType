# "EZSeleniumLib.csproj"
This project is used to build the library "EZSeleniumLib.dll".

A new version of the "EZSeleniumLib.dll" potentially has to 
be deployed with every major browser version update.
Resulting in a patch needed apx. every month on "Stable release" 
channels of Chrome, Edge and Firefox.

The WebDriver major version must be the same as the browser major verion.

## Using Selenium WebDriver for Chrome
WebDriver download URL:
-->< https://googlechromelabs.github.io/chrome-for-testing/ >
-->< https://storage.googleapis.com/chrome-for-testing-public/ >

Google offers a bunch of API endpoints to enable automated build 
scripts based on Chrome for Testing release data, see:
-->< https://github.com/GoogleChromeLabs/chrome-for-testing#json-api-endpoints >

For example, you can use curl with API-URL
-->< https://googlechromelabs.github.io/chrome-for-testing/LATEST_RELEASE_STABLE > 
to answer the question: "What's the latest available Stable channel version?". 

The WebDriver executable has to be deployed with "EZSeleniumLib.dll".

## Using Selenium WebDriver for Edge 
WebDriver download URL:
-->< https://developer.microsoft.com/microsoft-edge/tools/webdriver >

For release schedule refer to
-->< https://docs.microsoft.com/de-de/deployedge/microsoft-edge-release-schedule >

For details please visit
-->< https://docs.microsoft.com/en-us/microsoft-edge/webdriver-chromium/?tabs=c-sharp >

Starting with Microsoft Edge version 94, Customers can opt into the 
"Extended Stable release cycle" option at any point using Group Policy
or through Intune. Resulting in an apx. 8 weekly release on even major version.
For more technical information, please see our updated Docs page: 
-->< https://docs.microsoft.com/deployedge/microsoft-edge-channels > .
As long as the windows and defender updates are applied on regular basis,
there is only a small risk by sticking with older Microsoft Edge Browser versions.
Assuming that the auto update feature of Microsoft Edge Browser has been disabled,
a specific Microsoft Edge Driver Version could be used "for ever", at least in theory.

## Selenium Manager Offline Driver Resolution

### Summary

On some business clients the application failed to start the browser
with the following error, while the same build worked on other clients:

```
Manager process exited abnormally with 65 code:
...\runtimes\win\native\selenium-manager.exe --browser "MicrosoftEdge"
--language-binding csharp --output mixed
--- Standard Output ---
{
  "driver_path": "",
  "browser_path": "",
  "error": "error sending request for url
   (https://msedgedriver.microsoft.com/LATEST_RELEASE_152_WINDOWS)"
}
--- End Standard Output ---
   at OpenQA.Selenium.Manager.SeleniumManager. ...
```

This document describes the root cause and the implemented fix.

### Root Cause

Selenium.WebDriver 4.x ships a helper named `selenium-manager.exe`.
When the driver service is created without an explicit driver path,
Selenium invokes this helper to auto-resolve the driver. The helper
detects the installed browser version and then downloads the matching
driver binary from an online source, for Edge this is
`https://msedgedriver.microsoft.com`.

Exit code 65 means Selenium Manager could not resolve a driver. The
embedded standard output shows the real reason: the HTTPS request to
`msedgedriver.microsoft.com` failed.

Why it happened on some clients but not others:

* Corporate proxy or firewall blocks `msedgedriver.microsoft.com`.
* No direct internet access without proxy configuration.
* TLS inspection breaks the request.
* Offline or air-gapped machines.

Clients with open internet access worked; locked-down clients did not.

The project already ships the matching driver binaries next to the
application assemblies. The build copies `msedgedriver.exe`,
`chromedriver.exe` and `geckodriver.exe` to the output directory via
`CopyToOutputDirectory` in `EZSeleniumLib.csproj`. However, the code
created the driver service without pointing at that directory, so
Selenium Manager was invoked anyway and tried to go online.

### Solution

Pass the directory that contains the bundled driver binaries explicitly
to `*DriverService.CreateDefaultService(...)`. When Selenium is given a
valid driver path, it uses that driver and does not invoke Selenium
Manager, so no online request is made. This makes browser startup fully
offline-capable on restricted clients.

#### Changes

`BrowserBase.cs`

Added a shared helper that returns the directory of the executing
assembly, which is where the build copies the driver binaries:

```csharp
protected static string GetDriverDirectory()
{
    return AppContext.BaseDirectory;
}
```

`BrowserEdge.cs`, `BrowserChrome.cs`, `BrowserFirefox.cs`

Both initialization modes now create the driver service with the
bundled driver directory.

Extended mode (example for Edge):

```csharp
EdgeDriverService service =
    EdgeDriverService.CreateDefaultService(GetDriverDirectory());
```

Simple mode now also builds a service with the explicit directory,
stores it, and passes it to the driver constructor (example for Edge):

```csharp
EdgeDriverService service =
    EdgeDriverService.CreateDefaultService(GetDriverDirectory());
this._service = service;
this._driver = new EdgeDriver(service, options);
```

The same pattern is applied to Chrome and Firefox using their
respective service and driver types.

### Verification

The library was rebuilt in Release configuration:

```
dotnet build EZSeleniumLib.csproj --configuration Release
```

Result: 0 warnings, 0 errors. `EZSeleniumLib.dll` was produced.

### Operational Notes

* The shipped `msedgedriver.exe` version must match the installed Edge
  major version on the client. The repository currently pins the driver
  version documented in `README.md`. If a client runs a different Edge
  major version, the driver rejects the session even though it is found
  locally.
* The startup argument `disable-build-check` relaxes the exact build
  check within the same major version, but it does not bridge different
  major versions.
* This fix addresses driver resolution only. The browser itself must be
  installed on the client as before.

# Revision History
## 2026/12/11:TomislavMatas: [v4.156.0]
* Consolidated all WebDriver changes to ->< [CHANGELOG.md](../../CHANGELOG.md) >.
  Keep track only on changes related to `EZSeleniumLib` here.

## 2026/10/10:TomislavMatas: v4.155.0.0
* Use `Selenium.Support` version "4.51.0".
* Use `Selenium.WebDriver` version "4.51.0".

## 2026/10/01:TomislavMatas: v4.152.1
* Use `Selenium.Support` version "4.50.0".
* Use `Selenium.WebDriver` version "4.50.0".
* Use `log4net` version "3.5.0".
* Use `System.Management` "10.0.12".
* When creating browser instance, pass the bundled driver directory explicitly
  to prevent the Selenium Manager from attempting an online driver download,
  which can fail on proxy/firewall restricted clients.

## 2026/08/31:TomislavMatas: v4.152.0
* Use `Selenium.Support` version "4.48.0".
* Use `Selenium.WebDriver` version "4.48.0".
* Use `log4net` version "3.4.0".

## 2026/08/17:TomislavMatas: v4.152.0
* Edit ->< [BrowserEdge.cs](BrowserEdge.cs) >:
  Add `disable-features` with comprehensive Edge mini menu/context
  menu flags and user profile preferences to suppress Edge's floating
  context menu during automation.

## 2026/08/18:TomislavMatas: v4.151.0
* Use `Selenium.Support` version "4.47.0".
* Use `Selenium.WebDriver` version "4.47.0".
* Use `log4net` version "3.3.2".
* Use `System.Management` version "10.0.11".
* Edit ->< [BrowserEdge.cs](BrowserEdge.cs) >:
  Add `disable-features` with comprehensive Edge mini menu/context
  menu flags and user profile preferences to suppress Edge's floating
  context menu during automation.

## 2026/06/05:TomislavMatas: v4.149.0
* Use `Selenium.Support` version "4.43.0".
* Use `Selenium.WebDriver` version "4.43.0".
* Remove package reference `DotNetSeleniumExtras.WaitHelpers`.

## 2026/04/27:TomislavMatas: v4.147.0
* Use `Selenium.Support` version "4.43.0".
* Use `Selenium.WebDriver` version "4.43.0".
* Use `log4net` version "3.3.1".
* Use `System.Management` version "10.0.7".

## 2026/02/27:TomislavMatas: v4.41.1453
* Use `Selenium.Support` version "4.41.0".
* Use `Selenium.WebDriver` version "4.41.0".
* Use `log4net` version "3.3.0".

## 2026/02/17:TomislavMatas: v4.40.1450:
* Use `Selenium.Support` version "4.40.0".
* Use `Selenium.WebDriver` version "4.40.0".
* Use `System.Management` version "10.0.3".

## 2025/12/01:TomislavMatas: v4.38.143
* Use `Selenium.Support` version "4.38.0".
* Use `Selenium.WebDriver` version "4.38.0".
* Use `System.Management` version "10.0.0".

## 2025/10/01:TomislavMatas: v4.34.143
* Add `DotNetSeleniumExtras.WaitHelpers` version "3.11.0".
* Implement browser specific startup argument `disable-build-check`.

## 2025/08/07:TomislavMatas: v4.34.0:
* Update "Selenium.Support" to version "4.34.0".
* Update "Selenium.WebDriver" to version "4.34.0".
* Update "System.Management" to version="9.0.8".

## 2025/06/03:TomislavMatas: v4.33.0
* Update "Selenium.Support" to version "4.33.0".
* Update "Selenium.WebDriver" to version "4.33.0".
* Update "log4net" to version "3.1.0".
* Update "System.Management" to version="9.0.5".

## 2025/08/08:TomislavMatas: v4.32.1
* Use `log4net` version "3.1.0".
* Add `DotNetSeleniumExtras.WaitHelpers` version "3.11.0".

## 2025/05/08:TomislavMatas: Version "4.32.0"
* Update "Selenium.Support" to version "4.32.0".
* Update "Selenium.WebDriver" to version="4.32.0".
* Update "System.Management" to version "9.0.4".
* Update "System.Text.Json" to version= 9.0.4".
* Update "log4net" to version "3.0.4".

## 2025/02/05:TomislavMatas: v4.28.0
* Update "Selenium.Support" to version "4.28.0".
* Update "Selenium.WebDriver" to version="4.28.0".
* Update "System.Management" to version="9.0.1".
* Update "System.Text.Json" to version="9.0.1".

## 2024/11/20:TomislavMatas: v4.26.1
* Update "Selenium.Support" to version "4.26.1".
* Update "Selenium.WebDriver" to version="4.26.1".
* Update "System.Management" to version="9.0.0".
* Adding "PlatformTarget=AnyCPU" explicitly solved the MSIX
  packaging error "MSB3270".
* WIP: Prototyping "EZAsesAutoTypeMSIX.wapproj".

## 2024/11/19:TomislavMatas: v4.25.1
* Update "log4net" to version "3.0.3".

## 2024/09/26:TomislavMatas: v4.25.0
* Update "log4net" to version "3.0.0".

## 2024/08/05:TomislavMatas: v4.23.0
* Update "Selenium.Support" to version "4.23.0".
* Update "Selenium.WebDriver" to version "4.23.0".

## 2024/07/31:TomislavMatas: v4.22.2
* Implement handling of browser specific "App.config" settings
  "EZSeleniumLib.Browser.AdditionalOptions.Chrome",
  "EZSeleniumLib.Browser.AdditionalOptions.Edge" and
  "EZSeleniumLib.Browser.AdditionalOptions.Firefox".

## 2024/06/29:TomislavMatas: v4.22.2
* Add new wrappers for "IWebElement.SendKeys()" and "IWebElement.Click()"
  to mitigate "stale element reference" errors.

## 2024/06/29:TomislavMatas: v4.22.1
* BugFix: Re~Add packaging of web driver binaries during build.

## 2024/06/24:TomislavMatas: v4.22.0
* Update "Selenium.Support" to version "4.22.0".
* Update "Selenium.WebDriver" to version "4.22.0".

## 2024/05/31:TomislavMatas: v4.21.1
* Simplify log4net implementations.

## 2024/05/29:TomislavMatas: v4.21.0
* Update "Selenium.Support" to version "4.21.0".
* Update "Selenium.WebDriver" to version "4.21.0".
* Refactoring: Implement specific "SendKeys()" in descendants of "BrowserBase". 

## 2024/05/05:TomislavMatas: v4.20.0
* Set product version to "4.20.0" reflecting the referenced selenium package version.
* Upgrade to .NET version 8.
