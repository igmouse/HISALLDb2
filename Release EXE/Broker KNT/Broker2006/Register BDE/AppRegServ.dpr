program AppRegServ;

uses
  Forms,
  SysUtils,
  //Registry,
  IniFiles,
  windows,
  AppRegServUnit in 'AppRegServUnit.pas' {AppRegServFrm},
  AppRegServ_TLB in 'AppRegServ_TLB.pas',
  DataUnit in 'DataUnit.pas' {Data: TRemoteDataModule} {Data: CoClass},
  CommonKHS in '..\KHS Common\CommonKHS.pas';

{$R *.TLB}

{$R *.res}
var
  F: TIniFile;
  //Reg: TRegistry;

const
  IniFileName = 'AppServ.ini';

begin
  Application.Initialize;
  Path :=  ExtractFilePath(ParamStr(0))+IniFileName;
  {Reg := TRegistry.Create;
  try
    Reg.RootKey := HKEY_LOCAL_MACHINE;
    if Reg.OpenKey('\Software\KHS\Server\DB2\Regiteration', True) then
    begin
      Conserv.DriverName := Reg.ReadString('DriverName');
      Conserv.HostName   := Reg.ReadString('HostName');
      Conserv.DataBase   := Reg.ReadString('DataBase');
      Conserv.User_Name   := Reg.ReadString('User_Name');
      Conserv.Password   := Reg.ReadString('Password');
      Reg.CloseKey;
    end;
  finally
    Reg.Free;
  end;
  }
  F := TIniFile.Create(Path);
  try
    //sql_connect.Params.Clear;
    Conserv.DriverName := DecodeText(F.ReadString('DB2_SERV_REG', 'DriverName', ''));
    Conserv.HostName := DecodeText(F.ReadString('DB2_SERV_REG', 'HostName', ''));
    Conserv.DataBase := DecodeText(F.ReadString('DB2_SERV_REG', 'DataBase', ''));
    Conserv.User_Name := DecodeText(F.ReadString('DB2_SERV_REG', 'User_Name', ''));
    Conserv.Password := DecodeText(F.ReadString('DB2_SERV_REG', 'Password', ''));
    //TypeDateTime := F.ReadString('DB2SERVER', 'TypeDatetime', 'dd-mm-yyyy');
  finally
    F.Free;
  end;

  Application.Title := 'Register Application Server';
  Application.CreateForm(TAppRegServFrm, AppRegServFrm);
  Application.Run;
end.
