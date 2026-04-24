unit ConfigEXClientUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Menus, cxLookAndFeelPainters, StdCtrls,
  cxButtons, AdvGlowButton, AdvOfficeSelectors, cxPC, ExtCtrls, IniFiles,
  DB, DBClient, MConnect, SConnect, cxSpinEdit, cxCurrencyEdit,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCheckBox;

type
  TFrmConfigEXClient = class(TForm)
    pc_config: TcxPageControl;
    tb_tab1: TcxTabSheet;
    tb_tab2: TcxTabSheet;
    cb_client: TcxComboBox;
    Label1: TLabel;
    Label2: TLabel;
    e_ip_server1: TcxTextEdit;
    Label3: TLabel;
    e_port1: TcxTextEdit;
    Label4: TLabel;
    e_database: TcxTextEdit;
    Label5: TLabel;
    e_user: TcxTextEdit;
    Label6: TLabel;
    e_password: TcxTextEdit;
    Label7: TLabel;
    e_lable_depart: TcxTextEdit;
    Label8: TLabel;
    e_defhospital: TcxTextEdit;
    Label9: TLabel;
    e_lable_user: TcxTextEdit;
    e_lable_password: TcxTextEdit;
    Label10: TLabel;
    e_image: TcxTextEdit;
    Label11: TLabel;
    Label12: TLabel;
    e_REPORTS_PATH: TcxTextEdit;
    Label13: TLabel;
    e_TimerInterval: TcxTextEdit;
    Label14: TLabel;
    Panel1: TPanel;
    b_load: TcxButton;
    b_save: TcxButton;
    Label16: TLabel;
    e_PRT_REG: TcxTextEdit;
    e_PRT_OPD_FN_RECEIVE: TcxTextEdit;
    Label17: TLabel;
    e_PRT_OPD_FN_EXPENSES: TcxTextEdit;
    Label18: TLabel;
    e_PRT_OPD_FN_EXTRA: TcxTextEdit;
    Label19: TLabel;
    e_PRT_OPD_FN_INVT: TcxTextEdit;
    Label20: TLabel;
    e_PRT_IPD_FN_RECEIVE: TcxTextEdit;
    Label21: TLabel;
    e_PRT_IPD_FN_EXPENSES: TcxTextEdit;
    Label22: TLabel;
    e_PRT_IPD_FN_EXTRA: TcxTextEdit;
    Label23: TLabel;
    e_PRT_IPD_FN_INVT: TcxTextEdit;
    Label24: TLabel;
    OpenDialog1: TOpenDialog;
    sc_server: TSocketConnection;
    cb_broker: TcxComboBox;
    b_loading: TcxButton;
    Label15: TLabel;
    Label25: TLabel;
    e_prt_reg_card: TcxTextEdit;
    e_nurse_cd: TcxTextEdit;
    Label26: TLabel;
    Label27: TLabel;
    e_hos_cd: TcxTextEdit;
    ce_nurse: TcxCurrencyEdit;
    ce_hos: TcxCurrencyEdit;
    Label29: TLabel;
    Label30: TLabel;
    e_ip_server2: TcxTextEdit;
    e_port2: TcxTextEdit;
    Label31: TLabel;
    Label32: TLabel;
    e_ip_server3: TcxTextEdit;
    e_port3: TcxTextEdit;
    Label33: TLabel;
    Label34: TLabel;
    e_ip_server4: TcxTextEdit;
    e_port4: TcxTextEdit;
    cbENABLE_LOADBALANCE: TcxCheckBox;
    Label35: TLabel;
    Label36: TLabel;
    e_ip_server5: TcxTextEdit;
    e_port5: TcxTextEdit;
    Label37: TLabel;
    Label38: TLabel;
    e_ip_server6: TcxTextEdit;
    e_port6: TcxTextEdit;
    Label39: TLabel;
    Label40: TLabel;
    e_ip_server7: TcxTextEdit;
    e_port7: TcxTextEdit;
    Label41: TLabel;
    Label42: TLabel;
    e_ip_server8: TcxTextEdit;
    e_port8: TcxTextEdit;
    Label43: TLabel;
    Label44: TLabel;
    e_ip_server9: TcxTextEdit;
    e_port9: TcxTextEdit;
    Label45: TLabel;
    Label46: TLabel;
    e_ip_server10: TcxTextEdit;
    e_port10: TcxTextEdit;
    cbKShop: TcxCheckBox;
    cbDefaultFinance: TcxCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure b_loadClick(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure b_loadingClick(Sender: TObject);
    procedure cb_clientPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    F: TIniFile;
    MAIN_HISALL: string;
    procedure LoadData(filename: string);
    procedure Loading;
    procedure Saving;
  end;

var
  FrmConfigEXClient: TFrmConfigEXClient;

implementation

{$R *.dfm}

procedure TFrmConfigEXClient.FormCreate(Sender: TObject);
begin
  OpenDialog1.InitialDir := ExtractFilePath(Application.ExeName);
  OpenDialog1.FileName := 'KHSConfig.ini';

  if FileExists(OpenDialog1.InitialDir+'\KHSConfig.ini') then
  begin
    Self.Caption := 'Config Extreme Client - '+OpenDialog1.FileName;
    LoadData(OpenDialog1.InitialDir+'\KHSConfig.ini');
    Loading;
  end;
  
end;

procedure TFrmConfigEXClient.b_loadClick(Sender: TObject);
begin
  if OpenDialog1.Execute then
  begin
    if F<>nil then
      FreeAndNil(F);
    F := TIniFile.Create(OpenDialog1.FileName);
    Self.Caption := 'Config Extreme Client - '+OpenDialog1.FileName;
    LoadData(OpenDialog1.FileName);
    //Loading;
  end;
end;

procedure TFrmConfigEXClient.LoadData(filename: string);
begin
  if F<>nil then
    FreeAndNil(F);
  F := TIniFile.Create(filename);  
  F.ReadSections(cb_client.Properties.Items);
  MAIN_HISALL := F.ReadString('SERVER', 'MAIN_HISALL', '');
  cb_client.ItemIndex := cb_client.Properties.Items.IndexOf(MAIN_HISALL);
  Loading;
  {if cb_client.ItemIndex then
  begin
     F.ReadString('SERVER', 'MAIN_HISALL', '');

  end;

  cb_client.ItemIndex}
end;

procedure TFrmConfigEXClient.Loading;
var
  B: string;
begin
  e_ip_server1.Text := F.ReadString(cb_client.Text, 'Server', '');
  e_port1.Text := F.ReadString(cb_client.Text, 'Port', '');
  B := F.ReadString('SERVER', 'ENABLE_LOADBALANCE', 'FALSE');
  e_ip_server2.Text := F.ReadString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER2', '');
  e_port2.Text := F.ReadString('LOADBALANCE_PORT', 'LOADBALANCE_PORT2', '');
  e_ip_server3.Text := F.ReadString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER3', '');
  e_port3.Text := F.ReadString('LOADBALANCE_PORT', 'LOADBALANCE_PORT3', '');
  e_ip_server4.Text := F.ReadString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER4', '');
  e_port4.Text := F.ReadString('LOADBALANCE_PORT', 'LOADBALANCE_PORT4', '');

  e_ip_server5.Text := F.ReadString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER5', '');
  e_port5.Text := F.ReadString('LOADBALANCE_PORT', 'LOADBALANCE_PORT5', '');
  e_ip_server6.Text := F.ReadString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER6', '');
  e_port6.Text := F.ReadString('LOADBALANCE_PORT', 'LOADBALANCE_PORT6', '');
  e_ip_server7.Text := F.ReadString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER7', '');
  e_port7.Text := F.ReadString('LOADBALANCE_PORT', 'LOADBALANCE_PORT7', '');

  e_ip_server8.Text := F.ReadString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER8', '');
  e_port8.Text := F.ReadString('LOADBALANCE_PORT', 'LOADBALANCE_PORT8', '');
  e_ip_server9.Text := F.ReadString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER9', '');
  e_port9.Text := F.ReadString('LOADBALANCE_PORT', 'LOADBALANCE_PORT9', '');
  e_ip_server10.Text := F.ReadString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER10', '');
  e_port10.Text := F.ReadString('LOADBALANCE_PORT', 'LOADBALANCE_PORT10', '');

  if UpperCase(B)='TRUE' then
  begin
    cbENABLE_LOADBALANCE.Checked := true;
  end
  else
  begin
    cbENABLE_LOADBALANCE.Checked := false;
  end;

  cb_broker.Text := F.ReadString(cb_client.Text, 'ServerName', '');
  e_database.Text := F.ReadString(cb_client.Text, 'Driver', '');
  e_user.Text := F.ReadString('PARAMS', 'User Name', '');
  e_password.Text := F.ReadString('PARAMS', 'Password', '');
  e_lable_depart.Text := F.ReadString(cb_client.Text, 'lable_depart', '');
  e_defhospital.Text := F.ReadString(cb_client.Text, 'DefHospital', '');
  e_lable_user.Text := F.ReadString(cb_client.Text, 'lable_user', '');
  e_lable_password.Text := F.ReadString(cb_client.Text, 'lable_password', '');
  e_image.Text := F.ReadString(cb_client.Text, 'image', '');
  e_TimerInterval.Text := F.ReadString(cb_client.Text, 'TimerInterval', '');
  e_REPORTS_PATH.Text := F.ReadString(cb_client.Text, 'REPORTS_PATH', '');

  e_PRT_REG.Text := F.ReadString('DEFAULT_PRT', 'PRT_REG', '');
  e_prt_reg_card.Text := F.ReadString('DEFAULT_PRT', 'PRT_REG_CARD', '');
  e_PRT_OPD_FN_RECEIVE.Text := F.ReadString('DEFAULT_PRT', 'PRT_OPD_FN_RECEIVE', '');
  e_PRT_OPD_FN_EXPENSES.Text := F.ReadString('DEFAULT_PRT', 'PRT_OPD_FN_EXPENSES', '');
  e_PRT_OPD_FN_EXTRA.Text := F.ReadString('DEFAULT_PRT', 'PRT_OPD_FN_EXTRA', '');
  e_PRT_OPD_FN_INVT.Text := F.ReadString('DEFAULT_PRT', 'PRT_OPD_FN_INVT', '');
  e_PRT_IPD_FN_RECEIVE.Text := F.ReadString('DEFAULT_PRT', 'PRT_IPD_FN_RECEIVE', '');
  e_PRT_IPD_FN_EXPENSES.Text := F.ReadString('DEFAULT_PRT', 'PRT_IPD_FN_EXPENSES', '');
  e_PRT_IPD_FN_EXTRA.Text := F.ReadString('DEFAULT_PRT', 'PRT_IPD_FN_EXTRA', '');
  e_PRT_IPD_FN_INVT.Text := F.ReadString('DEFAULT_PRT', 'PRT_IPD_FN_INVT', '');

  cbKShop.Checked := F.ReadString('DEFAULT_PRT', 'PRT_SHOP', '')='Y';
  cbDefaultFinance.Checked := F.ReadString('DEFAULT_HN', 'DefaultFinance', '')='Y';

  e_nurse_cd.Text := F.ReadString('DEFAULT_NURSE', 'Nurse_cd', '');
  e_hos_cd.Text := F.ReadString('DEFAULT_NURSE', 'Hospital_cd', '');
  ce_nurse.Value := F.ReadInteger('DEFAULT_NURSE', 'Nurse_Price', 0);
  ce_hos.Value := F.ReadInteger('DEFAULT_NURSE', 'hospital_Price', 0);


  //e_port.Text := F.ReadString(cb_client.Text, 'Port', '');
  //e_port.Text := F.ReadString(cb_client.Text, 'Port', '');
end;

procedure TFrmConfigEXClient.Saving;
begin
  //e_ip_server.Text := F.ReadString(cb_client.Text, 'Server', '');
  F.WriteString(cb_client.Text, 'Server', e_ip_server1.Text);
  F.WriteString(cb_client.Text, 'Port', e_port1.Text);

  if cbENABLE_LOADBALANCE.Checked then
  begin
    F.WriteString('SERVER', 'ENABLE_LOADBALANCE', 'TRUE');
  end
  else
  begin
    F.WriteString('SERVER', 'ENABLE_LOADBALANCE', 'FALSE');
  end;

  F.WriteString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER1', e_ip_server1.Text);
  F.WriteString('LOADBALANCE_PORT', 'LOADBALANCE_PORT1', e_port1.Text);

  F.WriteString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER2', e_ip_server2.Text);
  F.WriteString('LOADBALANCE_PORT', 'LOADBALANCE_PORT2', e_port2.Text);

  F.WriteString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER3', e_ip_server3.Text);
  F.WriteString('LOADBALANCE_PORT', 'LOADBALANCE_PORT3', e_port3.Text);

  F.WriteString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER4', e_ip_server4.Text);
  F.WriteString('LOADBALANCE_PORT', 'LOADBALANCE_PORT4', e_port4.Text);

  F.WriteString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER5', e_ip_server5.Text);
  F.WriteString('LOADBALANCE_PORT', 'LOADBALANCE_PORT5', e_port5.Text);

  F.WriteString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER6', e_ip_server6.Text);
  F.WriteString('LOADBALANCE_PORT', 'LOADBALANCE_PORT6', e_port6.Text);

  F.WriteString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER7', e_ip_server7.Text);
  F.WriteString('LOADBALANCE_PORT', 'LOADBALANCE_PORT7', e_port7.Text);

  F.WriteString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER8', e_ip_server8.Text);
  F.WriteString('LOADBALANCE_PORT', 'LOADBALANCE_PORT8', e_port8.Text);

  F.WriteString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER9', e_ip_server9.Text);
  F.WriteString('LOADBALANCE_PORT', 'LOADBALANCE_PORT9', e_port9.Text);

  F.WriteString('LOADBALANCE_SERVER', 'LOADBALANCE_SERVER10', e_ip_server10.Text);
  F.WriteString('LOADBALANCE_PORT', 'LOADBALANCE_PORT10', e_port10.Text);

  F.WriteString(cb_client.Text, 'ServerName', cb_broker.Text);
  F.WriteString(cb_client.Text, 'ServerName', cb_broker.Text);
  F.WriteString(cb_client.Text, 'Driver', e_database.Text);
  F.WriteString('PARAMS', 'User Name', e_user.Text);
  F.WriteString('PARAMS', 'Password', e_password.Text);
  F.WriteString(cb_client.Text, 'lable_depart', e_lable_depart.Text);
  F.WriteString(cb_client.Text, 'DefHospital', e_defhospital.Text);
  F.WriteString(cb_client.Text, 'lable_user', e_lable_user.Text);
  F.WriteString(cb_client.Text, 'lable_password', e_lable_password.Text);
  F.WriteString(cb_client.Text, 'image', e_image.Text);
  F.WriteString(cb_client.Text, 'TimerInterval', e_TimerInterval.Text);
  F.WriteString(cb_client.Text, 'REPORTS_PATH', e_REPORTS_PATH.Text);

  F.WriteString('DEFAULT_PRT', 'PRT_REG_CARD', e_prt_reg_card.Text);
  F.WriteString('DEFAULT_PRT', 'PRT_REG', e_PRT_REG.Text);
  F.WriteString('DEFAULT_PRT', 'PRT_OPD_FN_RECEIVE', e_PRT_OPD_FN_RECEIVE.Text);
  F.WriteString('DEFAULT_PRT', 'PRT_OPD_FN_EXPENSES', e_PRT_OPD_FN_EXPENSES.Text);
  F.WriteString('DEFAULT_PRT', 'PRT_OPD_FN_EXTRA', e_PRT_OPD_FN_EXTRA.Text);
  F.WriteString('DEFAULT_PRT', 'PRT_OPD_FN_INVT', e_PRT_OPD_FN_INVT.Text);
  F.WriteString('DEFAULT_PRT', 'PRT_IPD_FN_RECEIVE', e_PRT_IPD_FN_RECEIVE.Text);
  F.WriteString('DEFAULT_PRT', 'PRT_IPD_FN_EXPENSES', e_PRT_IPD_FN_EXPENSES.Text);
  F.WriteString('DEFAULT_PRT', 'PRT_IPD_FN_EXTRA', e_PRT_IPD_FN_EXTRA.Text);
  F.WriteString('DEFAULT_PRT', 'PRT_IPD_FN_INVT', e_PRT_IPD_FN_INVT.Text);

  if cbKShop.Checked then  
    F.WriteString('DEFAULT_PRT', 'PRT_SHOP', 'Y')
  else
    F.WriteString('DEFAULT_PRT', 'PRT_SHOP', '');

  if cbDefaultFinance.Checked then
    F.WriteString('DEFAULT_HN', 'DefaultFinance', 'Y')
  else
    F.WriteString('DEFAULT_HN', 'DefaultFinance', '');

  //e_nurse_cd.Text := F.ReadString('DEFAULT_NURSE', 'Nurse_cd', '');
  //e_hos_cd.Text := F.ReadString('DEFAULT_NURSE', 'Hospital_cd', '');
  //se_nurse.Value := F.ReadInteger('DEFAULT_NURSE', 'Nurse_Price', 0);
  //se_hos.Value := F.ReadInteger('DEFAULT_NURSE', 'hospital_Price', 0);

  F.WriteString('DEFAULT_NURSE', 'Nurse_cd', e_nurse_cd.Text);
  F.WriteString('DEFAULT_NURSE', 'Hospital_cd', e_hos_cd.Text);
  F.WriteString('DEFAULT_NURSE', 'Nurse_Price', IntToStr(ce_nurse.EditValue));
  F.WriteString('DEFAULT_NURSE', 'hospital_Price', IntToStr(ce_hos.EditValue){ce_hos.text});

  //e_port.Text := F.ReadString(cb_client.Text, 'Port', '');
  {e_broker.Text := F.ReadString(cb_client.Text, 'ServerName', '');
  e_database.Text := F.ReadString(cb_client.Text, 'Driver', '');
  e_user.Text := F.ReadString('PARAMS', 'User Name', '');
  e_password.Text := F.ReadString('PARAMS', 'Password', '');
  e_lable_depart.Text := F.ReadString(cb_client.Text, 'lable_depart', '');
  e_defhospital.Text := F.ReadString(cb_client.Text, 'DefHospital', '');
  e_lable_user.Text := F.ReadString(cb_client.Text, 'lable_user', '');
  e_lable_password.Text := F.ReadString(cb_client.Text, 'lable_password', '');
  e_image.Text := F.ReadString(cb_client.Text, 'image', '');
  e_TimerInterval.Text := F.ReadString(cb_client.Text, 'TimerInterval', '');
  e_REPORTS_PATH.Text := F.ReadString(cb_client.Text, 'REPORTS_PATH', '');}
end;

procedure TFrmConfigEXClient.b_saveClick(Sender: TObject);
begin
  Saving;
end;

procedure TFrmConfigEXClient.b_loadingClick(Sender: TObject);
var
  V: OleVariant;
  i: integer;
begin
  sc_server.Close;
  sc_server.Host := e_ip_server1.Text;
  sc_server.Port := StrToInt(e_port1.text);
  V := sc_server.GetServerList;
  cb_broker.Clear;
  cb_broker.Properties.Items.BeginUpdate;
  for i := VarArrayLowBound(V, 1) to VarArrayHighBound(V, 1) do
  begin
    cb_broker.Properties.Items.Add(V[i]);
  end;
  cb_broker.Properties.Items.EndUpdate;
end;

procedure TFrmConfigEXClient.cb_clientPropertiesChange(Sender: TObject);
begin
  Loading;
end;

end.
