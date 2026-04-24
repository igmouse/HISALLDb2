unit frmPasswordUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, cxTextEdit, cxLabel, Menus, StdCtrls,
  cxButtons, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue, DB,
  DBClient, CommonKHS, dxSkinsDefaultPainters;

type
  TfrmPassword = class(TForm)
    e_user: TcxTextEdit;
    e_password: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    bOk: TcxButton;
    bCancel: TcxButton;
    cds_check: TClientDataSet;
    procedure bOkClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPassword: TfrmPassword;

function ExecPassword(Form: TForm; Delegate: TComponent; var RetUser: string): TPasswordResult; overload;
function ExecPassword(Form: string; Delegate: TComponent; var RetUser: string): TPasswordResult; overload;

implementation

uses dmMasterUnit;
{$R *.dfm}

function ExecPassword(Form: string; Delegate: TComponent; var RetUser: string): TPasswordResult;
var
  SC_PGM_FORM_CD,
  SC_PGM_ITEM_CD: string;
begin
  result := pwrNone;
  RetUser := '';
  //SC_PGM_FORM_CD := UpperCase(copy(SC_PGM_FORM_CD, 2, Length(SC_PGM_FORM_CD)));
  SC_PGM_FORM_CD := Form;
  //SC_PGM_FORM_CD := UpperCase(copy(SC_PGM_FORM_CD, 2, Length(SC_PGM_FORM_CD)));
  SC_PGM_ITEM_CD := UpperCase(TcxButton(Delegate).Name);
  frmPassword := TfrmPassword.Create(nil);
  try
    if frmPassword.ShowModal = ID_OK then
    begin
      frmPassword.cds_check.Close;
      frmPassword.cds_check.CommandText :=
        'select SC_PGM_USE from SCM_USER_ACCESS where pb_user=''' +
        frmPassword.e_user.Text + ''' and pb_cmp_cd=''' + user.pb_cmp_cd +
        ''' and upper(SC_PGM_FORM_CD)=''' + SC_PGM_FORM_CD +
        ''' and upper(SC_PGM_ITEM_CD)=''' + SC_PGM_ITEM_CD +
        ''' and SC_PGM_CD=''HISALL''';
      frmPassword.cds_check.Open;
      if frmPassword.cds_check.FieldByName('SC_PGM_USE').AsString = '1' then
      begin
        RetUser := frmPassword.e_user.Text;
        result := pwrOK;
      end
      else
      begin
        result := pwrNotOK;
      end;
      frmPassword.cds_check.Close;
    end;
  finally
    frmPassword.Free;
  end;
end;

function ExecPassword(Form: TForm; Delegate: TComponent; var RetUser: string): TPasswordResult;
var
  SC_PGM_FORM_CD,
  SC_PGM_ITEM_CD: string;
begin
  result := pwrNone;
  RetUser := '';
  //SC_PGM_FORM_CD := UpperCase(copy(SC_PGM_FORM_CD, 2, Length(SC_PGM_FORM_CD)));
  SC_PGM_FORM_CD := Form.ClassName;
  SC_PGM_FORM_CD := UpperCase(copy(SC_PGM_FORM_CD, 2, Length(SC_PGM_FORM_CD)));
  SC_PGM_ITEM_CD := UpperCase(TcxButton(Delegate).Name);
  frmPassword := TfrmPassword.Create(nil);
  try
    if frmPassword.ShowModal = ID_OK then
    begin
      frmPassword.cds_check.Close;
      frmPassword.cds_check.CommandText :=
        'select SC_PGM_USE from SCM_USER_ACCESS where pb_user=''' +
        frmPassword.e_user.Text + ''' and pb_cmp_cd=''' + user.pb_cmp_cd +
        ''' and upper(SC_PGM_FORM_CD)=''' + SC_PGM_FORM_CD +
        ''' and upper(SC_PGM_ITEM_CD)=''' + SC_PGM_ITEM_CD +
        ''' and SC_PGM_CD=''HISALL''';
      frmPassword.cds_check.Open;
      if frmPassword.cds_check.FieldByName('SC_PGM_USE').AsString = '1' then
      begin
        RetUser := frmPassword.e_user.Text;
        result := pwrOK;
      end
      else
      begin
        result := pwrNotOK;
      end;
      frmPassword.cds_check.Close;
    end;
  finally
    frmPassword.Free;
  end;
end;

procedure TfrmPassword.bOkClick(Sender: TObject);
begin
  if trim(e_user.Text) = '' then
  begin
    ShowMessage('กรุณาคีย์ ผู้ใช้.');
    e_user.SetFocus;
    exit;
  end;

  if trim(e_password.Text) = '' then
  begin
    ShowMessage('กรุณาคีย์รหัสผ่าน.');
    e_password.SetFocus;
    exit;
  end;

  cds_check.Close;
  cds_check.CommandText := 'select pb_user from scm_user where pb_user='+
    QtdStr(e_user.Text, ' and pb_user_pwd=')+QtdStr(e_password.Text, '');
  cds_check.Open;
  if cds_check.IsEmpty then
  begin
    ShowMessage('ไม่มี ผู้ใช้งานในระบบ');
    exit;
  end;
  ModalResult := ID_OK;
end;

end.
