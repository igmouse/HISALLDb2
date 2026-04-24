unit CaptureUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxPC, DSPack, DSUtil, Menus, ExtCtrls, StdCtrls,
  cxButtons, DirectShow9, jpeg, DSUtils, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu;

type
  TfrmCapture = class(TForm)
    VideoWindow1: TVideoWindow;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    FilterGraph1: TFilterGraph;
    SampleGrabber1: TSampleGrabber;
    Filter1: TFilter;
    b_capture: TcxButton;
    Pic1: TImage;
    Pic2: TImage;
    Pic3: TImage;
    Pic4: TImage;
    Timer1: TTimer;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure b_captureClick(Sender: TObject);
    procedure Pic1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure b_okClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure VideoWindow1Paint(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    SysDev: TSysDevEnum;
    PicUse, PicShow: TPicture;
    Pic: array [0..3] of TPicture;
    PicAccept: array [0..3] of TPicture;
    ACount: word;
    AFlop: boolean;
    procedure GetFormatRect(A: word);
  end;

  TCapture = class(TComponent)
  private
  public
  end;

var
  frmCapture: TfrmCapture;

implementation

uses Types;

{$R *.dfm}

procedure TfrmCapture.FormCreate(Sender: TObject);
begin
  SysDev := TSysDevEnum.Create(CLSID_VideoInputDeviceCategory);
  {
  if SysDev.CountFilters=-1 then
  begin
    exit;
  end;}  
  FilterGraph1.ClearGraph;
  FilterGraph1.Active := false;
  Filter1.BaseFilter.Moniker := SysDev.GetMoniker(0);
  FilterGraph1.Active := true;
  with FilterGraph1 as ICaptureGraphBuilder2 do
    RenderStream(@PIN_CATEGORY_PREVIEW, nil, Filter1 as IBaseFilter, SampleGrabber1 as IBaseFilter, VideoWindow1 as IbaseFilter);
  ACount := 0;
  Pic[0] := Pic1.Picture;
  Pic[1] := Pic2.Picture;
  Pic[2] := Pic3.Picture;
  Pic[3] := Pic4.Picture;
  PicAccept[0] := TPicture.Create;
  PicAccept[1] := TPicture.Create;
  PicAccept[2] := TPicture.Create;
  PicAccept[3] := TPicture.Create;
  PicAccept[0].Bitmap.Width := Pic1.ClientRect.Right;
  PicAccept[0].Bitmap.Height := Pic1.ClientRect.Bottom;
  PicAccept[0].Bitmap.Canvas.Pen.Color := clBlack;
  PicAccept[0].Bitmap.Canvas.Pen.Width := 1;
  PicAccept[0].Bitmap.Canvas.Rectangle(1, 1, Pic1.ClientRect.Right, Pic1.ClientRect.Bottom);
  PicAccept[1].Bitmap.Width := Pic1.ClientRect.Right;
  PicAccept[1].Bitmap.Height := Pic1.ClientRect.Bottom;
  PicAccept[1].Bitmap.Canvas.Pen.Color := clBlack;
  PicAccept[1].Bitmap.Canvas.Pen.Width := 1;
  PicAccept[1].Bitmap.Canvas.Rectangle(1, 1, Pic1.ClientRect.Right, Pic1.ClientRect.Bottom);
  PicAccept[2].Bitmap.Width := Pic1.ClientRect.Right;
  PicAccept[2].Bitmap.Height := Pic1.ClientRect.Bottom;
  PicAccept[2].Bitmap.Canvas.Pen.Color := clBlack;
  PicAccept[2].Bitmap.Canvas.Pen.Width := 1;
  PicAccept[2].Bitmap.Canvas.Rectangle(1, 1, Pic1.ClientRect.Right, Pic1.ClientRect.Bottom);
  PicAccept[3].Bitmap.Width := Pic1.ClientRect.Right;
  PicAccept[3].Bitmap.Height := Pic1.ClientRect.Bottom;
  PicAccept[3].Bitmap.Canvas.Pen.Color := clBlack;
  PicAccept[3].Bitmap.Canvas.Pen.Width := 1;
  PicAccept[3].Bitmap.Canvas.Rectangle(1, 1, Pic1.ClientRect.Right, Pic1.ClientRect.Bottom);
  //PicShow := TPicture.Create;
  Refresh;
  FilterGraph1.Play;
  Timer1.Enabled := true;
end;

procedure TfrmCapture.b_captureClick(Sender: TObject);
begin
  SampleGrabber1.GetBitmap(PicAccept[ACount].Bitmap);
  GetFormatRect(ACount);
  inc(ACount);
  if ACount>3 then
  begin
    ACount := 0;
  end;
end;

procedure TfrmCapture.GetFormatRect(A: word);
var
  i: word;
begin
  for i := 0 to 3 do
  begin
    if not PicAccept[i].Bitmap.Empty then
    begin
      Pic[i].Bitmap.Width := Pic1.ClientRect.Right;
      Pic[i].Bitmap.Height := Pic1.ClientRect.Bottom;
      Pic[i].Bitmap.Canvas.StretchDraw(Pic1.ClientRect, PicAccept[i].Bitmap);
      Pic[i].Bitmap.Canvas.Brush.Style := bsClear;
      Pic[i].Bitmap.Canvas.Pen.Color := clBlack;
      Pic[i].Bitmap.Canvas.Pen.Width := 1;
      Pic[i].Bitmap.Canvas.Rectangle(1, 1, Pic1.ClientRect.Right, Pic1.ClientRect.Bottom);
    end;
  end;
end;

procedure TfrmCapture.Pic1Click(Sender: TObject);
begin
  if not PicAccept[TComponent(Sender).Tag].Bitmap.Empty then
  begin
    GetFormatRect(TComponent(Sender).Tag);
    ACount := TComponent(Sender).Tag;
  end;
end;

procedure TfrmCapture.Timer1Timer(Sender: TObject);
begin
  if PicAccept[ACount].Bitmap.Empty then
    exit;
  if AFlop then
  begin
    Pic[ACount].Bitmap.Width := Pic1.ClientRect.Right;
    Pic[ACount].Bitmap.Height := Pic1.ClientRect.Bottom;
    Pic[ACount].Bitmap.Canvas.StretchDraw(Pic1.ClientRect, PicAccept[ACount].Bitmap);
    Pic[ACount].Bitmap.Canvas.Brush.Style := bsClear;
    Pic[ACount].Bitmap.Canvas.Pen.Color := clBlue;
    Pic[ACount].Bitmap.Canvas.Pen.Width := 1;
    Pic[ACount].Bitmap.Canvas.Rectangle(1, 1, Pic1.ClientRect.Right, Pic1.ClientRect.Bottom);
  end
  else
  begin
    Pic[ACount].Bitmap.Width := Pic1.ClientRect.Right;
    Pic[ACount].Bitmap.Height := Pic1.ClientRect.Bottom;
    Pic[ACount].Bitmap.Canvas.StretchDraw(Pic1.ClientRect, PicAccept[ACount].Bitmap);
    Pic[ACount].Bitmap.Canvas.Pen.Color := clRed;
    Pic[ACount].Bitmap.Canvas.Pen.Width := 4;
    Pic[ACount].Bitmap.Canvas.Rectangle(1, 1, Pic1.ClientRect.Right, Pic1.ClientRect.Bottom);
  end;
  AFlop := not AFlop;
end;

procedure TfrmCapture.VideoWindow1Paint(Sender: TObject);
begin
  {VideoWindow1.Canvas.Pen.Color := clRed;
  VideoWindow1.Canvas.Pen.Width := 5;
  VideoWindow1.Canvas.Rectangle(1, 1, 100, 100);}
end;

procedure TfrmCapture.b_okClick(Sender: TObject);
begin
  Timer1.Enabled := false;
end;

procedure TfrmCapture.FormDestroy(Sender: TObject);
begin
  if PicAccept[0]<>nil then
    PicAccept[0].Free;
  if PicAccept[1]<>nil then
    PicAccept[1].Free;
  if PicAccept[2]<>nil then
    PicAccept[2].Free;
  if PicAccept[3]<>nil then
    PicAccept[3].Free;
end;

procedure TfrmCapture.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FilterGraph1.ClearGraph;
  FilterGraph1.Active := false;
  SysDev.Free;
end;

end.
