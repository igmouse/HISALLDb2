unit PrtCardDepositUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxRadioGroup, cxControls, cxContainer, cxEdit,
  cxTextEdit, Menus, cxLookAndFeelPainters, cxButtons, cxGraphics,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue;

type
  TfrmCardDeposit = class(TForm)
    e_an: TcxTextEdit;
    rb_select_all: TcxRadioButton;
    rb_select_an: TcxRadioButton;
    Label1: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCardDeposit: TfrmCardDeposit;

implementation

{$R *.dfm}

end.
