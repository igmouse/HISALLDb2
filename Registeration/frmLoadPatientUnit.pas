unit frmLoadPatientUnit;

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
  cxContainer, cxEdit, cxLabel, cxSSTypes;

type
  TfrmLoadPatient = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    bLoadFile: TcxButton;
    ssLoadXLS: TcxSpreadSheet;
    cxLabel1: TcxLabel;
    procedure bLoadFileClick(Sender: TObject);
  private
    { Private declarations }
    procedure SetBolder(R: TRect; ABolder: integer);
    procedure SetBackgroundColor(aCol, aRow: integer; ABackgroundColor: TcxSSColor);
    procedure SetRectBackgroundColor(R: TRect; ABackgroundColor: TcxSSColor);
    procedure SetText(aCol, aRow: integer; AText: string);
  public
    { Public declarations }

  end;

var
  frmLoadPatient: TfrmLoadPatient;

implementation

{$R *.dfm}

procedure TfrmLoadPatient.SetBackgroundColor(aCol, aRow: integer; ABackgroundColor: TcxSSColor);
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      Style.Brush.BackgroundColor := ABackgroundColor;
    finally
      Free;
    end;
end;

procedure TfrmLoadPatient.SetText(aCol, aRow: integer; AText: string);
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      Text := AText;
    finally
      Free;
    end;
end;


procedure TfrmLoadPatient.SetRectBackgroundColor(R: TRect; ABackgroundColor: TcxSSColor);
var
  i, j: integer;
begin
  for i := r.Top to r.Right do
  begin
    for j := r.Left to r.Bottom - 1 do
    begin
      SetBackgroundColor(i, j, ABackgroundColor);
    end;
  end;
end;

procedure TfrmLoadPatient.SetBolder(R: TRect; ABolder: integer);
var
  ARect: TRect;
  AKey, I: Integer;
const
  AOutBorders: array[0..11, TcxSSEdgeBorder] of TcxSSEdgeLineStyle =
    ((lsDefault, lsDefault, lsDefault, lsDefault),
     (lsNone, lsNone, lsNone, lsDouble),
     (lsNone, lsThin, lsNone, lsThick),
     (lsNone, lsNone, lsNone, lsThin),
     (lsNone, lsNone, lsNone, lsThick),
     (lsThin, lsThin, lsThin, lsThin),
     (lsThin, lsNone, lsNone, lsNone),
     (lsNone, lsThin, lsNone, lsThin),
     (lsThin, lsThin, lsThin, lsThin),
     (lsNone, lsNone, lsThin, lsNone),
     (lsNone, lsThin, lsNone, lsDouble),
     (lsThick, lsThick, lsThick, lsThick));

  AInBorders: array[Boolean] of TcxSSEdgeLineStyle = (lsDefault, lsThin);

  procedure SetHorzStyle(ARow: Integer; AStyle: TcxSSEdgeLineStyle);
  var
    I: Integer;
  begin
    if AStyle <> lsNone then
    begin
      for I := ARect.Left to ARect.Right do
      begin
        with ssLoadXLS.Sheet.GetCellObject(I, ARow) do
        try
          if (AKey = 0) or (AStyle <> lsDefault) then
            Style.Borders[eTop].Style := AStyle;
          //Style.Brush.BackgroundColor := ABackgroundColor;
        finally
          Free;
        end;
      end;
    end;
  end;

  procedure SetVertStyle(ACol: Integer; AStyle: TcxSSEdgeLineStyle);
  var
    I: Integer;
  begin
    if AStyle <> lsNone then
    begin
      for I := ARect.Top to ARect.Bottom do
      begin
        with ssLoadXLS.Sheet.GetCellObject(ACol, I) do
        try
          if (AKey = 0) or (AStyle <> lsDefault) then
            Style.Borders[eLeft].Style := AStyle;
          //Style.Brush.BackgroundColor := ABackgroundColor;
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
    for I := ARect.Top + 1 to ARect.Bottom do
      SetHorzStyle(I, AInBorders[AKey = 5]);
    for I := ARect.Left + 1 to ARect.Right do
      SetVertStyle(I, AInBorders[AKey = 5]);
  finally
    ssLoadXLS.EndUpdate;
    ssLoadXLS.UpdateControl;
  end;
end;

procedure TfrmLoadPatient.bLoadFileClick(Sender: TObject);
var
  SS: TcxSSCellObject;
  i: integer;
begin
  ssLoadXLS.LoadFromFile('C:\DC\A.xls');

  {for I := 0 to 3 do
  begin
    SetBackgroundColor(i, 0, 46)
  end;}
  SetRectBackgroundColor(Rect(0, 0, 3, 0), 46);
  SetBolder(Rect(0, 0, 3, 0), 5);
  //for I := 0 to 255 do
  //  SetBackgroundColor(0, i, i);
  //ssLoadXLS.Sheet.SelectionRect := Rect(0, 0, 4, 0);
  //SS := ssLoadXLS.Sheet.GetCellObject(0, 0);
  //cxlabel1.caption := ss.Text;
end;

end.
