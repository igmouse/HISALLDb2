unit DataUnit;

{$WARN SYMBOL_PLATFORM OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, ComServ, ComObj, VCLCom, DataBkr,
  DBClient, AppAR_TLB, StdVcl, UniProvider, SQLServerUniProvider, DB, DBAccess,
  Uni, MemDS, Provider, Dialogs;

type
  TData = class(TRemoteDataModule, IData)
    uConnection: TUniConnection;
    SQLServer: TSQLServerUniProvider;
    uCommandQuery: TUniQuery;
    dspCommandQuery: TDataSetProvider;
    procedure RemoteDataModuleDestroy(Sender: TObject);
    procedure RemoteDataModuleCreate(Sender: TObject);
  private
    FId: integer;
    procedure SetId(const Value: integer);
    //procedure SetAClassId(const Value: string);
    //procedure SetAProgID(const Value: string);
    { Private declarations }
  protected
    class procedure UpdateRegistry(Register: Boolean; const ClassID, ProgID: string); override;
    function Login(const IP, Database, UserName, OwerIP, DatabaseUserName, DatabasePassword: WideString): WordBool;
          stdcall;
    procedure ChanaTest; safecall;
    property Id: integer read FId write SetId;
    //property AClassID: string read FAClassID write SetAClassId;
    //property AProgID: string read FAProgID write SetAProgID;
  public
    //class var FAClassID: string;
    //class var FAProgID: string;
    { Public declarations }
  end;

implementation

uses MainUnit;

{$R *.DFM}

procedure TData.RemoteDataModuleCreate(Sender: TObject);
begin
  Id := -1;
  frmAppAR.ClientCount := frmAppAR.ClientCount+1;
end;

procedure TData.RemoteDataModuleDestroy(Sender: TObject);
begin
  frmAppAR.Disconnect(Id);
  frmAppAR.ClientCount := frmAppAR.ClientCount-1;
end;

{procedure TData.SetAClassId(const Value: string);
begin
  FAClassID := Value;
end;

procedure TData.SetAProgID(const Value: string);
begin
  FAProgID := Value;
end;
}
procedure TData.SetId(const Value: integer);
begin
  FId := Value;
end;

class procedure TData.UpdateRegistry(Register: Boolean; const ClassID, ProgID: string);
begin
  if Register then
  begin
    inherited UpdateRegistry(Register, ClassID, ProgID);
    EnableSocketTransport(ClassID);
    EnableWebTransport(ClassID);
  end else
  begin
    DisableSocketTransport(ClassID);
    DisableWebTransport(ClassID);
    inherited UpdateRegistry(Register, ClassID, ProgID);
  end;
end;

function TData.Login(const IP, Database, UserName, OwerIP, DatabaseUserName, DatabasePassword: WideString): WordBool;

begin
  result := false;
  uConnection.ConnectString := 'Provider Name=SQL Server;Password='+DatabasePassword+';Data Source='+IP+';Initial Catalog='+Database+';User ID='+DatabaseUserName;
  uConnection.Open;
  try
    Id := frmAppAR.GetLogin(IP, Database, UserName, DatabasePassword, OwerIP);
    result := true;
  except
    on E: EDatabaseError do
    begin
      E.Message := 'Failed to connect to database; the '+
                   'error message was: ' + E.Message;
      raise(E);
    end;
  end;
end;

procedure TData.ChanaTest;
begin
  //ShowMessage('Chana Janpho');
end;

initialization
  TComponentFactory.Create(ComServer, TData,
    Class_Data, ciMultiInstance, tmApartment);
end.
