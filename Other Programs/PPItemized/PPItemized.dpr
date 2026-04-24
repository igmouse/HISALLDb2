program PPItemized;

uses
  Forms,
  IniFiles,
  SysUtils,
  Variants,
  frmPPItemized2Unit in 'Froms\frmPPItemized2Unit.pas' {frmPPItemized2},
  CommonKHS in '..\..\KHS Common\CommonKHS.pas',
  dmMasterUnit in 'dmMasterUnit.pas' {dmMaster: TDataModule},
  frameRiskFilterUnit in 'Frames\frameRiskFilterUnit.pas' {frameRiskFilter: TFrame},
  CommonKHS2 in 'CommonKHS2.pas',
  PrefixUpdateUnit in 'PrefixUpdateUnit.pas',
  frameDentalUnit in 'Frames\frameDentalUnit.pas' {frameDental: TFrame},
  framePracticeBirthUnit in 'Frames\framePracticeBirthUnit.pas' {framePracticeBirth: TFrame},
  frameBreastCancerFilterUnit in 'Frames\frameBreastCancerFilterUnit.pas' {frameBreastCancerFilter: TFrame},
  frameCompensationDespressionUnit in 'Frames\frameCompensationDespressionUnit.pas' {frameCompensationDespression: TFrame};

var
  F_Main: string;
  V: OleVariant;

{$R *.res}

begin
  if ParamStr(1)='' then
  begin
    exit;
  end;
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'PP Itemize ';
  Path := ExtractFilePath(ParamStr(0));
  XMLPath := path+'Databases\';
  Config := Path+ConfigFile;
  if not FileExists(Config) then
    exit;
  user.pb_cmp_cd := ParamStr(1);
  user.pb_user_cd := ParamStr(2);
  user.pb_user_pwd := ParamStr(3);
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
  V := dmMaster.cds_pro.DataRequest(VarArrayOf(['LOGIN_KNT', user.pb_cmp_cd, user.pb_user_cd, user.pb_user_pwd]));
  try
    if V[0]='' then
    begin
      exit;
    end;
  finally
    dmMaster.socket_conn.Close;
  end;
  user.pb_cmp_cd := ParamStr(1);
  //Application.
  Application.CreateForm(TfrmPPItemized2, frmPPItemized2);
  Application.Run;
end.
