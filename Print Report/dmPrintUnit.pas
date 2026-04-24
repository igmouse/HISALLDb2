unit dmPrintUnit;

interface

uses
  Windows, SysUtils, Classes,{, ppProd, ppClass, ppReport, DB, ppComm, ppRelatv, ppDB,
  ppDBPipe, DBClient, CommonDll, CommonKHS, ppModule, raCodMod, ppBands,
  ppCtrls, ppStrtch, ppSubRpt, ppPrnabl, ppCache, ppParameter, ppVar,
  ppEndUsr, ppBarCod, raFunc, ppRTTI, raIDE, ppTypes, daIDE, ppDsgner,} Dialogs,
  Variants, Forms, ImageService, cxImage, Graphics, ppDesignLayer, Printers, DateUtils,
  ppEndUsr, ppParameter, ppCtrls, ppBands, ppPrnabl, ppVar,
  ppProd, ppReport, DB, ppDB, ppRelatv, ppDBPipe, DBClient,
  ppClass, ppCache, ppComm,
  ppDBBDE, DBTables, ppStrtch, ppMemo, ppFilDev,
  ppTypes,
  ppPDFDevice, CommonDll, CommonKHS, ppPageBreak, ppModule, raCodMod, ppRichTx,
  EnJpgGr, ppBarCod, ppBarCode2D, ppSubRpt, ppPrintr, DBXJSON, superobject, IdHTTP;

type
  Tdm_prinserver = class(TDataModule)
    cds_h1: TClientDataSet;
    cds_d1: TClientDataSet;
    pl_h1: TppDBPipeline;
    ds_h1: TDataSource;
    ds_d1: TDataSource;
    pl_d1: TppDBPipeline;
    rp: TppReport;
    cds_mkm_pack_d: TClientDataSet;
    cds_genno: TClientDataSet;
    cds: TClientDataSet;
    ppReport1: TppReport;
    ppDesigner1: TppDesigner;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppParameterList1: TppParameterList;
    ppParameterList2: TppParameterList;
    cds_sum: TClientDataSet;
    cds_d2: TClientDataSet;
    ds_d2: TDataSource;
    pl_d2: TppDBPipeline;
    cds_d3: TClientDataSet;
    ds_d3: TDataSource;
    pl_d3: TppDBPipeline;
    cds_d4: TClientDataSet;
    ds_d4: TDataSource;
    pl_d4: TppDBPipeline;
    cds_d5: TClientDataSet;
    ds_d5: TDataSource;
    pl_d5: TppDBPipeline;
    cds_d6: TClientDataSet;
    ds_d6: TDataSource;
    pl_d6: TppDBPipeline;
    cds_d7: TClientDataSet;
    ds_d7: TDataSource;
    pl_d7: TppDBPipeline;
    cds_d8: TClientDataSet;
    ds_d8: TDataSource;
    pl_d8: TppDBPipeline;
    cds_d9: TClientDataSet;
    ds_d9: TDataSource;
    pl_d9: TppDBPipeline;
    pl_d10: TppDBPipeline;
    ds_d10: TDataSource;
    cds_d10: TClientDataSet;
    pl_d11: TppDBPipeline;
    ds_d11: TDataSource;
    cds_d11: TClientDataSet;
    pl_d12: TppDBPipeline;
    ds_d12: TDataSource;
    cds_d12: TClientDataSet;
    ppReport2: TppReport;
    ppHeaderBand3: TppHeaderBand;
    ppSystemVariable2: TppSystemVariable;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppDBText7: TppDBText;
    ppDetailBand3: TppDetailBand;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    ppLabel20: TppLabel;
    ppFooterBand3: TppFooterBand;
    ppLabel21: TppLabel;
    ppDBCalc1: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppLabel22: TppLabel;
    ppDesignLayers3: TppDesignLayers;
    ppDesignLayer3: TppDesignLayer;
    ppParameterList3: TppParameterList;
    ppDesignLayers6: TppDesignLayers;
    ppDesignLayer6: TppDesignLayer;
    ppHeaderBand2: TppHeaderBand;
    ppDetailBand2: TppDetailBand;
    ppFooterBand2: TppFooterBand;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
    FOutputStream: TMemoryStream;

  public
    { Public declarations }
    FSplit: TStringList;
    function NestPrintServer(MICS: TMISC; PRT: TPRT; Nest: boolean=True; Design: boolean=false; ShowPrint: boolean=false): boolean;
    function NestPrintServerReprint(PATH: String; MICS: TMISC; PRT: TPRT; Nest: boolean=True; Design: boolean=false; ShowPrint: boolean=false): boolean;
    function NestPrintServer1(MICS: TMISC; PRT: TPRT; Nest: boolean=True; Design: boolean=false; ShowPrint: boolean=false): boolean;
    function DoCheckup(MISC: TMISC; HNData: THNData; DOC: TDOC; AR_CD: string): PChar;
    //function PrintServer(MICS: TMISC; PRT: TPRT; Design: boolean=false): boolean;
    function PrintServer(MICS: TMISC; PRT: TPRT; Design: boolean=false; ShowPrint: boolean=false; ABothSide: boolean=false): boolean;
    function PrintServerReg(MICS: TMISC; PRT: TPRT; OP_HN: string; Design: boolean=false; ShowPrint: boolean=false): boolean;
    function PrintServerRegProcess(MICS: TMISC; PRT: TPRT; OP_HN: string; Design: boolean=false; ShowPrint: boolean=false): boolean;
    function PrintServerPPItemized(MICS: TMISC; PRT: TPRT; PrintCount: integer; Design: boolean=false; ShowPrint: boolean=false): boolean;
    procedure FindPrintThai;
    procedure ppLabel1GetText(Sender: TObject; var Text: String);
    procedure PrintDocOPD(p_doc_type, p_doc_no, p_report, p_printername: string; p_preview, p_thaieng, p_design: boolean);
    procedure PrintDocIPD(p_doc_type, p_doc_no, p_report, p_printername: string; p_preview, p_thaieng, p_design: boolean);
    procedure PrintDocAR(p_doc_type, p_doc_no, p_report, p_printername: string; p_preview, p_thaieng, p_design: boolean);
    procedure PrintSticker(HN: string; PrintCount: integer; Design: boolean);
    procedure PrintAssign(CompanyCode, GHN: string; VisitNo: integer; VisitDate: TDateTime;
      AssignNo: integer;AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
    procedure PrinteValuationForm(CompanyCode, GHN: string;
      VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
      AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
    procedure PrintEducateForm(CompanyCode, GHN: string;
      VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
      AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
    procedure PrintOpdCurrentSummaryForm(CompanyCode, GHN: string;
      VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
      AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
    procedure PrintSlip(CompanyCode, GHN: string;
      VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
      AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);

    procedure PrinteConsent(CompanyCode, GHN: string; VisitNo: integer; VisitDate: TDateTime; AssignNo: integer; AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
    procedure PrinteConsent_Eng(CompanyCode, GHN: string; VisitNo: integer; VisitDate: TDateTime; AssignNo: integer; AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);

    procedure PrinteDoctorER(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
  procedure PrinteCliamER(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
  procedure PrinteAiaGroup(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
  procedure PrinteAiaMonth(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
  procedure PrinteCliamOPD(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
  procedure PrinteCliamOPD2(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
    procedure PrintForms;

  procedure PrintCouponUC(Coupon: integer; LHN, PtName, UserName, ToDep: string; VisitDate: TDateTime;
      p_filename: string; p_preview, p_design: boolean);

  procedure PrintBarcodePT(CompanyCode, GHN, LHN: string; VisitNo: integer; VisitDate: TDateTime; AssignNo: integer; AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
  function JSONToClientDataSet(url: string; ADataSet: TClientDataSet): boolean;

  procedure PrintSlip_BMI(CompanyCode, GHN: string; VisitNo: integer;
    VisitDate: TDateTime; AssignNo: integer; AssignDate: TDateTime;
    p_filename: string; p_preview, p_design: boolean; BMI: double);

    procedure PrintDocSumAR(p_doc_type, p_doc_no, p_report,
      p_printername: string; p_preview, p_thaieng, p_design: boolean);

    //procedure Generant
  end;

var
  dm_prinserver: Tdm_prinserver;
  PrintDate: TDatetime;
  PRT_FROM_KIDNEY_DEP: boolean = False;

function BathStrEng(xx : real): string;
Function BathStrThai(xx : Real): string;

implementation

uses dmMasterUnit, frmSelectPicturePrintUnit, frmGetSummaryReportUnit;

{$R *.dfm}

procedure Tdm_prinserver.PrintDocSumAR(p_doc_type, p_doc_no, p_report,
  p_printername: string; p_preview, p_thaieng, p_design: boolean);
var
  S, SS : string;
  MISC: TMISC;
  PRT: TPRT;
  FinancePaidAmount: Double;
  date: TDateTime;
  y, m, d: Word;
  year: string;
  count, amont: string;
  //doc_no: TStringList;
begin

  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_printername) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_printername);
    PRT.PRT := PChar(p_report);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_printername+' ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  cds_sum.close;
  cds_sum.CommandText := 'select * from vSum_AMT_AR_Detail where pb_cmp_cd='+
    QtdStr(user.pb_cmp_cd, ' and fn_doc_type=''005'' and fn_doc_no=')+QtdStr(p_doc_no, '');
  cds_sum.Open;
  FinancePaidAmount := cds_sum.FieldByName('fn_paid_amt').AsFloat;
  date := cds_sum.FieldByName('fn_doc_date').AsDateTime;
  count := IntToStr(cds_sum.FieldByName('counts').AsInteger);
  amont := cds_sum.FieldByName('fn_paid_amt').AsString;
  DecodeDate(date, y, m, d);
  year := inttostr(y+543);

  S := BathStrThai(FinancePaidAmount);
  S := '"select a.*, '''+S+''' as amt_des, '+count+' as counts, '+amont+' as amount from vfnt_ar_head a where a.pb_cmp_cd='+
    QtdStr(user.pb_cmp_cd, ' and a.fn_doc_type=''005'' and a.fn_doc_no=')+
    QtdStr(p_doc_no, '"');
  amont := FormatCurr('#,##0', cds_sum.FieldByName('fn_paid_amt').AsFloat);

  s := s+';"select  ''ค่าตรวจสุขภาพประจำปี'+year+' จำนวน '+count+' คน'' as item, a.pb_cmp_cd, '+
    'sum(a.fn_pay_amt) as fn_pay  from vfnt_ar_detail a where a.pb_cmp_cd=:pb_cmp_cd '+
    'and a.fn_doc_type=:fn_doc_type and a.fn_doc_no=:fn_doc_no group by a.PB_CMP_CD"';
  cds_sum.Close;
  {if FileExists(path+F_REPORT_PATH+'SummaryByARSelected.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'SummaryByARSelected.rtm');
    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'SummaryByARSelected.rtm ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;}
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  NestPrintServer(MISC, PRT, true, p_design);
end;

function Tdm_prinserver.DoCheckup(MISC: TMISC; HNData: THNData; DOC: TDOC; AR_CD: string): PChar;
var
  V, XRAY, LAB, PE, SERVICE, Str: string;
  Grp, cds_cmd: TStringList;
  Sum : Double;
  j: integer;

  function ReqXRAY: string;
  var
    i: integer;
  begin
    result := ' null ';
    with dm_prinserver, dm_prinserver.cds_mkm_pack_d do
    begin

      if cds_mkm_pack_d.RecordCount=0 then
        exit;

      result := ' ''T'' ';  

      Grp.Clear;
      while Not Eof do
      begin
        Grp.Add(FieldByName('pb_run_cd').AsString);
        next;
      end;

      for i:=0 to Grp.Count-1 do
      begin
        Filter := 'pb_run_cd='+QtdStr(Grp[i], '');
        Filtered := true;

        Sum := 0;
        First;
        while Not Eof do
        begin
          Sum := FieldByName('item_price').AsFloat+Sum;
          next;
        end;

        // pb_run_cd  EKG, XRAY, CT
        V := cds_genno.DataRequest(User.pb_cmp_cd+';'+FieldByName('pb_run_cd').AsString);
        V := GeneratePrimaryKey(V, 6);

        //XRAY := strtoint(V);
        //cds_change.CommandText :=
        Str := 'insert into xrt_head (MK_PACK_CD, PB_CMP_CD, XR_REQ_NO, XR_REQ_TYPE, XR_REQ_DATE, XR_REQ_TIME, OP_VT_DATE, OP_VT_NO, '+
           'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, IP_AN, IP_CMP_CD, DR_CD, DR_CMP_CD, PB_DEP_CD,'+
           'XR_TOT_PRI, dep_cd, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, pb_dep_cmp_cd)values('+
                  QtdStr(HNData.pack_cd)+
                  QtdStr(User.pb_cmp_cd)+
                  QtdStr(V)+
                  QtdStr(FieldByName('pb_run_cd'))+
                  QtdStr(FormatDateTime('yyyy-mm-dd', HNData.DatetimeA))+
                  QtdStr(FormatDateTime('hh:mm:ss', HNData.DatetimeA))+
                  QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.vt_date))+
                  QtdStr(HNData.VT.vt_no)+

                  QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.asgn_date))+
                  QtdStr(HNData.VT.asgn_no)+
                  QtdStr(HNData.HN)+
                  QtdStr(HNData.IP_AN)+
                  QtdStr(HNData.ip_an)+
                  QtdStr(DOC.em_cd)+
                  QtdStr(DOC.em_cmp_cd)+
                  QtdStr(DOC.pb_dep_cd)+

                  QtdStr(Sum)+
                  QtdStr('')+
                  QtdStr(User.pb_user_cd)+
                  QtdStr(User.pb_user_cd)+
                  QtdStr(User.pb_user_cd)+
                  QtdStr(DOC.pb_dep_cmp_cd, ')');
        cds_cmd.Add(Str);
        //cds_change.Execute;
        // Debug
        //Memo1.Lines.Add(cds_change.CommandText);
        First;
        while Not Eof do
        begin
          //cds_change.CommandText :=
          Str := 'insert into xrt_detail (PB_CMP_CD, xr_REQ_NO, XR_REQ_TYPE, '+
                                  'xr_CD, xr_GRP, xr_PRI, '+
                                  'FN_CD, pb_rec_cd, pb_user_create, '+
                                  'PB_USER_LAST, PB_USER_NOW) values ('+
                                   QtdStr(User.pb_cmp_cd)+
                                   QtdStr(V)+
                                   QtdStr(FieldByName('pb_run_cd'))+

                                   QtdStr(FieldByName('item_cd'))+
                                   QtdStr(FieldByName('xr_grp'))+
                                   QtdStr(FieldByName('item_price'))+

                                   QtdStr(FieldByName('fn_cdopd'))+
                                   QtdStr('')+
                                   QtdStr(User.pb_user_cd)+

                                   QtdStr(User.pb_user_cd)+
                                   QtdStr(User.pb_user_cd, ')');
          // Debug
          //cds_change.Execute;
          //Memo1.Lines.Add(cds_change.CommandText);
          //Classes
          cds_cmd.Add(Str);

          //cds_change.CommandText :=
          Str := 'insert into fnt_op_keep('+
               'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
               'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
               'FN_CD, FN_AMT, '+
               'PB_USER_CREATE, PB_USER_NOW) values ('+
               QtdStr(User.pb_cmp_cd)+
               QtdBDMY_WO_TIME(HNData.DatetimeA)+
               QtdBDMY_WO_DATE(HNData.DatetimeA)+
               QtdBDMY_WO_TIME(HNData.VT.vt_date)+
               QtdStr(HNData.VT.vt_no)+

               QtdBDMY_WO_TIME(HNData.VT.asgn_date)+
               QtdStr(HNData.VT.asgn_no)+
               QtdStr(HNData.HN)+
               QtdStr(User.PB_DEP_CD)+
               QtdStr(User.PB_DEP_CD)+

               QtdStr(FieldByName('fn_cdopd'))+
               QtdStr(FieldByName('item_price'))+

               QtdStr(User.pb_user_cd)+
               QtdStr(User.pb_user_cd, ')');

          cds_cmd.Add(Str);
          //cds_change.Execute;
          next;
        end;
      end;
      Filtered := false;
    end;
  end;

  function ReqLAB: string;
  var
    i: integer;
  begin
    result := ' null ';
    with dm_prinserver, dm_prinserver.cds_mkm_pack_d do
    begin

      if cds_mkm_pack_d.RecordCount=0 then
        exit;

      result := ' ''T'' ';

      Grp.Clear;
      while Not dm_prinserver.cds_mkm_pack_d.Eof do
      begin
        Grp.Add(dm_prinserver.cds_mkm_pack_d.FieldByName('pb_run_cd').AsString);
        dm_prinserver.cds_mkm_pack_d.next;
      end;
      Filtered := true;
      for i:=0 to Grp.Count-1 do
      begin
        Filter := 'pb_run_cd='+QtdStr(Grp[i], '');

        Sum := 0;
        First;
        while Not Eof do
        begin
          Sum := dm_prinserver.cds_mkm_pack_d.FieldByName('item_price').AsFloat+Sum;
          next;
        end;

        V := cds_genno.DataRequest(User.pb_cmp_cd+';'+trim(cds_mkm_pack_d.FieldByName('pb_run_cd').AsString));
        //V := cds_genno.DataRequest(User.pb_cmp+';Grp');
        V := GeneratePrimaryKey(V, 6);

        //XRAY := strtoint(V);
        //cds_change.CommandText :=
        Str := 'insert into lbt_head (MK_PACK_CD, PB_CMP_CD, LB_REQ_NO, LB_REQ_TYPE, LB_REQ_DATE, LB_REQ_TIME, OP_VT_DATE, OP_VT_NO, '+
           'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, IP_AN, IP_CMP_CD, DR_CD, DR_CMP_CD, PB_DEP_CD,'+
           'LB_TOT_PRI, dep_cd, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, pb_dep_cmp_cd)values('+
                  QtdStr(HNData.pack_cd)+
                  QtdStr(User.pb_cmp_cd)+
                  QtdStr(V)+

                  QtdStr(FieldByName('pb_run_cd'))+
                  QtdStr(FormatDateTime('yyyy-mm-dd', HNData.DatetimeA))+
                  QtdStr(FormatDateTime('hh:mm:ss', HNData.DatetimeA))+

                  QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.vt_date))+
                  QtdStr(HNData.VT.vt_no)+

                  QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.asgn_date))+
                  QtdStr(HNData.VT.asgn_no)+
                  QtdStr(HNData.HN)+
                  QtdStr(HNData.IP_AN)+
                  QtdStr(HNData.ip_an)+
                  QtdStr(DOC.em_cd)+
                  QtdStr(DOC.em_cmp_cd)+
                  QtdStr(DOC.pb_dep_cd)+

                  QtdStr(Sum)+
                  QtdStr('')+
                  QtdStr(User.pb_user_cd)+
                  QtdStr(User.pb_user_cd)+
                  QtdStr(User.pb_user_cd)+
                  QtdStr(DOC.pb_dep_cmp_cd, ')');
        cds_cmd.Add(Str);
        //cds_change.Execute;
        First;
        while Not Eof do
        begin
          //cds_change.CommandText :=
          Str := 'insert into lbt_detail (PB_CMP_CD, LB_REQ_NO, LB_REQ_TYPE, '+
                                  'LB_CD, LB_GRP, LB_PRI, '+
                                  'FN_CD, pb_rec_cd, pb_user_create, '+
                                  'PB_USER_LAST, PB_USER_NOW) values ('+
                                   QtdStr(User.pb_cmp_cd)+
                                   QtdStr(V)+
                                   QtdStr(FieldByName('pb_run_cd'))+

                                   QtdStr(FieldByName('item_cd'))+
                                   QtdStr(FieldByName('lb_grp'))+
                                   QtdStr(FieldByName('item_price'))+

                                   QtdStr(FieldByName('fn_cdopd'))+
                                   QtdStr('')+
                                   QtdStr(User.pb_user_cd)+

                                   QtdStr(User.pb_user_cd)+
                                   QtdStr(User.pb_user_cd, ')');
          cds_cmd.Add(Str);
          //cds_change.Execute;

          //cds_change.CommandText :=
          Str := 'insert into fnt_op_keep('+
               'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
               'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
               'FN_CD, FN_AMT, '+
               'PB_USER_CREATE, PB_USER_NOW) values ('+
               QtdStr(User.pb_cmp_cd)+
               QtdBDMY_WO_TIME(HNData.DatetimeA)+
               QtdBDMY_WO_DATE(HNData.DatetimeA)+
               QtdBDMY_WO_TIME(HNData.VT.vt_date)+
               QtdStr(HNData.VT.vt_no)+

               QtdBDMY_WO_TIME(HNData.VT.asgn_date)+
               QtdStr(HNData.VT.asgn_no)+
               QtdStr(HNData.HN)+
               QtdStr(User.PB_DEP_CD)+
               QtdStr(User.pb_dep_cd)+
               
               QtdStr(FieldByName('fn_cdopd'))+
               QtdStr(FieldByName('item_price'))+

               QtdStr(User.pb_user_cd)+
               QtdStr(User.pb_user_cd, ')');
               
          cds_cmd.Add(Str);
          //cds_change.Execute;

          next;
        end;
      end;
      Filtered := false;
    end;
  end;

  function DF: string;
  begin
    result := ' null ';
    with dm_prinserver, dm_prinserver.cds_mkm_pack_d do
    begin
      while not Eof do
      begin
        result := ' ''T'' ';
        //cds_change.CommandText := 'insert into fnt_op_keep('+
        Str := 'insert into fnt_op_keep('+
                   'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
                   'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
                   'FN_CD, FN_AMT, '+
                   'PB_USER_CREATE, PB_USER_NOW) values ('+
                   QtdStr(User.pb_cmp_cd)+
                   QtdBDMY_WO_TIME(HNData.DatetimeA)+
                   QtdBDMY_WO_DATE(HNData.DatetimeA)+
                   QtdBDMY_WO_TIME(HNData.VT.vt_date)+
                   QtdStr(HNData.VT.vt_no)+

                   QtdBDMY_WO_TIME(HNData.VT.asgn_date)+
                   QtdStr(HNData.VT.asgn_no)+
                   QtdStr(HNData.HN)+
                   QtdStr(User.PB_DEP_CD)+
                   QtdStr(User.PB_DEP_CD)+

                   QtdStr(FieldByName('fn_cd'))+
                   QtdStr(FieldByName('item_price'))+

                   QtdStr(User.pb_user_cd)+
                   QtdStr(User.pb_user_cd, ')');
        cds_cmd.Add(Str);
        //cds_change.Execute;
        next;
      end;
    end;
  end;

  function ReqSERVICE: string;
  begin
    result := ' null ';
    with dm_prinserver, dm_prinserver.cds_mkm_pack_d do
    begin

      if cds_mkm_pack_d.RecordCount=0 then
        exit;

      result := ' ''T'' ';

      First;
      while Not Eof do
      begin
        Sum := FieldByName('item_price').AsFloat+Sum;
        next;
      end;

      V := cds_genno.DataRequest(User.pb_cmp_cd+';MISC');
      V := GeneratePrimaryKey(V, 6);

      //cds_change.CommandText :=
      Str := 'insert into svt_head (MK_PACK_CD, PB_CMP_CD, SV_REQ_NO, SV_REQ_DATE, SV_REQ_TIME, OP_VT_DATE, OP_VT_NO, '+
         'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, IP_AN, IP_CMP_CD, DR_CD, DR_CMP_CD, PB_DEP_CD,'+
         'SV_TOT_PRI, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, pb_dep_cmp_cd)values('+
                QtdStr(HNData.pack_cd)+
                QtdStr(User.pb_cmp_cd)+
                QtdStr(V)+

                QtdStr(FormatDateTime('yyyy-mm-dd', HNData.DatetimeA))+
                QtdStr(FormatDateTime('hh:mm:ss', HNData.DatetimeA))+

                QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.vt_date))+
                QtdStr(HNData.VT.vt_no)+

                QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.asgn_date))+
                QtdStr(HNData.VT.asgn_no)+
                QtdStr(HNData.HN)+
                QtdStr(HNData.IP_AN)+
                QtdStr(HNData.ip_an)+
                QtdStr(DOC.em_cd)+
                QtdStr(DOC.em_cmp_cd)+
                QtdStr(DOC.pb_dep_cd)+

                QtdStr(Sum)+
                //QtdStr('')+
                QtdStr(User.pb_user_cd)+
                QtdStr(User.pb_user_cd)+
                QtdStr(User.pb_user_cd)+
                QtdStr(DOC.pb_dep_cmp_cd, ')');
      cds_cmd.Add(Str);
      //cds_change.Execute;
      First;
      while Not Eof do
      begin
        //cds_change.CommandText :=
        Str := 'insert into svt_detail (PB_CMP_CD, SV_REQ_NO, '+
                                'SV_CD, SV_GRP_CD, SV_PRI, '+
                                'FN_CD, pb_rec_cd, pb_user_create, '+
                                'PB_USER_LAST, PB_USER_NOW) values ('+
                                 QtdStr(User.pb_cmp_cd)+
                                 QtdStr(V)+

                                 QtdStr(FieldByName('item_cd'))+
                                 QtdStr(FieldByName('sv_grp_cd'))+
                                 QtdStr(FieldByName('item_price'))+

                                 QtdStr(FieldByName('fn_cdopd'))+
                                 QtdStr('')+
                                 QtdStr(User.pb_user_cd)+

                                 QtdStr(User.pb_user_cd)+
                                 QtdStr(User.pb_user_cd, ')');
        cds_cmd.Add(Str);
        //cds_change.Execute;
        //Memo1.Lines.Add(cds_change.CommandText);
        //cds_change.CommandText :=
        Str := 'insert into fnt_op_keep('+
             'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
             'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
             'FN_CD, FN_AMT, '+
             'PB_USER_CREATE, PB_USER_NOW) values ('+
             QtdStr(User.pb_cmp_cd)+
             QtdBDMY_WO_TIME(HNData.DatetimeA)+
             QtdBDMY_WO_DATE(HNData.DatetimeA)+
             QtdBDMY_WO_TIME(HNData.VT.vt_date)+
             QtdStr(HNData.VT.vt_no)+

             QtdBDMY_WO_TIME(HNData.VT.asgn_date)+
             QtdStr(HNData.VT.asgn_no)+
             QtdStr(HNData.HN)+
             QtdStr(User.PB_DEP_CD)+
             QtdStr(User.PB_DEP_CD)+

             QtdStr(FieldByName('fn_cdopd'))+
             QtdStr(FieldByName('item_price'))+

             QtdStr(User.pb_user_cd)+
             QtdStr(User.pb_user_cd, ')');

        //cds_change.Execute;
        cds_cmd.Add(Str);
        next;
      end;
      //Filtered := false;
      // Debug
      //Memo1.Lines.SaveToFile('C:\A.txt');
    end;
  end;

begin
  //frmCommons := TfrmCommons.Create(MISC.App);
  //User := MISC.User;
  //dm_prinserver := Tdm_prinserver.Create(MISC.Self);
  cds_cmd := TStringList.Create;
  with dm_prinserver do
  begin
    try
      with cds_mkm_pack_d do
      begin
        RemoteServer := dm_master.socket_conn; //MISC.RemoteServer;
        cds_genno.RemoteServer := dm_master.socket_conn;//MISC.RemoteServer;
        cds_genno.ProviderName := 'dsp_genno';
        ProviderName := 'dsp_cmd';
        Grp := TStringList.Create;
        Grp.Sorted := true;
        Grp.Duplicates := dupIgnore;

        CommandText :=  'select a.*, d.xr_type_cd, d.pb_run_cd, b.xr_grp, '+
                        'b.fn_cdopd from mkm_pack_d a '+
                        'left join xrm_code b on (a.item_cd=b.xr_cd) '+
                        'left join xrm_grp c on (c.xr_grp=b.xr_grp) '+
                        'left join xrm_type d on (d.xr_type_cd=c.xr_type_cd) '+
                        'where a.mk_cmp_cd='+QtdStr(User.pb_cmp_cd, ' and ar_cd=')+QtdStr(AR_CD, ' ')+' and a.pack_cd='+QtdStr(HNData.Pack_cd, ' and a.item_type=''XRAY'' and a.pack_d_sts<>''CANCEL'' order by d.pb_run_cd');
        Data := DataRequest(CommandText);
        XRAY := ReqXRAY;

        CommandText :=  'select a.*, d.lb_type_cd, d.pb_run_cd, b.lb_grp, b.fn_cdopd from mkm_pack_d a '+
                        'left join lbm_code b on (a.item_cd=b.lb_cd) '+
                        'left join lbm_grp c on (c.lb_grp=b.lb_grp) '+
                        'left join lbm_type d on (d.lb_type_cd=c.lb_type_cd) '+
                        'where a.mk_cmp_cd='+QtdStr(User.pb_cmp_cd, ' and ar_cd=')+QtdStr(AR_CD, ' ')+' and a.pack_cd='+QtdStr(HNData.Pack_cd, ' and a.item_type=''LAB'' and a.pack_d_sts<>''CANCEL'' order by d.pb_run_cd');
        Data := DataRequest(CommandText);
        LAB := ReqLAB;

        CommandText :=  'select a.*, b.fn_cd from mkm_pack_d a '+
                        'left join dfm_code b on (a.item_cd =b.df_cd) '+
                        'where a.mk_cmp_cd='+QtdStr(User.pb_cmp_cd, ' and ar_cd=')+QtdStr(AR_CD, ' ')+' and a.pack_cd='+QtdStr(HNData.Pack_cd, ' and a.item_type=''PE'' and a.pack_d_sts<>''CANCEL'' ');
        Data := DataRequest(CommandText);
        PE := DF;


        CommandText :=  'select a.*, b.fn_cdopd, b.sv_grp_cd from mkm_pack_d a '+
                        'left join svm_code b on (a.item_cd =b.sv_cd) '+
                        'where a.mk_cmp_cd='+QtdStr(User.pb_cmp_cd, ' and ar_cd=')+QtdStr(AR_CD, ' ')+' and a.pack_cd='+QtdStr(HNData.Pack_cd, ' and a.item_type=''SERVICE'' and a.pack_d_sts<>''CANCEL'' ');
        Data := DataRequest(CommandText);
        SERVICE := ReqSERVICE;

        Str := 'update opt_assign set xr_sts='+XRAY+', lb_sts='+LAB+', df_sts='+PE+
                   ', othr_sts='+SERVICE+
                   ' where OP_VT_DATE='+QtdBDMY_WO_TIME(HNData.VT.vt_date, ' and OP_VT_NO=')+
                   QtdStr(HNData.VT.vt_no, ' and OP_ASGN_DATE=')+
                   QtdBDMY_WO_TIME(HNData.VT.asgn_date, ' and OP_ASGN_NO=')+
                   QtdStr(HNData.VT.asgn_no, ' and OP_HN=')+
                   QtdStr(HNData.HN, '');

        cds_cmd.Add(Str);
        Str := '';
        for j := 0 to cds_cmd.Count-1 do
        begin
          str := str+'"'+cds_cmd[j]+'";';
        end;
        GetMem(result, length(str)+1);
        StrCopy(result, PChar(str));
      end;
    finally
      cds_cmd.Free;
      //Freeandnil(frmCommons);
      //dm_prinserver.Free;
    end;
  end;
end;

{function Tdm_prinserver.NestPrintServer(MICS: TMISC; PRT: TPRT; Nest: boolean=True; Design: boolean=false; ShowPrint: boolean=false): boolean;
var
  i: integer;
begin
  //frmCommon := TfrmCommon.Create(nil);
  //ShowMessage('1');
  try
    with dm_prinserver do
    begin

      if Nest then
      begin
        if (trim(StrPas(PRT.command_str1)) <> '') then
        begin
          cds_h1.Close;
          cds_d1.Close;
          if StrPas(PRT.AFile)<>'' then
          begin
            rp.Template.FileName := StrPas(PRT.AFile);
            rp.Template.LoadFromFile;
          end
          else
          begin
            rp.Template.New;
          end;

          cds_h1.RemoteServer := dm_master.socket_conn; //MICS.RemoteServer;
          cds_h1.ProviderName := 'dsp_nest';
          cds_d1.RemoteServer := nil;
          cds_d1.ProviderName := '';
          cds_h1.CommandText := StrPas(PRT.command_str1);
          cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
          {if TppLabel(FindComponent('ppl_cerrentcy'))<>nil then
            TppLabel(FindComponent('ppl_cerrentcy')).OnGetText := ppLabel1GetText;}

          //FindPrintThai;
{          cds_d1.DataSetField := TDataSetField(cds_h1.Fields[cds_h1.Fields.Count-1]);
          if cds_d1.IsEmpty then
          begin
            MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0);
            exit;
          end;

          if PRT.PRT<>nil then
            rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
          if PRT.DeviceType<>nil then
            rp.DeviceType := StrPas(PRT.DeviceType);
          if PRT.caption<>nil then
            ppDesigner1.Caption := StrPas(PRT.caption);
          rp.ShowCancelDialog := false;
          rp.ShowPrintDialog := ShowPrint;
          if Design then

            ppDesigner1.ShowModal
          else
            rp.PrintReport;
        end;
      end
      else
      begin
        //Showmessage('2');
        if (trim(StrPas(PRT.command_str1)) <> '') and
           (trim(StrPas(PRT.command_str1)) <> '') then
        begin
          cds_h1.Close;
          cds_d1.Close;
          if StrPas(PRT.AFile)<>'' then
          begin
            rp.Template.FileName := StrPas(PRT.AFile);
            rp.Template.LoadFromFile;
          end
          else
          begin
            rp.Template.New;
          end;
          //cds_h1.RemoteServer := MICS.RemoteServer;
          cds_h1.RemoteServer := dm_master.socket_conn;
          cds_h1.ProviderName := 'dsp_cmd';
          //cds_d1.RemoteServer := MICS.RemoteServer;
          cds_d1.RemoteServer := dm_master.socket_conn;
          cds_d1.ProviderName := 'dsp_cmd';
          cds_h1.CommandText := StrPas(PRT.command_str1);
          cds_d1.CommandText := StrPas(PRT.command_str2);
          //Showmessage('3');
          //if TppLabel(FindComponent('ppl_cerrentcy'))<>nil then
          //  TppLabel(FindComponent('ppl_cerrentcy')).OnGetText := ppLabel1GetText;
          //FindPrintThai;

          cds_d1.Data := cds_d1.DataRequest(cds_d1.CommandText);
          if cds_d1.IsEmpty then
          begin
            MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0);
            exit;
          end;
          cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);

          if PRT.PRT<>nil then
            rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
          //Showmessage('4');
          if PRT.DeviceType<>nil then
            rp.DeviceType := StrPas(PRT.DeviceType);
          //Showmessage('5');
          if PRT.caption<>nil then
            ppDesigner1.Caption := StrPas(PRT.caption);
          rp.ShowCancelDialog := false;
          rp.ShowPrintDialog := ShowPrint;
          if Design then
            ppDesigner1.ShowModal
          else
            rp.PrintReport;
        end;
      end;
    end;
  finally
    cds_h1.Close;
    cds_h1.Close;
    result := true;
    //dm_prinserver.Free;
  end;
end;}

function Tdm_prinserver.NestPrintServer1(MICS: TMISC; PRT: TPRT; Nest: boolean=True; Design: boolean=false; ShowPrint: boolean=false): boolean;
var
  i: integer;
begin
  //frmCommon := TfrmCommon.Create(nil);
  //ShowMessage('1');
  try
    with dm_prinserver do
    begin
      if Nest then
      begin
        if (trim(StrPas(PRT.command_str1)) <> '') then
        begin
          cds_h1.Close;
          cds_d1.Close;
          if FileExists(StrPas(PRT.AFile)) then
          begin
            rp.Template.FileName := StrPas(PRT.AFile);
            rp.Template.LoadFromFile;
          end
          else
          begin
            rp.Template.New;
          end;

          cds_h1.RemoteServer := dm_master.socket_conn; //MICS.RemoteServer;
          cds_h1.ProviderName := 'dsp_nest';
          cds_d1.RemoteServer := nil;
          cds_d1.ProviderName := '';
          cds_h1.CommandText := StrPas(PRT.command_str1);
          FSplit.Delimiter := ';';
          FSplit.DelimitedText := cds_h1.CommandText;

          //cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
          cds_h1.Data := cds_h1.DataRequest(VarArrayOf([FSplit[0], FSplit[1]]));
          //FindPrintThai;
          //ShowMessage(FSplit[0]);
          //ShowMessage(FSplit[1]);
          cds_d1.DataSetField := TDataSetField(cds_h1.Fields[cds_h1.Fields.Count-1]);
          if cds_h1.IsEmpty then
          begin
            MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0);
            exit;
          end;
          if PRT.PRT<>nil then
          begin
            //ShowMessage(StrPas(PRT.PRT));
            rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
          end;

          if PRT.DeviceType<>nil then
            rp.DeviceType := StrPas(PRT.DeviceType);
          if PRT.caption<>nil then
            ppDesigner1.Caption := StrPas(PRT.caption);
          rp.ShowCancelDialog := false;
          rp.ShowPrintDialog := ShowPrint;
          rp.AllowPrintToFile := true;
          //ShowMessage('5');
          if Design then
          begin
            //ShowMessage('6');
            ppDesigner1.ShowModal;
            //ShowMessage('7');
          end
          else
          begin
            rp.PrintReport;
          end;
        end;
      end
      else
      begin
        //Showmessage('2');
        if (trim(StrPas(PRT.command_str1)) <> '') and
           (trim(StrPas(PRT.command_str2)) <> '') then
        begin
          cds_h1.Close;
          cds_d1.Close;
          if FileExists(StrPas(PRT.AFile)) then
          begin
            rp.Template.FileName := StrPas(PRT.AFile);
            rp.Template.LoadFromFile;
          end
          else
          begin
            rp.Template.New;
          end;
          //cds_h1.RemoteServer := MICS.RemoteServer;
          cds_h1.RemoteServer := dm_master.socket_conn;
          cds_h1.ProviderName := 'dsp_cmd';
          //cds_d1.RemoteServer := MICS.RemoteServer;
          cds_d1.RemoteServer := dm_master.socket_conn;
          cds_d1.ProviderName := 'dsp_cmd';
          cds_h1.CommandText := StrPas(PRT.command_str1);
          cds_d1.CommandText := StrPas(PRT.command_str2);
          //Showmessage('3');
          //if TppLabel(FindComponent('ppl_cerrentcy'))<>nil then
          //  TppLabel(FindComponent('ppl_cerrentcy')).OnGetText := ppLabel1GetText;
          //FindPrintThai;

          //cds_d1.Data := cds_d1.DataRequest(cds_d1.CommandText);
          cds_d1.Open;
          if cds_d1.IsEmpty then
          begin
            MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0);
            cds_d1.Close;
            exit;
          end;
          //cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
          cds_h1.open;

          if PRT.PRT<>nil then
            rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
          //Showmessage('4');
          if PRT.DeviceType<>nil then
            rp.DeviceType := StrPas(PRT.DeviceType);
          //Showmessage('5');
          if PRT.caption<>nil then
            ppDesigner1.Caption := StrPas(PRT.caption);
          rp.ShowCancelDialog := false;
          rp.ShowPrintDialog := ShowPrint;
          rp.AllowPrintToFile := true;
          if Design then
            ppDesigner1.ShowModal
          else
            rp.PrintReport;
        end;
      end;
    end;
  Except
    cds_d1.Close;
    cds_h1.Close;
    result := true;
    //dm_prinserver.Free;
  end;
end;

function PrintReport(Prttemp: string): integer;
var pt : integer;
begin
  for pt := 0 to printer.printers.count - 1 do
  begin
    if pos(Prttemp,printer.printers[pt]) > 0 then
    begin
     result := printer.printers.IndexOf(printer.printers[pt]);
     break;
    end
    else
      result := -1;
  End;
End;


function Tdm_prinserver.NestPrintServer(MICS: TMISC; PRT: TPRT; Nest: boolean=True; Design: boolean=false; ShowPrint: boolean=false): boolean;
var
  i: integer;
begin
  //frmCommon := TfrmCommon.Create(nil);
  //ShowMessage('1');
  try
    with dm_prinserver do
    begin
      if Nest then
      begin
        if (trim(StrPas(PRT.command_str1)) <> '') then
        begin
          cds_h1.Close;
          cds_d1.Close;
          if FileExists(StrPas(PRT.AFile)) then
          begin
            rp.Template.FileName := StrPas(PRT.AFile);
            rp.Template.LoadFromFile;
          end
          else
          begin
            rp.Template.New;
          end;
          //ShowMessage('1');
          cds_h1.RemoteServer := dm_master.socket_conn; //MICS.RemoteServer;
          cds_h1.ProviderName := 'dsp_nest';
          cds_d1.RemoteServer := nil;
          cds_d1.ProviderName := '';
          cds_h1.CommandText := StrPas(PRT.command_str1);
          FSplit.Delimiter := ';';
          FSplit.DelimitedText := cds_h1.CommandText;
          
          //cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
          cds_h1.Data := cds_h1.DataRequest(VarArrayOf([FSplit[0], FSplit[1]]));
          //FindPrintThai;
          cds_d1.DataSetField := TDataSetField(cds_h1.Fields[cds_h1.Fields.Count-1]);
          if cds_d1.IsEmpty then
          begin
            MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0);
            exit;
          end;

//          if PRT.PRT<>nil then
//            rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
          if PRT.DeviceType<>nil then
            rp.DeviceType := StrPas(PRT.DeviceType);

          if PRT.caption<>nil then
          begin
            rp.PrinterSetup.DocumentName := PRT.caption;
            ppDesigner1.Caption := StrPas(PRT.caption);
            //rp.AllowPrintToFile := true;
            rp.TextFileName := '($MyDocuments)\'+PRT.caption+'.xls';
          end;
          //if PRT.caption<>nil then
          //  ppDesigner1.Caption := StrPas(PRT.caption);if PRT.caption<>nil then
          //  ppDesigner1.Caption := StrPas(PRT.caption);
          rp.ShowCancelDialog := false;
          rp.ShowPrintDialog := ShowPrint;
          //rp.ShowPrintDialog := false;
          rp.AllowPrintToFile := true;
          if Design then
          begin
            rp.DeviceType := 'XLSReport';
            ppDesigner1.ShowModal;
          end  
          else
          begin
            rp.PrintReport;
            //rp.PrintToDevices;
          end;  
        end;
      end
      else
      begin
        //Showmessage('2');
        if (trim(StrPas(PRT.command_str1)) <> '') and
           (trim(StrPas(PRT.command_str2)) <> '') then
        begin
          cds_h1.Close;
          cds_d1.Close;
          if FileExists(StrPas(PRT.AFile)) then
          begin
            rp.Template.FileName := StrPas(PRT.AFile);
            rp.Template.LoadFromFile;
          end
          else
          begin
            rp.Template.New;
          end;
          //cds_h1.RemoteServer := MICS.RemoteServer;
          cds_h1.RemoteServer := dm_master.socket_conn;
          cds_h1.ProviderName := 'dsp_cmd';
          //cds_d1.RemoteServer := MICS.RemoteServer;
          cds_d1.RemoteServer := dm_master.socket_conn;
          cds_d1.ProviderName := 'dsp_cmd';
          cds_h1.CommandText := StrPas(PRT.command_str1);
          cds_d1.CommandText := StrPas(PRT.command_str2);
          //Showmessage('3');
          //if TppLabel(FindComponent('ppl_cerrentcy'))<>nil then
          //  TppLabel(FindComponent('ppl_cerrentcy')).OnGetText := ppLabel1GetText;
          //FindPrintThai;

          //cds_d1.Data := cds_d1.DataRequest(cds_d1.CommandText);
          cds_d1.Open;
          if cds_d1.IsEmpty then
          begin
            MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0);
            cds_d1.Close;
            exit;
          end;
          //cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
          cds_h1.open;

          //if PRT.PRT<>nil then
          //  rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);//Printer.Printers[PrintReport(StrPas(PRT.PRT))];//rp.PrinterSetup.PrinterNames [0];//;
//            rp.PrinterSetup.PrinterName := Printer.Printers[PrintReport('PTScanbarcode')];//rp.PrinterSetup.PrinterNames [0];//StrPas(PRT.PRT);
          //Showmessage('4');
          if PRT.DeviceType<>nil then
            rp.DeviceType := StrPas(PRT.DeviceType);
          //Showmessage('5');

          if PRT.caption<>nil then
          begin
            ppDesigner1.Caption := StrPas(PRT.caption);
            //rp.AllowPrintToFile := true;
            rp.TextFileName := '($MyDocuments)\'+PRT.caption+'.xls';
          end;
          rp.ShowCancelDialog := false;
          rp.ShowPrintDialog := ShowPrint;
          rp.AllowPrintToFile := true;
          if Design then
            ppDesigner1.ShowModal
          else
            rp.PrintReport;
        end;
      end;
    end;
  Except
    cds_d1.Close;
    cds_h1.Close;
    result := true;
    //dm_prinserver.Free;
  end;
end;

function Tdm_prinserver.NestPrintServerReprint(PATH: String; MICS: TMISC; PRT: TPRT; Nest: boolean=True; Design: boolean=false; ShowPrint: boolean=false): boolean;
var
  i: integer;
  lPDFDevice: TppPDFDevice;
begin
  //frmCommon := TfrmCommon.Create(nil);
  //ShowMessage('1');
  try
    with dm_prinserver do
    begin
      if Nest then
      begin
        if (trim(StrPas(PRT.command_str1)) <> '') then
        begin
          cds_h1.Close;
          cds_d1.Close;
//          rp.PDFSettings.EmbedFontList.Clear;
//          rp.PDFSettings.EmbedFontList.Add('Angsana New');
//          rp.PDFSettings.EmbedFontList.Add('AngsanaUPC');
          //rp.PDFSettings.EmbedFontOptions := [efFontList, efUseSubset];

          if FileExists(StrPas(PRT.AFile)) then
          begin
            rp.Template.FileName := StrPas(PRT.AFile);
            rp.Template.LoadFromFile;
          end
          else
          begin
            rp.Template.New;
          end;
          //ShowMessage('1');
          cds_h1.RemoteServer := dm_master.socket_conn; //MICS.RemoteServer;
          cds_h1.ProviderName := 'dsp_nest';
          cds_d1.RemoteServer := nil;
          cds_d1.ProviderName := '';
          cds_h1.CommandText := StrPas(PRT.command_str1);
          FSplit.Delimiter := ';';
          FSplit.DelimitedText := cds_h1.CommandText;

          //cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
          cds_h1.Data := cds_h1.DataRequest(VarArrayOf([FSplit[0], FSplit[1]]));
          //FindPrintThai;
          cds_d1.DataSetField := TDataSetField(cds_h1.Fields[cds_h1.Fields.Count-1]);
          if cds_d1.IsEmpty then
          begin
            MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0);
            exit;
          end;

          if PRT.PRT<>nil then
            rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
          if PRT.DeviceType<>nil then
          begin
            rp.DeviceType := 'PDF';
            rp.DefaultFileDeviceType := 'PDF';
          end;

          if PRT.caption<>nil then
          begin
            rp.PrinterSetup.DocumentName := PRT.caption;
            ppDesigner1.Caption := StrPas(PRT.caption);
            //rp.AllowPrintToFile := true;
            rp.TextFileName := PATH+'\'+PRT.caption+'.pdf';
          end;
          //if PRT.caption<>nil then
          //  ppDesigner1.Caption := StrPas(PRT.caption);if PRT.caption<>nil then
          //  ppDesigner1.Caption := StrPas(PRT.caption);
          rp.ShowCancelDialog := false;
          rp.ShowPrintDialog := ShowPrint;
          //rp.ShowPrintDialog := false;
          rp.AllowPrintToFile := true;
          //rp.DeviceType := 'PDF';

          if Design then
          begin
            rp.DeviceType := 'Screen';
            ppDesigner1.ShowModal;
          end
          else
          begin
            //rp.PrintToDevices;
            rp.PDFSettings.EmbedFontList.Clear;
            rp.PDFSettings.EmbedFontList.Add('Angsana New');
            rp.PDFSettings.EmbedFontList.Add('AngsanaUPC');
            rp.PDFSettings.EmbedFontOptions := [efFontList];
            rp.PDFSettings.FontEncoding := feUnicode;
            rp.Print;
//            if (FOutputStream = nil) then
//              FOutputStream := TMemoryStream.Create
//            else
//              FOutputStream.Clear;
//            try
//              lPDFDevice := TppPDFDevice.Create(self);
//              lPDFDevice.PDFSettings := rp.PDFSettings;
//              //lPDFDevice.PDFSettings.EmbedFontOptions := [efAllFonts, efUseSubset];
//              lPDFDevice.OutputStream := FOutputStream;        // assign output stream
//              lPDFDevice.Publisher := rp.Publisher;
//              // generate the report
//              rp.PrintToDevices;
//              FOutputStream.SaveToFile('c:\pdf\'+PRT.caption+'.pdf');
//            finally
//              lPDFDevice.Free;
//            end;
            //rp.PrintToDevices;
          end;
        end;
      end
      else
      begin
        //Showmessage('2');
        if (trim(StrPas(PRT.command_str1)) <> '') and
           (trim(StrPas(PRT.command_str2)) <> '') then
        begin
          cds_h1.Close;
          cds_d1.Close;
          if FileExists(StrPas(PRT.AFile)) then
          begin
            rp.Template.FileName := StrPas(PRT.AFile);
            rp.Template.LoadFromFile;
          end
          else
          begin
            rp.Template.New;
          end;
          //cds_h1.RemoteServer := MICS.RemoteServer;
          cds_h1.RemoteServer := dm_master.socket_conn;
          cds_h1.ProviderName := 'dsp_cmd';
          //cds_d1.RemoteServer := MICS.RemoteServer;
          cds_d1.RemoteServer := dm_master.socket_conn;
          cds_d1.ProviderName := 'dsp_cmd';
          cds_h1.CommandText := StrPas(PRT.command_str1);
          cds_d1.CommandText := StrPas(PRT.command_str2);
          //Showmessage('3');
          //if TppLabel(FindComponent('ppl_cerrentcy'))<>nil then
          //  TppLabel(FindComponent('ppl_cerrentcy')).OnGetText := ppLabel1GetText;
          //FindPrintThai;

          //cds_d1.Data := cds_d1.DataRequest(cds_d1.CommandText);
          cds_d1.Open;
          if cds_d1.IsEmpty then
          begin
            MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0);
            cds_d1.Close;
            exit;
          end;
          //cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
          cds_h1.open;

          ///if PRT.PRT<>nil then
            ///rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
          //Showmessage('4');
          if PRT.DeviceType<>nil then
            rp.DeviceType := StrPas(PRT.DeviceType);
          //Showmessage('5');

          if PRT.caption<>nil then
          begin
            ppDesigner1.Caption := StrPas(PRT.caption);
            //rp.AllowPrintToFile := true;
            rp.TextFileName := '($MyDocuments)\'+PRT.caption+'.xls';
          end;
          rp.ShowCancelDialog := false;
          rp.ShowPrintDialog := ShowPrint;
          rp.AllowPrintToFile := true;
          if Design then
            ppDesigner1.ShowModal
          else
            rp.PrintReport;
        end;
      end;
    end;
  Except
    cds_d1.Close;
    cds_h1.Close;
    result := true;
    //dm_prinserver.Free;
  end;
end;


function Tdm_prinserver.PrintServer(MICS: TMISC; PRT: TPRT; Design: boolean=false; ShowPrint: boolean=false; ABothSide: boolean=false): boolean;
begin
  //frmCommon := TfrmCommon.Create(nil);
  try
    with dm_prinserver do
    begin
      if (trim(StrPas(PRT.command_str1)) <> '') then
      begin
        cds_h1.Close;
        cds_d1.Close;
        if StrPas(PRT.AFile)<>'' then
        begin
          rp.Template.FileName := StrPas(PRT.AFile);
          rp.Template.LoadFromFile;
        end
        else
        begin
          rp.Template.New;
        end;
        cds_h1.RemoteServer := MICS.RemoteServer;
        cds_h1.ProviderName := 'dsp_cmd';
        cds_h1.CommandText := StrPas(PRT.command_str1);
        if ABothSide then
        begin
          //rp.PrinterSetup.Duplex := dpVertical;
        end
        else
        begin
          //rp.PrinterSetup.Duplex := dpDefault;
        end;
        //rp.PrinterSetup.SaveDeviceSettingsToFile('exe.dll');
        //if TppLabel(FindComponent('ppl_cerrentcy'))<>nil then
        //  TppLabel(FindComponent('ppl_cerrentcy')).OnGetText := ppLabel1GetText;
        //FindPrintThai;

        cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
        if PRT.PRT<>nil then
          rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
        if PRT.DeviceType<>nil then
          rp.DeviceType := StrPas(PRT.DeviceType);
        if PRT.caption<>nil then
          ppDesigner1.Caption := StrPas(PRT.caption);
        rp.ShowCancelDialog := false;
        rp.ShowPrintDialog := ShowPrint;

        if Design then
          ppDesigner1.ShowModal
        else
          rp.PrintReport;
      end;
    end;
  finally
    cds_h1.Close;
    result := true;
    //dm_prinserver.Free;
  end;
end;

function Tdm_prinserver.PrintServerPPItemized(MICS: TMISC; PRT: TPRT; PrintCount: integer; Design: boolean=false; ShowPrint: boolean=false): boolean;
var
  guid: string;
  Image: TcxImage;
  ST: TMemoryStream;
  Data: PByteArray;
  B: TBitmap;
begin
  try
    with dm_prinserver do
    begin
      if (trim(StrPas(PRT.command_str1)) <> '') then
      begin
        cds_h1.Close;
        cds_d1.Close;
        if StrPas(PRT.AFile)<>'' then
        begin
          rp.Template.FileName := StrPas(PRT.AFile);
          rp.Template.LoadFromFile;
        end
        else
        begin
          rp.Template.New;
        end;
        cds_h1.RemoteServer := MICS.RemoteServer;
        cds_h1.ProviderName := 'dsp_cmd';
        cds_h1.CommandText := StrPas(PRT.command_str1);
        cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
        rp.PrinterSetup.Copies := PrintCount;
        if PRT.PRT<>nil then
          rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
        if PRT.DeviceType<>nil then
          rp.DeviceType := StrPas(PRT.DeviceType);
        if PRT.caption<>nil then
          ppDesigner1.Caption := StrPas(PRT.caption);
        rp.ShowCancelDialog := false;
        rp.ShowPrintDialog := ShowPrint;
        rp.DataPipeline := pl_h1;
        if Design then
          ppDesigner1.ShowModal
        else
          rp.PrintReport;
      end;
    end;
  finally
    //dm_prinserver.rp.DataPipeline := pl_d1;
    result := true;
  end;
end;


function Tdm_prinserver.PrintServerReg(MICS: TMISC; PRT: TPRT; OP_HN: string; Design: boolean=false; ShowPrint: boolean=false): boolean;
var
  guid: string;
  Image: TcxImage;
  ST: TMemoryStream;
  Data: PByteArray;
  B: TBitmap;
  function MemoryStreamToOleVariant(const Strm: TMemoryStream): OleVariant;
  var
    Data: PByteArray;
  begin
    Result := VarArrayCreate ([0, Strm.Size - 1], varByte);
    Data := VarArrayLock(Result);
    try
      Strm.Position := 0;
      Strm.ReadBuffer(Data^, Strm.Size);
    finally
      VarArrayUnlock(Result);
    end;
  end;

begin
  try
    with dm_prinserver do
    begin
      if (trim(StrPas(PRT.command_str1)) <> '') then
      begin
        cds_h1.Close;
        cds_d1.Close;
        if StrPas(PRT.AFile)<>'' then
        begin
          rp.Template.FileName := StrPas(PRT.AFile);
          rp.Template.LoadFromFile;
        end
        else
        begin
          rp.Template.New;
        end;
        cds_h1.RemoteServer := MICS.RemoteServer;
        cds_h1.ProviderName := 'dsp_cmd';
        cds_h1.CommandText := StrPas(PRT.command_str1);
        //rp.Printer.
        cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
        if PRT.PRT<>nil then
          rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
        if PRT.DeviceType<>nil then
          rp.DeviceType := StrPas(PRT.DeviceType);
        if PRT.caption<>nil then
          ppDesigner1.Caption := StrPas(PRT.caption);
        rp.ShowCancelDialog := false;
        rp.ShowPrintDialog := ShowPrint;

        Image := TcxImage.Create(self);
        B := TBitmap.Create;
        GetFaceImage(Image, OP_HN);
        rp.Parameters['ppParameter1'].Value := '';
        if Image.Picture.Graphic<>nil then
        begin
          B.Assign(Image.Picture.Graphic);
          guid := Path+CommonKHS.CreateGuid()+'.bmp';
          if SelectPicture(self, B, guid)=0 then
            exit;
          rp.Parameters['ppParameter1'].Value := guid;
        end;
        if Design then
          ppDesigner1.ShowModal
        else
          rp.PrintReport;
      end;
    end;
  finally
    if FileExists(guid) then
      DeleteFile(guid);
    if B<>nil then    
      FreeAndNil(B);
    FreeAndNil(Image);
    cds_h1.Close;
    result := true;
  end;
end;

function Tdm_prinserver.PrintServerRegProcess(MICS: TMISC; PRT: TPRT; OP_HN: string; Design: boolean=false; ShowPrint: boolean=false): boolean;
var
  guid: string;
  Image: TcxImage;
  ST: TMemoryStream;
  Data: PByteArray;
  B: TBitmap;
  function MemoryStreamToOleVariant(const Strm: TMemoryStream): OleVariant;
  var
    Data: PByteArray;
  begin
    Result := VarArrayCreate ([0, Strm.Size - 1], varByte);
    Data := VarArrayLock(Result);
    try
      Strm.Position := 0;
      Strm.ReadBuffer(Data^, Strm.Size);
    finally
      VarArrayUnlock(Result);
    end;
  end;

begin
  try
    with dm_prinserver do
    begin
      if (trim(StrPas(PRT.command_str1)) <> '') then
      begin
        cds_h1.Close;
        cds_d1.Close;
        if StrPas(PRT.AFile)<>'' then
        begin
          rp.Template.FileName := StrPas(PRT.AFile);
          rp.Template.LoadFromFile;
        end
        else
        begin
          rp.Template.New;
        end;
        cds_h1.RemoteServer := MICS.RemoteServer;
        cds_h1.ProviderName := 'dsp_cmd';
        cds_h1.CommandText := StrPas(PRT.command_str1);
        //rp.Printer.
        cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
        if PRT.PRT<>nil then
          rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
        if PRT.DeviceType<>nil then
          rp.DeviceType := StrPas(PRT.DeviceType);
        if PRT.caption<>nil then
          ppDesigner1.Caption := StrPas(PRT.caption);
        rp.ShowCancelDialog := false;
        rp.ShowPrintDialog := ShowPrint;

        //Image := TcxImage.Create(self);
        //B := TBitmap.Create;
        //GetFaceImage(Image, OP_HN);
        ///rp.Parameters['ppParameter1'].Value := '';
        //if Image.Picture.Graphic<>nil then
        //begin
        //  B.Assign(Image.Picture.Graphic);
        //  guid := Path+CommonKHS.CreateGuid()+'.bmp';
        //  if SelectPicture(self, B, guid)=0 then
         //   exit;
         // rp.Parameters['ppParameter1'].Value := guid;
        //end;
        if Design then
          ppDesigner1.ShowModal
        else
          rp.PrintReport;
      end;
    end;
  finally
    //if FileExists(guid) then
    //  DeleteFile(guid);
    //if B<>nil then
    //  FreeAndNil(B);
    //FreeAndNil(Image);
    cds_h1.Close;
    result := true;
  end;
end;

function BathStrEng(xx : real): string;
var  str,strEng : string;
     x : single;
     sumamount : real;
     L3,L6,L7,L8,L9 : string;
     L4,tt : string;
     sumamt,DedimonAmt,Int1,Int2,Int3,Int4,Int5,Int6 : integer;
const
    //Ten Eleven Twelve Thirteen Fourteen Fifteen Sixteen Seventeen Eighteen Nineteen Twenty
    NetbthEng = 'Baht';
    a2 : array[0..10] of string = ('','One','Two','Three','Four','Five','Six','Seven','Eight','Nine','Ten');
    b2 : array[11..19] of string = ('Eleven','Twelve','Thirteen','Fourteen','Fifteen','Sixteen','Seventeen','Eighteen','Nineteen');
    c2 : array[0..9] of string = ('','','Twenty','Thirty','Forty','Fifty','Sixty','Seventy','Eighty','Ninety');
    d2 : array[0..9] of string = ('','One Hundred','Two Hundred','Three Hundred','Four Hundred','Five Hundred','Six Hundred','Seven Hundred','Eight Hundred','Nine Hundred');
    e2 : array[0..9] of string = ('','One Thousand','Two Thousand','Three Thousand','Four Thousand','Five Thousand','Six Thousand','Seven Thousand','Eight Thousand','Nine Thousand');
    f2 : array[0..9] of string = ('','One Million','Two Million','Three Million','Four Million','Five Million','Six Million','Seven Million','Eight Million','Nine Million');
    g2 = 'Thousand';
    h2 = 'Hundred';
begin
  //str := Label2.caption;
  str := formatfloat('#,###.00',xx);
  sumamt := trunc(xx);//ค่าเลขจำนวนเต็ม
  //sumamt := trunc(strtofloat(Str));//ค่าเลขจำนวนเต็ม
  //DedimonAmt := strtoint(copy(str,1+Pos('.',str),2));//เลขทสนิยม 2 ตำแหน่ง
  //tt := copy(str,Pos('.',str)+1,length(str));
  DedimonAmt := strtoint(copy(str,Pos('.',str)+1,2));//เลขทสนิยม 2 ตำแหน่ง
  L3 := inttostr(sumamt);
  //if (DedimonAmt = 0) then
  if (sumamt <> 0) then
    begin
      case Length(L3) of
         1 : begin
               if L3[1] = '0' then
                 strEng := 'Zero '+NetBthEng
               else
               if L3[1] = '1' then
                 strEng := 'One '+NetBthEng
               else strEng := a2[strtoint(L3[1])]+' '+NetBthEng
             end;
         2 : begin
               case sumamt of
                 10 : strEng := 'Ten '+NetBthEng;
                 11 : strEng := 'Eleven '+NetBthEng;
                 12 : strEng := 'Twelve '+NetBthEng;
                 13 : strEng := 'Thirteen '+NetBthEng;
                 14 : strEng := 'Fourteen '+NetBthEng;
                 15 : strEng := 'Fifteen '+NetBthEng;
                 16 : strEng := 'Sixteen '+NetBthEng;
                 17 : strEng := 'Seventeen '+NetBthEng;
                 18 : strEng := 'Eighteen '+NetBthEng;
                 19 : strEng := 'Nineteen '+NetBthEng;
                 20 : strEng := 'Twenty '+NetBthEng;
                 else
                      strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+NetBthEng;
               end;
             end;
         3 : begin
               Int3 := strtoint(copy(L3,3,1));
               Int2 := strtoint(copy(L3,2,2));
               Int1 := strtoint(copy(L3,1,1));
               case Int2 of
                  0 : strEng := d2[strtoint(L3[1])]+' '+NetBthEng;
                 10 : strEng := d2[strtoint(L3[1])]+' and '+' Ten '+NetBthEng;
                 11 : strEng := d2[strtoint(L3[1])]+' and '+b2[strtoint(L3[2]+L3[3])]+' '+NetBthEng;
                 12 : strEng := d2[strtoint(L3[1])]+' and '+b2[strtoint(L3[2]+L3[3])]+' '+NetBthEng;
                 13 : strEng := d2[strtoint(L3[1])]+' and '+b2[strtoint(L3[2]+L3[3])]+' '+NetBthEng;
                 14 : strEng := d2[strtoint(L3[1])]+' and '+b2[strtoint(L3[2]+L3[3])]+' '+NetBthEng;
                 15 : strEng := d2[strtoint(L3[1])]+' and '+b2[strtoint(L3[2]+L3[3])]+' '+NetBthEng;
                 16 : strEng := d2[strtoint(L3[1])]+' and '+b2[strtoint(L3[2]+L3[3])]+' '+NetBthEng;
                 17 : strEng := d2[strtoint(L3[1])]+' and '+b2[strtoint(L3[2]+L3[3])]+' '+NetBthEng;
                 18 : strEng := d2[strtoint(L3[1])]+' and '+b2[strtoint(L3[2]+L3[3])]+' '+NetBthEng;
                 19 : strEng := d2[strtoint(L3[1])]+' and '+b2[strtoint(L3[2]+L3[3])]+' '+NetBthEng;
                 else
                      strEng := d2[strtoint(L3[1])]+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+NetBthEng;
               end;
             end;
         //หลักพัน
         4 : begin
               if copy(L3,2,3) = '000' then
                 strEng := e2[strtoint(L3[1])]+' '+NetBthEng
               else
                 begin
                   Int4 := strtoint(copy(L3,4,1));
                   Int3 := strtoint(copy(L3,3,2));
                   Int2 := strtoint(copy(L3,2,3));
                   Int1 := strtoint(copy(L3,1,1));
                   //น้อยกว่า 100
                   if Int2 < 100 then
                     begin
                       case Int3 of
                          1 : strEng := e2[strtoint(L3[1])]+' and '+'One '+' '+NetBthEng;
                          2 : strEng := e2[strtoint(L3[1])]+' and '+'Two '+NetBthEng;
                          3 : strEng := e2[strtoint(L3[1])]+' and '+'Three '+NetBthEng;
                          4 : strEng := e2[strtoint(L3[1])]+' and '+'Four '+NetBthEng;
                          5 : strEng := e2[strtoint(L3[1])]+' and '+'Five '+NetBthEng;
                          6 : strEng := e2[strtoint(L3[1])]+' and '+'Six '+NetBthEng;
                          7 : strEng := e2[strtoint(L3[1])]+' and '+'Seven '+NetBthEng;
                          8 : strEng := e2[strtoint(L3[1])]+' and '+'Eight '+NetBthEng;
                          9 : strEng := e2[strtoint(L3[1])]+' and '+'Nine '+NetBthEng;
                         10 : strEng := e2[strtoint(L3[1])]+' and '+'Ten '+NetBthEng;
                         11 : strEng := e2[strtoint(L3[1])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         12 : strEng := e2[strtoint(L3[1])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         13 : strEng := e2[strtoint(L3[1])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         14 : strEng := e2[strtoint(L3[1])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         15 : strEng := e2[strtoint(L3[1])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         16 : strEng := e2[strtoint(L3[1])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         17 : strEng := e2[strtoint(L3[1])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         18 : strEng := e2[strtoint(L3[1])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         19 : strEng := e2[strtoint(L3[1])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         else
                              strEng := e2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+NetBthEng;
                       end;
                     end
                   //มากกว่า 100
                   else
                     begin
                       case Int3 of
                          0 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' '+NetBthEng;
                          1 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                          2 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                          3 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                          4 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                          5 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                          6 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                          7 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                          8 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                          9 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         10 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         11 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         12 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         13 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         14 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         15 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         16 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         17 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         18 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         19 : strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+b2[strtoint(L3[3]+L3[4])]+' '+NetBthEng;
                         else
                              strEng := e2[strtoint(L3[1])]+' and '+d2[strtoint(L3[2])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+NetBthEng;
                       end;
                     end
                 end;
             end;
         //หลักหมื่น
         5 : begin
               Int5 := strtoint(copy(L3,5,1));
               Int4 := strtoint(copy(L3,4,2));
               Int3 := strtoint(copy(L3,3,1));
               Int2 := strtoint(copy(L3,1,2));
               Int1 := strtoint(copy(L3,1,1));
               if copy(L3,3,3) = '000' then
                 begin
                   if Int2 < 100 then
                     begin
                       case Int2 of
                         10 : strEng := 'Ten '+g2+' '+NetBthEng;
                         11 : strEng := 'Eleven '+g2+' '+NetBthEng;
                         12 : strEng := 'Twelve '+g2+' '+NetBthEng;
                         13 : strEng := 'Thirteen '+g2+' '+NetBthEng;
                         14 : strEng := 'Fourteen '+g2+' '+NetBthEng;
                         15 : strEng := 'Fifteen '+g2+' '+NetBthEng;
                         16 : strEng := 'Sixteen '+g2+' '+NetBthEng;
                         17 : strEng := 'Seventeen '+g2+' '+NetBthEng;
                         18 : strEng := 'Eighteen '+g2+' '+NetBthEng;
                         19 : strEng := 'Nineteen '+g2+' '+NetBthEng;
                         20 : strEng := 'Twenty '+g2+' '+NetBthEng;
                         else
                              strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' '+NetBthEng;
                       end;
                     end;
                 end
               else
               if copy(L3,4,2) <> '00' then
                 begin
                   case Int2 of
                     10 : begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := 'Ten '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Ten '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Ten '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Ten '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Ten '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Ten '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Ten '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Ten '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Ten '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Ten '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Ten '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                            else
                              begin
                                case Int4 of
                                  10 : strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     11 : begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := 'Eleven '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Eleven '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Eleven '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Eleven '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Eleven '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Eleven '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Eleven '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Eleven '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Eleven '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Eleven '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Eleven '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                            else
                              begin
                                case Int4 of
                                  10 : strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     12 : begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := 'Twelve '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Twelve '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Twelve '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Twelve '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Twelve '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Twelve '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Twelve '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Twelve '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Twelve '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Twelve '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Twelve '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                            else
                              begin
                                case Int4 of
                                  10 : strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     13 : begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := 'Thirteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Thirteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Thirteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Thirteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Thirteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Thirteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Thirteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Thirteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Thirteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Thirteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Thirteen '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                            else
                              begin
                                case Int4 of
                                  10 : strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     14 : begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := 'Fourteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Fourteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Fourteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Fourteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Fourteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Fourteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Fourteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Fourteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Fourteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Fourteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Fourteen '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                           else
                             begin
                               case Int4 of
                                 10 : strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                 11 : strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                 12 : strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                 13 : strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                 14 : strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                 15 : strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                 16 : strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                 17 : strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                 18 : strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                 19 : strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                 else
                                      strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                               end;
                             end;
                          end;
                     15 : begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := 'Fifteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Fifteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Fifteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Fifteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Fifteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Fifteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Fifteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Fifteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Fifteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Fifteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Fifteen '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                            else
                              begin
                                case Int4 of
                                  10 : strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     16 : begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := 'Sixteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Sixteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Sixteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Sixteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Sixteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Sixteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Sixteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Sixteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Sixteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Sixteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Sixteen '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                            else
                              begin
                                case Int4 of
                                  10 : strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     17 : begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := 'Seventeen '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Seventeen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Seventeen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Seventeen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Seventeen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Seventeen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Seventeen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Seventeen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Seventeen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Seventeen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Seventeen '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                            else
                              begin
                                case Int4 of
                                  10 : strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     18 : begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := 'Eighteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Eighteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Eighteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Eighteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Eighteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Eighteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Eighteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Eighteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Eighteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Eighteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Eighteen '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                            else
                              begin
                                case Int4 of
                                  10 : strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     19 : begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := 'Nineteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Nineteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Nineteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Nineteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Nineteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Nineteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Nineteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Nineteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Nineteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Nineteen '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Nineteen '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                            else
                              begin
                                case Int4 of
                                  10 : strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     20 : begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := 'Twenty '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Twenty '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Twenty '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Twenty '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Twenty '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Twenty '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Twenty '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Twenty '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Twenty '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Twenty '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Twenty '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                            else
                              begin
                                case Int4 of
                                  10 : strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     else begin
                            if strtoint(L3[3]) = 0 then
                              begin
                                case Int4 of
                                  10 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end
                            else
                              begin
                                case Int4 of
                                  10 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' and '+'Ten'+' '+NetBthEng;
                                  11 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  12 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  13 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  14 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  15 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  16 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  17 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  18 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  19 : strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' and '+b2[strtoint(L3[4]+L3[5])]+' '+NetBthEng;
                                  else
                                       strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' and '+c2[strtoint(L3[4])]+' '+a2[strtoint(L3[5])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                   end;
                 end
               else
               if copy(L3,4,2) = '00' then
                 begin
                   case Int2 of
                     10 : begin
                            if strtoint(L3[3]) <> 0 then
                              strEng := 'Ten '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                     11 : begin
                            if strtoint(L3[3]) <> 0 then
                              strEng := 'Eleven '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                     12 : begin
                            if strtoint(L3[3]) <> 0 then
                              strEng := 'Twelve '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                     13 : begin
                            if strtoint(L3[3]) <> 0 then
                               strEng := 'Thirteen '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                     14 : begin
                            if strtoint(L3[3]) <> 0 then
                              strEng := 'Fourteen '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                     15 : begin
                            if strtoint(L3[3]) <> 0 then
                              strEng := 'Fifteen '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                     16 : begin
                            if strtoint(L3[3]) <> 0 then
                              strEng := 'Sixteen '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                     17 : begin
                            if strtoint(L3[3]) <> 0 then
                              strEng := 'Seventeen '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                     18 : begin
                            if strtoint(L3[3]) <> 0 then
                              strEng := 'Eighteen '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                     19 : begin
                            if strtoint(L3[3]) <> 0 then
                              strEng := 'Nineteen '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                     20 : begin
                            if strtoint(L3[3]) <> 0 then
                              strEng := 'Twenty '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                     else begin
                            if strtoint(L3[3]) <> 0 then
                              strEng := c2[strtoint(L3[1])]+' '+a2[strtoint(L3[2])]+' '+g2+' and '+d2[strtoint(L3[3])]+' '+NetBthEng;
                          end;
                   end;
                 end;
             end;
         //หลักแสน
         6 : begin
               Int6 := strtoint(copy(L3,4,3));
               Int5 := strtoint(copy(L3,1,3));
               Int4 := strtoint(copy(L3,2,2));
               Int3 := strtoint(copy(L3,5,2));
               //showmessage('int6 = '+inttostr(int6)+' ///// int5 = '+inttostr(int5));
               if (Int6 = 0) and (Int5 = 0)then
                 begin
                   strEng := f2[strtoint(L3[1])]+' '+NetBthEng;
                 end
               else
               if (Int6 = 0) and (Int5 <> 0) then
                 //มากกว่า 100000
                 begin
                   case Int4 of
                      0 : strEng := a2[strtoint(L3[1])]+' '+h2+' '+g2+' '+NetBthEng;
                      1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and One '+g2+' '+NetBthEng;
                      2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Two '+g2+' '+NetBthEng;
                      3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Three '+g2+' '+NetBthEng;
                      4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Four '+g2+' '+NetBthEng;
                      5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Five '+g2+' '+NetBthEng;
                      6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Six '+g2+' '+NetBthEng;
                      7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Seven '+g2+' '+NetBthEng;
                      8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Eight '+g2+' '+NetBthEng;
                      9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Nine '+g2+' '+NetBthEng;
                     10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Ten '+g2+' '+NetBthEng;
                     11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Eleven '+g2+' '+NetBthEng;
                     12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Twelve '+g2+' '+NetBthEng;
                     13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Thirteen '+g2+' '+NetBthEng;
                     14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Fourteen '+g2+' '+NetBthEng;
                     15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Fifteen '+g2+' '+NetBthEng;
                     16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Sixteen '+g2+' '+NetBthEng;
                     17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Seventeen '+g2+' '+NetBthEng;
                     18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Eighteen '+g2+' '+NetBthEng;
                     19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Nineteen '+g2+' '+NetBthEng;
                     20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and Twenty '+g2+' '+NetBthEng;
                     else
                          strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' '+NetBthEng;
                   end;
                 end
               else
               if (Int5 <> 0) and (Int6 <> 0) then
                 //มากกว่า 100000
                 begin
                   case Int4 of
                      1 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                      2 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                      3 : begin
                          //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                      4 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                      5 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twenty '+NetBthEng;
                                  else
                                     strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                      6 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                 end;
                               end;
                          end;
                      7 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                      8 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                      9 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                  1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                 10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Ten '+NetBthEng;
                                 11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eleven '+NetBthEng;
                                 12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twelve '+NetBthEng;
                                 13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Thirteen '+NetBthEng;
                                 14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fourteen '+NetBthEng;
                                 15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Fifteen '+NetBthEng;
                                 16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Sixteen '+NetBthEng;
                                 17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Seventeen '+NetBthEng;
                                 18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Eighteen '+NetBthEng;
                                 19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Nineteen '+NetBthEng;
                                 20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and Twenty '+NetBthEng;
                                 else
                                      strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+e2[strtoint(L3[3])]+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                 end;
                               end;
                          end;
                     10 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                  1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                 10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and Ten '+NetBthEng;
                                 11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and Eleven '+NetBthEng;
                                 12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and Twelve '+NetBthEng;
                                 13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and Thirteen '+NetBthEng;
                                 14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and Fourteen '+NetBthEng;
                                 15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and Fifteen '+NetBthEng;
                                 16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and Sixteen '+NetBthEng;
                                 17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and Seventeen '+NetBthEng;
                                 18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and Eighteen '+NetBthEng;
                                 19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and Nineteen '+NetBthEng;
                                 20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and Twenty '+NetBthEng;
                                 else
                                      strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                               end;
                             end
                           //มากกว่า 100
                           else
                             begin
                               case Int3 of
                                  0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                  1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                  2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                  3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                  4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                  5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                  6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                  7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                  8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                  9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                 10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                 11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                 12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                 13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                 14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                 15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                 16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                 17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                 18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                 19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                 20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                 else
                                      strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                               end;
                             end;
                          end;
                     11 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     12 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     13 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     14 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     15 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                  1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                 10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and Ten '+NetBthEng;
                                 11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and Eleven '+NetBthEng;
                                 12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and Twelve '+NetBthEng;
                                 13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and Thirteen '+NetBthEng;
                                 14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and Fourteen '+NetBthEng;
                                 15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and Fifteen '+NetBthEng;
                                 16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and Sixteen '+NetBthEng;
                                 17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and Seventeen '+NetBthEng;
                                 18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and Eighteen '+NetBthEng;
                                 19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and Nineteen '+NetBthEng;
                                 20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and Twenty '+NetBthEng;
                                 else
                                      strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                               end;
                             end
                           //มากกว่า 100
                           else
                             begin
                               case Int3 of
                                  0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                  1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                  2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                  3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                  4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                  5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                  6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                  7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                  8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                  9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                 10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                 11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                 12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                 13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                 14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                 15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                 16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                 17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                 18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                 19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                 20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                 else
                                      strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     16 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                  1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                 10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and Ten '+NetBthEng;
                                 11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and Eleven '+NetBthEng;
                                 12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and Twelve '+NetBthEng;
                                 13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and Thirteen '+NetBthEng;
                                 14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and Fourteen '+NetBthEng;
                                 15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and Fifteen '+NetBthEng;
                                 16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and Sixteen '+NetBthEng;
                                 17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and Seventeen '+NetBthEng;
                                 18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and Eighteen '+NetBthEng;
                                 19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and Nineteen '+NetBthEng;
                                 20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and Twenty '+NetBthEng;
                                 else
                                      strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                               end;
                             end
                           //มากกว่า 100
                           else
                             begin
                               case Int3 of
                                  0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                  1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                  2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                  3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                  4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                  5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                  6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                  7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                  8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                  9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                 10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                 11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                 12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                 13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                 14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                 15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                 16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                 17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                 18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                 19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                 20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                 else
                                      strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                               end;
                             end;
                          end;
                     17 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     18 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                 end;
                               end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     19 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     20 : begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                     else begin
                            //น้อยกว่า 100
                            if Int6 < 100 then
                              begin
                                case Int6 of
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end
                            //มากกว่า 100
                            else
                              begin
                                case Int3 of
                                   0 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' '+NetBthEng;
                                   1 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and One '+NetBthEng;
                                   2 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Two '+NetBthEng;
                                   3 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Three '+NetBthEng;
                                   4 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Four '+NetBthEng;
                                   5 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Five '+NetBthEng;
                                   6 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Six '+NetBthEng;
                                   7 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seven '+NetBthEng;
                                   8 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eight '+NetBthEng;
                                   9 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nine '+NetBthEng;
                                  10 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Ten '+NetBthEng;
                                  11 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eleven '+NetBthEng;
                                  12 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twelve '+NetBthEng;
                                  13 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Thirteen '+NetBthEng;
                                  14 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fourteen '+NetBthEng;
                                  15 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Fifteen '+NetBthEng;
                                  16 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Sixteen '+NetBthEng;
                                  17 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Seventeen '+NetBthEng;
                                  18 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Eighteen '+NetBthEng;
                                  19 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Nineteen '+NetBthEng;
                                  20 : strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and Twenty '+NetBthEng;
                                  else
                                       strEng := a2[strtoint(L3[1])]+' '+h2+' and '+c2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+g2+' and '+a2[strtoint(L3[4])]+' '+h2+' and '+c2[strtoint(L3[5])]+' '+a2[strtoint(L3[6])]+' '+NetBthEng;
                                end;
                              end;
                          end;
                   end;
                 end;
             end;
         //หลักล้าน
         7 : begin
               Int6 := strtoint(copy(L3,5,3));
               Int5 := strtoint(copy(L3,2,3));
               Int4 := strtoint(copy(L3,3,2));
               Int3 := strtoint(copy(L3,6,2));
               if (Int6 = 0) and (Int5 = 0)then
                 begin
                   strEng := f2[strtoint(L3[1])]+' '+NetBthEng;
                 end
               else
               if (Int6 = 0) and (Int5 <> 0) then
                 begin
                   //น้อยกว่า 100000
                   if Int5 < 100 then
                     begin
                       case Int5 of
                          1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' '+NetBthEng;
                          2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' '+NetBthEng;
                          3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' '+NetBthEng;
                          4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' '+NetBthEng;
                          5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' '+NetBthEng;
                          6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' '+NetBthEng;
                          7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' '+NetBthEng;
                          8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' '+NetBthEng;
                          9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' '+NetBthEng;
                         10 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+NetBthEng;
                         11 : strEng := f2[strtoint(L3[1])]+' and Eleven'+g2+' '+NetBthEng;
                         12 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+NetBthEng;
                         13 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+NetBthEng;
                         14 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+NetBthEng;
                         15 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+NetBthEng;
                         16 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+NetBthEng;
                         17 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+NetBthEng;
                         18 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+NetBthEng;
                         19 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+NetBthEng;
                         20 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' '+NetBthEng;
                         else
                              strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+g2+' '+NetBthEng;
                       end;
                     end
                   //มากกว่า 100000
                   else
                     begin
                       case Int4 of
                          0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+g2+' '+NetBthEng;
                          1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and One '+g2+' '+NetBthEng;
                          2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Two '+g2+' '+NetBthEng;
                          3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Three '+g2+' '+NetBthEng;
                          4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Four '+g2+' '+NetBthEng;
                          5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Five '+g2+' '+NetBthEng;
                          6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Six '+g2+' '+NetBthEng;
                          7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seven '+g2+' '+NetBthEng;
                          8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eight '+g2+' '+NetBthEng;
                          9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nine '+g2+' '+NetBthEng;
                         10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' '+NetBthEng;
                         11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' '+NetBthEng;
                         12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' '+NetBthEng;
                         13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' '+NetBthEng;
                         14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' '+NetBthEng;
                         15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' '+NetBthEng;
                         16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' '+NetBthEng;
                         17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' '+NetBthEng;
                         18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' '+NetBthEng;
                         19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' '+NetBthEng;
                         20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' '+NetBthEng;
                         else
                              strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+g2+' '+NetBthEng;
                       end;
                     end;
                 end
               else
               if (Int5 = 0) and (Int6 <> 0) then
                 begin
                   //น้อยกว่า 100
                   if Int6 < 100 then
                     begin
                       case Int6 of
                          1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                          2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                          3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                          4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                          5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                          6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                          7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                          8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                          9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                         10 : strEng := f2[strtoint(L3[1])]+' and Ten '+NetBthEng;
                         11 : strEng := f2[strtoint(L3[1])]+' and Eleven'+NetBthEng;
                         12 : strEng := f2[strtoint(L3[1])]+' and Twelve '+NetBthEng;
                         13 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+NetBthEng;
                         14 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+NetBthEng;
                         15 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+NetBthEng;
                         16 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+NetBthEng;
                         17 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+NetBthEng;
                         18 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+NetBthEng;
                         19 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+NetBthEng;
                         20 : strEng := f2[strtoint(L3[1])]+' and Twenty '+NetBthEng;
                         else
                              strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                       end;
                     end
                   //มากกว่า 100
                   else
                     begin
                       case Int3 of
                          0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                          1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                          2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                          3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                          4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                          5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                          6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                          7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                          8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                          9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                         10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                         11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                         12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                         13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                         14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                         15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                         16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                         17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                         18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                         19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                         20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                         else
                              strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                       end;
                     end;
                 end
               else
               if (Int5 <> 0) and (Int6 <> 0) then
                 begin
                   //น้อยกว่า 100000
                   if Int5 < 100 then
                     begin
                       case Int5 of
                          1 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eleven'+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                               end;
                          2 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eleven'+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          3 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eleven'+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          4 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eleven'+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          5 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eleven'+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          6 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eleven'+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          7 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eleven'+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          8 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eleven'+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          9 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eleven'+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         10 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Ten '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         11 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Eleven '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         12 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Twelve '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         13 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Thirteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         14 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Fourteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         15 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Fifteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                     end;
                                   end;
                              end;
                         16 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Sixteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         17 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Seventeen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                     end;
                                   end;
                              end;
                         18 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Eighteen'+g2+ ' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Eighteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         19 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Nineteen '+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         20 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Twenty '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and Twenty'+g2+' '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         else begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                                 strEng := f2[strtoint(L3[1])]+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                       end;
                     end
                   //มากกว่า 100000
                   else
                     begin
                       case Int4 of
                          1 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          2 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          3 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          4 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          5 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          6 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          7 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                   end;
                                 end;
                              end;
                          8 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                          9 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twenty '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+a2[strtoint(L3[3])]+' '+h2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                     end;
                                   end;
                              end;
                         10 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Ten '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Ten '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         11 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eleven '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eleven '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         12 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twelve '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         13 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Thirteen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Thirteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         14 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fourteen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fourteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         15 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Fifteen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Fifteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         16 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Sixteen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Sixteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         17 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Seventeen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Seventeen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         18 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Eighteen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Eighteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         19 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Nineteen '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                     end;
                                   end
                                 //มากกว่า 100
                                 else
                                   begin
                                     case Int3 of
                                        0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                        1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                        2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                        3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                        4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                        5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                        6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                        7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                        8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                        9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                       10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                       11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                       12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                       13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                       14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                       15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                       16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                       17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                       18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                       19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                       20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                       else
                                            strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Nineteen '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                     end;
                                   end;
                              end;
                         20 : begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twelve '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+'Twenty '+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and Twenty '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                         else begin
                                //น้อยกว่า 100
                                if Int6 < 100 then
                                  begin
                                    case Int6 of
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+'Ten'+' '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+'Eleven'+' '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+'Twelve'+' '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+'Thirteen'+' '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+'Fourteen'+' '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+'Fifteen'+' '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+'Sixteen'+' '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+'Seventeen'+' '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+'Eighteen'+' '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+'Nineteen'+' '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+'Twenty'+' '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+g2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end
                                //มากกว่า 100
                                else
                                  begin
                                    case Int3 of
                                       0 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+e2[strtoint(L3[4])]+' and '+a2[strtoint(L3[5])]+' '+h2+' '+NetBthEng;
                                       1 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and One '+NetBthEng;
                                       2 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Two '+NetBthEng;
                                       3 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Three '+NetBthEng;
                                       4 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Four '+NetBthEng;
                                       5 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Five '+NetBthEng;
                                       6 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Six '+NetBthEng;
                                       7 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seven '+NetBthEng;
                                       8 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eight '+NetBthEng;
                                       9 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nine '+NetBthEng;
                                      10 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Ten '+NetBthEng;
                                      11 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eleven '+NetBthEng;
                                      12 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Twelve '+NetBthEng;
                                      13 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Thirteen '+NetBthEng;
                                      14 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fourteen '+NetBthEng;
                                      15 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Fifteen '+NetBthEng;
                                      16 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Sixteen '+NetBthEng;
                                      17 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Seventeen '+NetBthEng;
                                      18 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Eighteen '+NetBthEng;
                                      19 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      20 : strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and Nineteen '+NetBthEng;
                                      else
                                           strEng := f2[strtoint(L3[1])]+' and '+a2[strtoint(L3[2])]+' '+h2+' and '+c2[strtoint(L3[3])]+' '+a2[strtoint(L3[4])]+' '+g2+' and '+a2[strtoint(L3[5])]+' '+h2+' and '+c2[strtoint(L3[6])]+' '+a2[strtoint(L3[7])]+' '+NetBthEng;
                                    end;
                                  end;
                              end;
                       end;
                     end
                 end;
             end;
      end;


      //*************
      if (DedimonAmt = 0) then
        begin
          //เลขจำนวนเต็ม
          L9 := '( '+strEng+' )';
          Result := '( '+strEng+' )';
        end
      else
        //เลขทศนิยม
        begin
          //messagedlg('เลขทศนิยม',mtwarning,[mbok],0);
          L4 := inttostr(DedimonAmt);
          case Length(L4) of
             1 : begin
                   if L4[1] = '1' then
                     //strEng := strEng+' and One '+'สตางค์'
                     //strEng := strEng+' and Point One '+'Baht'
                     strEng := strEng+' and One '+'Stang'
                   else strEng := strEng+' and '+a2[strtoint(L4[1])]+' Stang';
                 end;
             2 : begin
                   case DedimonAmt of
                     10 : strEng := strEng+' and '+'Ten'+' Stang';
                     11 : strEng := strEng+' and '+'Eleven'+' Stang';
                     12 : strEng := strEng+' and '+'Twelve'+' Stang';
                     13 : strEng := strEng+' and '+'Thirteen'+' Stang';
                     14 : strEng := strEng+' and '+'Fourteen'+' Stang';
                     15 : strEng := strEng+' and '+'Fifteen'+' Stang';
                     16 : strEng := strEng+' and '+'Sixteen'+' Stang';
                     17 : strEng := strEng+' and '+'Seventeen'+' Stang';
                     18 : strEng := strEng+' and '+'Eighteen'+' Stang';
                     19 : strEng := strEng+' and '+'Nineteen'+' Stang';
                     20 : strEng := strEng+' and '+'Twenty'+' Stang';
                     else
                          strEng := strEng+' and '+c2[strtoint(L4[1])]+' '+a2[strtoint(L4[2])]+' Stang';
                   end;
                 end;
          end;
          L9 := '( '+strEng+' )';
          Result := '( '+strEng+' )';
        end;
    end
  else
    begin
      L9 := '';
      Result := '';
    end;
end;

Function BathStrThai(xx : Real): string;
var x,x1 : single;
    sumamount : real;
    L3,L6,L7,L8,L9,str : string;
const
    bth = 'บาท';
    Netbth = 'บาทถ้วน';
    fit = 'สตางค์';
    mil = 'ล้าน';
    a : array[0..9] of string = ('','เอ็ด','สอง','สาม','สี่','ห้า','หก','เจ็ด','แปด','เก้า');
    b : array[0..9] of string = ('','สิบ','ยี่สิบ','สามสิบ','สี่สิบ','ห้าสิบ','หกสิบ','เจ็ดสิบ','แปดสิบ','เก้าสิบ');
    c : array[0..9] of string = ('','หนึ่งร้อย','สองร้อย','สามร้อย','สี่ร้อย','ห้าร้อย','หกร้อย','เจ็ดร้อย','แปดร้อย','เก้าร้อย');
    z : array[0..9] of string = ('','หนึ่งพัน','สองพัน','สามพัน','สี่พัน','ห้าพัน','หกพัน','เจ็ดพัน','แปดพัน','เก้าพัน');
    e : array[0..9] of string = ('','หนึ่งหมื่น','สองหมื่น','สามหมื่น','สี่หมื่น','ห้าหมื่น','หกหมื่น','เจ็ดหมื่น','แปดหมื่น','เก้าหมื่น');
    f : array[0..9] of string = ('','หนึ่งแสน','สองแสน','สามแสน','สี่แสน','ห้าแสน','หกแสน','เจ็ดแสน','แปดแสน','เก้าแสน');
    g : array[0..9] of string = ('','หนึ่งล้าน','สองล้าน','สามล้าน','สี่ล้าน','ห้าล้าน','หกล้าน','เจ็ดล้าน','แปดล้าน','เก้าล้าน');
begin
  //sumamount := DM.QSumHeadsumamt.value;
  //str := formatfloat('#,###.00',xx);
  sumamount := xx;//ค่าเลขจำนวนเต็ม
  L3 := floattostr(int(sumamount));
  x := (sumamount - int(sumamount)) * 100;
  if Length(floattostr(x)) > 2 then
    begin
      x := strtofloat(copy(floattostr((sumamount - int(sumamount))*1000),1,2));
      x1 := strtofloat(copy(floattostr((sumamount - int(sumamount)) * 1000),3,1));
      if x1 >= 5 then
        L6 := floattostr(x+1)
      else
        L6 := floattostr(x);
    end
  else
    L6 := floattostr(x);

  if L6 = '0' then
    Case Length(L3) of
       1 : begin
             if L3[1] = '0' then
               str := 'ศูนย์'+NetBth
             else
             if L3[1] = '1' then
               str := 'หนึ่ง'+NetBth
             else str := a[strtoint(L3[1])]+NetBth
           end;
       2 : str := b[strtoint(L3[1])]+a[strtoint(L3[2])]+NetBth;
       3 : str := c[strtoint(L3[1])]+b[strtoint(L3[2])]+a[strtoint(L3[3])]+NetBth;
       4 : str := z[strtoint(L3[1])]+c[strtoint(L3[2])]+b[strtoint(L3[3])]+a[strtoint(L3[4])]+NetBth;
       5 : str := e[strtoint(L3[1])]+z[strtoint(L3[2])]+c[strtoint(L3[3])]+b[strtoint(L3[4])]+a[strtoint(L3[5])]+NetBth;
       6 : str := f[strtoint(L3[1])]+e[strtoint(L3[2])]+z[strtoint(L3[3])]+c[strtoint(L3[4])]+b[strtoint(L3[5])]+a[strtoint(L3[6])]+NetBth;
       7 : str := g[strtoint(L3[1])]+f[strtoint(L3[2])]+e[strtoint(L3[3])]+z[strtoint(L3[4])]+c[strtoint(L3[5])]+b[strtoint(L3[6])]+a[strtoint(L3[7])]+NetBth;
       8 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,2))));
             L8 := copy(L3,3,6);
             str := b[strtoint(L7[1])]+a[strtoint(L7[2])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
       9 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,3))));
             L8 := copy(L3,4,7);
             str := c[strtoint(L7[1])]+b[strtoint(L7[2])]+a[strtoint(L7[3])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
      10 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,4))));
             L8 := copy(L3,5,8);
             str := z[strtoint(L7[1])]+c[strtoint(L7[2])]+b[strtoint(L7[3])]+a[strtoint(L7[4])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
      11 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,5))));
             L8 := copy(L3,6,9);
             str := e[strtoint(L7[1])]+z[strtoint(L7[2])]+c[strtoint(L7[3])]+b[strtoint(L7[4])]+a[strtoint(L7[5])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
      12 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,6))));
             L8 := copy(L3,7,10);
             str := f[strtoint(L7[1])]+e[strtoint(L7[2])]+z[strtoint(L7[3])]+c[strtoint(L7[4])]+b[strtoint(L7[5])]+a[strtoint(L7[6])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
      13 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,7))));
             L8 := copy(L3,8,11);
             str := g[strtoint(L7[1])]+f[strtoint(L7[2])]+e[strtoint(L7[3])]+z[strtoint(L7[4])]+c[strtoint(L7[5])]+b[strtoint(L7[6])]+a[strtoint(L7[7])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
    end
  else
    begin
      case Length(L3) of
         1 : begin
               if L3[1] = '0' then
                 str := ''
               else
               if L3[1] = '1' then
                 str := 'หนึ่ง'+Bth
               else str := a[strtoint(L3[1])]+Bth;
             end;
         2 : str := b[strtoint(L3[1])]+a[strtoint(L3[2])]+Bth;
         3 : str := c[strtoint(L3[1])]+b[strtoint(L3[2])]+a[strtoint(L3[3])]+Bth;
         4 : str := z[strtoint(L3[1])]+c[strtoint(L3[2])]+b[strtoint(L3[3])]+a[strtoint(L3[4])]+Bth;
         5 : str := e[strtoint(L3[1])]+z[strtoint(L3[2])]+c[strtoint(L3[3])]+b[strtoint(L3[4])]+a[strtoint(L3[5])]+Bth;
         6 : str := f[strtoint(L3[1])]+e[strtoint(L3[2])]+z[strtoint(L3[3])]+c[strtoint(L3[4])]+b[strtoint(L3[5])]+a[strtoint(L3[6])]+Bth;
         7 : str := g[strtoint(L3[1])]+f[strtoint(L3[2])]+e[strtoint(L3[3])]+z[strtoint(L3[4])]+c[strtoint(L3[5])]+b[strtoint(L3[6])]+a[strtoint(L3[7])]+Bth;
         8 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,2))));
               L8 := copy(L3,3,6);
               str := b[strtoint(L7[1])]+a[strtoint(L7[2])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
         9 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,3))));
               L8 := copy(L3,4,7);
               str := c[strtoint(L7[1])]+b[strtoint(L7[2])]+a[strtoint(L7[3])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
        10 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,4))));
               L8 := copy(L3,5,8);
               str := z[strtoint(L7[1])]+c[strtoint(L7[2])]+b[strtoint(L7[3])]+a[strtoint(L7[4])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
        11 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,5))));
               L8 := copy(L3,6,9);
               str := e[strtoint(L7[1])]+z[strtoint(L7[2])]+c[strtoint(L7[3])]+b[strtoint(L7[4])]+a[strtoint(L7[5])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
        12 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,6))));
               L8 := copy(L3,7,10);
               str := f[strtoint(L7[1])]+e[strtoint(L7[2])]+z[strtoint(L7[3])]+c[strtoint(L7[4])]+b[strtoint(L7[5])]+a[strtoint(L7[6])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
        13 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,7))));
               L8 := copy(L3,8,11);
               str := g[strtoint(L7[1])]+f[strtoint(L7[2])]+e[strtoint(L7[3])]+z[strtoint(L7[4])]+c[strtoint(L7[5])]+b[strtoint(L7[6])]+a[strtoint(L7[7])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
      end;
      case Length(L6) of
         1 : begin
               if L6[1] = '1' then
                 str := str+'หนึ่ง'+fit
               else
                 str := str+a[strtoint(L6[1])]+fit;
             end;
         2 : str := str + b[strtoint(L6[1])]+a[strtoint(L6[2])]+fit;
      end;
    end;
  L9 := '( '+str+' )';
  Result := L9;
  //QRLabel30.Caption := L9;
end;
//Function ที่สร้างขึ้นเพื่อแปลงค่าตัวเลขให้เป็นตัวหนังสือภาษาอังกฤษ

procedure Tdm_prinserver.ppLabel1GetText(Sender: TObject;
  var Text: String);
begin
  Text := BathStrThai(StrToFloat(Text));
end;

procedure Tdm_prinserver.FindPrintThai;
var
  i: integer;
begin
{  for i:=0 to ComponentCount-1 do
  begin
    if Components[i] is TppLabel then
    begin
      if TppLabel(Components[i]).Caption = '99999' then
      begin
        TppLabel(Components[i]).OnGetText := ppLabel1GetText;
      end;
    end;
  end;}
end;

procedure Tdm_prinserver.DataModuleCreate(Sender: TObject);
begin
  FSplit := TStringList.Create;
end;

procedure Tdm_prinserver.DataModuleDestroy(Sender: TObject);
begin
  FSplit.Free;
  if (FOutputStream <> nil) then
    FOutputStream.Free;
end;

procedure Tdm_prinserver.PrintDocOPD(p_doc_type, p_doc_no, p_report, p_printername: string;
  p_preview, p_thaieng, p_design: boolean);
var
  S, SS: string;
  MISC: TMISC;
  PRT: TPRT;
  STR: string;
  SS_VAT: string;
  VAT: double;
  //doc_no: TStringList;
begin

  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_printername) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_printername);
    PRT.PRT := PChar(p_report);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_printername+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;

  ss := 'select fn_vat from fnt_recept_head where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+p_doc_no+''' and fn_doc_type='''+p_doc_type+'''';
  cds_sum.Data := cds_sum.DataRequest(ss);
  VAT := cds_sum.FieldByName('fn_vat').AsFloat;

  {ss := 'select sum(fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+
  FormatFloat('0.00', VAT)+')) as fn_paid_vat_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+p_doc_no+''' and fn_doc_type='''+p_doc_type+'''';
  cds_sum.Data := cds_sum.DataRequest(ss);}

  ss := 'select sum(a.fn_paid_amt) as fn_paid_amt '+
        //'(case when b.fn_vat_extent=''N'' then a.fn_paid_amt when b.fn_vat_extent=''I'' then a.fn_paid_amt '+
        //'when b.fn_vat_extent=''E'' then (a.fn_paid_amt+(a.fn_paid_amt*b.fn_vat/100)) end) as fn_paid_vat_amt '+
        'from fnt_recept_detail a left join fnt_recept_head b on(b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type and b.pb_cmp_cd=a.pb_cmp_cd) '+
        'where b.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+p_doc_no+''' and b.fn_doc_type='''+p_doc_type+''' ';
        //' group by b.fn_vat_extent, a.fn_paid_amt, b.fn_vat ';
  cds_sum.Data := cds_sum.DataRequest(ss);    
  
  if p_thaieng then
  begin
    SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    //SS_VAT := BathStrThai(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
    SS_VAT := '';
  end
  else
  begin
    SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    //SS_VAT := BathStrEng(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
    SS_VAT := '';
  end;
  cds_sum.Close;
  

  {if p_thaieng then
  begin
    ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+p_doc_no+''' and fn_doc_type='''+p_doc_type+'''';
    cds_sum.Data := cds_sum.DataRequest(ss);
    SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    cds_sum.Close;

    S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
      '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1) as ar, h.billaddress, '+
      'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
      SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, a.pb_now, z.pb_dep_des,'''+
      user.pb_user_des+''' as user_name '+
      'from fnt_recept_head a '+
      'left join opm_pt b on(b.op_hn=a.op_hn) '+
      'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) '+
      'left join opt_visit c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
      'left join opt_assign d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
      'left join bcar h on(h.code=a.ar_cd) '+
      'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join emm_employee g on(g.em_cmp_cd=d.pb_cmp_cd and g.em_cd=d.dr_cd) '+
      'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
      'left join emm_employee em on(em.em_cmp_cd=u.pb_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join pbm_depart z on(z.pb_dep_cd=em.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+p_doc_no+''' and a.fn_doc_type='''+p_doc_type+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt+a.fn_servchr_amt-a.fn_disc_amt) as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';

    MISC.App := Application;
    MISC.RemoteServer := dm_master.socket_conn;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end
  else
  begin
    if trim( (user.pb_user_des_e))='' then
    begin
      STR :=  (user.pb_user_des);
    end
    else
    begin
      STR :=  (user.pb_user_des_e);
    end;

    ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+p_doc_no+''' and fn_doc_type='''+p_doc_type+'''';
    cds_sum.Data := cds_sum.DataRequest(ss);
    SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    cds_sum.Close;

    S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
      '(f.em_pfx_des_eng||'' ''||f.em_name_eng||'' ''||f.em_sname_eng) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name2) as ar, h.billaddress, '+
      'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
      SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, a.pb_now, z.pb_dep_des,'''+
      STR+''' as user_name '+
      'from fnt_recept_head a '+
      'left join opm_pt b on(b.op_hn=a.op_hn) '+
      'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) '+
      'left join opt_visit c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
      'left join opt_assign d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
      'left join bcar h on(h.code=a.ar_cd) '+
      'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join emm_employee g on(g.em_cmp_cd=d.pb_cmp_cd and g.em_cd=d.dr_cd) '+
      'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
      'left join emm_employee em on(em.em_cmp_cd=u.pb_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join pbm_depart z on(z.pb_dep_cd=em.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+p_doc_no+''' and a.fn_doc_type='''+p_doc_type+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt+a.fn_servchr_amt-a.fn_disc_amt) as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';

    MISC.App := Application;
    MISC.RemoteServer := dm_master.socket_conn;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end;    }

  if p_thaieng then
  begin
    {ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
    cds_sum.Data := cds_sum.DataRequest(ss);
    SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    cds_sum.Close;}

    S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
      '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1) as ar, h.billaddress, '+
      'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
      SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, a.pb_now, z.pb_dep_des,'''+
      user.pb_user_des+''' as user_name, '''+SS_VAT+''' as CurStr_vat, a.fn_vat, a.fn_vat_extent '+
      'from fnt_recept_head a '+
      'left join opm_pt b on(b.op_hn=a.op_hn) '+
      'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) '+
      'left join opt_visit c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
      'left join opt_assign d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
      'left join bcar h on(h.code=a.ar_cd) '+
      'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join emm_employee g on(g.em_cmp_cd=d.pb_cmp_cd and g.em_cd=d.dr_cd) '+
      'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
      'left join emm_employee em on(em.em_cmp_cd=u.pb_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join pbm_depart z on(z.pb_dep_cd=em.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+p_doc_no+''' and a.fn_doc_type='''+p_doc_type+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, '+
           'a.fn_disc_amt, (a.fn_paid_amt) as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';

    MISC.App := Application;
    MISC.RemoteServer := dm_master.socket_conn;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end
  else
  begin
    if trim( (user.pb_user_des_e))='' then
    begin
      STR :=  (user.pb_user_des);
    end
    else
    begin
      STR :=  (user.pb_user_des_e);
    end;
    
    {ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
    cds_sum.Data := cds_sum.DataRequest(ss);
    SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    cds_sum.Close;}

    S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
      '(f.em_pfx_des_eng||'' ''||f.em_name_eng||'' ''||f.em_sname_eng) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name2) as ar, h.billaddress, '+
      'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
      SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, a.pb_now, z.pb_dep_des,'''+
      STR+''' as user_name , '''+SS_VAT+''' as CurStr_vat, a.fn_vat '+
      'from fnt_recept_head a '+
      'left join opm_pt b on(b.op_hn=a.op_hn) '+
      'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) '+
      'left join opt_visit c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
      'left join opt_assign d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
      'left join bcar h on(h.code=a.ar_cd) '+
      'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join emm_employee g on(g.em_cmp_cd=d.pb_cmp_cd and g.em_cd=d.dr_cd) '+
      'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
      'left join emm_employee em on(em.em_cmp_cd=u.pb_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join pbm_depart z on(z.pb_dep_cd=em.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+p_doc_no+''' and a.fn_doc_type='''+p_doc_type+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, '+
           '(a.fn_paid_amt) as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';

    MISC.App := Application;
    MISC.RemoteServer := dm_master.socket_conn;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end;



  NestPrintServer(MISC, PRT, true, p_design);
end;

procedure Tdm_prinserver.PrintAssign(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S, SS : string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  cds_sum.Close;
  cds_sum.CommandText := 'select date(op_birth) as op_birth, current date as ToDate from OPM_PT where op_hn='+QtdStr(GHN, '');
  cds_sum.Open;
  ss := Ages(cds_sum.FieldByName('op_birth').AsDateTime,cds_sum.FieldByName('ToDate').AsDateTime);
  cds_sum.Close;
  S := 'select '''+ss+''' as Ages, a.* from AssignSlip a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview);
end;

procedure Tdm_prinserver.PrintForms;
var
  pDevice,pDriver,pPort : array [0..255] of Char;
  S : string;
  hDeviceMode : THandle;

  procedure ChangePrinterBin(ToBin: Integer);
  var
    ADevice, ADriver, APort: array [0..255] of Char;
    DeviceHandle: THandle;
    DevMode: PDeviceMode; // A Pointer to a TDeviceMode structure
  begin
    (* First obtain a handle to the TPrinter's DeviceMode structure *)
    Printer.GetPrinter(ADevice, ADriver, APort, DeviceHandle);
    (* If DeviceHandle is still 0, then the driver was not loaded. Set
      the printer index to force the printer driver to load making the
      handle available *)
    if DeviceHandle = 0 then
      begin
        Printer.PrinterIndex := Printer.PrinterIndex;
        Printer.GetPrinter(pDevice, pDriver, pPort, DeviceHandle);
      end;
    (* If DeviceHandle is still 0, then an error has occurred. Otherwise,
      use GlobalLock() to get a pointer to the TDeviceMode structure *)
    if DeviceHandle = 0 then
      Raise Exception.Create('Could Not Initialize TDeviceMode structure')
    else
      DevMode := GlobalLock(DeviceHandle);

    with DevMode^ do
      begin
        dmFields := DM_DEFAULTSOURCE;
        dmDefaultSource := ToBin;
      end;

    if not (DeviceHandle = 0) then
      GlobalUnlock(DeviceHandle);
  end;

  procedure ChangePrinterDuplex(ToMode: Integer);
  var
    ADevice, ADriver, APort: array [0..255] of Char;
    DeviceHandle: THandle;
    DevMode: PDeviceMode; // A Pointer to a TDeviceMode structure
  begin
    (* First obtain a handle to the TPrinter's DeviceMode structure *)
    Printer.GetPrinter(ADevice, ADriver, APort, DeviceHandle);
    (* If DeviceHandle is still 0, then the driver was not loaded. Set
      the printer index to force the printer driver to load making the
      handle available *)
    if DeviceHandle = 0 then
      begin
        Printer.PrinterIndex := Printer.PrinterIndex;
        Printer.GetPrinter(pDevice, pDriver, pPort, DeviceHandle);
      end;
    (* If DeviceHandle is still 0, then an error has occurred. Otherwise,
      use GlobalLock() to get a pointer to the TDeviceMode structure *)
    if DeviceHandle = 0 then
      Raise Exception.Create('Could Not Initialize TDeviceMode structure')
    else
      DevMode := GlobalLock(DeviceHandle);

    with DevMode^ do
      begin
        dmFields := DM_DUPLEX;
        dmDuplex := ToMode;
      end;

    if not (DeviceHandle = 0) then
      GlobalUnlock(DeviceHandle);
  end;
  procedure ChangeOptions(BinNum,DuplexMode : smallint);
  var DeviceHandle: THandle;
  begin
    (* First obtain a handle to the TPrinter's DeviceMode structure *)
    Printer.Refresh;
    Printer.GetPrinter(pDevice, pDriver, pPort, DeviceHandle);
    Printer.Refresh;
    ChangePrinterBin(BinNum);
    Printer.Refresh;
    ChangePrinterDuplex(DuplexMode);
  end;
begin
  ChangeOptions(257, 1);
end;

  {procedure ChangeOptions(BinNum,DuplexMode : smallint);
  begin
    (* First obtain a handle to the TPrinter's DeviceMode structure *)
    Printer.GetPrinter(pDevice, pDriver, pPort, DeviceHandle);
    ChangePrinterBin(BinNum);
    ChangePrinterDuplex(DuplexMode);
  end;}

procedure Tdm_prinserver.PrintSlip(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S, SS, ss1 : string;
  MISC: TMISC;
  PRT: TPRT;
  ss2: string;
begin
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  cds_sum.Close;
  cds_sum.CommandText := 'select date(op_birth) as op_birth, current date as ToDate from OPM_PT where op_hn='+QtdStr(GHN, '');
  cds_sum.Open;
  ss := Ages(cds_sum.FieldByName('op_birth').AsDateTime, cds_sum.FieldByName('ToDate').AsDateTime);
  cds_sum.Close;
  cds_sum.CommandText := 'select a.op_asgn_no, b.FN_PAY_DES from opt_assign a '+
    'left join fnm_pay b on(a.FN_PAY_CD=b.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+CompanyCode+
    ''' and a.op_hn='''+GHN+''' and a.op_vt_date='+
    QtdBDMY_WO_TIME(VisitDate, ' and a.op_vt_no=')+QtdStr(VisitNo, ' order by a.op_asgn_no ');
  cds_sum.Open;
  cds_sum.First;
  ss1 := '';
  ss2 := '';
  try
    while not cds_sum.Eof do
    begin
      if ss1='' then
      begin
        ss1 := cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := cds_sum.FieldByName('FN_PAY_DES').AsString;
      end
      else
      begin
        ss1 := ss1 +', '+ cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := ss2 +', '+ cds_sum.FieldByName('FN_PAY_DES').AsString;
      end;
      cds_sum.Next;
    end;
  finally
    cds_sum.Close;
  end;
  //PrintForms;
  S := 'select '''+ss+''' as Ages, '''+ss1+''' as Assign_No, '''+IntToStr(AssignNo)+''' AssignNoReal, '''+ss2+
    ''' as Pay_des,a.* from AssignSlip1 a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');

  PrintServer(MISC, PRT, p_design, p_preview, true);
end;

procedure Tdm_prinserver.PrintSlip_BMI(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean; BMI: double);
var
  S, SS, ss1 : string;
  REVISIT: string;
  MISC: TMISC;
  PRT: TPRT;
  ss2: string;
  AssessmentTime: string;
  sClonic: string;
  DRName:string;
begin
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  cds_sum.Close;
  cds_sum.CommandText := 'select date(op_birth) as op_birth, current date as ToDate from OPM_PT where op_hn='+QtdStr(GHN, '');
  cds_sum.Open;
  ss := Ages(cds_sum.FieldByName('op_birth').AsDateTime, cds_sum.FieldByName('ToDate').AsDateTime);
  cds_sum.Close;
  cds_sum.CommandText := 'select a.op_asgn_no, b.FN_PAY_DES from opt_assign a '+
    'left join fnm_pay b on(a.FN_PAY_CD=b.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+CompanyCode+
    ''' and a.op_hn='''+GHN+''' and a.op_vt_date='+
    QtdBDMY_WO_TIME(VisitDate, ' and a.op_vt_no=')+QtdStr(VisitNo, ' order by a.op_asgn_no ');
  cds_sum.Open;
  cds_sum.First;
  ss1 := '';
  ss2 := '';
  try
    while not cds_sum.Eof do
    begin
      if ss1='' then
      begin
        ss1 := cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := cds_sum.FieldByName('FN_PAY_DES').AsString;
      end
      else
      begin
        ss1 := ss1 +', '+ cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := ss2 +', '+ cds_sum.FieldByName('FN_PAY_DES').AsString;
      end;
      cds_sum.Next;
    end;
  finally
    cds_sum.Close;
  end;
  //revisit
  cds_sum.CommandText := 'SELECT A.PB_NOW REVISIT FROM OPT_VISIT A '
    +'WHERE A.PB_CMP_CD = '''+CompanyCode+''' '
    +'AND A.OP_HN = '''+GHN+''' '
    +'AND DATE(A.OP_VT_DATE) BETWEEN (DATE('''+FormatDateTime('YYYY-MM-DD',VisitDate)+''') - 3 DAY) AND (DATE('''+FormatDateTime('YYYY-MM-DD',VisitDate)+''') - 1 DAY) '
    +'ORDER BY A.PB_NOW ';
  cds_sum.Open;
  cds_sum.First;
  REVISIT := '';
  try
    while not cds_sum.Eof do
    begin
      if REVISIT='' then
        REVISIT := cds_sum.FieldByName('REVISIT').AsString
      else
        REVISIT := REVISIT +', '+ cds_sum.FieldByName('REVISIT').AsString;

      cds_sum.Next;
    end;
  finally
    cds_sum.Close;
  end;

  // time assessment
CDS_SUM.COMMANDTEXT := 'SELECT TIME(A.PB_NOW) AssessmentTime FROM OPT_VITALSIGN A '+
    'WHERE A.PB_CMP_CD='''+COMPANYCODE+
    ''' AND A.OP_HN='''+GHN+''' AND A.OP_VT_DATE='+
    QTDBDMY_WO_TIME(VISITDATE, ' AND A.OP_VT_NO=')+QTDSTR(VISITNO, ' FETCH FIRST 1 ROW ONLY');
  cds_sum.Open;
  cds_sum.First;
  AssessmentTime := '';
  try
    if not cds_sum.IsEmpty then
      AssessmentTime := cds_sum.FieldByName('AssessmentTime').AsString;
  finally
    cds_sum.Close;
  end;

  //appointment dr
  CDS_SUM.COMMANDTEXT := 'SELECT E.PB_PFX_DES||'' ''||E.EM_NAME||'' ''||E.EM_SNAME DRNAME '
    +'FROM  AMT_HEAD A '
    +'LEFT JOIN EMM_EMPLOYEE E ON A.PB_CMP_CD = E.EM_CMP_CD AND A.AM_TO_DR_CD = E.EM_CD '
    +'WHERE A.PB_CMP_CD='''+COMPANYCODE+''' AND E.EM_TYPE = ''D'' '
    +'AND A.OP_HN= '''+GHN+''' AND DATE(AM_XSTART) = '''+FormatDateTime('YYYY-MM-DD',VisitDate)+''' ';

    cds_sum.Open;
    cds_sum.First;
    DRName := '';
    try
      if not cds_sum.IsEmpty then
        DRName := cds_sum.FieldByName('DRName').AsString;
    finally
      cds_sum.Close;
    end;

  // chonic
  CDS_SUM.COMMANDTEXT := 'SELECT * FROM V_CHONIC_1 '
    +'WHERE PB_CMP_CD = '''+COMPANYCODE+''' AND OP_HN = '''+GHN+''' ORDER BY OP_VT_DATE DESC FETCH FIRST 1 ROWS ONLY ';
  cds_sum.Open;
  cds_sum.First;
  sClonic := '';
  try
    if not cds_sum.IsEmpty then
      sClonic := cds_sum.FieldByName('CHONIC').AsString;
  finally
    cds_sum.Close;
  end;


  //PrintForms;
  S := 'select '''+ss+''' as Ages, '''+ss1+''' as Assign_No, '''+IntToStr(AssignNo)+''' AssignNoReal, '''+DRName+''' DRName,  '
    +''''+ss2+''' as Pay_des, '''+FloatToStr(BMI)+''' as xBMI, '''' as xBSI, '''+REVISIT+''' as Revisit, '
    +''''+AssessmentTime+''' AssessmentTime, '''+sClonic+''' Clonic, '
    +''''' "Chief Complaint", '''' "Early Warning Score", '''' "Sipsis Risk", '
    +''''' "sSepsis_Risk", '
//    +'a.* from AssignSlip4 a where a.pb_cmp_cd='
    +'a.* from AssignSlip5 a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');

  PrintServer(MISC, PRT, p_design, p_preview, true);
end;

//print coupon UC
procedure Tdm_prinserver.PrintCouponUC(Coupon: integer; LHN, PtName, UserName, ToDep: string; VisitDate: TDateTime;
      p_filename: string; p_preview, p_design: boolean);
var
  S1, S2, SS, ss1 : string;
  MISC: TMISC;
  PRT: TPRT;
  ss2: string;
begin
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    PRT.AFile := '';
//    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
//    exit;
  end;

  S1 := 'SELECT ''ส่วนของการเงิน'' TITLE, ''ส่วนของห้องยา'' TITLE2, '
     +'''ต้นขั้วส่วนของการเงิน'' TITLE3, ''ต้นขั้วส่วนของห้องยา'' TITLE4 FROM DUMMY ';


  S2 := 'SELECT '+QtdBDMYDB2(VisitDate, '')+' VDATE, '''+IntToStr(Coupon)+''' COUPONNO, '
    +''''+LHN+''' HN, '''+PtName+''' PTNAME, ''('+UserName+')'' USERNAME, '''+ToDep+''' SENTTODEP '
    +'FROM DUMMY ';

  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S1);
  PRT.command_str2 := PChar(S2);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
//  PrintServer(MISC, PRT, p_design, p_preview, true);
  NestPrintServer(MISC, PRT, false, p_design, true);
end;
//end print coupon


// json to dataset
function Tdm_prinserver.JSONToClientDataSet(url: string; ADataSet: TClientDataSet): boolean;
var
  http: TIdHTTP;
  response: string;
  obj: ISuperObject;
  table: TSuperTableString;
  name: string;
  items: ISuperObject;
  CheckResult: TSuperArray;
  item: Integer;

  SStrm: TMemoryStream;
  j: integer;
  X:  ISuperObject;
  X1: TSuperArray;
  s: string;
begin
  try
    result := false;
    http := TIdHTTP.Create;
    try
      http.Request.ContentType := 'application/json';
      http.Response.Charset := 'utf-8';
      response := http.Get(url);
    finally
      http.Free;
    end;

    if ((response <> 'TimeOut') and (response <> 'Error') and (response <> '')) then
    begin
      with ADataSet Do
      begin
        Close;
        FieldDefs.Clear;
        FieldDefs.Add('Code', ftString, 50);
        FieldDefs.Add('Description', ftString, 200);
        CreateDataSet;
        open;
      end;

      obj := SO(response);
      CheckResult := obj.A['CheckResult'];

      for j := 0 to CheckResult.Length - 1 do
      begin
        ADataSet.Append;
        ADataSet.FieldByName('Code').AsString := CheckResult.O[j].S['Code'];
        ADataSet.FieldByName('Description').AsString := CheckResult.O[j].S['Description'];
        ADataSet.Post;
      end;
      result := true;
    end;
  except

  end;
end;
//end json to dataset


//print BARCODE
procedure Tdm_prinserver.PrintBarcodePT(CompanyCode, GHN, LHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S1, S2, SS, ss1 : string;
  MISC: TMISC;
  PRT: TPRT;
  ss2: string;
begin
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    PRT.AFile := '';
//    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
//    exit;
  end;

  S1 := 'SELECT ''Barcode'' TITLE FROM DUMMY ';


  S2 := 'SELECT c.op_hn_local, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '
     +'a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_TIME, a.OP_ASGN_NO, dp.pb_dep_des, b.op_tel, '
     +'FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 12) AS QRCode '
     +'FROM OPT_ASSIGN A '
     +'LEFT JOIN opm_pt b ON(a.OP_HN=b.op_hn) '
     +'LEFT JOIN opm_pt_local c ON(a.PB_CMP_CD=c.PB_CMP_CD AND a.OP_HN=c.op_hn) '
     +'left join pbm_depart dp on a.pb_dep_cd = dp.pb_dep_cd and dp.pb_dep_cmp_cd=a.pb_cmp_cd '
     +'where a.pb_cmp_cd='
     +QtdStr(CompanyCode, ' and a.op_hn=')
     +QtdStr(GHN, ' and a.op_vt_no=')
     +QtdStr(VisitNo, ' and a.op_vt_date=')
     +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
     +QtdStr(AssignNo, ' and a.op_asgn_date=')
     +QtdBDMY_WO_TIME(AssignDate, '');

  try
    if (DefaultVAR.CHK_SSO_ITEMS <> '') and (DefaultVAR.CHK_SSO_ITEMS_ID13 <> '') then
    begin
      if JSONToClientDataSet(DefaultVAR.CHK_SSO_ITEMS_URL+DefaultVAR.CHK_SSO_ITEMS_ID13, cds_d3) = true then
      begin
        if p_filename = 'reg_assign_barcodePT.rtm' then
          p_filename := 'reg_assign_barcodePT_items.rtm'
        else
          p_filename := 'reg_assign_barcodePT_FT_items.rtm';

        if FileExists(path+F_REPORT_PATH+p_filename) then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
        end
        else
        begin
          PRT.AFile := '';
        end;
      end;
    end;
  except

  end;

  try
    MISC.App := Application;
    MISC.RemoteServer := dm_master.socket_conn;
    MISC.User := user;
    PRT.command_str1 := PChar(S1);
    PRT.command_str2 := PChar(S2);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
    PRT.PRT := PChar('PTBarcode');

  //  PrintServer(MISC, PRT, p_design, p_preview, true);
    NestPrintServer(MISC, PRT, false, p_design, false);
  finally
    cds_d3.Close;
  end;
end;
//end print BARCODE

procedure Tdm_prinserver.PrinteConsent(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S, SS,ss1, ss2 : string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  cds_sum.Close;
  cds_sum.CommandText := 'select date(op_birth) as op_birth, current date  as ToDate from OPM_PT where op_hn='+QtdStr(GHN, '');
  cds_sum.Open;
  ss := Ages(cds_sum.FieldByName('op_birth').AsDateTime,cds_sum.FieldByName('ToDate').AsDateTime);
  cds_sum.Close;
  cds_sum.CommandText := 'select a.op_asgn_no, b.FN_PAY_DES from opt_assign a '+
    'left join fnm_pay b on(a.FN_PAY_CD=b.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+CompanyCode+
    ''' and a.op_hn='''+GHN+''' and a.op_vt_date='+
    QtdBDMY_WO_TIME(VisitDate, ' and a.op_vt_no=')+QtdStr(VisitNo, ' order by a.op_asgn_no ');
  cds_sum.Open;
  cds_sum.First;
  ss1 := '';
  ss2 := '';
  try
    while not cds_sum.Eof do
    begin
      if ss1='' then
      begin
        ss1 := cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := cds_sum.FieldByName('FN_PAY_DES').AsString;
      end
      else
      begin
        ss1 := ss1 +', '+ cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := ss2 +', '+ cds_sum.FieldByName('FN_PAY_DES').AsString;
      end;
      cds_sum.Next;
    end;
  finally
    cds_sum.Close;
  end;

  S := 'select '''+ss+''' as Ages, '''+ss1+''' as Assign_No, '''+IntToStr(AssignNo)+''' AssignNoReal, '''+ss2+
    ''' as Pay_des, a.* from AssignSlip3 a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview, true);
end;

procedure Tdm_prinserver.PrinteConsent_Eng(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S, SS,ss1, ss2 : string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  cds_sum.Close;
  cds_sum.CommandText := 'select date(op_birth) as op_birth, current date  as ToDate from OPM_PT where op_hn='+QtdStr(GHN, '');
  cds_sum.Open;
  ss := AgesEng(cds_sum.FieldByName('op_birth').AsDateTime,cds_sum.FieldByName('ToDate').AsDateTime);
  cds_sum.Close;
  cds_sum.CommandText := 'select a.op_asgn_no, b.FN_PAY_DES from opt_assign a '+
    'left join fnm_pay b on(a.FN_PAY_CD=b.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+CompanyCode+
    ''' and a.op_hn='''+GHN+''' and a.op_vt_date='+
    QtdBDMY_WO_TIME(VisitDate, ' and a.op_vt_no=')+QtdStr(VisitNo, ' order by a.op_asgn_no ');
  cds_sum.Open;
  cds_sum.First;
  ss1 := '';
  ss2 := '';
  try
    while not cds_sum.Eof do
    begin
      if ss1='' then
      begin
        ss1 := cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := cds_sum.FieldByName('FN_PAY_DES').AsString;
      end
      else
      begin
        ss1 := ss1 +', '+ cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := ss2 +', '+ cds_sum.FieldByName('FN_PAY_DES').AsString;
      end;
      cds_sum.Next;
    end;
  finally
    cds_sum.Close;
  end;

  S := 'select '''+ss+''' as Ages, '''+ss1+''' as Assign_No, '''+IntToStr(AssignNo)+''' AssignNoReal, '''+ss2+
    ''' as Pay_des, a.* from PrintConsent_Eng a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview, true);
end;

procedure Tdm_prinserver.PrinteDoctorER(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S : string;
  MISC: TMISC;
  PRT: TPRT;
begin
  //ShowMessage('PrinteDoctorER');
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  S := 'select * from v_jci_doctor_er a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview, true);
end;

procedure Tdm_prinserver.PrinteCliamOPD2(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S : string;
  MISC: TMISC;
  PRT: TPRT;
begin
  //ShowMessage('PrinteCliamOPD');
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  S := 'select * from v_jci_claim_opd2 a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
//    +QtdBDMY_WO_TIME(VisitDate, ' and a.fn_pay_cd = ''ปก'' ');
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview, true);
end;

procedure Tdm_prinserver.PrinteCliamOPD(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S : string;
  MISC: TMISC;
  PRT: TPRT;
begin
  //ShowMessage('PrinteCliamOPD');
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  S := 'select * from v_jci_claim_opd3 a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.fn_pay_cd = ''ปก'' order by a.op_asgn_no desc ');
//    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
//    +QtdStr(AssignNo, ' and a.op_asgn_date=')
//    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview, true);
end;

procedure Tdm_prinserver.PrinteCliamER(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S : string;
  MISC: TMISC;
  PRT: TPRT;
begin
  //ShowMessage('PrinteCliamER');
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  S := 'select * from v_jci_claim_er a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview, true);
end;

procedure Tdm_prinserver.PrinteAiaGroup(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S : string;
  MISC: TMISC;
  PRT: TPRT;
begin
  //ShowMessage('PrinteAiaGroup');

  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;

  S := 'select * from v_jci_aia_grp a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview, true);
end;

procedure Tdm_prinserver.PrinteAiaMonth(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S : string;
  MISC: TMISC;
  PRT: TPRT;
begin
  //ShowMessage('PrinteAiaMonth');
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  S := 'select * from v_jci_aia_month a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview, true);
end;


procedure Tdm_prinserver.PrinteValuationForm(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S, SS,ss1, ss2 : string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  cds_sum.Close;
  cds_sum.CommandText := 'select date(op_birth) as op_birth, current date as ToDate from OPM_PT where op_hn='+QtdStr(GHN, '');
  cds_sum.Open;
  ss := Ages(cds_sum.FieldByName('op_birth').AsDateTime,cds_sum.FieldByName('ToDate').AsDateTime);
  cds_sum.Close;
  cds_sum.CommandText := 'select a.op_asgn_no, b.FN_PAY_DES from opt_assign a '+
    'left join fnm_pay b on(a.FN_PAY_CD=b.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+CompanyCode+
    ''' and a.op_hn='''+GHN+''' and a.op_vt_date='+
    QtdBDMY_WO_TIME(VisitDate, ' and a.op_vt_no=')+QtdStr(VisitNo, ' order by a.op_asgn_no ');
  cds_sum.Open;
  cds_sum.First;
  ss1 := '';
  ss2 := '';
  try
    while not cds_sum.Eof do
    begin
      if ss1='' then
      begin
        ss1 := cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := cds_sum.FieldByName('FN_PAY_DES').AsString;
      end
      else
      begin
        ss1 := ss1 +', '+ cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := ss2 +', '+ cds_sum.FieldByName('FN_PAY_DES').AsString;
      end;
      cds_sum.Next;
    end;
  finally
    cds_sum.Close;
  end;

  S := 'select '''+ss+''' as Ages, '''+ss1+''' as Assign_No, '''+IntToStr(AssignNo)+''' AssignNoReal,'''+ss2+
    ''' as Pay_des, a.* from AssignSlip2 a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview, true);
end;

procedure Tdm_prinserver.PrintEducateForm(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S, SS,ss1, ss2 : string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  cds_sum.Close;
  cds_sum.CommandText := 'select date(op_birth) as op_birth, current date as ToDate from OPM_PT where op_hn='+QtdStr(GHN, '');
  cds_sum.Open;
  ss := Ages(cds_sum.FieldByName('op_birth').AsDateTime,cds_sum.FieldByName('ToDate').AsDateTime);
  cds_sum.Close;
  cds_sum.CommandText := 'select a.op_asgn_no, b.FN_PAY_DES from opt_assign a '+
    'left join fnm_pay b on(a.FN_PAY_CD=b.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+CompanyCode+
    ''' and a.op_hn='''+GHN+''' and a.op_vt_date='+
    QtdBDMY_WO_TIME(VisitDate, ' and a.op_vt_no=')+QtdStr(VisitNo, ' order by a.op_asgn_no ');
  cds_sum.Open;
  cds_sum.First;
  ss1 := '';
  ss2 := '';
  try
    while not cds_sum.Eof do
    begin
      if ss1='' then
      begin
        ss1 := cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := cds_sum.FieldByName('FN_PAY_DES').AsString;
      end
      else
      begin
        ss1 := ss1 +', '+ cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := ss2 +', '+ cds_sum.FieldByName('FN_PAY_DES').AsString;
      end;
      cds_sum.Next;
    end;
  finally
    cds_sum.Close;
  end;

  S := 'select '''+ss+''' as Ages, '''+ss1+''' as Assign_No, '''+IntToStr(AssignNo)+''' AssignNoReal, '''+ss2+
    ''' as Pay_des, a.* from AssignEducate a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview, true);
end;

procedure Tdm_prinserver.PrintOpdCurrentSummaryForm(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime; p_filename: string; p_preview, p_design: boolean);
var
  S, SS,ss1, ss2 : string;
  MISC: TMISC;
  PRT: TPRT;
  BeginDate: TDateTime;
begin
  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_filename) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_filename);
    //PRT.PRT := PChar(p_filename);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_filename+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  cds_sum.Close;
  cds_sum.CommandText := 'select date(op_birth) as op_birth, current date as ToDate from OPM_PT where op_hn='+QtdStr(GHN, '');
  cds_sum.Open;
  ss := Ages(cds_sum.FieldByName('op_birth').AsDateTime,cds_sum.FieldByName('ToDate').AsDateTime);
  cds_sum.Close;
  cds_sum.CommandText := 'select a.op_asgn_no, b.FN_PAY_DES from opt_assign a '+
    'left join fnm_pay b on(a.FN_PAY_CD=b.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+CompanyCode+
    ''' and a.op_hn='''+GHN+''' and a.op_vt_date='+
    QtdBDMY_WO_TIME(VisitDate, ' and a.op_vt_no=')+QtdStr(VisitNo, ' order by a.op_asgn_no ');
  cds_sum.Open;
  cds_sum.First;
  ss1 := '';
  ss2 := '';
  try
    while not cds_sum.Eof do
    begin
      if ss1='' then
      begin
        ss1 := cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := cds_sum.FieldByName('FN_PAY_DES').AsString;
      end
      else
      begin
        ss1 := ss1 +', '+ cds_sum.FieldByName('op_asgn_no').AsString;
        ss2 := ss2 +', '+ cds_sum.FieldByName('FN_PAY_DES').AsString;
      end;
      cds_sum.Next;
    end;
  finally
    cds_sum.Close;
  end;

  S := 'select '''+ss+''' as Ages, '''+ss1+''' as Assign_No, '''+IntToStr(AssignNo)+''' AssignNoReal, '''+ss2+
    ''' as Pay_des, a.* from OpdCurrSumm a where a.pb_cmp_cd='
    +QtdStr(CompanyCode, ' and a.op_hn=')
    +QtdStr(GHN, ' and a.op_vt_no=')
    +QtdStr(VisitNo, ' and a.op_vt_date=')
    +QtdBDMY_WO_TIME(VisitDate, ' and a.op_asgn_no=')
    +QtdStr(AssignNo, ' and a.op_asgn_date=')
    +QtdBDMY_WO_TIME(AssignDate, '');
  BeginDate := IncMonth(VisitDate, -3);
  ss2 := 'select * from table(f_icd10_ipd_summ1('''+CompanyCode+''', '''+ GHN +''')) as a where a.ip_adm_date between '+QtdBDMY_WO_TIME(BeginDate, ' and ')+QtdBDMY_WO_TIME(VisitDate, ' order by a.ip_adm_date desc');
  cds_d7.Close;
  cds_d7.CommandText := ss2;
  cds_d7.Open;

  //ss2 := 'select * from table(f_icd10_opd_summ('''+CompanyCode+''', '''+ GHN +''', date('+QtdBDMY_WO_TIME(BeginDate, '), date(')+QtdBDMY_WO_TIME(VisitDate, '))) as a order by a.op_vt_date desc');
  ss2 := 'select distinct a.icd10_diag_cd, a.pb_icd10_des from table(f_icd10_opd_summ('''+CompanyCode+''', '''+ GHN +''', date('+QtdBDMY_WO_TIME(BeginDate, '), date(')+QtdBDMY_WO_TIME(VisitDate, '))) as a order by a.icd10_diag_cd');
  cds_d3.Close;
  cds_d3.CommandText := ss2;
  cds_d3.Open;

  ss2 := 'select a.* from table(f_lab_opd_summ_jci('''+CompanyCode+''', '''+ GHN +''', date('+QtdBDMY_WO_TIME(BeginDate, '), date(')+QtdBDMY_WO_TIME(VisitDate, '))) a');

//  ss2 := 'select * from table(f_lab_opd_summ_jci('''+CompanyCode+''', '''+ GHN +''', date('+QtdBDMY_WO_TIME(BeginDate, '), date(')+QtdBDMY_WO_TIME(VisitDate, '))) as a order by a.lb_req_date desc');
//  ss2 := 'select * from table(f_lab_opd_summery('''+CompanyCode+''', '''+ GHN +''', date('+QtdBDMY_WO_TIME(BeginDate, '), date(')+QtdBDMY_WO_TIME(VisitDate, '))) as a order by a.lb_req_date desc');

  cds_d4.Close;
  cds_d4.CommandText := ss2;
  cds_d4.Open;

  ss2 := 'select * from table(f_or_opd_summery('''+CompanyCode+''', '''+ GHN +''', date('+QtdBDMY_WO_TIME(BeginDate, '), date(')+QtdBDMY_WO_TIME(VisitDate, '))) as a order by a.OR_REQ_DATE desc');
  cds_d5.Close;
  cds_d5.CommandText := ss2;
  cds_d5.Open;


  ss2 := 'select a.* from table(f_drug_opd_sum_jci('''+CompanyCode+''', '''+ GHN +''', date('+QtdBDMY_WO_TIME(BeginDate, '), date(')+QtdBDMY_WO_TIME(VisitDate, '))) a ') ;
  //ss2 := 'select * from table(f_drug_opd_summery('''+CompanyCode+''', '''+ GHN +''', date('+QtdBDMY_WO_TIME(BeginDate, '), date(')+QtdBDMY_WO_TIME(VisitDate, '))) as a order by a.PH_DOC_DATE desc');
//  ss2 := 'select distinct ph_drug_cd, ph_tradname, ph_dir_des from table(f_drug_opd_summery('''+CompanyCode+''', '''+ GHN +''', date('+QtdBDMY_WO_TIME(BeginDate, '), date(')+QtdBDMY_WO_TIME(VisitDate, '))) as a order by a.PH_DRUG_CD desc');
  //ss2 := 'select distinct ph_drug_cd, ph_tradname, ph_dir_des from table(f_drug_opd_summery('1', '2010022130', date('2014-11-01 00:00:00'), date('2015-02-01 00:00:00'))) as a order by a.PH_DRUG_CD desc'
  cds_d6.Close;
  cds_d6.CommandText := ss2;
  cds_d6.Open;

  if PRT_FROM_KIDNEY_DEP = False then
  begin
    ss2 := 'select * from ipt_visit a where a.IP_CMP_CD='''+CompanyCode+''' and a.OP_HN='''+ GHN +''' '
        +' and ip_adm_date between '''+FormatDateTime('yyyy-mm-dd',frmGetSummaryReport.de_start.Date)+''' and '''+FormatDateTime('yyyy-mm-dd',frmGetSummaryReport.de_end.Date)+''' ';
    cds_d8.Close;
    cds_d8.CommandText := ss2;
    cds_d8.Open;

    ss2 := 'select * from v_is_kidny where pb_cmp_cd='''+CompanyCode+''' and  op_hn='''+ GHN +''' '
        +'and OP_VT_DATE between '''+FormatDateTime('yyyy-mm-dd',frmGetSummaryReport.de_start.Date)+''' and '''+FormatDateTime('yyyy-mm-dd',frmGetSummaryReport.de_end.Date)+''' FETCH FIRST 1 ROWS ONLY ';
    cds_d9.Close;
    cds_d9.CommandText := ss2;
    cds_d9.Open;

    ss2 := 'select * from v_is_stroke where pb_cmp_cd='''+CompanyCode+''' and  op_hn='''+ GHN +''' '
        +'and OP_VT_DATE between '''+FormatDateTime('yyyy-mm-dd',frmGetSummaryReport.de_start.Date)+''' and '''+FormatDateTime('yyyy-mm-dd',frmGetSummaryReport.de_end.Date)+''' FETCH FIRST 1 ROWS ONLY ';
    cds_d10.Close;
    cds_d10.CommandText := ss2;
    cds_d10.Open;

    ss2 := 'select getuser('''+CompanyCode+''', '''+User.pb_user_cd+''') from pbm_cmp where pb_cmp_cd='''+CompanyCode+''' ';
    cds_d11.Close;
    cds_d11.CommandText := ss2;
    cds_d11.Open;

    ss2 := 'select ''วันที่พิมพ์ : '+(DateToStr(PrintDate))+' '' printdate from dummy ';
    cds_d12.Close;
    cds_d12.CommandText := ss2;
    cds_d12.Open;
  end;

  try
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PrintServer(MISC, PRT, p_design, p_preview, true);
  finally
    cds_d2.Close;
    cds_d3.close;
    cds_d4.close;
    cds_d5.close;
    cds_d6.close;
    cds_d8.close;
    PRT_FROM_KIDNEY_DEP := False;
  end;

end;


procedure Tdm_prinserver.PrintDocAR(p_doc_type, p_doc_no, p_report,
  p_printername: string; p_preview, p_thaieng, p_design: boolean);
var
  S, SS : string;
  MISC: TMISC;
  PRT: TPRT;
  FinancePaidAmount: Double;
  //doc_no: TStringList;
begin

  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_printername) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_printername);
    PRT.PRT := PChar(p_report);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_printername+' ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  cds_sum.close;
  cds_sum.CommandText := 'select * from vSum_AMT_AR_Detail where pb_cmp_cd='+
    QtdStr(user.pb_cmp_cd, ' and fn_doc_type=''005'' and fn_doc_no=')+QtdStr(p_doc_no, '');
  cds_sum.Open;
  FinancePaidAmount := cds_sum.FieldByName('fn_paid_amt').AsFloat;
  cds_sum.Close;
  S := BathStrThai(FinancePaidAmount);
  S := '"select a.*, '''+S+''' as amt_des from vfnt_ar_head a where a.pb_cmp_cd='+
    QtdStr(user.pb_cmp_cd, ' and a.fn_doc_type=''005'' and a.fn_doc_no=')+
    QtdStr(p_doc_no, '"');
  s := s+';"select a.* from vfnt_ar_detail a where a.pb_cmp_cd=:pb_cmp_cd '+
    'and a.fn_doc_type=:fn_doc_type and a.fn_doc_no=:fn_doc_no order by a.op_name"';
  {if FileExists(path+F_REPORT_PATH+'SummaryByARSelected.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'SummaryByARSelected.rtm');
    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'SummaryByARSelected.rtm ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;}
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  NestPrintServer(MISC, PRT, true, p_design);
end;

procedure Tdm_prinserver.PrintDocIPD(p_doc_type, p_doc_no, p_report, p_printername: string; p_preview, p_thaieng, p_design: boolean);
var
  S, SS: string;
  MISC: TMISC;
  PRT: TPRT;
  //doc_no: TStringList;
begin

  if p_preview then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path+F_REPORT_PATH+p_printername) then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+p_printername);
    PRT.PRT := PChar(p_report);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+p_printername+' ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;

  ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
        'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+p_doc_no+''' and fn_doc_type='''+p_doc_type+'''';
  cds_sum.Data := cds_sum.DataRequest(ss);
  SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
  cds_sum.Close;

  if p_thaieng then
  begin
    ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
        'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+p_doc_no+''' and fn_doc_type='''+p_doc_type+'''';
    cds_sum.Data := cds_sum.DataRequest(ss);
    SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    cds_sum.Close;

    S :='"select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, d.ip_adm_date, d.ip_adm_time, '+
    'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '+
    '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name1||'' ''||h.code) '+
    'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
    SS+''' as CurStr, '''+
    user.pb_user_des+''' as user_name, '+
    '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||d.ip_att_dr1||'']'') as DR_DES, '+
    'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.pb_now, h.billaddress, '+
    'd.ip_dischr_date, d.ip_dischr_time, a.pb_now, '+
//    '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date '+
    '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date '+
    'from fnt_recept_head a '+
    'left join opm_pt b on(b.op_hn=a.op_hn) '+
    'left join opm_pt_local l on(l.op_hn=a.op_hn) '+
    'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) '+
    'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join bcar h on(h.code=a.ar_cd) '+
    'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) '+
    'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+p_doc_no+''' and a.fn_doc_type='''+p_doc_type+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt+a.fn_disc_amt) as fn_total '+
         'from fnt_recept_detail a '+
         'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
    MISC.App := Application;
    MISC.RemoteServer := dm_master.socket_conn;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end
  else
  begin
    ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
        'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+p_doc_no+''' and fn_doc_type='''+p_doc_type+'''';
    cds_sum.Data := cds_sum.DataRequest(ss);
    SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    cds_sum.Close;

    S :='"select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, d.ip_adm_date, d.ip_adm_time, '+
    'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '+
    '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name2||'' ''||h.code) '+
    'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
    SS+''' as CurStr, '''+
    user.pb_user_des_e+''' as user_name, '+
    '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, '+
    'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.pb_now, h.billaddress, '+
    'd.ip_dischr_date, d.ip_dischr_time, a.pb_now, '+
//    '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date '+
    '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date '+
    'from fnt_recept_head a '+
    'left join opm_pt b on(b.op_hn=a.op_hn) '+
    'left join opm_pt_local l on(l.op_hn=a.op_hn) '+
    'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) '+
    'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join bcar h on(h.code=a.ar_cd) '+
    'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) '+
    'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+p_doc_no+''' and a.fn_doc_type='''+p_doc_type+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt+a.fn_disc_amt) as fn_total '+
         'from fnt_recept_detail a '+
         'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
    MISC.App := Application;
    MISC.RemoteServer := dm_master.socket_conn;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end;
  NestPrintServer(MISC, PRT, true, p_design);
end;

procedure Tdm_prinserver.PrintSticker(HN: string; PrintCount: integer; Design: boolean);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  s1 :=
        'select * from v_Sticker_ppitem where pb_cmp_cd=''' +
        user.pb_cmp_cd + ''' and op_hn=''' + HN + '''';
  PRT.DeviceType := PChar('Screen');
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.command_str1 := PChar(s1);
  PRT.Caption := PChar(Path + F_REPORT_PATH + '');
  if FileExists(Path + F_REPORT_PATH + 'Sticker_ppitem.rtm') then
    PRT.AFile := PChar(Path + F_REPORT_PATH + 'Sticker_ppitem.rtm')
  else
    PRT.AFile := PChar('');
  PRT.Caption := PChar(PRT.AFile);
  //PRT.PRT := PChar('REG01_PRT');
  PRT.DeviceType := PChar('Printer');
  dm_prinserver.PrintServerPPItemized(MISC, PRT, PrintCount,
    Design, false);
end;




end.
