unit frmRegNewUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, cxLookAndFeels, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, cxButtons, cxCheckBox, cxButtonEdit, HisComboBox, cxGraphics,
  cxRadioGroup, siComp, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, ComCtrls, dxCore, cxDateUtils;

type
  TfrmRegNew = class(TForm)
    b_ok: TcxButton;
    de_start: TcxDateEdit;
    de_end: TcxDateEdit;
    b_cancel: TcxButton;
    Label1: TLabel;
    Label2: TLabel;
    e_right: TcxComboBox;
    Label4: TLabel;
    rb_new: TcxRadioButton;
    rb_old: TcxRadioButton;
    lMessage: TLabel;
    Label35: TLabel;
    e_card_dep_cd: THisButtonEdit;
    e_dep: TcxTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure de_startPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRegNew: TfrmRegNew;

implementation


{$R *.dfm}

procedure TfrmRegNew.de_startPropertiesChange(Sender: TObject);
begin
  de_end.Date := de_start.Date;
end;

procedure TfrmRegNew.FormCreate(Sender: TObject);
begin
  de_start.Date := now;
  de_end.Date := now;
end;

end.
