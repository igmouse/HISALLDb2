unit DMUnit;

interface

uses
  SysUtils, Classes, DB, DBClient, MConnect, SConnect, IniFiles;

type
  TDM = class(TDataModule)
    socket_conn: TSocketConnection;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM: TDM;

implementation

{$R *.dfm}

procedure TDM.DataModuleCreate(Sender: TObject);
var
  F: TIniFile;
  Path: string;
begin
  Path := ExtractFilePath(ParamStr(0));
  F := TIniFile.Create(Path+'KHSConfig.ini');
  try
    socket_conn.Host := F.ReadString('SERVER-REG', 'Server', '192.168.200.8');
    socket_conn.ServerName := F.ReadString('SERVER-REG', 'ServerName', 'AppRegisterationXCBDEServII7.Data');
    socket_conn.Port := F.ReadInteger('SERVER-REG', 'Port', 5555);
    socket_conn.Open;
  finally
    F.Free;
  end;
end;

procedure TDM.DataModuleDestroy(Sender: TObject);
begin
  socket_conn.Close;
end;

end.
