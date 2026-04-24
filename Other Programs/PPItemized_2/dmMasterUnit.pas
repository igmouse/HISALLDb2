unit dmMasterUnit;

interface

uses
  SysUtils, Classes, DB, DBClient, MConnect, SConnect;

type
  TdmMaster = class(TDataModule)
    socket_conn: TSocketConnection;
    cds_datatimeserver: TClientDataSet;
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

function TdmMaster.GetDateTime: TDateTime;
begin
  cds_datatimeserver.CommandText := 'GETDATETIME';
  cds_datatimeserver.Execute;
  result := cds_datatimeserver.Params.ParamByName('DT').AsDateTime;
end;

end.
