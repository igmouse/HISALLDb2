unit FinanceSummaryByARcodeSelectedUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxPC,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinXmas2008Blue, cxContainer, Menus, StdCtrls,
  cxRadioGroup, cxTextEdit, cxButtonEdit, HisComboBox, cxButtons, cxMaskEdit,
  cxDropDownEdit, cxCalendar, DBClient, commonkhs, cxCheckBox, cxCurrencyEdit,
  commondll, dxSkinsDefaultPainters, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxNavigator, cxPCdxBarPopupMenu, ComCtrls, dxCore,
  cxDateUtils;

type
  TFinanceSummaryByARcodeSelected = class(TForm)
    gFinanceDBTableView1: TcxGridDBTableView;
    gFinanceLevel1: TcxGridLevel;
    gFinance: TcxGrid;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    de_date: TcxDateEdit;
    de_todate: TcxDateEdit;
    bSearch: TcxButton;
    bClear: TcxButton;
    cb_ar: THisButtonEdit;
    e_ar: TcxTextEdit;
    rb_byAssign: TcxRadioButton;
    rb_byDocumentDate: TcxRadioButton;
    cb_doc_type: THisButtonEdit;
    cxTextEdit1: TcxTextEdit;
    gFinanceDBTableView1Column1: TcxGridDBColumn;
    gFinanceDBTableView1Column2: TcxGridDBColumn;
    gFinanceDBTableView1Column3: TcxGridDBColumn;
    gFinanceDBTableView1Column4: TcxGridDBColumn;
    gFinanceDBTableView1Column5: TcxGridDBColumn;
    gFinanceDBTableView1Column6: TcxGridDBColumn;
    gFinanceDBTableView1Column7: TcxGridDBColumn;
    gFinanceDBTableView1Column8: TcxGridDBColumn;
    cds_search: TClientDataSet;
    ds_search: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    cstCheck: TcxStyle;
    cstDefault: TcxStyle;
    bSelectAll: TcxButton;
    bDisselectAll: TcxButton;
    bGenarateDocumentType: TcxButton;
    cds_genno: TClientDataSet;
    cds_insert: TClientDataSet;
    bPrint: TcxButton;
    cb_preview: TcxCheckBox;
    de_doc_date: TcxDateEdit;
    Label5: TLabel;
    de_AssignDate: TcxDateEdit;
    Label7: TLabel;
    bPrintCancel: TcxButton;
    b_printsum: TcxButton;
    procedure bClearClick(Sender: TObject);
    procedure bSearchClick(Sender: TObject);
    procedure de_datePropertiesChange(Sender: TObject);
    procedure gFinanceDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure FormCreate(Sender: TObject);
    procedure bSelectAllClick(Sender: TObject);
    procedure bDisselectAllClick(Sender: TObject);
    procedure bGenarateDocumentTypeClick(Sender: TObject);
    procedure bPrintClick(Sender: TObject);
    procedure bPrintCancelClick(Sender: TObject);
  private
    FAccountReceptCode: string;
    FDocumentType: string;
    FDocumentNumber: string;
    procedure SetAccountReceptCode(const Value: string);
    procedure SetDocumenType(const Value: string);
    procedure SetDocumentNumber(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    procedure Search;
    function CheckForSearch: boolean;
    procedure ClearForSearch;
    procedure SelectAll;
    procedure DisselectAll;
    procedure CreateDocument;
    procedure Print;
    procedure PrintSum;
    function CreateInformation: boolean;
    property AccountReceptCode: string read FAccountReceptCode write SetAccountReceptCode;
    property DocumentType: string read FDocumentType write SetDocumenType;
    property DocumentNumber: string read FDocumentNumber write SetDocumentNumber;
  end;

var
  FinanceSummaryByARcodeSelected: TFinanceSummaryByARcodeSelected;

implementation

uses dmMasterUnit, frmShowDetailUnit, dmPrintUnit, MainUnit, DocumentARSelectedUnit;

{$R *.dfm}

procedure TFinanceSummaryByARcodeSelected.bClearClick(Sender: TObject);
begin
  ClearForSearch;
end;

procedure TFinanceSummaryByARcodeSelected.bDisselectAllClick(Sender: TObject);
begin
  DisselectAll;
end;

procedure TFinanceSummaryByARcodeSelected.bGenarateDocumentTypeClick(
  Sender: TObject);
begin
  if not CheckForSearch then
    exit;
  if trim(de_doc_date.Text)='' then
  begin
    ShowMessage('กรุณา คีย์วันที่ออกเอกสาร');
    de_doc_date.SetFocus;
    exit;
  end;

  if trim(de_AssignDate.Text)='' then
  begin
    ShowMessage('กรุณา คีย์วันที่ทำการ');
    de_AssignDate.SetFocus;
    exit;
  end;

  if CreateInformation then
  begin
    CreateDocument;
    bSelectAll.Enabled := false;
    bDisselectAll.Enabled := false;
    bGenarateDocumentType.Enabled := false;
    bPrint.Enabled := true;
    b_printsum.Enabled := true;
  end;
end;

procedure TFinanceSummaryByARcodeSelected.bPrintCancelClick(Sender: TObject);
begin
  DocumentARSelectExec(DocumentNumber);
end;

procedure TFinanceSummaryByARcodeSelected.bPrintClick(Sender: TObject);
{var
  MISC: TMISC;
  PRT: TPRT;
  s1, s2, ss, s3, s4, s5: string;
  FinancePaidAmount: double;
  V: OleVariant;}
begin
  Print;
{  try
    cds_insert.close;
    cds_insert.CommandText := 'select * from vSum_AMT_AR_Detail where pb_cmp_cd='+
      QtdStr(user.pb_cmp_cd, ' and fn_doc_type=''005'' and fn_doc_no=')+QtdStr(DocumentNumber, '');
    cds_insert.Open;
    FinancePaidAmount := cds_insert.FieldByName('fn_paid_amt').AsFloat;
    cds_insert.Close;
    s3 := BathStrThai(FinancePaidAmount);
    s1 := 'select a.*, '''+s3+''' as amt_des from vfnt_ar_head a where a.pb_cmp_cd='+
      QtdStr(user.pb_cmp_cd, ' and a.fn_doc_type=''005'' and a.fn_doc_no=')+
      QtdStr(DocumentNumber, '');
    s2 := 'select a.* from vfnt_ar_detail a where a.pb_cmp_cd='+
      QtdStr(user.pb_cmp_cd, ' and a.fn_doc_type=''005'' and a.fn_doc_no=')+
      QtdStr(DocumentNumber, '');
    if FileExists(path+F_REPORT_PATH+'SummaryByARSelected.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'SummaryByARSelected.rtm');
      PRT.PRT := PChar('FIN01_PRT');
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'SummaryByARSelected.rtm ไม่พบ', mtError, [mbOK], 0);
      exit;
    end;
    MISC.RemoteServer := dm_master.socket_conn;
    PRT.Company := PCHAR('');
    PRT.Address := PCHAR('');
    PRT.command_str1 := PCHAR(s1);
    PRT.command_str2 := Pchar(s2);
    PRT.caption := PRT.AFile;
    PRT.DeviceType := 'Screen';
    dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
  finally

  end;}
end;


procedure TFinanceSummaryByARcodeSelected.bSearchClick(Sender: TObject);
begin
  Search;
end;

procedure TFinanceSummaryByARcodeSelected.bSelectAllClick(Sender: TObject);
begin
  SelectAll;
end;

function TFinanceSummaryByARcodeSelected.CheckForSearch: boolean;
begin
  result := true;
  if trim(cb_ar.Text)='' then
  begin
    ShowMessage('กรุณา คีย์รหัส');
    cb_ar.SetFocus;
    result := false;
    exit;
  end;

  if trim(cb_doc_type.Text)='' then
  begin
    ShowMessage('กรุณา คีย์ประเภทเอกสาร');
    cb_doc_type.SetFocus;
    result := false;
    exit;
  end;

  if trim(de_date.Text)='' then
  begin
    ShowMessage('กรุณา คีย์วันที่เริ่มต้น');
    de_date.SetFocus;
    result := false;
    exit;
  end;

  if trim(de_todate.Text)='' then
  begin
    ShowMessage('กรุณา คีย์วันที่สิ้นสุด');
    de_todate.SetFocus;
    result := false;
    exit;
  end;

end;

procedure TFinanceSummaryByARcodeSelected.ClearForSearch;
begin
  cb_ar.Text := '';
  cb_doc_type.Text := '';
  cds_search.Close;
  AccountReceptCode := '';
  DocumentType := '';
  DocumentNumber := '';
  bSelectAll.Enabled := true;
  bDisselectAll.Enabled := true;
  bGenarateDocumentType.Enabled := true;
  bPrint.Enabled := false;
  b_printsum.Enabled := false;
  cds_search.close;
end;

procedure TFinanceSummaryByARcodeSelected.CreateDocument;
var
  V: OleVariant;
  DT: TDateTime;
  Bookmark: TBookmark;
begin
  if not cds_search.Active then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    exit;
  end;

  Bookmark := cds_search.GetBookmark;
  try
    cds_search.Filter := 'sts=''T''';
    cds_search.Filtered := true;
    cds_search.DisableControls;
    if cds_search.IsEmpty then
    begin
      ShowMessage('ต้องเลือกเลขที่เอกสารก่อน');
      cds_search.Filtered := false;
      cds_search.Filter := '';
      cds_search.EnableControls;
      exit;
    end;
  finally
  end;

  try
    V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, 'FN_SUMMARY_AR_SELECT', 'YYYYNNNNNN']));
    DocumentNumber := trim(VarToStr(V[0]));
    if DocumentNumber<>'' then
    begin
      DT := dm_master.GetDateTime;
      cds_insert.Close;
      cds_insert.CommandText := 'insert into fnt_ar_head(pb_cmp_cd, fn_doc_date, fn_doc_no, '+
        'fn_doc_type, ar_cd, pb_user_create, pb_user_last, pb_user_now, fn_assign_date)'+
        'values('+QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(de_doc_date.Date)+QtdStr(DocumentNumber)+
        QtdStr('005')+QtdStr(AccountReceptCode)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdBDMY_WO_TIME(de_AssignDate.Date, ');');
      cds_insert.Execute;
      cds_search.First;
      while not cds_search.Eof do
      begin
        cds_insert.CommandText := 'insert into fnt_ar_detail(pb_cmp_cd, fn_doc_date, fn_doc_no, '+
        'fn_doc_type, op_hn, fn_paid_amt, fn_disc_amt, pb_user_create, pb_user_last, pb_user_now)'+
        'values('+QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DT)+QtdStr(DocumentNumber)+
        QtdStr('005')+QtdStr(cds_search.FieldByName('op_hn').AsString)+
        QtdStr(cds_search.FieldByName('fn_paid_amt').AsFloat)+
        QtdStr(cds_search.FieldByName('fn_disc_amt').AsFloat)+
        QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ');');
        cds_insert.Execute;
        cds_search.Next;
      end;
    end;
  finally
    cds_search.Filtered := false;
    cds_search.Filter := '';
    cds_search.EnableControls;
  end;
end;

function TFinanceSummaryByARcodeSelected.CreateInformation: boolean;
var
  b: TBookmark;
  total: Double;
  i: integer;
begin
  result := false;
  if not cds_search.Active then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    exit;
  end;
  //b := cds_search.GetBookmark;
  cds_search.Filter := 'sts=''T''';
  cds_search.Filtered := true;
  cds_search.First;
  cds_search.DisableControls;
  total := 0;
  i := 0;
  try
    while not cds_search.eof do
    begin
      total := total+cds_search.FieldByName('fn_paid_amt').AsFloat;
      cds_search.Next;
    end;
    //result := true;
  finally
    cds_search.EnableControls;
    //cds_search.GotoBookmark(b);
  end;
  i := cds_search.RecordCount;
  cds_search.Filtered := false;
  frmShowDetail := TfrmShowDetail.Create(nil);
  try
    frmShowDetail.cb_ar.Text := AccountReceptCode;
    frmShowDetail.cb_ar.ExitControl;
    frmShowDetail.cb_doc_type.Text := DocumentType;
    frmShowDetail.cb_doc_type.ExitControl;
    frmShowDetail.ce_total.Value := total;
    frmShowDetail.ce_item.value := i;
    if frmShowDetail.ShowModal=ID_OK then
    begin
      result := true;
    end;
  finally
    frmShowDetail.Free;
  end;
end;

procedure TFinanceSummaryByARcodeSelected.de_datePropertiesChange(
  Sender: TObject);
begin
  de_todate.date := de_date.Date;
end;

procedure TFinanceSummaryByARcodeSelected.DisselectAll;
var
  b: TBookmark;
begin
  if not cds_search.Active then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    exit;
  end;
  cds_search.Filtered := false;
  b := cds_search.GetBookmark;
  cds_search.First;
  cds_search.DisableControls;
  try
    while not cds_search.Eof do
    begin
      cds_search.Edit;
      cds_search.FieldByName('sts').AsString := 'X';
      cds_search.Post;
      cds_search.Next;
    end;
  finally
    cds_search.EnableControls;
    cds_search.GotoBookmark(b);
  end;
end;

procedure TFinanceSummaryByARcodeSelected.FormCreate(Sender: TObject);
begin
  de_todate.date := dm_master.GetDateTime;
  de_date.date := de_todate.date;
  de_doc_date.Date := de_todate.date;
  de_AssignDate.Date := de_todate.date;
  cb_doc_type.ExitControl;
end;

procedure TFinanceSummaryByARcodeSelected.gFinanceDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  if (ARecord.Values[gFinanceDBTableView1Column5.Index]='T') then
  begin
    AStyle := cstCheck;
  end
  else
  begin
    AStyle := cstDefault;
  end;
end;

procedure TFinanceSummaryByARcodeSelected.Print;
begin
  if DocumentNumber='' then
    exit;
  dm_prinserver.PrintDocAR(DocumentType,
    DocumentNumber,
    'XX',
    'SummaryByARSelected.rtm',
    cb_preview.Checked,
    true,
    MainFrm.bb_option.Down);
end;

procedure TFinanceSummaryByARcodeSelected.PrintSum;
begin
  if DocumentNumber='' then
    exit;
  dm_prinserver.PrintDocSumAR(DocumentType,
    DocumentNumber,
    'XX',
    'SummaryByARSumSelected.rtm',
    cb_preview.Checked,
    true,
    MainFrm.bb_option.Down);
end;

procedure TFinanceSummaryByARcodeSelected.Search;
var
  strCommand: string;
begin
  if not CheckForSearch then
    exit;
  if rb_byAssign.Checked then
  begin
    strCommand := 'select * from v_finance_select where pb_cmp_cd='+
      QtdStr(user.pb_cmp_cd, ' and ar_cd=')+
      QtdStr(cb_ar.Text, ' and fn_doc_type=')+
      QtdStr(cb_doc_type, ' and OP_ASGN_DATE between ')+
      QtdBDMY(de_date.Date, '00:00:00',' and ')+
      QtdBDMY(de_todate.Date, '00:00:00', ' order by ar_cd, op_asgn_date, fn_doc_type, fn_doc_no ');
  end
  else
  begin
    strCommand := 'select * from v_finance_select where pb_cmp_cd='+
      QtdStr(user.pb_cmp_cd, ' and ar_cd=')+
      QtdStr(cb_ar.Text, ' and fn_doc_type=')+
      QtdStr(cb_doc_type, ' and FN_DOC_DATE between ')+
      QtdBDMY(de_date.Date, '00:00:00',' and ')+
      QtdBDMY(de_todate.Date, '00:00:00', ' order by ar_cd, FN_DOC_DATE, fn_doc_type, fn_doc_no ');
  end;
  AccountReceptCode := trim(cb_ar.Text);
  DocumentType := trim(cb_doc_type.Text);
  cds_search.close;
  cds_search.CommandText := strCommand;
  cds_search.Open;
  if cds_search.IsEmpty then
  begin
    ShowMessage('ไม่มีข้อมูล');
  end;
end;

procedure TFinanceSummaryByARcodeSelected.SelectAll;
var
  b: TBookmark;
begin
  if not cds_search.Active then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    exit;
  end;
  cds_search.Filtered := false;
  b := cds_search.GetBookmark;
  cds_search.First;
  cds_search.DisableControls;
  try
    while not cds_search.Eof do
    begin
      cds_search.Edit;
      cds_search.FieldByName('sts').AsString := 'T';
      cds_search.Post;
      cds_search.Next;
    end;
  finally
    cds_search.EnableControls;
    cds_search.GotoBookmark(b);
  end;
end;

procedure TFinanceSummaryByARcodeSelected.SetAccountReceptCode(
  const Value: string);
begin
  FAccountReceptCode := Value;
end;

procedure TFinanceSummaryByARcodeSelected.SetDocumentNumber(
  const Value: string);
begin
  FDocumentNumber := Value;
end;

procedure TFinanceSummaryByARcodeSelected.SetDocumenType(const Value: string);
begin
  FDocumentType := Value;
end;

end.
