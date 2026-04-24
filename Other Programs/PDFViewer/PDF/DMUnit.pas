unit DMUnit;

interface

uses
  SysUtils, Classes, DB, DBClient, MConnect, SConnect, IniFiles;

type
  TDM = class(TDataModule)
    socket_conn: TSocketConnection;
    cds_cmp: TClientDataSet;
    ds_cmp: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function GetInformationByHN(CompanyCode, HN: string): string;
    function GetInformationByLHN(CompanyCode, LocalHN: string; var OutHN: string): string;
    function GetLHN(CompanyCode, HN: string): string;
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
    //socket_conn.Open;
  finally
    F.Free;
  end;
end;

procedure TDM.DataModuleDestroy(Sender: TObject);
begin
  socket_conn.Close;
end;

function TDM.GetInformationByHN(CompanyCode, HN: string): string;
begin
  //socket_conn.Close;
  //socket_conn.Open;
//  cds_cmp.RemoteServer := socket_conn;
  cds_cmp.ProviderName := 'dsp_cmd';
  cds_cmp.Close;
  cds_cmp.CommandText := 'select * from prt_reg_scancard where pb_cmp_cd='''
    +CompanyCode+''' and op_hn='''+trim(HN)+'''';
  cds_cmp.Open;
  result := cds_cmp.FieldByName('pt_name').AsString+ '  '+cds_cmp.FieldByName('op_addr').AsString;
  cds_cmp.Close;
end;

function TDM.GetInformationByLHN(CompanyCode, LocalHN: string; var OutHN: string): string;
begin
  //socket_conn.Close;
  //socket_conn.Open;
//  cds_cmp.RemoteServer := socket_conn;
  cds_cmp.Close;
  cds_cmp.ProviderName := 'dsp_cmd';
  cds_cmp.CommandText := 'select * from prt_reg_scancard where pb_cmp_cd='''
    +CompanyCode+''' and op_hn_local='''+trim(LocalHN)+'''';
  cds_cmp.Open;
  OutHN := cds_cmp.FieldByName('op_hn').AsString;
  result := cds_cmp.FieldByName('pt_name').AsString+ '  '+cds_cmp.FieldByName('op_addr').AsString;
  cds_cmp.Close;
end;

function TDM.GetLHN(CompanyCode, HN: string): string;
begin
  //socket_conn.Close;
  //socket_conn.Open;
  //cds_cmp.RemoteServer := socket_conn;
  cds_cmp.Close;
  cds_cmp.ProviderName := 'dsp_cmd';
  cds_cmp.CommandText := 'select op_hn_local from prt_reg_scancard where pb_cmp_cd='''
    +CompanyCode+''' and op_hn='''+trim(HN)+'''';
  cds_cmp.Open;
  result := cds_cmp.FieldByName('op_hn_local').AsString;
  cds_cmp.Close;
end;

end.
