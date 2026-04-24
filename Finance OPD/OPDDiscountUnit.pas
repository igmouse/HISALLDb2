unit OPDDiscountUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxCurrencyEdit,
  StdCtrls, Buttons, CommonKHS, ActnList, cxGraphics, cxMaskEdit,
  cxDropDownEdit, Menus, cxLookAndFeelPainters, cxButtons, cxLookAndFeels,
  siComp, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue;

type
  TFrmOPDDiscount = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    ActionList1: TActionList;
    at_ok: TAction;
    cxCurrencyEdit1: TcxCurrencyEdit;
    Label3: TLabel;
    ce_percent: TcxComboBox;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    siLang1: TsiLang;
    procedure ce_percentKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure at_okExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmOPDDiscount: TFrmOPDDiscount;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TFrmOPDDiscount.ce_percentKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //NextKeyEnter(handle, key, shift, at_ok);
  if not (ssShift in Shift) then
    if not (ssAlt in Shift) then
      if not (ssCtrl in Shift) then
        if not (ssLeft in Shift) then
          if not (ssRight in Shift) then
            if not (ssMiddle in Shift) then
              if not (ssDouble in Shift) then
                if key=VK_RETURN then
                begin
                  ModalResult := id_ok;
                end;
end;

procedure TFrmOPDDiscount.at_okExecute(Sender: TObject);
begin
  ModalResult := id_ok;
end;

end.
