; Eggcellent installer script — built with Inno Setup (https://jrsoftware.org/isinfo.php).
;
; This script packages the output of `dotnet publish` (see build-installer.ps1, which runs
; both steps together) into a single EggcellentSetup.exe: a standard installation wizard with
; a Start Menu shortcut, an optional desktop shortcut, and a proper uninstaller registered
; in "Apps & features".
;
; Prerequisites to build the installer:
;   1. .NET 8 SDK
;   2. Inno Setup 6 (installs the ISCC.exe compiler this script needs)
;
; Usage: run build-installer.ps1 from this folder — it publishes the app then compiles this
; script. Or, after publishing manually, compile this file directly with ISCC.exe / the
; Inno Setup Compiler IDE.

#define AppName "Eggcellent"
#define AppVersion "1.0.0"
#define AppPublisher "Eggcellent"
#define AppExeName "Eggcellent.exe"
#define PublishDir "..\bin\Release\net8.0-windows\win-x64\publish"

[Setup]
AppId={{EA892170-E41A-4BF0-AF14-B21D495FDCDB}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
UninstallDisplayIcon={app}\{#AppExeName}
OutputDir=Output
OutputBaseFilename=EggcellentSetup
Compression=lzma2
SolidCompression=yes
SetupIconFile=..\Eggcellent.ico
PrivilegesRequired=admin
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
WizardStyle=modern
DisableProgramGroupPage=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked

[Files]
; Pulls in everything dotnet publish produced (the self-contained runtime, the exe, and
; any managed/native dependencies) — nothing here needs to be listed by hand.
Source: "{#PublishDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExeName}"
Name: "{group}\Uninstall {#AppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExeName}"; Description: "Launch {#AppName} now"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
; Clean up per-machine leftovers if any were ever written under the install folder.
Type: filesandordirs; Name: "{app}"
