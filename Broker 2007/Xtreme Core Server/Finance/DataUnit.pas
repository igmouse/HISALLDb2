unit DataUnit;

{$WARN SYMBOL_PLATFORM OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, ComServ, ComObj, VCLCom, DataBkr,
  DBClient, AppFinanceXCServ_TLB, StdVcl, {SDEngine,} DB, Provider, CommonKHS,
  cxListView, ComCtrls, Graphics, DBTables, Variants, SimpleDS;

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
    sdq_cmd: TQuery;
    sdq_head1: TQuery;
    sdq_detail1: TQuery;
    sdq_detail2: TQuery;
    sdq_detail3: TQuery;
    sdq_detail4: TQuery;
    sdq_getdatetime: TQuery;
    Session1: TSession;
    sp_genno: TStoredProc;
    dsp_procedure: TDataSetProvider;
    sp_procedure: TStoredProc;
    procedure RemoteDataModuleDestroy(Sender: TObject);
    procedure RemoteDataModuleCreate(Sender: TObject);
    function dsp_cmdDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_nestDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_getdatetimeDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function dsp_gennoDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    procedure sd_database1AfterDisconnect(Sender: TObject);
    function dsp_procedureDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
  private
    { Private declarations }
    FUserInfo: TUserInfo;
  protected
    class procedure UpdateRegistry(Register: Boolean; const ClassID, ProgID: string); override;
    procedure Login(var dep_cd, user_name, password, IP: WideString); safecall;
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

uses
  AppFinaceXCServUnit;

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

procedure TData.RemoteDataModuleDestroy(Sender: TObject);
var
  i: integer;
  SL: TStringList;
begin
  if LI<>nil then
  begin
    AppFinanceXCServFrm.lv_connect.Items.Delete(AppFinanceXCServFrm.lv_connect.Items.IndexOf(LI));
    Session1.Close;
  end;  
end;

procedure TData.RemoteDataModuleCreate(Sender: TObject);
begin
  sd_database.Close;
  sd_database.Params.Clear;
  sd_database.Params.Add('User Name='+Conserv.User_Name);
  sd_database.Params.Add('Password='+Conserv.Password);
  sd_database.AliasName := Conserv.DataBase;
  //Session1.Open;
end;

function TData.dsp_cmdDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
var
  s: string;
begin
  try
    li_sts(2);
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
         li_sts(1);
         Result := Data;
         close;
       end
       else
       begin
         li_sts(1);
         execsql;
         Result := varnull;
       end;
      end;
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
        TQuery(Self.FindComponent(SFine[c])).SQL.Clear;
        TQuery(Self.FindComponent(SFine[c])).SQL.Add(Str);

        inc(c);
      end;

      TQuery(Self.FindComponent(SFine[List.Count])).DataSource := nil;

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

{function TData.dsp_gennoDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
label l0;
begin
  li_sts(2);
  try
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
      //li_sts(1);
      mydate := GetDateTimeServer;
      DecodeDate(mydate,Y1,M1,D1);
      DecodeDate(sdq_genno.FieldByName('PB_RUN_DATE').AsDateTime,Y2,M2,D2);

      if sdq_genno.FieldByName('PB_UPDATE_STS').Value='Y' then
      begin
        if y1>y2 then
        begin
          runno:=1;
          runyr:=y1;
          //li_sts(1);
          sdq_genno.close;
          sdq_genno.SQL.Text := 'update pbm_ctrl_detail set pb_run_no=2,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_cmp_cd = '''+compcd+''' and pb_run_cd='''+runcd+'''';
          sdq_genno.execsql;
        end
        else
        if y1=y2 then
        begin
           runno := sdq_genno.FieldByName('PB_RUN_NO').Value;
           runyr := sdq_genno.FieldByName('PB_RUN_yr').Value;
           //li_sts(1);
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
          //li_sts(1);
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
            //li_sts(1);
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
              //li_sts(1);
              sdq_genno.close;
              sdq_genno.SQL.Text := 'update pbm_ctrl_detail set pb_run_no=2,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_cmp_cd = '''+compcd+''' and pb_run_cd='''+runcd+'''';
              sdq_genno.execsql;
            end
            else
            if d1=d2 then
            begin
              runno:=sdq_genno.FieldByName('PB_RUN_NO').Value;
              runyr:=sdq_genno.FieldByName('PB_RUN_yr').Value;
              //li_sts(1);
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
        //li_sts(1);
        sdq_genno.close;
        sdq_genno.SQL.Text := 'update pbm_ctrl_detail set pb_run_no=pb_run_no+1,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_cmp_cd = '''+compcd+''' and pb_run_cd='''+runcd+'''';
        sdq_genno.execsql;
      end;
      sdq_genno.close;
      log:='';
      result := inttostr(runyr)+inttostr(runno);
    end;
  finally
    //LI.ImageIndex := 0;
    li_sts(0);
  end;
end;}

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

procedure TData.Login(var dep_cd, user_name, password, IP: WideString);
begin
  try
    with AppFinanceXCServFrm do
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
  except
    //show
  end;  
end;

function TData.GetDateTimeServer: TDateTime;
begin
  sdq_getdatetime.Close;
  sdq_getdatetime.SQL.Text := 'values current timestamp';
  sdq_getdatetime.Open;
  result := sdq_getdatetime.Fields[0].AsDateTime;
  sdq_getdatetime.Close;
end;

procedure TData.li_sts(sts: integer);
var
  B: TBitmap;
begin
  try
    if LI<>nil then
      LI.StateIndex := sts;
  except

  end;
end;

procedure TData.sd_database1AfterDisconnect(Sender: TObject);
begin
  //if LI<>nil then
  //  LI.StateIndex := 0;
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
      case VarType(input[i]) of
        varSmallint,
        varInteger,
        varInt64,
        varLongWord,
        varShortInt: begin
                       sp_procedure.Params[k].DataType := ftInteger;
                     end;
        varCurrency: begin
                       sp_procedure.Params[k].DataType := ftCurrency;
                     end;
        varSingle,
        varDouble:   begin
                       sp_procedure.Params[k].DataType := ftFloat;
                     end;
        varString,
        varOleStr:   begin
                       sp_procedure.Params[k].DataType := ftString;
                     end;
      end;
      sp_procedure.Params[k].Value := input[i];
      inc(k);
    end;
    sp_procedure.ExecProc;
    try
      li_sts(1);
      if UpperCase(VarToStr(input[0]))='OUTPUT' then
      begin
        result := sp_procedure.Params[0].Value;
        sp_procedure.Params[0].Value := varnull;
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
