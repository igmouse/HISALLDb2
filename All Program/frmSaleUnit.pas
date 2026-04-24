unit frmSaleUnit;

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
  HisComboBox, StdCtrls, Menus, cxButtons, CommonKHS;

type
  TfrmSale = class(TForm)
    Label3: TLabel;
    e_doctor_cd: THisButtonEdit;
    e_doctor_des: TcxTextEdit;
    bOk: TcxButton;
    bCancel: TcxButton;
    procedure bOkClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSale: TfrmSale;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmSale.bOkClick(Sender: TObject);
begin
  if trim(e_doctor_cd.Text)='' then
    if trim(e_doctor_des.Text)='' then
    begin
      ShowMessage('ไม่มีผู้ขายกรุณายืนยันผู้ขาย');
      e_doctor_cd.SetFocus;
      exit;
    end;
  ModalResult := id_ok;
end;

procedure TfrmSale.FormCreate(Sender: TObject);
begin
  e_doctor_cd.HISProperties.CommandDef := 'em_cmp_cd='+user.pb_cmp_cd;
end;

end.
