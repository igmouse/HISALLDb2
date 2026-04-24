unit frmRegIPDICD10Unit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,dmMasterUnit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, StdCtrls, cxMaskEdit,
  cxButtonEdit, HisComboBox, ComCtrls, dxCore, cxDateUtils, cxDropDownEdit,
  cxCalendar, Menus, cxButtons;

type
  TfrmRegIPDICD10 = class(TForm)
    e_right_cd: THisButtonEdit;
    Label131: TLabel;
    e_right: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    de_start: TcxDateEdit;
    de_end: TcxDateEdit;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRegIPDICD10: TfrmRegIPDICD10;

implementation

{$R *.dfm}

procedure TfrmRegIPDICD10.FormCreate(Sender: TObject);
begin
  de_start.Date := now;
  de_end.Date := now;
end;

end.
