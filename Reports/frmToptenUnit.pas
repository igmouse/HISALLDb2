unit frmToptenUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, StdCtrls, cxRadioGroup, cxGraphics, Menus,
  cxLookAndFeelPainters, cxButtons, cxLookAndFeels, siComp, dxSkinsCore,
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
  TfrmTopten = class(TForm)
    de_date: TcxDateEdit;
    de_todate: TcxDateEdit;
    Label1: TLabel;
    rb_opd: TcxRadioButton;
    rb_ipd: TcxRadioButton;
    Label2: TLabel;
    cb_diag: TcxComboBox;
    Label3: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    siLang1: TsiLang;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTopten: TfrmTopten;

implementation

uses dmMasterUnit;

{$R *.dfm}

end.
