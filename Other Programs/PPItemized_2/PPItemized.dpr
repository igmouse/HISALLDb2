program PPItemized;

uses
  Forms,
  IniFiles,
  SysUtils,
  frmPPItemized2Unit in 'Froms\frmPPItemized2Unit.pas' {frmPPItemized2},
  fraRiskFilterUnit in 'Frames\fraRiskFilterUnit.pas' {fraRiskFilter: TFrame},
  CommonKHS in '..\..\KHS Common\CommonKHS.pas',
  CommonKHS2 in '..\..\KHS Common\CommonKHS2.pas',
  dmMasterUnit in 'dmMasterUnit.pas' {dmMaster: TDataModule};

var
  F_Main: string;

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Path := ExtractFilePath(ParamStr(0));
  XMLPath := path+'Databases\';
  Config := Path+ConfigFile;
  if not FileExists(Config) then
    exit;
  user.pb_cmp_cd := ParamStr(1);
  if user.pb_cmp_cd='' then
    exit;
  Application.CreateForm(TdmMaster, dmMaster);
  with dmMaster do
  begin
    F := TIniFile.Create(Config);
    F_Main := F.ReadString('SERVER', 'MAIN_HISALL', '');
    socket_conn.ServerName := F.ReadString(F_Main, 'ServerName', 'AppRegServ.Data');
    DataBase.Driver := F.ReadString(F_Main, 'Driver', '');
    socket_conn.Host := F.ReadString(F_Main, 'SERVER', '');
    socket_conn.Port := F.ReadInteger(F_Main, 'Port', 5555);
    socket_conn.Open;
  end;
  Application.CreateForm(TfrmPPItemized2, frmPPItemized2);
  Application.Run;
end.
