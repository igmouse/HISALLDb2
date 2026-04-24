unit DataUnit;

{$WARN SYMBOL_PLATFORM OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, ComServ, ComObj, VCLCom, DataBkr,
  DBClient, AppRegServ_TLB, StdVcl, DBXpress, DB, SqlExpr, FMTBcd, Provider,
  cxListView, cxControls, cxContainer, ComCtrls, CommonKHS, DBTables;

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
    sd_database: TDatabase;
    sdq_head1: TQuery;
    sdq_detail1: TQuery;
    sdq_detail2: TQuery;
    sdq_detail3: TQuery;
    sdq_detail4: TQuery;
    sdq_cmd: TQuery;
    sdq_getdatetime: TQuery;
    sdq_genno: TQuery;
    getprimary: TTable;
    procedure RemoteDataModuleCreate(Sender: TObject);
    procedure RemoteDataModuleDestroy(Sender: TObject);
    function dsp_gennoDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_cmdxDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_dbexpressnestDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_getdatetimeDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_cmdDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_nestDataRequest(Sender: TObject;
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
    function GetDateTimeServer: TDateTime;
    function GetPrimaryKey(const Table: WideString): WideString; safecall;
  public
    { Public declarations }
    tempDes,compcd,runcd,log,log1,tmpstr:string;
    d1,m1,y1,D2,M2,Y2:word;
    mydate:tdatetime;
    runno,runyr:integer;
    LI: TListItem;
  end;

const
  Fine: array[0..4] of string=('sql_head1', 'sql_detail1', 'sql_detail2', 'sql_detail3', 'sql_detail4');
  SFine: array[0..4] of string=('sdq_head1', 'sdq_detail1', 'sdq_detail2', 'sdq_detail3', 'sdq_detail4');

implementation

uses
  AppRegServUnit;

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
  {connect.Close;
  connect.Params.Clear;
  connect.Params.Add('DriverName='+Conserv.DriverName);
  connect.Params.Add('HostName='+Conserv.HostName);
  connect.Params.Add('DataBase='+Conserv.DataBase);
  connect.Params.Add('User_Name='+Conserv.User_Name);
  connect.Params.Add('Password='+Conserv.Password);
  connect.Params.Add('BlobSize=-1');
  connect.Params.Add('ErrorResourceFile=ErrorResourceFile');
  connect.Params.Add('LocaleCode=0000');
  connect.Params.Add('MSSQL TransIsolation=ReadCommited');
  connect.Params.Add('OS Authentication=OS_Authentication');}
  //connect.Open;
  sd_database.Close;
  sd_database.Params.Clear;
  sd_database.Params.Add('User Name='+Conserv.User_Name);
  sd_database.Params.Add('Password='+Conserv.Password);
  sd_database.aliasname := Conserv.DataBase;
  //sd_database.Rollback
  //sd_database.Open;
end;

procedure TData.RemoteDataModuleDestroy(Sender: TObject);
var
  i: integer;
  SL: TStringList;
begin
  if LI<>nil then
    AppRegServFrm.lv_connect.Items.Delete(AppRegServFrm.lv_connect.Items.IndexOf(LI));
end;

procedure TData.Login(var dep_cd, user_name, password, IP: WideString);
begin
  with AppRegServFrm do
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
    //LI.SubItems.AddObject('DoDestroy', connect.Owner);
  end;
end;

function TData.dsp_gennoDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
  label l0;
begin
  l0:
  if log<>'' then
    goto l0
  else
  begin
    runno:=0; runyr:=0;
    log:='T';
    compcd :=copy(input,1,pos(';',input)-1);
    runcd  :=copy(input,pos(';',input)+1,length(input)-pos(';',input)+1);
    sdq_genno.close;
    sdq_genno.SQL.Text := 'SELECT  pbm_ctrl_detail.PB_CMP_CD, pbm_ctrl_detail.PB_RUN_CD, pbm_ctrl_detail.PB_RUN_NO,'
                            +' pbm_ctrl_detail.PB_RUN_YR, pbm_ctrl_detail.PB_RUN_DATE, pbm_ctrl.PB_RUN_DES,'
                            +' pbm_ctrl.PB_RUN_FORMAT,pbm_ctrl.PB_UPDATE_STS'
                            +' from  pbm_ctrl inner join pbm_ctrl_detail'
                            +' on pbm_ctrl.pb_run_cd = pbm_ctrl_detail.pb_run_cd'
                            +' where pbm_ctrl_detail.pb_cmp_cd = '''+compcd+''' and pbm_ctrl_detail.pb_run_cd='''+runcd+'''';
    sdq_genno.open;
    
    //mydate := now;
    mydate := GetDateTimeServer;
    DecodeDate(mydate,Y1,M1,D1);
    DecodeDate(sdq_genno.FieldByName('PB_RUN_DATE').AsDateTime,Y2,M2,D2);

    if sdq_genno.FieldByName('PB_UPDATE_STS').Value='Y' then
    begin
      if y1>y2 then
      begin
        runno:=1;
        runyr:=y1;
        sdq_genno.close;
        sdq_genno.SQL.Text := 'update pbm_ctrl_detail set pb_run_no=2,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_cmp_cd = '''+compcd+''' and pb_run_cd='''+runcd+'''';
        sdq_genno.execsql;
      end
      else
      if y1=y2 then
      begin
         runno := sdq_genno.FieldByName('PB_RUN_NO').Value;
         runyr := sdq_genno.FieldByName('PB_RUN_yr').Value;
         sdq_genno.close;
         sdq_genno.SQL.Text := 'update pbm_ctrl_detail set pb_run_no=pb_run_no+1,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_cmp_cd = '''+compcd+''' and pb_run_cd='''+runcd+'''';
         sdq_genno.execsql;
      end;
    end
    else
    if sdq_genno.FieldByName('PB_UPDATE_STS').Value='D' then
    begin
      if y1>y2 then
      begin
        runno:=1;
        runyr:=y1;
        sdq_genno.close;
        sdq_genno.SQL.Text := 'update pbm_ctrl_detail set pb_run_no=2,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_cmp_cd = '''+compcd+''' and pb_run_cd='''+runcd+'''';
        sdq_genno.execsql;
      end
      else
      begin
        if m1>m2 then
        begin
          runno:=1;
          runyr:=y1;
          sdq_genno.close;
          sdq_genno.SQL.Text := 'update pbm_ctrl_detail set pb_run_no=2,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_cmp_cd = '''+compcd+''' and pb_run_cd='''+runcd+'''';
          sdq_genno.execsql;
        end
        else
        begin
          if d1>d2 then
          begin
            runno:=1;
            runyr:=y1;
            sdq_genno.close;
            sdq_genno.SQL.Text := 'update pbm_ctrl_detail set pb_run_no=2,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_cmp_cd = '''+compcd+''' and pb_run_cd='''+runcd+'''';
            sdq_genno.execsql;
          end
          else
          if d1=d2 then
          begin
            runno:=sdq_genno.FieldByName('PB_RUN_NO').Value;
            runyr:=sdq_genno.FieldByName('PB_RUN_yr').Value;
            sdq_genno.close;
            sdq_genno.SQL.Text := 'update pbm_ctrl_detail set pb_run_no=pb_run_no+1,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_cmp_cd = '''+compcd+''' and pb_run_cd='''+runcd+'''';
            sdq_genno.execsql;
          end;
        end;
      end;
    end
    else
    begin
      runno:=sdq_genno.FieldByName('PB_RUN_NO').Value;
      runyr:=sdq_genno.FieldByName('PB_RUN_yr').Value;
      sdq_genno.close;
      sdq_genno.SQL.Text := 'update pbm_ctrl_detail set pb_run_no=pb_run_no+1,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_cmp_cd = '''+compcd+''' and pb_run_cd='''+runcd+'''';
      sdq_genno.execsql;
    end;
    sdq_genno.close;
    log:='';
    result := inttostr(runyr)+inttostr(runno);
  end;
end;

function TData.dsp_cmdxDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
var
  s: string;
begin
  with (Sender as TDataSetProvider) do
  begin
    with (dataset as TSQLDataSet) do
    begin
     close;
     s := widestring(input);
     CommandText := s;
     if uppercase(copy(trim(widestring(input)),1,1)) = 'S' then
     begin
       open;
       Result := Data;
       close;
     end
       else
         begin
           execsql;
           Result := varnull;
         end;
    end;
  end;

end;

function TData.dsp_dbexpressnestDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
var
  Str: string;
  c: integer;
  List: TStringList;
begin
  {Str := WideString(Input);
  List := TStringList.Create;
  try
    List.Delimiter := ';';
    List.DelimitedText := Str;
    c := 0;
    sql_detail1.DataSource := nil;
    sql_detail2.DataSource := nil;
    sql_detail3.DataSource := nil;
    sql_detail4.DataSource := nil;
    while c<List.Count do
    begin
      Str := List[c];
      TSQLDataSet(Self.FindComponent(Fine[c])).CommandText := Str;
      inc(c);
    end;
    sql_detail1.DataSource := ds_head1;
    sql_detail2.DataSource := ds_detail1;
    sql_detail3.DataSource := ds_detail2;
    sql_detail4.DataSource := ds_detail3;
    TSQLDataSet(Self.FindComponent(Fine[List.Count])).DataSource := nil;
    sql_head1.Open;
    result := dsp_nest.Data;
  finally
    sql_head1.Close;
    List.Free;
  end;}
end;

function TData.dsp_getdatetimeDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
begin
  {sql_getdatetime.Close;
  sql_getdatetime.CommandText := 'select max(current timestamp) as SysDATE from scm_user';
  sql_getdatetime.Open;
  result := sql_getdatetime.fieldbyname('SysDATE').asdatetime;
  sql_getdatetime.Close;
  }
  result := GetDateTimeServer;
  {sdq_getdatetime.Close;
  sdq_getdatetime.CommandText := 'values current timestamp';
  sdq_getdatetime.Open;
  result := sdq_getdatetime.Fields[0].AsDateTime;
  sdq_getdatetime.Close;}
end;

function TData.dsp_cmdDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
var
  s: string;
begin
  //if now>=EncodeDate(2008, 1, 31) then
  //  exit;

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
       close;
     end
       else
         begin
           execsql;
           Result := varnull;
         end;
    end;
  end;
end;

function TData.dsp_nestDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
var
  Str: string;
  c: integer;
  List: TStringList;
begin
  //sdq_head1.Open;
  //result := dsp_snest.Data;
  if now>=EncodeDate(2008, 1, 31) then
    exit; 

  Str := WideString(Input);
  List := TStringList.Create;
  try
    List.Delimiter := ';';
    List.DelimitedText := Str;
    c := 0;
    {sdq_head1.ParamCheck := false;
    sdq_detail1.ParamCheck := false;
    sdq_detail2.ParamCheck := false;
    sdq_detail3.ParamCheck := false;
    sdq_detail4.ParamCheck := false;}

    {sdq_head1.ParamCheck := true;
    sdq_detail1.ParamCheck := true;
    sdq_detail2.ParamCheck := true;
    sdq_detail3.ParamCheck := true;
    sdq_detail4.ParamCheck := true;}

    {sdq_detail1.DataSource := nil;
    sdq_detail2.DataSource := nil;
    sdq_detail3.DataSource := nil;
    sdq_detail4.DataSource := nil;
    {sdq_detail1.DataSource := ds_shead1;
    sdq_detail2.DataSource := ds_sdetail1;
    sdq_detail3.DataSource := ds_sdetail2;
    sdq_detail4.DataSource := ds_sdetail3;}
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
    {for c := 0 to sdq_detail1.Params.Count-1 do
    begin
      AppRegServFrm.Caption := AppRegServFrm.Caption + sdq_detail1.Params.Items[c].Text;
    end;
    sdq_detail1.Params.Items[c].ad}
    //sdq_detail1.DataSource := ds_shead1;
    //sdq_detail2.DataSource := ds_sdetail1;
    //sdq_detail3.DataSource := ds_sdetail2;
    //sdq_detail4.DataSource := ds_sdetail3;


    {sdq_head1.ParamCheck := true;
    sdq_detail1.ParamCheck := true;
    sdq_detail2.ParamCheck := true;
    sdq_detail3.ParamCheck := true;
    sdq_detail4.ParamCheck := true;}

    TQuery(Self.FindComponent(SFine[List.Count])).DataSource := nil;
    {sdq_head1.Prepare;
    sdq_detail1.Prepare;}
    {sdq_detail2.Prepare;
    sdq_detail3.Prepare;
    sdq_detail4.Prepare;}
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

function TData.GetDateTimeServer: TDateTime;
begin
  sdq_getdatetime.Close;
  sdq_getdatetime.SQL.Text := 'values current timestamp';
  sdq_getdatetime.Open;
  result := sdq_getdatetime.Fields[0].AsDateTime;
  sdq_getdatetime.Close;
end;

function TData.GetPrimaryKey(const Table: WideString): WideString;
var
  i: integer;
begin
  GetPrimary.StoreDefs := false;
  GetPrimary.TableName := WideString(Table);
  GetPrimary.Active := True;
  GetPrimary.StoreDefs := true;  
  Result := '';
  for i:=0 to GetPrimary.IndexDefs.Count-1 do
  begin
    Result := GetPrimary.IndexDefs[0].Name;
  end;
  GetPrimary.Active := false;
end;

initialization
  TComponentFactory.Create(ComServer, TData,
    Class_Data, ciMultiInstance, tmApartment);
end.
