# "EZAsesAutoTypeMSIX.wapproj"
The project is used to build the MSIX deployment and publishing package.
For details visit -->< https://learn.microsoft.com/de-de/windows/msix/desktop/vs-package-overview >

## Output
Analog to the legacy setup "EZAsesAutoTypeSetup" (`bin\Release\EZAsesAutoType-Setup.msi`)
the build creates a single, non-bundled, signed package (platform x64):
`bin\Release\EZAsesAutoType-Setup.msix`.
The target "CopySetupMsix" copies the generated
"EZAsesAutoTypeMSIX_&lt;version&gt;_x64.msix" to that fixed file name.
Build with `AppxBundle=Never` and `UapAppxPackageBuildMode=SideloadOnly`
(or "Create App Packages" in Visual Studio).

# Troubleshooting

## Build-Failure "MSB3270: There was a mismatch ..." 
Complete Error-Message during deployment of package:
"MSB3270: There was a mismatch between the processor architecture of the 
project being built 'architecture' and the processor architecture of the 
reference 'dependency', 'architecture'. This mismatch may cause runtime 
failures. Please consider changing the targeted processor architecture 
of your project through the Configuration Manager so as to align the 
processor architectures between your project and references, or take a 
dependency on references with a processor architecture that matches the 
targeted processor architecture of your project."

Solution:
See: -->< https://learn.microsoft.com/de-de/visualstudio/msbuild/errors/msb3270?view=vs-2022 >
Adding "ResolveAssemblyWarnOrErrorOnTargetArchitectureMismatch=None" 
to all the project files of projects that reported the failure,
does not actualy solve the issue. That "supresses" the error only.
Instead, make sure to add the the property "PlatformTarget" 
with the same value for, e.G.: 
```xml
<...>
<PropertyGroup>
   <...>
   <PlatformTarget>AnyCPU</PlatformTarget>
   <...>
</PropertyGroup>
<...>
```

# Revision History

## 2026/12/13:TomislavMatas: [v4.156.0]
* Use "..\..\cert\MatasConsultingSelfSigned.pfx"

## 2026/10/01:TomislavMatas: v4.151.0
* Use `System.Text.Json` version "10.0.12".

## 2026/08/18:TomislavMatas: v4.151.0
* Updated "MatasConsultingSelfSigned.pfx" can be used for automated builds
  until 2027/06/05.
* Edit "EZAsesAutoTypeMSIX.wapproj": Add ProjectReference 
  "..\EZSeleniumLib\EZSeleniumLib.csproj", because in "*.wapproj" projects, 
  all references must be added explicitly, even the transitive references.

## 2026/04/27:TomislavMatas: v4.147.0
* Use `Microsoft.Windows.SDK.BuildTools` version "10.0.28000.1721".
* Use `System.Text.Json` version "10.0.7".

## 2026/02/17:TomislavMatas: v4.40.1450
* Use `Microsoft.Windows.SDK.BuildTools` version "10.0.26100.7705".
* Use `System.Text.Json` version "10.0.3".

## 2024/11/24:TomislavMatas: Version "1.131.2"
* First successful build with ".github/workflows/dotnet-desktop.yml".

## 2024/11/20:TomislavMatas: Version "1.131.1"
* WIP: Prototyping.
* Add section "Troubleshooting" to this "README.md" file.

## 2024/04/07:TomislavMatas: Version "1.124.0"
* Initial version.
