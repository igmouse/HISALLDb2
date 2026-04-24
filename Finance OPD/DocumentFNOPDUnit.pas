unit DocumentFNOPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxLookAndFeelPainters,
  StdCtrls, cxButtons, cxPC, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, DBClient, ExtCtrls, cxLookAndFeels,
  cxContainer, cxTextEdit, CommonKHS, MConnect, SConnect, Grids, DBGrids,
  siComp, CommonDll, cxCheckBox, cxCurrencyEdit, dxSkinsCore, dxSkinBlack,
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
  cxPCdxBarPopupMenu, StrUtils, FinanceCancelUnit, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdHTTP, clTcpClient, clTcpClientTls, clHttp,
  clHttpRequest, superobject, AuthUnit;

type
  TDocumentFNOPDFrm = class(TForm)
    g_headDBTableView1: TcxGridDBTableView;
    g_headLevel1: TcxGridLevel;
    g_head: TcxGrid;
    g_detail: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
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
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cds_update: TClientDataSet;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    siLang1: TsiLang;
    g_headDBTableView1Column7: TcxGridDBColumn;
    cxCancel: TcxStyle;
    cds_search: TClientDataSet;
    b_cancelall: TcxButton;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cds_sum: TClientDataSet;
    cb_preview: TcxCheckBox;
    cxGridDBTableView1Column5: TcxGridDBColumn;
    cb_select_t_e: TcxCheckBox;
    g_headDBTableView1Column8: TcxGridDBColumn;
    g_headDBTableView1Column9: TcxGridDBColumn;
    g_headDBTableView1Column10: TcxGridDBColumn;
    g_headDBTableView1Column11: TcxGridDBColumn;
    g_headDBTableView1Column12: TcxGridDBColumn;
    bSummaryUC: TcxButton;
    bSummaryOPD: TcxButton;
    b_rightall: TcxButton;
    g_headDBTableView1Column13: TcxGridDBColumn;
    g_headDBTableView1Column14: TcxGridDBColumn;
    g_headDBTableView1Column15: TcxGridDBColumn;
    cxStyle2: TcxStyle;
    b_recept: TcxButton;
    b_to_send: TcxButton;
    IdHTTP1: TIdHTTP;
    cds_u: TClientDataSet;
    clHttp1: TclHttp;
    clHttpRequest1: TclHttpRequest;
    b_rpt: TcxButton;
    cb_simb: TcxCheckBox;
    b_newsimb: TcxButton;
    procedure b_cancelClick(Sender: TObject);
    procedure b_print_documentClick(Sender: TObject);
    procedure g_headDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
    procedure b_cancelallClick(Sender: TObject);
    procedure bSummaryUCClick(Sender: TObject);
    procedure bSummaryOPDClick(Sender: TObject);
    procedure b_rightallClick(Sender: TObject);
    procedure g_headDBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure b_receptClick(Sender: TObject);
    procedure b_to_sendClick(Sender: TObject);
    procedure b_rptClick(Sender: TObject);
    procedure b_newsimbClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    aresult: boolean;
    CommandTextA, CommandTextB: string;
    FCDS : TClientDataSet;
    procedure GetDB;
    function AuthX: TAuthA;
    procedure CancelKTB;
    procedure RemoveDuplicates(const stringList : TStringList);
    procedure PaymentCancel(transactionGroupId: string);
  end;

function DocumentFNOPDExec(cds: TClientDataSet): boolean;


implementation

uses DMFinOPDUnit, dmMasterUnit, dmPrintUnit, MainUnit, frmPasswordUnit;

{$R *.dfm}

function DocumentFNOPDExec(cds: TClientDataSet): boolean;
var
  DocumentFNOPDFrm: TDocumentFNOPDFrm;
begin
  result := false;
  DocumentFNOPDFrm := TDocumentFNOPDFrm.Create(Application);
  with DocumentFNOPDFrm do
  try
    result := false;
    e_hn.Text := cds.fieldbyname('op_hn').AsString;
    e_local_hn.Text := cds.fieldbyname('op_hn_local').AsString;
    e_name.Text := cds.fieldbyname('ptname').AsString;
    FCDS := cds;
    cds_head.RemoteServer := cds.RemoteServer;
    cds_head.ProviderName := 'dsp_nest';
    cds_update.RemoteServer := cds.RemoteServer;
    cds_update.ProviderName := 'dsp_cmd';
    cds_search.RemoteServer := cds.RemoteServer;
    cds_search.ProviderName := 'dsp_cmd';
    aresult := false;
    {CommandTextA := '"select distinct rh.op_hn, rh.fn_doc_no, rs.pb_rec_des, ass.op_asgn_sts, dt.fn_doc_des, rtrim(ltrim(ar.firstname ||'' ''|| ar.name1)) as ar_name, rh.pb_user_now '+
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
    cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]);}
    GetDB;
    DocumentFNOPDFrm.ShowModal;
    result := aresult;
  finally
    DocumentFNOPDFrm.Free;
  end;
end;

procedure TDocumentFNOPDFrm.b_cancelClick(Sender: TObject);
var
  Last: string;
  D: TdateTime;
  i: integer;
  PR: TPasswordResult;
  retuser: string;
  sJson: string;
  s, remark, str: string;
  note: string;
  Json: string;
  sResponse: string;
  JsonToSend: TStringStream;
begin
  //D := GetDateTimeFromServer(dm_master.socket_conn);
//  s := 'select REQ_TRANSACTIONGROUPID from PMT_KTB_PAYMENT_CNCL_RES where pb_cmp_cd='''+cds_head.FieldByName('pb_cmp_cd').AsString+
//    ''' and op_hn='''+cds_head.FieldByName('op_hn').AsString+''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' ';
//  cds_u.CommandText := s;
//  cds_u.Open;
//  try
//    str := cds_u.FieldByName('REQ_TRANSACTIONGROUPID').AsString;
//    if (trim(str)<>'') then
//    begin
//      try
//        idHTTP1.Request.ContentType := 'application/json';
//        idHTTP1.Request.CharSet := 'utf-8';
//        Json := '{"transactionGroupId": "'+str+'", "status": "Cancel"}';
//        JsonToSend := TStringStream.Create(Utf8Encode(Json)); // D2007 and earlier only
//        try
//          //sResponse := idHTTP1.Post('http://localhost:5000/api/test1', JsonToSend);
//          sResponse := idHTTP1.Post('https://ktb.kluaynamthai.co.th/api/v1/PaymentCancel', JsonToSend);
//        except
//          on E: Exception do
//            ShowMessage('Error on request: '#13#10 + e.Message);
//        end;
//      finally
//        JsonToSend.Free;
//      end;
//    end;
//  finally
//    cds_u.Close;
//  end;

  D := dm_master.GetDateTime;
  if Trunc(D)<>
     Trunc(cds_head.FieldByName('fn_doc_date').AsDateTime) then
  begin
    if CheckFN_CANCEL_STS()<>'T' then
    begin
      MessageDlg('ยกเลิกไม่ได้เพราะวันที่ต่างกัน', mtError, [mbOK], 0);
      exit;
    end;  
  end;

  if user.pb_cmp_cd<>'50' then
  begin
    PR := ExecPassword(self, b_cancel, retuser);
    if PR=pwrNotOK then
    begin
      ShowMessage('Access Denied');
      Exit;
    end
    else if PR=pwrNone then
    begin
      Exit;
    end;
  end
  else
  begin
    retuser := user.pb_user_cd;
  end;

  if not (MessageDlg('คุณต้องการจะยกเลิกเลขที่เอกกระสาร '+cds_head.FieldByName('fn_doc_no').AsString+' Type ของเอกสาร '+cds_head.FieldByName('fn_doc_des').AsString+' หรือไม่', mtInformation, [mbNo, mbYes], 0)=mrYes) then
  begin
    exit;
  end;

  //Finance Cancle
  FrmFinanceCancel := TFrmFinanceCancel.Create(nil);
  try
    if FrmFinanceCancel.ShowModal=IDOK then
    begin
      note := trim(FrmFinanceCancel.e_note.Text);
    end else begin
      exit;
    end;
  finally
    FrmFinanceCancel.Close;
    FrmFinanceCancel.Free;
  end;

//  if (Length(User.pb_cmp_cd)<2) then
//  begin
//    s := '0'+User.pb_cmp_cd+'-'+cds_head.FieldByName('fn_doc_type').AsString+cds_head.FieldByName('fn_doc_no').AsString;
//  end else begin
//    s := User.pb_cmp_cd+'-'+cds_head.FieldByName('fn_doc_type').AsString+cds_head.FieldByName('fn_doc_no').AsString;
//  end;

//  s := 'select REQ_TRANSACTIONGROUPID from PMT_KTB_PAYMENT_CNCL_RES where pb_cmp_cd='''+cds_head.FieldByName('pb_cmp_cd').AsString+
//    ''' and op_hn='''+cds_head.FieldByName('op_hn').AsString+''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' ';
//  cds_u.CommandText := s;
//  cds_u.Open;
//  try
//    str := cds_u.FieldByName('REQ_TRANSACTIONGROUPID').AsString;
//    if (trim(str)<>'') then
//    begin
//      try
//        idHTTP1.Request.ContentType := 'application/json';
//        idHTTP1.Request.CharSet := 'utf-8';
//        Json := '{"transactionGroupId": "'+str+'", "status": "Cancel"}';
//        JsonToSend := TStringStream.Create(Utf8Encode(Json)); // D2007 and earlier only
//        try
//          //sResponse := idHTTP1.Post('http://localhost:5000/api/test1', JsonToSend);
//          sResponse := idHTTP1.Post('https://ktb.kluaynamthai.co.th/api/v1/PaymentCancel', JsonToSend);
//        except
//          on E: Exception do
//            ShowMessage('Error on request: '#13#10 + e.Message);
//        end;
//      finally
//        JsonToSend.Free;
//      end;
//    end;
//  finally
//    cds_u.Close;
//  end;
  if kntout.KTB='1' then
  begin
    CancelKTB();
  end;


  s := User.pb_cmp_cd+'-'+cds_head.FieldByName('fn_doc_type').AsString+cds_head.FieldByName('fn_doc_no').AsString;

  // อย่าลืมเปิด
//  sJson := DefaultVAR.SENT_HISTOBC_CANCEL_API_URL+'?doc='+s+'&remark='+note;
//  s := trim(dm_master.Sent_HISTOBC_Cancel_Api(sJson));
//  if s='"1"' then
//  begin
//    MessageDlg('มีข้อผิดต้นทาง บัญชี', mtError, [mbOK], 0);
//    Exit;
//  end;
    // end อย่าลืมเปิด

  SQLProcedure(VarArrayOf(['DOCNO_OPD_CANCEL_REMARK',
     (user.pb_cmp_cd),
    cds_head.FieldByName('op_hn').AsString,
    cds_head.FieldByName('op_vt_no').AsInteger,
    cds_head.FieldByName('op_vt_date').AsDateTime,
    cds_head.FieldByName('op_asgn_no').AsInteger,
    cds_head.FieldByName('op_asgn_date').AsDateTime,
    cds_head.FieldByName('fn_doc_no').AsString,
    cds_head.FieldByName('fn_doc_type').AsString,
     //(user.pb_user_cd)]));
     (retuser), note]));

  GetDB;
  MessageDlg('ยกเลิกเอกสารเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
  aresult := true;
end;

procedure TDocumentFNOPDFrm.b_newsimbClick(Sender: TObject);
var
  S, SS, SS_VAT: string;
  MISC: TMISC;
  PRT: TPRT;
  STR: string;
  VAT: double;
  file1: string;
  //doc_no: TStringList;
begin

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if cds_head.FieldByName('fn_doc_type').AsString='001' then //ใบเสร็จรับเงิน
  begin
      if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-001-SIMB.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-001-SIMB.rtm');
        PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-001-SIMB.rtm ไม่เจอ', mtError, [mbOK], 0);
        exit;
      end;

//      if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-001-A.rtm') then
//      begin
//        PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-001-A.rtm');
//        PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
//      end
//      else
//      begin
//        //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-001.rtm ไม่เจอ', mtError, [mbOK], 0);
//        //exit;
//      end;

  end;
  //else
  //if (SetDocType[i]='002') or (SetDocType[i]='003') then //ใบแจ้งหนี้    //ใบแจ้งค่าใช้จ่าย
  if (cds_head.FieldByName('fn_doc_type').AsString='002') then
  begin
    if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-002-SIMB.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-002-SIMB.rtm');
      PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_INVT);
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-002-SIMB.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
//    if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-002-A.rtm') then
//    begin
//      PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-002-A.rtm');
//      PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_INVT);
//    end
//    else
//    begin
//      //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-002.rtm ไม่เจอ', mtError, [mbOK], 0);
//      //exit;
//    end;
  end;

  if (cds_head.FieldByName('fn_doc_type').AsString='003') then
  begin
    if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-003-SIMB.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-003-SIMB.rtm');
      PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-003-SIMB.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
//    if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-003-A.rtm') then
//    begin
//      PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-003-A.rtm');
//      PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
//    end
//    else
//    begin
//      //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-003.rtm ไม่เจอ', mtError, [mbOK], 0);
//      //exit;
//    end;
  end;

  ss := 'select sum(fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+
  FormatFloat('0.00', cds_head.FieldByName('fn_vat').AsFloat/100)+')) as fn_paid_vat_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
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


    S := ' "select char(a.fn_doc_date, local) as fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_no_paper, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '+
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
      'where a.ip_an='''' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' order by a.fn_doc_no "';

       S := S +
      ';"SELECT grp, grp_des, bsg, bsg_des, bsg_des_detail, amount, discount, total FROM TABLE(F_FN_OP_KEEP_DOC_AMOUNT(:pb_cmp_cd, :fn_doc_no, :fn_doc_type)) a";';

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  
  PRT.caption := PChar(e_local_hn.Text+'_'+cds_head.FieldByname('fn_doc_no').AsString+'_'+cds_head.FieldByname('fn_doc_type').AsString);
  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
//  file1 := PRT.AFile;
//  file1 := Copy(file1, 0, length(file1)-4);
//  PRT.AFile := PWideChar(file1 + '-A.rtm');
//  if FileExists(PRT.AFile) then
//  begin
//    dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
//  end;
end;


procedure TDocumentFNOPDFrm.GetDB;
begin
  //CommandTextA := //'"select distinct rh.op_hn, rh.fn_doc_type, rh.fn_doc_no, rh.fn_doc_date, rs.pb_rec_des, ass.op_asgn_sts, dt.fn_doc_des, rtrim(ltrim(ar.firstname ||'' ''|| ar.name1)) as ar_name, rh.pb_user_now, rh.op_vt_no, rh.op_vt_date, rh.pb_user_last, rh.pb_user_now '+
  CommandTextA := 'select distinct rh.pb_cmp_cd, rh.op_hn, a.op_hn_local, rh.fn_doc_type, rh.fn_doc_no, rh.fn_doc_date, '+
                    'rs.pb_rec_des, dt.fn_doc_des, rtrim(ltrim(ar.firstname ||'' ''|| ar.name1)) as ar_name, '+
                    '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, '+
                    'rh.pb_user_now, rh.op_vt_no, rh.op_vt_date, rh.pb_user_last, rh.pb_user_now, rh.fn_pay_sts, '+
                    'rh.op_vt_no, rh.op_vt_date, rh.op_asgn_no, rh.op_asgn_date, rh.fn_vat, rh.fn_vat_extent, rh.fn_doc_no_paper, rh.fn_remark, case when rh.fn_paid_sts='''' then ''ยังไม่ได้ชำระ'' else '''' end as paid '+

                    //'(rh.op_vt_no||'' (''||rh.op_vt_date||'') / ''||rh.op_asgn_no||'' (''||rh.op_asgn_date||'')'') as vt_asgn '+
                    'from '+
                    'fnt_recept_head rh '+
                    'left join emm_employee f on(f.em_cmp_cd=rh.pb_cmp_cd and f.em_cd=rh.pb_user_now) '+
                    'left join opm_pt_local a on(a.op_hn=rh.op_hn and a.pb_cmp_cd=rh.pb_cmp_cd) '+
                    'left join opt_assign ass on(ass.op_hn=rh.op_hn and ass.op_vt_date=rh.op_vt_date and ass.op_vt_no=rh.op_vt_no and ass.pb_cmp_cd=rh.pb_cmp_cd) '+
                    'left join pbm_record_status rs on(rs.pb_rec_cd=rh.fn_pay_sts) '+
                    'left join fnm_document_type dt on(dt.fn_doc_type=rh.fn_doc_type) '+
                    'left join BCAR ar on (ar.code=rh.ar_cd) '+
                    //'where rh.fn_pay_sts is null and rh.op_hn='+QtdStr(e_hn.Text, '"');
                    //'where rh.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and rh.op_hn=')+QtdStr(e_hn.Text, ' and rh.fn_doc_type<>''004'' and rh.fn_doc_type<>''006'' and rh.ip_an='''' order by rh.fn_doc_date desc ');
                    'where rh.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and rh.op_hn=')+QtdStr(e_hn.Text, ' and rh.fn_doc_type in (''001'',''002'', ''003'') and rh.ip_an='''' order by rh.fn_doc_date desc ');
                    //' and rh.op_vt_no=')+QtdStr(FCDS.FieldByName('op_vt_no'), ' and rh.op_vt_date=')+QtdBDMY_WO_TIME(FCDS.FieldByName('op_vt_date'), '"');
                    //'where rh.fn_pay_sts<>''CANCEL'' and rh.op_hn='+QtdStr(e_hn.Text, '"');
  {CommandTextB := 'select rd.fn_cd, fc.fn_desthi, '+
                  '(case when rr.fn_vat_extent=''N'' then rd.fn_paid_amt when rr.fn_vat_extent=''I'' then rd.fn_paid_amt '+
                  'when rr.fn_vat_extent=''E'' then (rd.fn_paid_amt+(rd.fn_paid_amt*rr.fn_vat/100)) end) as fn_paid_amt, '+
                  '(case when rr.fn_vat_extent=''N'' then rd.fn_disc_amt when rr.fn_vat_extent=''I'' then rd.fn_disc_amt '+
                  'when rr.fn_vat_extent=''E'' then (rd.fn_disc_amt+(rd.fn_disc_amt*rr.fn_vat/100)) end) as fn_disc_amt, '+
                  //'((rd.fn_disc_amt)+(rd.fn_disc_amt*rr.fn_vat/100)) as fn_disc_amt, '+
                  'rd.fn_doc_date, rd.fn_doc_no '+
                  'from fnt_recept_detail rd '+
                  'left join fnt_recept_head rr on (rr.fn_doc_no=rd.fn_doc_no and rr.fn_doc_type=rd.fn_doc_type and rr.pb_cmp_cd=rd.pb_cmp_cd) '+
                  'left join fnm_code fc on (fc.fn_cd=rd.fn_cd) '+
                  'where rd.fn_doc_no=:fn_doc_no and rd.fn_doc_type=:fn_doc_type and rd.pb_cmp_cd=:pb_cmp_cd ';}
  CommandTextB := 'select rd.fn_cd, fc.fn_desthi, rd.fn_paid_amt, rd.fn_disc_amt, rd.fn_doc_date, rd.fn_doc_no '+
                  'from fnt_recept_detail rd '+
                  'left join fnm_code fc on (fc.fn_cd=rd.fn_cd) '+
                  'where rd.fn_doc_no=:fn_doc_no and rd.fn_doc_type=:fn_doc_type and pb_cmp_cd=:pb_cmp_cd ';                
  cds_head.Data := cds_head.DataRequest(VarArrayOf([CommandTextA, CommandTextB]));
  cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]);
end;

procedure TDocumentFNOPDFrm.b_print_documentClick(Sender: TObject);
var
  S, SS, SS_VAT: string;
  MISC: TMISC;
  PRT: TPRT;
  STR: string;
  VAT: double;
  file1: string;
  //doc_no: TStringList;
begin

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

  if cds_head.FieldByName('fn_doc_type').AsString='001' then //ใบเสร็จรับเงิน
  begin
    if DefaultPRT.PRT_SHOP='Y' then
    begin
      if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-001-Shop.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-001-Shop.rtm');
        PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-001-Shop.rtm ไม่เจอ', mtError, [mbOK], 0);
        exit;
      end;
    end
    else
    begin
      if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-001.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-001.rtm');
        PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-001.rtm ไม่เจอ', mtError, [mbOK], 0);
        exit;
      end;

//      if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-001-A.rtm') then
//      begin
//        PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-001-A.rtm');
//        PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
//      end
//      else
//      begin
//        //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-001.rtm ไม่เจอ', mtError, [mbOK], 0);
//        //exit;
//      end;
    end;
  end;
  //else
  //if (SetDocType[i]='002') or (SetDocType[i]='003') then //ใบแจ้งหนี้    //ใบแจ้งค่าใช้จ่าย
  if (cds_head.FieldByName('fn_doc_type').AsString='002') then
  begin
    if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-002.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-002.rtm');
      PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_INVT);
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-002.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
//    if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-002-A.rtm') then
//    begin
//      PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-002-A.rtm');
//      PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_INVT);
//    end
//    else
//    begin
//      //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-002.rtm ไม่เจอ', mtError, [mbOK], 0);
//      //exit;
//    end;
  end;

  if (cds_head.FieldByName('fn_doc_type').AsString='003') then
  begin
    if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-003.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-003.rtm');
      PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-003.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
//    if FileExists(path+F_REPORT_PATH+'FINOPD-REPEATED-003-A.rtm') then
//    begin
//      PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-REPEATED-003-A.rtm');
//      PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
//    end
//    else
//    begin
//      //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-REPEATED-003.rtm ไม่เจอ', mtError, [mbOK], 0);
//      //exit;
//    end;
  end;

  ss := 'select sum(fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+
  FormatFloat('0.00', cds_head.FieldByName('fn_vat').AsFloat/100)+')) as fn_paid_vat_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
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
    
  if cb_select_t_e.Checked then
  begin
    {ss := 'select sum(fn_paid_amt) as fn_paid_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
    cds_sum.Data := cds_sum.DataRequest(ss);
    SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    cds_sum.Close;}

    S := ' "select char(a.fn_doc_date, local) as fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_no_paper, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '+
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
      'where a.ip_an='''' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' order by a.fn_doc_no "';

    if DefaultPRT.PRT_SHOP='Y' then
    begin
      S := S+';"select * from v_rpt_detail_shop where pb_cmp_cd=:pb_cmp_cd and fn_doc_no=:fn_doc_no and fn_doc_type=:fn_doc_type "';
    end else if cb_simb.Checked then
    begin
      S := S +
        ';"select a.fn_doc_no, b.pb_des as fn_cd_des, '''' as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
        'from FNT_RECEPT_DETAIL_SIMB a '
        + 'left join PBM_SIMB b on (b.pb_cd=a.pb_cd) where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type AND a.FN_STATUS ='''' order by b.orderby"';
    end else
    begin
      S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, '+
             'a.fn_disc_amt, (a.fn_paid_amt) as fn_total '+
             'from fnt_recept_detail a '+
             'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
             'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type order by double(b.fn_cd)"';
    end;

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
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

    S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_no_paper, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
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
      'where a.ip_an='''' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' order by a.fn_doc_no "';

    if DefaultPRT.PRT_SHOP='Y' then
    begin
      S := S+';"select * from v_rpt_detail_shop where pb_cmp_cd=:pb_cmp_cd and fn_doc_no=:fn_doc_no and fn_doc_type=:fn_doc_type "';
    end else if cb_simb.Checked then
    begin
      S := S +
        ';"select a.fn_doc_no, b.pb_des as fn_cd_des, '''' as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
        'from FNT_RECEPT_DETAIL_SIMB a '
        + 'left join PBM_SIMB b on (b.pb_cd=a.pb_cd) where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type AND a.FN_STATUS ='''' order by b.orderby"';
    end
    else
    begin
      S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, '+
             '(a.fn_paid_amt) as fn_total '+
             'from fnt_recept_detail a '+
             'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
             'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type and a.fn_doc_date=:fn_doc_date order by double(b.fn_cd)"';
    end;
    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end;
  PRT.caption := PChar(e_local_hn.Text+'_'+cds_head.FieldByname('fn_doc_no').AsString+'_'+cds_head.FieldByname('fn_doc_type').AsString);
  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
  file1 := PRT.AFile;
  file1 := Copy(file1, 0, length(file1)-4);
  PRT.AFile := PWideChar(file1 + '-A.rtm');
  if FileExists(PRT.AFile) then
  begin
    dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
  end;
end;

procedure TDocumentFNOPDFrm.RemoveDuplicates(const stringList : TStringList);
var
   buffer: TStringList;
   cnt: Integer;
begin
   stringList.Sort;
   buffer := TStringList.Create;
   try
     buffer.Sorted := True;
     buffer.Duplicates := dupIgnore;
     buffer.BeginUpdate;
     for cnt := 0 to stringList.Count - 1 do
       buffer.Add(stringList[cnt]) ;
     buffer.EndUpdate;
     stringList.Assign(buffer) ;
   finally
     FreeandNil(buffer) ;
   end;
end;

procedure TDocumentFNOPDFrm.b_receptClick(Sender: TObject);
var
  s: string;
begin
  if kntout.KTB<>'1' then
  begin
    exit;
  end;
  
  if (cds_head.FieldByName('paid').AsString<>'') then
  begin
    if MessageDlg('ยืนยันเก็บใบเสร็จ', mtConfirmation, [mbOK, mbCancel], 0)=ID_OK then
    begin
      s := 'update FNT_RECEPT_HEAD set fn_paid_sts=''PAY'' where pb_cmp_cd='''+user.pb_cmp_cd+
        ''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+
        ''' and fn_doc_type='''+cds_head.FieldByName('fn_doc_type').AsString+'''';
      cds_update.CommandText := s;
      cds_update.Execute;
      MessageDlg('ยืนยันเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
      GetDB;
    end;
  end;
end;

procedure TDocumentFNOPDFrm.b_rightallClick(Sender: TObject);
var
  S, SS, SS_VAT: string;
  MISC: TMISC;
  PRT: TPRT;
  STR, sum_str: string;
  VAT, sum: double;
  i: integer;
  OP_VT_DATE, OP_VT_TIME, PB_NOW: TDateTime;
  PB_CMP_CD, OP_HN , OP_HN_LOCAL, FN_DOC_NO, FN_DOC_TYPE, FN_DOC_DES, PT_NAME,	NOW_NAME,	OP_ASGN_NO,	OP_VT_NO, AR, BILLADDRESS,
  FN_PAY_DES, PB_CMP_DES, PB_CMP_ADDR, DR_DES, FN_PAY_STS, FN_USER, PB_DEP_DES, OP_ID_NO, TAXNO: string;
  drs: TStringList;
  //doc_no: TStringList;
begin
  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');

    s := 'select pay from v_sum_fin_detail_opd a where a.pb_cmp_cd='''+user.pb_cmp_cd+
    ''' and a.op_hn='''+cds_head.FieldByName('op_hn').AsString+''' and a.op_vt_date='+QtdBDMY_WO(cds_head.FieldByName('op_vt_date').AsDateTime, '');
    //SS_VAT := 0;
    cds_sum.Data := cds_sum.DataRequest(s);
    sum := cds_sum.FieldByName('pay').AsInteger;
    if sum>0 then
      sum_str := BathStrThai(sum);
    cds_sum.Close;
    S := 'select * from v_fin_head '+
      'where pb_cmp_cd='''+user.pb_cmp_cd+''' and op_hn='''+cds_head.FieldByname('op_hn').AsString+''' and op_vt_date='+QtdBDMY_WO(cds_head.FieldByName('op_vt_date').AsDateTime, '');
    AR := '';
    OP_ASGN_NO := '';
    cds_sum.Data := cds_sum.DataRequest(s);
    drs := TStringList.Create;
    try
      try
        drs.Duplicates := dupError;
        while not cds_sum.eof do
        begin
          if Length(AR)<=Length(cds_sum.FieldByName('AR').AsString) then
          begin
            AR := cds_sum.FieldByName('AR').AsString;
            OP_HN := cds_sum.FieldByName('op_hn').AsString;
            OP_HN_LOCAL := cds_sum.FieldByName('op_hn_local').AsString;
            OP_VT_DATE := cds_sum.FieldByName('op_vt_date').AsDateTime;
            FN_DOC_NO := cds_sum.FieldByName('fn_doc_no').AsString;
            BILLADDRESS := cds_sum.FieldByName('billaddress').AsString;
            PT_NAME := cds_sum.FieldByName('pt_name').AsString;
            fn_pay_des := cds_sum.FieldByName('fn_pay_des').AsString;
            FN_DOC_DES := cds_sum.FieldByName('FN_DOC_DES').AsString;
            NOW_NAME := cds_sum.FieldByName('NOW_NAME').AsString;
            OP_VT_NO := cds_sum.FieldByName('OP_VT_NO').AsString;
            FN_PAY_DES := cds_sum.FieldByName('FN_PAY_DES').AsString;
            PB_CMP_DES := cds_sum.FieldByName('PB_CMP_DES').AsString;
            PB_CMP_ADDR := cds_sum.FieldByName('PB_CMP_ADDR').AsString;
            FN_USER := cds_sum.FieldByName('FN_USER').AsString;
            PB_DEP_DES := cds_sum.FieldByName('PB_DEP_DES').AsString;
            OP_ID_NO := cds_sum.FieldByName('OP_ID_NO').AsString;
            TAXNO := cds_sum.FieldByName('TAXNO').AsString;
            OP_ASGN_NO := cds_sum.FieldByName('OP_ASGN_NO').AsString;
          end;
          drs.Add(cds_sum.FieldByName('DR_DES').AsString);
          cds_sum.Next;
        end;
        cds_sum.Close;
        RemoveDuplicates(drs);
        DR_DES := '';
        for I := 0 to drs.Count - 1 do
        begin
          DR_DES := DR_DES + ', '+drs[0];
        end;
        DR_DES := trim(DR_DES);
        DR_DES := copy(DR_DES, 2, length(DR_DES)-1);
      except

      end;
    finally
      drs.Free;
    end;

    s := '"select '''+AR+''' as AR, '''+OP_HN+''' as OP_HN, '''+OP_HN_LOCAL+''' as OP_HN_LOCAL, '''+FormatDateTime('dd/mm/yyyy', OP_VT_DATE)+''' as OP_VT_DATE, '+
         ''''+FN_DOC_NO+''' as FN_DOC_NO, '''+BILLADDRESS+''' as BILLADDRESS, '''+PT_NAME+''' as PT_NAME, '+
         ''''+fn_pay_des+''' as fn_pay_des, '''+FN_DOC_DES+''' as FN_DOC_DES, '''+NOW_NAME+''' as NOW_NAME, '+
         ''''+OP_VT_NO+''' as OP_VT_NO, '''+FN_PAY_DES+''' as FN_PAY_DES, '''+PB_CMP_DES+''' as PB_CMP_DES, '+
         ''''+PB_CMP_ADDR+''' as PB_CMP_ADDR, '''+DR_DES+''' as DR_DES, '''+FN_USER+''' as FN_USER, '+
         ''''+PB_DEP_DES+''' as PB_DEP_DES, '''+OP_ID_NO+''' as OP_ID_NO, '''+TAXNO+''' as TAXNO, '+
         ''''+sum_str+''' as sum_str, '''+user.pb_cmp_cd+''' as pb_cmp_cd, '''+OP_ASGN_NO+''' as OP_ASGN_NO '+
         ' from opm_pt where op_hn='''+cds_head.FieldByname('op_hn').AsString+'''"';
      S := S+';"select * from v_fin_detail_opd '+
             'where pb_cmp_cd='''+user.pb_cmp_cd+''' and op_hn='''+cds_head.FieldByname('op_hn').AsString+''' and op_vt_date='+
             QtdBDMY_WO(cds_head.FieldByname('op_vt_date').AsDateTime, ' order by fn_cd"');
    PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-RIGHT-ALL.rtm');
    PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  PRT.caption := PChar(e_local_hn.Text+'_'+cds_head.FieldByname('fn_doc_no').AsString+'_'+cds_head.FieldByname('fn_doc_type').AsString);
  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
end;

procedure TDocumentFNOPDFrm.b_rptClick(Sender: TObject);
var
  s: string;
begin
  //s := 'https://report.kluaynamthai.co.th/ReportViewer?name=FinanceOpd&param=pb_cmp_cd%3D'+
  s := ImageOPDURL.UrlReport+'name=FinanceOpd&param=pb_cmp_cd%3D'+
    User.pb_cmp_cd+'%26fn_doc_no%3D'+cds_head.FieldByName('fn_doc_no').AsString+'%26fn_doc_type%3D'+cds_head.FieldByName('fn_doc_type').AsString+'&export=PDF';
  OpenWebPage(s);
end;

function TDocumentFNOPDFrm.AuthX: TAuthA;
var
  Json: string;
  sResponse: string;
  JsonToSend: TStringStream;
  visitDate: TDate;
  visitDateStr: string;
  visitNo: string;
  response: TStringList;
  inx: integer;
  ctx: TSuperRttiContext;
  Obj: ISuperObject;
begin
  Json := '{"compCode": "'+User.pb_cmp_cd+'", "userCode": "'+user.pb_user_cd+'", "userPass":"'+user.pb_user_pwd+'"}';
  response := TStringList.Create();
  try
    clHttpRequest1.BuildJSONRequest(json);
    clHttpRequest1.Header.ContentType := 'application/json';
    clHttpRequest1.Header.CharSet :=  'utf-8';
    try
      clHttp1.Post('https://his-api.kluaynamthai.co.th/api/v1/Token', clHttpRequest1, response);
       response[0];

       ctx := TSuperRttiContext.Create;
        Obj := SO(response[0]);
        result := ctx.AsType<TAuthA>(Obj);
      inx := response.IndexOf('AccessToken');
    except
      on E: Exception do
        ShowMessage('Error on request: '#13#10 + e.Message);
    end;
  finally
    response.Free;
    //JsonToSend.Free;
  end;
end;


procedure TDocumentFNOPDFrm.b_to_sendClick(Sender: TObject);
var
  Json: string;
  sResponse: string;
  JsonToSend: TStringStream;
  visitDate: TDate;
  visitDateStr: string;
  visitNo: string;
  response: TStringList;
  //auth: string;
  auth: TAuthA;
  ss: string;
  //docno: string;
begin
  //Json := '{"name": "Text", "Description": "TEST1"}';

  if kntout.KTB<>'1' then
  begin
    exit;
  end;
  
  if (cds_head.FieldByName('fn_doc_type').AsString<>'001') then
  begin
    ShowMessage('ประเภทเอกสารต้องเป็น เงินสด');
    exit;
  end;

  auth := AuthX();
  visitDate := cds_head.FieldByName('op_vt_date').AsDateTime;
  visitDateStr := FormatDateTime('yyyy-mm-dd', visitDate);
  visitNo := cds_head.FieldByName('op_vt_no').AsString;
  Json := '{"PB_CMP_CD": "'+cds_head.FieldByName('pb_cmp_cd').AsString+'", "op_vt_date": "'+visitDateStr+'", "op_vt_no":'+visitNo+'}';
  response := TStringList.Create();
  try
    clHttpRequest1.BuildJSONRequest(json);
    clHttpRequest1.Header.ContentType := 'application/json';
    clHttpRequest1.Header.CharSet :=  'utf-8';
    clHttpRequest1.Header.Authorization := 'Bearer '+ auth.ResultData[0].AccessToken;
    try
      clHttp1.Post('https://ktb.kluaynamthai.co.th/api/v1/payment', clHttpRequest1, response);
      ss := response[0]
    except
      on E: Exception do
        ShowMessage('Error on request: '#13#10 + e.Message);
    end;
  finally
    response.Free;
    //JsonToSend.Free;
  end;

end;

procedure TDocumentFNOPDFrm.CancelKTB;
var
  Json: string;
  sResponse: string;
  JsonToSend: TStringStream;
  visitDate: TDate;
  visitDateStr: string;
  visitNo: string;
  response: TStringList;
  //auth: string;
  auth: TAuthA;
  ss, s, str: string;
  //docno: string;
begin
  //Json := '{"name": "Text", "Description": "TEST1"}';
//  if (cds_head.FieldByName('fn_doc_type').AsString<>'001') then
//  begin
//    ShowMessage('ประเภทเอกสารต้องเป็น เงินสด');
//    exit;
//  end;

  s := 'select REQ_TRANSACTIONGROUPID from PMT_KTB_PAYMENT_CNCL_RES where pb_cmp_cd='''+cds_head.FieldByName('pb_cmp_cd').AsString+
    ''' and op_hn='''+cds_head.FieldByName('op_hn').AsString+''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' ';
  cds_u.CommandText := s;
  cds_u.Open;


  str := cds_u.FieldByName('REQ_TRANSACTIONGROUPID').AsString;
  if (trim(str)<>'') then
  begin
    try
      auth := AuthX();
      response := TStringList.Create();
      Json := '{"transactionGroupId": "'+str+'", "status": "Cancel"}';
      clHttpRequest1.BuildJSONRequest(json);
      clHttpRequest1.Header.ContentType := 'application/json';
      clHttpRequest1.Header.CharSet :=  'utf-8';
      clHttpRequest1.Header.Authorization := 'Bearer '+ auth.ResultData[0].AccessToken;
      try
        clHttp1.Post('https://ktb.kluaynamthai.co.th/api/v1/PaymentCancel', clHttpRequest1, response);
        //ShowMessage('pdg]');
      except
        on E: Exception do
          ShowMessage('Error on request: '#13#10 + e.Message);
      end;
    finally
      response.Free;
      //JsonToSend.Free;
    end;
  end;
  cds_u.Close;


//  s := 'select REQ_TRANSACTIONGROUPID from PMT_KTB_PAYMENT_CNCL_RES where pb_cmp_cd='''+cds_head.FieldByName('pb_cmp_cd').AsString+
//    ''' and op_hn='''+cds_head.FieldByName('op_hn').AsString+''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' ';
//  cds_u.CommandText := s;
//  cds_u.Open;
//  try
//    str := cds_u.FieldByName('REQ_TRANSACTIONGROUPID').AsString;
//    if (trim(str)<>'') then
//    begin
//      try
//        idHTTP1.Request.ContentType := 'application/json';
//        idHTTP1.Request.CharSet := 'utf-8';
//        Json := '{"transactionGroupId": "'+str+'", "status": "Cancel"}';
//        JsonToSend := TStringStream.Create(Utf8Encode(Json)); // D2007 and earlier only
//        try
//          //sResponse := idHTTP1.Post('http://localhost:5000/api/test1', JsonToSend);
//          sResponse := idHTTP1.Post('https://ktb.kluaynamthai.co.th/api/v1/PaymentCancel', JsonToSend);
//        except
//          on E: Exception do
//            ShowMessage('Error on request: '#13#10 + e.Message);
//        end;
//      finally
//        JsonToSend.Free;
//      end;
//    end;
//  finally
//    cds_u.Close;
//  end;
end;


procedure TDocumentFNOPDFrm.PaymentCancel(transactionGroupId: string);
var
  Json: string;
  sResponse: string;
  JsonToSend: TStringStream;

begin
  Json := '{"transactionGroupId": "'+transactionGroupId+'", "status": "Cancel"}';
  JsonToSend := TStringStream.Create(Utf8Encode(Json));
  //in D2009 and later, use this instead:
  //JsonToSend := TStringStream.Create(Json, TEncoding.UTF8);
  try
    idHTTP1.Request.ContentType := 'application/json';
    idHTTP1.Request.CharSet := 'utf-8';
    try
      //sResponse := idHTTP1.Post('http://localhost:5000/api/test1', JsonToSend);
      sResponse := idHTTP1.Post('https://ktb.kluaynamthai.co.th/api/v1/PaymentCancel', JsonToSend);
    except
      on E: Exception do
        ShowMessage('Error on request: '#13#10 + e.Message);
    end;
  finally
    JsonToSend.Free;
  end;

end;

procedure TDocumentFNOPDFrm.g_headDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  sfn_doc_no_paper: string;
begin
//
  if cds_head.FieldByName('fn_doc_no_paper').AsString <> '' then
    exit;

  sfn_doc_no_paper := inputbox('ระบุเลขเอกสารจากเล่ม', 'กรอกเลขที่เอกสาร', '');

  if Trim(sfn_doc_no_paper) = '' then
    exit;

  cds_head.Edit;
  cds_head.FieldByName('fn_doc_no_paper').AsString := sfn_doc_no_paper;
//  cds_head.Post;

  cds_update.CommandText := 'update fnt_recept_head set fn_doc_no_paper = '''+sfn_doc_no_paper+''', pb_user_last='+
  QtdStr(cds_head.FieldByName('pb_user_now').AsString, ', pb_user_now=')+
  QtdStr(user.pb_user_cd, ' ')+
    'where fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no'), ' and fn_doc_type=')+
  QtdStr(cds_head.FieldByName('fn_doc_type'), ' ');

  cds_update.Execute;

end;

procedure TDocumentFNOPDFrm.g_headDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    if (ARecord.Values[g_headDBTableView1Column7.Index]='CANCEL') then
    begin
      AStyle := cxCancel;
      exit;
    end;
    if (ARecord.Values[g_headDBTableView1Column15.Index]<>'') then
    begin
      AStyle := cxStyle2;
      exit;
    end;
  end;
end;

procedure TDocumentFNOPDFrm.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TDocumentFNOPDFrm.bSummaryOPDClick(Sender: TObject);
var
  S, SS, SS_VAT: string;
  MISC: TMISC;
  PRT: TPRT;
  STR: string;
  VAT: double;
begin

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');


  if FileExists(path+F_REPORT_PATH+'FINOPD-SUMMARY-SSO.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-SUMMARY-SSO.rtm');
    PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
  end
  else
  begin
    MessageDlg('ไม่พบ Report '+path+F_REPORT_PATH+'FINOPD-SUMMARY-SSO.rtm', mtError, [mbOK], 0);
    exit;
  end;

  ss := 'select sum(fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+
  FormatFloat('0.00', cds_head.FieldByName('fn_vat').AsFloat/100)+')) as fn_paid_vat_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
  cds_sum.Data := cds_sum.DataRequest(ss);
  //cds_sum.Data := cds_sum.DataRequest(ss);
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

  if cb_select_t_e.Checked then
  begin

    S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_no_paper, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
      '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1) as ar, h.billaddress, '+
      'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
      SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, a.pb_now, z.pb_dep_des,'''+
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
      'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
      'left join emm_employee em on(em.em_cmp_cd=u.em_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, c.fn_expgrp3_des as fn_summary_des, sum(a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, sum(a.fn_servchr_amt), '+
           'sum(a.fn_disc_amt), sum(a.fn_paid_amt) as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'left join fnm_expend_grp3 c on (c.fn_expgrp3_cd=b.fn_expgrp3_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type '+
           'group by a.fn_doc_no, c.fn_expgrp3_des "';

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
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

    S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_no_paper, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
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
      'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
      'left join emm_employee em on(em.em_cmp_cd=u.em_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, c.fn_expgrp3_des as fn_summary_des, sum(a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, sum(a.fn_servchr_amt), '+
           'sum(a.fn_disc_amt), sum(a.fn_paid_amt) as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'left join fnm_expend_grp3 c on (c.fn_expgrp3_cd=b.fn_expgrp3_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type '+
           'group by a.fn_doc_no, c.fn_expgrp3_des "';

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end;
  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
end;


procedure TDocumentFNOPDFrm.bSummaryUCClick(Sender: TObject);
var
  S, SS, SS_VAT: string;
  MISC: TMISC;
  PRT: TPRT;
  STR: string;
  VAT: double;
begin

  if cb_preview.Checked then
    PRT.DeviceType := PChar('Screen')
  else
    PRT.DeviceType := PChar('Printer');


  if FileExists(path+F_REPORT_PATH+'FINOPD-SUMMARY.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-SUMMARY.rtm');
    PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-SUMMARY.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  ss := 'select sum(fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+
  FormatFloat('0.00', cds_head.FieldByName('fn_vat').AsFloat/100)+')) as fn_paid_vat_amt from fnt_recept_detail '+
          'where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+'''';
  cds_sum.Data := cds_sum.DataRequest(ss);
  //cds_sum.Data := cds_sum.DataRequest(ss);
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

  if cb_select_t_e.Checked then
  begin

    S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_no_paper, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
      '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1) as ar, h.billaddress, '+
      'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
      SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, a.pb_now, z.pb_dep_des,'''+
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
      'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
      'left join emm_employee em on(em.em_cmp_cd=u.em_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, c.fn_summary_des, sum(a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, sum(a.fn_servchr_amt), '+
           'sum(a.fn_disc_amt), sum(a.fn_paid_amt) as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'left join fnm_summary c on (c.fn_summary_cd=b.fn_summary_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type '+
           'group by a.fn_doc_no, c.fn_summary_des "';

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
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

    S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_no_paper, a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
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
      'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
      'left join emm_employee em on(em.em_cmp_cd=u.em_cmp_cd and em.em_cd=c.pb_user_create) '+
      'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByname('fn_doc_no').AsString+''' and a.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, c.fn_summary_des, sum(a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, sum(a.fn_servchr_amt), '+
           'sum(a.fn_disc_amt), sum(a.fn_paid_amt) as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'left join fnm_summary c on (c.fn_summary_cd=b.fn_summary_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type '+
           'group by a.fn_doc_no, c.fn_summary_des "';


    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
  end;

  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
end;


procedure TDocumentFNOPDFrm.b_cancelallClick(Sender: TObject);
var
  Last: string;
  D: TdateTime;
  i: integer;
begin
  //D := QtdBDMY_WO_TIME(GetDateTimeFromServer(dm_master.TSocketConnection), '');
  //D := GetDateTimeFromServer(dm_master.socket_conn);
  //i := Trunc(D);
  {D := dm_master.GetDateTime;
  if Trunc(D)<>
     Trunc(cds_head.FieldByName('fn_doc_date').AsDateTime) then
  begin
    MessageDlg('ยกเลิกไม่ได้เพราะวันที่ต่างกัน', mtError, [mbOK], 0);
    exit;
  end;

  if MessageDlg('คุณต้องการจะยกเลิกเลขที่เอกกระสารทั้งหมดหรือไม่', mtError, [mbYes,mbNo], 0)=mrno then
  begin
    exit;
  end;

  cds_update.CommandText := 'update opt_visit set op_vt_fn_sts='''' where op_hn='+
    QtdStr(cds_head.FieldByName('op_hn'), ' and op_vt_no=')+
    QtdStr(cds_head.FieldByName('op_vt_no'), ' and op_vt_date=')+
    QtdBDMY_WO_TIME(cds_head.FieldByName('op_vt_date'), '');
  cds_update.Execute;

  cds_update.CommandText := 'update opt_assign set op_asgn_fn_sts='''' where op_hn='+
    QtdStr(cds_head.FieldByName('op_hn'), ' and op_vt_no=')+
    QtdStr(cds_head.FieldByName('op_vt_no'), ' and op_vt_date=')+
    QtdBDMY_WO_TIME(cds_head.FieldByName('op_vt_date'), '');
  cds_update.Execute;

  cds_update.CommandText := 'update fnt_recept_head set fn_pay_sts=''CANCEL'', pb_user_last='+
    QtdStr(cds_head.FieldByName('pb_user_last').AsString, ', pb_user_now=')+
    QtdStr(user.pb_user_cd, ' ')+
    'where fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no'), ' and fn_doc_type=')+
    QtdStr(cds_head.FieldByName('fn_doc_type'), ' ');
  cds_update.Execute;

  cds_update.CommandText := 'update fnt_recept_detail_opd set fn_sts=''CANCEL'' '+
    'where fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no'), ' ');
  cds_update.Execute;

  GetDB;
  aresult := true;}
end;

end.
