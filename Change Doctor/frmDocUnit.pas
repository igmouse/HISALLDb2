unit frmDocUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxTextEdit, cxControls, cxContainer, cxEdit, cxMaskEdit,
  cxButtonEdit, HisComboBox, StdCtrls, Menus, cxLookAndFeelPainters,
  cxButtons, cxLookAndFeels, siComp, cxGraphics, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue;

type
  TfrmDoc = class(TForm)
    e_change_doc_des: TcxTextEdit;
    Label2: TLabel;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    e_doctor_cd: THisButtonEdit;
    siLang1: TsiLang;
    procedure e_doctor_cdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    dr_cd: string;
    dr_cmp_cd: string;
  end;

var
  frmDoc: TfrmDoc;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmDoc.e_doctor_cdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key=vk_return then
  begin
    ModalResult := id_ok;
  end;
end;

end.
