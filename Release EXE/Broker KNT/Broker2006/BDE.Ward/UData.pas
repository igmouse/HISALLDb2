unit UData;

{$WARN SYMBOL_PLATFORM OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, ComServ, ComObj, VCLCom, DataBkr, CommonKHS,
  DBClient, AppWardServ_TLB, StdVcl, DBTables, DB, Provider, cxListView,ComCtrls;

type
  Tdata = class(TRemoteDataModule, Idata)
    dsp_getdatetime: TDataSetProvider;
    dsp_genno: TDataSetProvider;
    dsp_cmd: TDataSetProvider;
    dsp_nest: TDataSetProvider;
    ds_shead1: TDataSource;
    ds_sdetail1: TDataSource;
    ds_sdetail2: TDataSource;
    ds_sdetail3: TDataSource;
    sd_database: TDatabase;
    sdq_head1: TQuery;
    sdq_detail1: TQuery;
    sdq_detail2: TQuery;
    sdq_detail3: TQuery;
    sdq_detail4: TQuery;
    sdq_cmd: TQuery;
    dsp_driver: TDataSetProvider;
    sdq_genno: TStoredProc;
    procedure RemoteDataModuleCreate(Sender: TObject);
    procedure RemoteDataModuleDestroy(Sender: TObject);
    function dsp_cmdDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_nestDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_gennoDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_getdatetimeDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_driverDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
  private
    { Private declarations }
    FUserInfo: TUserInfo;
  protected
    class procedure UpdateRegistry(Register: Boolean; const ClassID, ProgID: string); override;
    procedure Login(var dep_cd, user_name, password, IP: WideString); safecall;
    procedure BeginTran; safecall;
    procedure Commit; safecall;
    procedure Rollback; safecall;
  public
    { Public declarations }
    tempDes,compcd,runcd,log,log1,tmpstr:string;
    d1,m1,y1,D2,M2,Y2:word;
    mydate:tdatetime;
    runno,runyr:integer;
    LI: TListItem;
    procedure li_sts(sts: integer);
  end;

const
  Fine: array[0..4] of string=('sql_head1', 'sql_detail1', 'sql_detail2', 'sql_detail3', 'sql_detail4');
  SFine: array[0..4] of string=('sdq_head1', 'sdq_detail1', 'sdq_detail2', 'sdq_detail3', 'sdq_detail4');

implementation

uses FMain;

{$R *.DFM}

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

procedure TData.li_sts(sts: integer);
begin
  if Li<> nil then
   Li.StateIndex := sts;
end;

procedure TData.Login(var dep_cd, user_name, password, IP: WideString);
begin
  with frmMain do
  begin
    LI := lv_connect.Items.Add;
    LI.Caption := user_name;
    LI.SubItems.Add(dep_cd);
    LI.SubItems.Add(IP);
    FUserInfo.dep_cd    := dep_cd;
    FUserInfo.user_name := user_name;
    FUserInfo.IP := IP;
    LI.SubItems.Add(password);
    FUserInfo.password := password;
  end;
end;

procedure TData.BeginTran;
begin
  sd_database.StartTransaction;
end;

procedure TData.Commit;
begin
  if sd_database.InTransaction then
    sd_database.Commit;
end;

procedure TData.Rollback;
begin
  if sd_database.InTransaction then
    sd_database.Rollback;
end;

procedure Tdata.RemoteDataModuleCreate(Sender: TObject);
begin
  sd_database.Close;
  sd_database.Params.Clear;
  sd_database.Params.Add('User Name='+Conserv.User_Name);
  sd_database.Params.Add('Password='+Conserv.Password);
  sd_database.aliasname := Conserv.DataBase;
end;

procedure Tdata.RemoteDataModuleDestroy(Sender: TObject);
var
  i: integer;
  SL: TStringList;
begin
  if LI<>nil then
    frmMain.lv_connect.Items.Delete(frmMain.lv_connect.Items.IndexOf(LI));
end;

function Tdata.dsp_cmdDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
var
  s: string;
begin
  with (Sender as TDataSetProvider) do
  begin
    with (dataset as TQuery) do
    begin
      close;
      s := widestring(input);
      SQL.Text := s;
      if uppercase(copy(trim(widestring(input)),1,1)) = 'S' then
      begin
        open;
        Result := Data;
      end else
      begin
        execsql;
        Result := varnull;
      end;
      close;
    end;
  end;
end;

function Tdata.dsp_nestDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
var
  Str: string;
  c: integer;
  List: TStringList;
begin
  Str := WideString(Input);
  List := TStringList.Create;
  try
    List.Delimiter := ';';
    List.DelimitedText := Str;
    c := 0;
    sdq_detail1.DataSource := ds_shead1;
    sdq_detail2.DataSource := ds_sdetail1;
    sdq_detail3.DataSource := ds_sdetail2;
    sdq_detail4.DataSource := ds_sdetail3;
    while c<List.Count do
    begin
      Str := List[c];
      TQuery(Self.FindComponent(SFine[c])).SQL.Clear;
      TQuery(Self.FindComponent(SFine[c])).SQL.Add(Str);

      inc(c);
    end;
    TQuery(Self.FindComponent(SFine[List.Count])).DataSource := nil;
    sdq_head1.Open;
    result := dsp_nest.Data;
  finally
    sdq_head1.Close;
    sdq_detail1.Close;
    sdq_detail2.Close;
    sdq_detail3.Close;
    sdq_detail4.Close;
    List.Free;
  end;
end;

function Tdata.dsp_gennoDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
var
  S: string;
begin
  li_sts(2);
  try
    S := widestring(input);
    begin
      runno:=0; runyr:=0;
      compcd :=copy(input,1,pos(';',input)-1);
      runcd  :=copy(input,pos(';',input)+1,length(input)-pos(';',input)+1);
      sdq_genno.Params[0].Value := compcd;
      sdq_genno.Params[1].Value := runcd;
      sdq_genno.ExecProc;
      result := trim(sdq_genno.Params[2].Value);
    end;
  finally
    li_sts(0);
  end;
end;

function Tdata.dsp_getdatetimeDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
begin
  {  sdq_getdatetime.Close;
  sdq_getdatetime.SQL.Text := 'values current timestamp';
  sdq_getdatetime.Open;
  result := sdq_getdatetime.Fields[0].AsDateTime;
  sdq_getdatetime.Close;}
  result := now;
end;

function Tdata.dsp_driverDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
begin
  result := UpperCase(Trim(Conserv.DriverName));
end;

initialization
  TComponentFactory.Create(ComServer, Tdata,
    Class_data, ciMultiInstance, tmApartment);
end.
