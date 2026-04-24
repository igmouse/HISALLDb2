unit LoginUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxLookAndFeelPainters, cxControls, cxContainer, cxEdit,
  cxTextEdit, StdCtrls, cxButtons, DB, ADODB, CommonKHS, DBClient,
  MConnect, SConnect, ExtCtrls, cxMaskEdit, cxDropDownEdit, cxCalendar,
  Menus, cxGraphics, cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint;

type
  TLoginFrm = class(TForm)
    b_ok: TcxButton;
    b_cancel: TcxButton;
    e_username: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    e_password: TcxTextEdit;
    Image1: TImage;
    Label3: TLabel;
    cb_cmp: TcxComboBox;
    procedure b_okClick(Sender: TObject);
    procedure e_usernameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_passwordKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_usernameEnter(Sender: TObject);
    procedure e_usernameExit(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    user_infomation: TUserInfomation;
    PowerUser: integer;
    C: TStringList;
    function Login(User, Password, CMP: string): boolean;
  end;

var
  LoginFrm: TLoginFrm;
  Connection: TSocketConnection;

function ExecLogin(connect: TSocketConnection; var user: TUserInfomation):boolean;

implementation

{$R *.dfm}

function ExecLogin(connect: TSocketConnection; var user: TUserInfomation):boolean;
var
  cds_user: TClientDataSet;
begin
  LoginFrm := TLoginFrm.Create(Application);
  Connection := connect;
  with LoginFrm do
    try
      cds_user := TClientDataSet.Create(LoginFrm);
      cds_user.RemoteServer := Connection;
      cds_user.ProviderName := 'dsp_cmd';
      cds_user.Close;
      cds_user.CommandText := 'select pb_cmp_cd, pb_cmp_des from pbm_cmp order by pb_cmp_cd';
      cds_user.Open;
      C := TStringList.Create;
      cb_cmp.Properties.Items.BeginUpdate;
      C.BeginUpdate;
      try
        while not cds_user.Eof do
        begin
          C.Add(cds_user.Fieldbyname('pb_cmp_cd').AsString);
          cb_cmp.Properties.Items.Add(cds_user.Fieldbyname('pb_cmp_des').AsString);
          cds_user.Next;
        end;
      finally
        C.EndUpdate;
        cb_cmp.Properties.Items.EndUpdate;
        cds_user.Close;
        cds_user.free;
      end;

      if cb_cmp.Properties.Items.Count>=0 then
        cb_cmp.ItemIndex := 0;
      result := false;
      if ShowModal=mrOk then
      begin
        result := true;
        user := user_infomation;
        //MessageDlg('--------', mtInformation, [mbok], 0);
      end;
    finally
      C.Free;
      LoginFrm.Free;
    end;
end;

{ TLoginFrm }


function TLoginFrm.Login(User, Password, CMP: string): boolean;
var
  cds_user: TClientDataSet;
  S: string;
  i: integer;
begin
  PowerUser := 0;
  Result := False;
  cds_user := TClientDataSet.Create(Application);
  try
    cds_user.RemoteServer := Connection;
    cds_user.ProviderName := 'dsp_cmd';
    cds_user.Close;
    {
    cds_user.CommandText := 'select pb_cmp_cd, pb_cmp_des from pbm_cmp order by pb_cmp_cd';
    cds_user.Open;
    C := TStringList.Create;
    cb_cmp.Properties.Items.BeginUpdate;
    C.BeginUpdate;
    try
      while not cds_user.Eof do
      begin
        C.Add(cds_user.Fieldbyname('pb_cmp_cd').AsString);
        cb_cmp.Properties.Items.Add(cds_user.Fieldbyname('pb_cmp_des').AsString);
      end;
    finally
      C.EndUpdate;
      cb_cmp.Properties.Items.EndUpdate;
    end;        }

    //cds_user.Close;
    cds_user.CommandText := 'select ud.*, u.*, e.pb_pfx_des ||'' ''|| e.em_name||'' ''||e.em_sname as name, dep.PB_DEP_CD '+
                            'from scm_user u left join scm_user_detail ud on(u.pb_user=ud.pb_user) left join emm_employee e on(ud.em_cd=e.em_cd) '+
                            'left join PBM_DEPART dep on (ud.DFT_CMP_CD='+QuotedStr(CMP)+' and ud.DFT_DEP_CD=dep.PB_DEP_CD) '+
                            'where u.pb_user='+QtdStr(User, '')+' and u.pb_user_pwd='+QtdStr(Password, '');
    cds_user.Open;

    if cds_user.IsEmpty then
    begin
      MessageDlg('User/Password ไม่ถูกต้อง', mtError, [mbOK], 0);
      exit;
    end;

    with user_infomation do
    begin
      pb_user_cd := PChar(User);
      pb_cmp_cd := PChar(CMP);
      pb_dep_cd := PChar(cds_user.fieldbyname('PB_DEP_CD').AsString);
      pb_user_des := PChar(cds_user.fieldbyname('name').AsString);
      pb_emp_cd := PChar(cds_user.fieldbyname('em_cd').AsString);
      pb_user_pwd := PChar(Password); 
    end;
    
    for i := 0 to scm_count do
    begin
      if trim(cds_user.FieldByName(c_scm_user_sts[i]).AsString)='' then
        user_infomation.scm_acc[i] := 0
      else
        user_infomation.scm_acc[i] := cds_user.FieldByName(c_scm_user_sts[i]).AsInteger;
    end;
    Result := true;
  finally
    cds_user.Close;
    cds_user.free;
  end;
end;

procedure TLoginFrm.b_okClick(Sender: TObject);
var
  CMP: string;
begin
  CMP := C[cb_cmp.ItemIndex];
  if Login(e_username.Text, e_password.Text, CMP) then
  begin
    ModalResult := mrOk;
  end;
end;

procedure TLoginFrm.e_usernameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case key of
    VK_RETURN: sendmessage(handle, WM_NEXTDLGCTL, 0, 0);
  end;
end;

procedure TLoginFrm.e_passwordKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  CMP: string;
begin
  if Key=VK_RETURN then
  begin
    CMP := C[cb_cmp.ItemIndex];
    if Login(e_username.Text, e_password.Text, CMP) then
    begin
      ModalResult := mrOk;
    end;
  end;  
end;

procedure TLoginFrm.e_usernameEnter(Sender: TObject);
begin
  TcxTextEdit(Sender).Style.Color := $00F0C9A6;  
end;

procedure TLoginFrm.e_usernameExit(Sender: TObject);
begin
  TcxTextEdit(Sender).Style.Color := clWindow;//$00F0C9A6
end;

end.
