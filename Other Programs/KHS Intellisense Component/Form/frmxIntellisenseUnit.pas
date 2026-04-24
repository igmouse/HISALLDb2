unit frmxIntellisenseUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxPCdxBarPopupMenu,
  cxPC, cxContainer, cxEdit, cxListBox, cxLabel;

type

  TFrmxIntellisense = class(TForm)
    lbSense: TcxListBox;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    lStatus: TcxLabel;
    procedure lbSenseKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lbSenseDrawItem(AControl: TcxListBox; ACanvas: TcxCanvas;
      AIndex: Integer; ARect: TRect; AState: TOwnerDrawState);
    procedure lbSenseDblClick(Sender: TObject);

  private
    { Private declarations }
    FOwner: TComponent;
    procedure CreateParams(var Params: TCreateParams); override;
    function GetWidth(AStr: string): integer;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

  end;

var
  FrmxIntellisense: TFrmxIntellisense;

implementation

uses xIntellisenseUnit;
{$R *.dfm}
{ TForm1 }

constructor TFrmxIntellisense.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FOwner := AOwner;
  Application.OnActivate := OnActivate;
end;

procedure TFrmxIntellisense.CreateParams(var Params: TCreateParams);
begin
  BorderStyle := bsNone;
  inherited;
  Params.ExStyle := Params.ExStyle or WS_EX_STATICEDGE;
  Params.Style := Params.Style or WS_SIZEBOX;
end;

destructor TFrmxIntellisense.Destroy;
begin
  FOwner := nil;
  inherited;
end;

function TFrmxIntellisense.GetWidth(AStr: string): integer;
var
  B: TBitmap;
begin
  B := TBitmap.Create;
  try
    B.Canvas.Font := lbSense.Style.Font;
    result := B.Canvas.TextWidth(AStr);
  finally
    B.Free;
  end;
end;

procedure TFrmxIntellisense.lbSenseDblClick(Sender: TObject);
var
  key: Word;
begin
  key := VK_RETURN;
  lbSenseKeyDown(self, key, []);
end;

procedure TFrmxIntellisense.lbSenseDrawItem(AControl: TcxListBox;
  ACanvas: TcxCanvas; AIndex: Integer; ARect: TRect; AState: TOwnerDrawState);
var
  s, s1, s2, s3: string;
  w: Integer;
  P1, p2 : PChar;
  r, l, ii: integer;
  g: boolean;

  function String1(s: string): string;
  var
    i: integer;
  begin
    result := '';
    for i := 1 to length(s) do
    begin
      if s[i]='!' then
        exit
      else
        result := result + s[i];
    end;
  end;

begin
  ACanvas.FillRect(ARect);
  if (odDefault in AState) then
  begin
    s := AControl.Items[AIndex];
    w := ACanvas.TextWidth(s);
    s2 := lStatus.Caption;
    s1 := StringReplace(s, Trim(s2), '!'+Trim(s2)+'!', [rfReplaceAll]);
    if s1=s then
    begin
      ACanvas.TextOut(ARect.Left, ARect.top, s1);
      exit;
    end;
    s := s1;
    s1 := String1(s);
    s := StringReplace(s, s1, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);

    s2 := String1(s);
    s := StringReplace(s, s2, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);

    s3 := String1(s);
    s := StringReplace(s, s3, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);
    ACanvas.Pen.Style := psClear;
    ACanvas.Brush.Style := bsClear;
    ACanvas.Font.Color := clRed;
    ACanvas.FillRect(ARect);
    ii := 0;
    g := true;
    if s1<>'' then
    begin
      ACanvas.Font.Color := TxIntellisense(Owner).UnselectColor;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s1);
      ii := GetWidth(s1);
      g := false;
    end;

    if s2<>'' then
    begin
      ACanvas.Font.Color := TxIntellisense(Owner).SelectColor;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s2);
      ii := GetWidth(s2)+ii;
      g := false;
    end;

    if s3<>'' then
    begin
      ACanvas.Font.Color := TxIntellisense(Owner).UnselectColor;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s3);
      ii := GetWidth(s3)+ii;
      g := false;
    end;
    if g then
    begin
      s := AControl.Items[AIndex];
      ACanvas.TextOut(ARect.Left, ARect.top, s);
    end;
  end;

  if (odSelected in AState) then
  begin
    s := AControl.Items[AIndex];
    w := ACanvas.TextWidth(s);
    s2 := lStatus.Caption;
    s1 := StringReplace(s, Trim(s2), '!'+Trim(s2)+'!', [rfReplaceAll]);
    if s1=s then
    begin
      ACanvas.TextOut(ARect.Left, ARect.top, s1);
      exit;
    end;
    s := s1;
    s1 := String1(s);
    s := StringReplace(s, s1, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);

    s2 := String1(s);
    s := StringReplace(s, s2, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);

    s3 := String1(s);
    s := StringReplace(s, s3, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);
    ACanvas.Pen.Style := psClear;
    ACanvas.Brush.Style := bsClear;
    ACanvas.Font.Color := clRed;
    ACanvas.FillRect(ARect);
    ii := 0;
    g := true;
    if s1<>'' then
    begin
      ACanvas.Font.Color := TxIntellisense(Owner).UnselectColor;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s1);
      ii := GetWidth(s1);
      g := false;
    end;

    if s2<>'' then
    begin
      ACanvas.Font.Color := TxIntellisense(Owner).SelectColor;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s2);
      ii := GetWidth(s2)+ii;
      g := false;
    end;

    if s3<>'' then
    begin
      ACanvas.Font.Color := TxIntellisense(Owner).UnselectColor;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s3);
      ii := GetWidth(s3)+ii;
      g := false;
    end;
    if g then
    begin
      s := AControl.Items[AIndex];
      ACanvas.TextOut(ARect.Left, ARect.top, s);
    end;
  end;

  if (AState=[]) then
  begin
    s := AControl.Items[AIndex];
    w := ACanvas.TextWidth(s);
    s2 := lStatus.Caption;
    s1 := StringReplace(s, Trim(s2), '!'+Trim(s2)+'!', [rfReplaceAll]);

    if s1=s then
    begin
      ACanvas.TextOut(ARect.Left, ARect.top, s1);
      exit;
    end;
    s := s1;
    s1 := String1(s);
    s := StringReplace(s, s1, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);

    s2 := String1(s);
    s := StringReplace(s, s2, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);

    s3 := String1(s);
    s := StringReplace(s, s3, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);
    ACanvas.Pen.Style := psClear;
    ACanvas.Brush.Style := bsClear;
    ACanvas.Font.Color := clRed;
    ACanvas.FillRect(ARect);
    ii := 0;
    g := true;
    if s1<>'' then
    begin
      ACanvas.Font.Color := TxIntellisense(Owner).UnselectColor;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s1);
      ii := GetWidth(s1);
      g := false;
    end;

    if s2<>'' then
    begin
      ACanvas.Font.Color := TxIntellisense(Owner).SelectColor;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s2);
      ii := GetWidth(s2)+ii;
      g := false;
    end;

    if s3<>'' then
    begin
      ACanvas.Font.Color := TxIntellisense(Owner).UnselectColor;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s3);
      ii := GetWidth(s3)+ii;
      g := false;
    end;
    if g then
    begin
      s := AControl.Items[AIndex];
      ACanvas.TextOut(ARect.Left, ARect.top, s);
    end;
  end;


  {if (od in AState) then
  begin
    s := AControl.Items[AIndex];
    w := ACanvas.TextWidth(s);
    s2 := lStatus.Caption;
    s1 := StringReplace(s, Trim(s2), '!'+Trim(s2)+'!', [rfReplaceAll]);
    if s1=s then
      exit;
    s := s1;
    s1 := String1(s);
    s := StringReplace(s, s1, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);

    s2 := String1(s);
    s := StringReplace(s, s2, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);

    s3 := String1(s);
    s := StringReplace(s, s3, '', [rfReplaceAll]);
    s := Copy(s, 2, length(s)-1);
    ACanvas.Pen.Style := psClear;
    ACanvas.Font.Color := clRed;
    ACanvas.FillRect(ARect);
    ii := 0;
    g := true;
    if s1<>'' then
    begin
      ACanvas.Font.Color := clBlack;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s1);
      ii := GetWidth(s1);
      g := false;
    end;

    if s2<>'' then
    begin
      ACanvas.Font.Color := clRed;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s2);
      ii := GetWidth(s2)+ii;
      g := false;
    end;

    if s3<>'' then
    begin
      ACanvas.Font.Color := clBlack;
      ACanvas.TextOut(ARect.Left+ii, ARect.top, s3);
      ii := GetWidth(s3)+ii;
      g := false;
    end;
    if g then
    begin
      s := AControl.Items[AIndex];
      ACanvas.TextOut(ARect.Left, ARect.top, s);
    end;
  end;   }

 { if (odDefault in AState) then
  begin
    ACanvas.Font.Color := clGreen;
    ACanvas.TextOut(ARect.Left, ARect.top, 'odDefault');
  end;

  if (odFocused in AState) then
  begin
    ACanvas.Font.Color := clGreen;
    ACanvas.TextOut(ARect.Left, ARect.top, 'odFocused');
  end;

  if (odNoFocusRect in AState) then
  begin
    ACanvas.Font.Color := clGreen;
    ACanvas.TextOut(ARect.Left, ARect.top, 'odNoFocusRect');
  end;

  if (odGrayed in AState) then
  begin
    ACanvas.Font.Color := clGreen;
    ACanvas.TextOut(ARect.Left, ARect.top, 'odGrayed');
  end;

  if (odDisabled in AState) then
  begin
    ACanvas.Font.Color := clGreen;
    ACanvas.TextOut(ARect.Left, ARect.top, 'odDisabled');
  end;

  if (odChecked in AState) then
  begin
    ACanvas.Font.Color := clGreen;
    ACanvas.TextOut(ARect.Left, ARect.top, 'odChecked');
  end;

  if (odHotLight in AState) then
  begin
    ACanvas.Font.Color := clGreen;
    ACanvas.TextOut(ARect.Left, ARect.top, 'odHotLight');
  end;

  if (AState=[]) then
  begin
    ACanvas.Font.Color := clGreen;
    ACanvas.TextOut(ARect.Left, ARect.top, 'odH');
  end;    }

  //  odSelected, odGrayed, odDisabled, odChecked,
  //  odFocused, odDefault, odHotLight, odInactive, odNoAccel, odNoFocusRect,
  //  odReserved1, odReserved2, odComboBoxEdit

  {s := AControl.Items[AIndex];
  w := ACanvas.TextWidth(s);
  s2 := lStatus.Caption;
  s1 := StringReplace(s, Trim(s2), '!'+Trim(s2)+'!', [rfReplaceAll]);
  if s1=s then
    exit;
  P1 := StrScan(PWideChar(s1), '!');
  P2 := StrRScan(PWideChar(s1), '!');
  if (StrPas(P1)='') or (StrPas(p2)='') then
  begin
    ACanvas.Font.Color := clGreen;
    ACanvas.TextOut(ARect.Left, ARect.top, s);
  end;
  ACanvas.Font.Color := clRed;
  ACanvas.FillRect(ARect);
  ACanvas.TextOut(ARect.Left, ARect.top, P1);
  ACanvas.TextOut(ARect.Left+100, ARect.top, P2);}
end;

procedure TFrmxIntellisense.lbSenseKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  j, i, Max, Current, len, len1, Start: Integer;
  s, e: string;
  Memo: TMemo;
begin
  if TxIntellisense(FOwner).Memo = nil then
    exit;
  Memo := TxIntellisense(FOwner).Memo;
  if Shift = [] then
    if Key = VK_RETURN then
    begin
      if lbSense.ItemIndex = -1 then
        exit;
      Start := 0;
      Current := Memo.SelStart;
      Max := length(Memo.Text);
      len := Max - Current;

      //Memo.SelStart := 0;
      //Memo.SelLength := Current;
      //s := Memo.SelText;
      //Current := TxIntellisense(Owner).CopyTextA(Current);
      //Memo.SelLength := Current;
      //s := Memo.SelText;
      len1 := Current;
      Current := TxIntellisense(Owner).CopyTextA(Current);
      Memo.SelStart := 0;
      Memo.SelLength := Current;
      s := Memo.SelText;

      Memo.SelStart := len1;
      Memo.SelLength := len;
      e := Memo.SelText;
      Memo.Text := s + lbSense.Items[lbSense.ItemIndex] + e;
      i := length(lbSense.Items[lbSense.ItemIndex]);
      Memo.SelStart := Current + i;
      Hide;
    end;
end;

end.
