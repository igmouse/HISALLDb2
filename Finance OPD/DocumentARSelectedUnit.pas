unit DocumentARSelectedUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxCurrencyEdit, Menus, cxContainer, siComp, DBClient, cxTextEdit,
  StdCtrls, cxCheckBox, cxButtons, cxPC, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxLabel, cxMaskEdit, cxDropDownEdit, cxCalendar, cxButtonEdit, HisComboBox,
  commonkhs, commondll, dxSkinsDefaultPainters, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator,
  cxPCdxBarPopupMenu, ComCtrls, dxCore, cxDateUtils;

type
  TfrmDocumentARSelected = class(TForm)
    g_head: TcxGrid;
    g_headDBTableView1: TcxGridDBTableView;
    g_headDBTableView1Column8: TcxGridDBColumn;
    g_headDBTableView1Column2: TcxGridDBColumn;
    g_headDBTableView1Column3: TcxGridDBColumn;
    g_headDBTableView1Column5: TcxGridDBColumn;
    g_headDBTableView1Column6: TcxGridDBColumn;
    g_headLevel1: TcxGridLevel;
    g_detail: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxGridDBTableView1Column5: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    b_cancel: TcxButton;
    b_print_document: TcxButton;
    cb_preview: TcxCheckBox;
    cb_select_t_e: TcxCheckBox;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    cds_head: TClientDataSet;
    ds_head: TDataSource;
    cds_detail: TClientDataSet;
    ds_detail: TDataSource;
    cds_update: TClientDataSet;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxCancel: TcxStyle;
    cds_search: TClientDataSet;
    cds_sum: TClientDataSet;
    deDoucumentDate: TcxDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    eDocumentNumber: TcxTextEdit;
    bSearch: TcxButton;
    bClear: TcxButton;
    Label3: TLabel;
    cb_ar: THisButtonEdit;
    e_ar: TcxTextEdit;
    b_close: TcxButton;
    b_sumprint: TcxButton;
    procedure bSearchClick(Sender: TObject);
    procedure bClearClick(Sender: TObject);
    procedure b_print_documentClick(Sender: TObject);
    procedure b_closeClick(Sender: TObject);
    procedure cds_headAfterScroll(DataSet: TDataSet);
    procedure b_cancelClick(Sender: TObject);
    procedure g_headDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure b_sumprintClick(Sender: TObject);
  private
    FTempStr: string;
    procedure SetTempStr(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    function CheckForSearch: boolean;
    procedure ClearSearch;
    procedure Print;
    procedure PrintSum;
    property TempStr: string read FTempStr write SetTempStr;
  end;

var
  frmDocumentARSelected: TfrmDocumentARSelected;

function DocumentARSelectExec(DocumentNumber: string=''): boolean;

implementation

uses dmMasterUnit, frmShowDetailUnit, dmPrintUnit, MainUnit, frmPasswordUnit;

{$R *.dfm}

function DocumentARSelectExec(DocumentNumber: string=''): boolean;
begin
  frmDocumentARSelected := TfrmDocumentARSelected.Create(nil);
  try
    frmDocumentARSelected.TempStr := '';
    frmDocumentARSelected.deDoucumentDate.Date := dm_master.GetDateTime;
    frmDocumentARSelected.eDocumentNumber.Text := DocumentNumber;
    frmDocumentARSelected.ShowModal;
  finally
    frmDocumentARSelected.Free;
  end;
end;

{ TfrmDocumentARSelected }

procedure TfrmDocumentARSelected.bClearClick(Sender: TObject);
begin
  ClearSearch;
end;

procedure TfrmDocumentARSelected.bSearchClick(Sender: TObject);
var
  s1, s2, s3, s4: string;
begin
  if not CheckForSearch then
    exit;

  s2 := '';
  s3 := '';
  s4 := ' and fn_doc_date='+QtdBDMY_WO_TIME(deDoucumentDate.Date, ' ');

  if trim(eDocumentNumber.Text)<>'' then
  begin
    s2 := ' and fn_doc_no='+QtdStr(eDocumentNumber.Text, ' ');
  end;

  if trim(cb_ar.Text)<>'' then
  begin
    s3 := ' and ar_cd='+QtdStr(cb_ar.Text, ' ');
  end;

  try
    cds_head.Close;
    cds_head.AfterScroll := nil;
    cds_head.CommandText := 'select * from vSearchFNTARHEAD where pb_cmp_cd='+
      QtdStr(user.pb_cmp_cd, ' and fn_doc_type=''005'' ')+s2+s3+s4;
    cds_head.Open;
    cds_headAfterScroll(cds_head);
    tempstr := cds_head.CommandText;
  finally
    cds_head.AfterScroll := cds_headAfterScroll;
  end;
end;

procedure TfrmDocumentARSelected.b_cancelClick(Sender: TObject);
var
  D: TDate;
  PR: TPasswordResult;
  retUser: string;
begin
  D := dm_master.GetDateTime;
  //i := Trunc(D);
  if Trunc(D)<>
     Trunc(cds_head.FieldByName('fn_doc_date').AsDateTime) then
  begin
    if CheckFN_CANCEL_STS()<>'T' then
    begin
      MessageDlg('ยกเลิกไม่ได้เพราะวันที่ต่างกัน', mtError, [mbOK], 0);
      exit;
    end;
  end;

  //PR := ExecPassword(self.ClassName, 'b_cancel');
  PR := ExecPassword('DOCUMENTFNOPDFRM', b_cancel, retUser);
  if PR=pwrNotOK then
  begin
    ShowMessage('Access Denied');
    Exit;
  end
  else if PR=pwrNone then
  begin
    Exit;
  end;

  if not (MessageDlg('คุณต้องการจะยกเลิกเลขที่เอกกระสาร '+cds_head.FieldByName('fn_doc_no').AsString+' หรือไม่', mtError, [mbYes,mbNo], 0)=mryes) then
  begin
    exit;
  end;

  cds_update.CommandText := 'update fnt_ar_head set fn_sts=''CANCEL'' where fn_doc_type='+
    QtdStr(cds_head.FieldByName('fn_doc_type'), ' and fn_doc_no=')+
    QtdStr(cds_head.FieldByName('fn_doc_no'), ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');
  try
    cds_update.Execute;
  Except
  end;

  try
    cds_head.Close;
    cds_head.AfterScroll := nil;
    cds_head.CommandText := TempStr;
    cds_head.Open;
    cds_headAfterScroll(cds_head);
  finally
    cds_head.AfterScroll := cds_headAfterScroll;
  end;

  ShowMessage('ยกเลือกเรียบร้อย');
end;

procedure TfrmDocumentARSelected.b_closeClick(Sender: TObject);
begin
  close;
end;

procedure TfrmDocumentARSelected.b_print_documentClick(Sender: TObject);
begin
  if cds_head.FieldByName('fn_sts').AsString='CANCEL' then
  begin
    ShowMessage('ได้ถูก ยกเลิกไปแล้ว');
    exit;
  end;
  Print;
end;

procedure TfrmDocumentARSelected.b_sumprintClick(Sender: TObject);
begin
  if cds_head.FieldByName('fn_sts').AsString='CANCEL' then
  begin
    ShowMessage('ได้ถูก ยกเลิกไปแล้ว');
    exit;
  end;
  PrintSum;
end;

procedure TfrmDocumentARSelected.cds_headAfterScroll(DataSet: TDataSet);
begin
  if not cds_head.Active then
    exit;
  cds_detail.Close;
  cds_detail.CommandText := 'select * from vSearchFNTARDETAIL where pb_cmp_cd='+
    QtdStr(user.pb_cmp_cd, ' and fn_doc_type=''005'' and fn_doc_no=')+
    QtdStr(DataSet.FieldByName('fn_doc_no').AsString, '');
  cds_detail.Open;
end;

function TfrmDocumentARSelected.CheckForSearch: boolean;
begin
  result := true;
  if trim(deDoucumentDate.Text)='' then
  begin
    ShowMessage('กรุณา วันที่ออกเอกสาร');
    deDoucumentDate.SetFocus;
    result := false;
    exit;
  end;

  if (trim(deDoucumentDate.Text)='') and (trim(e_ar.Text)='') then
  begin
    ShowMessage('กรุณา กรอกข้อมูล');
    eDocumentNumber.SetFocus;
    result := false;
    exit;
  end;
end;

procedure TfrmDocumentARSelected.ClearSearch;
begin
  eDocumentNumber.Text := '';
  cb_ar.Text := '';
  cb_ar.ExitControl;
  cds_detail.Close;
  cds_head.Close;
end;

procedure TfrmDocumentARSelected.g_headDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    if  (ARecord.Values[g_headDBTableView1Column3.Index]='CANCEL') then
    begin
      AStyle := cxCancel;
    end;
  end;
end;

procedure TfrmDocumentARSelected.Print;
begin
  if not cds_head.Active then
    exit;
  dm_prinserver.PrintDocAR('005',
    cds_head.FieldByName('fn_doc_no').AsString,
    'XX',
    'SummaryByARSelected.rtm',
    cb_preview.Checked,
    true,
    MainFrm.bb_option.Down);
end;

procedure TfrmDocumentARSelected.PrintSum;
begin
  if not cds_head.Active then
    exit;
  dm_prinserver.PrintDocSumAR('005',
    cds_head.FieldByName('fn_doc_no').AsString,
    'XX',
    'SummaryByARSumSelected.rtm',
    cb_preview.Checked,
    true,
    MainFrm.bb_option.Down);
end;

procedure TfrmDocumentARSelected.SetTempStr(const Value: string);
begin
  FTempStr := Value;
end;

end.
