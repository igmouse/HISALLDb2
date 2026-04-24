unit frmDoctorExceptUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, StdCtrls,
  cxButtons, dmMasterUnit, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxButtonEdit, HisComboBox, ComCtrls, dxCore, cxDateUtils,
  cxDropDownEdit, cxCalendar;

type
  TfrmDoctorExcept = class(TForm)
    b_ok: TcxButton;
    b_cancel: TcxButton;
    Label3: TLabel;
    e_doctor_cd: THisButtonEdit;
    e_doctor_des: TcxTextEdit;
    Label1: TLabel;
    Label4: TLabel;
    de_start_date: TcxDateEdit;
    de_end_date: TcxDateEdit;
    procedure b_okClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDoctorExcept: TfrmDoctorExcept;

implementation

{$R *.dfm}

procedure TfrmDoctorExcept.b_okClick(Sender: TObject);
begin
  if trim(e_doctor_cd.Text)='' then
  begin
    ShowMessage('ไม่มีรหัสแพทย์');
    e_doctor_cd.SetFocus;
    exit;
  end;

  if trim(de_start_date.Text)='' then
  begin
    ShowMessage('ไม่มีวันที่เริ่มต้น');
    de_start_date.SetFocus;
    exit;
  end;

  if trim(de_end_date.Text)='' then
  begin
    ShowMessage('ไม่มีวันที่เริ่มสิ้นสุด');
    de_end_date.SetFocus;
    exit;
  end;

  ModalResult := id_ok;
end;

end.
