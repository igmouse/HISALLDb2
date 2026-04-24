unit PrtFinipdCheckSTS;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, Menus, cxLookAndFeelPainters,
  cxButtons, siComp, cxGraphics, cxLookAndFeels, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, cxButtonEdit, HisComboBox, ComCtrls, dxCore, cxDateUtils,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint;

type
  TFrmPrtFinipdCheckSTS = class(TForm)
    de_date: TcxDateEdit;
    de_todate: TcxDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    siLang1: TsiLang;
    Label3: TLabel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    procedure de_dateExit(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPrtFinipdCheckSTS: TFrmPrtFinipdCheckSTS;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TFrmPrtFinipdCheckSTS.CheckBox1Click(Sender: TObject);
begin
  if CheckBox1.Checked then
    CheckBox2.Checked := false
  else
  if not CheckBox1.Checked then
    CheckBox2.Checked := true;
end;

procedure TFrmPrtFinipdCheckSTS.CheckBox2Click(Sender: TObject);
begin
  if CheckBox2.Checked then
    CheckBox1.Checked := false
  else
  if not CheckBox2.Checked then
    CheckBox1.Checked := true;
end;

procedure TFrmPrtFinipdCheckSTS.de_dateExit(Sender: TObject);
begin
//  de_todate.Date := de_date.Date;
end;

procedure TFrmPrtFinipdCheckSTS.FormShow(Sender: TObject);
begin
  CheckBox1.Visible := true;
  CheckBox2.Visible := true;
end;

end.
