unit frmExtraAccountUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxContainer, cxEdit, cxTextEdit, cxPC, cxControls, StdCtrls,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, CommonKHS,
  Commondll,
  Buttons, cxMaskEdit, cxButtonEdit, HisComboBox, cxCurrencyEdit, Menus,
  cxLookAndFeelPainters, cxButtons, cxDropDownEdit, cxCalendar, ActnList,
  dxmdaset, DBClient, cxLookAndFeels, cxDBLookupComboBox, MConnect, SConnect,
  siComp, dmPrintUnit, cxCheckBox, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxLookupEdit, cxDBLookupEdit,
  cxRadioGroup, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxPCdxBarPopupMenu, cxNavigator, ComCtrls, dxCore,
  cxDateUtils;

type
  TfrmExtraAcc = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    e_name: TcxTextEdit;
    Label1: TLabel;
    cxPageControl3: TcxPageControl;
    cxTabSheet3: TcxTabSheet;
    Label4: TLabel;
    e_fn_des: TcxTextEdit;
    e_fn_cd: THisButtonEdit;
    Label5: TLabel;
    ce_amt: TcxCurrencyEdit;
    b_add: TcxButton;
    b_save: TcxButton;
    b_cancel: TcxButton;
    b_clear: TcxButton;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    al_main: TActionList;
    at_add: TAction;
    at_save: TAction;
    at_cancel: TAction;
    at_clear: TAction;
    at_doc: TAction;
    at_close: TAction;
    md_list: TdxMemData;
    md_listmd_date: TDateTimeField;
    md_listfn_cd: TStringField;
    md_listfn_des: TStringField;
    md_listmd_amt: TFloatField;
    ds_list: TDataSource;
    cds_fn_code: TClientDataSet;
    ds_fn_code: TDataSource;
    b_print: TcxButton;
    at_add1: TAction;
    cds_update: TClientDataSet;
    at_print: TAction;
    cds_genno: TClientDataSet;
    Label7: TLabel;
    cxButton1: TcxButton;
    at_search_op_hn: TAction;
    cds_search: TClientDataSet;
    ds_search: TDataSource;
    at_saveall: TAction;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    at_addall: TAction;
    siLang1: TsiLang;
    cb_preview: TcxCheckBox;
    cb_thai_eng: TcxCheckBox;
    ce_dis_amt: TcxCurrencyEdit;
    Label6: TLabel;
    md_listad_dis_amt: TFloatField;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    at_doc_cancel: TAction;
    b_doc: TcxButton;
    at_document: TAction;
    cds_sum: TClientDataSet;
    e_discount_type: TcxComboBox;
    b_ar: TcxButton;
    Label10: TLabel;
    cxButton4: TcxButton;
    e_ar_cd: THisButtonEdit;
    e_ar_des: TcxTextEdit;
    b_clr: TcxButton;
    de_datetime: TcxDateEdit;
    Label2: TLabel;
    e_hn_local: TcxButtonEdit;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    e_pay: THisButtonEdit;
    e_pay_des: TcxTextEdit;
    ce_vn: TcxCurrencyEdit;
    ce_pn: TcxCurrencyEdit;
    Label12: TLabel;
    de_datetime1: TcxDateEdit;
    rb_hn: TcxRadioButton;
    rb_nohn: TcxRadioButton;
    cds_extra: TClientDataSet;
    b_delete: TcxButton;
    at_delete: TAction;
    procedure at_addExecute(Sender: TObject);
    procedure ce_amtKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure at_saveExecute(Sender: TObject);
    procedure at_cancelExecute(Sender: TObject);
    procedure at_clearExecute(Sender: TObject);
    procedure de_dateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure at_add1Execute(Sender: TObject);
    procedure at_printExecute(Sender: TObject);
    procedure b_closeClick(Sender: TObject);
    procedure at_search_op_hnExecute(Sender: TObject);
    procedure at_saveallExecute(Sender: TObject);
    procedure at_addallExecute(Sender: TObject);
    procedure at_docExecute(Sender: TObject);
    procedure at_documentExecute(Sender: TObject);
    procedure md_listAfterPost(DataSet: TDataSet);
    procedure cb_vatPropertiesChange(Sender: TObject);
    procedure ce_dis_amtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure b_arClick(Sender: TObject);
    procedure b_clrClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure e_hnPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure rb_hnClick(Sender: TObject);
    procedure rb_nohnClick(Sender: TObject);
    procedure e_ar_cdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_payKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure at_deleteExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FHN: string;
    FHN_LOCAL: string;
    procedure SetHN(const Value: string);
    procedure SetHN_LOCAL(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    EXTRA, AR, INOUT: string;
    procedure CheckData;
    property HN: string read FHN write SetHN;
    property HN_LOCAL: string read FHN_LOCAL write SetHN_LOCAL;
  end;

var
  frmExtraAcc: TfrmExtraAcc;

procedure HISExtraAccExec;

implementation

uses dmMasterUnit, MainUnit, DocumentFNEXTRAAccUnit { , }
  { SearchHNExtraAccUnit, } { SHNExtraAccUnit } , SearchHNExtraAccUnit,
  SHNExtraAccUnit;
{$R *.dfm}

procedure HISExtraAccExec;
begin
  frmExtraAcc := TfrmExtraAcc.Create(Application);
  try
    dm_master.GetBCAR;
    frmExtraAcc.ShowModal;
  finally
    frmExtraAcc.Free;
  end;
end;

procedure TfrmExtraAcc.at_addExecute(Sender: TObject);
begin
  e_fn_cd.Enabled := true;
  ce_amt.Enabled := true;
  at_add.Enabled := false;
  at_save.Enabled := true;
  at_cancel.Enabled := true;
  ce_dis_amt.Enabled := true;
  e_discount_type.Enabled := true;
  e_fn_cd.SetFocus;
  md_list.Append;
end;

procedure TfrmExtraAcc.ce_amtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ssCtrl in Shift then
    case Key of
      VK_RETURN:
        begin
          at_save.Execute;
        end;
    end;
  NextKeyEnter(handle, Key, Shift);
end;

procedure TfrmExtraAcc.at_saveExecute(Sender: TObject);
begin
  if trim(e_fn_cd.Text) = '' then
  begin
    MessageDlg('ต้องกำหนดรายการก่อน', mtError, [mbOK], 0);
    e_fn_cd.SetFocus;
    Exit;
  end;

  if trim(ce_amt.Text) = '' then
  begin
    MessageDlg('ต้องกำหนดจำนวนเงินก่อน', mtError, [mbOK], 0);
    ce_amt.SetFocus;
    Exit;
  end;

  md_listmd_date.AsDateTime := now;
  md_listfn_cd.AsString := e_fn_cd.Text;
  md_listfn_des.AsString := e_fn_cd.Text;
  if e_discount_type.ItemIndex = 0 then
  begin
    md_listmd_amt.AsFloat := ce_amt.Value -
      (ce_amt.Value * ce_dis_amt.Value / 100);
    md_listad_dis_amt.AsFloat := ce_amt.Value - md_listmd_amt.AsFloat;
  end
  else
  begin
    md_listmd_amt.AsFloat := ce_amt.Value - ce_dis_amt.Value;
    md_listad_dis_amt.AsFloat := ce_dis_amt.Value;
  end;

  e_fn_cd.Text := '';
  e_fn_des.Text := '';
  ce_amt.Text := '0.00';
  ce_dis_amt.Text := '0.00';
  e_fn_cd.Enabled := false;
  ce_amt.Enabled := false;
  at_save.Enabled := false;
  at_cancel.Enabled := false;
  ce_dis_amt.Enabled := false;
  at_add.Enabled := true;
  e_discount_type.Enabled := false;
  b_add.SetFocus;
  md_list.Post;
end;

procedure TfrmExtraAcc.at_cancelExecute(Sender: TObject);
begin
  at_save.Enabled := false;
  at_cancel.Enabled := false;
  at_add.Enabled := true;
  e_fn_cd.Text := '';
  e_fn_des.Text := '';
  ce_amt.Value := 0;
  md_list.Cancel;
end;

procedure TfrmExtraAcc.at_clearExecute(Sender: TObject);
begin
  e_fn_cd.Text := '';
  e_fn_des.Text := '';
  ce_amt.Value := 0;
end;

procedure TfrmExtraAcc.de_dateKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_RETURN:
      begin
        at_add.Execute;
      end;
  end;
end;

procedure TfrmExtraAcc.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TfrmExtraAcc.at_add1Execute(Sender: TObject);
begin
  e_name.Text := '';
  // e_sname.Text := '';
  e_fn_cd.Text := '';
  e_fn_des.Text := '';
  ce_amt.Value := 0;
  md_list.Close;
  md_list.Open;
  e_name.SetFocus;
end;

procedure TfrmExtraAcc.CheckData;
begin

end;

procedure TfrmExtraAcc.at_printExecute(Sender: TObject);
var
  HN, EXTRA: string;
  DT: TDatetime;
  P: TBookmark;
begin
  if (trim(e_name.Text) = '') then
  // (Trim(e_sname.Text)='') then
  begin
    Exit;
  end;

  if md_list.IsEmpty then
  begin
    Exit;
  end;

  // DT := GetDateTimeFromServer(TSocketConnection(cds_genno.RemoteServer));
  DT := dm_master.GetDateTime;
  HN := Generate(cds_genno, 'GLOBAL;HN_EXTRAACC', 6);
  cds_update.CommandText :=
    'insert into fnm_extra(pb_cmp_cd, op_hn, op_name, op_sname, ' +
    'op_date, pb_user_create, pb_user_last, pb_user_now)values(' +
  // QtdStr(user.pb_cmp)+QtdStr(HN)+QtdStr(e_name.Text)+QtdStr(e_sname.Text)+QtdBDMY_WO_TIME(DT)+
    QtdStr(user.pb_cmp_cd) + QtdStr(HN) + QtdStr(e_name.Text) + QtdStr('')
    + QtdBDMY_WO_TIME(DT) + QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd)
    + QtdStr(user.pb_user_cd, ')');
  cds_update.Execute;

  EXTRA := Generate(cds_genno, user.pb_cmp_cd + ';FN_EXTRAACC', 6);
  cds_update.CommandText :=
    'insert into fnt_recept_head(pb_cmp_cd, FN_DOC_DATE, ' +
    'FN_DOC_NO, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, ' +
    'OP_ASGN_DATE, OP_ASGN_NO, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('
    + QtdStr(user.pb_cmp_cd) + QtdBDMY_WO_TIME(DT) + QtdStr(EXTRA)
    + '''009'', ' + QtdStr(HN) + QtdBDMY_WO_TIME(DT) + '1, ' + QtdBDMY_WO_TIME
    (DT) + '1, ' + QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr
    (user.pb_user_cd, ')');
  cds_update.Execute;
  md_list.DisableControls;
  try
    P := md_list.GetBookmark;
    md_list.First;
    while not md_list.Eof do
    begin
      cds_update.CommandText :=
        'insert into fnt_recept_detail(pb_cmp_cd, FN_DOC_DATE, ' +
        'FN_DOC_NO, FN_DOC_TYPE, ' +
        'FN_CD, FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, ' +
        'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values(' + QtdStr
        (user.pb_cmp_cd) + QtdBDMY_WO_TIME(DT) + QtdStr(EXTRA)
        + '''009'', ' + QtdStr(md_listfn_cd.AsString) + QtdStr
        (md_listmd_amt.AsFloat) + '0, 0, ' + QtdStr(user.pb_user_cd) + QtdStr
        (user.pb_user_cd) + QtdStr(user.pb_user_cd, ')');
      cds_update.Execute;
      md_list.Next;
    end;
  finally
    md_list.GotoBookmark(P);
    md_list.EnableControls;
  end;
end;

procedure TfrmExtraAcc.b_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmExtraAcc.at_search_op_hnExecute(Sender: TObject);
begin
  frmSearchHNExtraAcc := TfrmSearchHNExtraAcc.Create(self);
  try
    if frmSearchHNExtraAcc.ShowModal = id_ok then
    begin
      e_hn_local.Text := cds_search.FieldByName('op_hn_local').AsString;
      HN_LOCAL := cds_search.FieldByName('op_hn_local').AsString;
      HN := cds_search.FieldByName('op_hn').AsString;
      e_name.Text := cds_search.FieldByName('op_name').AsString;
      INOUT := cds_search.FieldByName('PB_INOUT').AsString;
      { e_ar_cd.Text := cds_search.FieldByName('ar_cd').AsString;
        e_ar_des.Text := cds_search.FieldByName('ar_name').AsString; }
      // e_ar_cd.Text := '';

      // e_ar_des.Text := '';
      e_fn_cd.Text := '';
      e_fn_des.Text := '';
      ce_amt.Value := 0;
      ce_dis_amt.Value := 0;
      md_list.Close;
      md_list.Open;
      // e_ar.Text := cds_search.FieldByName('ar_des').AsString;
      // e_sname.Text := cds_search.FieldByName('op_sname').AsString;
    end;
  finally
    frmSearchHNExtraAcc.Free;
  end;
end;

procedure TfrmExtraAcc.at_saveallExecute(Sender: TObject);
var
  DT: TDatetime;
  P: TBookmark;
  V: OleVariant;
  S: string;
begin
  if rb_hn.Checked then
    if trim(e_hn_local.Text) = '' then
    begin
      ShowMessage('ไม่มี HN');
      e_hn_local.SetFocus;
      Exit;
    end;
  if rb_nohn.Checked then
    if trim(e_name.Text) = '' then
    begin
      ShowMessage('ไม่มี HN');
      e_name.SetFocus;
      Exit;
    end;

  if md_list.IsEmpty then
  begin
    Exit;
  end;

  if (trim(de_datetime.Text) = '') then
  begin
    de_datetime.SetFocus;
    Exit;
  end;

  {if (trim(e_name.Text) = '') then
  begin
    e_name.SetFocus;
    Exit;
  end;}

  if (trim(e_ar_cd.Text) = '') then
  begin
    e_ar_cd.SetFocus;
    Exit;
  end;

  if (trim(de_datetime1.Text) = '') then
  begin
    de_datetime1.SetFocus;
    Exit;
  end;

  DT := dm_master.GetDateTime;

  if rb_nohn.Checked then
  begin
    INOUT := 'O';
    V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd,
        'HN_EXTRAACC', 'YYYYNNNNNN']));
    HN := trim(VarToStr(V[0]));
    HN_LOCAL := HN;
    cds_update.CommandText :=
      'insert into fnm_extraacc(pb_cmp_cd, PB_INOUT, op_hn, op_hn_local, op_name, op_sname, '
      + 'op_date, pb_user_create, pb_user_last, pb_user_now)values(' + QtdStr
      (user.pb_cmp_cd) + '''O'', ' + QtdStr(HN) + QtdStr(HN) + QtdStr
      (e_name.Text) + QtdStr('') + QtdBDMY_WO_TIME(DT) + QtdStr
      (user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr
      (user.pb_user_cd, ')');
    cds_update.Execute;
  end;

  if rb_hn.Checked then
  begin
    INOUT := 'I';
    cds_extra.Close;
    cds_extra.CommandText :=
      'select op_hn, op_hn_local from opm_pt_local where pb_cmp_cd=''' +
      user.pb_cmp_cd + ''' and OP_HN_LOCAL=''' + HN_LOCAL + '''';
    cds_extra.Open;
    HN_LOCAL := cds_extra.FieldByName('op_hn_local').AsString;
    HN := cds_extra.FieldByName('op_hn').AsString;
    cds_extra.Close;
    cds_extra.CommandText :=
      'select op_hn, OP_HN_LOCAL from fnm_extraacc where pb_cmp_cd=''' +
      user.pb_cmp_cd + ''' and OP_HN_LOCAL=''' + HN_LOCAL +
      ''' and PB_INOUT=''I'' ';
    cds_extra.Open;
    if trim(cds_extra.FieldByName('OP_HN_LOCAL').AsString) = '' then
    begin
      cds_update.Close;
      cds_update.CommandText :=
        'insert into fnm_extraacc(pb_cmp_cd, PB_INOUT, op_hn, op_hn_local, op_name, op_sname, '
        + 'op_date, pb_user_create, pb_user_last, pb_user_now)values(' + QtdStr
        (user.pb_cmp_cd) + '''I'', ' + QtdStr(HN) + QtdStr(HN_LOCAL) + QtdStr
        (e_name.Text) + QtdStr('') + QtdBDMY_WO_TIME(DT) +
      // QtdStr(user.pb_cmp_cd)+QtdStr(HN)+QtdStr(e_name.Text)+QtdStr('')+' current timestamp,'+
        QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr
        (user.pb_user_cd, ')');
      cds_update.Execute;
    end;
    cds_extra.Close;
  end;

  V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd,
      'FN_EXTRAACC_DOCNO', 'YYYYNNNNNN']));
  EXTRA := trim(VarToStr(V[0]));
  cds_update.CommandText :=
    'insert into fnt_recept_head(pb_cmp_cd, FN_DOC_DATE, ' +
    'FN_DOC_NO, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, ' +
    'OP_ASGN_DATE, OP_ASGN_NO, PB_USER_CREATE, PB_USER_LAST, ' +
    'PB_USER_NOW, FN_VAT, FN_VAT_EXTENT, ar_cd, fn_pay_cd, PB_INOUT)values(' +
    QtdStr(user.pb_cmp_cd) + QtdBDMY_WO_TIME(de_datetime1.Date) + QtdStr(EXTRA)
    + '''009'', ' + QtdStr(HN) + QtdBDMY_WO_TIME(de_datetime.Date) + QtdStr
    (Round(ce_vn.Value)) + QtdBDMY_WO_TIME(de_datetime.Date) + QtdStr
    (Round(ce_pn.Value)) + QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd)
    + QtdStr(user.pb_user_cd) + DQtdStr(INCLUDE_VAT) + QtdStr('N') + QtdStr
    (e_ar_cd.Text) + QtdStr(e_pay.Text) + QtdStr(INOUT, ')');
  cds_update.Execute;
  md_list.DisableControls;
  try
    P := md_list.GetBookmark;
    md_list.First;
    while not md_list.Eof do
    begin
      cds_update.CommandText :=
        'insert into fnt_recept_detail(pb_cmp_cd, FN_DOC_DATE, ' +
        'FN_DOC_NO, FN_DOC_TYPE, ' +
        'FN_CD, FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, ' +
        'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values(' + QtdStr
        (user.pb_cmp_cd) + QtdBDMY_WO_TIME(de_datetime1.Date) + QtdStr(EXTRA)
        + '''009'', ' + QtdStr(md_listfn_cd.AsString) + QtdStr
        (md_listmd_amt.AsFloat) + QtdStr(md_listad_dis_amt.AsFloat)
        + ' 0, ' + QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr
        (user.pb_user_cd, ')');
      cds_update.Execute;
      md_list.Next;
    end;
  finally
    at_delete.Enabled := false;
    at_add.Enabled := false;
    at_clear.Enabled := false;
    e_hn_local.Text := HN_LOCAL;
    at_saveall.Enabled := false;
    at_doc.Enabled := true;
    md_list.GotoBookmark(P);
    md_list.EnableControls;
  end;
  MessageDlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
end;

procedure TfrmExtraAcc.at_addallExecute(Sender: TObject);
begin
  e_name.Text := '';
  e_hn_local.Text := '';
  // e_sname.Text := '';
  e_fn_cd.Text := '';
  e_fn_des.Text := '';
  ce_amt.Text := '0';
  ce_dis_amt.Text := '0';
  // ce_amt.Value := 0;
  at_search_op_hn.Enabled := true;
  at_doc.Enabled := false;
  at_saveall.Enabled := true;
  // b_doc_cancel.Enabled := false;
  md_list.Close;
  md_list.Open;
  // cb_vat.Enabled := true;
end;

{ procedure TfrmExtra.at_docExecute(Sender: TObject);
  var
  MISC: TMISC;
  PRT: TPRT;
  S: string;
  A: Double;
  begin
  A := 0;
  //B := 0;
  md_list.First;
  while not md_list.Eof do
  begin
  A := A+(md_list.FieldByName('md_amt').AsFloat);
  //B := B+md_list.FieldByName('ad_dis_amt').AsFloat;
  md_list.next;
  end;

  if cb_thai_eng.Checked then
  begin
  S := ' "select a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
  //'k.fn_pay_des,
  's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+BathStrThai(A)+''' as BathDes, '''+user.pb_user_des+''' as user_name, fn_vat, fn_vat_extent '+
  'from fnt_recept_head a '+
  'left join fnm_extra b on(b.op_hn=a.op_hn) '+
  'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
  'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
  //'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
  'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+EXTRA+''' and fn_doc_type=''004'' order by a.fn_doc_no "';
  S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt '+
  'from fnt_recept_detail a '+
  'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
  'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
  end
  else
  begin
  S := ' "select a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
  //'k.fn_pay_des,
  's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+BathStrEng(A)+''' as BathDes, '''+user.pb_user_des+''' as user_name, fn_vat, fn_vat_extent '+
  'from fnt_recept_head a '+
  'left join fnm_extra b on(b.op_hn=a.op_hn) '+
  'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
  'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
  //'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
  'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+EXTRA+''' and fn_doc_type=''004'' order by a.fn_doc_no "';
  S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt '+
  'from fnt_recept_detail a '+
  'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
  'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
  end;


  MISC.App := Application;
  MISC.RemoteServer := cds_update.RemoteServer;
  MISC.User := user;
  PRT.command_str1 := PCHAR(S);
  PRT.Company := PCHAR('กล้วยน้ำไทย');
  PRT.Address := PCHAR('');
  PRT.AFile := PCHAR(path+F_REPORT_PATH+'FINEXTRA.rtm');
  PRT.caption := PCHAR(path+F_REPORT_PATH+'FINEXTRA.rtm');
  PRT.PRT := PCHAR('FIN01_PRT');
  if cb_preview.Checked then
  PRT.DeviceType := PCHAR('Screen')
  else
  PRT.DeviceType := PCHAR('Printer');

  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
  end; }

procedure TfrmExtraAcc.at_docExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  S: string;
  A: Double;
  B: TBookmark;
  SS, SS_VAT: string;
begin
  A := 0;
  // B := 0;
  SS := 'select sum(a.fn_paid_amt) as fn_paid_amt, ' +
    'sum(case when b.fn_vat_extent=''N'' then a.fn_paid_amt when b.fn_vat_extent=''I'' then a.fn_paid_amt ' +
    'when b.fn_vat_extent=''E'' then (a.fn_paid_amt+(a.fn_paid_amt*b.fn_vat/100)) end) as fn_paid_vat_amt '
    + 'from fnt_recept_detail a left join fnt_recept_head b on(b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type and b.pb_cmp_cd=a.pb_cmp_cd) ' + 'where a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and a.fn_doc_no=''' + EXTRA + ''' and a.fn_doc_type=''009'' ';
  // ' group by b.fn_vat_extent, a.fn_paid_amt, b.fn_vat ';
  cds_sum.Data := cds_sum.DataRequest(SS);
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

  if cb_thai_eng.Checked then
  begin
    S :=
      ' "select a.pb_cmp_cd, a.op_hn, b.op_hn_local, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '
      +
      'rtrim(ltrim(v.firstname ||'' ''|| v.name1||'' (''||a.ar_cd||'')'')) as ar_name, '
      +
      'v.billaddress as ar_addr, a.op_vt_no, a.op_asgn_no, a.op_vt_date, a.op_asgn_date, a.fn_pay_cd, z.fn_pay_des, a.fn_pay_sts, '
      + 's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, ''' + SS_VAT + ''' as BathDes, ''' +
      user.pb_user_des +
      ''' as user_name, fn_vat, fn_vat_extent '
      +
      'from fnt_recept_head a '
      +
      'left join fnm_extraacc b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.pb_cmp_cd) '
      +
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '
      +
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) ' + 'left join bcar v on(v.code=a.ar_cd) ' + 'left join fnm_pay z on(z.fn_pay_cd=a.fn_pay_cd) ' + 'where a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and fn_doc_no=''' + EXTRA + ''' and fn_doc_type=''009'' order by a.fn_doc_no "';
    S := S +
      ';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt, a.fn_paid_amt as fn_total '
      +
      'from fnt_recept_detail a ' + 'left join fnm_code b on (b.fn_cd=a.fn_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
  end
  else
  begin
    S :=
      ' "select a.pb_cmp_cd, a.op_hn, b.op_hn_local, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '
      +
      'rtrim(ltrim(v.firstname ||'' ''|| v.name1||'' (''||a.ar_cd||'')'')) as ar_name, '
      +
      'v.billaddress as ar_addr, a.op_vt_no, a.op_asgn_no, a.op_vt_date, a.op_asgn_date, a.fn_pay_cd, z.fn_pay_des, a.fn_pay_sts, '
      + 's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, ''' + SS_VAT + ''' as BathDes, ''' +
      user.pb_user_des +
      ''' as user_name, fn_vat, fn_vat_extent '
      +
      'from fnt_recept_head a '
      +
      'left join fnm_extraacc b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.pb_cmp_cd) '
      +
      'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '
      +
      'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '
      +
      'left join bcar v on(v.code=a.ar_cd) ' + 'left join fnm_pay z on(z.fn_pay_cd=a.fn_pay_cd) ' + 'where a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and fn_doc_no=''' + EXTRA + ''' and fn_doc_type=''009'' a.PB_INOUT=''' + INOUT + ''' order by a.fn_doc_no "';
    S := S +
      ';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt, a.fn_paid_amt as fn_total '
      +
      'from fnt_recept_detail a ' + 'left join fnm_code b on (b.fn_cd=a.fn_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
  end;

  MISC.App := Application;
  MISC.RemoteServer := cds_update.RemoteServer;
  MISC.user := user;
  PRT.command_str1 := PCHAR(S);
  PRT.Company := PCHAR('กล้วยน้ำไทย');
  PRT.Address := PCHAR('');
  PRT.AFile := PCHAR(path + F_REPORT_PATH + 'FINEXTRAACC.rtm');
  PRT.caption := PCHAR(path + F_REPORT_PATH + 'FINEXTRAACC.rtm');
  PRT.PRT := PCHAR('FIN01_PRT');
  if cb_preview.Checked then
    PRT.DeviceType := PCHAR('Screen')
  else
    PRT.DeviceType := PCHAR('Printer');
  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
end;

procedure TfrmExtraAcc.at_documentExecute(Sender: TObject);
begin
  if e_hn_local.Text = '' then
  begin
    MessageDlg('ต้องเลือก HN ก่อน', mtWarning, [mbOK], 0);
    Exit;
  end;
  ADocumentFNEXTRAExecAcc(HN, e_name.Text, INOUT);
end;

procedure TfrmExtraAcc.md_listAfterPost(DataSet: TDataSet);
var
  V: Double;
  B: TBookmark;
begin
  B := DataSet.GetBookmark;
  DataSet.First;
  V := 0;
  while not DataSet.Eof do
  begin
    V := DataSet.FieldByName('md_amt').AsFloat - DataSet.FieldByName
      ('ad_dis_amt').AsFloat + V;
    DataSet.Next;
  end;
  { case cb_vat.ItemIndex of
    0: begin
    ce_total.Value := v;
    //v := (v*(100+INCLUDE_VAT))/100;
    ce_include_vat.Value := 0.00;
    ce_total_net.Value := v;
    end;
    1: begin
    ce_total.Value := (v*100)/(100+INCLUDE_VAT);
    ce_include_vat.Value := v;
    ce_total_net.Value := v;
    end;
    2: begin
    ce_total.Value := v;
    ce_include_vat.Value := (v*INCLUDE_VAT)/100;
    ce_total_net.Value :=  (v*(100+INCLUDE_VAT))/100;
    end;

    end; }

end;

procedure TfrmExtraAcc.cb_vatPropertiesChange(Sender: TObject);
begin
  md_listAfterPost(md_list);
end;

procedure TfrmExtraAcc.ce_dis_amtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not(ssCtrl in Shift) then
    if not(ssAlt in Shift) then
      if not(ssShift in Shift) then
        case Key of
          VK_RETURN:
            begin
              at_save.Execute;
            end;
        end;

  if ssCtrl in Shift then
    if ssAlt in Shift then
    begin
      if LowerCase(Char(Key)) = 'p' then
      begin
        e_discount_type.ItemIndex := 0;
      end;
      if LowerCase(Char(Key)) = 'b' then
      begin
        e_discount_type.ItemIndex := 1;
      end;
      Exit;
    end;
  // NextKeyEnter(handle, key, shift);
end;

procedure TfrmExtraAcc.b_arClick(Sender: TObject);
begin
  if trim(e_ar_cd.Text) <> '' then
  begin
    e_name.Text := e_ar_des.Text;
  end;
end;

procedure TfrmExtraAcc.b_clrClick(Sender: TObject);
begin
  HN := '';
  HN_LOCAL := '';
  e_hn_local.Text := '';
  e_name.Text := '';
  e_ar_cd.Text := '';
  e_ar_des.Text := '';
  md_list.Close;
  md_list.Open;
  at_delete.Enabled := true;
  at_add.Enabled := true;
  at_doc.Enabled := true;
  at_save.Enabled := false;
  at_cancel.Enabled := false;
  at_saveall.Enabled := true;
  at_doc.Enabled := false;
  de_datetime.Date := dm_master.GetDateTime;
  de_datetime1.Date := de_datetime.Date;
  at_add.Enabled := true;
  at_clear.Enabled := true;
  ce_vn.Text := '';
  ce_pn.Text := '';
  e_pay.Text := '';
  e_pay_des.Text := '';
end;

procedure TfrmExtraAcc.FormCreate(Sender: TObject);
begin
  md_list.Open;
  de_datetime.Date := dm_master.GetDateTime;
  de_datetime1.Date := de_datetime.Date;
end;

procedure TfrmExtraAcc.e_hnPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  frmSerachExtra := TfrmSerachExtra.Create(Application);
  try
    if frmSerachExtra.ShowModal = mrOk then
    begin
      e_hn_local.Text := frmSerachExtra.cds_search.FieldByName('op_hn_local')
        .AsString;
      HN_LOCAL := frmSerachExtra.cds_search.FieldByName('op_hn_local').AsString;
      HN := frmSerachExtra.cds_search.FieldByName('op_hn').AsString;
      e_name.Text := frmSerachExtra.cds_search.FieldByName('ptname').AsString;
    end;
  finally
    frmSerachExtra.Free;
  end;
end;

procedure TfrmExtraAcc.rb_hnClick(Sender: TObject);
begin
  if rb_hn.Checked then
  begin
    e_hn_local.Text := '';
    e_name.Text := '';
    e_name.Enabled := false;
    e_hn_local.Enabled := true;
    INOUT := 'I';
    b_clrClick(nil);
  end;
end;

procedure TfrmExtraAcc.rb_nohnClick(Sender: TObject);
begin
  if rb_nohn.Checked then
  begin
    e_hn_local.Text := '';
    e_name.Text := '';
    e_name.Enabled := true;
    e_hn_local.Enabled := false;
    INOUT := 'O';
    b_clrClick(nil);
  end;
end;

procedure TfrmExtraAcc.e_ar_cdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(handle, Key, Shift);
end;

procedure TfrmExtraAcc.e_payKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    b_add.SetFocus;
  end;
end;

procedure TfrmExtraAcc.SetHN(const Value: string);
begin
  FHN := Value;
end;

procedure TfrmExtraAcc.SetHN_LOCAL(const Value: string);
begin
  FHN_LOCAL := Value;
end;

procedure TfrmExtraAcc.at_deleteExecute(Sender: TObject);
begin
  if not md_list.Active then
  begin
    MessageDlg('ไม่มีข้อมูล', mtError, [mbOK], 0);
    Exit;
  end;

  if md_list.RecordCount <= 0 then
  begin
    MessageDlg('ไม่มีข้อมูล', mtError, [mbOK], 0);
    Exit;
  end;
  md_list.Delete;
end;

procedure TfrmExtraAcc.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  md_list.Close;
end;

end.
