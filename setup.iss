[Setup]
AppName=GitHub User Activity CLI
AppVersion=1.0.0
DefaultDirName={autopf}\GitHubActivityCLI
DefaultGroupName=GitHub User Activity CLI
OutputDir=installer
OutputBaseFilename=github-activity-setup-v1.0.0
Compression=lzma
SolidCompression=yes
ChangesEnvironment=yes
PrivilegesRequired=admin

[Files]
; Caminho do executável gerado pelo dotnet publish
Source: "bin\Release\net10.0\publish\github-activity.exe"; DestDir: "{app}"; Flags: ignoreversion

[Registry]
; Adiciona a pasta de instalação ao PATH do sistema automaticamente
Root: HKLM; Subkey: "SYSTEM\CurrentControlSet\Control\Session Manager\Environment"; \
    ValueType: expandsz; ValueName: "Path"; ValueData: "{olddata};{app}"; \
    Check: NeedsAddPath(ExpandConstant('{app}'))

[Code]
// Evita duplicar a entrada no PATH se o usuário reinstalar o programa
function NeedsAddPath(Param: string): boolean;
var
  OrigPath: string;
begin
  if not RegQueryStringValue(HKEY_LOCAL_MACHINE,
    'SYSTEM\CurrentControlSet\Control\Session Manager\Environment',
    'Path', OrigPath)
  then begin
    Result := True;
    exit;
  end;
  Result := Pos(';' + UpperCase(Param) + ';', ';' + UpperCase(OrigPath) + ';') = 0;
end;

// Remove a pasta do PATH quando o usuário desinstalar o programa
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  Path, AppDir: string;
  P: Integer;
begin
  if CurUninstallStep = usPostUninstall then
  begin
    if RegQueryStringValue(HKEY_LOCAL_MACHINE,
      'SYSTEM\CurrentControlSet\Control\Session Manager\Environment',
      'Path', Path) then
    begin
      AppDir := ExpandConstant('{app}');
      P := Pos(';' + UpperCase(AppDir), UpperCase(Path));
      if P > 0 then
      begin
        Delete(Path, P, Length(AppDir) + 1);
        RegWriteStringValue(HKEY_LOCAL_MACHINE,
          'SYSTEM\CurrentControlSet\Control\Session Manager\Environment',
          'Path', Path);
      end;
    end;
  end;
end;
