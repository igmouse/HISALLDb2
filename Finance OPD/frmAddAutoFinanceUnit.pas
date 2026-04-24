unit frmAddAutoFinanceUnit;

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
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxCheckBox, cxPC, Menus, StdCtrls, cxButtons, cxContainer, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxLabel, DBClient, commonkhs,
  Generics.Collections, AutoFinanceUnit, cxCurrencyEdit, cxButtonEdit,
  HisComboBox, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxNavigator, cxPCdxBarPopupMenu, ComCtrls, dxCore,
  cxDateUtils;

type
  TfrmAddAutoFinance = class(TForm)
    g_main: TcxGrid;
    g_mainDBTableView1: TcxGridDBTableView;
    tv_op_vt_no: TcxGridDBColumn;
    tv_op_vt_date: TcxGridDBColumn;
    tv_op_asgn_no: TcxGridDBColumn;
    tv_op_asgn_date: TcxGridDBColumn;
    tv_op_hn: TcxGridDBColumn;
    tv_op_hn_local: TcxGridDBColumn;
    tv_ptname: TcxGridDBColumn;
    g_mainLevel1: TcxGridLevel;
    tv_auto: TcxGridDBColumn;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    deDate1: TcxDateEdit;
    cxLabel1: TcxLabel;
    deDate2: TcxDateEdit;
    cxLabel2: TcxLabel;
    bSearch: TcxButton;
    bAdd: TcxButton;
    cds_auto_finance: TClientDataSet;
    ds_auto_finance: TDataSource;
    bSelectAll: TcxButton;
    bDisSelectAll: TcxButton;
    tv_amount: TcxGridDBColumn;
    Label3: TLabel;
    cb_ar: THisButtonEdit;
    e_ar: TcxTextEdit;
    tv_ardes: TcxGridDBColumn;
    vt_pay_des: TcxGridDBColumn;
    cxLabel3: TcxLabel;
    tv_doctor: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure bSearchClick(Sender: TObject);
    procedure bDisSelectAllClick(Sender: TObject);
    procedure bSelectAllClick(Sender: TObject);
    procedure bAddClick(Sender: TObject);
    procedure deDate1PropertiesChange(Sender: TObject);
  private
    { Private declarations }
    FCompanyCode: string;
    procedure SetCompanyCode(const Value: string);
    constructor Create(AOwner: TComponent; CompanyCode: string);
  public
    { Public declarations }
    procedure DoSearch;
    procedure SelectRecord(enabled: boolean);
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
  end;

var
  frmAddAutoFinance: TfrmAddAutoFinance;

function AddAutoFinance(AOwner: TComponent; CompanyCode: string): TList<TAutoFinance>;

implementation

uses dmMasterUnit;

{$R *.dfm}

function AddAutoFinance(AOwner: TComponent; CompanyCode: string): TList<TAutoFinance>;
var
  P: TAutoFinance;
begin
  try
    frmAddAutoFinance := TfrmAddAutoFinance.Create(AOwner, CompanyCode);
    if frmAddAutoFinance.ShowModal=ID_OK then
    begin
      Result := TList<TAutoFinance>.Create;
      with frmAddAutoFinance do
      begin
        try
          cds_auto_finance.DisableControls;
          cds_auto_finance.Filter := 'Checked=''T''';
          cds_auto_finance.Filtered := true;
          cds_auto_finance.First;
          while not cds_auto_finance.Eof do
          begin
            P := TAutoFinance.Create;
            P.CompanyCode := cds_auto_finance.FieldByName('PB_CMP_CD').AsString;
            P.HospitalNumber := cds_auto_finance.FieldByName('OP_HN').AsString;
            P.HospitalLocalNumber := cds_auto_finance.FieldByName('OP_HN_LOCAL').AsString;
            P.VisitNumber := cds_auto_finance.FieldByName('OP_VT_NO').AsInteger;
            P.VisitDate := cds_auto_finance.FieldByName('OP_VT_DATE').AsDateTime;
            P.AssignNumber := cds_auto_finance.FieldByName('OP_ASGN_NO').AsInteger;
            P.AssignDate := cds_auto_finance.FieldByName('OP_ASGN_DATE').AsDateTime;
            P.Name := cds_auto_finance.FieldByName('PtNAME').AsString;
            P.Amount := cds_auto_finance.FieldByName('Amount').AsFloat;
            P.PayCode := cds_auto_finance.FieldByName('FN_PAY_CD').AsString;
            P.ARCode := cds_auto_finance.FieldByName('AR_CODE').AsString;
            P.ARDescription := cds_auto_finance.FieldByName('AR_DES').AsString;
            P.PayDescription := cds_auto_finance.FieldByName('fn_pay_des').AsString;
            P.Doctor := cds_auto_finance.FieldByName('doctor').AsString;
            Result.Add(P);
            cds_auto_finance.Next;
          end;
        finally
          cds_auto_finance.Filter := '';
          cds_auto_finance.Filtered := false;
          cds_auto_finance.EnableControls;
        end;
      end;
    end;
  finally
    FreeAndNil(frmAddAutoFinance);
  end;
end;

procedure TfrmAddAutoFinance.bAddClick(Sender: TObject);
var
  p: TBookmark;
begin
  if not cds_auto_finance.Active then
  begin
    ShowMessage('ไม่มีรายการที่เลือกใว้');
    exit;
  end;

  if cds_auto_finance.State<>dsBrowse then
  begin
    cds_auto_finance.Post;
  end;

  if cds_auto_finance.RecordCount=0 then
  begin
    ShowMessage('ไม่มีรายการที่เลือกใว้');
    exit;
  end;

  try
    p := cds_auto_finance.Bookmark;
    cds_auto_finance.DisableControls;
    cds_auto_finance.Filter := 'Checked=''T''';
    cds_auto_finance.Filtered := true;
    if cds_auto_finance.RecordCount=0 then
    begin
      ShowMessage('ไม่มีรายการที่เลือกใว้');
      exit;
    end;
  finally
    cds_auto_finance.Filter := '';
    cds_auto_finance.Filtered := false;
    cds_auto_finance.GotoBookmark(p);
    cds_auto_finance.EnableControls;
  end;
  ModalResult := idOK;
end;

procedure TfrmAddAutoFinance.bDisSelectAllClick(Sender: TObject);
begin
  SelectRecord(false);
end;

procedure TfrmAddAutoFinance.bSearchClick(Sender: TObject);
begin
  DoSearch;
end;

procedure TfrmAddAutoFinance.bSelectAllClick(Sender: TObject);
begin
  SelectRecord(true);
end;

constructor TfrmAddAutoFinance.Create(AOwner: TComponent; CompanyCode: string);
begin
  inherited Create(AOwner);
  self.CompanyCode := CompanyCode;
  cxLabel3.Caption := '';
end;

procedure TfrmAddAutoFinance.deDate1PropertiesChange(Sender: TObject);
begin
   deDate2.Date := deDate1.Date;
end;

procedure TfrmAddAutoFinance.DoSearch;
var
  s: string;
  f: double;
begin
  if (deDate1.Text='') or (deDate2.Text='') then
  begin
    ShowMessage('กรุณาคีย์วันที่ด้วยครับ');
  end;
  bSearch.Enabled := false;
  bAdd.Enabled := false;
  try
    cds_auto_finance.Close;
    S := 'select ''F'' as Checked, a.* from auto_finance_search1 as a where a.pb_cmp_cd='+
      QtdStr(CompanyCode, ' and a.op_vt_date between ')+
      QtdBDMY_WO_TIME(deDate1.Date, ' and ')+QtdBDMY_WO_TIME(deDate2.Date, ' order by op_vt_date, op_vt_no');
    if trim(cb_ar.Text)='' then
      cds_auto_finance.CommandText := S
    else
      cds_auto_finance.CommandText := S+' and ar_code='+QtdStr(cb_ar.Text, '');
    cds_auto_finance.DisableControls;
    try
      cds_auto_finance.Open;
      cds_auto_finance.First;
      f := 0;
      while not cds_auto_finance.Eof do
      begin
        f := f+cds_auto_finance.FieldByName('amount').AsFloat;
        cds_auto_finance.Next;
      end;
      cxLabel3.Caption := 'ทั้งหมด : '+ FormatCurr('#,##0', cds_auto_finance.RecordCount)+' คน  ค่าใช้จ่ายทั้งหมด  '+ FormatCurr('#,##0', f)+' บาท';
    finally
      cds_auto_finance.EnableControls;
    end;
  finally
    bAdd.Enabled := true;
    bSearch.Enabled := true;
  end;
end;

procedure TfrmAddAutoFinance.FormCreate(Sender: TObject);
var
  D: TDateTime;
begin
  D := dm_master.GetDateTime;
  deDate1.Date := D;
  deDate2.Date := D;
end;

procedure TfrmAddAutoFinance.SelectRecord(enabled: boolean);
var
  currentRow: TBookmark;
begin
  currentRow := cds_auto_finance.Bookmark;
  try
    cds_auto_finance.DisableControls;
    cds_auto_finance.First;
    if cds_auto_finance.State<>dsBrowse then
      cds_auto_finance.Post;
    while not cds_auto_finance.Eof do
    begin
      cds_auto_finance.Edit;
      if enabled then
        cds_auto_finance.FieldByName('Checked').AsString := 'T'
      else
        cds_auto_finance.FieldByName('Checked').AsString := 'F';
      cds_auto_finance.Post;
      cds_auto_finance.Next;
    end;
  finally
    cds_auto_finance.GotoBookmark(currentRow);
    cds_auto_finance.EnableControls;
  end;
end;

procedure TfrmAddAutoFinance.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

end.
