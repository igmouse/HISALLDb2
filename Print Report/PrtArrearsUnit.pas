unit PrtArrearsUnit;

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
  dxSkinXmas2008Blue, cxButtonEdit, HisComboBox;

type
  TFrmArrears = class(TForm)
    de_date: TcxDateEdit;
    de_todate: TcxDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    siLang1: TsiLang;
    procedure de_dateExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmArrears: TFrmArrears;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TFrmArrears.de_dateExit(Sender: TObject);
begin
  de_todate.Date := de_date.Date;
end;

end.
