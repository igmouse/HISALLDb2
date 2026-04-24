unit frmXRegNewUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, frmRegNewUnit, Menus, cxLookAndFeelPainters, cxLookAndFeels,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, StdCtrls, cxButtons, cxGraphics, cxButtonEdit, HisComboBox,
  cxRadioGroup, siComp, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue;

type
  TfrmRegNew2 = class(TfrmRegNew)
    cb_select: TcxComboBox;
    siLang1: TsiLang;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRegNew2: TfrmRegNew2;

implementation

uses dmMasterUnit;

{$R *.dfm}

end.
