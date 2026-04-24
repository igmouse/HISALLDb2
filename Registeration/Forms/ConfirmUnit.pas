unit ConfirmUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, cxControls, cxContainer, cxEdit,
  cxTextEdit, StdCtrls, cxButtons, siComp, commonkhs, cxGraphics,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, DB, DBClient;

type
  TConfirmFrm = class(TForm)
    b_ok: TcxButton;
    e_password: TcxTextEdit;
    Label2: TLabel;
    b_cancel: TcxButton;
    l_hn: TLabel;
    siLang1: TsiLang;
    Label1: TLabel;
    e_username: TcxTextEdit;
    cds_update: TClientDataSet;
    procedure b_okClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FErrCount: integer;
    procedure SetErrCount(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ErrCount: integer read FErrCount write SetErrCount;
    function GetAuthendication: word;
  end;

var
  ConfirmFrm: TConfirmFrm;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TConfirmFrm.b_okClick(Sender: TObject);
begin
  if GetAuthendication=0 then
  begin
    ModalResult := id_ok;
  end

  {cds_update.Close;
  cds_update.CommandText := 'select pb_user_pwd from scm_user where ';

  //if select * from scm_user then

  if e_password.Text<>user.pb_user_pwd then
  begin
    MessageDlg('ไม่มีสิทธิในการใช้', mtWarning, [mbOK], 0);
    e_password.SetFocus;
  end;
  if e_password.Text=user.pb_user_pwd then
  begin
    ModalResult := id_ok;
  end;}
end;

procedure TConfirmFrm.FormCreate(Sender: TObject);
begin
  ErrCount := 1;
end;

function TConfirmFrm.GetAuthendication: word;
begin
  if trim(e_username.Text)='' then
  begin
    ShowMessage('จำเป็นต้องใส่ ชื้อผู้ใช้');
    e_username.SetFocus;
    exit;
  end;

  if trim(e_password.Text)='' then
  begin
    ShowMessage('จำเป็นต้องใส่ รหัสผ่าน');
    e_password.SetFocus;
    exit;
  end;
  
  cds_update.Close;
  cds_update.CommandText := 'select pb_user_pwd from scm_user where pb_user='''+trim(e_username.Text)+''' and pb_user_pwd='''+e_password.Text+'''';
  cds_update.Open;

  if not cds_update.IsEmpty then
  begin
    cds_update.Close;
    cds_update.CommandText := 'select pb_reg_sts from scm_user_detail where pb_user='''+trim(e_username.Text)+''' and pb_reg_sts=''1''';
    cds_update.Open;
    //if trim(cds_update.FieldByName('pb_reg_sts').AsString)='1' then
    if not cds_update.IsEmpty then
    begin
      result := 0;
    end
    else
    begin
      ShowMessage('ไม่สามารถเข้าระบบได้');
      result := 1;
    end;
  end
  else
  begin
    ShowMessage('ไม่สามารถเข้าระบบได้');
    result := 1;
  end;
  cds_update.Close;
end;

procedure TConfirmFrm.SetErrCount(const Value: integer);
begin
  FErrCount := Value;
end;

end.
