unit dataf;

{$WARN SYMBOL_PLATFORM OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, ComServ, ComObj, VCLCom, DataBkr,
  DBClient, AccountAPGLAppSQL_TLB, StdVcl, SDEngine, Provider, DB, DBTables,Variants,
  Registry,DateUtils;

type
  Tdata = class(TRemoteDataModule, Idata)
    Database1: TDatabase;
    dbx_sqlcmd: TQuery;
    dbx_genno: TQuery;
    dbx_gennoPB_VT_CD: TStringField;
    dbx_gennoPB_RUN_CD: TStringField;
    dbx_gennoPB_RUN_DES: TStringField;
    dbx_gennoPB_RUN_NO: TIntegerField;
    dbx_gennoPB_RUN_YR: TSmallintField;
    dbx_gennoPB_RUN_DATE: TDateTimeField;
    dbx_gennoPB_UPDATE_STS: TStringField;
    sqlcmd: TDataSetProvider;
    systemdate: TDataSetProvider;
    dbx_genno1: TSDQuery;
    dbx_genno1PB_VT_CD: TStringField;
    dbx_genno1PB_RUN_CD: TStringField;
    dbx_genno1PB_RUN_DES: TStringField;
    dbx_genno1PB_RUN_NO: TIntegerField;
    dbx_genno1PB_RUN_YR: TSmallintField;
    dbx_genno1PB_RUN_DATE: TDateTimeField;
    dbx_genno1PB_UPDATE_STS: TStringField;
    dbx_sqlcmd1: TSDQuery;
    SDDatabase1: TSDDatabase;
    Gendb: TDataSetProvider;
    function sqlcmdDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function systemdateDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    procedure Database1BeforeConnect(Sender: TObject);
    procedure SDDatabase1BeforeConnect(Sender: TObject);
  private
    { Private declarations }
    tempDes,inputtext,log,log1,tmpstr,effdate:string;
    d1,m1,y1,D2,M2,Y2:word;
    mydate:tdatetime;
    runno,runyr,incyearno:integer;
    function GetRegistryValue(KeyName,Stringval: string): string;

  protected
    class procedure UpdateRegistry(Register: Boolean; const ClassID, ProgID: string); override;
  public
    { Public declarations }
  end;

implementation

{$R *.DFM}

var len1,len2:integer;
    Dbname:string;

class procedure Tdata.UpdateRegistry(Register: Boolean; const ClassID, ProgID: string);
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

function Tdata.sqlcmdDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
begin
  len1:=length(input);
  len2:= pos(';',input);
  if len2>0 then
     begin
     Dbname:=copy(input,1,(len2-1));
     input :=copy(input,len2+1,len1);
     if Dbname<>Database1.AliasName then
         begin
         Database1.Connected:=false;
         Database1.AliasName:='';
         Database1.AliasName:=Dbname;
         end;
     end
  else
     begin
     Dbname:='BC5_APGLSQL';
     Database1.Connected:=false;
     Database1.AliasName:='';
     Database1.AliasName:=Dbname;
     end;

  with (Sender as TDataSetProvider) do
  begin
    with (dataset as TQuery) do
    begin
     close;
     sql.clear;
     sql.add(input);
     if uppercase(copy(trim(input),1,1)) = 'S' then
     begin
       open;
       Result := Data;
     end
       else
         begin
           execsql;
           Result := null;
         end;
     close;
    end;
  end;
end;

function Tdata.systemdateDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
begin
 result := now;
end;

procedure Tdata.Database1BeforeConnect(Sender: TObject);
begin
  //database1.Params.Values['PASSWORD'] := GetRegistryValue('Software\Connect','Word');
  //Effdate := GetRegistryValue('Software\Connect','DDMMEffect');
  //Incyearno := strtoint(GetRegistryValue('Software\Connect','IncYearNo'));
end;

function Tdata.GetRegistryValue(KeyName,Stringval: string): string;
var
  Registry: TRegistry;
begin
  Registry := TRegistry.Create(KEY_READ);
  try
    Registry.RootKey := HKEY_LOCAL_MACHINE;
    // False because we do not want to create it if it doesn't exist
    Registry.OpenKey(KeyName, False);
    Result := Registry.ReadString(Stringval);
  finally
    Registry.Free;
  end;
end;

procedure Tdata.SDDatabase1BeforeConnect(Sender: TObject);
begin
  //database1.Params.Values['PASSWORD'] := GetRegistryValue('Software\Connect','Word');
  //Effdate := GetRegistryValue('Software\Connect','DDMMEffect');
  //Incyearno := strtoint(GetRegistryValue('Software\Connect','IncYearNo'));
end;

initialization
  TComponentFactory.Create(ComServer, Tdata,
    Class_data, ciMultiInstance, tmApartment);
end.
