unit frmFinanceReport33;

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
  dxSkinWhiteprint, dxSkinXmas2008Blue, Menus, cxCheckBox, StdCtrls, cxButtons,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar;

type
  TFrmFinanceReport331 = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    de_date: TcxDateEdit;
    de_dateto: TcxDateEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    cb_checkdischange: TcxCheckBox;
    procedure b_okClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFinanceReport331: TFrmFinanceReport331;

implementation

{$R *.dfm}

procedure TFrmFinanceReport331.b_okClick(Sender: TObject);
begin
  if (trim(de_date.Text)='') then
  begin
    ShowMessage('ต้องใส่ค่าก่อน');
    de_date.SetFocus;
    exit;
  end;
  if (trim(de_dateto.Text)='') then
  begin
    ShowMessage('ต้องใส่ค่าก่อน');
    de_dateto.SetFocus;
    exit;
  end;
  ModalResult := id_ok;
end;

procedure TFrmFinanceReport331.FormCreate(Sender: TObject);
begin
  de_date.Date := now;
  de_dateto.Date := de_date.Date;
end;

end.
