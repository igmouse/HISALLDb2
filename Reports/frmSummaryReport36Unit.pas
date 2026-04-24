unit frmSummaryReport36Unit;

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
  cxCalendar, StdCtrls, Menus, cxButtons, cxCheckBox;

type
  TfrmSummaryReport36 = class(TForm)
    de_date: TcxDateEdit;
    de_dateto: TcxDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    cb_checkdischange: TcxCheckBox;
    cxComboBox1: TcxComboBox;
    Label3: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure b_okClick(Sender: TObject);
    procedure cb_checkdischangePropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSummaryReport36: TfrmSummaryReport36;

implementation

{$R *.dfm}

procedure TfrmSummaryReport36.b_okClick(Sender: TObject);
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

procedure TfrmSummaryReport36.cb_checkdischangePropertiesChange(
  Sender: TObject);
begin
  de_date.Enabled := not cb_checkdischange.Checked;
  de_dateto.Enabled := not cb_checkdischange.Checked;
end;

procedure TfrmSummaryReport36.FormCreate(Sender: TObject);
begin
  de_date.Date := now;
  de_dateto.Date := de_date.Date;
end;

end.
