program AppOpdServ;

uses
  Forms,
  IniFiles,
  SysUtils,
  AppOpdServ_TLB in 'AppOpdServ_TLB.pas',
  FMain in 'FMain.pas' {frmMain},
  CommonKHS in '..\KHS Common\CommonKHS.pas',
  uData in 'uData.pas' {data: TRemoteDataModule} {data: CoClass};

{$R *.TLB}

{$R *.res}
var
  F: TIniFile;

const
  IniFileName = 'AppServ.ini';

begin
  Application.Initialize;
  Path :=  ExtractFilePath(ParamStr(0))+IniFileName;
  F := TIniFile.Create(Path);
  try
    Conserv.DriverName := DecodeText(F.ReadString('DB2_SERV_REG', 'DriverName', ''));
    Conserv.HostName   := DecodeText(F.ReadString('DB2_SERV_REG', 'HostName'  , ''));
    Conserv.DataBase   := DecodeText(F.ReadString('DB2_SERV_REG', 'DataBase'  , ''));
    Conserv.User_Name  := DecodeText(F.ReadString('DB2_SERV_REG', 'User_Name' , ''));
    Conserv.Password   := DecodeText(F.ReadString('DB2_SERV_REG', 'Password'  , ''));
  finally
    F.Free;
  end;
  Application.Title := 'AppOpdServ.data';
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
