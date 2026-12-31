; Installer for the Docket desktop app.
;
; First build the app:   flutter build windows --release
; Then this installer:   open this file in Inno Setup and press Compile (F9).
; The result is build\installer\DocketSetup-<version>.exe.

#define AppName "Docket"
#define AppExe "docket.exe"
#define SourceDir "..\build\windows\x64\runner\Release"

#if !FileExists(AddBackslash(SourcePath) + SourceDir + "\" + AppExe)
  #error Build the app first: flutter build windows --release
#endif

; Taken from the built app, so it follows the version in pubspec.yaml.
#define AppVersion GetVersionNumbersString(AddBackslash(SourcePath) + SourceDir + "\" + AppExe)

[Setup]
; Never change this id. It is how a new version replaces the old one.
AppId={{9ED81B5A-81E6-45CC-A8CE-79A556F97FED}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppName}
DefaultDirName={autopf}\{#AppName}
DisableProgramGroupPage=yes
; Installs for the current user, without asking for an administrator.
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.17763
; The same name as in windows\runner\main.cpp. Setup asks to quit Docket first.
AppMutex=Local\Docket.SingleInstance
SetupIconFile=..\windows\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\{#AppExe}
OutputDir=..\build\installer
OutputBaseFilename=DocketSetup-{#AppVersion}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[InstallDelete]
; Files of an older version that the new one may not have any more.
Type: filesandordirs; Name: "{app}\data"
Type: filesandordirs; Name: "{app}\browser_extension"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\{#AppExe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Registry]
; The app adds these when Start with Windows is turned on. Uninstalling removes them.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: none; ValueName: "{#AppName}"; Flags: dontcreatekey uninsdeletevalue
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run"; ValueType: none; ValueName: "{#AppName}"; Flags: dontcreatekey uninsdeletevalue

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent
