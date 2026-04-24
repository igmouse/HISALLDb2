unit frmReprintUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxPCdxBarPopupMenu, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxPC, cxContainer, cxEdit, ComCtrls,
  dxCore, cxDateUtils, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxLabel, Menus, StdCtrls, cxButtons, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxRadioGroup, DBClient, dmMasterUnit, CommonKHS, cxCurrencyEdit,
  cxCheckBox, CommonDll, dmPrintUnit, MainUnit, ShlObj;

type
  TfrmReprint = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    de_start: TcxDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    de_end: TcxDateEdit;
    b_search: TcxButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    rb_opd: TcxRadioButton;
    rb_ipd: TcxRadioButton;
    t_lhn: TcxGridDBColumn;
    t_an: TcxGridDBColumn;
    t_DocumentNo: TcxGridDBColumn;
    t_patient: TcxGridDBColumn;
    t_amount: TcxGridDBColumn;
    t_cancel: TcxGridDBColumn;
    cds_search: TClientDataSet;
    ds_search: TDataSource;
    rb_all: TcxRadioButton;
    b_print: TcxButton;
    cds_sum: TClientDataSet;
    cb_select_t_e: TcxCheckBox;
    cb_preview: TcxCheckBox;
    cb_allprint: TcxCheckBox;
    e_folder: TcxTextEdit;
    cxLabel3: TcxLabel;
    b_folder: TcxButton;
    OpenDialog1: TOpenDialog;
    cb_print_pdf: TcxCheckBox;
    cxLabel4: TcxLabel;
    e_doc_no: TcxTextEdit;
    procedure b_searchClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure b_printClick(Sender: TObject);
    procedure b_folderClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Search;
    procedure PrintOPD;
    procedure PrintIPD;
  end;

var
  frmReprint: TfrmReprint;

implementation

{$R *.dfm}

{ TfrmReprint }

procedure TfrmReprint.PrintIPD;
var
  S, SS, SS_VAT: string;
  VAT_VALUES: double;
  MISC: TMISC;
  PRT: TPRT;
  //doc_no: TStringList;
begin

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if cds_search.FieldByName('fn_doc_type').AsString='001' then //ใบเสร็จรับเงิน
  begin
    if FileExists(path+F_REPORT_PATH+'FINIPD-REPEATED-001_reprint.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'FINIPD-REPEATED-001_reprint.rtm');
      //PRT.PRT := PChar('FIN01_PRT');
      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_RECEIVE);
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'FINIPD-REPEATED-001_reprint.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
  end;
  //if (SetDocType[i]='002') or (SetDocType[i]='003') then //ใบแจ้งหนี้    //ใบแจ้งค่าใช้จ่าย
  if (cds_search.FieldByName('fn_doc_type').AsString='002') then
  begin
   if FileExists(path+F_REPORT_PATH+'FINIPD-REPEATED-002_reprint.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'FINIPD-REPEATED-002_reprint.rtm');
      //PRT.PRT := PChar('FIN01_PRT');
      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_INVT);
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'FINIPD-REPEATED-002_reprint.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
  end;

  if (cds_search.FieldByName('fn_doc_type').AsString='003') then
  begin
   if FileExists(path+F_REPORT_PATH+'FINIPD-REPEATED-003_reprint.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'FINIPD-REPEATED-003_reprint.rtm');
      //PRT.PRT := PChar('FIN01_PRT');
      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_EXPENSES);
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'FINIPD-REPEATED-003_reprint.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
  end;

  ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
  //ss := 'select sum(fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+FormatFloat('0.00', INCLUDE_VAT)+')) as fn_paid_vat_amt from fnt_recept_detail '+
        'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_search.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_search.FieldByname('fn_doc_type').AsString+'''';
  cds_sum.Data := cds_sum.DataRequest(ss);

  if cb_select_t_e.Checked then
  begin
    SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    //SS_VAT := BathStrThai(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
  end
  else
  begin
    SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    //SS_VAT := BathStrEng(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
  end;
  //VAT_VALUES := cds_sum.FieldByName('fn_paid_vat_amt').AsFloat;
  cds_sum.Close;

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if cb_select_t_e.Checked then
  begin
    {ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
        'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
    cds_sum.Data := cds_sum.DataRequest(ss);
    SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    cds_sum.Close;}

    S :='"select char(a.fn_doc_date, local) as fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, char(d.ip_adm_date, local) as ip_adm_date, d.ip_adm_time, '+
    'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '+
    '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name1||'' ''||h.code) '+
    'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
    //SS+''' as CurStr, '''+SS_VAT+''' as CurStr_vat, '+FormatFloat('0.00', INCLUDE_VAT)+' as vat, '''+
    SS+''' as CurStr, '''+
    user.pb_user_des+''' as user_name, '+
    '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||d.ip_att_dr1||'']'') as DR_DES, '+
    'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, h.billaddress, x.PB_DEP_DES, d.IP_ADM_TO_RM, '+
    'char(d.ip_dischr_date, local) as ip_dischr_date, d.ip_dischr_time, char(date(a.pb_now), local)||'' ''||char(time(a.pb_now), local) as pb_now, '+
//    '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date '+
    '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date '+
    ', d.ip_misc_memo, b.op_id_no, h.taxno, GetUser(a.pb_cmp_cd, a.op_sale) as sale '+
    'from fnt_recept_head a '+
    'left join opm_pt b on(b.op_hn=a.op_hn) '+
    'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) '+
    'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join bcar h on(h.code=a.ar_cd) '+
    'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) '+
    'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
    'left join pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD and x.PB_DEP_CMP_CD=a.pb_cmp_cd) '+
    'where a.ip_an<>'''' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+
    cds_search.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+
    cds_search.FieldByname('fn_doc_type').AsString+''' and a.fn_doc_type<>''004'' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total '+
         'from fnt_recept_detail a '+
         'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type and a.fn_doc_date=:fn_doc_date order by double(b.fn_cd)"';
    MISC.App := Application;
    MISC.RemoteServer := cds_search.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end
  else
  begin
    {ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
        'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
    cds_sum.Data := cds_sum.DataRequest(ss);
    SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    cds_sum.Close; }

    S :='"select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, d.ip_adm_date, d.ip_adm_time, '+
    'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '+
    '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name2||'' ''||h.code) '+
    'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
    SS+''' as CurStr, '''+
    //SS+''' as CurStr, '''+SS_VAT+''' as CurStr_vat, '+FormatFloat('0.00', INCLUDE_VAT)+' as vat, '''+
    user.pb_user_des_e+''' as user_name, '+
    '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, '+
    'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.pb_now, h.billaddress, x.PB_DEP_DES, d.IP_ADM_TO_RM, '+
    'd.ip_dischr_date, d.ip_dischr_time, a.pb_now, '+
//    '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date '+
    '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date '+
    ', d.ip_misc_memo, b.op_id_no, h.taxno, GetUser(a.pb_cmp_cd, a.op_sale) as sale '+
    'from fnt_recept_head a '+
    'left join opm_pt b on(b.op_hn=a.op_hn) '+
    'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) '+
    'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join bcar h on(h.code=a.ar_cd) '+
    'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) '+
    'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
    'left join pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD and x.PB_DEP_CMP_CD=a.pb_cmp_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_search.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+cds_search.FieldByname('fn_doc_type').AsString+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total '+
         'from fnt_recept_detail a '+
         'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type order by double(b.fn_cd)"';
    MISC.App := Application;
    MISC.RemoteServer := cds_search.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end;

  PRT.caption := PChar(cds_search.FieldByName('FN_DOC_NO').AsString+' IPD '+
    FormatDateTime('yyyy-mm-dd', cds_search.FieldByName('FN_DOC_DATE').AsDateTime)+' AN '+
    cds_search.FieldByName('ip_an').AsString+'-'+cds_search.FieldByName('FN_DOC_TYPE').AsString);
  if cb_print_pdf.Checked then
  begin
    dm_prinserver.NestPrintServerReprint(e_folder.Text, MISC, PRT, true, MainFrm.bb_option.Down);
  end
  else
  begin
    if cb_preview.Checked then
      PRT.DeviceType := 'Printer'
    else
      PRT.DeviceType := 'Screen';
    dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
  end;
end;


procedure TfrmReprint.PrintOPD;
var
  S, SS, SS_VAT: string;
  MISC: TMISC;
  PRT: TPRT;
  STR: string;
  VAT: double;
  //doc_no: TStringList;
begin
  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  ss := 'select sum(fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+
  FormatFloat('0.00', 0)+')) as fn_paid_vat_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_search.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_search.FieldByname('fn_doc_type').AsString+'''';
  cds_sum.Data := cds_sum.DataRequest(ss);
  {ss := 'select sum(a.fn_paid_amt) as fn_paid_amt, '+
        '(case when b.fn_vat_extent=''N'' then a.fn_paid_amt when b.fn_vat_extent=''I'' then a.fn_paid_amt '+
        'when b.fn_vat_extent=''E'' then (a.fn_paid_amt+(a.fn_paid_amt*b.fn_vat/100)) end) as fn_paid_vat_amt '+
        'from fnt_recept_detail a left join fnt_recept_head b on(b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type and b.pb_cmp_cd=a.pb_cmp_cd) '+
        'where b.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and b.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' '+
        ' group by b.fn_vat_extent, a.fn_paid_amt, b.fn_vat ';}
  cds_sum.Data := cds_sum.DataRequest(ss);
  if cb_select_t_e.Checked then
  begin
    SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    SS_VAT := BathStrThai(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
  end
  else
  begin
    SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    SS_VAT := BathStrEng(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
  end;
  cds_sum.Close;

  if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-001_reprint.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-001_reprint.rtm');
    if DefaultPRT.PRT_OPD_FN_RECEIVE<>'' then
      PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE)
    else
      PRT.PRT := nil;
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-001_reprint.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  if cb_select_t_e.Checked then
  begin
    {ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
    cds_sum.Data := cds_sum.DataRequest(ss);
    SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    cds_sum.Close;}

    S := ' "select char(a.fn_doc_date, local) as fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '+
      'char(c.op_vt_date, local) as op_vt_date, c.op_vt_time, '+
      '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1) as ar, h.billaddress, '+
      'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
      SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, '+
      'char(date(a.pb_now), local)||'' ''||char(time(a.pb_now), local) as pb_now, z.pb_dep_des,'''+
      user.pb_user_des+''' as user_name, '''+SS_VAT+''' as CurStr_vat, a.fn_vat, a.fn_vat_extent, b.op_id_no, h.taxno '+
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
      //'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
      //'left join emm_employee em on(em.em_cmp_cd=u.pb_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
      'left join emm_employee em on(em.em_cmp_cd=u.em_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
      'where a.ip_an='''' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_search.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+
        cds_search.FieldByname('fn_doc_type').AsString+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, '+
           'a.fn_disc_amt, (a.fn_paid_amt) as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type order by double(b.fn_cd)"';


    MISC.App := Application;
    MISC.RemoteServer := cds_search.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
    PRT.DeviceType := 'PDF';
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
      STR+''' as user_name , '''+SS_VAT+''' as CurStr_vat, a.fn_vat, a.fn_vat_extent, b.op_id_no, h.taxno '+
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
      //'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
      //'left join emm_employee em on(em.em_cmp_cd=u.pb_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
      'left join emm_employee em on(em.em_cmp_cd=u.em_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
      'where a.ip_an='''' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_search.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+
        cds_search.FieldByname('fn_doc_type').AsString+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, '+
           '(a.fn_paid_amt) as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type and a.fn_doc_date=:fn_doc_date order by double(b.fn_cd)"';
    MISC.App := Application;
    MISC.RemoteServer := cds_search.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
    PRT.DeviceType := 'PDF';
  end;
  PRT.caption := PChar(cds_search.FieldByName('FN_DOC_NO').AsString+' OPD '+FormatDateTime('yyyy-mm-dd', cds_search.FieldByName('FN_DOC_DATE').AsDateTime)
    +' HN '+cds_search.FieldByName('op_hn_local').AsString+'-'+cds_search.FieldByName('FN_DOC_TYPE').AsString);
  if cb_print_pdf.Checked then
  begin
     dm_prinserver.NestPrintServerReprint(e_folder.Text, MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked)
  end
  else
  begin
    if cb_preview.Checked then
      PRT.DeviceType := 'Printer'
    else
      PRT.DeviceType := 'Screen';
    dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
  end;
end;


procedure TfrmReprint.b_folderClick(Sender: TObject);
begin
  with TFileOpenDialog.Create(nil) do
  try
    Options := [fdoPickFolders];
    DefaultFolder := e_folder.Text;
    if Execute then
    begin
      e_folder.Text := FileName;
    end;
  finally
    Free;
  end;
end;

procedure TfrmReprint.b_printClick(Sender: TObject);
  procedure print;
  begin
    if trim(cds_search.FieldByName('ip_an').AsString)='' then
    begin
      PrintOPD;
    end
    else
    begin
      PrintIPD;
    end;
  end;
begin
  if not cds_search.Active then
    exit;
  if cb_allprint.Checked then
  begin
    cds_search.First;
    while not cds_search.eof do
    begin
      Application.ProcessMessages;
      print;
      cds_search.Next;
    end;
  end
  else
  begin
    print;
  end;
end;

procedure TfrmReprint.b_searchClick(Sender: TObject);
begin
  Search;
end;

procedure TfrmReprint.FormCreate(Sender: TObject);
var
  //P: array [0..255] of WideChar;
  s:String;
begin
  de_start.Date := now;
  de_end.Date := now;
  SHGetSpecialFolderPath(Handle, Pchar(s), CSIDL_COMMON_DOCUMENTS, true);
  //s := P;
  e_folder.Text := s;
end;

procedure TfrmReprint.Search;
begin
//  cds_search.Close;
//  cds_search.CommandText := 'select * from v_fn_doc_date where pb_cmp_cd='''+user.pb_cmp_cd+
//    ''' and fn_doc_type=''001'' and fn_doc_date between '+QtdBDMY_WO_TIME(de_start.Date, ' and ')+
//    QtdBDMY_WO_TIME(de_end.Date, ' order by  pb_cmp_cd, FN_DOC_DATE, FN_DOC_TYPE, FN_DOC_NO;');
//  cds_search.Open;
  cds_search.Close;
  if rb_all.Checked then
  begin
    if trim(e_doc_no.Text)='' then
    begin
      cds_search.CommandText := 'select * from v_fn_doc_date where pb_cmp_cd='''+user.pb_cmp_cd+
          ''' and fn_doc_type=''001'' and fn_doc_date between '+QtdBDMY_WO_TIME(de_start.Date, ' and ')+
          QtdBDMY_WO_TIME(de_end.Date, ' ');
    end
    else
    begin
      cds_search.CommandText := 'select * from v_fn_doc_date where pb_cmp_cd='''+user.pb_cmp_cd+
          ''' and fn_doc_type=''001'' and fn_doc_no='''+trim(e_doc_no.Text)+'''';
    end;
  end;
  if rb_opd.Checked then
  begin
    if trim(e_doc_no.Text)='' then
    begin
      cds_search.CommandText := 'select * from v_fn_doc_date where pb_cmp_cd='''+user.pb_cmp_cd+
        ''' and fn_doc_type=''001'' and fn_doc_date between '+QtdBDMY_WO_TIME(de_start.Date, ' and ')+
        QtdBDMY_WO_TIME(de_end.Date, ' and ip_an='''' ');
    end
    else
    begin
      cds_search.CommandText := 'select * from v_fn_doc_date where pb_cmp_cd='''+user.pb_cmp_cd+
        ''' and fn_doc_type=''001'' and fn_doc_no='''+trim(e_doc_no.Text)+''' and ip_an='''' ';
    end;
  end;

  if rb_ipd.Checked then
  begin
    if trim(e_doc_no.Text)='' then
    begin
      cds_search.CommandText := 'select * from v_fn_doc_date where pb_cmp_cd='''+user.pb_cmp_cd+
        ''' and fn_doc_type=''001'' and fn_doc_date between '+QtdBDMY_WO_TIME(de_start.Date, ' and ')+
        QtdBDMY_WO_TIME(de_end.Date, ' and ip_an<>'''' ');
    end
    else
    begin
      cds_search.CommandText := 'select * from v_fn_doc_date where pb_cmp_cd='''+user.pb_cmp_cd+
        ''' and fn_doc_type=''001'' and fn_doc_no='''+trim(e_doc_no.Text)+''' and ip_an<>'''' ';
    end;
  end;

  cds_search.CommandText := cds_search.CommandText + ' order by  pb_cmp_cd, FN_DOC_DATE, FN_DOC_TYPE, FN_DOC_NO;';
  cds_search.Open;
end;

end.
