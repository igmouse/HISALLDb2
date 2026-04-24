unit frmRegAsgnRigthUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, ComCtrls, dxCore, cxDateUtils, dxSkinsCore, dxSkinBlack,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, StdCtrls, cxButtonEdit, HisComboBox, Menus, cxButtons;

type
  TfrmRegAsgnRigth = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    de_start: TcxDateEdit;
    de_end: TcxDateEdit;
    Label35: TLabel;
    e_card_dep_cd: THisButtonEdit;
    e_dep: TcxTextEdit;
    Label131: TLabel;
    e_right_cd: THisButtonEdit;
    e_right: TcxTextEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRegAsgnRigth: TfrmRegAsgnRigth;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmRegAsgnRigth.FormCreate(Sender: TObject);
var
  Sdate, Edate: TDatetime;
  SSdate, SEdate: string;
begin
  Sdate := Now-1;
  SSdate := FormatDateTime('dd/mm/yyyy 18:00:00',Sdate);
  Edate := Now;
  SEdate := FormatDateTime('dd/mm/yyyy 06:00:00',Edate);

  de_start.Date := StrToDateTime(SSdate);
  de_end.Date := StrToDateTime(SEdate);;
end;

end.
