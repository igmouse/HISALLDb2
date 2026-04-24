unit UserLoginUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, Menus, cxLookAndFeelPainters, StdCtrls, cxButtons,
  cxMaskEdit, cxDropDownEdit, cxTextEdit, ExtCtrls, cxControls,
  cxContainer, cxEdit, cxLabel, DB, DBClient, CommonKHS, {MSI_Common,
  MSI_Machine, }cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkSide, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinsForm, dxSkinDarkRoom,
  dxSkinFoggy, dxSkinSeven, dxSkinSharp, jpeg, cxImage, GIFImg, EnJpgGr;

type
  TFrmUserLogin = class(TForm)
    pbm_cmp: TClientDataSet;
    dpbm_cmp: TDataSource;
    cds_procedure: TClientDataSet;
    l_hospital: TcxLabel;
    l_user: TcxLabel;
    l_password: TcxLabel;
    l_caption: TcxLabel;
    e_user: TcxTextEdit;
    e_password: TcxTextEdit;
    cb_company: TcxComboBox;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    cb_depart: TcxComboBox;
    l_depart: TLabel;
    img_main: TcxImage;
    procedure FormCreate(Sender: TObject);
    procedure b_okClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure e_passwordKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure cb_companyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    Count: integer;
    L: TStringList;
    us: TUserInfomation;
    V: OleVariant;
    procedure Login;
  end;

var
  FrmUserLogin: TFrmUserLogin;

function LoginUser(ACaption, Ahospital, Auser, Apwd, Aimg, xuser, xpassword :String; xdef_user:integer; out ExitX: boolean): OleVariant;

implementation

uses frmBCARu;

{$R *.dfm}

function LoginUser(ACaption, Ahospital, Auser, Apwd, Aimg, xuser, xpassword :String; xdef_user:integer; out ExitX: boolean): OleVariant;
begin
  try
    FrmUserLogin := TFrmUserLogin.Create(application);
    ExitX := false;
    with FrmUserLogin do
    begin
      l_caption.Caption := ACaption;
      l_hospital.Caption := Ahospital;
      l_user.Caption := Auser;
      l_password.Caption := Apwd;
      if xdef_user=1 then
      begin
        e_user.Text := xuser;
        e_password.Text := xpassword; 
      end;

      if FileExists(path+Aimg) then
        img_main.Picture.LoadFromFile(Aimg);

      if FrmUserLogin.ShowModal=id_ok then
      begin
        {Result := VarArrayCreate([0, 16], varOleStr);

        result[0] := V[0];//pbm_cmp.fieldbyname('pb_cmp_cd').AsString;
        result[1] := cb_company.Text;
        result[2] := V[9]; //pbm_cmp.fieldbyname('PB_CMP_DES_ENG').AsString;

        result[3] := e_user.Text;
        result[4] := e_password.Text;
        result[5] := V[7];//pbm_cmp.fieldbyname('USER_DES').AsString;
        result[6] := V[8];//pbm_cmp.fieldbyname('USER_DES_E').AsString;

        result[7] := V[1];//pbm_cmp.fieldbyname('EM_CD').AsString;
        result[8] := V[2];//pbm_cmp.fieldbyname('Em_cmp_cd').AsString;

        result[9] := V[3]; //pbm_cmp.fieldbyname('dft_cmp_cd').AsString;
        result[10] := V[4];//pbm_cmp.fieldbyname('dft_dep_cd').AsString;
        result[11] := V[5];

        result[12] := V[6];//pbm_cmp.fieldbyname('pb_user_type').AsString;

        if VarToStr(V[10])='' then
          result[13] := 0
        else
          result[13] := V[10];}
      end
      else
      begin
        ExitX := true;
      end;
    end;
  finally
    FrmUserLogin.free;
  end;
end;

procedure TFrmUserLogin.FormCreate(Sender: TObject);
begin
  Count := 0;
  L := TStringList.Create;
  pbm_cmp.Close;
  pbm_cmp.CommandText := 'select PB_CMP_CD, PB_CMP_DES from PBM_CMP order by pb_cmp_id';
  pbm_cmp.Open;
  cb_company.Properties.BeginUpdate;
  cb_company.Properties.Items.Clear;
  if pbm_cmp.RecordCount>0 then
  begin
    while not pbm_cmp.Eof do
    begin
      cb_company.Properties.Items.Add(pbm_cmp.FieldByName('PB_CMP_DES').AsString);
      L.Add(pbm_cmp.FieldByName('PB_CMP_CD').AsString);
      pbm_cmp.Next;
    end;
    cb_company.Properties.EndUpdate;
    pbm_cmp.Close;
    if DefaultHN.Hospital='' then
    begin
      cb_company.ItemIndex := -1;
      //cb_company.SetFocus;
      cb_company.ItemIndex := 0;
    end
    else
    begin
      cb_company.ItemIndex := cb_company.Properties.Items.IndexOf(DefaultHN.Hospital);
      //e_user.SetFocus;
    end;
  end;
end;

procedure TFrmUserLogin.b_okClick(Sender: TObject);
begin
  Login;
end;

procedure TFrmUserLogin.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  L.Free;
end;

procedure TFrmUserLogin.Login;
var
  p: TParam;
begin
  try
    //cds_pro.ProviderName := 'dsp_procedure';
    {V := cds_pro.DataRequest(VarArrayOf(['LOGIN_KNT', L[cb_company.ItemIndex], e_user.text, e_password.text]));
    if V[0]='' then
    begin
      case Count of
        2: begin
             MessageDlg('ผู้ใช้/รหัสผ่าน ไม่ถูกต้อง', mtWarning, [mbOK], 0);
             Inc(Count);
             Exit;
           end;
        3: begin
             MessageDlg('กรุณาเข้ามาใหม่', mtError, [mbOK], 0);
             ModalResult := mrCancel;
           end;
        else
        begin
          MessageDlg('ผู้ใช้/รหัสผ่าน ไม่ถูกต้อง', mtWarning, [mbOK], 0);
          Inc(Count);
        end;
      end;
      Exit;
    end;}
    cds_procedure.ProviderName := 'dsp_procedure';
    cds_procedure.CommandText := 'LOGIN_BC';
    cds_procedure.Params.Clear;
    p := cds_procedure.Params.CreateParam(ftString, 'CMP_CD', ptInput);
    p.AsString := L[cb_company.ItemIndex];
    p := cds_procedure.Params.CreateParam(ftString, 'USER_NAME', ptInput);
    p.AsString := e_user.text;
    p := cds_procedure.Params.CreateParam(ftString, 'USER_PASSWD', ptInput);
    p.AsString := e_password.text;
    p := cds_procedure.Params.CreateParam(ftString, 'EM_CD', ptOutput);
    p.AsString := '';
    p := cds_procedure.Params.CreateParam(ftString, 'EM_CMP_CD', ptOutput);
    p.AsString := '';
    p := cds_procedure.Params.CreateParam(ftString, 'DFT_CMP_CD', ptOutput);
    p.AsString := '';
    p := cds_procedure.Params.CreateParam(ftString, 'DFT_DEP_CD', ptOutput);
    p.AsString := '';
    p := cds_procedure.Params.CreateParam(ftString, 'DFT_DEP_DES', ptOutput);
    p.AsString := '';
    p := cds_procedure.Params.CreateParam(ftString, 'PB_USER_TYPE', ptOutput);
    p.AsString := '';
    p := cds_procedure.Params.CreateParam(ftString, 'USER_DES', ptOutput);
    p.AsString := '';
    p := cds_procedure.Params.CreateParam(ftString, 'USER_DES_E', ptOutput);
    p.AsString := '';
    p := cds_procedure.Params.CreateParam(ftString, 'PB_CMP_DES', ptOutput);
    p.AsString := '';
    p := cds_procedure.Params.CreateParam(ftString, 'PB_CMP_DES_ENG', ptOutput);
    p.AsString := '';
    p := cds_procedure.Params.CreateParam(ftString, 'PB_BC', ptOutput);
    p.AsString := '';
    cds_procedure.Execute;
    if cds_procedure.Params.ParamByName('PB_BC').AsString='' then
    begin
      case Count of
        2: begin
             MessageDlg('ผู้ใช้/รหัสผ่าน ไม่ถูกต้อง', mtWarning, [mbOK], 0);
             Inc(Count);
             Exit;
           end;
        3: begin
             MessageDlg('กรุณาเข้ามาใหม่', mtError, [mbOK], 0);
             ModalResult := mrCancel;
           end;
        else
        begin
          MessageDlg('ผู้ใช้/รหัสผ่าน ไม่ถูกต้อง', mtWarning, [mbOK], 0);
          Inc(Count);
        end;
      end;
      Exit;
    end;
    user.pb_cmp_cd := L[cb_company.ItemIndex];
    user.pb_cmp_des := cds_procedure.Params.ParamByName('EM_CMP_CD').AsString;
    user.pb_emp_cd := cds_procedure.Params.ParamByName('EM_CMP_CD').AsString;
    user.dft_cmp_cd := cds_procedure.Params.ParamByName('DFT_CMP_CD').AsString;
    user.dft_dep_cd := cds_procedure.Params.ParamByName('DFT_DEP_CD').AsString;
    user.user_type := cds_procedure.Params.ParamByName('PB_USER_TYPE').AsString;
    user.pb_user_des := cds_procedure.Params.ParamByName('USER_DES').AsString;
    user.pb_user_des_e := cds_procedure.Params.ParamByName('USER_DES_E').AsString;
    user.pb_cmp_des := cds_procedure.Params.ParamByName('PB_CMP_DES').AsString;
    user.pb_cmp_des_e := cds_procedure.Params.ParamByName('PB_CMP_DES_ENG').AsString;
    ModalResult := mrOk;
  finally

  end;
end;

procedure TFrmUserLogin.e_passwordKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=vk_return then
    Login;
end;

procedure TFrmUserLogin.FormShow(Sender: TObject);
begin
  if DefaultHN.Hospital='' then
  begin
    cb_company.SetFocus;
  end
  else
  begin
    e_user.SetFocus;
  end;
end;

procedure TFrmUserLogin.cb_companyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(Handle, Key, Shift);
end;

end.
