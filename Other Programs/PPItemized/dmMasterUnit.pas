unit dmMasterUnit;

interface

uses
  SysUtils, Classes, DB, DBClient, MConnect, SConnect;

type
  TdmMaster = class(TDataModule)
    socket_conn: TSocketConnection;
    cds_datatimeserver: TClientDataSet;
    cds_pro: TClientDataSet;
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function GetDateTime: TDateTime;
  end;

var
  dmMaster: TdmMaster;

implementation

{$R *.dfm}

{ TdmMaster }

procedure TdmMaster.DataModuleDestroy(Sender: TObject);
begin
  dmMaster.socket_conn.Close;
end;

function TdmMaster.GetDateTime: TDateTime;
begin
  cds_datatimeserver.CommandText := 'GETDATETIME';
  cds_datatimeserver.Execute;
  result := cds_datatimeserver.Params.ParamByName('DT').AsDateTime;
end;

end.
