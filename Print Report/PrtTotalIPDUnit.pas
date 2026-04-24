unit PrtTotalIPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxButtonEdit, HisComboBox,
  cxRadioGroup, cxCurrencyEdit, cxCheckBox, Menus, cxLookAndFeelPainters,
  cxButtons, ExtCtrls, cxLookAndFeels, commonkhs, siComp, cxGraphics,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, ComCtrls, dxCore, cxDateUtils;

type
  TfrmPrtTotal = class(TForm)
    e_hn: TcxTextEdit;
    Label1: TLabel;
    cxTextEdit1: TcxTextEdit;
    e_an: TLabel;
    e_ptname: TcxTextEdit;
    Label2: TLabel;
    Label3: TLabel;
    de_start: TcxDateEdit;
    Label4: TLabel;
    de_end: TcxDateEdit;
    Label5: TLabel;
    e_ar_cd: TcxTextEdit;
    e_thai: TcxRadioButton;
    cxRadioButton1: TcxRadioButton;
    e_discount: TcxCurrencyEdit;
    Label6: TLabel;
    Label7: TLabel;
    cb_printpreview: TcxCheckBox;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    Bevel1: TBevel;
    be_ar: THisButtonEdit;
    siLang1: TsiLang;
    cb_simb: TcxCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrtTotal: TfrmPrtTotal;

implementation

uses dmMasterUnit, MainUnit, dmPrintUnit, FinIPDUnit, RegDailyUnit,
  DailyIPDUnit;

{$R *.dfm}

end.
