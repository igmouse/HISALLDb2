unit UserLoginUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, Menus, cxLookAndFeelPainters, StdCtrls, cxButtons,
  cxMaskEdit, cxDropDownEdit, cxTextEdit, ExtCtrls, cxControls,
  cxContainer, cxEdit, cxLabel, DB, DBClient, CommonKHS, jpeg, cxLookAndFeels,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxPCdxBarPopupMenu, cxPC;

type
  TFrmUserLogin = class(TForm)
    pbm_cmp: TClientDataSet;
    ds_cmp: TDataSource;
    cds_pro: TClientDataSet;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    l_hospital: TLabel;
    l_user: TLabel;
    l_password: TLabel;
    e_user: TcxTextEdit;
    e_password: TcxTextEdit;
    cb_company: TcxComboBox;
    b_ok: TcxButton;
    b_cancel: TcxButton;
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

//function LoginUser(ACaption, Ahospital, Auser, Apwd, Aimg :String): OleVariant;
function LoginUser: OleVariant;

implementation

uses frmBCARUnit;

{$R *.dfm}

function LoginUser: OleVariant;
begin
  try
    FrmUserLogin := TFrmUserLogin.Create(application);    
    with FrmUserLogin do
    begin
      //l_caption.Caption := ACaption;
      l_hospital.Caption := Ahospital;
      l_user.Caption := Auser;
      l_password.Caption := Apwd;
      cb_company.Text := ADefaultHN;
      //if FileExists(Aimg) then
        //img_main.Picture.LoadFromFile(Aimg);

      if FrmUserLogin.ShowModal=id_ok then
      begin
        Result := VarArrayCreate([0, 17], varOleStr);
        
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
          result[13] := V[10];//pbm_cmp.fieldbyname('pb_reg_sts').AsInteger;

        if VarToStr(V[11])='' then
          result[14] := 0
        else
          result[14] := V[11];

          //result[13] := V[10];//pbm_cmp.fieldbyname('pb_finopd_sts').AsInteger;
        if VarToStr(V[12])='' then
          result[15] := 0
        else
          result[15] := V[12];

          //result[14] := V[11];//pbm_cmp.fieldbyname('pb_finipd_sts').AsInteger;
        if VarToStr(V[13])='' then
          result[16] := 0
        else
          result[16] := V[13];

        if VarToStr(V[14])='' then
          result[17] := 0
        else
          result[17] := V[14];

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
  pbm_cmp.CommandText := 'select PB_CMP_CD, PB_CMP_DES from DB2ADMIN.PBM_CMP order by pb_cmp_id';
  //pbm_cmp.Open;
  pbm_cmp.Data := pbm_cmp.DataRequest(pbm_cmp.CommandText);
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
  frmBCAR.Enabled := true;
  L.Free;
end;

procedure TFrmUserLogin.Login;
begin
  try
    V := cds_pro.DataRequest(VarArrayOf(['LOGIN_CREDIT', L[cb_company.ItemIndex], e_user.text, e_password.text]));
    if VarIsNull(V) then
    begin
      MessageDlg('ไม่มีรหัสพนักงาน', mtWarning, [mbOK], 0);
      Exit;
    end;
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
             //B := true;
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
    user.pb_cmp_cd := V[0];
    frmBCAR.UserName := V[7];
    if (V[14]='0') or (V[14]='') then
    begin
      MessageDlg('ผู้ใช้ไม่สามารถเข้าระบบนี้ได้', mtWarning, [mbOK], 0);
      exit;
    end;

    ModalResult := mrOk;
  finally
    //pbm_cmp.Close;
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
    //cb_company.ItemIndex := -1;
    cb_company.SetFocus;
  end
  else
  begin
    //cb_company.ItemIndex := cb_company.Properties.Items.IndexOf(DefaultHN.Hospital);
    e_user.SetFocus;
  end;
end;

procedure TFrmUserLogin.cb_companyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(Handle, Key, Shift);
end;

end.
