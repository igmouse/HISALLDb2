unit DataUnit;

{$WARN SYMBOL_PLATFORM OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, ComServ, ComObj, VCLCom, DataBkr,
  DBClient, AppFinanceSDXCServ_TLB, StdVcl, SDEngine, DB, Provider, CommonKHS,
  ComCtrls, Variants;

type
  TData = class(TRemoteDataModule, IData)
    dsp_getdatetime: TDataSetProvider;
    dsp_genno: TDataSetProvider;
    dsp_cmd: TDataSetProvider;
    dsp_nest: TDataSetProvider;
    ds_shead1: TDataSource;
    ds_sdetail1: TDataSource;
    ds_sdetail2: TDataSource;
    ds_sdetail3: TDataSource;
    dsp_procedure: TDataSetProvider;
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
    function dsp_procedureDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
  private
    { Private declarations }
    FUserInfo: TUserInfo;
  protected
    class procedure UpdateRegistry(Register: Boolean; const ClassID, ProgID: string); override;
    procedure Login(var dep_cd, user_name, password, ip: WideString); safecall;
    function GetDateTimeServer: TDateTime;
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

uses AppFinanceSDXCServUnit;

{$R *.DFM}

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

procedure TData.RemoteDataModuleCreate(Sender: TObject);
begin
  sd_database.Close;
  sd_database.Params.Clear;
  sd_database.Params.Add('User Name='+Conserv.User_Name);
  sd_database.Params.Add('Password='+Conserv.Password);
  sd_database.RemoteDatabase := Conserv.DataBase;
  try
    sd_database.Open;
  except
  
  end;
  SDSession1.Open;
end;

procedure TData.RemoteDataModuleDestroy(Sender: TObject);
var
  i: integer;
  SL: TStringList;
begin
  if LI<>nil then
  begin
    AppFinanceSDXCServFrm.lv_connect.Items.Delete(AppFinanceSDXCServFrm.lv_connect.Items.IndexOf(LI));
  end;  
end;

procedure TData.Login(var dep_cd, user_name, password, ip: WideString);
begin
  with AppFinanceSDXCServFrm do
  begin
    LI := lv_connect.Items.Add;
    LI.Caption := user_name;
    LI.SubItems.Add(dep_cd);
    LI.SubItems.Add(IP);
    LI.StateIndex := 0;
    LI.Data := self;
    FUserInfo.dep_cd    := dep_cd;
    FUserInfo.user_name := user_name;
    FUserInfo.IP := IP;
    LI.SubItems.Add(password);
    FUserInfo.password := password;
  end;
end;

function TData.GetDateTimeServer: TDateTime;
begin
  sdq_getdatetime.Close;
  if Conserv.DriverName='DB2' then
    sdq_getdatetime.SQL.Text := 'values current timestamp'
  else
    sdq_getdatetime.SQL.Text := 'select GetDate()';
  sdq_getdatetime.Open;
  result := sdq_getdatetime.Fields[0].AsDateTime;
  sdq_getdatetime.Close;
end;

procedure TData.li_sts(sts: integer);
begin
  if LI<>nil then
    LI.StateIndex := sts;
end;

function TData.dsp_cmdDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
var
  s: string;
begin
  try
    s := widestring(input);
    if trim(s)='' then
      exit;
    li_sts(2);
    sdq_cmd.close;
    sdq_cmd.SQL.Text := s;
    if uppercase(s[1]) = 'S' then
    begin
      sdq_cmd.open;
      li_sts(1);
      Result := dsp_cmd.Data;
      sdq_cmd.close;
    end
    else
    begin
      li_sts(1);
      sdq_cmd.ExecSQL;
    end;
  finally
    li_sts(0);
  end;
end;

function TData.dsp_nestDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
var
  Str: string;
  c: integer;
  List: TStringList;
begin
  li_sts(2);
  try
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
        TSDQuery(Self.FindComponent(SFine[c])).SQL.Clear;
        TSDQuery(Self.FindComponent(SFine[c])).SQL.Add(Str);
        inc(c);
      end;

      TSDQuery(Self.FindComponent(SFine[List.Count])).DataSource := nil;

      sdq_head1.Open;
      li_sts(1);
      result := dsp_nest.Data;
    finally
      sdq_head1.Close;
      sdq_detail1.Close;
      sdq_detail2.Close;
      sdq_detail3.Close;
      sdq_detail4.Close;
      List.Free;
    end;
  finally
    li_sts(0);
  end;
end;

function TData.dsp_gennoDataRequest(Sender: TObject;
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
      sp_genno.Params[0].Value := compcd;
      sp_genno.Params[1].Value := runcd;
      sp_genno.ExecProc;
      result := sp_genno.Params[2].Value;
    end;
  finally
    li_sts(0);
  end;
end;

function TData.dsp_getdatetimeDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
begin
  try
    li_sts(2);
    result := GetDateTimeServer;
  finally
    li_sts(0);
  end;
end;

function TData.dsp_procedureDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
var
  i, k: integer;
begin
  li_sts(2);
  try
    sp_procedure.Prepared := false;
    sp_procedure.StoredProcName := VarToStr(input[1]);
    sp_procedure.Prepared := true;
    //sp_procedure.Prepare;
    k := 0;
    if UpperCase(VarToStr(input[0]))='OUTPUT' then
    begin
      k := 1;
    end;
    // 'OUTPUT', Storeprocedure, [Something]
    for i := VarArrayLowBound(input, 1)+2 to VarArrayHighBound(input, 1) do
    begin
      sp_procedure.Params[k].Value := input[i];
      inc(k);
    end;
    try
      li_sts(1);
      if UpperCase(VarToStr(input[0]))='OUTPUT' then
      begin
        result := sp_procedure.Params[0].Value;
      end;
    except

    end;
  finally
    li_sts(0);
  end;
end;

initialization
  TComponentFactory.Create(ComServer, TData,
    Class_Data, ciMultiInstance, tmApartment);
end.
