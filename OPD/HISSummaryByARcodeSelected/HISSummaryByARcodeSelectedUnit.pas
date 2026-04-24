unit HISSummaryByARcodeSelectedUnit;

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
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxButtonEdit, HisComboBox,
  StdCtrls, cxDropDownEdit, cxCalendar, Menus, cxButtons, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver;

type
  TfrmHISSummaryByARcodeSelected = class(TForm)
    Label3: TLabel;
    cb_ar: THisButtonEdit;
    e_ar: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    de_date: TcxDateEdit;
    de_todate: TcxDateEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure b_okClick(Sender: TObject);
    procedure de_datePropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHISSummaryByARcodeSelected: TfrmHISSummaryByARcodeSelected;

implementation

uses dmMasterUnit, frmShowDetailUnit, dmPrintUnit, MainUnit;

{$R *.dfm}

procedure TfrmHISSummaryByARcodeSelected.b_okClick(Sender: TObject);
begin
  if trim(de_date.Text) = '' then
  begin
    exit;
  end;
  if trim(de_todate.Text) = '' then
  begin
    exit;
  end;
  ModalResult := ID_OK;
end;

procedure TfrmHISSummaryByARcodeSelected.de_datePropertiesChange(
  Sender: TObject);
begin
  de_todate.Date := de_date.Date;
end;

procedure TfrmHISSummaryByARcodeSelected.FormCreate(Sender: TObject);
begin
  de_date.Date := dm_master.GetDateTime;
  de_todate.Date := de_date.Date;
end;

end.
