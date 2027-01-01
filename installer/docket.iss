; Installer for the Docket desktop app.
;
; First build the app:   flutter build windows --release
; Then this installer:   open this file in Inno Setup and press Compile (F9).
; The result is build\installer\DocketSetup-<version>.exe.
;
; For the dev copy, build with --dart-define=DOCKET_FLAVOR=dev first. The result
; is DocketDevSetup-<version>.exe, and it installs beside the real one.

#define AppExe "docket.exe"
#define SourceDir "..\build\windows\x64\runner\Release"

#if !FileExists(AddBackslash(SourcePath) + SourceDir + "\" + AppExe)
  #error Build the app first: flutter build windows --release
#endif

; Taken from the built app, so they follow its flavour and the version in
; pubspec.yaml.
#define AppName GetStringFileInfo(AddBackslash(SourcePath) + SourceDir + "\" + AppExe, PRODUCT_NAME)
#define AppVersion GetVersionNumbersString(AddBackslash(SourcePath) + SourceDir + "\" + AppExe)

; Never change these ids. They are how a new version replaces the old one.
; The mutex names are those in windows\runner\app_name.h.
#if AppName == "Docket Dev"
  #define AppGuid "{{BFCE589C-F11E-4F8A-BDF2-4E6AFDE343CD}"
  #define AppMutexName "Local\Docket.Dev.SingleInstance"
  #define SetupName "DocketDevSetup"
#else
  #define AppGuid "{{9ED81B5A-81E6-45CC-A8CE-79A556F97FED}"
  #define AppMutexName "Local\Docket.SingleInstance"
  #define SetupName "DocketSetup"
#endif

[Setup]
AppId={#AppGuid}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=Docket
DefaultDirName={autopf}\{#AppName}
DisableProgramGroupPage=yes
; Installs for the current user, without asking for an administrator.
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.17763
; Setup asks to quit the running app first.
AppMutex={#AppMutexName}
SetupIconFile=..\windows\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\{#AppExe}
OutputDir=..\build\installer
OutputBaseFilename={#SetupName}-{#AppVersion}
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
