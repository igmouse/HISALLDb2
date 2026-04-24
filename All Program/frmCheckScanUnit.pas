unit frmCheckScanUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxButtonEdit,
  HisComboBox, StdCtrls, dmMasterUnit, ComCtrls, dxCore, cxDateUtils,
  cxDropDownEdit, cxCalendar, Menus, cxButtons;

type
  TfrmCheckScan = class(TForm)
    Label5: TLabel;
    e_emp_cd: THisButtonEdit;
    e_emp_des: TcxTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    de_start_date: TcxDateEdit;
    de_end_date: TcxDateEdit;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure b_okClick(Sender: TObject);
    procedure de_start_datePropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCheckScan: TfrmCheckScan;

implementation

{$R *.dfm}

procedure TfrmCheckScan.b_okClick(Sender: TObject);
begin
  if de_start_date.Text='' then
  begin
    ShowMessage('ไม่มีวันที่เริ่มต้น');
    exit;
  end;

  if de_end_date.Text='' then
  begin
    ShowMessage('ไม่มีวันที่เริ่มสิ้นสุด');
    exit;
  end;
  ModalResult := ID_OK;
end;

procedure TfrmCheckScan.de_start_datePropertiesChange(Sender: TObject);
begin
  de_end_date.Date := de_start_date.Date;
end;

procedure TfrmCheckScan.FormCreate(Sender: TObject);
begin
  de_start_date.Date := now;
  de_end_date.Date := de_start_date.Date;

end;

end.
