unit Dataf;

interface

uses
  SysUtils, Classes, DB, DBClient, MConnect, SConnect, IniFiles;

type
  Tdm = class(TDataModule)
    SocketConnection: TSocketConnection;
    scm_user: TClientDataSet;
    dscm_user: TDataSource;
    pbm_cmp: TClientDataSet;
    dpbm_cmp: TDataSource;
    scm_update_list: TClientDataSet;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dm: Tdm;

implementation

{$R *.dfm}

procedure Tdm.DataModuleCreate(Sender: TObject);
var FileIni: TIniFile;
begin
  FileIni := TIniFile.Create(ExtractFilePath(ParamStr(0))+'KHSConfig.ini');
  try
    if fileini <> nil then
    begin
       SocketConnection.ServerName := FileIni.ReadString('Server', 'Servername_main', 'Appmainserv.data');
       SocketConnection.Host := FileIni.ReadString('Server', 'Server', '127.0.0.1');
       SocketConnection.Port := strtoint(FileIni.ReadString('Server', 'Port', '5555'));
    end;
    Pbm_Cmp.CommandText := 'SELECt * FROM PBM_CMP ORDER BY PB_CMP_ID';
    Pbm_Cmp.Open;
  finally
    FileIni.Free;
  end;
end;

end.

