unit frmWard1Unit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue, Menus,
  StdCtrls, cxButtons, cxTextEdit, cxMaskEdit, cxButtonEdit, HisComboBox,
  cxDropDownEdit, cxCalendar, dxSkinsDefaultPainters;

type
  TfrmWard1 = class(TForm)
    Label31: TLabel;
    e_hospital_cd: THisButtonEdit;
    e_hospital: TcxTextEdit;
    b_ok: TcxButton;
    b_calcel: TcxButton;
    de_date: TcxDateEdit;
    Label1: TLabel;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWard1: TfrmWard1;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmWard1.FormCreate(Sender: TObject);
begin
  e_hospital_cd.Text := '1';
  e_hospital_cd.ExitControl;
  de_date.Date := now;
end;

end.
