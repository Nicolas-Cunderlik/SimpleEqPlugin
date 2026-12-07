; Inno Setup script for the SimpleEQ Windows installer.
;
; Build the plugin first, then compile this script with:
;   iscc /DAppVersion=1.3.0 /DArtefactsDir=<build>\SimpleEQ_artefacts\Release packaging\windows\SimpleEQ.iss

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif
#ifndef ArtefactsDir
  #define ArtefactsDir "..\..\build\SimpleEQ_artefacts\Release"
#endif

#define AppName      "SimpleEQ"
#define AppPublisher "Nicolas Cunderlik"
#define AppURL       "https://github.com/Nicolas-Cunderlik/SimpleEqPlugin"

[Setup]
AppId={{6B0E9F2C-3C1F-4C55-9E3B-6B7C1A1D5E21}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}/issues
AppUpdatesURL={#AppURL}/releases
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
LicenseFile=..\..\LICENSE
OutputDir=..\..\dist
OutputBaseFilename={#AppName}-{#AppVersion}-Windows-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
UninstallDisplayName={#AppName} {#AppVersion}

[Types]
Name: "full";   Description: "Full installation"
Name: "custom"; Description: "Custom installation"; Flags: iscustom

[Components]
Name: "vst3";       Description: "VST3 plugin";        Types: full custom; Flags: fixed
Name: "standalone"; Description: "Standalone application"; Types: full

[InstallDelete]
; Remove the old single-file 1.x build so DAWs don't list the plugin twice.
Type: files; Name: "{commoncf64}\VST3\SimpleEq1.2.vst3"

[Files]
Source: "{#ArtefactsDir}\VST3\SimpleEQ.vst3\*"; DestDir: "{commoncf64}\VST3\SimpleEQ.vst3"; Components: vst3; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#ArtefactsDir}\Standalone\SimpleEQ.exe"; DestDir: "{app}"; Components: standalone; Flags: ignoreversion
Source: "..\..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\SimpleEQ.exe"; Components: standalone
Name: "{group}\Uninstall {#AppName}"; Filename: "{uninstallexe}"

[UninstallDelete]
Type: filesandordirs; Name: "{commoncf64}\VST3\SimpleEQ.vst3"
