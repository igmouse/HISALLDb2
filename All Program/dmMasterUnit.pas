unit dmMasterUnit;

interface

uses
  SysUtils, Classes, DB, DBClient, MConnect, SConnect, siComp, commonkhs, windows, Forms, Dialogs,
  ppEndUsr, ppBands, ppCache, ppClass, ppProd, ppReport, ppComm, ppRelatv,
  ppDB, ppDBPipe, Variants, Provider, SOAPConn, ObjBrkr, ppParameter, Messages, Generics.Defaults,
  Generics.Collections, ppDesignLayer, PCSCConnector, MD_PCSC, DateUtils, IOUtils, ShellApi, Strutils, Controls;

type
  Tdm_master = class(TDataModule)
    socket_conn: TSocketConnection;
    cds_utility: TClientDataSet;
    cds_pfx: TClientDataSet;
    cds_reli: TClientDataSet;
    cds_nation: TClientDataSet;
    cds_occp: TClientDataSet;
    cds_race: TClientDataSet;
    cds_street: TClientDataSet;
    cds_prov: TClientDataSet;
    cds_ampr: TClientDataSet;
    cds_dist: TClientDataSet;
    cds_pay: TClientDataSet;
    cds_ar_code: TClientDataSet;
    cds_dep: TClientDataSet;
    cds_getdata: TClientDataSet;
    cds_cmp: TClientDataSet;
    ds_cmp: TDataSource;
    ds_dep: TDataSource;
    ds_pfx: TDataSource;
    ds_reli: TDataSource;
    ds_nation: TDataSource;
    ds_occp: TDataSource;
    ds_race: TDataSource;
    ds_street: TDataSource;
    ds_prov: TDataSource;
    ds_ampr: TDataSource;
    ds_dist: TDataSource;
    ds_pay: TDataSource;
    ds_ar_code: TDataSource;
    cds_ctry: TClientDataSet;
    ds_ctry: TDataSource;
    cds_fn_code: TClientDataSet;
    ds_fn_code: TDataSource;
    cds_lab_code: TClientDataSet;
    cds_xray_code: TClientDataSet;
    cds_service_code: TClientDataSet;
    ds_service_code: TDataSource;
    ds_lab_code: TDataSource;
    ds_xray_code: TDataSource;
    ds_df_code: TDataSource;
    cds_df_code: TClientDataSet;
    siLangDispatcher1: TsiLangDispatcher;
    cds_dr: TClientDataSet;
    ds_dr: TDataSource;
    cds_package: TClientDataSet;
    ds_package: TDataSource;
    cds_emp: TClientDataSet;
    ds_emp: TDataSource;
    cds_fnm_document_type: TClientDataSet;
    ds_fnm_document_type: TDataSource;
    cds_paydes: TClientDataSet;
    ds_paydes: TDataSource;
    cds_expend_grp1: TClientDataSet;
    ds_expend_grp1: TDataSource;
    cds_user: TClientDataSet;
    ds_user: TDataSource;
    cds_fnm_tranfer: TClientDataSet;
    ds_fnm_tranfer: TDataSource;
    cds_fnm_paydes: TClientDataSet;
    ds_fnm_paydes: TDataSource;
    cds_pbm_icd10: TClientDataSet;
    ds_pbm_icd10: TDataSource;
    cds_pbm_icd9: TClientDataSet;
    ds_pbm_icd9: TDataSource;
    ClientDataSet1: TClientDataSet;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    ppDBPipeline2: TppDBPipeline;
    ppDBPipeline1: TppDBPipeline;
    ppReport1: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppDesigner1: TppDesigner;
    ClientDataSet2: TClientDataSet;
    cds_opm_chief: TClientDataSet;
    ds_opm_chief: TDataSource;
    DataSource3: TDataSource;
    ClientDataSet3: TClientDataSet;
    ClientDataSet4: TClientDataSet;
    cds_procedure: TClientDataSet;
    cds_datatimeserver: TClientDataSet;
    DataSetProvider1: TDataSetProvider;
    cds_phm_drug: TClientDataSet;
    cd_phm_drug: TDataSource;
    cds_hosital: TClientDataSet;
    ds_hosital: TDataSource;
    sob_balance: TSimpleObjectBroker;
    cds_def_reg: TClientDataSet;
    ds_def_reg: TDataSource;
    cds_insurance: TClientDataSet;
    ds_insurance: TDataSource;
    cds_def_pay: TClientDataSet;
    ds_def_pay: TDataSource;
    cds_type: TClientDataSet;
    ds_type: TDataSource;
    cds_sts: TClientDataSet;
    ds_sts: TDataSource;
    cds_pro: TClientDataSet;
    cds_specify_sts: TClientDataSet;
    ds_specify_sts: TDataSource;
    cds_assign_sts: TClientDataSet;
    ds_assign_sts: TDataSource;
    cds_BCCHARTOFACCOUNT: TClientDataSet;
    ds_BCCHARTOFACCOUNT: TDataSource;
    cds_temp: TClientDataSet;
    cds_insure: TClientDataSet;
    ds_insure: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
    FPCSC: TPCSC;
  public
    { Public declarations }
    specify_sts: TDictionary<String, String>;
    assign_send: TDictionary<String, String>;
    function AccDatabase(command: string): TClientDataSet;
    procedure GetDatabase;
    procedure initialed;
    procedure GetLookup(cmp: string; XFile: string; cds_get: TClientDataSet);
    procedure GetXMLLookup(cds: TClientDataSet);
    function GetDateTime: TDateTime;
    procedure GetDBMasterTranfer;
    procedure GetBCAR;
    function GetDisableSpaceAndNil(AText:string): string;
    function GetThaiToENG(Thai :string): string;
    function FinanceShowMessage(pb_pay_cd: string): boolean;

    function CompareGetFileLastModDate(filename, cFilename: string): boolean;
    function CompareFileCreationTimeUtc(const aFile1, aFile2: String): integer;
    function CompareGetFileLastModDate2(filename, cFilename: string): integer;
    function CompareFileBydate(const aFile1Local, aFileServer: String): boolean;
    function CopyAllFiles(sFrom, sTo: string; Protect: boolean): boolean;

    procedure SentLineauto(token, edMsg: string; sticker: boolean; sticker_group, sticker_id: integer);
    function Sent_HISTOBC_Api(const URL, JSONData: string): string;
    function Sent_HISTOBC_Cancel_Api(const URL: string): string;
    function Authorized(companyCode, Form, componentStr, userCode: string): Boolean;
  end;

var
  dm_master: Tdm_master;
  HISAll_autoupdate: string;
  FileLo: String;
  noIdd13_ssoId: Boolean;
  //dlldata, dll_user,dll_use_cmp_cd ,dll_em_cmp_cd ,dll_em_cd, dll_dft_cmp_cd, dll_dft_dep_cd, dll_user_type :string;

const
  token_changePaycd_Alert = 'gvybgI6idE8dEDeqRiR1lV1NbamlIi70ABeXmR8DKBc';

function SQLProcedure(V: OleVariant): OleVariant;

implementation

uses ProgressBarUnit, clTcpClient, clTcpClientTls, clHttp, clHttpRequest;

{$R *.dfm}

//uses ProgressBarUnit;

{ Tdm_master }

function Tdm_master.Authorized(companyCode: string; Form: string; componentStr: string; userCode: string): Boolean;
var
  SC_PGM_FORM_CD,
  SC_PGM_ITEM_CD: string;
begin
  try
    result := false;
    cds_temp.Close;
    cds_temp.CommandText :=
      'select SC_PGM_USE from SCM_USER_ACCESS where pb_user=''' +
      userCode + ''' and pb_cmp_cd=''' + companyCode +
      ''' and upper(SC_PGM_FORM_CD)=''' + UpperCase(Form) +
      ''' and upper(SC_PGM_ITEM_CD)=''' + UpperCase(componentStr) +
      ''' and SC_PGM_CD=''HISALL''';
    cds_temp.Open;
    if cds_temp.FieldByName('SC_PGM_USE').AsString = '1' then
    begin
      result := true;
    end;
  finally
    cds_temp.Close;
  end;
end;

function Tdm_master.Sent_HISTOBC_Api(const URL, JSONData: string): string;
var
  NetClient: TclHttp;
  NetClientRequest: TclHttpRequest;
  Response: TStrings;
begin
  try
    NetClient := TclHttp.Create(nil);
    NetClientRequest := TclHttpRequest.Create(nil);
    Response := TStringList.Create;
    try
      // Prepare the request
      NetClientRequest.BuildJSONRequest(JSONData);
      NetClientRequest.Header.ContentType := 'application/json';
      NetClientRequest.Header.Charset := 'utf-8';

      // Send the request
      NetClient.Post(URL, NetClientRequest, Response);

      // Return the server's response
      Result := Response.Text;
    finally
      NetClient.Free;
      NetClientRequest.Free;
      Response.Free;
    end;
  except

  end;
end;


function Tdm_master.Sent_HISTOBC_Cancel_Api(const URL: string): string;
var
  NetClient: TclHttp;
  NetClientRequest: TclHttpRequest;
  Response: TStrings;
begin
  try
    NetClient := TclHttp.Create(nil);
    NetClientRequest := TclHttpRequest.Create(nil);
    Response := TStringList.Create;
    try
      // Prepare the request
      //NetClientRequest.BuildJSONRequest(JSONData);
      NetClientRequest.Header.ContentType := 'application/json';
      NetClientRequest.Header.Charset := 'utf-8';

      // Send the request
      NetClient.Get(URL, NetClientRequest, Response);

      // Return the server's response
      Result := Response.Text;
    finally
      NetClient.Free;
      NetClientRequest.Free;
      Response.Free;
    end;
  except

  end;
end;



procedure Tdm_master.SentLineauto(token, edMsg: string; sticker: boolean; sticker_group, sticker_id: integer);
var
  json: string;
  response: TStrings;
  Netclient: tclhttp;
  NetClientRequest: TclHttpRequest;
  wMsg: string;
begin
try
  if sticker then
    wMsg := 'stickerPackageId='+inttostr(sticker_group)+'&stickerId='+inttostr(sticker_id)+'&message='+edMsg
  else
     wMsg := 'message='+edMsg;

//  wMsg := 'message=' + edMsg + '';
//  wMsg := 'message=' + wMsg + '';
  try
    response := Tstrings.create();
    Netclient := TclHttp.create(nil);
    NetClientRequest := TclHttpRequest.create(nil);
    response := TstringList.create();
    json := wMsg;
    NetClientRequest.BuildJSONRequest(json);
    NetClientRequest.Header.ContentType := 'application/x-www-form-urlencoded';
    NetClientRequest.Header.Authorization := 'Bearer ' + token;
    NetClientRequest.Header.Charset := 'UTF-8' ;
    NetClient.Post('https://notify-api.line.me/api/notify', NetClientRequest, response);
    json := response.Text ;
  finally
    response.Free;
    Netclient.Free;
    NetClientRequest.Free;
  end
except
   Raise ;
end;
end;

//procedure Tdm_master.SentLineauto(token, edMsg: string);
//var
//  Response: String;
//  HTTPClient: TidHTTP;
//  StrStreem: TStringStream;
//  LHandler: TIdSSLIOHandlerSocketOpenSSL;
//  wMsg: string;
//begin
//  // wMsg := 'message='+edMsg+''+
//  // '&stickerPackageId=2&stickerId=34&imageThumbnail=''&imageFullsize='' ';
//
//  wMsg := 'message=' + edMsg + '';
//  try
//    StrStreem := TStringStream.Create(wMsg, TEncoding.UTF8);
//    try
//      HTTPClient := TidHTTP.Create;
//      try
////        LHandler := TIdSSLIOHandlerSocketOpenSSL.Create(nil);
//        with HTTPClient do
//        begin
////          IOHandler := LHandler;
//          HandleRedirects := True;
//          request.Method := 'POST';
//          request.ContentType := 'application/x-www-form-urlencoded';
//          // Request.ContentType:='application/json';
//          request.CustomHeaders.FoldLines := False;
//          request.CustomHeaders.Add('Authorization:Bearer ' + token);
//        end;
//        Response := HTTPClient.Post('https://notify-api.line.me/api/notify', StrStreem);
//        // Memo1.Lines.Text := Response;
//      finally
//        HTTPClient.Free;
//        LHandler.Free;
//      end;
//    finally
//      StrStreem.Free;
//    end;
//  except
//    Raise ;
//  end;
//
////  Aleart := True;
//end;

function Tdm_master.CompareGetFileLastModDate(filename, cFilename: string): boolean;
var
  fileDate, cFiledate: integer;
  rFileDate, rCFiledate: Tdatetime;
begin
  Result := False;

  fileDate := FileAge(filename);
  cFiledate := FileAge(cFilename);

  // Did we get the file age OK?
  if fileDate > -1 then
    rFileDate := FileDateToDateTime(fileDate)
  else
    exit;

  if cFiledate > -1 then
    rCFiledate := FileDateToDateTime(cFiledate)
  else
    exit;

  if cFilename > filename then
    result := true;
end;

function Tdm_master.CompareGetFileLastModDate2(filename, cFilename: string): integer;
var
  fileDate, cFiledate: integer;
  rFileDate, rCFiledate: Tdatetime;
begin
  fileDate := FileAge(filename);
  cFiledate := FileAge(cFilename);

  // Did we get the file age OK?
  if fileDate > -1 then
    rFileDate := FileDateToDateTime(fileDate)
  else
    exit;

  if cFiledate > -1 then
    rCFiledate := FileDateToDateTime(cFiledate)
  else
    exit;

  Result := CompareDateTime(rFileDate, rCFiledate);

end;

function Tdm_master.CompareFileCreationTimeUtc(const aFile1, aFile2: String): integer;
var
  lCreationTime1: TDateTime;
  lCreationTime2: TDateTime;
begin

  lCreationTime1 := TFile.GetLastWriteTimeUtc(aFile1);
  lCreationTime2 := TFile.GetLastWriteTimeUtc(aFile2);

  Result := CompareDateTime(lCreationTime1, lCreationTime2);

end;

function Tdm_master.CopyAllFiles(sFrom, sTo: string; Protect: boolean): boolean;
{ Copies files or directory to another directory. }
var
  F: TShFileOpStruct;
  ResultVal: integer;
  tmp1, tmp2: string;
begin
  FillChar(F, SizeOf(F), #0);
  Screen.Cursor := crHourGlass;
  try
    F.Wnd   := 0;
    F.wFunc := FO_COPY;
    { Add an extra null char }
    tmp1    := sFrom + #0;
    tmp2    := sTo + #0;
    F.pFrom := PChar(tmp1);
    F.pTo   := PChar(tmp2);

    if Protect then
      F.fFlags := FOF_RENAMEONCOLLISION or FOF_SIMPLEPROGRESS
    else
      F.fFlags := FOF_SIMPLEPROGRESS;

    F.fAnyOperationsAborted := False;
    F.hNameMappings := nil;
    Resultval := ShFileOperation(F);
    Result := (ResultVal = 0);
  finally
    Screen.Cursor := crDefault;
  end;
end;

function Tdm_master.CompareFileBydate(const aFile1Local, aFileServer: String): boolean;
var
  lCreationTime1: TDateTime;
  lCreationTime2: TDateTime;
begin
  result := false;

  if FileAge(aFile1Local) < FileAge(aFileServer) then
    Result := true;
end;

function Tdm_master.FinanceShowMessage(pb_pay_cd: string): boolean;
begin
  result := true;
  try
    cds_utility.Close;
    cds_utility.CommandText := 'select fn_show_message from fnm_pay_show where pb_cmp_cd='+
      QtdStr(user.pb_cmp_cd, ' and fn_pay_cd=')+
      QtdStr(pb_pay_cd, ' and fn_sts='''' and fn_show_sts=''T''');
    cds_utility.Open;
    if not cds_utility.IsEmpty then
    begin
      if trim(cds_utility.FieldByName('fn_show_message').AsString)<>'' then
      begin
        ShowMessage(cds_utility.FieldByName('fn_show_message').AsString);
        result := false;
      end;
    end;
  finally
    cds_utility.Close;
  end;
end;

function SQLProcedure(V: OleVariant): OleVariant;
begin
  if dm_master=nil then
    exit;
  result := dm_master.cds_procedure.DataRequest(V);
//  if UpperCase(VarToStr(V[0]))='OUTPUT' then
//  begin
//    result := dm_master.cds_procedure.DataRequest(V);
//  end
//  else
//  begin
//    dm_master.cds_procedure.DataRequest(V);
//    result := '';
//  end;  
end;

procedure Tdm_master.GetBCAR;
begin
  cds_ar_code.Close;
  cds_ar_code.CommandText := 'select code as ar_cd, rtrim(ltrim(name1)) as ar_des, MK_PRIVILEGESUB1_STS from bcar where ACTIVESTATUS=1 order by code';
//  cds_ar_code.CommandText := 'select code as ar_cd, rtrim(ltrim(name1)) as ar_des, a.* from bcar a where ACTIVESTATUS=1  order by code ';

  cds_ar_code.Open;
end;

procedure Tdm_master.GetDatabase;
var
  cmp, dispaly: string;

procedure Progress;
begin
  //frmProgressBar.pb_progress.Position := 0;
  frmProgressBar.l_loading.Caption := ExtractFileName(dispaly);
  if dispaly<>'' then
  begin
    frmProgressBar.mm_list.Lines.Add('Loading '+ExtractFileName(dispaly));
  end;  
  frmProgressBar.pb_progress.Position := frmProgressBar.pb_progress.Position+1;
  Application.ProcessMessages;
end;

begin
  //initialed;
  frmProgressBar := TfrmProgressBar.Create(Application);
  frmProgressBar.Show;
  try
    frmProgressBar.pb_progress.Position := 0;
    Application.ProcessMessages;
    Progress;
    //showmessage(XMLPath);
//    if FileExists(XMLPath+'cds_specify_sts.xml') then
//    begin
//      cds_specify_sts.FileName := XMLPath+'cds_specify_sts.xml';
//      dispaly := XMLPath+'cds_specify_sts.xml';
//      Progress;
//      GetXMLLookup(cds_specify_sts);
//    end
//    else
//    begin
      cmp := 'select PB_REC_CD, PB_REC_des from pbm_record_status where pb_rec_cd like ''ASGNSPECIFYDR%'' order by PB_REC_CD';
      dispaly := XMLPath+'cds_specify_sts.xml';
      Progress;
      GetLookup(cmp, XMLPath+'cds_specify_sts.xml', cds_specify_sts);
//    end;

    {cds_specify_sts.First;
    while not cds_specify_sts.Eof do
    begin
      //specify_sts.Add(cds_specify_sts.FieldByName('PB_REC_CD').AsString, cds_specify_sts.FieldByName('PB_REC_des').AsString);
      specify_sts.Add(cds_specify_sts.FieldByName('PB_REC_des').AsString, cds_specify_sts.FieldByName('PB_REC_CD').AsString);
      cds_specify_sts.Next;
    end;}

//    if FileExists(XMLPath+'cds_assign_sts.xml') then
//    begin
//      cds_assign_sts.FileName := XMLPath+'cds_assign_sts.xml';
//      dispaly := XMLPath+'cds_assign_sts.xml';
//      Progress;
//      GetXMLLookup(cds_assign_sts);
//    end
//    else
//    begin
      cmp := 'select PB_REC_CD, PB_REC_des from pbm_record_status where pb_rec_cd like ''ASGNSENDSTS%'' order by PB_REC_CD';
      dispaly := XMLPath+'cds_assign_sts.xml';
      Progress;
      GetLookup(cmp, XMLPath+'cds_assign_sts.xml', cds_assign_sts);
//    end;

    {cds_assign_sts.First;
    while not cds_assign_sts.Eof do
    begin
      //assign_send.Add(cds_assign_sts.FieldByName('PB_REC_CD').AsString, cds_assign_sts.FieldByName('PB_REC_des').AsString);
      specify_sts.Add(cds_assign_sts.FieldByName('PB_REC_des').AsString, cds_assign_sts.FieldByName('PB_REC_CD').AsString);
      cds_assign_sts.Next;
    end;}

//    if FileExists(XMLPath+'cds_pfx.xml') then
//    begin
//      cds_pfx.FileName := XMLPath+'cds_pfx.xml';
//      dispaly := XMLPath+'cds_pfx.xml';
//      Progress;
//      GetXMLLookup(cds_pfx);
//    end
//    else
//    begin
      cmp := 'select pb_pfx_des, pb_pfx_sex from pbm_pfx order by pb_pfx_des';
      dispaly := XMLPath+'cds_pfx.xml';
      Progress;
      GetLookup(cmp, XMLPath+'cds_pfx.xml', cds_pfx);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_reli.xml') then
//    begin
//      cds_reli.FileName := XMLPath+'cds_reli.xml';
//      dispaly := XMLPath+'cds_reli.xml';
//      Progress;
//      GetXMLLookup(cds_reli);
//    end
//    else
//    begin
      cmp := 'select * from pbm_reli order by pb_reli_cd';
      dispaly := XMLPath+'cds_reli.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_reli.xml', cds_reli);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_nation.xml') then
//    begin
//      cds_nation.FileName := XMLPath+'cds_nation.xml';
//      dispaly := XMLPath+'cds_nation.xml';
//      Progress;
//      GetXMLLookup(cds_nation);
//    end
//    else
//    begin
      cmp := 'select * from pbm_natl order by pb_natl_cd';
      dispaly := XMLPath+'cds_nation.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_nation.xml', cds_nation);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_occp.xml') then
//    begin
//      cds_occp.FileName := XMLPath+'cds_occp.xml';
//      dispaly := XMLPath+'cds_occp.xml';
//      Progress;
//      GetXMLLookup(cds_occp);
//    end
//    else
//    begin
      cmp := 'select * from pbm_occp order by pb_occp_cd';
      dispaly := XMLPath+'cds_occp.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_occp.xml', cds_occp);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_race.xml') then
//    begin
//      cds_race.FileName := XMLPath+'cds_race.xml';
//      dispaly := XMLPath+'cds_race.xml';
//      Progress;
//      GetXMLLookup(cds_race);
//    end
//    else
//    begin
      cmp := 'select * from pbm_race order by pb_race_cd';
      dispaly := XMLPath+'cds_race.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_race.xml', cds_race);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_street.xml') then
//    begin
//      cds_street.FileName := XMLPath+'cds_street.xml';
//      dispaly := XMLPath+'cds_street.xml';
//      Progress;
//      GetXMLLookup(cds_street);
//    end
//    else
//    begin
      cmp := 'select * from pbm_street ';//order by pb_street_cd';
      dispaly := XMLPath+'cds_street.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_street.xml', cds_street);
//    end;
    //Progress;

    //
//    if FileExists(XMLPath+'cds_prov.xml') then
//    begin
//      cds_prov.FileName := XMLPath+'cds_prov.xml';
//      dispaly := XMLPath+'cds_prov.xml';
//      Progress;
//      GetXMLLookup(cds_prov);
//    end
//    else
//    begin
      cmp := 'select * from pbm_prov order by pb_prov_cd';
      dispaly := XMLPath+'cds_prov.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_prov.xml', cds_prov);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_ampr.xml') then
//    begin
//      cds_ampr.FileName := XMLPath+'cds_ampr.xml';
//      dispaly := XMLPath+'cds_ampr.xml';
//      Progress;
//      GetXMLLookup(cds_ampr);
//    end
//    else
//    begin
      cmp := 'select * from pbm_ampr order by pb_ampr_cd';
      dispaly := XMLPath+'cds_ampr.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_ampr.xml', cds_ampr);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_dist.xml') then
//    begin
//      cds_dist.FileName := XMLPath+'cds_dist.xml';
//      dispaly := XMLPath+'cds_dist.xml';
//      Progress;
//      GetXMLLookup(cds_dist);
//    end
//    else
//    begin
      cmp := 'select * from pbm_dist';
      dispaly := XMLPath+'cds_dist.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_dist.xml', cds_dist);
//    end;
    //Progress;
      {cmp := 'select * from pbm_street order by pb_street_cd';
      GetLookup(cds_street, cmp);}

//    if FileExists(XMLPath+'cds_pay.xml') then
//    begin
//      cds_pay.FileName := XMLPath+'cds_pay.xml';
//      dispaly := XMLPath+'cds_pay.xml';
//      Progress;
//      GetXMLLookup(cds_pay);
//    end
//    else
//    begin
      cmp := 'select * from fnm_pay where show_sts = ''Y'' order by pb_rec_no';
      dispaly := XMLPath+'cds_pay.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_pay.xml', cds_pay);
//    end;
    //Progress;

    {if FileExists(XMLPath+'cds_ar_code.xml') then
    begin
      cds_ar_code.FileName := XMLPath+'cds_ar_code.xml';
      dispaly := XMLPath+'cds_ar_code.xml';
      Progress;
      GetXMLLookup(cds_ar_code);
    end
    else
    begin
      cmp := 'select code as ar_cd, rtrim(ltrim(name1)) as ar_des from bcar where ACTIVESTATUS=1 order by code';
      dispaly := XMLPath+'cds_ar_code.xml';
      Progress;
      GetLookup(cmp, XMLPath+'cds_ar_code.xml', cds_ar_code);
    end;}
    GetBCAR;
    //Progress;

//    if FileExists(XMLPath+'cds_cmp.xml') then
//    begin
//      cds_cmp.FileName := XMLPath+'cds_cmp.xml';
//      dispaly := XMLPath+'cds_cmp.xml';
//      Progress;
//      GetXMLLookup(cds_cmp);
//    end
//    else
//    begin
      cmp := 'select * from pbm_cmp order by pb_cmp_cd';
      dispaly := XMLPath+'cds_cmp.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_cmp.xml', cds_cmp);
//    end;
    //Progress;
//    if FileExists(XMLPath+'cds_dep.xml') then
//    begin
//      cds_dep.FileName := XMLPath+'cds_dep.xml';
//      dispaly := XMLPath+'cds_dep.xml';
//      Progress;
//      GetXMLLookup(cds_dep);
//    end
//    else
//    begin
      //cmp := 'select * from pbm_depart where PB_DEP_CMP_CD='''+user.pb_cmp_cd+''' order by pb_dep_cd';
      cmp := 'select pb_dep_cmp_cd, pb_dep_cd, pb_dep_des, pb_dep_des_eng, pb_dep_sts, pb_opdipd_sts  from pbm_depart order by pb_dep_cd ';
      //cmp := 'select * from PBM_DEPART where pb_dep_cmp_cd='''+User.pb_cmp_cd+''' and pb_dep_sts=''F''';
      dispaly := XMLPath+'cds_dep.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_dep.xml', cds_dep);
//    end;

    //Progress;

//    if FileExists(XMLPath+'cds_ctry.xml') then
//    begin
//      cds_ctry.FileName := XMLPath+'cds_ctry.xml';
//      dispaly := XMLPath+'cds_ctry.xml';
//      Progress;
//      GetXMLLookup(cds_ctry);
//    end
//    else
//    begin
      cmp := 'select * from pbm_ctry order by PB_CTRY_CD ';
      dispaly := XMLPath+'cds_ctry.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_ctry.xml', cds_ctry);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_fn_code.xml') then
//    begin
//      cds_fn_code.FileName := XMLPath+'cds_fn_code.xml';
//      dispaly := XMLPath+'cds_fn_code.xml';
//      Progress;
//      GetXMLLookup(cds_fn_code);
//    end
//    else
//    begin
      cmp := 'select * from fnm_code order by FN_CD';
      dispaly := XMLPath+'cds_fn_code.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_fn_code.xml', cds_fn_code);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_lab_code.xml') then
//    begin
//      cds_lab_code.FileName := XMLPath+'cds_lab_code.xml';
//      dispaly := XMLPath+'cds_lab_code.xml';
//      Progress;
//      GetXMLLookup(cds_lab_code);
//    end
//    else
//    begin
      cmp := 'select * from lbm_code order by LB_CD';
      dispaly := XMLPath+'cds_lab_code.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_lab_code.xml', cds_lab_code);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_xray_code.xml') then
//    begin
//      cds_xray_code.FileName := XMLPath+'cds_xray_code.xml';
//      dispaly := XMLPath+'cds_xray_code.xml';
//      Progress;
//      GetXMLLookup(cds_xray_code);
//    end
//    else
//    begin
      cmp := 'select * from xrm_code order by XR_CD';
      dispaly := XMLPath+'cds_xray_code.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_xray_code.xml', cds_xray_code);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_service_code.xml') then
//    begin
//      cds_service_code.FileName := XMLPath+'cds_service_code.xml';
//      dispaly := XMLPath+'cds_service_code.xml';
//      Progress;
//      GetXMLLookup(cds_service_code);
//    end
//    else
//    begin
      cmp := 'select * from svm_code order by SV_CD';
      dispaly := XMLPath+'cds_service_code.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_service_code.xml', cds_service_code);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_df_code.xml') then
//    begin
//      cds_df_code.FileName := XMLPath+'cds_df_code.xml';
//      dispaly := XMLPath+'cds_df_code.xml';
//      Progress;
//      GetXMLLookup(cds_df_code);
//    end
//    else
//    begin
      cmp := 'select * from dfm_code order by DF_CD';
      dispaly := XMLPath+'cds_df_code.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_df_code.xml', cds_df_code);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_dr.xml') then
//    begin
//      cds_dr.FileName := XMLPath+'cds_dr.xml';
//      dispaly := XMLPath+'cds_dr.xml';
//      Progress;
//      GetXMLLookup(cds_dr);
//    end
//    else
//    begin
//      cmp := 'select distinct a.em_cd, (b.pb_pfx_des||'' ''||b.em_name||'' ''||b.em_sname) as em_des, '+
//             'a.em_cmp_cd, b.em_cmp_cd from scm_user a  left join emm_employee b on(a.em_cd=b.em_cd) where b.em_type=''D''';
      cmp := 'select distinct em_cd, (em_name||'' ''||em_sname) as em_des, '+
             'em_cmp_cd from emm_employee where em_type=''D'' and em_cmp_cd = '''+User.pb_cmp_cd+''' and EM_WRK_STS not in (''06'',''07'') order by em_cd';
      dispaly := XMLPath+'cds_dr.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_dr.xml', cds_dr);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_package.xml') then
//    begin
//      cds_package.FileName := XMLPath+'cds_package.xml';
//      dispaly := XMLPath+'cds_package.xml';
//      Progress;
//      GetXMLLookup(cds_package);
//    end
//    else
//    begin
      cmp := 'select * '+
             ' from mkm_pack_h order by pack_cd ';
      dispaly := XMLPath+'cds_package.xml';
      Progress;       
      GetLookup( cmp, XMLPath+'cds_package.xml', cds_package);
//    end;
    //Progress;

//    if FileExists(XMLPath+'cds_emp.xml') then
//    begin
//      cds_emp.FileName := XMLPath+'cds_emp.xml';
//      dispaly := XMLPath+'cds_emp.xml';
//      Progress;
//      GetXMLLookup(cds_emp);
//    end
//    else
//    begin
      cmp := 'select em_cmp_cd, em_cd, (em_name||'' ''||em_sname) as em_name, em_type '+
             'from emm_employee order by em_name ';
      dispaly := XMLPath+'cds_emp.xml';
      Progress;       
      GetLookup( cmp, XMLPath+'cds_emp.xml', cds_emp);
//    end;
    //Progress;
    
//    if FileExists(XMLPath+'cds_document_type.xml') then
//    begin
//      cds_fnm_document_type.FileName := XMLPath+'cds_document_type.xml';
//      dispaly := XMLPath+'cds_document_type.xml';
//      Progress;
//      GetXMLLookup(cds_fnm_document_type);
//    end
//    else
//    begin
      cmp := 'select * from fnm_document_type order by fn_doc_type';
      dispaly := XMLPath+'cds_document_type.xml';
      Progress;       
      GetLookup( cmp, XMLPath+'cds_document_type.xml', cds_fnm_document_type);
//    end;

//    if FileExists(XMLPath+'cds_paydes.xml') then
//    begin
//      cds_paydes.FileName := XMLPath+'cds_paydes.xml';
//      dispaly := XMLPath+'cds_paydes.xml';
//      Progress;
//      GetXMLLookup(cds_paydes);
//    end
//    else
//    begin
      cmp := 'select FN_PAID_CD, FN_PAID_DES, FN_BNK_CD, fn_type from fnm_paydes where fn_grp_cd<>'''' order by fn_paid_cd';
      dispaly := XMLPath+'cds_paydes.xml';
      Progress;
      GetLookup( cmp, XMLPath+'cds_paydes.xml', cds_paydes);
//    end;

//    if FileExists(XMLPath+'cds_expend_grp1.xml') then
//    begin
//      cds_expend_grp1.FileName := XMLPath+'cds_expend_grp1.xml';
//      dispaly := XMLPath+'cds_expend_grp1.xml';
//      Progress;
//      GetXMLLookup(cds_expend_grp1);
//    end
//    else
//    begin
      cmp := 'select * from fnm_expend_grp1 order by FN_EXPGRP1_CD';
      dispaly := XMLPath+'cds_expend_grp1.xml';
      Progress;       
      GetLookup(cmp , XMLPath+'cds_expend_grp1.xml', cds_expend_grp1);
//    end;

//    if FileExists(XMLPath+'cds_user.xml') then
//    begin
//      cds_user.FileName := XMLPath+'cds_user.xml';
//      dispaly := XMLPath+'cds_user.xml';
//      Progress;
//      GetXMLLookup(cds_user);
//    end
//    else
//    begin
      cmp := 'select a.pb_user, (b.em_name||'' ''||b.em_sname) as em_name from scm_user_detail a left join emm_employee b on(b.em_cd=a.em_cd) order by a.pb_user';
      dispaly := XMLPath+'cds_user.xml';
      Progress;       
      GetLookup(cmp , XMLPath+'cds_user.xml', cds_user);
//    end;

//    if FileExists(XMLPath+'cds_fnm_tranfer.xml') then
//    begin
//      cds_fnm_tranfer.FileName := XMLPath+'cds_fnm_tranfer.xml';
//      dispaly := XMLPath+'cds_fnm_tranfer.xml';
//      Progress;
//      GetXMLLookup(cds_fnm_tranfer);
//    end
//    else
//    begin
      cmp := 'select * from fnm_transfer order by fn_cd_source, fn_cd_target';
      dispaly := XMLPath+'cds_fnm_tranfer.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_fnm_tranfer.xml', cds_fnm_tranfer);
//    end;

//    if FileExists(XMLPath+'cds_fnm_paydes.xml') then
//    begin
//      cds_fnm_paydes.FileName := XMLPath+'cds_fnm_paydes.xml';
//      dispaly := XMLPath+'cds_fnm_paydes.xml';
//      Progress;
//      GetXMLLookup(cds_fnm_paydes);
//    end
//    else
//    begin
      cmp := 'select * from fnm_paydes order by fn_paid_cd';
      dispaly := XMLPath+'cds_fnm_paydes.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_fnm_paydes.xml', cds_fnm_paydes);
//    end;

//    if FileExists(XMLPath+'cds_pbm_icd10.xml') then
//    begin
//      cds_pbm_icd10.FileName := XMLPath+'cds_pbm_icd10.xml';
//      dispaly := XMLPath+'cds_pbm_icd10.xml';
//      Progress;
//      GetXMLLookup(cds_pbm_icd10);
//    end
//    else
//    begin
      cmp := 'select * from pbm_icd10 order by pb_icd10_cd';
      dispaly := XMLPath+'cds_pbm_icd10.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_pbm_icd10.xml', cds_pbm_icd10);
//    end;
    cds_pbm_icd10.IndexFieldNames := 'PB_ICD10_DES;PB_ICD10_CD';

//    if FileExists(XMLPath+'cds_pbm_icd9.xml') then
//    begin
//      cds_pbm_icd9.FileName := XMLPath+'cds_pbm_icd9.xml';
//      dispaly := XMLPath+'cds_pbm_icd9.xml';
//      Progress;
//      GetXMLLookup(cds_pbm_icd9);
//    end
//    else
//    begin
      cmp := 'select * from pbm_icd9 order by pb_icd9_cd';
      dispaly := XMLPath+'cds_pbm_icd9.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_pbm_icd9.xml', cds_pbm_icd9);
//    end;

//    if FileExists(XMLPath+'cds_opm_chief.xml') then
//    begin
//      cds_opm_chief.FileName := XMLPath+'cds_opm_chief.xml';
//      dispaly := XMLPath+'cds_opm_chief.xml';
//      Progress;
//      GetXMLLookup(cds_opm_chief);
//    end
//    else
//    begin
      cmp := 'select * from opm_chief order by op_chief_cd';
      dispaly := XMLPath+'cds_opm_chief.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_opm_chief.xml', cds_opm_chief);
//    end;

//    if FileExists(XMLPath+'cds_phm_drug.xml') then
//    begin
//      cds_phm_drug.FileName := XMLPath+'cds_phm_drug.xml';
//      dispaly := XMLPath+'cds_phm_drug.xml';
//      Progress;
//      GetXMLLookup(cds_phm_drug);
//    end
//    else
//    begin
      cmp := 'select ph_drug_cd, ph_tradname from phm_drug where fn_deposit_sts=''Y'' order by ph_drug_cd';
      dispaly := XMLPath+'cds_phm_drug.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_phm_drug.xml', cds_phm_drug);
//    end;
    //
//    if FileExists(XMLPath+'cds_hosital.xml') then
//    begin
//      cds_hosital.FileName := XMLPath+'cds_hosital.xml';
//      dispaly := XMLPath+'cds_hosital.xml';
//      Progress;
//      GetXMLLookup(cds_hosital);
//    end
//    else
//    begin
      cmp := 'select distinct AREA_OFF_ID, AREA_OFF_NAME from PBM_PP_AREA order by AREA_OFF_ID';
      dispaly := XMLPath+'cds_hosital.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_hosital.xml', cds_hosital);
//    end;

//    if FileExists(XMLPath+'cds_def_pay.xml') then
//    begin
//      cds_def_pay.FileName := XMLPath+'cds_def_pay.xml';
//      dispaly := XMLPath+'cds_def_pay.xml';
//      Progress;
//      GetXMLLookup(cds_def_pay);
//    end
//    else
//    begin
      cmp := 'select fn_pay_cd2, fn_pay_des2 from FNM_DEFAULT_PAY where fn_sts='''' order by id ';
      dispaly := XMLPath+'cds_def_pay.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_def_pay.xml', cds_def_pay);
//    end;

//    if FileExists(XMLPath+'IPM_DISCHARGE_STATUS.xml') then
//    begin
//      cds_sts.FileName := XMLPath+'IPM_DISCHARGE_STATUS.xml';
//      dispaly := XMLPath+'IPM_DISCHARGE_STATUS.xml';
//      Progress;
//      GetXMLLookup(cds_sts);
//    end
//    else
//    begin
      cmp := 'select IP_DISCHR_STS_CD, IP_DISCHR_STS_DES from IPM_DISCHARGE_STATUS';
      dispaly := XMLPath+'IPM_DISCHARGE_STATUS.xml';
      Progress;
      GetLookup(cmp , XMLPath+'IPM_DISCHARGE_STATUS.xml', cds_sts);
//    end;

//    if FileExists(XMLPath+'IPM_DISCHARGE_TYPE.xml') then
//    begin
//      cds_type.FileName := XMLPath+'IPM_DISCHARGE_TYPE.xml';
//      dispaly := XMLPath+'IPM_DISCHARGE_TYPE.xml';
//      Progress;
//      GetXMLLookup(cds_type);
//    end
//    else
//    begin
      cmp := 'select IP_DISCHR_TYPE_CD, IP_DISCHR_TYPE_DES from IPM_DISCHARGE_TYPE';
      dispaly := XMLPath+'IPM_DISCHARGE_TYPE.xml';
      Progress;
      GetLookup(cmp , XMLPath+'IPM_DISCHARGE_TYPE.xml', cds_type);
//    end;


//    if FileExists(XMLPath+'cds_bcchartofaccount.xml') then
//    begin
//      cds_BCCHARTOFACCOUNT.FileName := XMLPath+'cds_bcchartofaccount.xml';
//      dispaly := XMLPath+'cds_bcchartofaccount.xml';
//      Progress;
//      GetXMLLookup(cds_BCCHARTOFACCOUNT);
//    end
//    else
//    begin
      cmp := 'select * from bcchartofaccount order by code';
      dispaly := XMLPath+'cds_bcchartofaccount.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_bcchartofaccount.xml', cds_BCCHARTOFACCOUNT);
//    end;


    {if FileExists(XMLPath+'cds_insure.xml') then
    begin
      cds_sts.FileName := XMLPath+'cds_insure.xml';
      dispaly := XMLPath+'cds_insure.xml';
      Progress;
      GetXMLLookup(cds_insure);
    end
    else
    begin }
      cmp := 'select ar_cd,ar_insur_cd as INSUR_CODE, ar_insur_des, ar_start_date, ar_end_date '
          +'from bcar_insure '
//          +'where ar_start_date <= date(current timestamp) and ar_end_date >= date(current timestamp) '
          +'order by ar_end_date asc ';
      dispaly := XMLPath+'cds_insure.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_insure.xml', cds_insure);
//    end;

    {if FileExists(XMLPath+'cds_pbm_type_bcar.xml') then
    begin
      cds_pbm_type_bcar.FileName := XMLPath+'cds_pbm_type_bcar.xml';
      dispaly := XMLPath+'cds_pbm_type_bcar.xml';
      Progress;
      GetXMLLookup(cds_pbm_type_bcar);
    end
    else
    begin
      cmp := 'select * from pbm_type_bcar order by pb_type_select_cd';
      dispaly := XMLPath+'cds_pbm_type_bcar.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_pbm_type_bcar.xml', cds_pbm_type_bcar);
    end;}

    {if FileExists(XMLPath+'cds_insurance.xml') then
    begin
      cds_hosital.FileName := XMLPath+'cds_insurance.xml';
      dispaly := XMLPath+'cds_insurance.xml';
      Progress;
      GetXMLLookup(cds_insurance);
    end
    else
    begin
      cmp := 'select fn_pay_cd, fn_pay_des from fnm_pay order by fn_pay_cd';
      dispaly := XMLPath+'cds_insurance.xml';
      Progress;
      GetLookup(cmp , XMLPath+'cds_insurance.xml', cds_insurance);
    end;}

  finally
    FreeAndNil(frmProgressBar);
  end;  

  //cds_getdata.Close;
  //cds_cmp.Active := true;
end;

procedure Tdm_master.initialed;
var
  cmp: string;
begin
  DeleteFile(Pchar(XMLPath+'cds_specify_sts.xml'));
  DeleteFile(Pchar(XMLPath+'cds_pfx.xml'));
  DeleteFile(Pchar(XMLPath+'cds_reli.xml'));
  DeleteFile(Pchar(XMLPath+'cds_nation.xml'));
  DeleteFile(Pchar(XMLPath+'cds_occp.xml'));
  DeleteFile(Pchar(XMLPath+'cds_race.xml'));
  DeleteFile(Pchar(XMLPath+'cds_street.xml'));
  DeleteFile(Pchar(XMLPath+'cds_prov.xml'));
  DeleteFile(Pchar(XMLPath+'cds_ampr.xml'));
  DeleteFile(Pchar(XMLPath+'cds_dist.xml'));
  DeleteFile(Pchar(XMLPath+'cds_ar_code.xml'));
  DeleteFile(Pchar(XMLPath+'cds_pay.xml'));
  DeleteFile(Pchar(XMLPath+'cds_cmp.xml'));
  DeleteFile(Pchar(XMLPath+'cds_dep.xml'));
  DeleteFile(Pchar(XMLPath+'cds_ctry.xml'));
  DeleteFile(Pchar(XMLPath+'cds_fn_code.xml'));
  DeleteFile(Pchar(XMLPath+'cds_xray_code.xml'));
  DeleteFile(Pchar(XMLPath+'cds_lab_code.xml'));
  DeleteFile(Pchar(XMLPath+'cds_service_code.xml'));
  DeleteFile(Pchar(XMLPath+'cds_df_code.xml'));
  DeleteFile(Pchar(XMLPath+'cds_dr.xml'));
  DeleteFile(Pchar(XMLPath+'cds_package.xml'));
  DeleteFile(Pchar(XMLPath+'cds_emp.xml'));
  DeleteFile(Pchar(XMLPath+'cds_document_type.xml'));
  DeleteFile(Pchar(XMLPath+'cds_expend_grp1.xml'));
  DeleteFile(Pchar(XMLPath+'cds_user.xml'));
  DeleteFile(Pchar(XMLPath+'cds_fnm_tranfer.xml'));
  DeleteFile(Pchar(XMLPath+'cds_paydes.xml'));
  DeleteFile(Pchar(XMLPath+'cds_fnm_paydes.xml'));
  DeleteFile(Pchar(XMLPath+'cds_pbm_icd10.xml'));
  DeleteFile(Pchar(XMLPath+'cds_pbm_icd9.xml'));
  DeleteFile(Pchar(XMLPath+'cds_opm_chief.xml'));
  DeleteFile(Pchar(XMLPath+'cds_phm_drug.xml'));
  DeleteFile(Pchar(XMLPath+'cds_hosital.xml'));
  DeleteFile(Pchar(XMLPath+'cds_insurance.xml'));
  DeleteFile(Pchar(XMLPath+'cds_def_pay.xml'));
  DeleteFile(Pchar(XMLPath+'IPM_DISCHARGE_STATUS.xml'));
  DeleteFile(Pchar(XMLPath+'IPM_DISCHARGE_TYPE.xml'));
  DeleteFile(Pchar(XMLPath+'cds_bcchartofaccount.xml'));
  //DeleteFile(Pchar(XMLPath+'cds_pbm_type_bcar.xml'));
  GetDatabase;
  {cmp := 'select * from pbm_pfx order by pb_pfx_des';
  GetLookup(cds_pfx, cmp);
  cds_pfx.SaveToFile(XMLPath+'cds_pfx.xml', dfXML);

  cmp := 'select * from pbm_reli order by pb_reli_cd';
  GetLookup(cds_reli, cmp);
  cds_reli.SaveToFile(XMLPath+'cds_reli.xml', dfXML);

  cmp := 'select * from pbm_natl order by pb_natl_cd';
  GetLookup(cds_nation, cmp);
  cds_nation.SaveToFile(XMLPath+'cds_nation.xml', dfXML);

  cmp := 'select * from pbm_occp order by pb_occp_cd';
  GetLookup(cds_occp, cmp);
  cds_occp.SaveToFile(XMLPath+'cds_occp.xml', dfXML);

  cmp := 'select * from pbm_race order by pb_race_cd';
  GetLookup(cds_race, cmp);
  cds_race.SaveToFile(XMLPath+'cds_race.xml', dfXML);

  cmp := 'select * from pbm_street ';//order by pb_street_cd';
  GetLookup(cds_street, cmp);
  cds_street.SaveToFile(XMLPath+'cds_street.xml', dfXML);

  cmp := 'select * from pbm_prov order by pb_prov_cd';
  GetLookup(cds_prov, cmp);
  cds_prov.SaveToFile(XMLPath+'cds_prov.xml', dfXML);

  cmp := 'select * from pbm_ampr order by pb_ampr_cd';
  GetLookup(cds_ampr, cmp);
  cds_ampr.SaveToFile(XMLPath+'cds_ampr.xml', dfXML);

  cmp := 'select * from pbm_dist';
  GetLookup(cds_dist, cmp);
  cds_dist.SaveToFile(XMLPath+'cds_dist.xml', dfXML);

  {cmp := 'select * from pbm_street order by pb_street_cd';
  GetLookup(cds_street, cmp);}

  {cmp := 'select * from fnm_pay';
  GetLookup(cds_pay, cmp);
  cds_pay.SaveToFile(XMLPath+'cds_pay.xml', dfXML);

  //cmp := 'select code as ar_cd, rtrim(ltrim(name1)) as ar_des from ar';
  cmp := 'select ar_cd, rtrim(ltrim(ar_name_thai)) as ar_des from ar_invoice';
  GetLookup(cds_ar_code, cmp);
  cds_ar_code.SaveToFile(XMLPath+'cds_ar_code.xml', dfXML);

  cmp := 'select * from pbm_cmp';
  GetLookup(cds_cmp, cmp);
  cds_cmp.SaveToFile(XMLPath+'cds_cmp.xml', dfXML);

  cmp := 'select * from pbm_depart';
  GetLookup(cds_depart, cmp);
  cds_depart.SaveToFile(XMLPath+'cds_dep.xml', dfXML);

  cmp := 'select * from pbm_ctry';
  GetLookup(cds_ctry, cmp);
  cds_ctry.SaveToFile(XMLPath+'cds_ctry.xml', dfXML);

  cmp := 'select * from fnm_code';
  GetLookup(cds_fn_code, cmp);
  cds_fn_code.SaveToFile(XMLPath+'cds_fn_code.xml', dfXML);

  cmp := 'select * from lbm_code';
  GetLookup(cds_lab_code, cmp);
  cds_lab_code.SaveToFile(XMLPath+'cds_lab_code.xml', dfXML);

  cmp := 'select * from xrm_code';
  GetLookup(cds_xray_code, cmp);
  cds_xray_code.SaveToFile(XMLPath+'cds_xray_code.xml', dfXML);

  cmp := 'select * from svm_code';
  GetLookup(cds_service_code, cmp);
  cds_service_code.SaveToFile(XMLPath+'cds_service_code.xml', dfXML);

  cmp := 'select * from dfm_code';
  GetLookup(cds_df_code, cmp);
  cds_df_code.SaveToFile(XMLPath+'cds_df_code.xml', dfXML);

  cmp := 'select distinct a.em_cd, (b.pb_pfx_des||'' ''||b.em_name||'' ''||b.em_sname) as em_des, '+
         'a.em_cmp_cd, b.em_cmp_cd from scm_user a  left join emm_employee b on(a.em_cd=b.em_cd) where b.em_type=''D''';
  GetLookup(cds_dr, cmp);
  cds_dr.SaveToFile(XMLPath+'cds_dr.xml', dfXML);

  cmp := 'select * '+
         ' from mkm_pack_h order by pack_cd ';
  GetLookup(cds_package, cmp);
  cds_package.SaveToFile(XMLPath+'cds_package.xml', dfXML);

  cmp := 'select em_cmp_cd, em_cd, (pb_pfx_des||'' ''||em_name||'' ''||em_sname) as em_name '+
         'from emm_employee order by em_name ';
  GetLookup(cds_emp, cmp);
  cds_emp.SaveToFile(XMLPath+'cds_emp.xml', dfXML);}
  //cds_getdata.close;
end;

procedure Tdm_master.DataModuleCreate(Sender: TObject);
var
  i: integer;
begin
  //initialed;
  siLangDispatcher1.FileName := Path+'Lang\HISALL.sil';
  specify_sts := TDictionary<String, String>.Create;
  assign_send := TDictionary<String, String>.Create;
end;

procedure Tdm_master.DataModuleDestroy(Sender: TObject);
begin
  specify_sts.Free;
  assign_send.Free;
end;

procedure Tdm_master.GetLookup(cmp: string; XFile: string; cds_get: TClientDataSet);
var
  cds: TClientDataSet;
begin
  cds := TClientDataSet.Create(application);
  cds.RemoteServer := dm_master.socket_conn;
  cds.ProviderName := 'dsp_cmd';
  try
    cds.Close;
    cds.CommandText := cmp;
    cds.Open;

    //cds.Data := cds_getdata.DataRequest(cmp);
    cds.SaveToFile(XFile);
    cds_get.FileName := XFile;
    cds_get.CloneCursor(cds, true);
  finally
    cds.Close;
    cds.Free;
  end;
end;

function Tdm_master.GetThaiToENG(Thai: string): string;
var
  H, H1, _Edit1, _Edit2: THandle;
  S, Buffer: array [0..255] of Char;
  i :integer;
  str: string;
begin
  H := FindWindow(PChar('ThunderRTForm'), PChar('Thai Romanization 1.4'));
//  H := FindWindow(PChar('TRoman'), PChar('Thai Romanization 1.4'));
  H1 := GetWindow(H, GW_CHILD);
  i := 0;
  //GetMem(S, 255);
  while H1>0 do
  begin
    //if IsWindowVisible(h1) then
    //begin
      S := #0;
      Buffer := #0;
      SendMessage(H1, WM_GETTEXT, 255, integer(@S));
      GetClassName(H1, @Buffer, 255);
      //Str := WideCharToString(Buffer);
      if (string(Buffer)='ThunderRTTextBox') then
      begin
        if GetDlgCtrlID(h1)=4 then
          _Edit1 := H1
        else
          _Edit2 := H1;
      end;
    //end;
    H1 := GetNextWindow(H1, GW_HWNDNEXT);
  end;
  //FreeMem(S, 255);
  //strcopy
  StrCopy(S, PChar(Thai));
  SendMessage(_Edit1, WM_SETTEXT, Length(Thai), LPARAM(@S));
  SendMessage(_Edit2, WM_GETTEXT, 255, LPARAM(@S));
  //owWindow(H, SW_HIDE);
  result := GetDisableSpaceAndNil(Format('%s', [S]));
end;

procedure Tdm_master.GetXMLLookup(cds: TClientDataSet);
var
  cds_get: TClientDataSet;
begin
  cds_get := TClientDataSet.Create(application);
  //cds_get.RemoteServer := dm_master.socket_conn;
  //cds_get.ProviderName := 'dsp_cmd';
  try
    cds_get.FileName := cds.FileName;
    cds_get.Open;
    cds.CloneCursor(cds_get, true);
    cds_get.close;
  finally
    cds_get.Free;
  end;
end;

function Tdm_master.AccDatabase(command: string): TClientDataSet;
begin

end;

function Tdm_master.GetDateTime: TDateTime;
begin
  cds_datatimeserver.CommandText := 'GETDATETIME';
  cds_datatimeserver.Execute;
  result := cds_datatimeserver.Params.ParamByName('DT').AsDateTime;
end;

procedure Tdm_master.GetDBMasterTranfer;
var
  cmp: string;
begin
  DeleteFile(Pchar(XMLPath+'cds_ar_code.xml'));
  DeleteFile(Pchar(XMLPath+'cds_fn_code.xml'));

  if FileExists(XMLPath+'cds_ar_code.xml') then
  begin
    cds_ar_code.FileName := XMLPath+'cds_ar_code.xml';
    //dispaly := XMLPath+'cds_ar_code.xml';
    //Progress;
    GetXMLLookup(cds_ar_code);
  end
  else
  begin
//    cmp := 'select code as ar_cd, rtrim(ltrim(name1)) as ar_des from bcar where ACTIVESTATUS=1 order by code';
    cmp := 'select code as ar_cd, rtrim(ltrim(name1)) as ar_des, MK_PRIVILEGESUB1_STS from bcar where ACTIVESTATUS=1 order by code';
    //dispaly := XMLPath+'cds_ar_code.xml';
    //Progress;
    GetLookup( cmp, XMLPath+'cds_ar_code.xml', cds_ar_code);
  end;

  if FileExists(XMLPath+'cds_fn_code.xml') then
  begin
    cds_fn_code.FileName := XMLPath+'cds_fn_code.xml';
    //dispaly := XMLPath+'cds_fn_code.xml';
    //Progress;
    GetXMLLookup(cds_fn_code);
  end
  else
  begin
    cmp := 'select * from fnm_code';
    //dispaly := XMLPath+'cds_fn_code.xml';
    //Progress;
    GetLookup(cmp, XMLPath+'cds_fn_code.xml', cds_fn_code);
  end;
end;

function Tdm_master.GetDisableSpaceAndNil(AText: string): string;
var
  s: string;
  c: char;
begin
  result := '';
  if trim(AText)='' then
    exit;
  s := LowerCase(AText);
  for c in s do
  begin
    if c<>' ' then
    begin
      result := result + c;
    end;
  end;
  result[1] := UpperCase(result[1])[1];
end;

end.
