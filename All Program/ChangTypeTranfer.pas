unit ChangTypeTranfer;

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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGroupBox, cxRadioGroup, cxTextEdit,
  cxMaskEdit, cxButtonEdit, HisComboBox, siComp, Menus, StdCtrls, cxButtons,
  ExtCtrls;

type
  TFrmChangTypeTranfer = class(TForm)
    Panel1: TPanel;
    cxRadioGroup1: TcxRadioGroup;
    e_ar_cd: THisButtonEdit;
    e_ar_des: TcxTextEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    siLang1: TsiLang;
    procedure cxRadioGroup1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure e_ar_cdExit(Sender: TObject);
    procedure b_okClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmChangTypeTranfer: TFrmChangTypeTranfer;

implementation

uses dmMasterUnit, OldPTReferUnit;

{$R *.dfm}

procedure TFrmChangTypeTranfer.b_okClick(Sender: TObject);
var
  i: integer;
begin
  if (cxRadioGroup1.ItemIndex = 2) then
  begin
    if (e_ar_cd.Text = '') then
    begin
      ShowMessage('กรุณาระบุบริษัท');
      exit;
    end
    else
    begin
      sAr := Trim(e_ar_cd.Text);
      sRight := 'ปก';
      AddRightAuto := True;
      NoRight := 'false';
      RightNotUse := 'false';
    end;
  end
  else
  begin
    AddRightAuto := False;
    if cxRadioGroup1.ItemIndex = 0 then
      NoRight := 'true'
    else
      NoRight := 'false';

    if cxRadioGroup1.ItemIndex = 1 then
      RightNotUse := 'true'
    else
      RightNotUse := 'false';
  end;

  close;
end;

procedure TFrmChangTypeTranfer.cxRadioGroup1Click(Sender: TObject);
begin
  e_ar_cd.Visible := cxRadioGroup1.ItemIndex = 2;
  e_ar_des.Visible := cxRadioGroup1.ItemIndex = 2;
  Self.Width := 233;

  if cxRadioGroup1.ItemIndex = 2 then
  begin
    Self.Width := 600;
    e_ar_cd.Text := '';
    e_ar_des.Text := '';
    e_ar_cd.SetFocus;
  end;
end;

procedure TFrmChangTypeTranfer.e_ar_cdExit(Sender: TObject);
begin
  if e_ar_cd.Text = '' then
   e_ar_des.Text := '';
end;

procedure TFrmChangTypeTranfer.FormShow(Sender: TObject);
begin
  cxRadioGroup1.ItemIndex := 0;
end;

end.
