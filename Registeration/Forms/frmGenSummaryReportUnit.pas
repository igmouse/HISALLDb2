unit frmGenSummaryReportUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxPC, cxSSheet, Menus, StdCtrls,
  cxButtons, tmsAdvGridExcel, Grids, AdvObj, BaseGrid, AdvGrid, AdvGridWorkbook,
  cxContainer, cxEdit, cxLabel, cxSSTypes, cxSSStyles, WPatientUnit,
  Generics.Collections, MessageBoxUnit, Generics.Defaults, cxCheckBox, DB,
  DBClient, commonkhs, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, cxTextEdit, cxMaskEdit, cxSpinEdit, CommonDll, dmPrintUnit, MainUnit,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxPCdxBarPopupMenu;

type
  // TWordA2Z = ['A', 'B'];
  TfrmGenSummaryReport = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    bLoadFile: TcxButton;
    ssLoadXLS: TcxSpreadSheet;
    odLoad: TOpenDialog;
    bImport: TcxButton;
    cxCheckBox1: TcxCheckBox;
    cxButton1: TcxButton;
    cdsTemp: TClientDataSet;
    cdsTemp1: TClientDataSet;
    sePrintStickerCount: TcxSpinEdit;
    Label1: TLabel;
    cbCheckPrintSticker: TcxCheckBox;
    seHNCount: TcxSpinEdit;
    Label2: TLabel;
    cxButton2: TcxButton;
    procedure bLoadFileClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure bImportClick(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
  private
    FPatients: TList<TWPatient>;
    { Private declarations }
    procedure SetBolder(R: TRect; ABolder: integer);
    procedure SetBackgroundColor(aCol, aRow: integer;
      ABackgroundColor: TcxSSColor);
    procedure SetRectBackgroundColor(R: TRect; ABackgroundColor: TcxSSColor);
    procedure SetText(aCol, aRow: integer; AText: string);
    procedure SetRectFont(R: TRect; AFontName: string; AFontSize: integer;
      AHorzTextAlign, AVertTextAlign: integer; AFontStyle: TFontStyles = []);
    procedure SetFont(aCol, aRow: integer; AFontName: string;
      AFontSize: integer; AHorzTextAlign, AVertTextAlign: integer;
      AFontStyle: TFontStyles = []);
    // procedure SetFontAlign(aCol, aRow: integer; Align: TAlign);
    function ExcelLastRow(aCol: integer): integer;
    procedure SetPatients(const Value: TList<TWPatient>);
    procedure DoLoad(AFile: string);
    function GetText(aCol, aRow: integer): string;
    function GetDate(aCol, aRow: integer): TDateTime;
    function GetInteger(aCol, aRow: integer): integer;
    function GetRows(aRow: integer): TWPatient;
    function FindError(Patients: TList<TWPatient>): boolean;
    procedure SetFromExcel;
//    function DoADDSave(Patent: TWPatient): string;
    //procedure PrintSticker(HN: string; PrintCount: integer);
    function CheckPrefix(prefix: string): boolean;
    { Public declarations }
    function Load: boolean;
//    function GetCellText(Acol, Arow: Integer): String;
//    property Patients: TList<TWPatient>read FPatients write SetPatients;
  end;

var
  frmGenSummaryReport: TfrmGenSummaryReport;

procedure LoadPatientSummaryReport;

implementation

uses dmMasterUnit, dmRegUnit;
{$R *.dfm}

procedure LoadPatientSummaryReport;
begin
  frmGenSummaryReport := TfrmGenSummaryReport.Create(application);
  try
    frmGenSummaryReport.ShowModal;
  finally
    frmGenSummaryReport.Free;
  end;
end;

procedure TfrmGenSummaryReport.SetFont(aCol, aRow: integer; AFontName: string;
  AFontSize: integer; AHorzTextAlign, AVertTextAlign: integer;
  AFontStyle: TFontStyles = []);
var
  s: TcxSSDataType;
  d: TDateTime;
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      Style.Font.Name := AFontName;
      Style.Font.Size := AFontSize;
      Style.Font.Style := AFontStyle;
      Style.VertTextAlign := TcxVertTextAlign(AVertTextAlign);
      Style.HorzTextAlign := TcxHorzTextAlign(AHorzTextAlign);
      if aCol = 0 then
        Style.Format := 1;
    finally
      Free;
    end;
end;

procedure TfrmGenSummaryReport.SetFromExcel;
var
  i, j: integer;
begin
  {ssLoadXLS.Sheet.Cols.Size[0] := 150;
  ssLoadXLS.Sheet.Cols.Size[1] := 50;
  ssLoadXLS.Sheet.Cols.Size[2] := 80;
  ssLoadXLS.Sheet.Cols.Size[3] := 150;
  ssLoadXLS.Sheet.Cols.Size[4] := 150;
  ssLoadXLS.Sheet.Cols.Size[5] := 80;}
//  ssLoadXLS.Sheet.Cols.Size[6] := 80;
//  ssLoadXLS.Sheet.Cols.Size[7] := 80;
  SetRectFont(Rect(0, 1, 7, 0), 'AngsanaUPC', 16,
    integer(TcxHorzTextAlign.haCENTER), integer(TcxVertTextAlign.vaCENTER), [fsBold]);

//  SetRectFont(Rect(0, 0, 7, 0), 'AngsanaUPC', 16,
//    integer(TcxHorzTextAlign.haCENTER), integer(TcxVertTextAlign.vaCENTER), [fsBold]);

  SetRectBackgroundColor(Rect(0, 0, 7, 0), 45);

  i := ExcelLastRow(0);

  SetRectBackgroundColor(Rect(1, 0, 7, i - 1), 39);
//  SetRectFont(Rect(1, 0, 7, i - 1), 'AngsanaUPC', 17, integer(TcxHorzTextAlign.haLEFT), integer(TcxVertTextAlign.vaCENTER));
  SetBolder(Rect(0, 0, 7, i - 1), 11);
  for j := 1 to i - 1 do
  begin
    SetBolder(Rect(0, j, 7, j - 1), 3);
  end;

  SetBolder(Rect(0, 0, 7, 0), 7);
  SetBolder(Rect(0, 0, 7, 0), 11);
end;

procedure TfrmGenSummaryReport.SetPatients(const Value: TList<TWPatient>);
begin
  FPatients := Value;           c
end;

procedure TfrmGenSummaryReport.SetRectFont(R: TRect; AFontName: string;
  AFontSize: integer; AHorzTextAlign, AVertTextAlign: integer;
  AFontStyle: TFontStyles = []);
var
  i, j: integer;
begin
  for i := R.Top to R.Right do
  begin
    for j := R.Left to R.Bottom do
    begin
      SetFont(i, j, AFontName, AFontSize, AHorzTextAlign, AVertTextAlign,
        AFontStyle);
    end;
  end;
end;

procedure TfrmGenSummaryReport.DoLoad(AFile: string);
var
  i1, i: integer;
  i2: integer;
  i3: integer;
  i4: integer;
//  WPatient: TWPatient;
begin
  try
    ssLoadXLS.BeginUpdate;
    ssLoadXLS.LoadFromFile(AFile);
  finally
     ssLoadXLS.EndUpdate;
  end;
end;

function TfrmGenSummaryReport.ExcelLastRow(aCol: integer): integer;
var
  i: integer;
  s: string;
begin
  i := 1;
  repeat
    with ssLoadXLS.Sheet.GetCellObject(aCol, i) do
    begin
      s := Text;
    end;
    inc(i);
  until s = '';
  result := i - 1;
end;

function TfrmGenSummaryReport.FindError(Patients: TList<TWPatient>): boolean;
var
  Patient: TWPatient;
  s: string;
begin
  result := false;
  for Patient in Patients do
  begin
    if Patient.Error then
    begin
      result := true;
    end;
  end;
end;

procedure TfrmGenSummaryReport.FormCreate(Sender: TObject);
begin
//  Patients := TList<TWPatient>.Create;
  cdsTemp1.Close;
  cdsTemp1.CommandText := 'select pb_pfx_des from pbm_pfx order by pb_pfx_des';
  cdsTemp1.Open;
end;

procedure TfrmGenSummaryReport.FormDestroy(Sender: TObject);
begin
  cdsTemp1.Close;
//  Patients.Clear;
//  Patients.Free;
end;

function TfrmGenSummaryReport.GetRows(aRow: integer): TWPatient;
begin

end;

function TfrmGenSummaryReport.GetText(aCol, aRow: integer): string;
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      result := trim(Text);
    finally
      Free;
    end;
end;

function TfrmGenSummaryReport.GetDate(aCol, aRow: integer): TDateTime;
var
  d: TDateTime;
begin
  // ssLoadXLS.Sheet.GetCellObject(aCol, aRow).CellValue
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      try
        result := CellValue;
      except
        result := EncodeDate(1899, 12, 30);
      end;
    finally
      Free;
    end;
end;

function TfrmGenSummaryReport.GetInteger(aCol, aRow: integer): integer;
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      try
        result := CellValue;
      except
        result := 0;
      end;
    finally
      Free;
    end;
end;

function TfrmGenSummaryReport.Load: boolean;
var
  s: string;
begin
  result := false;
  if odLoad.Execute then
  begin
    DoLoad(odLoad.FileName);
//    SetFromExcel;
    result := true;
  end;
end;

procedure TfrmGenSummaryReport.SetBackgroundColor(aCol, aRow: integer;
  ABackgroundColor: TcxSSColor);
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      Style.Brush.BackgroundColor := ABackgroundColor;
    finally
      Free;
    end;
end;

procedure TfrmGenSummaryReport.SetText(aCol, aRow: integer; AText: string);
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      Text := AText;
    finally
      Free;
    end;
end;

procedure TfrmGenSummaryReport.SetRectBackgroundColor(R: TRect;
  ABackgroundColor: TcxSSColor);
var
  i, j: integer;
begin
  for i := R.Top to R.Right do
  begin
    for j := R.Left to R.Bottom do
    begin
      SetBackgroundColor(i, j, ABackgroundColor);
    end;
  end;
end;

procedure TfrmGenSummaryReport.SetBolder(R: TRect; ABolder: integer);
var
  ARect: TRect;
  AKey, i: integer;
  xfont: TcxSSFont;
const
  AOutBorders: array [0 .. 11, TcxSSEdgeBorder] of TcxSSEdgeLineStyle =
    ((lsDefault, lsDefault, lsDefault, lsDefault), (lsNone, lsNone, lsNone,
      lsDouble), (lsNone, lsThin, lsNone, lsThick), (lsNone, lsNone, lsNone,
      lsThin), (lsNone, lsNone, lsNone, lsThick), (lsThin, lsThin, lsThin,
      lsThin), (lsThin, lsNone, lsNone, lsNone), (lsNone, lsThin, lsNone,
      lsThin), (lsThin, lsThin, lsThin, lsThin), (lsNone, lsNone, lsThin,
      lsNone), (lsNone, lsThin, lsNone, lsDouble), (lsThick, lsThick, lsThick,
      lsThick));

  AInBorders: array [boolean] of TcxSSEdgeLineStyle = (lsDefault, lsThin);

  procedure SetHorzStyle(aRow: integer; AStyle: TcxSSEdgeLineStyle);
  var
    i: integer;
  begin
    if AStyle <> lsNone then
    begin
      for i := ARect.Left to ARect.Right do
      begin
        with ssLoadXLS.Sheet.GetCellObject(i, aRow) do
          try
            if (AKey = 0) or (AStyle <> lsDefault) then
              Style.Borders[eTop].Style := AStyle;
            // Style.Brush.BackgroundColor := ABackgroundColor;
          finally
            Free;
          end;
      end;
    end;
  end;

  procedure SetVertStyle(aCol: integer; AStyle: TcxSSEdgeLineStyle);
  var
    i: integer;
  begin
    if AStyle <> lsNone then
    begin
      for i := ARect.Top to ARect.Bottom do
      begin
        with ssLoadXLS.Sheet.GetCellObject(aCol, i) do
          try
            if (AKey = 0) or (AStyle <> lsDefault) then
              Style.Borders[eLeft].Style := AStyle;
            // Style.Brush.BackgroundColor := ABackgroundColor;
          finally
            Free;
          end;
      end;
    end;
  end;

begin
  ssLoadXLS.BeginUpdate;
  try
    ARect := R;
    AKey := ABolder;
    SetVertStyle(ARect.Left, AOutBorders[AKey, eLeft]);
    SetHorzStyle(ARect.Top, AOutBorders[AKey, eTop]);
    SetVertStyle(ARect.Right + 1, AOutBorders[AKey, eRight]);
    SetHorzStyle(ARect.Bottom + 1, AOutBorders[AKey, eBottom]);
    for i := ARect.Top + 1 to ARect.Bottom do
      SetHorzStyle(i, AInBorders[AKey = 5]);
    for i := ARect.Left + 1 to ARect.Right do
      SetVertStyle(i, AInBorders[AKey = 5]);
  finally
    ssLoadXLS.EndUpdate;
    ssLoadXLS.UpdateControl;
  end;
end;

procedure TfrmGenSummaryReport.bImportClick(Sender: TObject);
begin
  if MessageDlg( 'ต้องการ นำเข้า ข้อมูลหรือไม่', mtConfirmation, [mbOK, mbCancel], 0)=IDOK then
  begin
//    DoSave;
    ShowMessage('นำเข้าเรียบร้อย');
  end;
end;

procedure TfrmGenSummaryReport.bLoadFileClick(Sender: TObject);
var
  SS: TcxSSCellObject;
  i: integer;
  xfont: TcxSSFont;
begin
  bImport.Enabled := not Load;
  if bImport.Enabled then
    ShowMessage('ตรวจสอบข้อมูลเรียบร้อย');
  

  // ssLoadXLS.LoadFromFile('C:\DC\A.xls');

  { ssLoadXLS.Sheet.Cols.Size[0] := 150;
    ssLoadXLS.Sheet.Cols.Size[1] := 80;
    ssLoadXLS.Sheet.Cols.Size[2] := 150;
    ssLoadXLS.Sheet.Cols.Size[3] := 150;
    cxLabel1.Caption := inttostr(ExcelLastRow(0));
    cxLabel1.Caption := cxLabel1.Caption + ', ' + inttostr(ExcelLastRow(1));
    cxLabel1.Caption := cxLabel1.Caption + ', ' + inttostr(ExcelLastRow(2));
    for i := 0 to 255 do
    begin
    SetBackgroundColor(0, i, 45)
    end;

    SetRectFont(Rect(0, 0, 3, 0), 'AngsanaUPC', 16,
    integer(TcxHorzTextAlign.haCENTER), integer(TcxVertTextAlign.vaCENTER));
    SetRectBackgroundColor(Rect(0, 0, 3, 0), 45);
    SetBolder(Rect(0, 0, 3, 0), 5);
    SetRectFont(Rect(0, 1, 0, 5), 'AngsanaUPC', 16,
    integer(TcxHorzTextAlign.haCENTER), integer(TcxVertTextAlign.vaCENTER)); }
  { for i := 0 to 10 do
    begin
    ssLoadXLS.Sheet.GetCellObject(0, i).Text := '1121554545232455';
    ssLoadXLS.Sheet.GetCellObject(0, i).Style.Format := 1;
    end; }

  // for I := 0 to 255 do
  // SetBackgroundColor(0, i, i);
  // ssLoadXLS.Sheet.SelectionRect := Rect(0, 0, 4, 0);
  // SS := ssLoadXLS.Sheet.GetCellObject(0, 0);
  // cxlabel1.caption := ss.Text;
end;

function TfrmGenSummaryReport.CheckPrefix(prefix: string): boolean;
begin
  result := false;
  if not cdsTemp1.Locate('pb_pfx_des', prefix, [loCaseInsensitive]) then
  begin
    result := true;
  end;
end;

procedure TfrmGenSummaryReport.cxButton2Click(Sender: TObject);
  function GetCellText(Acol, Arow: Integer): String;
  begin
    // get a cell object for the request col and row
    with ssLoadXLS.Sheet.GetCellObject(ACol,ARow) do
    begin
      try
       Result := Text ;
      finally
        Free; // and free it (important!)
      end;
    end;
  end;

var
  i,nrow : integer;
  print_dep: string;
  s1, s2, s3, s4, s5, s6, s7: string;
  iss: TPoint;
Begin
//  for i := 1 to ssLoadXLS.Sheet.RowCount - 1 do
  iss := ssLoadXLS.Sheet.ActiveCell;
  for i := 0 to ssLoadXLS.Sheet.ColumnCount - 1 do
  Begin
    if i = 0 then
      s1 := GetCellText( i, iss.Y)
    else
    if i = 1 then
      s2 := GetCellText( i, iss.Y)
    else
    if i = 2 then
      s3 := GetCellText( i, iss.Y)
    else
    if i = 3 then
      s4 := GetCellText( i, iss.Y)
    else
    if i = 4 then
      s5 := GetCellText( i, iss.Y)
    else
    if i = 5 then
      s6 := GetCellText( i, iss.Y)
    else
    if i = 6 then
      s7 := GetCellText( i, iss.Y);
  End;

  print_dep := 'reg_CurrentSummary_' + User.pb_cmp_cd + '_' + '346'+//dep +
    '.rtm';

  if FileExists(path + F_REPORT_PATH + print_dep) then
  begin
    dm_prinserver.PrintOpdCurrentSummaryForm(User.pb_cmp_cd,
      s1, StrToInt(s4), StrToDate(s3),
      StrToInt(s6), StrToDate(s5), print_dep,
      True, False{MainFrm.bb_option.Down});
  end;
end;

end.
