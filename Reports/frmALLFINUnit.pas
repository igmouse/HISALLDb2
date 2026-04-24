unit frmALLFINUnit;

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
  cxTextEdit, cxMaskEdit, cxButtonEdit, HisComboBox, StdCtrls, cxDropDownEdit,
  cxCalendar, Menus, cxButtons, dxSkinsDefaultPainters;

type
  TfrmALLFIN = class(TForm)
    Label31: TLabel;
    e_hospital_cd: THisButtonEdit;
    e_hospital: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    de_date: TcxDateEdit;
    de_todate: TcxDateEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    cbOPDIPD: TcxComboBox;
    procedure b_okClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure de_datePropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmALLFIN: TfrmALLFIN;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmALLFIN.b_okClick(Sender: TObject);
begin
  if trim(e_hospital_cd.Text)='' then
  begin
    ShowMessage('กรุณาเลือกบริษัท.');
    e_hospital_cd.SetFocus;
    exit;
  end;
  if trim(de_date.Text)='' then
  begin
    ShowMessage('กรุณาเลือกวันที่.');
    de_date.SetFocus;
    exit;
  end;

  if trim(de_todate.Text)='' then
  begin
    ShowMessage('กรุณาเลือกวันที่.');
    de_todate.SetFocus;
    exit;
  end;
  ModalResult := ID_OK;
end;

procedure TfrmALLFIN.de_datePropertiesChange(Sender: TObject);
begin
  de_todate.Date := de_date.Date;
end;

procedure TfrmALLFIN.FormCreate(Sender: TObject);
begin
  de_date.Date := dm_master.GetDateTime;
  de_todate.Date := de_date.Date;
end;

end.
