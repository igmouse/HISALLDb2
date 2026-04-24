unit fraOPDReportUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, StdCtrls, cxButtons, commondll, commonkhs,
  MainUnit, ActnList, DB, DBClient, siComp, cxGraphics, cxLookAndFeels,
  ppPrnabl, ppClass, ppCtrls, ppBands, ppCache, ppParameter, ppComm, ppRelatv,
  ppProd, ppReport, ComCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, ppDesignLayer, frmSummaryReport26Unit, frmSummaryReport36unit,
  frmReprintUnit, StrUtils, frmDocumentCancelUnit, cxClasses, FrmDocumentReportUnit, frmTimeFinanceUnit;
{$INCLUDE ..\DEF.PAS}
type
  TfraOPDReport = class(TFrame)
    b_invoice: TcxButton;
    b_doc_type: TcxButton;
    cxButton1: TcxButton;
    al_finopd: TActionList;
    at_total_invoice: TAction;
    al_doc: TAction;
    cxButton2: TcxButton;
    at_doc_invoice: TAction;
    cxButton3: TcxButton;
    at_doc_date: TAction;
    cxButton4: TcxButton;
    at_credircard: TAction;
    cxButton5: TcxButton;
    at_fin_deposit: TAction;
    cds_update: TClientDataSet;
    cxButton6: TcxButton;
    at_uncomplete: TAction;
    cxButton7: TcxButton;
    at_finarrear: TAction;
    cxButton8: TcxButton;
    at_pt: TAction;
    cxButton9: TcxButton;
    at_account_arrear: TAction;
    cxButton10: TcxButton;
    at_fnipdamt: TAction;
    cds_update1: TClientDataSet;
    siLang1: TsiLang;
    cxButton11: TcxButton;
    at_card_deposit: TAction;
    cxButton12: TcxButton;
    at_listdocno: TAction;
    b_ipd_nocontact: TcxButton;
    bFinOPD_IPD: TcxButton;
    atFinOPDIPD: TAction;
    bNHSODetail: TcxButton;
    at_NHSODetail: TAction;
    bCheckBalance: TcxButton;
    bCheckNoPayFin: TcxButton;
    bCheckBalanceByDateFIN: TcxButton;
    bFinSummaryByARcode: TcxButton;
    cds_genno: TClientDataSet;
    bFinSummaryByARcodeSelected: TcxButton;
    at_ipd_account_arrear: TAction;
    bNopayment: TcxButton;
    bSummaryByARcodeSelected: TcxButton;
    sdSave: TSaveDialog;
    ppReport1: TppReport;
    ppParameterList1: TppParameterList;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    cxButton13: TcxButton;
    at_summary: TAction;
    cxButton14: TcxButton;
    at_summery1: TAction;
    bDrugExcept: TcxButton;
    at_drugexcept: TAction;
    bDrugExceptMonth: TcxButton;
    at_DrugExceptMonth: TAction;
    cxButton15: TcxButton;
    at_DrugExceptOrderbyDR: TAction;
    cxButton16: TcxButton;
    at_summary_ipd: TAction;
    cxButton17: TcxButton;
    at_drugexcept_depart: TAction;
    cxButton18: TcxButton;
    at_drugexcept_doctor: TAction;
    cxButton19: TcxButton;
    at_reprint: TAction;
    cxButton20: TcxButton;
    at_summery_ipd_journie: TAction;
    cxButton21: TcxButton;
    bt_Summary_Service_Reports: TcxButton;
    at_summery_ipdreport: TAction;
    b_Summary_Finnace_Reports: TcxButton;
    b_doctorfreeOPD_Reports: TcxButton;
    b_doctorfreeIPD_Reports: TcxButton;
    at_pay_opdreport: TAction;
    at_pay_ipdreport: TAction;
    cxButton22: TcxButton;
    cxButton23: TcxButton;
    at_ipd_finnotclose: TAction;
    cxButton24: TcxButton;
    at_ipd_fin_check_sts: TAction;
    cxButton25: TcxButton;
    cxButton26: TcxButton;
    at_Fin_Ipd_R39: TAction;
    at_Fin_Ipd_R40: TAction;
    at_Fin_Ipd_R41: TAction;
    cxButton27: TcxButton;
    b_42: TcxButton;
    at_Fin_opd_R42: TAction;
    b_documentreport: TcxButton;
    at_documentreport: TAction;
    b_reporttimefinance: TcxButton;
    at_timefinance: TAction;
    procedure cxButton1Click(Sender: TObject);
    procedure at_total_invoiceExecute(Sender: TObject);
    procedure al_docExecute(Sender: TObject);
    procedure at_doc_invoiceExecute(Sender: TObject);
    procedure at_doc_dateExecute(Sender: TObject);
    procedure at_credircardExecute(Sender: TObject);
    procedure at_fin_depositExecute(Sender: TObject);
    procedure at_uncompleteExecute(Sender: TObject);
    procedure at_finarrearExecute(Sender: TObject);
    procedure at_ptExecute(Sender: TObject);
    procedure at_account_arrearExecute(Sender: TObject);
    procedure at_fnipdamtExecute(Sender: TObject);
    procedure at_card_depositExecute(Sender: TObject);
    procedure at_listdocnoExecute(Sender: TObject);
    procedure b_ipd_nocontactClick(Sender: TObject);
    procedure atFinOPDIPDExecute(Sender: TObject);
    procedure at_NHSODetailExecute(Sender: TObject);
    procedure bCheckBalanceClick(Sender: TObject);
    procedure bCheckNoPayFinClick(Sender: TObject);
    procedure bCheckBalanceByDateFINClick(Sender: TObject);
    procedure bFinSummaryByARcodeClick(Sender: TObject);
    procedure at_ipd_account_arrearExecute(Sender: TObject);
    procedure bFinSummaryByARcodeSelectedClick(Sender: TObject);
    procedure bNopaymentClick(Sender: TObject);
    procedure bSummaryByARcodeSelectedClick(Sender: TObject);
    procedure at_summaryExecute(Sender: TObject);
    procedure at_summery1Execute(Sender: TObject);
    procedure at_drugexceptExecute(Sender: TObject);
    procedure at_DrugExceptMonthExecute(Sender: TObject);
    procedure at_DrugExceptOrderbyDRExecute(Sender: TObject);
    procedure at_summary_ipdExecute(Sender: TObject);
    procedure at_drugexcept_departExecute(Sender: TObject);
    procedure at_drugexcept_doctorExecute(Sender: TObject);
    procedure at_reprintExecute(Sender: TObject);
    procedure at_summery_ipd_journieExecute(Sender: TObject);
    procedure cxButton21Click(Sender: TObject);
    procedure bt_Summary_Service_ReportsClick(Sender: TObject);
    procedure b_Summary_Finnace_ReportsClick(Sender: TObject);
    procedure b_doctorfreeOPD_ReportsClick(Sender: TObject);
    procedure b_doctorfreeIPD_ReportsClick(Sender: TObject);
    procedure cxButton22Click(Sender: TObject);
    procedure at_ipd_finnotcloseExecute(Sender: TObject);
    procedure at_ipd_fin_check_stsExecute(Sender: TObject);
    procedure at_Fin_Ipd_R39Execute(Sender: TObject);
    procedure at_Fin_Ipd_R40Execute(Sender: TObject);
    procedure at_Fin_Ipd_R41Execute(Sender: TObject);
    procedure at_Fin_opd_R42Execute(Sender: TObject);
    procedure at_documentreportExecute(Sender: TObject);
    procedure at_timefinanceExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

  end;

implementation

uses frmFINOPDDocUnit, dmPrintUnit, dmMasterUnit,
     frmFINInvoiceUnit, FrmCheckInUnit, DocDateUnit,
     PrtCreditCardUnit, frmDepositReportUnit,
     frmFINCheckUnit, PrtArrearsUnit, PrtManegerUnit,
     PrtFinstatusUnit, frmListDocnoUnit, frmALLFINUnit,
     FraHNSODetailUnit, PrtCheckFinnanceOPDUnit,
  frmFinanceSummaryOPDByAccountingReceivableCodeUnit,
  FinanceSummaryByARcodeSelectedUnit, HISSummaryByARcodeSelectedUnit,
  frmPrtInsertToSpreadBookUnit, frmDrugExceptUnit, frmDrugExceptMonthUnit, frmDoctorExceptUnit,
  FrmSummaryReport30Unit, frmFinanceReport33, frmFinanceReport34, frmFinanceReport35, PrtFinNotClose, PrtFinipdCheckSTS,
  PrtReport39, PrtReport40, PrtReport41;

{$R *.dfm}

procedure TfraOPDReport.bNopaymentClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  FrmArrears := TFrmArrears.Create(self);
  FrmArrears.Caption := 'รายงานที่ปิดแบบไม่มีค่าใช้จ่าย';
  FrmArrears.de_date.Date := now;
  FrmArrears.de_todate.Date := now;
  with FrmArrears do
    try
      if FrmArrears.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy hh:mm:ss', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy hh:mm:ss', de_todate.Date)+ ''' as sts '+
              'from pbm_cmp '+
              'where pb_cmp_cd='''+user.pb_cmp_cd+'''';

        s2 := 'select * from v_fn_nopayment where pb_cmp_cd ='''+user.pb_cmp_cd+''' and OP_ASGN_DATE between '+QtdBDMY_WO_TIME(de_date.Date, ' and ')+QtdBDMY_WO_TIME(de_todate.Date, ' ');
        if FileExists(path+F_REPORT_PATH+'fin_opd_nopayment.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_opd_nopayment.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ไม่พบ Report '+path+F_REPORT_PATH+'fin_opd_nopayment.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmArrears.Free;
    end;
end;

procedure TfraOPDReport.bSummaryByARcodeSelectedClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  cmd_str, str: string;
begin
  frmHISSummaryByARcodeSelected := TfrmHISSummaryByARcodeSelected.create(self);
  try
    with frmHISSummaryByARcodeSelected do
      if ShowModal=id_ok then
      begin
        cmd_str := '"select ''รายงานยอดค่าใช้จ่ายตามรหัส AR'' as title, '+
          '''ตั้งแต่วันที่ '+FormatDateTime('dd/mm/yyyy', de_date.Date)+' ถึงวันที่ '+
          FormatDateTime('dd/mm/yyyy', de_todate.Date)+''' as title_date from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '"');
        cmd_str := cmd_str+';"select * from v_SummaryByARcode where pb_cmp_cd='+
          QtdStr(user.pb_cmp_cd, ' and op_vt_date between ')+
          QtdBDMY_WO_TIME(de_date.Date, ' and ')+
          QtdBDMY_WO_TIME(de_todate.Date, ' and fn_amt>0 order by op_vt_date, ar_code "');
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(cmd_str);
        PRT.caption := PChar(path+F_REPORT_PATH+'SummaryByARcode1.rtm');
        if FileExists(path+F_REPORT_PATH+'SummaryByARcode1.rtm') then
        begin
          PRT.AFile := PCHAR(path+F_REPORT_PATH+'SummaryByARcode1.rtm');
        end
        else
        begin
          PRT.AFile := PCHAR('');
        end;
        PRT.DeviceType := PChar('Screen');
        dm_prinserver.NestPrintServer(MISC, PRT, true,MainFrm.bb_option.Down);
      end;
  finally
    frmHISSummaryByARcodeSelected.Free;
  end;
end;

procedure TfraOPDReport.bt_Summary_Service_ReportsClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  frmSummaryReport26 := TfrmSummaryReport26.Create(self);
  try
    frmSummaryReport26.Caption := '32. Summary Service Reports';
    if frmSummaryReport26.ShowModal=id_ok then
    begin
//      s1 := 'select pb_cmp_des '+
//                  'from pbm_cmp '+
//                  'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
//      if frmSummaryReport26.cb_checkdischange.Checked then
//        s2 := 'select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an')
//      else
//        s2 := 'select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and IP_ADM_DATE between ')
//          +QtdBDMY_WO_TIME(frmSummaryReport26.de_date.Date, ' and ')
//          +QtdBDMY_WO_TIME(frmSummaryReport26.de_dateto.Date, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an');
      if frmSummaryReport26.cb_checkdischange.Checked then
        s1 := '"select distinct IP_CMP_CD, IP_AN, OP_HN, OP_HN_LOCAL, PTNAME, SHOW_STS, IP_DISCHR_STS_CD, IP_ADN_TO_WARD_DES from v_fin_ip_search_rpt2_3 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an"')
      else
        s1 := '"select distinct IP_CMP_CD, IP_AN, OP_HN, OP_HN_LOCAL, PTNAME, SHOW_STS, IP_DISCHR_STS_CD, IP_ADN_TO_WARD_DES from v_fin_ip_search_rpt2_3 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and fn_trn_date between ')
          +QtdBDMY_WO(frmSummaryReport26.de_date.Date, ' and ')
          +QtdBDMY_WO(frmSummaryReport26.de_dateto.Date, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an"');
        //s1 := '"select * from v_fin_ip_search_rpt2_1 a  where a.IP_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.ip_dischr_sts_cd=''"');
//        s1 := s1+';"select a.FN_DOC_DATE, a.FN_DOC_TYPE, a.FN_DOC_NO, b.fn_cd, c.fn_desthi, sum(b.fn_paid_amt) as total '+
//              'from FNT_RECEPT_HEAD a '+
//              'left join fnt_recept_detail b on(a.pb_cmp_cd=b.pb_cmp_cd and a.fn_doc_no=b.fn_doc_no and a.fn_doc_type=b.fn_doc_type) '+
//              'left join fnm_code c on(b.fn_cd=c.fn_cd) '+
//              'where a.ip_an=''2018000065'' and a.fn_doc_type in (''001'', ''002'', ''003'') and a.pb_cmp_cd=''16'' and a.fn_pay_sts='' '+
//              'group by a.FN_DOC_DATE, a.FN_DOC_TYPE, a.FN_DOC_NO, b.fn_cd, c.fn_desthi"';
        s1 := s1+';"select * from v_fin_detail_ipd '+
              'where ip_an=:IP_AN and pb_cmp_cd=:IP_CMP_CD and FN_TRN_DATE between '+
              QtdBDMY_WO(frmSummaryReport26.de_date.Date, ' and ') +
              QtdBDMY_WO(frmSummaryReport26.de_dateto.Date, ' ')+
              'order by '+IfThen(frmSummaryReport26.cxComboBox1.ItemIndex = 0,'FN_TRN_DATE','PB_REQ_NO')+'"';
//              'order by FN_TRN_DATE"';

        //s1 := '"select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an"');
        //s1 := s1 +';"select * from v_detail_summary1 where pb_cmp_cd=:ip_cmp_cd and ip_an=:ip_an order by fn_cd"';
        MISC.App := Application;
        MISC.RemoteServer := cds_update.RemoteServer;
        MISC.User := user;
        PRT.PRT := PChar('');
        PRT.Company := Pchar('กล้วยน้ำไทย');
        PRT.Address := PChar('');
        PRT.DeviceType := 'Screen';
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.caption := PChar(path+F_REPORT_PATH+'fin_summary_detail_k.rtm');
        if FileExists(path+F_REPORT_PATH+'fin_summary_detail_k.rtm') then
        begin
          PRT.AFile := PCHAR(path+F_REPORT_PATH+'fin_summary_detail_k.rtm');
        end
        else
        begin
          PRT.AFile := PCHAR('');
        end;
        PRT.DeviceType := PChar('Screen');
        dm_prinserver.NestPrintServer1(MISC, PRT, true,MainFrm.bb_option.Down);
    end;
  finally
    frmSummaryReport26.free;
  end;
end;


procedure TfraOPDReport.cxButton1Click(Sender: TObject);
var
  cmd_str, str: string;
  MISC: TMISC;
  PRT: TPRT;
  DT:TDateTime;
begin
  FrmCheckIn := TFrmCheckIn.Create(self);
  try
    with FrmCheckIn do
    begin
      DT := now;
      de_start_date.Date := DT;
      de_end_date.Date := DT;
      if FrmCheckIn.ShowModal=id_ok then
      begin
        if cb_checktime.Checked then
        begin
          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd ', de_start_date.Date)+me_starttime.Text+':00.000000'' and '''+
            FormatDateTime('yyyy-mm-dd ', de_end_date.Date)+me_endtime.Text+':00.000000'' ';
          Str := '(''ของวันที่ '+FormatDateTime('yyyy-mm-dd ', de_start_date.Date)+me_starttime.Text+':00 ถึงวันที่ '+
                 FormatDateTime('yyyy-mm-dd ', de_end_date.Date)+me_endtime.Text+':00 '') as pb_invoice_date ';
        end
        else
        begin
          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd 00:00:00.000000', de_start_date.Date)+''' and '''+
            FormatDateTime('yyyy-mm-dd 23:59:59.000000', de_end_date.Date)+''' ';
          Str := '(''ของวันที่ '+FormatDateTime('yyyy-mm-dd 00:00:00', de_start_date.Date)+' ถึงวันที่ '+
                 FormatDateTime('yyyy-mm-dd 00:00:00', de_end_date.Date)+''') as pb_invoice_date ';
        end;

        cmd_str := '"select pb_cmp_des, ''รายงานการตรวจสอบค่าใช้จ่ายของคนไข้'' as pb_invoice, '+
          Str+' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
          '";"select * from prt_finopd_checkin where '+cmd_str+' order by fn_cd"';

        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(cmd_str);
        PRT.caption := PChar(path+F_REPORT_PATH+'OPD_CHECKIN.rtm');
        if FileExists(path+F_REPORT_PATH+'FIN_OPD_CHECKIN.rtm') then
        begin
          PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_OPD_CHECKIN.rtm');
        end
        else
        begin
          PRT.AFile := PCHAR('');
        end;
        PRT.DeviceType := PChar('Screen');
        dm_prinserver.NestPrintServer(MISC, PRT, true,MainFrm.bb_option.Down);
      end;
    end;
  finally
    FrmCheckIn.Free;
  end;
end;

procedure TfraOPDReport.cxButton21Click(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  frmSummaryReport26 := TfrmSummaryReport26.Create(self);
  try
    frmSummaryReport26.Caption := '31. Summary Detail Reports';
    if frmSummaryReport26.ShowModal=id_ok then
    begin
//      s1 := 'select pb_cmp_des '+
//                  'from pbm_cmp '+
//                  'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
//      if frmSummaryReport26.cb_checkdischange.Checked then
//        s2 := 'select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an')
//      else
//        s2 := 'select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and IP_ADM_DATE between ')
//          +QtdBDMY_WO_TIME(frmSummaryReport26.de_date.Date, ' and ')
//          +QtdBDMY_WO_TIME(frmSummaryReport26.de_dateto.Date, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an');
      if frmSummaryReport26.cb_checkdischange.Checked then
        s1 := '"select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an"')
      else
        s1 := '"select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and IP_ADM_DATE between ')
          +QtdBDMY_WO_TIME(frmSummaryReport26.de_date.Date, ' and ')
          +QtdBDMY_WO_TIME(frmSummaryReport26.de_dateto.Date, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an"');
        //s1 := '"select * from v_fin_ip_search_rpt2_1 a  where a.IP_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.ip_dischr_sts_cd=''"');
//        s1 := s1+';"select a.FN_DOC_DATE, a.FN_DOC_TYPE, a.FN_DOC_NO, b.fn_cd, c.fn_desthi, sum(b.fn_paid_amt) as total '+
//              'from FNT_RECEPT_HEAD a '+
//              'left join fnt_recept_detail b on(a.pb_cmp_cd=b.pb_cmp_cd and a.fn_doc_no=b.fn_doc_no and a.fn_doc_type=b.fn_doc_type) '+
//              'left join fnm_code c on(b.fn_cd=c.fn_cd) '+
//              'where a.ip_an=''2018000065'' and a.fn_doc_type in (''001'', ''002'', ''003'') and a.pb_cmp_cd=''16'' and a.fn_pay_sts='' '+
//              'group by a.FN_DOC_DATE, a.FN_DOC_TYPE, a.FN_DOC_NO, b.fn_cd, c.fn_desthi"';
        s1 := s1+';"select * from v_fin_recept_ipd '+
              'where ip_an=:ip_an and pb_cmp_cd=:ip_cmp_cd order by FN_DOC_DATE"';

        //s1 := '"select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an"');
        //s1 := s1 +';"select * from v_detail_summary1 where pb_cmp_cd=:ip_cmp_cd and ip_an=:ip_an order by fn_cd"';
        MISC.App := Application;
        MISC.RemoteServer := cds_update.RemoteServer;
        MISC.User := user;
        PRT.PRT := PChar('');
        PRT.Company := Pchar('กล้วยน้ำไทย');
        PRT.Address := PChar('');
        PRT.DeviceType := 'Screen';
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.caption := PChar(path+F_REPORT_PATH+'fin_summary_k.rtm');
        if FileExists(path+F_REPORT_PATH+'fin_summary_k.rtm') then
        begin
          PRT.AFile := PCHAR(path+F_REPORT_PATH+'fin_summary_k.rtm');
        end
        else
        begin
          PRT.AFile := PCHAR('');
        end;
        PRT.DeviceType := PChar('Screen');
        dm_prinserver.NestPrintServer1(MISC, PRT, true,MainFrm.bb_option.Down);
    end;
  finally
    frmSummaryReport26.free;
  end;
end;

procedure TfraOPDReport.cxButton22Click(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  frmSummaryReport36 := TfrmSummaryReport36.Create(self);
  try
    frmSummaryReport36.Caption := '36. Summary Service Reports เรียงตามใบเบ็ดเตล็ด';
    if frmSummaryReport36.ShowModal=id_ok then
    begin
//      s1 := 'select pb_cmp_des '+
//                  'from pbm_cmp '+
//                  'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
//      if frmSummaryReport36.cb_checkdischange.Checked then
//        s2 := 'select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an')
//      else
//        s2 := 'select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and IP_ADM_DATE between ')
//          +QtdBDMY_WO_TIME(frmSummaryReport36.de_date.Date, ' and ')
//          +QtdBDMY_WO_TIME(frmSummaryReport36.de_dateto.Date, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an');
//      if frmSummaryReport36.cb_checkdischange.Checked then
//        s1 := '"select distinct IP_CMP_CD, IP_AN, OP_HN, OP_HN_LOCAL, PTNAME, SHOW_STS, IP_DISCHR_STS_CD, IP_ADN_TO_WARD_DES from v_fin_ip_search_rpt2_3 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an"')
//      else
//        s1 := '"select distinct IP_CMP_CD, IP_AN, OP_HN, OP_HN_LOCAL, PTNAME, SHOW_STS, IP_DISCHR_STS_CD, IP_ADN_TO_WARD_DES from v_fin_ip_search_rpt2_3 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and fn_trn_date between ')
//          +QtdBDMY_WO(frmSummaryReport36.de_date.Date, ' and ')
//          +QtdBDMY_WO(frmSummaryReport36.de_dateto.Date, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an"');
        s1 :=
        'select '' ตั้งแต่วันที่ '+FormatDateTime('dd/mm/yyyy', frmSummaryReport36.de_date.Date)+' ถึง '+
        FormatDateTime('dd/mm/yyyy', frmSummaryReport36.de_dateto.Date)+ ''' as sts '+
        'from dummy '+
        'where T=''T''';

        s2 := 'select * from v_fin_detail_ipd_sch '
          +'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and fn_trn_date between ')
          +QtdBDMY_WO(frmSummaryReport36.de_date.Date, ' and ')
          +QtdBDMY_WO(frmSummaryReport36.de_dateto.Date, 'order by pb_cmp_cd, pb_req_no ');

//        s1 := s1+';"select * from v_fin_detail_ipd '+
//              'where ip_an=:IP_AN and pb_cmp_cd=:IP_CMP_CD and FN_TRN_DATE between '+
//              QtdBDMY_WO(frmSummaryReport36.de_date.Date, ' and ') +
//              QtdBDMY_WO(frmSummaryReport36.de_dateto.Date, ' ')+
//              'order by PB_REQ_NO, ip_an"';
//              'order by '+IfThen(frmSummaryReport36.cxComboBox1.ItemIndex = 0,'FN_TRN_DATE','PB_REQ_NO')+'"';
//              'order by FN_TRN_DATE"';

        //s1 := '"select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an"');
        //s1 := s1 +';"select * from v_detail_summary1 where pb_cmp_cd=:ip_cmp_cd and ip_an=:ip_an order by fn_cd"';
        MISC.App := Application;
        MISC.RemoteServer := cds_update.RemoteServer;
        MISC.User := user;
        PRT.PRT := PChar('');
        PRT.Company := Pchar('กล้วยน้ำไทย');
        PRT.Address := PChar('');
        PRT.DeviceType := 'Screen';
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := PCHAR(s2);
        PRT.caption := PChar(path+F_REPORT_PATH+'fin_summary_detail_k_miscellaneous.rtm');
        if FileExists(path+F_REPORT_PATH+'fin_summary_detail_k_miscellaneous.rtm') then
        begin
          PRT.AFile := PCHAR(path+F_REPORT_PATH+'fin_summary_detail_k_miscellaneous.rtm');
        end
        else
        begin
          PRT.AFile := PCHAR('');
        end;
        PRT.DeviceType := PChar('Screen');
        dm_prinserver.NestPrintServer1(MISC, PRT, false,MainFrm.bb_option.Down);
    end;
  finally
    frmSummaryReport36.free;
  end;
end;

procedure TfraOPDReport.b_doctorfreeOPD_ReportsClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s: string;
  sType: string;
begin
  FrmFinanceReport341 := TFrmFinanceReport341.Create(self);
  with FrmFinanceReport341 do
    try
      if FrmFinanceReport341.ShowModal=id_ok then
      begin
      sType := '';
      case FrmFinanceReport341.cb_type.ItemIndex of
        0 : sType := '';
        1 : sType := '001';
        2 : sType := '002';
        3 : sType := '003';
      end;

//        s := '"select * from v_fin_haed1 where pb_cmp_cd='
//          +QtdStr(user.pb_cmp_cd, ' and op_vt_date between ')
//          +QtdBDMY_WO(FrmFinanceReport341.de_date.Date, ' and ')
//          +QtdBDMY_WO(FrmFinanceReport341.de_dateto.Date,
//          ' '+IfThen(trim(e_doctor_cd.Text) <> '',' and dr_cd = '''+e_doctor_cd.Text+''' order by fn_pay_des')+' "');   //,op_vt_date, fn_doc_type, fn_doc_no
        s := '"select * from v_fin_haed1 where pb_cmp_cd='
          +QtdStr(user.pb_cmp_cd, ' and op_vt_date between ')
          +QtdBDMY_WO(FrmFinanceReport341.de_date.Date, ' and ')
          +QtdBDMY_WO(FrmFinanceReport341.de_dateto.Date, ' '+
          ''+IfThen(trim(sType) <> '',' and fn_doc_type = '''+sType+''' ')+' '+
          ''+IfThen(trim(e_doctor_cd.Text) <> '',' and em_cd = '''+e_doctor_cd.Text+''' ')+' order by fn_pay_des,op_vt_date, fn_doc_type, fn_doc_no"');

        s := s+';"select * from v_fin_detail a where a.pb_cmp_cd=:pb_cmp_cd '+
          'AND a.fn_doc_no=:fn_doc_no '+
          'AND a.fn_doc_type=:fn_doc_type"';
        MISC.App := Application;
        MISC.RemoteServer := cds_update.RemoteServer;
        MISC.User := user;
        PRT.command_str1 := PChar(S);
        PRT.Company := Pchar('กล้วยน้ำไทย');
        PRT.Address := PChar('');
        PRT.caption := PChar('fin');
        PRT.DeviceType := PChar('Screen');
        PRT.AFile := PChar(path+F_REPORT_PATH+'fin_finance_doctorfree_opd.rtm');
        PRT.PRT := PChar('');
        dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmFinanceReport341.Free;
    end;


  {FrmFinanceReport341 := TFrmFinanceReport341.Create(self);
  try
    FrmFinanceReport341.Caption := '34. รายงานค่าแพทย์ OPD';

    //MISC.RemoteServer := dm_master.socket_conn;

    if FrmFinanceReport341.ShowModal=id_ok then
    begin
      s1 := 'select ''รายงานค่าแพทย์ OPD'' as title, '+
        '''ตั้งแต่วันที่ '+FormatDateTime('dd/mm/yyyy', FrmFinanceReport341.de_date.Date)+' ถึงวันที่ '+
        FormatDateTime('dd/mm/yyyy', FrmFinanceReport341.de_dateto.Date)+''' as title_date from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ');

      s2 := 'select * from v_opddrbenifit where pb_cmp_cd='
        +QtdStr(user.pb_cmp_cd, ' and op_vt_date between ')
        +QtdBDMY_WO(FrmFinanceReport341.de_date.Date, ' and ')
        +QtdBDMY_WO(FrmFinanceReport341.de_dateto.Date, ' ');

      s2 := s2+' and dr <> '''' order by op_vt_date, op_vt_no, op_hn';


      if FileExists(path+F_REPORT_PATH+'fin_finance_doctorfree_opd.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'fin_finance_doctorfree_opd.rtm');
        PRT.PRT := PChar('FIN01_PRT');
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_finance_doctorfree_opd.rtm ไม่เจอ', mtError, [mbOK], 0);
        exit;
      end;
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.caption := PRT.AFile;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := Pchar(s2);
      PRT.DeviceType := 'Screen';
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    FrmFinanceReport341.free;
  end;
  }
end;

procedure TfraOPDReport.b_doctorfreeIPD_ReportsClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s, s2: string;
  sType: string;
begin
  FrmFinanceReport351 := TFrmFinanceReport351.Create(self);
  try
    FrmFinanceReport351.Caption := '35. รายงานค่าแพทย์ IPD';

    MISC.RemoteServer := dm_master.socket_conn;

    if FrmFinanceReport351.ShowModal=id_ok then
    begin
      sType := '';
      case FrmFinanceReport341.cb_type.ItemIndex of
        0 : sType := '';
        1 : sType := '001';
        2 : sType := '002';
        3 : sType := '003';
      end;

        s := '"select * from v_fin_haed1_ipd where pb_cmp_cd='
          +QtdStr(user.pb_cmp_cd, ' and fn_doc_date between ')
          +QtdBDMY_WO(FrmFinanceReport351.de_date.Date, ' and ')
          +QtdBDMY_WO(FrmFinanceReport351.de_dateto.Date, ' '+
          ''+IfThen(trim(sType) <> '',' and fn_doc_type = '''+sType+''' ')+' '+
          ''+IfThen(trim(FrmFinanceReport351.e_doctor_cd.Text) <> '',' and dr_cd = '''+FrmFinanceReport351.e_doctor_cd.Text+''' ')+' order by fn_pay_des,op_vt_date, fn_doc_type, fn_doc_no"');

        s := s+';"select * from v_fin_detail a where a.pb_cmp_cd=:pb_cmp_cd '+
          'AND a.fn_doc_no=:fn_doc_no '+
          'AND a.fn_doc_type=:fn_doc_type"';
        MISC.App := Application;
        MISC.RemoteServer := cds_update.RemoteServer;
        MISC.User := user;
        PRT.command_str1 := PChar(S);
        PRT.Company := Pchar('กล้วยน้ำไทย');
        PRT.Address := PChar('');
        PRT.caption := PChar('fin');
        PRT.DeviceType := PChar('Screen');
        PRT.AFile := PChar(path+F_REPORT_PATH+'fin_finance_doctorfree_ipd.rtm');
        PRT.PRT := PChar('');
        dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, true);
    end;
  finally
    FrmFinanceReport351.free;
  end;












  {FrmFinanceReport351 := TFrmFinanceReport351.Create(self);
  try
    FrmFinanceReport351.Caption := '35. รายงานค่าแพทย์ IPD';

    MISC.RemoteServer := dm_master.socket_conn;

    if FrmFinanceReport351.ShowModal=id_ok then
    begin
      s1 := 'select ''รายงานค่าแพทย์ IPD'' as title, '+
        '''ตั้งแต่วันที่ '+FormatDateTime('dd/mm/yyyy', FrmFinanceReport351.de_date.Date)+' ถึงวันที่ '+
        FormatDateTime('dd/mm/yyyy', FrmFinanceReport351.de_dateto.Date)+''' as title_date from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ');

      s2 := s2+'select * from v_ipddrbenifit where pb_cmp_cd='
        +QtdStr(user.pb_cmp_cd, ' and fn_doc_date between ')
        +QtdBDMY_WO(FrmFinanceReport351.de_date.Date, ' and ')
        +QtdBDMY_WO(FrmFinanceReport351.de_dateto.Date, ' ');

      s2 := s2+' order by op_vt_date, op_vt_no, op_hn';

      if FileExists(path+F_REPORT_PATH+'fin_finance_doctorfree_ipd.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'fin_finance_doctorfree_ipd.rtm');
        PRT.PRT := PChar('FIN01_PRT');
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_finance_doctorfree_ipd.rtm ไม่เจอ', mtError, [mbOK], 0);
        exit;
      end;
      PRT.caption := PRT.AFile;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := Pchar(s2);
      PRT.DeviceType := 'Screen';
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    FrmFinanceReport351.free;
  end; }

end;

procedure TfraOPDReport.at_timefinanceExecute(Sender: TObject);
var
  start_date, end_date: string;
  s: string;
begin
  //
  FrmTimeFinance := TFrmTimeFinance.Create(self);
  try
    if FrmTimeFinance.ShowModal = IDOK then
    begin
      start_date := FormatDateTime('yyyy-mm-dd', FrmTimeFinance.de_start.Date);
      end_date := FormatDateTime('yyyy-mm-dd', FrmTimeFinance.de_stop.Date);
      s := ImageOPDURL.UrlReport+'name=Finance_ipd_recipt&param=pb_cmp_cd%3D'+user.pb_cmp_cd+'%26start_date%3D'+start_date+'%26end_date%3D'+end_date+'&export=pdf';
      OpenWebPage(s);
    end;
  finally
    FrmTimeFinance.Free;
  end;
end;

procedure TfraOPDReport.at_total_invoiceExecute(Sender: TObject);
var
  DT: TDateTime;
  cmd_str, Str, cmd_str1, Doc_type, DOC_DES, cmd: string;
  MISC: TMISC;
  PRT: TPRT;
  Card, Cancel_look: string;
  cancel_no, active_no: integer;
  deposit_all, deposit_1, deposit_2, deposit_3: Double;
  c_deposit_all, c_deposit_1, c_deposit_2, c_deposit_3: Double;
  F_REPORT_FILE{, order}: string;
procedure PRI001003;
begin
  //with frmFINInvoice do
  //begin
    {if trim(e_emp_cd.Text)<>'' then
    begin
      cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
        QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
        Str+' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp, ' ')+
        '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+' order by fn_doc_type "';

      PRT.command_str1 := PCHAR(cmd_str);
      PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
      if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
      begin
        PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
        //PRT.caption := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
      end
      else
      begin
        PRT.AFile := PCHAR('');
        //PRT.caption := PCHAR('');
      end;
    end
    else
    begin
      cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
        Str+' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp, ' ')+
        '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+' order by fn_doc_type "';
      PRT.command_str1 := PCHAR(cmd_str);
      PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
      if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
      begin
        PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
        //PRT.caption := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
      end
      else
      begin
        PRT.AFile := PCHAR('');
        //PRT.caption := PCHAR('');
      end;
    end;
    PRT.DeviceType := PChar('Screen');
    //PRT.Company := PCHAR('กล้วยน้ำไทย');
    //PRT.Address := PCHAR('');
    //PRT.PRT := PCHAR('');
  //end;}
end;

procedure PRI004;
begin
  //with frmFINInvoice do
  //begin
  {
    cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
      QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
      Str+' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp, ' ')+
      '";"select * from rpt_fin_opd_extra_docno where '+cmd_str+Doc_type+' order by fn_doc_type "';

    PRT.command_str1 := PCHAR(cmd_str);
    PRT.caption := PChar(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm');
    if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
    begin
      PRT.AFile := PCHAR(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm');
      //PRT.caption := PCHAR(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm');
    end
    else
    begin
      PRT.AFile := PCHAR('');
      //PRT.caption := PCHAR('');
    end;
    PRT.DeviceType := PChar('Screen');
    //PRT.Company := PCHAR('กล้วยน้ำไทย');
    //PRT.Address := PCHAR('');
    //PRT.PRT := PCHAR('');
  end;}
end;

{begin
  frmFINInvoice := TfrmFINInvoice.Create(self);
  try
    with frmFINInvoice do
    begin
      DT := now;
      de_start_date.Date := DT;
      de_end_date.Date := DT;
      if frmFINInvoice.ShowModal=id_ok then
      begin
        if cb_opdipd.Checked then
        begin
          cmd := '';
        end;
        
        cmd := '';
        
        if cb_opd.Checked then
        begin
          cmd := ' and ip_an='''' and pb_cmp_cd='''+ (user.pb_cmp_cd)+''' ';
        end;

        if cb_ipd.Checked then
        begin
          cmd := ' and ip_an<>'''' and pb_cmp_cd='''+ (user.pb_cmp_cd)+''' ';
        end;

        if cb_001.Checked then
          Doc_type := ' and fn_doc_type=''001'' '
        else
        if cb_002.Checked then
          Doc_type := ' and fn_doc_type=''002'' '
        else
        if cb_003.Checked then
          Doc_type := ' and fn_doc_type=''003'' '
        else
        if cb_004.Checked then
          Doc_type := ' and fn_doc_type=''004'' '
        else  
        if cb_006.Checked then
          Doc_type := ' and fn_doc_type=''006'' ';

        if cb_checktime.Checked then
        begin
          cmd_str := 'select count(*) as cancel_no '+
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts=''CANCEL'' '+
                     ' and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', '  ')+Doc_type;

          cds_update.CommandText := cmd_str;
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);

          cancel_no := cds_update.Fields[0].AsInteger;

          cmd_str := 'select count(*) as active_no '+
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts<>''CANCEL'' '+
                     ' and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', '  ')+Doc_type;

          cds_update.CommandText := cmd_str;
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);

          active_no := cds_update.Fields[0].AsInteger;

          cmd_str := 'select '+QtdStr(cancel_no, ' as cancel_no, ')+QtdStr(active_no, ' as active_no, ')+
                      QtdStr(active_no+cancel_no, ' as total_no, ')+
                     '(case when sum(fn_pay_amt) is null then 0 else sum(fn_pay_amt) end) as fn_pay_amt, '+
                     '(case when sum(fn_pay_net_amt) is null then 0 else sum(fn_pay_net_amt) end) as fn_pay_net_amt, '+
                     '(case when sum(fn_pay_cancel_amt) is null then 0 else sum(fn_pay_cancel_amt) end) as fn_pay_cancel_amt, '+

                     '(case when sum(fn_disc_amt) is null then 0 else sum(fn_disc_amt) end) as fn_disc_amt, '+
                     '(case when sum(fn_disc_net_amt) is null then 0 else sum(fn_disc_net_amt) end) as fn_disc_net_amt, '+
                     '(case when sum(fn_disc_cancel_amt) is null then 0 else sum(fn_disc_cancel_amt) end) as fn_disc_cancel_amt, '+

                     '(case when sum(fn_vat_amt) is null then 0 else sum(fn_vat_amt) end) as fn_vat_amt, '+
                     '(case when sum(fn_vat_net_amt) is null then 0 else sum(fn_vat_net_amt) end) as fn_vat_net_amt, '+
                     '(case when sum(fn_vat_cancel_amt) is null then 0 else sum(fn_vat_cancel_amt) end) as fn_vat_cancel_amt, '+

                     '(case when sum(fn_total_amt) is null then 0 else sum(fn_total_amt) end) as fn_total_amt, '+
                     '(case when sum(fn_total_net_amt) is null then 0 else sum(fn_total_net_amt) end) as fn_total_net_amt, '+
                     '(case when sum(fn_total_cancel_amt) is null then 0 else sum(fn_total_cancel_amt) end) as fn_total_cancel_amt '+

                     'from rpt_fin_opd_docno1 where 1=1 '+cmd+
                     ' and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', '  ')+Doc_type;
                     {
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts=''CANCEL'' '+
                     'and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', '  ')+Doc_type;
                     }
{          cds_update.CommandText := cmd_str;
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);

          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd ', de_start_date.Date)+me_starttime.Text+':00'' and '''+
            FormatDateTime('yyyy-mm-dd ', de_end_date.Date)+me_endtime.Text+':59'' ';
          Str := '(''ของวันที่ '+FormatDateTime('dd/mm/yyyy ', de_start_date.Date)+me_starttime.Text+':00 ถึงวันที่ '+
                 FormatDateTime('dd/mm/yyyy ', de_end_date.Date)+me_endtime.Text+':59 '') as pb_invoice_date ';

        end
        else
        begin
          cmd_str := 'select count(*) as cancel_no '+
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts=''CANCEL'' '+
                     ' and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', '  ')+Doc_type;

          cds_update.CommandText := cmd_str;
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);

          cancel_no := cds_update.Fields[0].AsInteger;

          cmd_str := 'select count(*) as active_no '+
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts<>''CANCEL'' '+
                     ' and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', '  ')+Doc_type;

          cds_update.CommandText := cmd_str;
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);

          active_no := cds_update.Fields[0].AsInteger;
          
          cmd_str := 'select '+QtdStr(cancel_no, ' as cancel_no, ')+QtdStr(active_no, ' as active_no, ')+
                     QtdStr(active_no+cancel_no, ' as total_no, ')+
                     '(case when sum(fn_pay_amt) is null then 0 else sum(fn_pay_amt) end) as fn_pay_amt, '+
                     '(case when sum(fn_pay_net_amt) is null then 0 else sum(fn_pay_net_amt) end) as fn_pay_net_amt, '+
                     '(case when sum(fn_pay_cancel_amt) is null then 0 else sum(fn_pay_cancel_amt) end) as fn_pay_cancel_amt, '+

                     '(case when sum(fn_disc_amt) is null then 0 else sum(fn_disc_amt) end) as fn_disc_amt, '+
                     '(case when sum(fn_disc_net_amt) is null then 0 else sum(fn_disc_net_amt) end) as fn_disc_net_amt, '+
                     '(case when sum(fn_disc_cancel_amt) is null then 0 else sum(fn_disc_cancel_amt) end) as fn_disc_cancel_amt, '+

                     '(case when sum(fn_vat_amt) is null then 0 else sum(fn_vat_amt) end) as fn_vat_amt, '+
                     '(case when sum(fn_vat_net_amt) is null then 0 else sum(fn_vat_net_amt) end) as fn_vat_net_amt, '+
                     '(case when sum(fn_vat_cancel_amt) is null then 0 else sum(fn_vat_cancel_amt) end) as fn_vat_cancel_amt, '+

                     '(case when sum(fn_total_amt) is null then 0 else sum(fn_total_amt) end) as fn_total_amt, '+
                     '(case when sum(fn_total_net_amt) is null then 0 else sum(fn_total_net_amt) end) as fn_total_net_amt, '+
                     '(case when sum(fn_total_cancel_amt) is null then 0 else sum(fn_total_cancel_amt) end) as fn_total_cancel_amt '+

                     'from rpt_fin_opd_docno where 1=1 '+cmd+
                     ' and pb_now between '+QtdBDMY(de_start_date.Date, '00:00:00', ' and ' )+
                     QtdBDMY(de_end_date.Date, '23:59:59', '  ')+Doc_type;
                     {'select count(*) as cancel_no, '+
                     '(case when sum(fn_pay_amt) is null then 0 else sum(fn_pay_amt) end) as paid, '+
                     '(case when sum(fn_paid_vat_amt) is null then 0 else sum(fn_paid_vat_amt) end) as paidvat, '+
                     '(case when sum(fn_disc_vat_amt) is null then 0 else sum(fn_disc_vat_amt) end) as discvat, '+
                     '(case when sum(fn_disc_amt) is null then 0 else sum(fn_disc_amt) end) as disc, '+
                     '(case when sum(fn_total_amt) is null then 0 else sum(fn_total_amt) end) as total, '+
                     '(case when sum(fn_total_vat_amt) is null then 0 else sum(fn_total_vat_amt) end) as totalvat '+
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts=''CANCEL'' '+
                     'and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', '  ')+Doc_type;          }
{          cds_update.CommandText := cmd_str;
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);

          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd 00:00:00', de_start_date.Date)+''' and '''+
            FormatDateTime('yyyy-mm-dd 23:59:59', de_end_date.Date)+''' ';
          Str := '(''ของวันที่ '+FormatDateTime('dd/mm/yyyy 00:00:00', de_start_date.Date)+' ถึงวันที่ '+
                 FormatDateTime('dd/mm/yyyy 23:59:59 ', de_end_date.Date)+''') as pb_invoice_date ';
        end;

        if trim(e_hn.Text)<>'' then
        begin
          cmd_str := cmd_str+' and op_hn='''+e_hn.text+'''';
        end;

        if trim(e_rigth.Text)<>'' then
        begin
          cmd_str := cmd_str+' and fn_pay_cd='''+e_rigth.text+'''';
        end;

        if trim(e_ar_cd.Text)<>'' then
        begin
          cmd_str := cmd_str+' and ar_cd='''+e_ar_cd.text+'''';
        end;

        if trim(e_emp_cd.Text)<>'' then
        begin
          cmd_str := cmd_str+' and pb_user_now='''+e_emp_cd.text+'''';
        end;

        MISC.RemoteServer := dm_master.socket_conn;

        if cb_001.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบเสร็จ/Invoice'' ';
          //Doc_type := ' and fn_doc_type=''001'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('active_no').AsString+' as active_no, '+
              cds_update.FieldByname('total_no').AsString+' as total_no, '+
              cds_update.FieldByname('fn_pay_amt').AsString+' as fn_pay_amt, '+
              cds_update.FieldByname('fn_pay_net_amt').AsString+' as fn_pay_net_amt, '+
              cds_update.FieldByname('fn_pay_cancel_amt').AsString+' as fn_pay_cancel_amt, '+
              
              cds_update.FieldByname('fn_disc_amt').AsString+' as fn_disc_amt, '+
              cds_update.FieldByname('fn_disc_net_amt').AsString+' as fn_disc_net_amt, '+
              cds_update.FieldByname('fn_disc_cancel_amt').AsString+' as fn_disc_cancel_amt, '+

              cds_update.FieldByname('fn_vat_amt').AsString+' as fn_vat_amt, '+
              cds_update.FieldByname('fn_vat_net_amt').AsString+' as fn_vat_net_amt, '+
              cds_update.FieldByname('fn_vat_cancel_amt').AsString+' as fn_vat_cancel_amt, '+

              cds_update.FieldByname('fn_total_amt').AsString+' as fn_total_amt, '+
              cds_update.FieldByname('fn_total_net_amt').AsString+' as fn_total_net_amt, '+
              cds_update.FieldByname('fn_total_cancel_amt').AsString+' as fn_total_cancel_amt '+
              
              'from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+
              cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end
          else
          begin
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('active_no').AsString+' as active_no, '+
              cds_update.FieldByname('total_no').AsString+' as total_no, '+
              cds_update.FieldByname('fn_pay_amt').AsString+' as fn_pay_amt, '+
              cds_update.FieldByname('fn_pay_net_amt').AsString+' as fn_pay_net_amt, '+
              cds_update.FieldByname('fn_pay_cancel_amt').AsString+' as fn_pay_cancel_amt, '+
              
              cds_update.FieldByname('fn_disc_amt').AsString+' as fn_disc_amt, '+
              cds_update.FieldByname('fn_disc_net_amt').AsString+' as fn_disc_net_amt, '+              
              cds_update.FieldByname('fn_disc_cancel_amt').AsString+' as fn_disc_cancel_amt, '+
              
              cds_update.FieldByname('fn_vat_amt').AsString+' as fn_vat_amt, '+
              cds_update.FieldByname('fn_vat_net_amt').AsString+' as fn_vat_net_amt, '+
              cds_update.FieldByname('fn_vat_cancel_amt').AsString+' as fn_vat_cancel_amt, '+

              cds_update.FieldByname('fn_total_amt').AsString+' as fn_total_amt, '+
              cds_update.FieldByname('fn_total_net_amt').AsString+' as fn_total_net_amt, '+
              cds_update.FieldByname('fn_total_cancel_amt').AsString+' as fn_total_cancel_amt '+
              
              'from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+
              cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';
            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end;
          //PRT.DeviceType := PChar('Screen');
        end
        else
        if cb_002.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบแจ้งหนี้'' ';
          Doc_type := ' and fn_doc_type=''002'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('active_no').AsString+' as active_no, '+
              cds_update.FieldByname('total_no').AsString+' as total_no, '+
              cds_update.FieldByname('fn_pay_amt').AsString+' as fn_pay_amt, '+
              cds_update.FieldByname('fn_pay_net_amt').AsString+' as fn_pay_net_amt, '+
              cds_update.FieldByname('fn_pay_cancel_amt').AsString+' as fn_pay_cancel_amt, '+

              cds_update.FieldByname('fn_disc_amt').AsString+' as fn_disc_amt, '+
              cds_update.FieldByname('fn_disc_net_amt').AsString+' as fn_disc_net_amt, '+              
              cds_update.FieldByname('fn_disc_cancel_amt').AsString+' as fn_disc_cancel_amt, '+
              
              cds_update.FieldByname('fn_vat_amt').AsString+' as fn_vat_amt, '+
              cds_update.FieldByname('fn_vat_net_amt').AsString+' as fn_vat_net_amt, '+
              cds_update.FieldByname('fn_vat_cancel_amt').AsString+' as fn_vat_cancel_amt, '+

              cds_update.FieldByname('fn_total_amt').AsString+' as fn_total_amt, '+
              cds_update.FieldByname('fn_total_net_amt').AsString+' as fn_total_net_amt, '+
              cds_update.FieldByname('fn_total_cancel_amt').AsString+' as fn_total_cancel_amt '+

              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end
          else
          begin
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('active_no').AsString+' as active_no, '+
              cds_update.FieldByname('total_no').AsString+' as total_no, '+
              cds_update.FieldByname('fn_pay_amt').AsString+' as fn_pay_amt, '+
              cds_update.FieldByname('fn_pay_net_amt').AsString+' as fn_pay_net_amt, '+
              cds_update.FieldByname('fn_pay_cancel_amt').AsString+' as fn_pay_cancel_amt, '+
              
              cds_update.FieldByname('fn_disc_amt').AsString+' as fn_disc_amt, '+
              cds_update.FieldByname('fn_disc_net_amt').AsString+' as fn_disc_net_amt, '+              
              cds_update.FieldByname('fn_disc_cancel_amt').AsString+' as fn_disc_cancel_amt, '+
              
              cds_update.FieldByname('fn_vat_amt').AsString+' as fn_vat_amt, '+
              cds_update.FieldByname('fn_vat_net_amt').AsString+' as fn_vat_net_amt, '+
              cds_update.FieldByname('fn_vat_cancel_amt').AsString+' as fn_vat_cancel_amt, '+

              cds_update.FieldByname('fn_total_amt').AsString+' as fn_total_amt, '+
              cds_update.FieldByname('fn_total_net_amt').AsString+' as fn_total_net_amt, '+
              cds_update.FieldByname('fn_total_cancel_amt').AsString+' as fn_total_cancel_amt '+

              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';
            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end;
        end  
        else
        if cb_003.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบแจ้งค่าใช้จ่าย'' ';
          Doc_type := ' and fn_doc_type=''003'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('active_no').AsString+' as active_no, '+
              cds_update.FieldByname('total_no').AsString+' as total_no, '+
              cds_update.FieldByname('fn_pay_amt').AsString+' as fn_pay_amt, '+
              cds_update.FieldByname('fn_pay_net_amt').AsString+' as fn_pay_net_amt, '+
              cds_update.FieldByname('fn_pay_cancel_amt').AsString+' as fn_pay_cancel_amt, '+
              
              cds_update.FieldByname('fn_disc_amt').AsString+' as fn_disc_amt, '+
              cds_update.FieldByname('fn_disc_net_amt').AsString+' as fn_disc_net_amt, '+              
              cds_update.FieldByname('fn_disc_cancel_amt').AsString+' as fn_disc_cancel_amt, '+
              
              cds_update.FieldByname('fn_vat_amt').AsString+' as fn_vat_amt, '+
              cds_update.FieldByname('fn_vat_net_amt').AsString+' as fn_vat_net_amt, '+
              cds_update.FieldByname('fn_vat_cancel_amt').AsString+' as fn_vat_cancel_amt, '+

              cds_update.FieldByname('fn_total_amt').AsString+' as fn_total_amt, '+
              cds_update.FieldByname('fn_total_net_amt').AsString+' as fn_total_net_amt, '+
              cds_update.FieldByname('fn_total_cancel_amt').AsString+' as fn_total_cancel_amt '+
              
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no"';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end
          else
          begin
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('active_no').AsString+' as active_no, '+
              cds_update.FieldByname('total_no').AsString+' as total_no, '+
              cds_update.FieldByname('fn_pay_amt').AsString+' as fn_pay_amt, '+
              cds_update.FieldByname('fn_pay_net_amt').AsString+' as fn_pay_net_amt, '+
              cds_update.FieldByname('fn_pay_cancel_amt').AsString+' as fn_pay_cancel_amt, '+
              
              cds_update.FieldByname('fn_disc_amt').AsString+' as fn_disc_amt, '+
              cds_update.FieldByname('fn_disc_net_amt').AsString+' as fn_disc_net_amt, '+
              cds_update.FieldByname('fn_disc_cancel_amt').AsString+' as fn_disc_cancel_amt, '+
              
              cds_update.FieldByname('fn_vat_amt').AsString+' as fn_vat_amt, '+
              cds_update.FieldByname('fn_vat_net_amt').AsString+' as fn_vat_net_amt, '+
              cds_update.FieldByname('fn_vat_cancel_amt').AsString+' as fn_vat_cancel_amt, '+

              cds_update.FieldByname('fn_total_amt').AsString+' as fn_total_amt, '+
              cds_update.FieldByname('fn_total_net_amt').AsString+' as fn_total_net_amt, '+
              cds_update.FieldByname('fn_total_cancel_amt').AsString+' as fn_total_cancel_amt '+
              
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';
            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end;
        end
        else
        if cb_004.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบ Extra'' ';
          Doc_type := ' and fn_doc_type=''004'' ';
          cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('active_no').AsString+' as active_no, '+
              cds_update.FieldByname('total_no').AsString+' as total_no, '+
              cds_update.FieldByname('fn_pay_amt').AsString+' as fn_pay_amt, '+
              cds_update.FieldByname('fn_pay_net_amt').AsString+' as fn_pay_net_amt, '+
              cds_update.FieldByname('fn_pay_cancel_amt').AsString+' as fn_pay_cancel_amt, '+
              
              cds_update.FieldByname('fn_disc_amt').AsString+' as fn_disc_amt, '+
              cds_update.FieldByname('fn_disc_net_amt').AsString+' as fn_disc_net_amt, '+              
              cds_update.FieldByname('fn_disc_cancel_amt').AsString+' as fn_disc_cancel_amt, '+
              
              cds_update.FieldByname('fn_vat_amt').AsString+' as fn_vat_amt, '+
              cds_update.FieldByname('fn_vat_net_amt').AsString+' as fn_vat_net_amt, '+
              cds_update.FieldByname('fn_vat_cancel_amt').AsString+' as fn_vat_cancel_amt, '+

              cds_update.FieldByname('fn_total_amt').AsString+' as fn_total_amt, '+
              cds_update.FieldByname('fn_total_net_amt').AsString+' as fn_total_net_amt, '+
              cds_update.FieldByname('fn_total_cancel_amt').AsString+' as fn_total_cancel_amt '+

              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_extra_docno where '+cmd_str+Doc_type+' and pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '  order by fn_doc_type, fn_doc_no "');//+cmd+' order by fn_doc_type, fn_doc_no "';
          {cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              //cds_update.FieldByname('paidvat').AsString+' as paidvat, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total '+
            ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
            '";"select * from rpt_fin_opd_extra_docno where '+cmd_str+Doc_type+
            ' order by fn_doc_type, fn_doc_no "';}

{          PRT.command_str1 := PCHAR(cmd_str);
          PRT.caption := PChar(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm');
          if FileExists(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm') then
          begin
            PRT.AFile := PCHAR(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm');
          end
          else
          begin
            PRT.AFile := PCHAR('');
          end;
        end
        else
        if cb_006.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบชำระหนี้'' ';
          Doc_type := ' and fn_doc_type=''006'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              cds_update.FieldByname('paidvat').AsString+' as paidvat, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total, '+
              cds_update.FieldByname('discvat').AsString+' as discvat, '+
              cds_update.FieldByname('totalvat').AsString+' as totalvat, '+
              cds_update1.FieldByname('card_no').AsString+' as card_no, '+
              card+' as FN_PAYING '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no"';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_006.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_006.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_006.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end
          else
          begin
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              cds_update.FieldByname('paidvat').AsString+' as paidvat, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total, '+
              cds_update.FieldByname('discvat').AsString+' as discvat, '+
              cds_update.FieldByname('totalvat').AsString+' as totalvat '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';
            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end;
        end;
         //}
{        PRT.DeviceType := PChar('Screen');
        //end;
        MISC.RemoteServer := dm_master.socket_conn;
        dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, true);
      end;
    end;
  finally
    cds_update.Close;
    frmFINInvoice.Free;
  end;
end;}

{begin
  frmFINInvoice := TfrmFINInvoice.Create(self);
  try
    with frmFINInvoice do
    begin
      DT := now;
      de_start_date.Date := DT;
      de_end_date.Date := DT;
      if frmFINInvoice.ShowModal=id_ok then
      begin

        if cb_opdipd.Checked then
        begin
          cmd := '';
        end;

        cmd := '';

        if cb_opd.Checked then
        begin
          cmd := ' and ip_an='''' and pb_cmp_cd='''+ (user.pb_cmp_cd)+''' ';
        end;

        if cb_ipd.Checked then
        begin
          cmd := ' and ip_an<>'''' and pb_cmp_cd='''+ (user.pb_cmp_cd)+''' ';
        end;

        if cb_001.Checked then
          Doc_type := ' and fn_doc_type=''001'' '
        else
        if cb_002.Checked then
          Doc_type := ' and fn_doc_type=''002'' '
        else
        if cb_003.Checked then
          Doc_type := ' and fn_doc_type=''003'' '
        else
        if cb_004.Checked then
          Doc_type := ' and fn_doc_type=''004'' '
        else
        if cb_006.Checked then
          Doc_type := ' and fn_doc_type=''006'' ';

        if trim(e_emp_cd.Text)<>'' then
        begin
          cmd_str := ' and pb_user_now='''+e_emp_cd.text+'''';
        end;

        Str := cmd_str;
        if cb_checktime.Checked then
        begin
          //if trim(e_emp_cd.Text)<>'' then
          //begin
          //  cmd_str := ' and pb_user_now='''+e_emp_cd.text+'''';
          //end;
          cmd_str := 'select count(*) as cancel_no, '+
                     '(case when sum(fn_paid_amt) is null then 0 else sum(fn_paid_amt) end) as paid, '+
                     '(case when sum(fn_disc_amt) is null then 0 else sum(fn_disc_amt) end) as disc, '+
                     '(case when sum(fn_total_amt) is null then 0 else sum(fn_total_amt) end) as total '+
                     //'(case when sum(fn_deposit_amt) is null then 0 else sum(fn_deposit_amt) end) as deposit '+
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts=''CANCEL'' '+
                     'and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', '  ')+Doc_type+cmd_str;
          cds_update.CommandText := cmd_str;
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);

          {cmd_str := 'select count(*) as card_no, sum(FN_PAYING) as FN_PAYING '+
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts<>''CANCEL''  '+
                     'and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', ' ')+' and FN_PAY_NAME<>'''' '+Doc_type+Str;
          cds_update1.CommandText := cmd_str;
          cds_update1.Data := cds_update1.DataRequest(cds_update1.CommandText);}

{          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd ', de_start_date.Date)+me_starttime.Text+':00'' and '''+
            FormatDateTime('yyyy-mm-dd ', de_end_date.Date)+me_endtime.Text+':59'' ';
          Str := '(''ของวันที่ '+FormatDateTime('dd/mm/yyyy ', de_start_date.Date)+me_starttime.Text+':00 ถึงวันที่ '+
                 FormatDateTime('dd/mm/yyyy ', de_end_date.Date)+me_endtime.Text+':59 '') as pb_invoice_date ';
        end
        else
        begin
          cmd_str := 'select count(*) as cancel_no, '+
                     '(case when sum(fn_paid_amt) is null then 0 else sum(fn_paid_amt) end) as paid, '+
                     '(case when sum(fn_disc_amt) is null then 0 else sum(fn_disc_amt) end) as disc, '+
                     '(case when sum(fn_total_amt) is null then 0 else sum(fn_total_amt) end) as total '+
                     //'(case when sum(fn_deposit_amt) is null then 0 else sum(fn_deposit_amt) end) as deposit '+
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts=''CANCEL'' '+
                     'and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', '  ')+Doc_type+cmd_str;
          cds_update.CommandText := cmd_str;
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);

          {cmd_str := 'select count(*) as card_no, sum(FN_PAYING) as FN_PAYING '+
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts<>''CANCEL''  '+
                     'and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', ' ')+' and FN_PAY_NAME<>'''' '+Doc_type+Str;
          cds_update1.CommandText := cmd_str;
          cds_update1.Data := cds_update1.DataRequest(cds_update1.CommandText);}

{          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd 00:00:00', de_start_date.Date)+''' and '''+
            FormatDateTime('yyyy-mm-dd 23:59:59', de_end_date.Date)+''' ';
          Str := '(''ของวันที่ '+FormatDateTime('dd/mm/yyyy 00:00:00', de_start_date.Date)+' ถึงวันที่ '+
                 FormatDateTime('dd/mm/yyyy 23:59:59 ', de_end_date.Date)+''') as pb_invoice_date ';
        end;

        {if cds_update1.FieldByname('FN_PAYING').IsNull then
          Card := '0'
        else
        begin
          card := cds_update1.FieldByname('FN_PAYING').AsString;
        end;}

{        if trim(e_hn.Text)<>'' then
        begin
          cmd_str := cmd_str+' and op_hn='''+e_hn.text+'''';
        end;

        if trim(e_rigth.Text)<>'' then
        begin
          cmd_str := cmd_str+' and fn_pay_cd='''+e_rigth.text+'''';
        end;

        if trim(e_ar_cd.Text)<>'' then
        begin
          cmd_str := cmd_str+' and ar_cd='''+e_ar_cd.text+'''';
        end;

        if trim(e_emp_cd.Text)<>'' then
        begin
          cmd_str := cmd_str+' and pb_user_now='''+e_emp_cd.text+'''';
        end;

        MISC.RemoteServer := dm_master.socket_conn;

        if cb_001.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบเสร็จ/Invoice'' ';
          //Doc_type := ' and fn_doc_type=''001'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total, '+
              //cds_update.FieldByname('deposit').AsString+' as deposit, '+
              //cds_update1.FieldByname('card_no').AsString+' as card_no, '+
              card+' as FN_PAYING '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+
              cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';

            PRT.command_str1 := PCHAR(cmd_str);
            {PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;}
 {           PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end
          else
          begin
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total, '+
              //cds_update.FieldByname('deposit').AsString+' as deposit, '+
              //cds_update1.FieldByname('card_no').AsString+' as card_no, '+
              card+' as FN_PAYING '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+
              cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';
            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end;
          PRT.DeviceType := PChar('Screen');
        end
        else
        if cb_002.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบแจ้งหนี้'' ';
          Doc_type := ' and fn_doc_type=''002'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total, '+
              //cds_update.FieldByname('deposit').AsString+' as deposit, '+
              //cds_update1.FieldByname('card_no').AsString+' as card_no, '+
              card+' as FN_PAYING '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end
          else
          begin
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total, '+
              //cds_update.FieldByname('deposit').AsString+' as deposit, '+
              //cds_update1.FieldByname('card_no').AsString+' as card_no, '+
              card+' as FN_PAYING '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';
            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end;
          PRT.DeviceType := PChar('Screen');
        end
        else
        if cb_003.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบแจ้งค่าใช้จ่าย'' ';
          Doc_type := ' and fn_doc_type=''003'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total, '+
              //cds_update.FieldByname('deposit').AsString+' as deposit, '+
              //cds_update1.FieldByname('card_no').AsString+' as card_no, '+
              card+' as FN_PAYING '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no"';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end
          else
          begin
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total, '+
              //cds_update.FieldByname('deposit').AsString+' as deposit, '+
              //cds_update1.FieldByname('card_no').AsString+' as card_no, '+
              card+' as FN_PAYING '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';
            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end;
          PRT.DeviceType := PChar('Screen');
        end
        else
        if cb_004.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบ Extra'' ';
          Doc_type := ' and fn_doc_type=''004'' ';
          //PRI004;
          //cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
          //  Str+
          //  ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp, ' ')+
          cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total, '+
              //cds_update1.FieldByname('card_no').AsString+' as card_no, '+
              card+' as FN_PAYING '+
            ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
            '";"select * from rpt_fin_opd_extra_docno where '+cmd_str+Doc_type+
            ' order by fn_doc_type, fn_doc_no "';

          PRT.command_str1 := PCHAR(cmd_str);
          PRT.caption := PChar(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm');
          if FileExists(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm') then
          begin
            PRT.AFile := PCHAR(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm');
          end
          else
          begin
            PRT.AFile := PCHAR('');
          end;

          PRT.DeviceType := PChar('Screen');
        end
        else
        if cb_006.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบชำระหนี้'' ';
          Doc_type := ' and fn_doc_type=''006'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total, '+
              //cds_update1.FieldByname('card_no').AsString+' as card_no, '+
              card+' as FN_PAYING '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no"';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_006.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_006.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_006.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end
          else
          begin
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+cds_update.FieldByname('cancel_no').AsString+' as cancel_no, '+
              cds_update.FieldByname('paid').AsString+' as paid, '+
              cds_update.FieldByname('disc').AsString+' as disc, '+
              cds_update.FieldByname('total').AsString+' as total, '+
              cds_update1.FieldByname('card_no').AsString+' as card_no, '+
              card+' as FN_PAYING '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';
            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser_006.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser_006.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser_006.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end;
          PRT.DeviceType := PChar('Screen');
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
      end;
    end;
  finally
    cds_update.Close;
    frmFINInvoice.Free;
  end;
end;}
procedure Report_001_002_003;
begin
  case frmFINInvoice.cbOrder.ItemIndex of
    0: cmd_str := cmd_str+' order by fn_doc_type, fn_doc_no, fn_pay_cd "';
    1: cmd_str := cmd_str+' order by fn_doc_type, op_hn_local, fn_doc_no, fn_pay_cd "';
  end;
  if frmFINInvoice.rb_fn_doc_no.Checked then
  begin
    F_REPORT_FILE := 'FIN_opd_docno.rtm';
  end
  else
  begin
    F_REPORT_FILE := 'FIN_opd_docno_pay_cd.rtm';
  end;

  PRT.command_str1 := PCHAR(cmd_str);
  PRT.caption := PChar(path+F_REPORT_PATH+F_REPORT_FILE);
  if FileExists(path+F_REPORT_PATH+F_REPORT_FILE) then
  begin
    PRT.AFile := PCHAR(path+F_REPORT_PATH+F_REPORT_FILE);
  end
  else
  begin
    PRT.AFile := PCHAR('');
  end;
end;

procedure Report_001_002_003_nouser;
begin
  case frmFINInvoice.cbOrder.ItemIndex of
    0: cmd_str := cmd_str+' order by fn_doc_type, fn_doc_no, fn_pay_cd "';
    1: cmd_str := cmd_str+' order by fn_doc_type, op_hn_local, fn_doc_no, fn_pay_cd "';
  end;
  if frmFINInvoice.rb_fn_doc_no.Checked then
  begin
    //cmd_str := cmd_str+' order by fn_doc_type, fn_doc_no, fn_pay_cd "';
    F_REPORT_FILE := 'FIN_opd_docno_nouser.rtm';
  end
  else
  begin
    //cmd_str := cmd_str+' order by fn_doc_type, fn_pay_cd, fn_doc_no "';
    F_REPORT_FILE := 'FIN_opd_docno_nouser_pay_cd.rtm';
  end;

  PRT.command_str1 := PCHAR(cmd_str);
  PRT.caption := PChar(path+F_REPORT_PATH+F_REPORT_FILE);
  if FileExists(path+F_REPORT_PATH+F_REPORT_FILE) then
  begin
    PRT.AFile := PCHAR(path+F_REPORT_PATH+F_REPORT_FILE);
  end
  else
  begin
    PRT.AFile := PCHAR('');
  end;
end;

begin
  frmFINInvoice := TfrmFINInvoice.Create(self);
  try
    with frmFINInvoice do
    begin
      DT := now;
      de_start_date.Date := DT;
      de_end_date.Date := DT;
      if frmFINInvoice.ShowModal=id_ok then
      begin
        {if frmFINInvoice.cb_009.checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบแจ้งหนี้'' ';
          Doc_type := ' and fn_doc_type=''009'' ';
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select pb_cmp_des, pb_cmp_cd '
              +'from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')
              +'";"select * from rpt_fin_opd_docno1 where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_pay_cd, fn_doc_no "';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end;
          PRT.DeviceType := PChar('Screen');
          MISC.RemoteServer := dm_master.socket_conn;
          dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, true);
            exit;
        end;}
        if frmFINInvoice.cb_deposit.Checked then
        begin
          cds_update.CommandText := 'select sum(a.fn_deposit_amt) '+
            'from FNT_DEPOSIT_D a '+
            'left join FNT_DEPOSIT_H b on (b.pb_cmp_cd=a.pb_cmp_cd and a.FN_DOC_NO=b.fn_doc_no) '+
            'where b.pb_cmp_cd='''+user.pb_cmp_cd+''' and b.fn_doc_date between '''+
            formatdatetime('yyyy-mm-dd', de_start_date.Date)+''' and '''+
            formatdatetime('yyyy-mm-dd', de_end_date.Date)+'''';            
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);
          deposit_all := cds_update.Fields[0].AsFloat;

          cds_update.CommandText := 'select sum(a.fn_deposit_amt) '+
            'from FNT_DEPOSIT_D a '+
            'left join FNT_DEPOSIT_H b on (b.pb_cmp_cd=a.pb_cmp_cd and a.FN_DOC_NO=b.fn_doc_no) '+
            'where b.pb_cmp_cd='''+user.pb_cmp_cd+''' and b.fn_doc_date between '''+
            formatdatetime('yyyy-mm-dd', de_start_date.Date)+''' and '''+
            formatdatetime('yyyy-mm-dd', de_end_date.Date)+''' and a.OP_RETURN_DT is null ';
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);  
          deposit_1 := cds_update.Fields[0].AsFloat;

          cds_update.CommandText := 'select sum(a.fn_deposit_amt) '+
            'from FNT_DEPOSIT_D a '+
            'left join FNT_DEPOSIT_H b on (b.pb_cmp_cd=a.pb_cmp_cd and a.FN_DOC_NO=b.fn_doc_no) '+
            'where b.pb_cmp_cd='''+user.pb_cmp_cd+''' and b.fn_doc_date between '''+
            formatdatetime('yyyy-mm-dd', de_start_date.Date)+''' and '''+
            formatdatetime('yyyy-mm-dd', de_end_date.Date)+''' and not a.OP_RETURN_DT is null ';
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);  
          deposit_2 := cds_update.Fields[0].AsFloat;  

          DOC_DES  := ' ''รายงานการออกใบมัดจำ'' ';
          cmd_str := 'ตั้งแต่วันที่ '+formatdatetime('mm/dd/yyyy', de_start_date.Date)+' ถึง '+
            formatdatetime('mm/dd/yyyy', de_end_date.Date); 
          deposit_3 := deposit_2-deposit_1;
          cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '''+cmd_str+''' as between_datetime, '+
              FormatFloat('0', deposit_all)+' as deposit_all, '+
              FormatFloat('0', deposit_1)+' as deposit_1, '+
              FormatFloat('0', deposit_2)+' as deposit_2, '+
              FormatFloat('0', deposit_3)+' as deposit_3 '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from v_deposit where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_date between '''+
              formatdatetime('yyyy-mm-dd', de_start_date.Date)+''' and '''+
              formatdatetime('yyyy-mm-dd', de_end_date.Date)+''' order by fn_doc_no"';
          PRT.command_str1 := PCHAR(cmd_str);
          PRT.caption := PChar(path+F_REPORT_PATH+'fin_deposit_rpt.rtm');
          if FileExists(path+F_REPORT_PATH+'fin_deposit_rpt.rtm') then
          begin
            PRT.AFile := PCHAR(path+F_REPORT_PATH+'fin_deposit_rpt.rtm');
          end
          else
          begin
            PRT.AFile := PCHAR('');
          end;
          PRT.DeviceType := PChar('Screen');
          MISC.RemoteServer := dm_master.socket_conn;
          dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, true);
          exit;
        end;

        if frmFINInvoice.cb_005.Checked then
        begin
          cds_update.Close;
          cds_update.CommandText := 'select sum(fn_pay_amt) as fn_pay_amt, sum(fn_disc_amt) as fn_disc_amt, sum(fn_paid_amt) as fn_paid_amt from vFnPayAmt where pb_cmp_cd='+
            QtdStr(user.pb_cmp_cd, ' and fn_doc_date between ''')+
            formatdatetime('yyyy-mm-dd', de_start_date.Date)+''' and '''+
            formatdatetime('yyyy-mm-dd', de_end_date.Date)+''' and fn_sts='''' ';
          cds_update.open;
          deposit_1 := cds_update.FieldByName('fn_pay_amt').AsFloat;
          deposit_2 := cds_update.FieldByName('fn_disc_amt').AsFloat;
          deposit_3 := cds_update.FieldByName('fn_paid_amt').AsFloat;
          cds_update.Close;

          cds_update.CommandText := 'select count(*) as fn_count from fnt_ar_head where pb_cmp_cd='+
            QtdStr(user.pb_cmp_cd, ' and fn_doc_date between ''')+
            formatdatetime('yyyy-mm-dd', de_start_date.Date)+''' and '''+
            formatdatetime('yyyy-mm-dd', de_end_date.Date)+''' and fn_sts='''' ';
          cds_update.Open;
          deposit_all := cds_update.FieldByName('fn_count').AsFloat;
          cds_update.Close;

          cds_update.CommandText := 'select count(*) as fn_count from fnt_ar_head where pb_cmp_cd='+
            QtdStr(user.pb_cmp_cd, ' and fn_doc_date between ''')+
            formatdatetime('yyyy-mm-dd', de_start_date.Date)+''' and '''+
            formatdatetime('yyyy-mm-dd', de_end_date.Date)+''' and fn_sts<>'''' ';
          cds_update.Open;
          c_deposit_all := cds_update.FieldByName('fn_count').AsFloat;

          cds_update.Close;
          cds_update.CommandText := 'select  sum(fn_pay_amt) as fn_pay_amt, sum(fn_disc_amt) as fn_disc_amt, sum(fn_paid_amt) as fn_paid_amt from vFnPayAmt where pb_cmp_cd='+
            QtdStr(user.pb_cmp_cd, ' and fn_doc_date between ''')+
            formatdatetime('yyyy-mm-dd', de_start_date.Date)+''' and '''+
            formatdatetime('yyyy-mm-dd', de_end_date.Date)+''' and fn_sts<>'''' ';
          cds_update.open;
          c_deposit_1 := cds_update.FieldByName('fn_pay_amt').AsFloat;
          c_deposit_2 := cds_update.FieldByName('fn_disc_amt').AsFloat;
          c_deposit_3 := cds_update.FieldByName('fn_paid_amt').AsFloat;
          cds_update.Close;

          DOC_DES  := ' ''รายงานการออกใบสรุปรายการแบบเลือก'' ';
          cmd_str := 'ตั้งแต่วันที่ '+formatdatetime('mm/dd/yyyy', de_start_date.Date)+' ถึง '+
            formatdatetime('mm/dd/yyyy', de_end_date.Date);
          //deposit_3 := deposit_2-deposit_1;
          cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '''+
              cmd_str+''' as between_datetime, '+
              FormatFloat('0', deposit_all)+' as deposit_all, '+
              FormatFloat('0', c_deposit_all)+' as c_deposit_all, '+
              FormatFloat('0', deposit_1)+' as deposit_1, '+
              FormatFloat('0', deposit_2)+' as deposit_2, '+
              FormatFloat('0', deposit_3)+' as deposit_3, '+
              FormatFloat('0', c_deposit_1)+' as c_deposit_1, '+
              FormatFloat('0', c_deposit_2)+' as c_deposit_2, '+
              FormatFloat('0', c_deposit_3)+' as c_deposit_3 '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from vFnPaidListAmt where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_date between '''+
              formatdatetime('yyyy-mm-dd', de_start_date.Date)+''' and '''+
              formatdatetime('yyyy-mm-dd', de_end_date.Date)+''' order by fn_doc_no"';
          PRT.command_str1 := PCHAR(cmd_str);
          PRT.caption := PChar(path+F_REPORT_PATH+'fin_opd_docno_ar.rtm');
          if FileExists(path+F_REPORT_PATH+'fin_opd_docno_ar.rtm') then
          begin
            PRT.AFile := PCHAR(path+F_REPORT_PATH+'fin_opd_docno_ar.rtm');
          end
          else
          begin
            PRT.AFile := PCHAR('');
          end;
          PRT.DeviceType := PChar('Screen');
          MISC.RemoteServer := dm_master.socket_conn;
          dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, true);
          exit;
        end;

        if cb_opdipd.Checked then
        begin
          cmd := '';
        end;
        
        cmd := '';
        
        if cb_opd.Checked then
        begin
          cmd := ' and ip_an='''' and pb_cmp_cd='''+ (user.pb_cmp_cd)+''' ';
        end;

        if cb_ipd.Checked then
        begin
          cmd := ' and ip_an<>'''' and pb_cmp_cd='''+ (user.pb_cmp_cd)+''' ';
        end;

        {order := '';
        case cbOrder.ItemIndex of
          0: begin
               order := ' order by fn_doc_no';
             end;
          1: begin
               order := ' order by op_hn_local';
             end;
        end;}

        //if cb_disable_cancel.Checked then
          //Doc_type := ' '

        if cb_001.Checked then
          Doc_type := ' and fn_doc_type=''001'' '
        else
        if cb_002.Checked then
          Doc_type := ' and fn_doc_type=''002'' '
        else
        if cb_003.Checked then
          Doc_type := ' and fn_doc_type=''003'' '
        else
        if cb_004.Checked then
          Doc_type := ' and fn_doc_type=''004'' '
        else
        if cb_005.Checked then
          Doc_type := ' and fn_doc_type=''005'' '
        else
        if cb_006.Checked then
          Doc_type := ' and fn_doc_type=''006'' '
        else
        if cb_009.Checked then
          Doc_type := ' and fn_doc_type=''009'' ';

        if cb_disable_cancel.Checked then
          Cancel_look := '1'
        else
          Cancel_look := '0';

        if cb_checktime.Checked then
        begin
          cmd_str := 'select count(*) as cancel_no, '+
                     '(case when sum(fn_paid_amt) is null then 0 else sum(fn_paid_amt) end) as paid, '+
                     '(case when sum(fn_disc_amt) is null then 0 else sum(fn_disc_amt) end) as disc, '+
                     '(case when sum(fn_total_amt) is null then 0 else sum(fn_total_amt) end) as total '+
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts=''CANCEL'' '+
                     'and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', '  ')+Doc_type;
          cds_update.CommandText := cmd_str;
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);
          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd ', de_start_date.Date)+me_starttime.Text+':00'' and '''+
            FormatDateTime('yyyy-mm-dd ', de_end_date.Date)+me_endtime.Text+':59'' ';
          Str := '(''ของวันที่ '+FormatDateTime('dd/mm/yyyy ', de_start_date.Date)+me_starttime.Text+':00 ถึงวันที่ '+
                 FormatDateTime('dd/mm/yyyy ', de_end_date.Date)+me_endtime.Text+':59 '') as pb_invoice_date ';
        end
        else
        begin
          cmd_str := 'select count(*) as cancel_no, '+
                     '(case when sum(fn_paid_amt) is null then 0 else sum(fn_paid_amt) end) as paid, '+
                     '(case when sum(fn_disc_amt) is null then 0 else sum(fn_disc_amt) end) as disc, '+
                     '(case when sum(fn_total_amt) is null then 0 else sum(fn_total_amt) end) as total '+
                     'from rpt_fin_opd_docno where 1=1 '+cmd+' and fn_pay_sts=''CANCEL'' '+
                     'and pb_now between '+QtdBDMY(de_start_date.Date, me_starttime.Text+':00', ' and ' )+
                     QtdBDMY(de_end_date.Date, me_endtime.Text+':59', '  ')+Doc_type;
          cds_update.CommandText := cmd_str;
          cds_update.Data := cds_update.DataRequest(cds_update.CommandText);
          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd 00:00:00', de_start_date.Date)+''' and '''+
            FormatDateTime('yyyy-mm-dd 23:59:59', de_end_date.Date)+''' ';
          Str := '(''ของวันที่ '+FormatDateTime('dd/mm/yyyy 00:00:00', de_start_date.Date)+' ถึงวันที่ '+
                 FormatDateTime('dd/mm/yyyy 23:59:59 ', de_end_date.Date)+''') as pb_invoice_date ';
        end;

        if cb_disable_cancel.Checked then
        begin
          cmd_str := cmd_str+' and fn_pay_sts<>''CANCEL'' ';
        end;

        if trim(e_hn.Text)<>'' then
        begin
          cmd_str := cmd_str+' and op_hn='''+e_hn.text+'''';
        end;

        if trim(e_rigth.Text)<>'' then
        begin
          cmd_str := cmd_str+' and fn_pay_cd='''+e_rigth.text+'''';
        end;

        if trim(e_ar_cd.Text)<>'' then
        begin
          cmd_str := cmd_str+' and ar_cd='''+e_ar_cd.text+'''';
        end;

        if trim(e_emp_cd.Text)<>'' then
        begin
          cmd_str := cmd_str+' and pb_user_now='''+e_emp_cd.text+'''';
        end;

        MISC.RemoteServer := dm_master.socket_conn;

        if cb_001.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบเสร็จ/Invoice'' ';
          Doc_type := ' and fn_doc_type=''001'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('cancel_no').AsString)+' as cancel_no, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('paid').AsString)+' as paid, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('disc').AsString)+' as disc, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('total').AsString)+' as total, '
              +''+Cancel_look +' as Cancel_look '
              +' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              //'";"select * from rpt_fin_opd_docno where '+
              '";"select * from rpt_fin_opd_docno3 where '+
              cmd_str+Doc_type+cmd;//+order;
            {if frmFINInvoice.rb_fn_doc_no.Checked then
            begin
              cmd_str := cmd_str+' order by fn_doc_type, fn_doc_no, fn_pay_cd "';
              F_REPORT_FILE := 'FIN_opd_docno.rtm';
            end
            else
            begin
              cmd_str := cmd_str+' order by fn_pay_cd, fn_doc_type, fn_doc_no "';
              F_REPORT_FILE := 'FIN_opd_docno_pay_cd.rtm';
            end;

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+F_REPORT_FILE);
            if FileExists(path+F_REPORT_PATH+F_REPORT_FILE) then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+F_REPORT_FILE);
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;}
            Report_001_002_003;
          end
          else
          begin
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('cancel_no').AsString)+' as cancel_no, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('paid').AsString)+' as paid, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('disc').AsString)+' as disc, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('total').AsString)+' as total, '
              +''+Cancel_look +' as Cancel_look '
              +' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              //'";"select * from rpt_fin_opd_docno1 where '+
              '";"select * from rpt_fin_opd_docno4 where '+
              cmd_str+Doc_type+cmd;//+order;
            {if frmFINInvoice.rb_fn_doc_no.Checked then
              cmd_str := cmd_str+' order by fn_doc_type, fn_doc_no, fn_pay_cd "'
            else
              cmd_str := cmd_str+' order by fn_pay_cd, fn_doc_type, fn_doc_no "';
            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;}
            Report_001_002_003_nouser;
          end;
          //PRT.DeviceType := PChar('Screen');
        end
        else
        if cb_002.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบแจ้งหนี้'' ';
          Doc_type := ' and fn_doc_type=''002'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('cancel_no').AsString)+' as cancel_no, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('paid').AsString)+' as paid, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('disc').AsString)+' as disc, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('total').AsString)+' as total, '
              +''+Cancel_look +' as Cancel_look '
              +' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno4 where '+cmd_str+Doc_type+cmd;//+order;//+' order by fn_doc_type, fn_doc_no, fn_pay_cd "';
            {if frmFINInvoice.rb_fn_doc_no.Checked then
              cmd_str := cmd_str+' order by fn_doc_type, fn_doc_no, fn_pay_cd "'
            else
              cmd_str := cmd_str+' order by fn_doc_type, fn_pay_cd, fn_doc_no "';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;}
            Report_001_002_003;
          end
          else
          begin
            //cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
            //  QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
            //  Str+
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('cancel_no').AsString)+' as cancel_no, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('paid').AsString)+' as paid, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('disc').AsString)+' as disc, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('total').AsString)+' as total, '
              +''+Cancel_look +' as Cancel_look '
              +' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno4 where '+cmd_str+Doc_type+cmd;//+order;//+' order by fn_doc_type, fn_doc_no, fn_pay_cd "';
            {
            if frmFINInvoice.rb_fn_doc_no.Checked then

              cmd_str := cmd_str+' order by fn_doc_type, fn_doc_no, fn_pay_cd "'
            else
              cmd_str := cmd_str+' order by fn_doc_type, fn_pay_cd, fn_doc_no "';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;}
            Report_001_002_003_nouser;
          end;
        end
        else
        if cb_003.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบแจ้งค่าใช้จ่าย'' ';
          
          Doc_type := ' and fn_doc_type=''003'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('cancel_no').AsString)+' as cancel_no, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('paid').AsString)+' as paid, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('disc').AsString)+' as disc, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('total').AsString)+' as total, '
              +''+Cancel_look +' as Cancel_look '
              +' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno4 where '+cmd_str+Doc_type+cmd;//+order;//+' order by fn_doc_type, fn_doc_no, fn_pay_cd "';
            {if frmFINInvoice.rb_fn_doc_no.Checked then
              cmd_str := cmd_str+' order by fn_doc_type, fn_doc_no, fn_pay_cd "'
            else
              cmd_str := cmd_str+' order by fn_doc_type, fn_pay_cd, fn_doc_no "';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;}
            Report_001_002_003;
          end
          else
          begin
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('cancel_no').AsString)+' as cancel_no, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('paid').AsString)+' as paid, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('disc').AsString)+' as disc, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('total').AsString)+' as total, '
              +''+Cancel_look +' as Cancel_look '
              +' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno4 where '+cmd_str+Doc_type+cmd;//+order;//+' order by fn_doc_type, fn_doc_no, fn_pay_cd "';
            {if frmFINInvoice.rb_fn_doc_no.Checked then
              cmd_str := cmd_str+' order by fn_doc_type, fn_doc_no, fn_pay_cd "'
            else
              cmd_str := cmd_str+' order by fn_doc_type, fn_pay_cd, fn_doc_no "';
            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;}
            Report_001_002_003_nouser;
          end;
        end
        else
        if cb_004.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบ Extra'' ';
          Doc_type := ' and fn_doc_type=''004'' ';
          //PRI004;
          //cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
          //  Str+
          //  ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp, ' ')+
          cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('cancel_no').AsString)+' as cancel_no, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('paid').AsString)+' as paid, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('disc').AsString)+' as disc, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('total').AsString)+' as total, '
              +''+Cancel_look +' as Cancel_look '
              +' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
            '";"select * from rpt_fin_opd_extra_docno1 where '+cmd_str+Doc_type+' and pb_cmp_cd='''+user.pb_cmp_cd+
            ''' order by fn_doc_type, fn_doc_no "';

          PRT.command_str1 := PCHAR(cmd_str);
          PRT.caption := PChar(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm');
          if FileExists(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm') then
          begin
            PRT.AFile := PCHAR(path+F_REPORT_PATH+'fin_opd_extra_docno_nouser.rtm');
          end
          else
          begin
            PRT.AFile := PCHAR('');
          end;
        end
        else
        if cb_006.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบชำระหนี้'' ';
          Doc_type := ' and fn_doc_type=''006'' ';
          //PRI001003;
          if trim(e_emp_cd.Text)<>'' then
          begin
            cmd_str := '"select '+QtdStr(e_emp_cd.Text, '')+' as user_code, '+
              QtdStr(e_emp_des.Text, '')+' as user_name, pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('cancel_no').AsString)+' as cancel_no, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('paid').AsString)+' as paid, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('disc').AsString)+' as disc, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('total').AsString)+' as total, '
              +''+cds_update1.FieldByname('card_no').AsString+' as card_no, '+
              card+' as FN_PAYING, '+
              Cancel_look +' as Cancel_look '+
              ' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no"';

            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_006.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_006.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_006.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end
          else
          begin
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('cancel_no').AsString)+' as cancel_no, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('paid').AsString)+' as paid, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('disc').AsString)+' as disc, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('total').AsString)+' as total, '
              +''+Cancel_look +' as Cancel_look '
              +' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
              '";"select * from rpt_fin_opd_docno where '+cmd_str+Doc_type+cmd+' order by fn_doc_type, fn_doc_no "';
            PRT.command_str1 := PCHAR(cmd_str);
            PRT.caption := PChar(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            if FileExists(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm') then
            begin
              PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_opd_docno_nouser.rtm');
            end
            else
            begin
              PRT.AFile := PCHAR('');
            end;
          end;
        end
        else
        if cb_009.Checked then
        begin
          DOC_DES  := ' ''รายงานการออกใบแจ้งหนี้พิเศษ'' ';
          Doc_type := ' and fn_doc_type=''009'' ';
          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd ', de_start_date.Date)+me_starttime.Text+':00'' and '''+
            FormatDateTime('yyyy-mm-dd ', de_end_date.Date)+me_endtime.Text+':59'' ';
            cmd_str := '"select pb_cmp_des, '+DOC_DES+' as pb_invoice, '+
              Str+
              ', '+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('cancel_no').AsString)+' as cancel_no, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('paid').AsString)+' as paid, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('disc').AsString)+' as disc, '
              +''+IfThen(cb_disable_cancel.Checked, '0', cds_update.FieldByname('total').AsString)+' as total, '
              +''+Cancel_look +' as Cancel_look '
              +' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
            '";"select * from rpt_fin_opd_extraacc_docno where '+cmd_str+Doc_type+' and pb_cmp_cd='''+user.pb_cmp_cd+
            ''' and op_hn<>'''' order by fn_doc_type, fn_doc_no "';

          PRT.command_str1 := PCHAR(cmd_str);
          PRT.caption := PChar(path+F_REPORT_PATH+'fin_opd_extraacc_docno_nouser.rtm');
          if FileExists(path+F_REPORT_PATH+'fin_opd_extraacc_docno_nouser.rtm') then
          begin
            PRT.AFile := PCHAR(path+F_REPORT_PATH+'fin_opd_extraacc_docno_nouser.rtm');
          end
          else
          begin
            PRT.AFile := PCHAR('');
          end;
        end;
         //}
        PRT.DeviceType := PChar('Screen');
        //end;
        MISC.RemoteServer := dm_master.socket_conn;
        dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, true);
      end;
    end;
  finally
    cds_update.Close;
    frmFINInvoice.Free;
  end;
end;

procedure TfraOPDReport.atFinOPDIPDExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  S: String;
begin
  frmALLFIN := TfrmALLFIN.Create(Application);
  try
    if frmALLFIN.ShowModal=id_ok then
    begin
      if frmALLFIN.cbOPDIPD.ItemIndex=0 then
      begin
        S := '"select * from HeadFinOPD where PB_CMP_CD='+
          QtdStr(frmALLFIN.e_hospital_cd.Text, ' and fn_doc_date between ')+
          QtdBDMY_WO_TIME(frmALLFIN.de_date.Date, ' and ')+
          QtdBDMY_WO_TIME(frmALLFIN.de_todate.Date, ' order by pb_cmp_cd, ip_an, fn_doc_date"');
        S := S + ';"select * from DetailFinOPD where pb_cmp_cd=:pb_cmp_cd and '+
          'fn_doc_type=:fn_doc_type and fn_doc_no=:fn_doc_no order by fn_cd"';
      end
      else
      begin
        S := '"select * from HeadFinIPD where PB_CMP_CD='+
          QtdStr(frmALLFIN.e_hospital_cd.Text, ' and fn_doc_date between ')+
          QtdBDMY_WO_TIME(frmALLFIN.de_date.Date, ' and ')+
          QtdBDMY_WO_TIME(frmALLFIN.de_todate.Date, ' order by pb_cmp_cd, ip_an, fn_doc_date"');
        S := S + ';"select * from DetailFinIPD where pb_cmp_cd=:pb_cmp_cd and '+
          'fn_doc_type=:fn_doc_type and fn_doc_no=:fn_doc_no order by fn_cd"';
      end;
      MISC.App := Application;
      MISC.RemoteServer := cds_update.RemoteServer;
      MISC.User := user;
      PRT.command_str1 := PChar(S);
      PRT.Company := Pchar('กล้วยน้ำไทย');
      PRT.Address := PChar('');
      PRT.DeviceType := 'Screen';
      if FileExists(path+F_REPORT_PATH+'ALLFIN.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'ALLFIN.rtm');
        //PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'ALLFIN.rtm ไม่พบ', mtError, [mbOK], 0);
      end;
      dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, true);
      //dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmALLFIN.Free;
  end;
end;

procedure TfraOPDReport.al_docExecute(Sender: TObject);
var
  cmd_str, str: string;
  MISC: TMISC;
  PRT: TPRT;
  DT:TDateTime;
begin
  frmFINOPDDoc := TfrmFINOPDDoc.Create(Application);
  try
    DT := now;
    with frmFINOPDDoc do
    begin
      de_start_date.Date := DT;
      de_end_date.Date := DT;

      if frmFINOPDDoc.ShowModal=id_ok then
      begin
        if cb_checktime.Checked then
        begin
          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd ', de_start_date.Date)+me_starttime.Text+':00'' and '''+
            FormatDateTime('yyyy-mm-dd ', de_end_date.Date)+me_endtime.Text+':00'' ';
          //cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd ', de_start_date.Date)+me_starttime.Text+':00'' and '''+
          //  FormatDateTime('yyyy-mm-dd ', de_end_date.Date)+me_endtime.Text+':59'' ';
          Str := '(''ของวันที่ '+FormatDateTime('yyyy-mm-dd ', de_start_date.Date)+me_starttime.Text+':00 ถึงวันที่ '+
                 FormatDateTime('yyyy-mm-dd ', de_end_date.Date)+me_endtime.Text+':00 '') as pb_invoice_date ';
        end
        else
        begin
          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd 00:00:00', de_start_date.Date)+''' and '''+
            FormatDateTime('yyyy-mm-dd 23:59:59', de_end_date.Date)+''' ';
          Str := '(''ของวันที่ '+FormatDateTime('yyyy-mm-dd 00:00:00', de_start_date.Date)+' ถึงวันที่ '+
                 FormatDateTime('yyyy-mm-dd 00:00:00', de_end_date.Date)+''') as pb_invoice_date ';
        end;

        cmd_str := '"select pb_cmp_des, ''รายงานการแแกเอกสารผู้ป่วยนอก'' as pb_invoice, '+
            Str+' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
            '";"select * from rpt_fn_opd where '+cmd_str+' order by fn_pay_cd "';
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(cmd_str);
        PRT.caption := PChar(path+F_REPORT_PATH+'FIN_OPD_DOC_NO.rtm');
        PRT.PRT := PCHAR('');
        if FileExists(path+F_REPORT_PATH+'FIN_OPD_DOC_NO.rtm') then
        begin
          PRT.AFile := PCHAR(path+F_REPORT_PATH+'FIN_OPD_DOC_NO.rtm');
        end
        else
        begin
          PRT.AFile := PCHAR('');
        end;
        //PRT.AFile := PCHAR('');
        PRT.caption := PRT.AFile;
        PRT.DeviceType := PChar('Screen');
        dm_prinserver.NestPrintServer(MISC, PRT, true,MainFrm.bb_option.Down);
      end;
    end;
  finally
    frmFINOPDDoc.Free;
  end;
end;

procedure TfraOPDReport.at_doc_invoiceExecute(Sender: TObject);
var
  cmd_str, str: string;
  MISC: TMISC;
  PRT: TPRT;
  DT:TDateTime;
begin
  FrmCheckIn := TFrmCheckIn.Create(self);
  try
    with FrmCheckIn do
    begin
      DT := now;
      de_start_date.Date := DT;
      de_end_date.Date := DT;
      if FrmCheckIn.ShowModal=id_ok then
      begin
        if cb_checktime.Checked then
        begin
          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd ', de_start_date.Date)+me_starttime.Text+':00.000000'' and '''+
            FormatDateTime('yyyy-mm-dd ', de_end_date.Date)+me_endtime.Text+':00.000000'' and pb_cmp_cd='''+user.pb_cmp_cd+''' ';
          Str := '(''ประจำวันที่ '+FormatDateTime('yyyy-mm-dd ', de_start_date.Date)+me_starttime.Text+':00 ถึงวันที่ '+
                 FormatDateTime('yyyy-mm-dd ', de_end_date.Date)+me_endtime.Text+':00 '') as pb_invoice_date ';
        end
        else
        begin
          cmd_str := ' pb_now between '''+FormatDateTime('yyyy-mm-dd 00:00:00.000000', de_start_date.Date)+''' and '''+
            FormatDateTime('yyyy-mm-dd 23:59:59.000000', de_end_date.Date)+''' and pb_cmp_cd='''+user.pb_cmp_cd+''' ';
          Str := '(''ของวันที่ '+FormatDateTime('yyyy-mm-dd 00:00:00', de_start_date.Date)+' ถึงวันที่ '+
                 FormatDateTime('yyyy-mm-dd 00:00:00', de_end_date.Date)+''') as pb_invoice_date ';
        end;

        if trim(e_hn.Text)<>'' then
        begin
          cmd_str := cmd_str+'and op_hn='+QtdStr(e_hn.text, ' ');
        end;

        cmd_str := '"select pb_cmp_des, ''รายงานการตรวจสอบค่าใช้จ่ายของคนไข้'' as pb_invoice, '+
          Str+' from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+
          '";"select * from prt_finopd_checkin where '+cmd_str+' order by fn_cd"';

        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(cmd_str);
        PRT.caption := PChar(path+F_REPORT_PATH+'opd_CHECKIN.rtm');
        PRT.DeviceType := PChar('Screen');
        if FileExists(path+F_REPORT_PATH+'OPD_CHECKIN.rtm') then
        begin
          PRT.AFile := PCHAR(path+F_REPORT_PATH+'OPD_CHECKIN.rtm');
          //PRT.AFile := PCHAR(path+F_REPORT_PATH+'OPD_CHECKIN.rtm');
        end
        else
        begin
          PRT.AFile := PCHAR('FIN03_PRT');
        end;

        dm_prinserver.NestPrintServer(MISC, PRT, true,MainFrm.bb_option.Down, true);
      end;
    end;
  finally
    FrmCheckIn.Free;
  end;
end;

procedure TfraOPDReport.at_DrugExceptMonthExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2, day1: string;
  d1, d2: TDateTime;
begin
  frmDrugExecptMonth := TfrmDrugExecptMonth.Create(self);
  frmDrugExecptMonth.Caption := 'รายรายงานยานอกบัญชียาหลักเป็นรายเดือน';
  s1 := FormatDateTime('mm', now);
  frmDrugExecptMonth.cbMonth.ItemIndex := strtoint(s1)-1;
  frmDrugExecptMonth.seYear.Value := StrtoInt(FormatDateTime('yyyy', now))+543;
  with frmDrugExecptMonth do
    try
      if frmDrugExecptMonth.ShowModal=id_ok then
      begin
        case frmDrugExecptMonth.cbMonth.ItemIndex of
          0, 2, 4, 6, 7, 9, 11: day1 := '31';
          1: begin
               day1 := '28';
               if (seYear.Value mod 4)=0 then
               begin
                 day1 := '29';
               end;
             end;
          else day1 := '30';
        end;
        d1 := StrToDate('1/'+inttostr(frmDrugExecptMonth.cbMonth.ItemIndex+1)+'/'+inttostr(frmDrugExecptMonth.seYear.Value-543));
        d2 := StrToDate(day1+'/'+inttostr(frmDrugExecptMonth.cbMonth.ItemIndex+1)+'/'+inttostr(frmDrugExecptMonth.seYear.Value-543));
        s1 := 'select ''รายงานของเดือน '+frmDrugExecptMonth.cbMonth.Text+''' as sts '+
              'from pbm_cmp '+
              'where pb_cmp_cd='''+user.pb_cmp_cd+'''';

        s2 := 'select * from v_drug_exceptMonth1 where pb_cmp_cd ='''+user.pb_cmp_cd+
          ''' and OP_VT_DATE between '+QtdBDMY_WO_TIME(d1, ' and ')+
          QtdBDMY_WO_TIME(d2, ' order by pb_cmp_cd, op_vt_date');
        if FileExists(path+F_REPORT_PATH+'fin_opd_exceptMonth1.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_opd_exceptMonth1.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ไม่พบ Report '+path+F_REPORT_PATH+'fin_opd_exceptMonth1.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      frmDrugExcept.Free;
    end;
end;


procedure TfraOPDReport.at_DrugExceptOrderbyDRExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  frmDrugExcept := TfrmDrugExcept.Create(self);
  frmDrugExcept.Caption := 'รายรายงานยานอกบัญชียาหลักตามแพทย์';
  frmDrugExcept.de_start_date.Date := now;
  frmDrugExcept.de_end_date.Date := now;
  with frmDrugExcept do
    try
      if frmDrugExcept.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy', de_start_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_end_date.Date)+ ''' as sts '+
              'from pbm_cmp '+
              'where pb_cmp_cd='''+user.pb_cmp_cd+'''';

        s2 := 'select * from v_drug_exceptbydr1 where pb_cmp_cd ='''+user.pb_cmp_cd+
          ''' and OP_VT_DATE between '+QtdBDMY_WO_TIME(de_start_date.Date, ' and ')+
          QtdBDMY_WO_TIME(de_end_date.Date, ' order by pb_cmp_cd, dr_cd, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no');
        if FileExists(path+F_REPORT_PATH+'fin_opd_exceptbydr1.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_opd_exceptbydr1.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ไม่พบ Report '+path+F_REPORT_PATH+'fin_opd_exceptbydr1.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      frmDrugExcept.Free;
    end;
end;

procedure TfraOPDReport.at_drugexcept_departExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  frmDrugExcept := TfrmDrugExcept.Create(self);
  frmDrugExcept.Caption := 'รายรายงานยานอกบัญชียาหลักตามแผนก';
  frmDrugExcept.de_start_date.Date := now;
  frmDrugExcept.de_end_date.Date := now;
  with frmDrugExcept do
    try
      if frmDrugExcept.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy', de_start_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_end_date.Date)+ ''' as sts '+
              'from pbm_cmp '+
              'where pb_cmp_cd='''+user.pb_cmp_cd+'''';

        s2 := 'select * from v_drug_except1_depart where pb_cmp_cd ='''+user.pb_cmp_cd+
          ''' and OP_VT_DATE between '+QtdBDMY_WO_TIME(de_start_date.Date, ' and ')+
          QtdBDMY_WO_TIME(de_end_date.Date, ' order by Depart, pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no');
        if FileExists(path+F_REPORT_PATH+'fin_opd_except1_depart.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_opd_except1_depart.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ไม่พบ Report '+path+F_REPORT_PATH+'fin_opd_except1_depart.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      frmDrugExcept.Free;
    end;
end;

procedure TfraOPDReport.at_drugexcept_doctorExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  frmDoctorExcept := TfrmDoctorExcept.Create(self);
  frmDoctorExcept.Caption := 'รายรายงานยานอกบัญชียาหลักตามแพทย์';
  frmDoctorExcept.de_start_date.Date := now;
  frmDoctorExcept.de_end_date.Date := now;
  with frmDoctorExcept do
    try
      if frmDoctorExcept.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy', de_start_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_end_date.Date)+ ''' as sts '+
              'from pbm_cmp '+
              'where pb_cmp_cd='''+user.pb_cmp_cd+'''';

        s2 := 'select * from v_drug_except1_doctor where pb_cmp_cd ='''+user.pb_cmp_cd+ ''' and dr_cd='''+e_doctor_cd.Text+
          ''' and OP_VT_DATE between '+QtdBDMY_WO_TIME(de_start_date.Date, ' and ')+
          QtdBDMY_WO_TIME(de_end_date.Date, ' order by pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no');
        if FileExists(path+F_REPORT_PATH+'fin_opd_except1_doctor.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_opd_except1_doctor.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ไม่พบ Report '+path+F_REPORT_PATH+'fin_opd_except1_doctor.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      frmDoctorExcept.Free;
    end;
end;

procedure TfraOPDReport.at_drugexceptExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  frmDrugExcept := TfrmDrugExcept.Create(self);
  frmDrugExcept.Caption := 'รายรายงานยานอกบัญชียาหลัก';
  frmDrugExcept.de_start_date.Date := now;
  frmDrugExcept.de_end_date.Date := now;
  with frmDrugExcept do
    try
      if frmDrugExcept.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy', de_start_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_end_date.Date)+ ''' as sts '+
              'from pbm_cmp '+
              'where pb_cmp_cd='''+user.pb_cmp_cd+'''';

        s2 := 'select * from v_drug_except1 where pb_cmp_cd ='''+user.pb_cmp_cd+
          ''' and OP_VT_DATE between '+QtdBDMY_WO_TIME(de_start_date.Date, ' and ')+
          QtdBDMY_WO_TIME(de_end_date.Date, ' order by pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no');
        if FileExists(path+F_REPORT_PATH+'fin_opd_except1.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_opd_except1.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ไม่พบ Report '+path+F_REPORT_PATH+'fin_opd_except1.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      frmDrugExcept.Free;
    end;
end;

procedure TfraOPDReport.at_documentreportExecute(Sender: TObject);
var
  s: string;
  date: string;
begin
  //
  FrmDocumentReport := TFrmDocumentReport.Create(self);
  try
    if FrmDocumentReport.ShowModal=id_ok then
    begin
      if FrmDocumentReport.rb_opd.Checked then
      begin
        date := FormatDateTime('yyyy-mm-dd', FrmDocumentReport.d_date.Date);
        s := ImageOPDURL.UrlReport+'name=finnace_credit_opd&param=pb_cmp_cd%3D'+user.pb_cmp_cd+'%26fn_doc_date%3D'+date+'&export=pdf';

      end else begin
        date := FormatDateTime('yyyy-mm-dd', FrmDocumentReport.d_date.Date);
        s := ImageOPDURL.UrlReport+'name=finnace_credit_ipd&param=pb_cmp_cd%3D'+user.pb_cmp_cd+'%26fn_doc_date%3D'+date+'&export=pdf';
      end;
      OpenWebPage(s);
    end;
  finally
    FrmDocumentReport.Free;
  end;
end;

procedure TfraOPDReport.at_doc_dateExecute(Sender: TObject);
var
  S1, S2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmDocDate := TfrmDocDate.Create(self);
  try
    frmDocDate.Label2.Caption := user.pb_user_des;
    frmDocDate.Label4.Caption := user.pb_user_cd;
    if frmDocDate.ShowModal=id_ok then
    begin
      S1 :='select ''รายงานสรุปรายรับรวมจากใบเสร็จรับเงิน'' as Title, (''วันที่ '+
           FormatDateTime('yyyy/mm/dd', now)+' ถึง '+
           //FormatDateTime('yyyy/mm/dd', now)+''') as pb_invoice_date from opm_pt where op_hn=''2006000001''';
           FormatDateTime('yyyy/mm/dd', now)+''') as pb_invoice_date from dummy where T=''T''';

      S2:='select a.op_hn, d.op_hn_local, a.fn_doc_type, '+
          '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, a.fn_doc_no, '+
          'sum(b.fn_paid_amt) as total_paid, '+
          '(case when sum(f.fn_paying) is null then 0.00 else sum(f.fn_paying) end) as total_credit, '+
          '(sum(b.fn_paid_amt)-(case when sum(f.fn_paying) is null then 0.00 else sum(f.fn_paying) end)) as total, '+
          'a.pb_now, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date '+
          'from '+
          'fnt_recept_head a '+
          'left join fnt_recept_detail b on(b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=fn_doc_type) '+
          'left join opm_pt c on(c.op_hn=a.op_hn) '+
          'left join opm_pt_local d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn) '+
          'left join fnt_paying f on(f.fn_doc_no=a.fn_doc_no and f.fn_doc_type=a.fn_doc_type) ';
          //'where (a.fn_doc_type=''001'' or a.fn_doc_type=''004'') and a.fn_pay_sts='' and a.process_sts='''' '+
          //'group by '+
          //'a.op_hn, d.op_hn_local, a.fn_doc_type, '+
          //'c.pb_pfx_des, c.op_name, c.op_sname, a.fn_doc_no "';
      if frmDocDate.rb_001.Checked then
      begin
        //s2 := s2+' where a.fn_doc_type=''001'' and a.pb_user_now='''+user.pb_user+''' and a.fn_pay_sts='''' and a.process_sts='''' ';
        s2 := s2+' where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+'and a.fn_doc_type=''001'' and a.fn_pay_sts='''' and a.process_sts='''' ';
      end;

      if frmDocDate.rb_004.Checked then
      begin
        s2 := s2+' where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+'and a.fn_doc_type=''004'') and a.fn_pay_sts='''' and a.process_sts='''' ';
      end;

      s2 := s2+' group by '+
             'a.op_hn, d.op_hn_local, a.fn_doc_type, '+
             'c.pb_pfx_des, c.op_name, c.op_sname, a.fn_doc_no, a.pb_now, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date ';

      if frmDocDate.cb_preview.Checked then
        PRT.DeviceType := PChar('Screen')
      else
        PRT.DeviceType := PChar('Printer');

      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'OPD_CHECKOUT.rtm');
      if FileExists(path+F_REPORT_PATH+'OPD_CHECKOUT.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'OPD_CHECKOUT.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('FIN03_PRT');
      PRT.DeviceType := 'Screen';
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmDocDate.Free;
  end;    
end;

procedure TfraOPDReport.at_credircardExecute(Sender: TObject);
var
  s, start_date, end_date, start_date_s, end_date_s: string;
  //DT: TDateTime;
  //MISC: TMISC;
  //PRT: TPRT;
begin
  frmCreditCard := TfrmCreditCard.Create(self);
  //MISC.RemoteServer := dm_master.socket_conn;
  try
    with frmCreditCard do
    begin
      //DT := now;
//      de_start_date.Date := DT;
//      de_end_date.Date := DT;
      if frmCreditCard.ShowModal=id_ok then
      begin
        {s1 := 'select ''รายการรับบัตรเคดิตประจำวันที่ '' as pb_credit, '''+
          FormatDateTime('dd/mm/yyyy', de_start_date.Date)+''' as credit_date ,'''+
          FormatDateTime('dd/mm/yyyy', de_end_date.Date)+''' as credit_todate '+
          'from dummy where T=''T''';
        s2 := 'select a.*, b.* from FNT_PAYING a '+
              //'fnt_paying a left join '+
              'left join fnt_recept_head c on(c.pb_cmp_cd='''+user.pb_cmp_cd+
              ''' and c.fn_doc_no=a.fn_doc_no and c.fn_doc_type=a.fn_doc_type and c.pb_now=a.pb_now) '+
              'left join fnm_paydes b on(b.fn_paid_cd=a.fn_paid_cd) '+
              //'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.pb_now between '''+
              'where a.pb_now between '''+
              FormatDateTime('yyyy-mm-dd', de_start_date.Date)+' '+me_starttime.text+':00'' and '''+
              FormatDateTime('yyyy-mm-dd', de_end_date.Date)+' '+me_endtime.text+':59''';

        if FileExists(path+F_REPORT_PATH+'fin_credit.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_credit.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_credit.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        PRT.caption := PRT.AFile;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);}

        if cb_check.Checked then
        begin
          start_date_s := FormatDateTime('dd/mm/yyyy', de_start_date.Date)+' '+me_starttime.text+':00';
          end_date_s := FormatDateTime('dd/mm/yyyy', de_end_date.Date)+' '+me_endtime.text+':59';
          start_date := FormatDateTime('yyyy-mm-dd', de_start_date.Date)+' '+me_starttime.text+':00';
          end_date := FormatDateTime('yyyy-mm-dd', de_end_date.Date)+' '+me_endtime.text+':59';
          s := ImageOPDURL.UrlReport+'name=creditcard&param=begin_datetime%3D'+start_date+'%26end_datetime%3D'+end_date+'%26show_header%3D'+
            'ประจำวันที่'+start_date_s+' ถึง '+end_date_s+'&export=pdf';
        end else begin
          if (e_hospital_cd.Text<>'') then
          begin
            start_date_s := FormatDateTime('dd/mm/yyyy', de_start_date.Date)+' '+me_starttime.text+':00';
            end_date_s := FormatDateTime('dd/mm/yyyy', de_end_date.Date)+' '+me_endtime.text+':59';
            start_date := FormatDateTime('yyyy-mm-dd', de_start_date.Date)+' '+me_starttime.text+':00';
            end_date := FormatDateTime('yyyy-mm-dd', de_end_date.Date)+' '+me_endtime.text+':59';
            s := ImageOPDURL.UrlReport+'name=creditcard_com&param=pb_cmp_cd%3D'+e_hospital_cd.Text+'%26begin_datetime%3D'+start_date+'%26end_datetime%3D'+end_date+'%26show_header%3D'+
              'ประจำวันที่'+start_date_s+' ถึง '+end_date_s+'&export=pdf';
          end;
        end;

        OpenWebPage(s);
      end;
    end;
  finally
    frmCreditCard.Free;
  end;
end;

procedure TfraOPDReport.at_fin_depositExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmDepositReport := TfrmDepositReport.Create(self);
  MISC.RemoteServer := dm_master.socket_conn;
  try
    frmDepositReport.cb_all.Visible := false;
    if frmDepositReport.ShowModal=id_ok then
    begin
      s1 :=
        'select '' ตั้งแต่วันที่ '+FormatDateTime('dd/mm/yyyy', frmDepositReport.de_start.Date)+' ถึง '+
        FormatDateTime('dd/mm/yyyy', frmDepositReport.de_end.Date)+ ''' as sts '+
        'from dummy '+
        'where T=''T''';

      {s2 :=
          'select a.op_hn, a.ip_an, a.fn_deposit_no, '+
          '(d.pb_pfx_des||'' ''||d.op_name||'' ''||d.op_sname) as ptname, '+
          '(select case when sum(fn_deposit_amt) is null then 0 else sum(fn_deposit_amt) end from fnt_detail_deposit where fn_deposit_no=a.fn_deposit_no) as fn_deposit_amt, '+
          '(select case when sum(fn_deposit_amt) is null then 0 else sum(fn_deposit_amt) end from fnt_pay_deposit where (fn_deposit_no=a.fn_deposit_no) and (fn_deposit_sts='''')) as fn_deposit '+
          'from fnt_head_deposit a '+
          'left join opm_pt d on(d.op_hn=a.op_hn) '+
          'where a.fn_deposit_dt between '+QtdBDMY(frmDepositReport.de_start.Date, '00:00:00', ' and ')+
          QtdBDMY(frmDepositReport.de_end.Date, '23:59:59', ' ');
      }
      s2 :=
          'select a.fn_deposit_dt, '+
          'b.ip_an, '+
          'a.op_hn, '+
          'a.fn_deposit_no, (d.pb_pfx_des||'' ''||d.op_name||'' ''||d.op_sname) as ptname, '+
          'a.FN_DEPOSIT_AMT '+
          'from fnt_detail_deposit a '+
          'left join opm_pt d on(d.op_hn=a.op_hn) '+
          'left join fnt_head_deposit b on(b.fn_deposit_no=a.fn_deposit_no and a.pb_cmp_cd=b.pb_cmp_cd) '+
          'where a.fn_deposit_dt between '+QtdBDMY(frmDepositReport.de_start.Date, '00:00:00', ' and ')+
          QtdBDMY(frmDepositReport.de_end.Date, '23:59:59', ' and a.pb_cmp_cd=''')+user.pb_cmp_cd+'''';

      if FileExists(path+F_REPORT_PATH+'FIN_IP_DEPOSIT.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'FIN_IP_DEPOSIT.rtm');
        PRT.PRT := PChar('FIN01_PRT');
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'FIN_IP_DEPOSIT.rtm ไม่เจอ', mtError, [mbOK], 0);
        exit;
      end;
      PRT.caption := PRT.AFile;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := Pchar(s2);
      PRT.DeviceType := 'Screen';
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmDepositReport.Free;
  end;
end;

procedure TfraOPDReport.at_Fin_Ipd_R39Execute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  FrmPrtReport39 := TFrmPrtReport39.Create(self);
  FrmPrtReport39.de_date.Date := now;
  FrmPrtReport39.de_todate.Date := now;
  with FrmPrtReport39 do
    try
      if FrmPrtReport39.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ Admit  '+
              FormatDateTime('dd/mm/yyyy', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_todate.Date)+ ''' as sts '+
              'from dummy '+
              'where T=''T''';

        s2 := 'select * from fin_ipt_list where pb_cmp_cd='''+user.pb_cmp_cd+''' '
           +'and ip_adm_date between '+QtdBDMY_WO_TIME(de_date.Date, ' and ')+QtdBDMY_WO_TIME(de_todate.Date, ' ')+' '
           +'order by show_sts ';

//        if (FrmPrtReport39.CheckBox1.Checked) then
//          s2 := s2+' ip_adm_to_dep  ';
//
//        if (FrmPrtReport39.CheckBox2.Checked) then
//          s2 := s2+' order2 ';

        //ShowMessage('XXXXX');
        if FileExists(path+F_REPORT_PATH+'FinIpdR39.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'FinIpdR39.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ค้นหา Report '+path+F_REPORT_PATH+'FinIpdR39.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmPrtReport39.Free;
    end;

end;

procedure TfraOPDReport.at_Fin_Ipd_R40Execute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  FrmPrtReport40 := TFrmPrtReport40.Create(self);
  FrmPrtReport40.de_date.Date := now;
  FrmPrtReport40.de_todate.Date := now;
  with FrmPrtReport40 do
    try
      if FrmPrtReport40.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ Admit  '+
              FormatDateTime('dd/mm/yyyy', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_todate.Date)+ ''' as sts '+
              'from dummy '+
              'where T=''T''';

        s2 := 'select * from fin_ipt_list where pb_cmp_cd='''+user.pb_cmp_cd+''' '
           +'and ip_adm_date between '+QtdBDMY_WO_TIME(de_date.Date, ' and ')+QtdBDMY_WO_TIME(de_todate.Date, ' ')+' '
           +' and ip_dischr_sts_cd = ''Z'' '
           +'order by ';

        if (FrmPrtReport40.CheckBox1.Checked) then
          s2 := s2+' ip_adm_to_dep  ';

        if (FrmPrtReport40.CheckBox2.Checked) then
          s2 := s2+' order2 ';

        //ShowMessage('XXXXX');
        if FileExists(path+F_REPORT_PATH+'FinIpdR40.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'FinIpdR40.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ค้นหา Report '+path+F_REPORT_PATH+'FinIpdR40.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmPrtReport40.Free;
    end;

end;

procedure TfraOPDReport.at_Fin_Ipd_R41Execute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  FrmPrtReport41 := TFrmPrtReport41.Create(self);
  FrmPrtReport41.de_date.Date := now;
  FrmPrtReport41.de_todate.Date := now;
  with FrmPrtReport41 do
    try
      if FrmPrtReport41.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ Discharge  '+
              FormatDateTime('dd/mm/yyyy', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_todate.Date)+ ''' as sts '+
              'from dummy '+
              'where T=''T''';

        s2 := 'select v.* '
           +'from v_total_banlance v '
           +'left join FNM_PAY e on (v.FN_PAY_CD=e.fn_pay_cd) '
           +'where  IP_CMP_CD='''+user.pb_cmp_cd+''' '
           +'and ip_dischr_date between '+QtdBDMY_WO_TIME(de_date.Date, ' and ')+QtdBDMY_WO_TIME(de_todate.Date, ' ')+' '
           +'order by e.order2';

//        if (FrmFinNotClose.CheckBox1.Checked) then
//          s2 := s2+' d.ip_adm_to_dep  ';
//
//        if (FrmFinNotClose.CheckBox2.Checked) then
//          s2 := s2+' e.order2 ';


        //ShowMessage('XXXXX');
        if FileExists(path+F_REPORT_PATH+'FinIpdR41.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'FinIpdR41.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ค้นหา Report '+path+F_REPORT_PATH+'FinIpdR41.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmPrtReport41.Free;
    end;

end;

procedure TfraOPDReport.at_Fin_opd_R42Execute(Sender: TObject);
var
  s: string;
  start_date, end_date: string;
begin

  //
  FrmDocumentCancel := TFrmDocumentCancel.Create(self);
  try
    if FrmDocumentCancel.ShowModal=id_ok then
    begin
      start_date := FormatDateTime('yyyy-mm-dd', FrmDocumentCancel.d_start.Date);
      end_date := FormatDateTime('yyyy-mm-dd', FrmDocumentCancel.d_end.Date);
      s := ImageOPDURL.UrlReport+'name=document_cancel&param=pb_cmp_cd%3D'+
        User.pb_cmp_cd+'%26op_vt_date_start%3D'+start_date+'%26op_vt_date_end%3D'+end_date+'%26fn_doc_type%3D002&export=PDF';
      OpenWebPage(s);
    end;
  finally
    FrmDocumentCancel.Free;
  end;

end;

procedure TfraOPDReport.at_uncompleteExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  frmFINCheck := TfrmFINCheck.Create(self);
  MISC.RemoteServer := dm_master.socket_conn;
  with frmFINCheck do
    try
      if frmFINCheck.ShowModal=id_ok then
      begin
        if frmFINCheck.rb_uncomplete.Checked then
        begin
          //frmFINCheck.de_startdate.Date;
          //frmFINCheck.de_todate.Date;
           s1 := 'select '' ตั้งแต่วันที่ '+
                 FormatDateTime('dd/mm/yyyy hh:mm:ss', de_startdate.Date)+' ถึง '+
                 FormatDateTime('dd/mm/yyyy hh:mm:ss', de_todate.Date)+ ''' as sts '+
                 'from dummy '+
                 'where T=''T''';

           s2 := 'select * from opt_assign where (op_asgn_date between '+
                 QtdBDMY_WO_TIME(de_startdate.Date, ' and ')+
                 QtdBDMY_WO_TIME(de_todate.Date, ') and (op_asgn_time between ')+
                 QtdBDMY_WO_DATE(de_startdate.Date, ' and ')+
                 QtdBDMY_WO_DATE(de_todate.Date, ') and ');           

          if FileExists(path+F_REPORT_PATH+'FIN_CHACK.rtm') then
          begin
            PRT.AFile := PChar(path+F_REPORT_PATH+'FIN_CHACK.rtm');
            PRT.PRT := PChar('FIN01_PRT');
          end
          else
          begin
            MessageDlg('หา Report '+path+F_REPORT_PATH+'FIN_CHACK.rtm ไม่เจอ', mtError, [mbOK], 0);
            exit;
          end;

          PRT.caption := PRT.AFile;
          PRT.command_str1 := PCHAR(s1);
          PRT.command_str2 := Pchar(s2);
          PRT.DeviceType := 'Screen';
          dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
        end;
      end;
    finally
      frmFINCheck.Free;
    end;
end;

procedure TfraOPDReport.at_finarrearExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  FrmArrears := TFrmArrears.Create(self);
  FrmArrears.de_date.Date := now;
  FrmArrears.de_todate.Date := now;
  with FrmArrears do
    try
      if FrmArrears.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy hh:mm:ss', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy hh:mm:ss', de_todate.Date)+ ''' as sts '+
              'from dummy '+
              'where T=''T''';

        s2 := 'select a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no, '+
              'a.op_hn, a.fn_pay_cd, a.ad_sts, '+
              'c.op_hn_local, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, d.fn_pay_des '+
              'from opt_assign a '+
              'left join opm_pt b on(b.op_hn=a.op_hn) '+
              'left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn) '+
              'left join fnm_pay d on(d.fn_pay_cd=a.fn_pay_cd) '+
              'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_vt_date between ')+
              QtdBDMY_WO_TIME(de_date.Date, ' and ')+
              QtdBDMY_WO_TIME(de_todate.Date, ' and (a.op_asgn_fn_sts='''' or a.op_asgn_fn_sts is null) and ((a.AD_STS='''') or (a.AD_STS is null)) and a.op_asgn_sts<>''CANCEL'' and a.ad_sts<>''ADMIT'' ')+
              //(a.op_asgn_fn_sts<>''LOCKED'' or a.op_asgn_fn_sts<>''NOPAYMENT'' or a.op_asgn_fn_sts is null) and ((a.AD_STS='''') or (a.AD_STS is null)) ')+
              'order by a.op_hn, a.fn_pay_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no ';

        //ShowMessage('XXXXX');
        if FileExists(path+F_REPORT_PATH+'fin_arrears.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_arrears.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ค้นหา Report '+path+F_REPORT_PATH+'fin_arrears.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmArrears.Free;
    end;
end;

procedure TfraOPDReport.at_ptExecute(Sender: TObject);
var
  s1, s2: string;  
begin
  //
 { ManegerFrm := TManegerFrm.Create(self);
  ManegerFrm.de_date.Date := new;
  with ManegerFrm do
  begin
    if ManegerFrm.ShowModal=id_ok then
    begin
      s1 := 'select '' ตั้งแต่วันที่ '+
            FormatDateTime('dd/mm/yyyy hh:mm:ss', de_date.Date)+' ถึง '+
            FormatDateTime('dd/mm/yyyy hh:mm:ss', de_todate.Date)+ ''' as sts '+
            'from dummy '+
            'where T=''T''';
      s2 := 'select '+
            '(select count(a.OP_NEW_STS) from opm_pt_local a
'where a.op_opd_card_date='2007-05-26 00:00:00' and (a.op_opd_card_time between '06:00:00' and '18:59:59')
'and a.PB_CMP_CD='1' and a.op_new_sts='OLD') as PT_OPD_OLD,
'(select count(a.OP_NEW_STS) from opm_pt_local a
'where a.op_opd_card_date='2007-05-26 00:00:00' and (a.op_opd_card_time between '06:00:00' and '18:59:59')
'and a.PB_CMP_CD='1' and a.op_new_sts='NEW') as PT_OPD_NEW,
'(select count(a.OP_NEW_STS) from opm_pt_local a
'where a.op_opd_card_date='2007-05-26 00:00:00' and (a.op_opd_card_time between '19:00:00' and '18:59:59')
'and a.PB_CMP_CD='1' and a.op_new_sts='OLD') as PT_ER_OLD,
'(select count(a.OP_NEW_STS) from opm_pt_local a
'where a.op_opd_card_date='2007-05-26 00:00:00' and (a.op_opd_card_time between '19:00:00' and '18:59:59')
'and a.PB_CMP_CD='1' and a.op_new_sts='NEW') as PT_ER_NEW,
'(SELECT count(b.op_new_sts)
'FROM ipt_visit a
'left join opm_pt_local b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.ip_cmp_cd)
'WHERE b.op_new_sts='OLD' and a.IP_DISCHR_TYPE_CD='') as IPD_OLD,
'(SELECT count(b.op_new_sts)
'FROM ipt_visit a
'left join opm_pt_local b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.ip_cmp_cd)
'WHERE b.op_new_sts='NEW' and a.IP_DISCHR_TYPE_CD='') as IPD_NEW,
'(SELECT count(b.op_new_sts)
'FROM ipt_visit a
'left join opm_pt_local b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.ip_cmp_cd)
'WHERE a.ip_adm_date='2007-05-26 00:00:00' and b.op_new_sts='OLD' and a.IP_DISCHR_TYPE_CD='') as ADMIN_OLD,
'(SELECT count(b.op_new_sts)
'FROM ipt_visit a
'left join opm_pt_local b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.ip_cmp_cd)
'WHERE a.ip_adm_date='2007-05-26 00:00:00' and b.op_new_sts='NEW' and a.IP_DISCHR_TYPE_CD='') as ADMIN_NEW,
'(SELECT count(b.op_new_sts)
'FROM ipt_visit a
'left join opm_pt_local b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.ip_cmp_cd)
'WHERE a.ip_adm_date='2007-05-26 00:00:00' and b.op_new_sts='OLD' and a.IP_DISCHR_TYPE_CD<>'') as DC_OLD,
'(SELECT count(b.op_new_sts)
'FROM ipt_visit a
'left join opm_pt_local b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.ip_cmp_cd)
'WHERE a.ip_adm_date='2007-05-26 00:00:00' and b.op_new_sts='NEW' and a.IP_DISCHR_TYPE_CD<>'') as DC_NEW,
'(select DISTINCT count(op_hn) from ort_head where op_hn<>'' and or_req_date='2007-05-26 00:00:00') as OR_OPD,
'(select DISTINCT count(op_hn) from ort_head where ip_an<>'' and or_req_date='2007-05-26 00:00:00') as OR_IPD,
'(select DISTINCT count(op_hn) from xrt_head where op_hn<>'' and XR_REQ_DATE='2007-05-26 00:00:00') as XR_OPD,
'(select DISTINCT count(op_hn) from xrt_head where ip_an<>'' and XR_REQ_DATE='2007-05-26 00:00:00') as XR_IPD,
'(select DISTINCT count(op_hn) from pyt_head where op_hn<>'' and PY_REQ_DATE='2007-05-26 00:00:00') as PY_OPD,
'(select DISTINCT count(op_hn) from pyt_head where ip_an<>'' and PY_REQ_DATE='2007-05-26 00:00:00') as PY_IPD,
'(select case when (sum(fn_paid_amt)-sum(fn_disc_amt)+sum(fn_servchr_amt)) is null then 0 else sum(fn_paid_amt)-sum(fn_disc_amt)+sum(fn_servchr_amt) end from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='001' and fn_doc_date='2007-05-26 00:00:00') as fn_001,
'(select case when (sum(fn_paid_amt)-sum(fn_disc_amt)+sum(fn_servchr_amt)) is null then 0 else sum(fn_paid_amt)-sum(fn_disc_amt)+sum(fn_servchr_amt) end from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='002' and fn_doc_date='2007-05-26 00:00:00') as fn_002,
'(select case when (sum(fn_paid_amt)-sum(fn_disc_amt)+sum(fn_servchr_amt)) is null then 0 else sum(fn_paid_amt)-sum(fn_disc_amt)+sum(fn_servchr_amt) end from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_date='2007-05-26 00:00:00') as fn_003,
'(select case when (sum(fn_paid_amt)-sum(fn_disc_amt)+sum(fn_servchr_amt)) is null then 0 else sum(fn_paid_amt)-sum(fn_disc_amt)+sum(fn_servchr_amt) end from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='004' and fn_doc_date='2007-05-26 00:00:00') as fn_004,
'(select count(op_hn) from opm_pt_local where op_new_sts='OLD' and op_opd_card_date='2007-05-26 00:00:00' and (op_opd_card_time between '00:00' and '07:59')) as OPD_1_OLD,
'(select count(op_hn) from opm_pt_local where op_new_sts='NEW' and op_opd_card_date='2007-05-26 00:00:00' and (op_opd_card_time between '00:00' and '07:59')) as OPD_1_NEW,
'(select count(op_hn) from opm_pt_local where op_new_sts='OLD' and op_opd_card_date='2007-05-26 00:00:00' and (op_opd_card_time between '08:00' and '16:59')) as OPD_2_OLD,
'(select count(op_hn) from opm_pt_local where op_new_sts='NEW' and op_opd_card_date='2007-05-26 00:00:00' and (op_opd_card_time between '08:00' and '16:59')) as OPD_2_NEW,
'(select count(op_hn) from opm_pt_local where op_new_sts='OLD' and op_opd_card_date='2007-05-26 00:00:00' and (op_opd_card_time between '17:00' and '19:59')) as OPD_3_OLD,
'(select count(op_hn) from opm_pt_local where op_new_sts='NEW' and op_opd_card_date='2007-05-26 00:00:00' and (op_opd_card_time between '17:00' and '19:59')) as OPD_3_NEW,
'(select count(op_hn) from opm_pt_local where op_new_sts='OLD' and op_opd_card_date='2007-05-26 00:00:00' and (op_opd_card_time between '20:00' and '23:59')) as OPD_4_OLD,
'(select count(op_hn) from opm_pt_local where op_new_sts='NEW' and op_opd_card_date='2007-05-26 00:00:00' and (op_opd_card_time between '20:00' and '23:59')) as OPD_4_NEW
'from dummy where T='T'
    end;
  end;}

{  FrmArrears := TFrmArrears.Create(self);
  FrmArrears.de_date.Date := now;
  FrmArrears.de_todate.Date := now;
  with FrmArrears do
    try
      if FrmArrears.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy hh:mm:ss', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy hh:mm:ss', de_todate.Date)+ ''' as sts '+
              'from dummy '+
              'where T=''T''';
        s2 := 'select a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no, '+
              'a.op_hn, a.fn_pay_cd, a.ad_sts, '+
              'c.op_hn_local, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname '+
              'from opt_assign a '+
              'left join opm_pt b on(b.op_hn=a.op_hn) '+
              'left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn) '+
              'where a.pb_cmp_cd='+QtdStr(user.pb_cmp, ' and a.op_vt_date between ')+
              QtdBDMY_WO_TIME(de_date.Date, ' and ')+
              QtdBDMY_WO_TIME(de_todate.Date, ' and (a.op_asgn_fn_sts<>''LOCKED'' or a.op_asgn_fn_sts<>''NOPAYMENT'') and ((a.AD_STS='''') or (a.AD_STS is null)) ')+
              'order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no ';

        //ShowMessage('XXXXX');      
        if FileExists(path+F_REPORT_PATH+'fin_arrears.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_arrears.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_arrears.rtm ไม่เจอ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';

        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
      end;
    finally
      FrmArrears.Free;
    end;
}
end;

procedure TfraOPDReport.at_reprintExecute(Sender: TObject);
begin
  frmReprint := TfrmReprint.Create(self);
  try
    frmReprint.ShowModal;
  finally
    frmReprint.Free;
  end;
end;

procedure TfraOPDReport.at_summaryExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  if MessageDlg('ต้องการจะเรียกรายงานหรือไม่(อาจจะทำให้ระบบช้าลง)?', mtConfirmation, [mbOK, mbCancel], 0)=ID_CANCEL then
    exit;
  s1 := 'select pb_cmp_des '+
              'from pbm_cmp '+
              'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');

  s2 := 'select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an');

  if FileExists(path+F_REPORT_PATH+'fin_arrears_summary.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'fin_arrears_summary.rtm');
    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_arrears_summary.rtm ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);
  PRT.caption := PRT.AFile;
  PRT.DeviceType := 'Screen';
  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
end;

procedure TfraOPDReport.at_summary_ipdExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  frmSummaryReport26 := TfrmSummaryReport26.Create(self);
  try
    if frmSummaryReport26.ShowModal=id_ok then
    begin
      s1 := 'select pb_cmp_des '+
                  'from pbm_cmp '+
                  'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
      if frmSummaryReport26.cb_checkdischange.Checked then
        s2 := 'select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an')
      else
        s2 := 'select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and IP_ADM_DATE between ')
          +QtdBDMY_WO_TIME(frmSummaryReport26.de_date.Date, ' and ')
          +QtdBDMY_WO_TIME(frmSummaryReport26.de_dateto.Date, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an');
      if FileExists(path+F_REPORT_PATH+'fin_arrears_summary_k.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'fin_arrears_summary_k.rtm');
        PRT.PRT := PChar('FIN01_PRT');
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_arrears_summary_k.rtm ไม่พบ', mtError, [mbOK], 0);
        exit;
      end;
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := Pchar(s2);
      PRT.caption := PRT.AFile;
      PRT.DeviceType := 'Screen';
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmSummaryReport26.free;
  end;
end;

procedure TfraOPDReport.at_summery1Execute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s, s2: string;
begin
  if MessageDlg('ต้องการจะเรียกรายงานหรือไม่(อาจจะทำให้ระบบช้าลง)?', mtConfirmation, [mbOK, mbCancel], 0)=ID_CANCEL then
    exit;
  s := '"select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an"');
  s := s +';"select * from v_detail_summary1 where pb_cmp_cd=:ip_cmp_cd and ip_an=:ip_an order by fn_cd"';
  MISC.App := Application;
  MISC.RemoteServer := cds_update.RemoteServer;
  MISC.User := user;
  PRT.PRT := PChar('');
  PRT.command_str1 := PChar(S);
  PRT.Company := Pchar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PRT.DeviceType := 'Screen';
  if FileExists(path+F_REPORT_PATH+'fin_detail_summary.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'fin_detail_summary.rtm');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_detail_summary.rtm ไม่พบ', mtError, [mbOK], 0);
  end;
  try
    dm_prinserver.pl_h1.SkipWhenNoRecords := false;
    dm_prinserver.pl_d1.SkipWhenNoRecords := false;
    dm_prinserver.NestPrintServer1(MISC, PRT, true, MainFrm.bb_option.Down, true);
  finally
    dm_prinserver.pl_h1.SkipWhenNoRecords := true;
    dm_prinserver.pl_d1.SkipWhenNoRecords := true;
  end;
end;

procedure TfraOPDReport.at_summery_ipd_journieExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  frmSummaryReport30 := TfrmSummaryReport30.Create(self);
  try
    if frmSummaryReport30.ShowModal=id_ok then
    begin
      s1 := '"select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an"');
      s1 := s1 +';"select * from v_detail_summary1 where pb_cmp_cd=:ip_cmp_cd and ip_an=:ip_an order by fn_cd"';
      //s1 := 'select pb_cmp_des '+
      //            'from pbm_cmp '+
      //            'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
//      if frmSummaryReport30.cb_checkdischange.Checked then
//        s2 := 'select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an')
//      else
//        s2 := 'select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and IP_ADM_DATE between ')
//          +QtdBDMY_WO_TIME(frmSummaryReport26.de_date.Date, ' and ')
//          +QtdBDMY_WO_TIME(frmSummaryReport26.de_dateto.Date, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an');
      if FileExists(path+F_REPORT_PATH+'fin_arrears_summary_k.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'fin_arrears_summary_k.rtm');
        PRT.PRT := PChar('FIN01_PRT');
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_arrears_summary_k.rtm ไม่พบ', mtError, [mbOK], 0);
        exit;
      end;
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := Pchar(s2);
      PRT.caption := PRT.AFile;
      PRT.DeviceType := 'Screen';
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmSummaryReport30.free;
  end;
end;

{procedure TfraOPDReport.at_summery1Execute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  if MessageDlg('ต้องการจะเรียกรายงานหรือไม่(อาจจะทำให้ระบบช้าลง)?', mtConfirmation, [mbOK, mbCancel], 0)=ID_CANCEL then
    exit;
  s1 := 'select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an';

  s2 := 'select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an');

  if FileExists(path+F_REPORT_PATH+'fin_arrears_summary.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'fin_arrears_summary.rtm');
    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_arrears_summary.rtm ไม่พบ', mtError, [mbOK], 0);
    exit;
  end;
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);
  PRT.caption := PRT.AFile;
  PRT.DeviceType := 'Screen';
  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
end;}


procedure TfraOPDReport.at_account_arrearExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  FrmArrears := TFrmArrears.Create(self);
  FrmArrears.de_date.Date := now;
  FrmArrears.de_todate.Date := now;
  with FrmArrears do
    try
      if FrmArrears.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy hh:mm:ss', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy hh:mm:ss', de_todate.Date)+ ''' as sts '+
              'from dummy '+
              'where T=''T''';

        s2 := 'select * from opd_banlancezing2 where pb_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and op_vt_date between ')+
                QtdBDMY(de_date.Date, '00:00:00',' and ')+
                QtdBDMY(de_todate.Date, '00:00:00', ' order by op_vt_no');

        if FileExists(path+F_REPORT_PATH+'fin_arrears_acc.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_arrears_acc.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_arrears_acc.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmArrears.Free;
    end;
end;

procedure TfraOPDReport.at_fnipdamtExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  frmFinstatus := TfrmFinstatus.Create(self);
  frmFinstatus.e_right_cd.Text := '';
  with frmFinstatus do
    try
      if frmFinstatus.ShowModal=id_ok then
      begin
        s1 := 'select '' รายงานสถานะทางการเงินของผู้ป่วยใน'' as sts from dummy where T=''T''';

        //s2 := 'select * from opd_banlancezing where pb_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and op_vt_date between ')+
        //        QtdBDMY(de_date.Date, '00:00:00',' and ')+
        //        QtdBDMY(de_todate.Date, '00:00:00', ' order by op_vt_no');
        
        s2 := 'select * from PRT_FINIPDSTATUS where ip_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and show_sts=''Y'' ');
        if not frmFinstatus.rb_all.Checked then
        begin
          s2 := S2+' and fn_pay_cd='+QtdStr(frmFinstatus.e_right_cd.Text, ' ');
        end;       

        if FileExists(path+F_REPORT_PATH+'fin_ipdstatus.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_ipdstatus.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_ipdstatus.rtm ไม่เจอ', mtError, [mbOK], 0);
          PRT.PRT := PChar('FIN01_PRT');
          //exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      frmFinstatus.Free;
    end;
end;

procedure TfraOPDReport.at_ipd_account_arrearExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  FrmArrears := TFrmArrears.Create(self);
  FrmArrears.de_date.Date := now;
  FrmArrears.de_todate.Date := now;
  with FrmArrears do
    try
      if FrmArrears.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy hh:mm:ss', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy hh:mm:ss', de_todate.Date)+ ''' as sts '+
              'from dummy '+
              'where T=''T''';

        {s2 := 'select * from ipd_banlancezing2 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and IP_ADM_DATE between ')+
                QtdBDMY(de_date.Date, '00:00:00',' and ')+
                QtdBDMY(de_todate.Date, '00:00:00', ' and show_sts=''Y'' order by ip_an');
        }

        s2 := 'select * from ipd_banlancezing21 where ip_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and FN_PAID_AMT>=1 and show_sts=''Y'' order by ip_an');
        if FileExists(path+F_REPORT_PATH+'fin_ipd_arrears_acc.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_ipd_arrears_acc.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_ipd_arrears_acc.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmArrears.Free;
    end;
end;


procedure TfraOPDReport.at_ipd_finnotcloseExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  FrmFinNotClose := TFrmFinNotClose.Create(self);
  FrmFinNotClose.de_date.Date := now;
  FrmFinNotClose.de_todate.Date := now;
  with FrmFinNotClose do
    try
      if FrmFinNotClose.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ Discharge  '+
              FormatDateTime('dd/mm/yyyy', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_todate.Date)+ ''' as sts '+
              'from dummy '+
              'where T=''T''';

        s2 := 'select e.order2,a.pb_cmp_cd, d.ip_dischr_date, char(d.IP_DISCHR_TIME, iso) as IP_DISCHR_TIME, a.IP_AN, c.op_hn, c.op_hn_local, b.op_name||'' ''||b.op_sname as pt_name, sum(a.fn_amt) as fn_amt, '
            +'(SELECT SUM(BB.FN_PAID_AMT) FROM FNT_RECEPT_HEAD AA '
            +'LEFT JOIN FNT_RECEPT_DETAIL BB ON (BB.PB_CMP_CD=AA.PB_CMP_CD AND BB.FN_DOC_NO=AA.FN_DOC_NO AND BB.FN_DOC_TYPE=AA.FN_DOC_TYPE) '
            +'WHERE AA.PB_CMP_CD='''+user.pb_cmp_cd+''' AND AA.IP_AN=A.IP_AN AND AA.FN_PAY_STS='''') as fn_pay, '
            +'(SELECT SUM(bb.fn_disc_amt) FROM FNT_RECEPT_HEAD AA '
            +'LEFT JOIN FNT_RECEPT_DETAIL BB ON (BB.PB_CMP_CD=AA.PB_CMP_CD AND BB.FN_DOC_NO=AA.FN_DOC_NO AND BB.FN_DOC_TYPE=AA.FN_DOC_TYPE) '
            +'WHERE AA.PB_CMP_CD='''+user.pb_cmp_cd+''' AND AA.IP_AN=A.IP_AN AND AA.FN_PAY_STS='''') as fn_disc, '
            +'d.ip_adm_to_dep, d.ip_adm_to_ward, d.FN_PAY_CD, e.fn_pay_des, '
            +'(select sum(fn_deposit_amt) from FNT_DETAIL_DEPOSIT where pb_cmp_cd=a.pb_cmp_cd and ip_an=a.ip_an) as fn_deposit_amt '
            +'from FNT_IP_KEEP a '
            +'left join opm_pt b on (a.OP_HN=b.op_hn) '
            +'left join opm_pt_local c on (c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn) '
            +'left join ipt_visit d on (a.PB_CMP_CD=d.ip_cmp_cd and d.ip_an=a.ip_an) '
            +'left join FNM_PAY e on (d.FN_PAY_CD=e.fn_pay_cd) '
            +'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.ip_an in (select ip_an from ipt_visit where ip_cmp_cd='''+user.pb_cmp_cd+''' and show_sts=''Y'' '
            +'and ip_dischr_date between '+QtdBDMY_WO_TIME(de_date.Date, ' and ')+QtdBDMY_WO_TIME(de_todate.Date, ' ')+') '
            +'group by a.IP_AN, d.ip_dischr_date, d.IP_DISCHR_TIME, a.pb_cmp_cd, c.op_hn, c.op_hn_local, b.op_name, b.op_sname, d.ip_adm_to_dep, d.ip_adm_to_ward, '
            +'e.order2, d.FN_PAY_CD, e.fn_pay_des '
//            +'order by d.ip_dischr_date  ';
            +'order by ';

        if (FrmFinNotClose.CheckBox1.Checked) then
          s2 := s2+' d.ip_adm_to_dep  ';

        if (FrmFinNotClose.CheckBox2.Checked) then
          s2 := s2+' e.order2 ';


        //ShowMessage('XXXXX');
        if FileExists(path+F_REPORT_PATH+'Fin_ipd_NotClose.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'Fin_ipd_NotClose.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ค้นหา Report '+path+F_REPORT_PATH+'ipd_FinNotClose.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmFinNotClose.Free;
    end;

end;

procedure TfraOPDReport.at_ipd_fin_check_stsExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  FrmPrtFinipdCheckSTS := TFrmPrtFinipdCheckSTS.Create(self);
  FrmPrtFinipdCheckSTS.de_date.Date := now;
  FrmPrtFinipdCheckSTS.de_todate.Date := now;
  with FrmPrtFinipdCheckSTS do
    try
      if FrmPrtFinipdCheckSTS.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ Discharge  '+
              FormatDateTime('dd/mm/yyyy', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_todate.Date)+ ''' as sts '+
              'from dummy '+
              'where T=''T''';

        s2 := 'select * from fin_banlance where pb_cmp_cd='''+user.pb_cmp_cd+''' '
           +'and ip_dischr_date between '+QtdBDMY_WO_TIME(de_date.Date, ' and ')+QtdBDMY_WO_TIME(de_todate.Date, ' ')+' '
           +'order by ';

        if (FrmPrtFinipdCheckSTS.CheckBox1.Checked) then
          s2 := s2+' ip_adm_to_dep  ';

        if (FrmPrtFinipdCheckSTS.CheckBox2.Checked) then
          s2 := s2+' order2 ';

        //ShowMessage('XXXXX');
        if FileExists(path+F_REPORT_PATH+'Fin_ipd_Check_STS.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'Fin_ipd_Check_STS.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('ค้นหา Report '+path+F_REPORT_PATH+'Fin_ipd_Check_STS.rtm ไม่พบ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmFinNotClose.Free;
    end;

end;

procedure TfraOPDReport.at_card_depositExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmDepositReport := TfrmDepositReport.Create(self);
  MISC.RemoteServer := dm_master.socket_conn;
  try
    frmDepositReport.cb_all.Visible := false;
    if frmDepositReport.ShowModal=id_ok then
    begin
      s1 :=
        'select '' ตั้งแต่วันที่ '+FormatDateTime('dd/mm/yyyy', frmDepositReport.de_start.Date)+' ถึง '+
        FormatDateTime('dd/mm/yyyy', frmDepositReport.de_end.Date)+ ''' as sts '+
        'from dummy '+
        'where T=''T''';

      {s2 :=
          'select a.op_hn, a.ip_an, a.fn_deposit_no, '+
          '(d.pb_pfx_des||'' ''||d.op_name||'' ''||d.op_sname) as ptname, '+
          '(select case when sum(fn_deposit_amt) is null then 0 else sum(fn_deposit_amt) end from fnt_detail_deposit where fn_deposit_no=a.fn_deposit_no) as fn_deposit_amt, '+
          '(select case when sum(fn_deposit_amt) is null then 0 else sum(fn_deposit_amt) end from fnt_pay_deposit where (fn_deposit_no=a.fn_deposit_no) and (fn_deposit_sts='''')) as fn_deposit '+
          'from fnt_head_deposit a '+
          'left join opm_pt d on(d.op_hn=a.op_hn) '+
          'where a.fn_deposit_dt between '+QtdBDMY(frmDepositReport.de_start.Date, '00:00:00', ' and ')+
          QtdBDMY(frmDepositReport.de_end.Date, '23:59:59', ' ');
      }
      s2 :=
          'select a.fn_deposit_dt, '+
          'b.ip_an, '+
          'a.op_hn, '+
          'a.fn_deposit_no, (d.pb_pfx_des||'' ''||d.op_name||'' ''||d.op_sname) as ptname, '+
          'a.FN_DEPOSIT_AMT '+
          'from fnt_detail_deposit a '+
          'left join opm_pt d on(d.op_hn=a.op_hn) '+
          'left join fnt_head_deposit b on(b.fn_deposit_no=a.fn_deposit_no and a.pb_cmp_cd=b.pb_cmp_cd) '+
          'where a.fn_deposit_dt between '+QtdBDMY(frmDepositReport.de_start.Date, '00:00:00', ' and ')+
          QtdBDMY(frmDepositReport.de_end.Date, '23:59:59', ' and a.pb_cmp_cd=''')+user.pb_cmp_cd+'''';

      if FileExists(path+F_REPORT_PATH+'FIN_IP_DEPOSIT.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'FIN_IP_DEPOSIT.rtm');
        PRT.PRT := PChar('FIN01_PRT');
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'FIN_IP_DEPOSIT.rtm ไม่เจอ', mtError, [mbOK], 0);
        exit;
      end;
      PRT.caption := PRT.AFile;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := Pchar(s2);
      PRT.DeviceType := 'Screen';
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmDepositReport.Free;
  end;
end;

procedure TfraOPDReport.at_listdocnoExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if frmListDocno=nil then
  begin
    frmListDocno := TfrmListDocno.Create(self);    
  end;  
  MISC.RemoteServer := dm_master.socket_conn;
  try
    if not frmListDocno.RunFirst then
    begin
      frmListDocno.RunFirst := true;
      frmListDocno.de_start.Date := dm_master.GetDateTime;
      frmListDocno.de_end.Date := frmListDocno.de_start.Date;
    end;
    if frmListDocno.ShowModal=id_ok then
    begin
        s1 :=
          'select '' ตั้งแต่วันที่ '+FormatDateTime('dd/mm/yyyy', frmListDocno.de_start.Date)+' ถึง '+
          FormatDateTime('dd/mm/yyyy', frmListDocno.de_end.Date)+ ''' as sts, ''โรงพยาบาลในเครือกล้วยน้ำไท'' as Title '+
          'from pbm_cmp '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+'''';

      s2 := 'select * from v_prt_listdocno where 1=1 ';
      if not frmListDocno.cb_selectall.Checked then
        S2 := S2+'and pb_cmp_cd='''+frmListDocno.e_hospital_cd.Text+''' ';

      s2 := s2+'and FN_DOC_DATE between '+QtdBDMY(frmListDocno.de_start.Date, '00:00:00', ' and ')+
          QtdBDMY(frmListDocno.de_end.Date, '00:00:00', ' order by PB_CMP_CD, op_vt_date, OP_VT_NO, OP_ASGN_NO, FN_DOC_DATE');

      if FileExists(path+F_REPORT_PATH+'FIN_LIST_DOCNO.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'FIN_LIST_DOCNO.rtm');
        PRT.PRT := PChar('FIN01_PRT');
      end
      else
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'FIN_LIST_DOCNO.rtm');
        MessageDlg('หา Report '+path+F_REPORT_PATH+'FIN_LIST_DOCNO.rtm ไม่เจอ', mtError, [mbOK], 0);
        PRT.PRT := PChar('FIN01_PRT');
        //exit;
      end;
      PRT.caption := PRT.AFile;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := Pchar(s2);
      PRT.DeviceType := 'Screen';
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    //frmDepositReport.Free;
  end;
end;

procedure TfraOPDReport.at_NHSODetailExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2, s, t1: string;
  A: TStringList;
  i: integer;
begin
  fraNHSODetail := TfraNHSODetail.Create(self);
  fraNHSODetail.Caption := 'ค่าใช้จ่ายที่จะส่งเข้า สปสช.';
  with fraNHSODetail do
  begin
    try
      if fraNHSODetail.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_todate.Date)+ ''' as sts, ''ค่าใช้จ่ายที่จะส่งเข้า สปสช.'' as op_sts '+
              'from pbm_cmp '+
              'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ');
        s := '';
        if trim(cb_doc_type.Text)<>'' then
        begin
          s := s+' and fn_doc_type='+QtdStr(cb_doc_type.Text, ' ');
        end;

        if cb_state.Checked then
        begin
          if trim(e_ar_cd.Text)<>'' then
          begin
            s := s + ' and ar_cd like '+QtdStr(e_ar_cd.Text, ' ');
          end;
        end
        else
        begin
          if trim(cb_ar.Text)<>'' then
          begin
            s := s + ' and ar_cd='+QtdStr(cb_ar.Text, ' ');
          end;
        end;

        if cb_state.Checked then
        begin
          t1 := '';
          A := TStringList.Create;
          try
            A.Delimiter := ',';
            A.DelimitedText := trim(e_rigth_cd.Text);
            t1 := A[0];
            for i := 1 to A.Count-1 do
            begin
              t1 := t1+''', '''+ A[i];
            end;
          finally
            A.Free;
          end;
          if t1<>'' then
          begin
            s := s+' and FN_PAY_CD in ('''+t1+''')';
          end;
        end
        else
        begin
          if trim(cb_rigth.Text)<>'' then
          begin
            s := s+' and FN_PAY_CD='+QtdStr(cb_rigth.Text, '');
          end;
        end;

        s2 := 'select * from prt_nhsodetail where pb_cmp_cd='+
          QtdStr(user.pb_cmp_cd, ' and FN_DOC_DATE between ')+
          QtdBDMY(de_date.Date, '00:00:00',' and ')+
          QtdBDMY(de_todate.Date, '00:00:00', ' ')+s+' order by FN_DOC_DATE';

        if fraNHSODetail.cbPrintExcel.Checked then
        begin
          if sdSave.Execute then
          begin
            s2 := 'select op_asgn_date, op_id_no, op_hn_local, ip_an, fn_doc_date, fn_doc_no, ages, ar_cd, name, pay, fn_pay_cd from prt_nhsodetail where pb_cmp_cd='+
              QtdStr(user.pb_cmp_cd, ' and FN_DOC_DATE between ')+
              QtdBDMY(de_date.Date, '00:00:00',' and ')+
              QtdBDMY(de_todate.Date, '00:00:00', ' ')+s+' order by FN_DOC_DATE';
            InsertToSpreadBookExec(s2, sdSave.FileName, 'HISCompareBPPDSTempPlate.xls');
            ShowMessage('จัดเก็บเรียบร้อยแล้ว');
          end;
          exit;
        end;

        if FileExists(path+F_REPORT_PATH+'fin_NHSODetail.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_NHSODetail.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          PRT.AFile := '';
          PRT.PRT := PChar('FIN01_PRT');
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmArrears.Free;
    end;
  end;
end;

procedure TfraOPDReport.bCheckBalanceByDateFINClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  PrtCheckFinnanceOPD := TPrtCheckFinnanceOPD.Create(self);
  PrtCheckFinnanceOPD.Caption := 'ผู้ป่วยที่ชำระค่าใช้จ่ายเรียงตามรหัส AR ตามวันที่ใบยาเรียงตามเลขที่เอกสาร';
  PrtCheckFinnanceOPD.de_date.Date := now;
  PrtCheckFinnanceOPD.de_todate.Date := now;
  with PrtCheckFinnanceOPD do
    try
      if PrtCheckFinnanceOPD.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_todate.Date)+ ''' as sts, ''ผู้ป่วยที่ชำระค่าใช้จ่ายเรียงตามรหัส AR ตามวันที่ใบยาเรียงตามเลขที่เอกสาร'' as op_sts '+
              'from dummy '+
              'where T=''T''';

        if Trim(cb_doc_type.Text)='' then
        begin
          s2 := 'select * from v_check_finance where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and fn_doc_date between ')+
            QtdBDMY(de_date.Date, '00:00:00',' and ')+
            QtdBDMY(de_todate.Date, '00:00:00', ' order by fn_doc_date, ar_cd, op_asgn_date, fn_doc_type, fn_doc_no ');
        end
        else
        begin
          s2 := 'select * from v_check_finance where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and fn_doc_date between ')+
            QtdBDMY(de_date.Date, '00:00:00',' and ')+
            QtdBDMY(de_todate.Date, '00:00:00', ' and fn_doc_type=')+QtdStr(cb_doc_type.Text, ' order by fn_doc_date, ar_cd, op_asgn_date, fn_doc_type, fn_doc_no ');
        end;
        if FileExists(path+F_REPORT_PATH+'check_finance_opd_by_fin_date.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'check_finance_opd_by_fin_date.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('หา Report '+path+F_REPORT_PATH+'check_finance_opd_by_fin_date.rtm ไม่เจอ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      PrtCheckFinnanceOPD.Free;
    end;
end;

procedure TfraOPDReport.bCheckBalanceClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  PrtCheckFinnanceOPD := TPrtCheckFinnanceOPD.Create(self);
  PrtCheckFinnanceOPD.Caption := 'ผู้ป่วยที่ชำระค่าใช้จ่ายเรียงตามรหัส AR ตามวันที่ใบยา';
  //FrmArrears.Caption := 'ผู้ป่วยที่ยังค้างชำระเรียงตามรหัส AR';
  PrtCheckFinnanceOPD.de_date.Date := now;
  PrtCheckFinnanceOPD.de_todate.Date := now;
  with PrtCheckFinnanceOPD do
    try
      if PrtCheckFinnanceOPD.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_todate.Date)+ ''' as sts, ''ผู้ป่วยที่ชำระค่าใช้จ่ายเรียงตามรหัส AR ตามวันที่ใบยา'' as op_sts '+
              'from dummy '+
              'where T=''T''';

        if RadioGroup1.ItemIndex = 0 then
        begin
          if Trim(cb_doc_type.Text)='' then
          begin
            s2 := 'select * from v_check_finance where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and OP_ASGN_DATE between ')+
              QtdBDMY(de_date.Date, '00:00:00',' and ')+
              QtdBDMY(de_todate.Date, '00:00:00', ' order by ar_cd, op_asgn_date, fn_doc_type, fn_doc_no ');
          end
          else
          begin
            s2 := 'select * from v_check_finance where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and OP_ASGN_DATE between ')+
              QtdBDMY(de_date.Date, '00:00:00',' and ')+
              QtdBDMY(de_todate.Date, '00:00:00', ' and fn_doc_type=')+QtdStr(cb_doc_type.Text, ' order by ar_cd, op_asgn_date, fn_doc_type, fn_doc_no ');
          end;
        end
        else
        begin
          if Trim(cb_doc_type.Text)='' then
          begin
            s2 := 'select * from v_check_finance where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and FN_DOC_DATE between ')+
              QtdBDMY(de_date.Date, '00:00:00',' and ')+
              QtdBDMY(de_todate.Date, '00:00:00', ' order by ar_cd, op_asgn_date, fn_doc_type, fn_doc_no ');
          end
          else
          begin
            s2 := 'select * from v_check_finance where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and FN_DOC_DATE between ')+
              QtdBDMY(de_date.Date, '00:00:00',' and ')+
              QtdBDMY(de_todate.Date, '00:00:00', ' and fn_doc_type=')+QtdStr(cb_doc_type.Text, ' order by ar_cd, op_asgn_date, fn_doc_type, fn_doc_no ');
          end;
        end;
        if FileExists(path+F_REPORT_PATH+'check_finance_opd.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'check_finance_opd.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('หา Report '+path+F_REPORT_PATH+'check_finance_opd.rtm ไม่เจอ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      PrtCheckFinnanceOPD.Free;
    end;
end;

procedure TfraOPDReport.bCheckNoPayFinClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  PrtCheckFinnanceOPD := TPrtCheckFinnanceOPD.Create(self);
  PrtCheckFinnanceOPD.cxTextEdit1.Enabled := false;
  PrtCheckFinnanceOPD.Label3.Enabled := false;
  PrtCheckFinnanceOPD.cb_doc_type.Enabled := false;
  PrtCheckFinnanceOPD.Caption := 'ผู้ป่วยที่ยังค้างชำระค่าใช้จ่ายเรียงตามรหัส AR ตามวันที่ใบยา';
  PrtCheckFinnanceOPD.de_date.Date := now;
  PrtCheckFinnanceOPD.de_todate.Date := now;
  with PrtCheckFinnanceOPD do
    try
      if PrtCheckFinnanceOPD.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_todate.Date)+ ''' as sts, ''ผู้ป่วยที่ยังค้างชำระค่าใช้จ่ายเรียงตามรหัส AR ตามวันที่ใบยา'' as op_sts '+
              'from dummy '+
              'where T=''T''';

        if RadioGroup1.ItemIndex = 0 then
        begin
        s2 := 'select * from v_check_nonPayFin where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and OP_ASGN_DATE between ')+
            QtdBDMY(de_date.Date, '00:00:00',' and ')+
            QtdBDMY(de_todate.Date, '00:00:00', ' order by ar_cd, op_asgn_date');
        end
        else
        begin
        s2 := 'select * from v_check_nonPayFin where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and FN_DOC_DATE between ')+
            QtdBDMY(de_date.Date, '00:00:00',' and ')+
            QtdBDMY(de_todate.Date, '00:00:00', ' order by ar_cd, op_asgn_date');
        end;
        if FileExists(path+F_REPORT_PATH+'check_notpayfinance_opd.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'check_notpayfinance_opd.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('หา Report '+path+F_REPORT_PATH+'check_notpayfinance_opd.rtm ไม่เจอ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      PrtCheckFinnanceOPD.Free;
    end;
end;

procedure TfraOPDReport.bFinSummaryByARcodeClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2, ss, s3, s4, s5: string;
  FinancePaidAmount: double;
  V: OleVariant;
begin
  frmFinanceSummaryOPDByAccountingReceivableCode := TfrmFinanceSummaryOPDByAccountingReceivableCode.create(self);
  frmFinanceSummaryOPDByAccountingReceivableCode.Caption := 'ใบสรุปค่าใช้จ่ายตามบริษัท AR';
  frmFinanceSummaryOPDByAccountingReceivableCode.de_date.Date := now;
  frmFinanceSummaryOPDByAccountingReceivableCode.de_todate.Date := now;
  frmFinanceSummaryOPDByAccountingReceivableCode.de_AssignDate.Date := now;
  with frmFinanceSummaryOPDByAccountingReceivableCode do
    try
      if frmFinanceSummaryOPDByAccountingReceivableCode.ShowModal=id_ok then
      begin
        if rb_byAssign.Checked then
        begin
          cds_update.Close;
          cds_update.CommandText := 'select sum(fn_paid_amt) as fn_paid_amt from v_sum_finance_asgn where pb_cmp_cd='+
          QtdStr(user.pb_cmp_cd, ' and ar_cd=')+
          QtdStr(cb_ar.Text, ' and fn_doc_type=')+
          QtdStr(cb_doc_type,' and OP_ASGN_DATE between ')+
          QtdBDMY(de_date.Date, '00:00:00',' and ')+
          QtdBDMY(de_todate.Date, '00:00:00', ' ');
//          QtdBDMY(de_todate.Date, '00:00:00', ' order by ar_cd, op_asgn_date, fn_doc_type ');
          cds_update.Open;
          FinancePaidAmount := cds_update.FieldByName('fn_paid_amt').AsFloat;
          cds_update.Close;
        end
        else
        begin
          cds_update.Close;
          cds_update.CommandText := 'select sum(fn_paid_amt) fn_paid_amt from v_sum_finance_doc where pb_cmp_cd='+
          QtdStr(user.pb_cmp_cd, ' and ar_cd=')+
          QtdStr(cb_ar.Text, ' and fn_doc_type=')+
          QtdStr(cb_doc_type, ' and FN_DOC_DATE between ')+
          QtdBDMY(de_date.Date, '00:00:00',' and ')+
          QtdBDMY(de_todate.Date, '00:00:00', ' ');
          cds_update.Open;
          FinancePaidAmount := cds_update.FieldByName('fn_paid_amt').AsFloat;
          cds_update.Close;
        end;
        if rb_runable.Checked then
        begin
          V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, 'FN_SUMMARY_AR', 'YYYYNNNNNN']));
          s4 := FormatDateTime('dd/mm/yyyy', dm_master.GetDateTime);
          ss := trim(VarToStr(V[0]));
        end
        else
        begin
          s4 := FormatDateTime('dd/mm/yyyy', de_doc_date.Date);
          ss := trim(e_doc_no.Text);
        end;
        s5 := FormatDateTime('dd/mm/yyyy', de_AssignDate.Date);
        s3 := BathStrThai(FinancePaidAmount);
        s1 := 'select a.*, '''+ss+''' as fn_doc_no, '''+s3+''' as amountText, '''+s4+''' as fn_doc_date, '''+
          user.pb_cmp_cd+''' as pb_cmp_cd, '''+s5+''' as AssignDate from vBCAR a where a.code='''+trim(cb_ar.Text)+'''';
        if rb_byAssign.Checked then
        begin
          s2 := 'select * from v_check_finance where pb_cmp_cd='+
          QtdStr(user.pb_cmp_cd, ' and ar_cd=')+
          QtdStr(cb_ar.Text, ' and fn_doc_type=')+
          QtdStr(cb_doc_type, ' and OP_ASGN_DATE between ')+
          QtdBDMY(de_date.Date, '00:00:00',' and ')+
          QtdBDMY(de_todate.Date, '00:00:00', ' order by ar_cd, op_asgn_date, fn_doc_type, fn_doc_no ');
        end
        else
        begin
          s2 := 'select * from v_check_finance where pb_cmp_cd='+
          QtdStr(user.pb_cmp_cd, ' and ar_cd=')+
          QtdStr(cb_ar.Text, ' and fn_doc_type=')+
          QtdStr(cb_doc_type, ' and FN_DOC_DATE between ')+
          QtdBDMY(de_date.Date, '00:00:00',' and ')+
          QtdBDMY(de_todate.Date, '00:00:00', ' order by ar_cd, FN_DOC_DATE, fn_doc_type, fn_doc_no ');
        end;

        if FileExists(path+F_REPORT_PATH+'SummaryByAR.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'SummaryByAR.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('หา Report '+path+F_REPORT_PATH+'SummaryByAR.rtm ไม่เจอ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      frmFinanceSummaryOPDByAccountingReceivableCode.Free;
    end;
end;

procedure TfraOPDReport.bFinSummaryByARcodeSelectedClick(Sender: TObject);
begin
  FinanceSummaryByARcodeSelected := TFinanceSummaryByARcodeSelected.Create(nil);
  try
    FinanceSummaryByARcodeSelected.ShowModal;
  finally
    FinanceSummaryByARcodeSelected.Free;
  end;
end;

procedure TfraOPDReport.b_ipd_nocontactClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  FrmArrears := TFrmArrears.Create(self);
  FrmArrears.Caption := 'ผู้ป่วย IPD ที่ยังค้างชำระ';
  FrmArrears.de_date.Date := now;
  FrmArrears.de_todate.Date := now;
  with FrmArrears do
    try
      if FrmArrears.ShowModal=id_ok then
      begin
        s1 := 'select '' ตั้งแต่วันที่ '+
              FormatDateTime('dd/mm/yyyy', de_date.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', de_todate.Date)+ ''' as sts, ''ผู้ป่วย IPD ที่ยังค้างชำระ'' as op_sts '+
              'from dummy '+
              'where T=''T''';

        {s2 := 'select * from opd_banlancezing2 where pb_cmp_cd ='+QtdStr(user.pb_cmp_cd, ' and op_vt_date between ')+
                QtdBDMY(de_date.Date, '00:00:00',' and ')+
                QtdBDMY(de_todate.Date, '00:00:00', ' order by op_vt_no');}
        s2 := 'select * from fin_ip_rpt1 where ip_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and show_sts=''Y'' and ip_adm_date between ')+
          QtdBDMY(de_date.Date, '00:00:00',' and ')+
          QtdBDMY(de_todate.Date, '00:00:00', ' and pay>0.5 order by ip_an');

        if FileExists(path+F_REPORT_PATH+'fin_ipd_arrears_acc.rtm') then
        begin
          PRT.AFile := PChar(path+F_REPORT_PATH+'fin_ipd_arrears_acc.rtm');
          PRT.PRT := PChar('FIN01_PRT');
        end
        else
        begin
          MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_ipd_arrears_acc.rtm ไม่เจอ', mtError, [mbOK], 0);
          exit;
        end;
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PCHAR(s1);
        PRT.command_str2 := Pchar(s2);
        PRT.caption := PRT.AFile;
        PRT.DeviceType := 'Screen';
        dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
      end;
    finally
      FrmArrears.Free;
    end;
end;

procedure TfraOPDReport.b_Summary_Finnace_ReportsClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2: string;
begin
  FrmFinanceReport331 := TFrmFinanceReport331.Create(self);
  try
    FrmFinanceReport331.Caption := '33. Summary Finnace Reports';
    if FrmFinanceReport331.ShowModal=id_ok then
    begin
      s1 := 'select * from v_shl_detail where pb_cmp_cd='
        +QtdStr(user.pb_cmp_cd, ' and fn_doc_date between ')
        +QtdBDMY_WO(FrmFinanceReport331.de_date.Date, ' and ')
        +QtdBDMY_WO(FrmFinanceReport331.de_dateto.Date, ' ');
      if FrmFinanceReport331.cb_checkdischange.Checked then
      begin
        s1 := s1+' and fn_pay_sts<>''''';
      end;

      s1 := s1+' order by ip_an, fn_doc_no';

      MISC.App := Application;
      MISC.RemoteServer := cds_update.RemoteServer;
      MISC.User := user;
      PRT.PRT := PChar('');
      PRT.Company := Pchar('กล้วยน้ำไทย');
      PRT.Address :=  PChar('');
      PRT.DeviceType := 'Screen';
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.caption := PChar(path+F_REPORT_PATH+'fin_finance_detail_k.rtm');
      if FileExists(path+F_REPORT_PATH+'fin_finance_detail_k.rtm') then
      begin
        PRT.AFile := PCHAR(path+F_REPORT_PATH+'fin_finance_detail_k.rtm');
      end
      else
      begin
        PRT.AFile := PCHAR('');
      end;
      PRT.DeviceType := PChar('Screen');
      dm_prinserver.PrintServer(MISC, PRT, true,MainFrm.bb_option.Down);
        //PrintServer
    end;
  finally
    FrmFinanceReport331.free;
  end;
end;

end.
