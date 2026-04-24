unit frmRegOPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, StdCtrls, Menus, cxLookAndFeelPainters,
  cxButtons, cxCheckBox, siComp, cxGraphics, cxLookAndFeels, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue, ComCtrls, dxCore,
  cxDateUtils, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint;

type
  TfrmRegOPD = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    de_start: TcxDateEdit;
    de_end: TcxDateEdit;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    cb_time: TcxCheckBox;
    siLang1: TsiLang;
    procedure FormCreate(Sender: TObject);
    procedure cb_timeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRegOPD: TfrmRegOPD;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmRegOPD.FormCreate(Sender: TObject);
begin
  de_start.Date := now;
  de_end.Date := now;
end;

procedure TfrmRegOPD.cb_timeClick(Sender: TObject);
begin
  if cb_time.Checked then
  begin
    de_start.Properties.Kind := ckDateTime;
    de_end.Properties.Kind := ckDateTime;
    //de_start.Properties.SaveTime := true;
    de_start.Properties.ShowTime := true;
    //de_end.Properties.SaveTime := true;
    de_end.Properties.ShowTime := true;

  end
  else
  begin
    de_start.Properties.Kind := ckDate;
    de_end.Properties.Kind := ckDate;
    //de_start.Properties.SaveTime := false;
    de_start.Properties.ShowTime := false;
    //de_end.Properties.SaveTime := false;
    de_end.Properties.ShowTime := false;
  end;
end;

end.
