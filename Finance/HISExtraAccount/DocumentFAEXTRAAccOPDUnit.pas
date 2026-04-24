unit DocumentFAEXTRAAccOPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxCurrencyEdit, Menus, cxContainer,
  siComp, DBClient, cxTextEdit, StdCtrls, cxCheckBox, cxButtons, cxPC,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, cxMaskEdit, cxDropDownEdit,
  cxCalendar, commonkhs, dmMasterUnit, CommonDll, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator,
  cxPCdxBarPopupMenu, ComCtrls, dxCore, cxDateUtils;

type
  TfrmDocumentFAEXTRAAccOPD = class(TForm)
    g_head: TcxGrid;
    g_headDBTableView1: TcxGridDBTableView;
    g_headDBTableView1Column8: TcxGridDBColumn;
    g_headDBTableView1Column1: TcxGridDBColumn;
    g_headDBTableView1Column2: TcxGridDBColumn;
    g_headDBTableView1Column3: TcxGridDBColumn;
    g_headDBTableView1Column4: TcxGridDBColumn;
    g_headDBTableView1Column5: TcxGridDBColumn;
    g_headDBTableView1Column6: TcxGridDBColumn;
    g_headDBTableView1Column7: TcxGridDBColumn;
    g_headLevel1: TcxGridLevel;
    g_detail: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxGridDBTableView1Column5: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    b_cancel: TcxButton;
    b_print_document: TcxButton;
    b_close: TcxButton;
    cb_preview: TcxCheckBox;
    cb_thai_eng: TcxCheckBox;
    cds_head: TClientDataSet;
    ds_head: TDataSource;
    cds_detail: TClientDataSet;
    ds_detail: TDataSource;
    cds_update: TClientDataSet;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxCancel: TcxStyle;
    siLang1: TsiLang;
    cds_search: TClientDataSet;
    cds_sum: TClientDataSet;
    ClientDataSet1: TClientDataSet;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    b_datetime_start: TcxDateEdit;
    b_datetime_end: TcxDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    e_hn_local: TcxTextEdit;
    Label4: TLabel;
    b_search: TcxButton;
    e_op_name: TcxTextEdit;
    b_clr: TcxButton;
    cb_check_date: TcxCheckBox;
    g_headDBTableView1Column9: TcxGridDBColumn;
    g_headDBTableView1Column10: TcxGridDBColumn;
    g_headDBTableView1Column11: TcxGridDBColumn;
    cb_checkar: TcxCheckBox;
    procedure b_searchClick(Sender: TObject);
    procedure cb_check_datePropertiesChange(Sender: TObject);
    procedure b_datetime_startKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure b_cancelClick(Sender: TObject);
    procedure b_print_documentClick(Sender: TObject);
    procedure b_clrClick(Sender: TObject);
    procedure b_datetime_startExit(Sender: TObject);
    procedure g_headDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetDB;
  end;

var
  frmDocumentFAEXTRAAccOPD: TfrmDocumentFAEXTRAAccOPD;

function ExecDocumentFAEXTRAAccOPD: boolean; 

implementation

uses dmPrintUnit, MainUnit, frmPasswordUnit;

{$R *.dfm}

function ExecDocumentFAEXTRAAccOPD: boolean;
begin
  frmDocumentFAEXTRAAccOPD := TfrmDocumentFAEXTRAAccOPD.Create(Application);
  try
    frmDocumentFAEXTRAAccOPD.b_datetime_start.Date := dm_master.GetDateTime;
    frmDocumentFAEXTRAAccOPD.b_datetime_end.Date := frmDocumentFAEXTRAAccOPD.b_datetime_start.Date;
    frmDocumentFAEXTRAAccOPD.ShowModal;
  finally
    frmDocumentFAEXTRAAccOPD.Free;
  end;  
end;

procedure TfrmDocumentFAEXTRAAccOPD.b_searchClick(Sender: TObject);
begin
  GetDB;
end;

procedure TfrmDocumentFAEXTRAAccOPD.GetDB;
var
  CommandTextA, CommandTextB: string;
begin
  if cb_check_date.Enabled then
  begin
    if (trim(b_datetime_start.Text)='') and (trim(b_datetime_end.Text)='') then
    begin
      MessageDlg('ต้องกำหนดวันที่', mtError, [mbOK], 0);
      if (trim(b_datetime_start.Text)='') then
      begin
        b_datetime_start.SetFocus;
        exit;
      end;
      if (trim(b_datetime_end.Text)='') then
      begin
        b_datetime_end.SetFocus;
        exit;
      end;
    end;
  end
  else
  begin
    if (trim(e_hn_local.Text)='') and (trim(e_op_name.Text)='') then
    begin
      MessageDlg('ต้องหนด HN หรือ ชื่อ', mtError, [mbOK], 0);
      if (trim(e_hn_local.Text)='') then
      begin
        e_hn_local.SetFocus;
        exit;
      end;
      if (trim(e_op_name.Text)='') then
      begin
        e_op_name.SetFocus;
        exit;
      end;
    end;
  end;  

  if cb_check_date.Checked then
  begin
    CommandTextA := 'select * from v_extraacc_head '+
                    'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and (pb_now between ')+
                    QtdBDMY(b_datetime_start.Date, '00:00:00.000000', ' and ')+
                    QtdBDMY(b_datetime_end.Date, '23:59:59.999999', ') and fn_doc_type=''009'' order by fn_doc_date desc ');
    CommandTextB := 'select rd.fn_cd, fc.fn_desthi, '+
                    'rd.fn_paid_amt, '+
                    'rd.fn_paid_amt, '+
                    'rd.fn_disc_amt, '+
                    'rd.fn_doc_date, rd.fn_doc_no '+
                    'from fnt_recept_detail rd '+
                    'left join fnt_recept_head rr on (rr.fn_doc_no=rd.fn_doc_no and rr.fn_doc_type=rd.fn_doc_type and rr.pb_cmp_cd=rd.pb_cmp_cd) '+
                    'left join fnm_code fc on (fc.fn_cd=rd.fn_cd) '+
                    'where rd.fn_doc_no=:fn_doc_no and rd.fn_doc_type=:fn_doc_type and rd.pb_cmp_cd=:pb_cmp_cd ';
    cds_head.Data := cds_head.DataRequest(VarArrayOf([CommandTextA, CommandTextB]));                
    cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]);
  end
  else
  begin
    if trim(e_hn_local.Text)<>'' then
    begin
      CommandTextA := 'select * from v_extraacc_head '+
                      'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and op_hn_local=')+QtdStr(e_hn_local.Text, ' order by fn_doc_date desc');
    end
    else if trim(e_op_name.Text)<>'' then
    begin
      CommandTextA := 'select * from v_extraacc_head '+
                      'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and op_name like ')+QtdStr(e_hn_local.Text+'%', ' order by fn_doc_date desc');
    end;
    CommandTextB := 'select rd.fn_cd, fc.fn_desthi, '+
                    'rd.fn_paid_amt, '+
                    'rd.fn_paid_amt, '+
                    'rd.fn_disc_amt, '+
                    'rd.fn_doc_date, rd.fn_doc_no '+
                    'from fnt_recept_detail rd '+
                    'left join fnt_recept_head rr on (rr.fn_doc_no=rd.fn_doc_no and rr.fn_doc_type=rd.fn_doc_type and rr.pb_cmp_cd=rd.pb_cmp_cd) '+
                    'left join fnm_code fc on (fc.fn_cd=rd.fn_cd) '+
                    'where rd.fn_doc_no=:fn_doc_no and rd.fn_doc_type=:fn_doc_type and rd.pb_cmp_cd=:pb_cmp_cd ';
    cds_head.Data := cds_head.DataRequest(VarArrayOf([CommandTextA, CommandTextB]));
    cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]);
  end;
  if cds_head.IsEmpty then
  begin
    MessageDlg('ไม่มีข้อมูล', mtError, [mbOK], 0);
  end;
end;

procedure TfrmDocumentFAEXTRAAccOPD.g_headDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
if (ARecord is TcxGridDataRow) then
  begin
    if  (ARecord.Values[g_headDBTableView1Column7.Index]='CANCEL') then
    begin
      AStyle := cxCancel;
    end;
  end;
end;

procedure TfrmDocumentFAEXTRAAccOPD.cb_check_datePropertiesChange(
  Sender: TObject);
begin
  if TcxCheckBox(Sender).Checked then
  begin
    b_datetime_start.Enabled := true;
    b_datetime_end.Enabled := true;
    e_hn_local.Enabled := false;
    e_op_name.Enabled := false;
  end
  else
  begin
    b_datetime_start.Enabled := false;
    b_datetime_end.Enabled := false;
    e_hn_local.Enabled := true;
    e_op_name.Enabled := true;
  end;
end;

procedure TfrmDocumentFAEXTRAAccOPD.b_datetime_startKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  NextKeyEnter(handle, Key, Shift);
end;

procedure TfrmDocumentFAEXTRAAccOPD.b_cancelClick(Sender: TObject);
var
  Last: string;
  D: TdateTime;
  i: integer;
  PR: TPasswordResult;
  retUser: string;
begin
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

  PR := ExecPassword(self, b_cancel, retUser);
  if PR=pwrNotOK then
  begin
    ShowMessage('Access Denied');
    Exit;
  end
  else if PR=pwrNone then
  begin
    Exit;
  end;

  if not (MessageDlg('คุณต้องการจะยกเลิกเลขที่เอกกระสาร '+cds_head.FieldByName('fn_doc_no').AsString+' Type ของ '+cds_head.FieldByName('op_hn_local').AsString+' หรือไม่', mtError, [mbYes,mbNo], 0)=mryes) then
  begin
    exit;
  end;
  
  SQLProcedure(VarArrayOf(['DOCNO_OPD_CANCEL',
     (user.pb_cmp_cd),
    cds_head.FieldByName('op_hn').AsString,
    cds_head.FieldByName('op_vt_no').AsInteger,
    cds_head.FieldByName('op_vt_date').AsDateTime,
    cds_head.FieldByName('op_asgn_no').AsInteger,
    cds_head.FieldByName('op_asgn_date').AsDateTime,
    cds_head.FieldByName('fn_doc_no').AsString,
    cds_head.FieldByName('fn_doc_type').AsString,
      (retUser)]));
     //(user.pb_user_cd)]));

  GetDB;
  MessageDlg('ยกเลิกเอกสารเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
  //aresult := true;
end;

procedure TfrmDocumentFAEXTRAAccOPD.b_print_documentClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  S: string;
  A: Double;
  B: TBookmark;
  SS, SS_VAT: string;
begin
  A := 0;
  ss := 'select sum(a.fn_paid_amt) as fn_paid_amt, '+
        'sum(case when b.fn_vat_extent=''N'' then a.fn_paid_amt when b.fn_vat_extent=''I'' then a.fn_paid_amt '+
        'when b.fn_vat_extent=''E'' then (a.fn_paid_amt+(a.fn_paid_amt*b.fn_vat/100)) end) as fn_paid_vat_amt '+
        'from fnt_recept_detail a left join fnt_recept_head b on(b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type and b.pb_cmp_cd=a.pb_cmp_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' and a.fn_doc_type=''009'' ';
        //' group by b.fn_vat_extent, a.fn_paid_amt, b.fn_vat ';
  cds_sum.Data := cds_sum.DataRequest(ss);
  if cb_thai_eng.Checked then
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

  if cb_checkar.Checked then
  begin
    if cb_thai_eng.Checked then
    begin
      S := ' "select a.pb_cmp_cd, a.op_hn, b.op_hn_local, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
      's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+SS_VAT+''' as BathDes, '''+user.pb_user_des+''' as user_name, a.fn_vat, a.fn_vat_extent, a.fn_pay_sts, '+
      //'rtrim(ltrim(v.firstname ||'' ''|| v.name1||'' (''||a.ar_cd||'')'')) as ar_name, '+
      'rtrim(ltrim(v.firstname ||'' ''|| v.name1)) as ar_name, '+
      'v.billaddress as ar_addr, a.op_vt_no, a.op_asgn_no, a.op_vt_date, a.op_asgn_date, a.fn_pay_cd, z.fn_pay_des, v.taxno '+
      'from fnt_recept_head a '+
      'left join fnm_extraacc b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.pb_cmp_cd and b.pb_inout=a.pb_inout) '+
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join bcar v on(v.code=a.ar_cd) '+
      'left join fnm_pay z on(z.fn_pay_cd=a.fn_pay_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' and fn_doc_type=''009'' and a.pb_inout='''+cds_head.FieldByName('pb_inout').AsString+''' order by a.fn_doc_no "';
      S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt, a.fn_paid_amt as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
    end
    else
    begin
      S := ' "select a.pb_cmp_cd, a.op_hn, b.op_hn_local, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
      's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+SS_VAT+''' as BathDes, '''+user.pb_user_des+''' as user_name, a.fn_vat, a.fn_vat_extent, a.fn_pay_sts, '+
      //'rtrim(ltrim(v.firstname ||'' ''|| v.name1||'' (''||a.ar_cd||'')'')) as ar_name, '+
      'rtrim(ltrim(v.firstname ||'' ''|| v.name1)) as ar_name, '+
      'v.billaddress as ar_addr, a.op_vt_no, a.op_asgn_no, a.op_vt_date, a.op_asgn_date, a.fn_pay_cd, z.fn_pay_des, v.taxno '+
      'from fnt_recept_head a '+
      'left join fnm_extraacc b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.pb_cmp_cd and b.pb_inout=a.pb_inout) '+
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join bcar v on(v.code=a.ar_cd) '+
      'left join fnm_pay z on(z.fn_pay_cd=a.fn_pay_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' and fn_doc_type=''009'' and a.pb_inout='''+cds_head.FieldByName('pb_inout').AsString+''' order by a.fn_doc_no "';
      S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt, a.fn_paid_amt as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
    end;
  end
  else
  begin
    if cb_thai_eng.Checked then
    begin
      S := ' "select a.pb_cmp_cd, a.op_hn, b.op_hn_local, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
      's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+SS_VAT+''' as BathDes, '''+user.pb_user_des+''' as user_name, a.fn_vat, a.fn_vat_extent, a.fn_pay_sts, '+
      'rtrim(ltrim(v.firstname ||'' ''|| v.name1||'' (''||a.ar_cd||'')'')) as ar_name, '+
      //'rtrim(ltrim(v.firstname ||'' ''|| v.name1)) as ar_name, '+
      'v.billaddress as ar_addr, a.op_vt_no, a.op_asgn_no, a.op_vt_date, a.op_asgn_date, a.fn_pay_cd, z.fn_pay_des, v.taxno  '+
      'from fnt_recept_head a '+
      'left join fnm_extraacc b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.pb_cmp_cd and b.pb_inout=a.pb_inout) '+
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join bcar v on(v.code=a.ar_cd) '+
      'left join fnm_pay z on(z.fn_pay_cd=a.fn_pay_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' and fn_doc_type=''009'' and a.pb_inout='''+cds_head.FieldByName('pb_inout').AsString+''' order by a.fn_doc_no "';
      S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt, a.fn_paid_amt as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
    end
    else
    begin
      S := ' "select a.pb_cmp_cd, a.op_hn, b.op_hn_local, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
      's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+SS_VAT+''' as BathDes, '''+user.pb_user_des+''' as user_name, a.fn_vat, a.fn_vat_extent, a.fn_pay_sts, '+
      'rtrim(ltrim(v.firstname ||'' ''|| v.name1||'' (''||a.ar_cd||'')'')) as ar_name, '+
      'v.billaddress as ar_addr, a.op_vt_no, a.op_asgn_no, a.op_vt_date, a.op_asgn_date, a.fn_pay_cd, z.fn_pay_des, v.taxno  '+
      'from fnt_recept_head a '+
      'left join fnm_extraacc b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.pb_cmp_cd and b.pb_inout=a.pb_inout) '+
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join bcar v on(v.code=a.ar_cd) '+
      'left join fnm_pay z on(z.fn_pay_cd=a.fn_pay_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' and fn_doc_type=''009'' and a.pb_inout='''+cds_head.FieldByName('pb_inout').AsString+''' order by a.fn_doc_no "';
      S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt, a.fn_paid_amt as fn_total '+
           'from fnt_recept_detail a '+
           'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
           'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
    end;
  end;

  if cb_preview.Checked then
    PRT.DeviceType := PCHAR('Screen')
  else
    PRT.DeviceType := PCHAR('Printer');

  MISC.App := Application;
  MISC.RemoteServer := cds_update.RemoteServer;
  MISC.User := user;
  PRT.command_str1 := PCHAR(S);
  PRT.Company := PCHAR('กล้วยน้ำไทย');
  PRT.Address := PCHAR('');
  PRT.AFile := PCHAR(path+F_REPORT_PATH+'FINEXTRAACC.rtm');
  PRT.caption := PCHAR(path+F_REPORT_PATH+'FINEXTRAACC.rtm');
  PRT.PRT := PCHAR('FIN01_PRT');
  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
end;


procedure TfrmDocumentFAEXTRAAccOPD.b_clrClick(Sender: TObject);
begin
  b_datetime_start.Text := '';
  b_datetime_end.Text := '';
  e_hn_local.Text := '';
  e_op_name.Text := '';
end;

procedure TfrmDocumentFAEXTRAAccOPD.b_datetime_startExit(Sender: TObject);
begin
  b_datetime_end.Date := b_datetime_start.Date;
end;

end.
