unit DocumentFNIPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxLookAndFeelPainters,
  StdCtrls, cxButtons, cxPC, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, DBClient, ExtCtrls, cxLookAndFeels,
  cxContainer, cxTextEdit, CommonKHS, MConnect, SConnect, Grids, DBGrids,
  cxCurrencyEdit, siComp, cxCheckBox, CommonDll, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator,
  cxPCdxBarPopupMenu, StrUtils, FinanceCancelUnit, FrmDocumentPayUnit;

type
  TDocumentFNIPDFrm = class(TForm)
    g_headDBTableView1: TcxGridDBTableView;
    g_headLevel1: TcxGridLevel;
    g_head: TcxGrid;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    b_cancel: TcxButton;
    b_print_document: TcxButton;
    b_close: TcxButton;
    cds_head: TClientDataSet;
    ds_head: TDataSource;
    cds_detail: TClientDataSet;
    ds_detail: TDataSource;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    e_hn: TcxTextEdit;
    Label1: TLabel;
    e_name: TcxTextEdit;
    Label2: TLabel;
    e_local_hn: TcxTextEdit;
    Label3: TLabel;
    g_headDBTableView1Column1: TcxGridDBColumn;
    g_headDBTableView1Column2: TcxGridDBColumn;
    g_headDBTableView1Column3: TcxGridDBColumn;
    g_headDBTableView1Column4: TcxGridDBColumn;
    g_headDBTableView1Column5: TcxGridDBColumn;
    g_headDBTableView1Column6: TcxGridDBColumn;
    cds_update: TClientDataSet;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    siLang1: TsiLang;
    g_headDBTableView1Column7: TcxGridDBColumn;
    cxCancel: TcxStyle;
    cb_preview: TcxCheckBox;
    s: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxGridDBTableView1Column5: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cds_sum: TClientDataSet;
    cb_select: TcxCheckBox;
    Label4: TLabel;
    e_an: TcxTextEdit;
    bPrintAll: TcxButton;
    bSummaryUC: TcxButton;
    bSummarySSO: TcxButton;
    bSummery: TcxButton;
    b_print_or: TcxButton;
    g_headDBTableView1Column8: TcxGridDBColumn;
    g_headDBTableView1Column9: TcxGridDBColumn;
    b_rpt: TcxButton;
    b_pay_statement: TcxButton;
    cb_simb: TcxCheckBox;
    b_newsimb: TcxButton;
    procedure b_cancelClick(Sender: TObject);
    procedure b_print_documentClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure g_headDBTableView1StylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure bPrintAllClick(Sender: TObject);
    procedure bSummaryUCClick(Sender: TObject);
    procedure bSummarySSOClick(Sender: TObject);
    procedure bSummeryClick(Sender: TObject);
    procedure b_print_orClick(Sender: TObject);
    procedure g_headDBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure b_rptClick(Sender: TObject);
    procedure b_pay_statementClick(Sender: TObject);
    procedure b_print_document_simb(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    aresult: Boolean;
    CommandTextA, CommandTextB: string;
    fcds: TClientDataSet;
    procedure GetDB;
  end;

function DocumentFNIPDExec(cds: TClientDataSet): Boolean;

var
  ORSequence: integer;
  CodeKeyin: string;
  DrValue: double;

implementation

uses DMFinIPDUnit, dmMasterUnit, dmPrintUnit, MainUnit, frmPasswordUnit,
  ORChangeSequenceUnit;
{$R *.dfm}

function DocumentFNIPDExec(cds: TClientDataSet): Boolean;
var
  DocumentFNIPDFrm: TDocumentFNIPDFrm;
begin
  result := false;
  DocumentFNIPDFrm := TDocumentFNIPDFrm.Create(Application);
  with DocumentFNIPDFrm do
    try
      result := false;
      e_hn.Text := cds.fieldbyname('op_hn').AsString;
      e_local_hn.Text := cds.fieldbyname('op_hn_local').AsString;
      e_name.Text := cds.fieldbyname('ptname').AsString;
      e_an.Text := cds.fieldbyname('ip_an').AsString;
      fcds := cds;
      cds_head.RemoteServer := cds.RemoteServer;
      cds_head.ProviderName := 'dsp_nest';
      cds_update.RemoteServer := cds.RemoteServer;
      cds_update.ProviderName := 'dsp_cmd';
      aresult := false;
      { CommandTextA := '"select distinct rh.op_hn, rh.fn_doc_no, rs.pb_rec_des, ass.op_asgn_sts, dt.fn_doc_des, rtrim(ltrim(ar.firstname ||'' ''|| ar.name1)) as ar_name, rh.pb_user_now '+
        'from '+
        'fnt_recept_head rh '+
        'left join opt_assign ass on(ass.op_hn=rh.op_hn and ass.op_vt_date=rh.op_vt_date and ass.op_vt_no=rh.op_vt_no and ass.pb_cmp_cd=rh.pb_cmp_cd) '+
        'left join pbm_record_status rs on(rs.pb_rec_cd=ass.op_asgn_sts) '+
        'left join fnm_document_type dt on(dt.fn_doc_type=rh.fn_doc_type) '+
        'left join ar on (ar.code=rh.ar_cd) '+
        'where rh.op_hn='+QtdStr(e_hn.Text, '"');
        CommandTextA := CommandTextA+';"select fc.fn_desthi, rd.fn_paid_amt, rd.fn_doc_date, rd.fn_doc_no '+
        'from fnt_recept_detail rd left join fnm_code fc on (fc.fn_cd=rd.fn_cd) '+
        'where rd.fn_doc_no=:fn_doc_no "';
        cds_head.Data := cds_head.DataRequest(CommandTextA);
        cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]); }

      GetDB;
      DocumentFNIPDFrm.ShowModal;
      result := aresult;
    finally
      DocumentFNIPDFrm.Free;
    end;
end;

procedure TDocumentFNIPDFrm.bPrintAllClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  S: String;
begin
  try
    S := '"select * from HeadFinIPD where PB_CMP_CD=' + QtdStr(user.pb_cmp_cd,
      ' and ip_an=') + QtdStr(e_an.Text,
      ' order by pb_cmp_cd, fn_doc_no, fn_doc_date"');
    S := S +
      ';"select * from DetailFinIPDRecept where pb_cmp_cd=:pb_cmp_cd and ' +
      'fn_doc_type=:fn_doc_type and fn_doc_no=:fn_doc_no order by fn_cd"';
    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.user := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := PChar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
    PRT.DeviceType := 'Screen';
    PRT.caption := PChar('Screen');
    if FileExists(path + F_REPORT_PATH + 'FINIPDReceptALL.rtm') then
    begin
      PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPDReceptALL.rtm');
      // PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
    end
    else
    begin
      MessageDlg('หา Report ' + path + F_REPORT_PATH +
          'FINIPDReceptALL.rtm ไม่พบ', mtError, [mbOK], 0);
    end;
    dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down,
      true);
    // dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
  finally

  end;
end;

procedure TDocumentFNIPDFrm.bSummarySSOClick(Sender: TObject);
var
  S, SS, SS_VAT: string;
  VAT_VALUES: double;
  MISC: TMISC;
  PRT: TPRT;
begin
  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path + F_REPORT_PATH + 'FINIPD-SUMMARY-SSO.rtm') then
  begin
    PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD-SUMMARY-SSO.rtm');
    PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_RECEIVE);
  end
  else
  begin
    MessageDlg('ไม่พบ Report ' + path + F_REPORT_PATH +
        'FINIPD-SUMMARY-SSO.rtm', mtError, [mbOK], 0);
    exit;
  end;

  SS :=
    'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '
    + 'where pb_cmp_cd=''' + user.pb_cmp_cd +
    ''' and fn_doc_no=''' + cds_head.fieldbyname('fn_doc_no')
    .AsString + ''' and fn_doc_type=''' + cds_head.fieldbyname('fn_doc_type')
    .AsString + '''';
  cds_sum.Data := cds_sum.DataRequest(SS);

  if cb_select.Checked then
  begin
    SS := BathStrThai(cds_sum.fieldbyname('fn_paid_amt').AsFloat);
  end
  else
  begin
    SS := BathStrEng(cds_sum.fieldbyname('fn_paid_amt').AsFloat);
  end;
  cds_sum.Close;

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if cb_select.Checked then
  begin
    S :=
      '"select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, a.fn_doc_no_paper, d.ip_adm_date, d.ip_adm_time, '
      + 'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '
      +
      '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name1||'' ''||h.code) '
      + 'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, ''' + SS + ''' as CurStr, ''' + user.pb_user_des + ''' as user_name, ' + '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||d.ip_att_dr1||'']'') as DR_DES, ' + 'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.pb_now, h.billaddress, x.PB_DEP_DES, d.IP_ADM_TO_RM, ' + 'd.ip_dischr_date, d.ip_dischr_time, a.pb_now, ' +
    // '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date '+
      '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date ' + ', d.ip_misc_memo, b.op_id_no, h.taxno ' + 'from fnt_recept_head a ' + 'left join opm_pt b on(b.op_hn=a.op_hn) ' + 'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) ' + 'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) ' + 'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) ' + 'left join bcar h on(h.code=a.ar_cd) ' + 'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) ' + 'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) ' + 'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) ' + 'left join pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD and x.PB_DEP_CMP_CD=a.pb_cmp_cd) ' + 'where a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and a.fn_doc_no=''' + cds_head.fieldbyname('fn_doc_no').AsString + ''' and a.fn_doc_type=''' + cds_head.fieldbyname('fn_doc_type').AsString + ''' and a.fn_doc_type<>''004'' order by a.fn_doc_no "';

    S := S +
      ';"select a.fn_doc_no, c.fn_expgrp3_des as fn_summary_des, sum(a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, sum(a.fn_servchr_amt), '
      +
      'sum(a.fn_disc_amt), sum(a.fn_paid_amt) as fn_total ' + 'from fnt_recept_detail a ' + 'left join fnm_code b on (b.fn_cd=a.fn_cd) ' + 'left join fnm_expend_grp3 c on (c.fn_expgrp3_cd=b.fn_expgrp3_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type ' + 'group by a.fn_doc_no, c.fn_expgrp3_des "';

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.user := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := PChar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end
  else
  begin
    S :=
      '"select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, a.fn_doc_no_paper, d.ip_adm_date, d.ip_adm_time, '
      + 'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '
      +
      '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name2||'' ''||h.code) '
      + 'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, ''' + SS + ''' as CurStr, ''' + user.pb_user_des_e + ''' as user_name, ' + '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, ' + 'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.pb_now, h.billaddress, x.PB_DEP_DES, d.IP_ADM_TO_RM, ' + 'd.ip_dischr_date, d.ip_dischr_time, a.pb_now, ' +
    // '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date '+
      '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date ' + ', d.ip_misc_memo, b.op_id_no, h.taxno ' + 'from fnt_recept_head a ' + 'left join opm_pt b on(b.op_hn=a.op_hn) ' + 'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) ' + 'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) ' + 'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) ' + 'left join bcar h on(h.code=a.ar_cd) ' + 'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) ' + 'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) ' + 'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) ' + 'left join pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD and x.PB_DEP_CMP_CD=a.pb_cmp_cd) ' + 'where a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and a.fn_doc_no=''' + cds_head.fieldbyname('fn_doc_no').AsString + ''' and a.fn_doc_type=''' + cds_head.fieldbyname('fn_doc_type').AsString + ''' order by a.fn_doc_no "';

    S := S +
      ';"select a.fn_doc_no, c.fn_expgrp3_des as fn_summary_des, sum(a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, sum(a.fn_servchr_amt), '
      +
      'sum(a.fn_disc_amt), sum(a.fn_paid_amt) as fn_total ' + 'from fnt_recept_detail a ' + 'left join fnm_code b on (b.fn_cd=a.fn_cd) ' + 'left join fnm_expend_grp3 c on (c.fn_expgrp3_cd=b.fn_expgrp3_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type ' + 'group by a.fn_doc_no, c.fn_expgrp3_des "';

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.user := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := PChar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end;
  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
end;

procedure TDocumentFNIPDFrm.bSummaryUCClick(Sender: TObject);
var
  S, SS, SS_VAT: string;
  VAT_VALUES: double;
  MISC: TMISC;
  PRT: TPRT;
begin
  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if FileExists(path + F_REPORT_PATH + 'FINIPD-SUMMARY.rtm') then
  begin
    PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD-SUMMARY.rtm');
    PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_RECEIVE);
  end
  else
  begin
    MessageDlg('หา Report ' + path + F_REPORT_PATH +
        'FINIPD-SUMMARY.rtm ไม่เจอ', mtError,
      [mbOK], 0);
    exit;
  end;

  SS :=
    'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '
    + 'where pb_cmp_cd=''' + user.pb_cmp_cd +
    ''' and fn_doc_no=''' + cds_head.fieldbyname('fn_doc_no')
    .AsString + ''' and fn_doc_type=''' + cds_head.fieldbyname('fn_doc_type')
    .AsString + '''';
  cds_sum.Data := cds_sum.DataRequest(SS);

  if cb_select.Checked then
  begin
    SS := BathStrThai(cds_sum.fieldbyname('fn_paid_amt').AsFloat);
  end
  else
  begin
    SS := BathStrEng(cds_sum.fieldbyname('fn_paid_amt').AsFloat);
  end;
  cds_sum.Close;

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if cb_select.Checked then
  begin

    S :=
      '"select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, a.fn_doc_no_paper, d.ip_adm_date, d.ip_adm_time, '
      + 'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '
      +
      '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name1||'' ''||h.code) '
      + 'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, ''' + SS + ''' as CurStr, ''' + user.pb_user_des + ''' as user_name, ' + '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||d.ip_att_dr1||'']'') as DR_DES, ' + 'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.pb_now, h.billaddress, x.PB_DEP_DES, d.IP_ADM_TO_RM, ' + 'd.ip_dischr_date, d.ip_dischr_time, a.pb_now, ' +
    // '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date '+
      '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date ' + ', d.ip_misc_memo, b.op_id_no, h.taxno ' + 'from fnt_recept_head a ' + 'left join opm_pt b on(b.op_hn=a.op_hn) ' + 'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) ' + 'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) ' + 'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) ' + 'left join bcar h on(h.code=a.ar_cd) ' + 'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) ' + 'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) ' + 'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) ' + 'left join pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD and x.PB_DEP_CMP_CD=a.pb_cmp_cd) ' + 'where a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and a.fn_doc_no=''' + cds_head.fieldbyname('fn_doc_no').AsString + ''' and a.fn_doc_type=''' + cds_head.fieldbyname('fn_doc_type').AsString + ''' and a.fn_doc_type<>''004'' order by a.fn_doc_no "';

    S := S +
      ';"select a.fn_doc_no, c.fn_summary_des, sum(a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, sum(a.fn_servchr_amt), '
      +
      'sum(a.fn_disc_amt), sum(a.fn_paid_amt) as fn_total ' +
      'from fnt_recept_detail a ' +
      'left join fnm_code b on (b.fn_cd=a.fn_cd) '
      +
      'left join fnm_summary c on (c.fn_summary_cd=b.fn_summary_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type ' + 'group by a.fn_doc_no, c.fn_summary_des, a.fn_cd order by double(a.fn_cd) "';

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.user := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := PChar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end
  else
  begin
    S :=
      '"select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, a.fn_doc_no_paper, d.ip_adm_date, d.ip_adm_time, '
      + 'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '
      +
      '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name2||'' ''||h.code) '
      + 'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, ''' + SS + ''' as CurStr, ''' + user.pb_user_des_e + ''' as user_name, ' + '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, ' + 'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.pb_now, h.billaddress, x.PB_DEP_DES, d.IP_ADM_TO_RM, ' + 'd.ip_dischr_date, d.ip_dischr_time, a.pb_now, ' +
    // '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date '+
      '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date ' + ', d.ip_misc_memo, b.op_id_no, h.taxno ' + 'from fnt_recept_head a ' + 'left join opm_pt b on(b.op_hn=a.op_hn) ' + 'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) ' + 'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) ' + 'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) ' + 'left join bcar h on(h.code=a.ar_cd) ' + 'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) ' + 'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) ' + 'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) ' + 'left join pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD and x.PB_DEP_CMP_CD=a.pb_cmp_cd) ' + 'where a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and a.fn_doc_no=''' + cds_head.fieldbyname('fn_doc_no').AsString + ''' and a.fn_doc_type=''' + cds_head.fieldbyname('fn_doc_type').AsString + ''' order by a.fn_doc_no "';

    S := S +
      ';"select a.fn_doc_no, c.fn_summary_des, sum(a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, sum(a.fn_servchr_amt), '
      +
      'sum(a.fn_disc_amt), sum(a.fn_paid_amt) as fn_total ' +
      'from fnt_recept_detail a ' +
      'left join fnm_code b on (b.fn_cd=a.fn_cd) '
      +
      'left join fnm_summary c on (c.fn_summary_cd=b.fn_summary_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type ' + 'group by a.fn_doc_no, c.fn_summary_des,a.fn_cd order by double(a.fn_cd)"';

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.user := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := PChar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end;
  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
end;

procedure TDocumentFNIPDFrm.bSummeryClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  S: String;
begin
  try
    S := '"select * from v_fn_summery_h where ip_cmp_cd=' + QtdStr
      (user.pb_cmp_cd, ' and ip_an=') + QtdStr(e_an.Text, '"');
    S := S + ';"select * from v_fn_summery_d where pb_cmp_cd=' + QtdStr
      (user.pb_cmp_cd, ' and ip_an=') + QtdStr(e_an.Text,
      ' order by fn_doc_date, fn_doc_no "');
    // ShowMessage('1');
    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.user := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := PChar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
    PRT.PRT := PChar('Custom');
    PRT.DeviceType := 'Screen';
    PRT.caption := PChar('Screen');
    // ShowMessage('2');
    if FileExists(path + F_REPORT_PATH + 'FINIPDSummary.rtm') then
    begin
      PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPDSummary.rtm');
      // PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
    end
    else
    begin
      MessageDlg('หา Report ' + path + F_REPORT_PATH +
          'FINIPDSummary.rtm ไม่พบ', mtError, [mbOK],
        0);
    end;
    // ShowMessage('3');
    dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down,
      true);
    // dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
  finally

  end;
end;

procedure TDocumentFNIPDFrm.b_cancelClick(Sender: TObject);
var
  Last: string;
  D: TdateTime;
  // i: integer;
  PR: TPasswordResult;
  retUser: string;
  sJson: string;
  S, remark: string;
  note: string;
begin
  // D := QtdBDMY_WO_TIME(GetDateTimeFromServer(dm_master.TSocketConnection), '');
  D := dm_master.GetDateTime;
  // i := Trunc(D);
  if Trunc(D) <> Trunc(cds_head.fieldbyname('fn_doc_date').AsDateTime) then
  begin
    if CheckFN_CANCEL_STS() <> 'T' then
    begin
      MessageDlg('ยกเลิกไม่ได้เพราะวันที่ต่างกัน', mtError, [mbOK], 0);
      exit;
    end;
  end;

  // PR := ExecPassword(self.ClassName, 'b_cancel');
  PR := ExecPassword(self, b_cancel, retUser);
  if PR = pwrNotOK then
  begin
    ShowMessage('Access Denied');
    exit;
  end
  else if PR = pwrNone then
  begin
    exit;
  end;

  if not(MessageDlg('คุณต้องการจะยกเลิกเลขที่เอกกระสาร ' + cds_head.fieldbyname
        ('fn_doc_no').AsString + ' หรือไม่', mtError, [mbYes, mbNo],
      0) = mryes) then
  begin
    exit;
  end;

  // Finance Cancle
  FrmFinanceCancel := TFrmFinanceCancel.Create(nil);
  try
    if FrmFinanceCancel.ShowModal = IDOK then
    begin
      note := trim(FrmFinanceCancel.e_note.Text);
    end
    else
    begin
      exit;
    end;
  finally
    FrmFinanceCancel.Close;
    FrmFinanceCancel.Free;
  end;

//  if (Length(user.pb_cmp_cd) < 2) then
//  begin
//    S := '0' + user.pb_cmp_cd + '-' + cds_head.fieldbyname('fn_doc_type')
//      .AsString + cds_head.fieldbyname('fn_doc_no').AsString;
//  end
//  else
//  begin
//    S := user.pb_cmp_cd + '-' + cds_head.fieldbyname('fn_doc_type').AsString + cds_head.fieldbyname('fn_doc_no').AsString;
//  end;

//  S := user.pb_cmp_cd + '-' + cds_head.fieldbyname('fn_doc_type').AsString + cds_head.fieldbyname('fn_doc_no').AsString;
//  // sJson := '{"doc": "'+s+'","remark": "'+s+'"}';
//  sJson := DefaultVAR.SENT_HISTOBC_CANCEL_API_URL + '?doc=' + S + '&remark=' +
//    note;
//  S := trim(dm_master.Sent_HISTOBC_Cancel_Api(sJson));
//  if S = '"1"' then
//  begin
//    MessageDlg('มีข้อผิด', mtError, [mbOK], 0);
//    exit;
//  end;

  cds_update.CommandText :=
    'update fnt_pay_deposit set fn_deposit_sts=''C'' where fn_doc_type=' +
    QtdStr(cds_head.fieldbyname('fn_doc_type'), ' and fn_doc_no=') + QtdStr
    (cds_head.fieldbyname('fn_doc_no'), ' and pb_cmp_cd=') + QtdStr
    (user.pb_cmp_cd, '');
  try
    cds_update.Execute;
  Except
  end;

  Last := cds_head.fieldbyname('pb_user_last').AsString;
  cds_update.CommandText :=
    'update fnt_recept_head set fn_pay_sts=''CANCEL'', POSTBC_STS='''', POSTBC_PB_USER='''', FN_REMARK='''+note+''',pb_user_last=' + QtdStr(cds_head.fieldbyname('pb_user_last').AsString, ', pb_user_now=') + QtdStr(retUser, ' ') + 'where fn_doc_no=' + QtdStr(cds_head.fieldbyname('fn_doc_no'), ' and fn_doc_type=') + QtdStr(cds_head.fieldbyname('fn_doc_type'), ' and pb_cmp_cd=') + QtdStr(user.pb_cmp_cd, '');
  // cds_update.Execute;
  try
    cds_update.Execute;
  Except
  end;

  // cds_update.CommandText := 'update fnt_recept_detail_ipd set fn_sts=''CANCEL'' '+
  // 'where fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no'), ' ');

  cds_update.CommandText :=
    'update fnt_recept_detail_ipd set fn_sts=''CANCEL'' ' +
    'where fn_doc_no=' + QtdStr(cds_head.fieldbyname('fn_doc_no'),
    ' and fn_doc_type=') + QtdStr(cds_head.fieldbyname('fn_doc_type'),
    ' and pb_cmp_cd=') + QtdStr(user.pb_cmp_cd, '');
  // cds_update.Execute;
  try
    cds_update.Execute;
  Except
  end;

  cds_update.CommandText :=
    'update IPT_VISIT set SHOW_STS=''Y'' ' + 'where ip_an=' + QtdStr
    (e_an.Text, ' and IP_CMP_CD=') + QtdStr(user.pb_cmp_cd, '');
  // cds_update.Execute;
  try
    cds_update.Execute;
  Except
  end;

  GetDB;
  aresult := true;
end;

procedure TDocumentFNIPDFrm.GetDB;
begin
  { CommandTextA := '"select distinct rh.op_hn, rh.fn_doc_type, rh.fn_doc_no, rh.fn_doc_date,rs.pb_rec_des, ass.op_asgn_sts, dt.fn_doc_des, rtrim(ltrim(ar.firstname ||'' ''|| ar.name1)) as ar_name, rh.pb_user_now, rh.op_vt_no, rh.op_vt_date, rh.pb_user_last, rh.pb_user_now '+
    'from '+
    'fnt_recept_head rh '+
    'left join opt_assign ass on(ass.op_hn=rh.op_hn and ass.op_vt_date=rh.op_vt_date and ass.op_vt_no=rh.op_vt_no and ass.pb_cmp_cd=rh.pb_cmp_cd) '+
    'left join pbm_record_status rs on(rs.pb_rec_cd=ass.op_asgn_sts) '+
    'left join fnm_document_type dt on(dt.fn_doc_type=rh.fn_doc_type) '+
    'left join ar on (ar.code=rh.ar_cd) '+
    'where rh.ip_an<>'''' and rh.op_hn='+QtdStr(e_hn.Text, '"');
    //'where (rh.fn_pay_sts is null) and rh.ip_an<>'''' and rh.op_hn='+QtdStr(e_hn.Text, '"');
    //'where rh.fn_pay_sts<>''CANCEL'' and rh.op_hn='+QtdStr(e_hn.Text, '"');
    CommandTextA := CommandTextA+';"select fc.fn_desthi, rd.fn_paid_amt, rd.fn_doc_date, rd.fn_doc_no '+
    'from fnt_recept_detail rd left join fnm_code fc on (fc.fn_cd=rd.fn_cd) '+
    'where rd.fn_doc_no=:fn_doc_no and rd.fn_doc_type=:fn_doc_type "';
    cds_head.Data := cds_head.DataRequest(CommandTextA);
    cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]); }

  CommandTextA :=
    'select distinct rh.op_hn, rh.fn_doc_type, a.op_hn_local, rh.fn_doc_type, rh.fn_doc_no, rh.fn_doc_no_paper, rh.fn_doc_date, '
    + 'rs.pb_rec_des, dt.fn_doc_des, rtrim(ltrim(ar.firstname ||'' ''|| ar.name1)) as ar_name, ' + 'rh.pb_user_now, rh.op_vt_no, rh.op_vt_date, rh.pb_user_last, rh.pb_user_now, rh.fn_pay_sts, rh.pb_cmp_cd, rh.fn_remark ' +
  // 'pt.op_id_no '
    'from ' + 'fnt_recept_head rh ' +
    'left join opm_pt_local a on(a.op_hn=rh.op_hn and a.pb_cmp_cd=rh.pb_cmp_cd) '
    + 'left join opt_assign ass on(ass.op_hn=rh.op_hn and ass.op_vt_date=rh.op_vt_date and ass.op_vt_no=rh.op_vt_no and ass.pb_cmp_cd=rh.pb_cmp_cd) ' + 'left join pbm_record_status rs on(rs.pb_rec_cd=rh.fn_pay_sts) ' + 'left join fnm_document_type dt on(dt.fn_doc_type=rh.fn_doc_type) ' + 'left join BCAR ar on (ar.code=rh.ar_cd) ' +
  // 'left join opm_pt pt on(pt.op_hn=rh.op_hn) '+
  // 'where rh.fn_pay_sts is null and rh.op_hn='+QtdStr(e_hn.Text, '"');
    'where rh.pb_cmp_cd=' + QtdStr(user.pb_cmp_cd, ' and rh.ip_an=') + QtdStr
    (fcds.fieldbyname('ip_an'), ' order by rh.fn_doc_no desc ');
  // rh.op_hn='+QtdStr(e_hn.Text, ' and rh.op_vt_no=')+QtdStr(FCDS.FieldByName('op_vt_no'), ' and rh.op_vt_date=')+QtdBDMY_WO_TIME(FCDS.FieldByName('op_vt_date'), '"');
  // 'where rh.fn_pay_sts<>''CANCEL'' and rh.op_hn='+QtdStr(e_hn.Text, '"');
  CommandTextB :=
    'select rd.fn_cd, fc.fn_desthi, rd.fn_paid_amt, rd.fn_disc_amt, rd.fn_doc_date, rd.fn_doc_no '
    + 'from fnt_recept_detail rd ' +
    'left join fnm_code fc on (fc.fn_cd=rd.fn_cd) ' +
    'where rd.fn_doc_no=:fn_doc_no and rd.fn_doc_type=:fn_doc_type and rd.pb_cmp_cd=:pb_cmp_cd ';
  cds_head.Data := cds_head.DataRequest(VarArrayOf([CommandTextA, CommandTextB])
    );
  cds_detail.DataSetField := TDataSetField
    (cds_head.Fields[cds_head.FieldCount - 1]);
end;

procedure TDocumentFNIPDFrm.b_pay_statementClick(Sender: TObject);
var
  s: string;
  fn_doc_no, fn_doc_type: string;
  STRS : TStringList;
  InsertDS: TClientDataSet;
  VInsert: OleVariant;
  i: integer;
begin
  if cds_head.FieldByName('fn_pay_sts').AsString<>'' then
  begin
    exit;
  end;

  fn_doc_no := cds_head.FieldByName('fn_doc_no').AsString;
  fn_doc_type := cds_head.FieldByName('fn_doc_type').AsString;
  if fn_doc_type<>'001' then
  begin
    ShowMessage('ต้องเป็นใบเสร็จรับเงิน');
    exit;
  end;

  if (cds_head.FieldByName('fn_doc_date').AsDateTime=dm_master.GetDateTime) then
  begin
    ShowMessage('เลขที่เอกสารต้องเป็นวันเดียวกัน');
    exit;
  end;

  cds_update.CommandText := 'select fn_doc_no from FNT_PAYING where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no').AsString, ' and fn_doc_type=')+ QtdStr(cds_head.FieldByName('fn_doc_type').AsString, '');
  cds_update.Open;
  try
    if cds_update.FieldByName('fn_doc_no').AsString<>'' then
    begin
      ShowMessage('มีการระบุค่าใช้จ่ายอยู่แล้ว');
      exit;
    end;
  finally
    cds_update.Close;
  end;

  FrmDocumentPay := TFrmDocumentPay.Create(self);
  try
    InsertDS := TClientDataSet.Create(self);
    InsertDS.RemoteServer := cds_head.RemoteServer;
    if (FrmDocumentPay.ShowModal=ID_OK) then
    begin
      with FrmDocumentPay do
      begin
        md_cash.First;
        STRS := TStringList.Create;
        try
          while not md_cash.Eof do
          begin
            cds_paiddes.Filter := 'fn_paid_cd='''+ md_cash.FieldByName('fn_paid_cd').AsString+'''';
            cds_paiddes.Filtered := true;
            S := 'insert into FNT_PAYING(pb_cmp_cd, ' +
              'FN_DOC_NO, FN_DOC_TYPE, fn_paid_cd, ' +
              'fn_bank_no, FN_PAYING, FN_PAY_NAME, FN_PAY_TYPE) values (' + QtdStr
              (user.pb_cmp_cd) + QtdStr(fn_doc_no) + QtdStr
              (fn_doc_type) + QtdStr
              (md_cash.FieldByName('fn_paid_cd')) + QtdStr
              (md_cash.FieldByName('fn_bank_no')) + QtdStr
              (md_cash.FieldByName('fn_paying')) + QtdStr
              (md_cash.FieldByName('fn_pay_name')) + QtdStr
              (cds_paiddes.FieldByName('fn_type'), ');');
            STRS.Add(s);
            md_cash.Next;
          end;
          InsertDS.ProviderName := 'dsp_cmd_trans';
          VarClear(VInsert);
          VInsert := VarArrayCreate([0, STRS.count - 1], varVariant);
          for i := 0 to STRS.count - 1 do
          begin
            VInsert[i] := STRS[i];
          end;
          InsertDS.DataRequest(VInsert);
          VarClear(VInsert);
        finally
          STRS.Free;
        end;
      end;
      ShowMessage('เรียบร้อยแล้ว');
    end;
  finally

    InsertDS.Free;
    FrmDocumentPay.Free;
  end;
end;

procedure TDocumentFNIPDFrm.b_print_documentClick(Sender: TObject);
var
  S, SS, SS_VAT: string;
  VAT_VALUES: double;
  MISC: TMISC;
  PRT: TPRT;
  file1: string;
  // doc_no: TStringList;
begin

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if cds_head.fieldbyname('fn_doc_type').AsString = '001' then // ใบเสร็จรับเงิน
  begin
    if FileExists(path + F_REPORT_PATH + 'FINIPD-REPEATED-001.rtm') then
    begin
      PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD-REPEATED-001.rtm');
      // PRT.PRT := PChar('FIN01_PRT');
      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_RECEIVE);
    end
    else
    begin
      MessageDlg('หา Report ' + path + F_REPORT_PATH +
          'FINIPD-REPEATED-001.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;

//    if FileExists(path + F_REPORT_PATH + 'FINIPD-REPEATED-001-A.rtm') then
//    begin
//      PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD-REPEATED-001-A.rtm');
//      // PRT.PRT := PChar('FIN01_PRT');
//      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_RECEIVE);
//    end
//    else
//    begin
////      MessageDlg('หา Report ' + path + F_REPORT_PATH +
////          'FINIPD-REPEATED-001.rtm ไม่เจอ', mtError, [mbOK], 0);
////      exit;
//    end;
  end;
  // if (SetDocType[i]='002') or (SetDocType[i]='003') then //ใบแจ้งหนี้    //ใบแจ้งค่าใช้จ่าย
  if (cds_head.fieldbyname('fn_doc_type').AsString = '002') then
  begin
    if FileExists(path + F_REPORT_PATH + 'FINIPD-REPEATED-002.rtm') then
    begin
      PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD-REPEATED-002.rtm');
      // PRT.PRT := PChar('FIN01_PRT');
      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_INVT);
    end
    else
    begin
      MessageDlg('หา Report ' + path + F_REPORT_PATH +
          'FINIPD-REPEATED-002.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;

//    if FileExists(path + F_REPORT_PATH + 'FINIPD-REPEATED-002-A.rtm') then
//    begin
//      PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD-REPEATED-002-A.rtm');
//      // PRT.PRT := PChar('FIN01_PRT');
//      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_INVT);
//    end
//    else
//    begin
////      MessageDlg('หา Report ' + path + F_REPORT_PATH +
////          'FINIPD-REPEATED-002.rtm ไม่เจอ', mtError, [mbOK], 0);
////      exit;
//    end;
  end;

  if (cds_head.fieldbyname('fn_doc_type').AsString = '003') then
  begin
    if FileExists(path + F_REPORT_PATH + 'FINIPD-REPEATED-003.rtm') then
    begin
      PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD-REPEATED-003.rtm');
      // PRT.PRT := PChar('FIN01_PRT');
      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_EXPENSES);
    end
    else
    begin
      MessageDlg('หา Report ' + path + F_REPORT_PATH +
          'FINIPD-REPEATED-003.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;

//    if FileExists(path + F_REPORT_PATH + 'FINIPD-REPEATED-003-A.rtm') then
//    begin
//      PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD-REPEATED-003-A.rtm');
//      // PRT.PRT := PChar('FIN01_PRT');
//      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_EXPENSES);
//    end
//    else
//    begin
////      MessageDlg('หา Report ' + path + F_REPORT_PATH +
////          'FINIPD-REPEATED-003.rtm ไม่เจอ', mtError, [mbOK], 0);
////      exit;
//    end;
  end;

  SS := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail ' +
  // ss := 'select sum(fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+FormatFloat('0.00', INCLUDE_VAT)+')) as fn_paid_vat_amt from fnt_recept_detail '+
    'where pb_cmp_cd=''' + user.pb_cmp_cd + ''' and fn_doc_no=''' +
    cds_head.fieldbyname('fn_doc_no').AsString + ''' and fn_doc_type=''' +
    cds_head.fieldbyname('fn_doc_type').AsString + '''';
  cds_sum.Data := cds_sum.DataRequest(SS);

  if cb_select.Checked then
  begin
    SS := BathStrThai(cds_sum.fieldbyname('fn_paid_amt').AsFloat);
    // SS_VAT := BathStrThai(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
  end
  else
  begin
    SS := BathStrEng(cds_sum.fieldbyname('fn_paid_amt').AsFloat);
    // SS_VAT := BathStrEng(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
  end;
  // VAT_VALUES := cds_sum.FieldByName('fn_paid_vat_amt').AsFloat;
  cds_sum.Close;

  { S :='"select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, d.ip_adm_date, d.ip_adm_time, '+
    'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '+
    '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as dr_name, (h.firstname||'' ''||h.name1) '+
    'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
    SS+''' as CurStr, '+
    '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' (''||d.ip_att_dr1||'')'') as DR_DES, '+
    'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.pb_now, h.billaddress, '+
    'ip_dischr_date, ip_dischr_time '+
    'from fnt_recept_head a '+
    'left join opm_pt b on(b.op_hn=a.op_hn) '+
    'left join opm_pt_local l on(l.op_hn=a.op_hn) '+
    'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) '+
    'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join bcar h on(h.code=d.ar_code) '+
    'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) '+
    'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp+''' and a.fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, a.fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt+a.fn_disc_amt) as fn_total '+
    'from fnt_recept_detail a '+
    'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
    'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
    }

  { if cds_head.FieldByName('fn_doc_type').AsString='001' then //ใบเสร็จรับเงิน
    begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-001.rtm');
    PRT.PRT := PChar('FIN01_PRT');
    end;
    if cds_head.FieldByName('fn_doc_type').AsString='002' then //ใบแจ้งหนี้
    begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-002.rtm');
    PRT.PRT := PChar('FIN01_PRT');
    end;
    if cds_head.FieldByName('fn_doc_type').AsString='003' then //ใบแจ้งค่าใช้จ่าย
    begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-003.rtm');
    PRT.PRT := PChar('FIN01_PRT');
    end;

    if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
    else
    PRT.DeviceType := PChar('Printer');
    }

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if cb_select.Checked then
  begin
    { ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
      'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
      cds_sum.Data := cds_sum.DataRequest(ss);
      SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
      cds_sum.Close; }

    S := '"select char(a.fn_doc_date, local) as fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, a.fn_doc_no_paper, char(d.ip_adm_date, local) as ip_adm_date, d.ip_adm_time, ' + 'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, ' + '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name1||'' ''||h.code) ' + 'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, ''' +
    // SS+''' as CurStr, '''+SS_VAT+''' as CurStr_vat, '+FormatFloat('0.00', INCLUDE_VAT)+' as vat, '''+
      SS + ''' as CurStr, ''' + user.pb_user_des + ''' as user_name, ' +
      '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||d.ip_att_dr1||'']'') as DR_DES, ' + 'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, h.billaddress, x.PB_DEP_DES, d.IP_ADM_TO_RM, ' + 'char(d.ip_dischr_date, local) as ip_dischr_date, d.ip_dischr_time, char(date(a.pb_now), local)||'' ''||char(time(a.pb_now), local) as pb_now, ' +
    // '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date, '+
      '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date, ' + 'd.ip_misc_memo, b.op_id_no, h.taxno, GetUser(a.pb_cmp_cd, a.op_sale) as sale ' +
    // , GetUser(a.pb_cmp_cd, w.ip_care_user) as care_user '+
      'from fnt_recept_head a ' + 'left join opm_pt b on(b.op_hn=a.op_hn) ' +
      'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '
      + 'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) ' +
      'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) '
      +
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) ' +
      'left join bcar h on(h.code=a.ar_cd) '
      +
      'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '
      +
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '
      +
      'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) ' + 'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) ' + 'left join pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD and x.PB_DEP_CMP_CD=a.pb_cmp_cd) ' +
    // 'left join IPM_CARE_USER w on (w.pb_cmp_cd=a.pb_cmp_cd and w.ip_an=a.ip_an) ' +
      'where a.ip_an<>'''' and a.pb_cmp_cd=''' + user.pb_cmp_cd +
      ''' and a.fn_doc_no=''' + cds_head.fieldbyname('fn_doc_no')
      .AsString + ''' and a.fn_doc_type=''' + cds_head.fieldbyname
      ('fn_doc_type').AsString +
      ''' and a.fn_doc_type<>''004'' order by a.fn_doc_no "';

    if cb_simb.Checked then
    begin
      S := S +
      //';"select a.fn_doc_no, a.pb_cd||''. ''||b.pb_des as fn_cd_des, '''' as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
      ';"select a.fn_doc_no, b.pb_des as fn_cd_des, '''' as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
      'from FNT_RECEPT_DETAIL_SIMB a '
      + 'left join PBM_SIMB b on (b.pb_cd=a.pb_cd) where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type AND a.FN_STATUS ='''' order by b.orderby"';
    end
    else
    begin
      S := S +
      ';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
      'from fnt_recept_detail a '
      + 'left join fnm_code b on (b.fn_cd=a.fn_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type and a.fn_doc_date=:fn_doc_date order by double(b.fn_cd)"';
    end;

//    S := S +
//      ';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
//      'from fnt_recept_detail a ' +
//      'left join fnm_code b on (b.fn_cd=a.fn_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type and a.fn_doc_date=:fn_doc_date order by double(b.fn_cd)"';
    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.user := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := PChar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end
  else
  begin
    { ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
      'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
      cds_sum.Data := cds_sum.DataRequest(ss);
      SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
      cds_sum.Close; }

    S :=
      '"select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, a.fn_doc_no_paper, d.ip_adm_date, d.ip_adm_time, '
      + 'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '
      + '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name2||'' ''||h.code) ' + 'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, ''' + SS + ''' as CurStr, ''' +
    // SS+''' as CurStr, '''+SS_VAT+''' as CurStr_vat, '+FormatFloat('0.00', INCLUDE_VAT)+' as vat, '''+
      user.pb_user_des_e + ''' as user_name, ' +
      '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, '
      + 'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.pb_now, h.billaddress, x.PB_DEP_DES, d.IP_ADM_TO_RM, ' + 'd.ip_dischr_date, d.ip_dischr_time, a.pb_now, ' +
    // '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date, '+
      '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date, ' + 'd.ip_misc_memo, b.op_id_no, h.taxno, GetUser(a.pb_cmp_cd, a.op_sale) as sale ' +
    // GetUser(a.pb_cmp_cd, w.ip_care_user) as care_user '+
      'from fnt_recept_head a ' + 'left join opm_pt b on(b.op_hn=a.op_hn) ' +
      'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '
      + 'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) ' +
      'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) '
      +
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) ' +
      'left join bcar h on(h.code=a.ar_cd) '
      +
      'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '
      +
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '
      +
      'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) ' + 'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) ' + 'left join pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD and x.PB_DEP_CMP_CD=a.pb_cmp_cd) ' +
    // 'left join IPM_CARE_USER w on (w.pb_cmp_cd=a.pb_cmp_cd and w.ip_an=a.ip_an) ' +
      'where a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and a.fn_doc_no=''' +
      cds_head.fieldbyname('fn_doc_no').AsString + ''' and a.fn_doc_type=''' +
      cds_head.fieldbyname('fn_doc_type')
      .AsString + ''' order by a.fn_doc_no "';

    if cb_simb.Checked then
    begin
      S := S +
      //';"select a.fn_doc_no, '''' as fn_cd_des, a.pb_cd||''. ''||b.pb_des as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
      ';"select a.fn_doc_no, b.pb_des as fn_cd_des, '''' as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
      'from FNT_RECEPT_DETAIL_SIMB a '
      + 'left join PBM_SIMB b on (b.pb_cd=a.pb_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type AND a.FN_STATUS ='''' order by b.orderby"';
    end
    else
    begin
      S := S +
      ';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
      'from fnt_recept_detail a '
      + 'left join fnm_code b on (b.fn_cd=a.fn_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type and a.fn_doc_date=:fn_doc_date order by double(b.fn_cd)"';
    end;

//    S := S +
//      ';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total '
//      +
//      'from fnt_recept_detail a ' + 'left join fnm_code b on (b.fn_cd=a.fn_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type order by double(b.fn_cd)"';
    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.user := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := PChar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end;

  PRT.caption := PChar(e_an.Text + '_' + cds_head.fieldbyname('fn_doc_no')
      .AsString + '_' + cds_head.fieldbyname('fn_doc_type').AsString);
  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
  file1 := PRT.AFile;
  file1 := Copy(file1, 0, length(file1)-4);
  PRT.AFile := PWideChar(file1 + '-A.rtm');
  if FileExists(PRT.AFile) then
  begin
    dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
  end;
end;

procedure TDocumentFNIPDFrm.b_print_document_simb(Sender: TObject);
var
  S, SS, SS_VAT: string;
  VAT_VALUES: double;
  MISC: TMISC;
  PRT: TPRT;
  file1: string;
  // doc_no: TStringList;
begin

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if cds_head.fieldbyname('fn_doc_type').AsString = '001' then // ใบเสร็จรับเงิน
  begin
    if FileExists(path + F_REPORT_PATH + 'FINIPD-REPEATED-001-SIMB.rtm') then
    begin
      PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD-REPEATED-001-SIMB.rtm');
      // PRT.PRT := PChar('FIN01_PRT');
      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_RECEIVE);
    end
    else
    begin
      MessageDlg('หา Report ' + path + F_REPORT_PATH +
          'FINIPD-REPEATED-001.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;

  end;

  if (cds_head.fieldbyname('fn_doc_type').AsString = '002') then
  begin
    if FileExists(path + F_REPORT_PATH + 'FINIPD-REPEATED-002-SIMB.rtm') then
    begin
      PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD-REPEATED-002-SIMB.rtm');
      // PRT.PRT := PChar('FIN01_PRT');
      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_INVT);
    end
    else
    begin
      MessageDlg('หา Report ' + path + F_REPORT_PATH +
          'FINIPD-REPEATED-002.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;

  end;

  if (cds_head.fieldbyname('fn_doc_type').AsString = '003') then
  begin
    if FileExists(path + F_REPORT_PATH + 'FINIPD-REPEATED-003-SIMB.rtm') then
    begin
      PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD-REPEATED-003-SIMB.rtm');
      // PRT.PRT := PChar('FIN01_PRT');
      PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_EXPENSES);
    end
    else
    begin
      MessageDlg('หา Report ' + path + F_REPORT_PATH +
          'FINIPD-REPEATED-003.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;

  end;

  SS := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail ' +
  // ss := 'select sum(fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+FormatFloat('0.00', INCLUDE_VAT)+')) as fn_paid_vat_amt from fnt_recept_detail '+
    'where pb_cmp_cd=''' + user.pb_cmp_cd + ''' and fn_doc_no=''' +
    cds_head.fieldbyname('fn_doc_no').AsString + ''' and fn_doc_type=''' +
    cds_head.fieldbyname('fn_doc_type').AsString + '''';
  cds_sum.Data := cds_sum.DataRequest(SS);

  if cb_select.Checked then
  begin
    SS := BathStrThai(cds_sum.fieldbyname('fn_paid_amt').AsFloat);
    // SS_VAT := BathStrThai(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
  end
  else
  begin
    SS := BathStrEng(cds_sum.fieldbyname('fn_paid_amt').AsFloat);
    // SS_VAT := BathStrEng(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
  end;
  // VAT_VALUES := cds_sum.FieldByName('fn_paid_vat_amt').AsFloat;
  cds_sum.Close;

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

    S := '"select char(a.fn_doc_date, local) as fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, a.fn_doc_no_paper, char(d.ip_adm_date, local) as ip_adm_date, d.ip_adm_time, ' + 'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, ' + '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name1||'' ''||h.code) ' + 'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, ''' +
      SS + ''' as CurStr, ''' + user.pb_user_des + ''' as user_name, ' +
      '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||d.ip_att_dr1||'']'') as DR_DES, ' + 'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, h.billaddress, x.PB_DEP_DES, d.IP_ADM_TO_RM, ' + 'char(d.ip_dischr_date, local) as ip_dischr_date, d.ip_dischr_time, char(date(a.pb_now), local)||'' ''||char(time(a.pb_now), local) as pb_now, ' +
    // '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date, '+
      '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date, ' + 'd.ip_misc_memo, b.op_id_no, h.taxno, GetUser(a.pb_cmp_cd, a.op_sale) as sale ' +
    // , GetUser(a.pb_cmp_cd, w.ip_care_user) as care_user '+
      'from fnt_recept_head a ' + 'left join opm_pt b on(b.op_hn=a.op_hn) ' +
      'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '
      + 'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) ' +
      'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) '
      +
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) ' +
      'left join bcar h on(h.code=a.ar_cd) '
      +
      'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '
      +
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '
      +
      'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) ' + 'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) ' + 'left join pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD and x.PB_DEP_CMP_CD=a.pb_cmp_cd) ' +
    // 'left join IPM_CARE_USER w on (w.pb_cmp_cd=a.pb_cmp_cd and w.ip_an=a.ip_an) ' +
      'where a.ip_an<>'''' and a.pb_cmp_cd=''' + user.pb_cmp_cd +
      ''' and a.fn_doc_no=''' + cds_head.fieldbyname('fn_doc_no')
      .AsString + ''' and a.fn_doc_type=''' + cds_head.fieldbyname
      ('fn_doc_type').AsString +
      ''' and a.fn_doc_type<>''004'' order by a.fn_doc_no "';

      S := S +

      ';"SELECT grp, grp_des, bsg, bsg_des, bsg_des_detail, amount, discount, total FROM TABLE(F_FN_IP_KEEP_DOC_AMOUNT(:pb_cmp_cd, :fn_doc_no, :fn_doc_type)) a";';

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.user := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := PChar('กล้วยน้ำไทย');
    PRT.Address := PChar('');

  PRT.caption := PChar(e_an.Text + '_' + cds_head.fieldbyname('fn_doc_no')
      .AsString + '_' + cds_head.fieldbyname('fn_doc_type').AsString);
  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
//  file1 := PRT.AFile;
//  file1 := Copy(file1, 0, length(file1)-4);
//  PRT.AFile := PWideChar(file1 + '-A.rtm');
//  if FileExists(PRT.AFile) then
//  begin
//    dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
//  end;
end;


procedure TDocumentFNIPDFrm.b_print_orClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  S, S2: String;
begin

  ORChangeSequenceFrm := TORChangeSequenceFrm.Create(self);
  try
    if ORChangeSequenceFrm.ShowModal = id_ok then
    begin
      S := 'select * from v_claim_oparation  a ' + 'where a.pb_cmp_cd=' + QtdStr
        (user.pb_cmp_cd, ' and a.fn_doc_no=') + QtdStr
        (cds_head.fieldbyname('fn_doc_no').AsString, ' and a.fn_doc_type=')
        + QtdStr('', '');

      S2 := 'select ''' + CodeKeyin + ''' codekeyin,''' + FormatFloat
        ('#,##0.00', DrValue) + ''' drvalue,' + IntToStr(ORSequence)
        + ' orSequence, ' +
        'COALESCE(a.nurse, 0)+COALESCE(a.other, 0) priceother,COALESCE(a.nurse, 0)+COALESCE(a.room, 0) rprice,a.* from v_claim_oparation a ' + 'where a.pb_cmp_cd=' + QtdStr(user.pb_cmp_cd, ' and a.fn_doc_no=') + QtdStr(cds_head.fieldbyname('fn_doc_no').AsString, ' and a.fn_doc_type=') + QtdStr(cds_head.fieldbyname('fn_doc_type').AsString, '');

      MISC.App := Application;
      MISC.RemoteServer := cds_update.RemoteServer;
      MISC.user := user;
      PRT.command_str1 := PChar(S);
      PRT.command_str2 := PChar(S2);
      PRT.Company := PChar('กล้วยน้ำไทย');
      PRT.Address := PChar('');
      PRT.PRT := PChar('Custom');
      PRT.DeviceType := 'Screen';
      PRT.caption := PChar('Screen');
      // ShowMessage('2');
      if FileExists(path + F_REPORT_PATH + 'FINIPD_OR.rtm') then
      begin
        PRT.AFile := PChar(path + F_REPORT_PATH + 'FINIPD_OR.rtm');
        // PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
      end
      else
      begin
        PRT.AFile := PChar('');
        // MessageDlg('หา Report '+path+F_REPORT_PATH+'FINIPD_OR.rtm ไม่พบ', mtError, [mbOK], 0);
      end;
      // ShowMessage('3');
      // dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, true);
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down,
        true);
    end;
  finally

  end;

end;

procedure TDocumentFNIPDFrm.b_rptClick(Sender: TObject);
var
  s: string;
begin
  //s := 'https://report.kluaynamthai.co.th/ReportViewer?name=FinanceOpd&param=pb_cmp_cd%3D'+
  s := ImageOPDURL.UrlReport+'name=FinanceIpd&param=pb_cmp_cd%3D'+
    User.pb_cmp_cd+'%26fn_doc_no%3D'+cds_head.FieldByName('fn_doc_no').AsString+'%26fn_doc_type%3D'+cds_head.FieldByName('fn_doc_type').AsString+'&export=PDF';
  OpenWebPage(s);
end;

procedure TDocumentFNIPDFrm.FormCreate(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TDocumentFNIPDFrm.g_headDBTableView1CellDblClick
  (Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  sfn_doc_no_paper: string;
begin
  if cds_head.fieldbyname('fn_doc_no_paper').AsString <> '' then
    exit;

  sfn_doc_no_paper := inputbox('ระบุเลขเอกสารจากเล่ม', 'กรอกเลขที่เอกสาร', '');

  if trim(sfn_doc_no_paper) = '' then
    exit;

  cds_head.Edit;
  cds_head.fieldbyname('fn_doc_no_paper').AsString := sfn_doc_no_paper;
  // cds_head.Post;

  cds_update.CommandText :=
    'update fnt_recept_head set fn_doc_no_paper = ''' + sfn_doc_no_paper +
    ''', pb_user_last=' + QtdStr(cds_head.fieldbyname('pb_user_now').AsString,
    ', pb_user_now=') + QtdStr(user.pb_user_cd, ' ')
    + 'where fn_doc_no=' + QtdStr(cds_head.fieldbyname('fn_doc_no'),
    ' and fn_doc_type=') + QtdStr(cds_head.fieldbyname('fn_doc_type'),
    ' and pb_cmp_cd=') + QtdStr(user.pb_cmp_cd, '');
  cds_update.Execute;

end;

procedure TDocumentFNIPDFrm.g_headDBTableView1StylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    if (ARecord.Values[g_headDBTableView1Column7.Index] = 'CANCEL') then
    begin
      AStyle := cxCancel;
    end;
  end;
end;

end.
