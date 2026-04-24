unit ShowCashUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CashUnit, ExtCtrls, RzLabel, RzDBLbl, RzBorder, siComp,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxCurrencyEdit, Menus,
  cxLookAndFeelPainters, cxButtons, AppEvnts, cxGraphics, cxLookAndFeels,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint;

type
  TShowCashFrm = class(TForm)
    led_play1: TRzLEDDisplay;
    led_play4: TRzLEDDisplay;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    siLang1: TsiLang;
    led_play3: TRzLEDDisplay;
    Label4: TLabel;
    ce_paid: TcxCurrencyEdit;
    Label5: TLabel;
    Timer1: TTimer;
    RzLEDDisplay1: TRzLEDDisplay;
    RzLEDDisplay2: TRzLEDDisplay;
    Label6: TLabel;
    RzLEDDisplay3: TRzLEDDisplay;
    Label7: TLabel;
    l_name: TLabel;
    led_play5: TRzLEDDisplay;
    Label8: TLabel;
    procedure ScrollBar1Change(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ce_paidKeyPress(Sender: TObject; var Key: Char);
    procedure ce_paidPropertiesEditValueChanged(Sender: TObject);
    procedure ce_paidPropertiesChange(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure ce_paidKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    //Cash: TCashFra;
    total, credit, deposit: currency;
  end;
  

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TShowCashFrm.ScrollBar1Change(Sender: TObject);
begin
  //Self.AlphaBlendValue := ScrollBar1.Position;
end;

procedure TShowCashFrm.FormActivate(Sender: TObject);
begin
  //Cash.ce_paid.SetFocus;
  
end;

procedure TShowCashFrm.ce_paidKeyPress(Sender: TObject; var Key: Char);
begin
  {if trim(ce_paid.Text)='' then
    exit;
  led_play2.Caption := FormatCurr('#,##0.00', StrToCurr(ce_paid.Text));}
end;

procedure TShowCashFrm.ce_paidPropertiesEditValueChanged(Sender: TObject);
begin
  //if trim(ce_paid.Text)='' then
  //  exit;

  //led_play2.Caption := FormatCurr('#,##0.00', StrToCurr(ce_paid.Text));

  //led_play4.Caption := FormatCurr('#,##0.00', ce_paid.Value-total-credit);
end;

procedure TShowCashFrm.ce_paidPropertiesChange(Sender: TObject);
begin
  //led_play4.Caption := FormatCurr('#,##0.00', ce_paid.Value-total-credit);
end;

procedure TShowCashFrm.Timer1Timer(Sender: TObject);
begin
  if trim(ce_paid.Text)='' then
    exit;

  RzLEDDisplay1.Caption := FormatCurr('#,##0.00', StrToFloat(ce_paid.Text));  

  if credit>StrToFloat(ce_paid.Text) then
  begin
    led_play4.SegonColor := clRed;
    led_play4.SegOffColor := $00000053;
    if (StrToFloat(ce_paid.Text)-credit)>0 then
      led_play4.Caption := FormatCurr('#,##0.00', StrToFloat(ce_paid.Text)-credit)
    else
      led_play4.Caption := '0.00';
  end
  else
  begin
    led_play4.SegonColor := clLime;
    led_play4.SegOffColor := $00003300;
    if (StrToFloat(ce_paid.Text)-credit)>0 then
      led_play4.Caption := FormatCurr('#,##0.00', StrToFloat(ce_paid.Text)-credit)
    else
      led_play4.Caption := '0.00';
  end;  
end;

procedure TShowCashFrm.ce_paidKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_RETURN: begin
                 if led_play4.SegonColor <> clLime then
                 begin
                   MessageDlg('ÂÍ´à§Ô¹äÁè¾Í', mtWarning, [mbOK], 0);
                   exit;
                 end;
                 ModalResult := id_ok;
               end;
    VK_ESCAPE: begin
                 ModalResult := id_cancel;
               end;           
  end;
end;

end.
