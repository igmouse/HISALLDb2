unit frmDrugExceptUnit;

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
  cxCalendar, cxLabel, Menus, StdCtrls, cxButtons;

type
  TfrmDrugExcept = class(TForm)
    de_start_date: TcxDateEdit;
    Label3: TLabel;
    de_end_date: TcxDateEdit;
    Label4: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    procedure b_okClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDrugExcept: TfrmDrugExcept;

implementation

{$R *.dfm}

procedure TfrmDrugExcept.b_okClick(Sender: TObject);
begin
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
