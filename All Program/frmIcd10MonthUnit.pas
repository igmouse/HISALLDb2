unit frmIcd10MonthUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGroupBox, cxRadioGroup, cxTextEdit,
  cxMaskEdit, cxSpinEdit, cxLabel, cxDropDownEdit, Menus, StdCtrls, cxButtons,
  dmMasterUnit, cxButtonEdit, HisComboBox;

type
  TfrmIcd10Month = class(TForm)
    rg_month: TcxRadioGroup;
    se_year: TcxSpinEdit;
    cxLabel1: TcxLabel;
    cb_diag: TcxComboBox;
    cxLabel2: TcxLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    rbOPD: TcxRadioButton;
    rbIPD: TcxRadioButton;
    Label31: TLabel;
    e_hospital_cd: THisButtonEdit;
    e_hospital: TcxTextEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmIcd10Month: TfrmIcd10Month;

implementation

{$R *.dfm}

end.
