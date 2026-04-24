unit frmWardUnit;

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
  dxSkinStardust, dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue,
  cxTextEdit, cxMaskEdit, cxButtonEdit, HisComboBox, StdCtrls, Menus, cxButtons,
  cxDropDownEdit, cxCalendar, cxLabel, dxSkinsDefaultPainters;

type
  TfrmWard = class(TForm)
    Label31: TLabel;
    e_hospital_cd: THisButtonEdit;
    e_hospital: TcxTextEdit;
    b_ok: TcxButton;
    b_calcel: TcxButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWard: TfrmWard;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmWard.FormCreate(Sender: TObject);
begin
  e_hospital_cd.Text := '1';
  e_hospital_cd.ExitControl;
end;

end.
