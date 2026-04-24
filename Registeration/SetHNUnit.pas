unit SetHNUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls,
  cxLookAndFeelPainters, cxButtons, CommonKHS, CommonRegUnit, cxMaskEdit, DB,
  DBClient, Menus, siComp, cxGraphics, cxLookAndFeels, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue;

type
  TSetHNFrm = class(TForm)
    Label2: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    cds_chack: TClientDataSet;
    me_localhn: TcxTextEdit;
    siLang1: TsiLang;
    procedure b_okClick(Sender: TObject);
    procedure me_hnKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure me_localhnKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    FCDS: TClientDataSet;
  public
    { Public declarations }
    function SeenLocalHN: boolean;
  end;

function SetHNExec: TGeneralHN;

implementation

{$R *.dfm}

uses dmMasterUnit;

function SetHNExec: TGeneralHN;
var
  SetHNFrm: TSetHNFrm;
begin
  SetHNFrm := TSetHNFrm.Create(application);
  with SetHNFrm do
  try
    Result.HN := '';
    Result.LocalHN := '';
    if SetHNFrm.ShowModal=id_ok then
    begin
      Result.LocalHN := me_localhn.text;
    end;
  finally
    SetHNFrm.Free;
  end;
end;

{ TSetHNFrm }

function TSetHNFrm.SeenLocalHN: boolean;
begin
  cds_chack.CommandText := 'select op_hn from opm_pt_local where op_hn_local='+
    QtdStr(me_localhn.Text, ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');
  cds_chack.Data := cds_chack.DataRequest(cds_chack.CommandText);
  result := cds_chack.IsEmpty;
  cds_chack.Close;
end;

procedure TSetHNFrm.b_okClick(Sender: TObject);
begin
  if not SeenLocalHN then
  begin
    ShowMessage('Local HN «éÓ¡Ñ¹');
    me_localhn.SetFocus;
    exit;
  end;
  ModalResult := id_ok;
end;

procedure TSetHNFrm.me_hnKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       sendmessage(handle, WM_NEXTDLGCTL, 0, 0);
                     end;
        end;
end;

procedure TSetHNFrm.me_localhnKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       if (trim(me_localhn.Text)<>'') then
                         b_okClick(nil);
                     end;
        end;
end;

end.
