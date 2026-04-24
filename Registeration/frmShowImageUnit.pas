unit frmShowImageUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxPC, Menus, StdCtrls, cxButtons, Printers, cxContainer,
  cxEdit, EnJpgGr, cxImage, dxSkinsDefaultPainters;

type
  TfrmShowImage = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    bPrint: TcxButton;
    bClose: TcxButton;
    pdPrint: TPrintDialog;
    psdPrint: TPrinterSetupDialog;
    im_id: TcxImage;
    procedure im_idClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure bPrintClick(Sender: TObject);
    procedure bCloseClick(Sender: TObject);
  private
    { Private declarations }
    FARMemo: string;
    procedure SetARMemo(const Value: string);
  public
    { Public declarations }
    property ARMemo: string read FARMemo write SetARMemo;
  end;

var
  frmShowImage: TfrmShowImage;

procedure ShowImage(Img: TcxImage);

implementation

{$R *.dfm}

procedure ShowImage(Img: TcxImage);
begin
  if Img.Picture.Graphic=nil then
    exit;

  if Img.Picture.Graphic.Empty then
    exit;
  frmShowImage := TfrmShowImage.Create(application);
  try
    frmShowImage.im_id.Picture.Assign(Img.Picture);
    frmShowImage.Top := (frmShowImage.im_id.Picture.Graphic.Height div 2);
    frmShowImage.Left := (frmShowImage.im_id.Picture.Graphic.Width div 2);
    frmShowImage.Width := frmShowImage.im_id.Picture.Graphic.Width;
    frmShowImage.Height := frmShowImage.im_id.Picture.Graphic.Height;
    frmShowImage.ShowModal;
  finally
    frmShowImage.Free;
  end;
end;

procedure TfrmShowImage.bCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmShowImage.bPrintClick(Sender: TObject);
var
  R: TRect;
  S: string;
  C: PWideChar;
  I: integer;
  TS: TStringList;
begin
  if pdPrint.Execute then
  begin
    //Memo1.Lines.Clear;
    Printer.Copies := pdPrint.Copies;
    Printer.BeginDoc;
    Printer.Canvas.Draw((Printer.PageWidth - im_id.Picture.Graphic.Width)div 2,
          (Printer.PageHeight - im_id.Picture.Graphic.Height) div 2,
          im_id.Picture.Graphic);
    R := Rect(100,
      ((Printer.PageHeight - im_id.Picture.Graphic.Height) div 2)+im_id.Picture.Graphic.Height+50,
      Printer.PageWidth-100,
      ((Printer.PageHeight - im_id.Picture.Graphic.Height) div 2)+im_id.Picture.Graphic.Height+500);
    Printer.Canvas.Pen.Color := clRed;
    Printer.Canvas.Pen.Width := 2;
    //Printer.Canvas.Rectangle(R);
    Printer.Canvas.Font.Name := 'AngsanaUPC';
    Printer.Canvas.Font.Size := 12;
    C := PWideChar(ARMemo);
    //while Length(ARMemo) do
    I := 0;
    S := 'A';
    TS := TStringList.Create;
    TS.Text := ARMemo;
    Printer.Canvas.Brush.Style := bsClear;
    for I := 0 to TS.Count - 1 do
    begin
      Printer.Canvas.TextRect(R, 50, ((Printer.PageHeight - im_id.Picture.Graphic.Height) div 2)+im_id.Picture.Graphic.Height+50+(I*30), TS[i]);
    end;
    {while (S <> '') or (C^=null) do
    begin
      S := '';
      while (C^<>#13) do
      begin
        S := C^+S;
        inc(C);
      end;
      if (C^<>#14) then
      begin
        inc(C);
      end;
      //Printer.Canvas.TextRect(R, 50, ((Printer.PageHeight - im_id.Picture.Graphic.Height) div 2)+im_id.Picture.Graphic.Height+50+I+1, S);
      Memo1.Lines.Add(S);
      i := Printer.Canvas.TextHeight(S)+I;
    end;}
    Printer.EndDoc;
  end;
end;

procedure TfrmShowImage.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    ModalResult := id_cancel;
end;

procedure TfrmShowImage.im_idClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmShowImage.SetARMemo(const Value: string);
begin
  FARMemo := Value;
end;

end.
