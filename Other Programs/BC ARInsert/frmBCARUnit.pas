unit frmBCARUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxControls, cxGraphics, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, StdCtrls, cxCalendar, Menus,
  cxLookAndFeelPainters, cxButtons, cxLookAndFeels, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, DB, cxDBData, dxStatusBar, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, DBClient, MConnect, SConnect, CommonKHS,
  MSI_Common, MSI_Network, IniFiles, cxCheckBox, cxCurrencyEdit, Grids,
  DBGrids, ExtCtrls, ppEndUsr, ppComm, ppRelatv, ppDB, ppDBPipe, ppDBBDE,
  ppProd, ppClass, ppReport, ppParameter, ppModule, raCodMod, ppCtrls,
  ppBands, ppPrnabl, ppVar, ppCache, CommonDll, cxRadioGroup,
  ppStrtch, ppSubRpt, ppBarCod, ppRTTI, raIDE, ppTypes, cxDBLookupComboBox,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxStatusBarPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  ComCtrls, dxCore, cxDateUtils, cxNavigator, ppDesignLayer, KHSSocketConnection,
  cxButtonEdit, HisComboBox, HisResultUnit, Generics.Collections;

type
  TfrmBCAR = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cb_select_show: TcxComboBox;
    Label1: TLabel;
    de_start: TcxDateEdit;
    Label2: TLabel;
    de_end: TcxDateEdit;
    Label3: TLabel;
    b_search: TcxButton;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxStatusBar1: TdxStatusBar;
    cds_credit: TClientDataSet;
    ds_credit: TDataSource;
    sc_connect: TSocketConnection;
    b_logon: TcxButton;
    b_logout: TcxButton;
    Network: TMiTeC_Network;
    cds_update: TClientDataSet;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    Label5: TLabel;
    b_checkall: TcxButton;
    b_clr_all: TcxButton;
    b_save: TcxButton;
    Timer1: TTimer;
    b_report: TcxButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column8: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column9: TcxGridDBColumn;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cds_h1: TClientDataSet;
    cds_d1: TClientDataSet;
    pl_h1: TppDBPipeline;
    pl_h1ppField1: TppField;
    pl_h1ppField2: TppField;
    pl_h1ppField3: TppField;
    pl_h1ppField4: TppField;
    pl_h1ppField5: TppField;
    pl_h1ppField6: TppField;
    pl_h1ppField7: TppField;
    pl_h1ppField8: TppField;
    pl_h1ppField9: TppField;
    pl_h1ppField10: TppField;
    pl_h1ppField11: TppField;
    pl_h1ppField12: TppField;
    pl_h1ppField13: TppField;
    pl_h1ppField14: TppField;
    pl_h1ppField15: TppField;
    pl_h1ppField16: TppField;
    pl_h1ppField17: TppField;
    pl_h1ppField18: TppField;
    pl_h1ppField19: TppField;
    pl_h1ppField20: TppField;
    pl_h1ppField21: TppField;
    pl_h1ppField22: TppField;
    pl_h1ppField23: TppField;
    pl_h1ppField24: TppField;
    pl_h1ppField25: TppField;
    pl_h1ppField26: TppField;
    pl_h1ppField27: TppField;
    pl_h1ppField28: TppField;
    pl_h1ppField29: TppField;
    pl_h1ppField30: TppField;
    pl_h1ppField31: TppField;
    pl_h1ppField32: TppField;
    pl_h1ppField33: TppField;
    pl_h1ppField34: TppField;
    pl_h1ppField35: TppField;
    pl_h1ppField36: TppField;
    pl_h1ppField37: TppField;
    pl_h1ppField38: TppField;
    pl_h1ppField39: TppField;
    pl_h1ppField40: TppField;
    pl_h1ppField41: TppField;
    pl_h1ppField42: TppField;
    pl_h1ppField43: TppField;
    pl_h1ppField44: TppField;
    pl_h1ppField45: TppField;
    pl_h1ppField46: TppField;
    pl_h1ppField47: TppField;
    pl_h1ppField48: TppField;
    pl_h1ppField49: TppField;
    pl_h1ppField50: TppField;
    pl_h1ppField51: TppField;
    pl_h1ppField52: TppField;
    pl_h1ppField53: TppField;
    pl_h1ppField54: TppField;
    pl_h1ppField55: TppField;
    pl_h1ppField56: TppField;
    pl_h1ppField57: TppField;
    pl_h1ppField58: TppField;
    pl_h1ppField59: TppField;
    pl_h1ppField60: TppField;
    pl_h1ppField61: TppField;
    pl_h1ppField62: TppField;
    pl_h1ppField63: TppField;
    pl_h1ppField64: TppField;
    ds_h1: TDataSource;
    ds_d1: TDataSource;
    pl_d1: TppDBPipeline;
    rp: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppSystemVariable1: TppSystemVariable;
    ppLabel1: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppDBText8: TppDBText;
    ppDetailBand2: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText3: TppDBText;
    ppLabel10: TppLabel;
    ppFooterBand2: TppFooterBand;
    ppLabel2: TppLabel;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppLabel11: TppLabel;
    raCodeModule1: TraCodeModule;
    ppParameterList1: TppParameterList;
    ppDesigner1: TppDesigner;
    cds_bank: TClientDataSet;
    cds_branch: TClientDataSet;
    cds_accounttype: TClientDataSet;
    cds_genno: TClientDataSet;
    b_exit: TcxButton;
    ds_bank: TDataSource;
    ds_branch: TDataSource;
    ds_accounttype: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    e_doc_no: TcxTextEdit;
    cb_doc_no: TcxCheckBox;
    sc_connect_target: TKHSSocketConnection;
    cds_updatetarget: TClientDataSet;
    cb_type: TcxComboBox;
    Label4: TLabel;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cds_detail: TClientDataSet;
    cds_BCARTRANSFORM: TClientDataSet;
    DataSource1: TDataSource;
    cds_checkdata: TClientDataSet;
    cxGrid1Level2: TcxGridLevel;
    cxGrid1DBTableView2: TcxGridDBTableView;
    cxGrid1DBTableView2Column1: TcxGridDBColumn;
    cxGrid1DBTableView2Column2: TcxGridDBColumn;
    cxGrid1DBTableView2Column3: TcxGridDBColumn;
    cxGrid1DBTableView2Column4: TcxGridDBColumn;
    cds_credit1: TClientDataSet;
    cxGrid1DBTableView1Column10: TcxGridDBColumn;
    cds_bc: TClientDataSet;
    cxGrid1DBTableView1Column11: TcxGridDBColumn;
    cxGrid1DBTableView1Column12: TcxGridDBColumn;
    cds_bookcode: TClientDataSet;
    ds_bookcode: TDataSource;
    cxGrid1DBTableView1Column13: TcxGridDBColumn;
    cds_ar: TClientDataSet;
    ds_ar: TDataSource;
    Label6: TLabel;
    cb_check: TcxComboBox;
    ds_sale: TDataSource;
    cds_sale: TClientDataSet;
    b_ar_convert: TcxButton;
    cds_copy_ar: TClientDataSet;
    ds_copy_ar: TDataSource;
    e_hospital_cd: THisButtonEdit;
    e_hospital: TcxTextEdit;
    Label31: TLabel;
    cds_company: TClientDataSet;
    ds_company: TDataSource;
    cds_connection: TClientDataSet;
    cxLookAndFeelController2: TcxLookAndFeelController;
    cds_datatimeserver: TClientDataSet;
    cxGrid1DBTableView1Column14: TcxGridDBColumn;
    cds_temp: TClientDataSet;
    Label7: TLabel;
    e_ar_cd: THisButtonEdit;
    e_ar_des: TcxTextEdit;
    cds_ar1: TClientDataSet;
    ds_ar1: TDataSource;
    e_hn_local: TcxTextEdit;
    Label8: TLabel;
    e_an: TcxTextEdit;
    Label9: TLabel;
    b_clear: TcxButton;
    cxGrid1DBTableView1Column15: TcxGridDBColumn;
    procedure b_logonClick(Sender: TObject);
    procedure b_logoutClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);

    procedure b_checkallClick(Sender: TObject);
    procedure b_clr_allClick(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure b_searchClick(Sender: TObject);
    procedure b_reportClick(Sender: TObject);
    procedure b_exitClick(Sender: TObject);
    procedure cxGrid1DBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure cb_doc_noPropertiesChange(Sender: TObject);
    procedure de_startPropertiesChange(Sender: TObject);
    procedure b_ar_convertClick(Sender: TObject);
    procedure cb_typePropertiesChange(Sender: TObject);
    procedure e_hospital_cdPropertiesChange(Sender: TObject);
    procedure b_clearClick(Sender: TObject);
  private
    { Private declarations }

    FBankList: TStringList;
    FCompanyCode: string;
    FSeverName: string;
    FDatabaseName: string;
    FUserName: string;
    FPassword: string;
    FDatabaseUserName: string;
    FDepartmentCode: string;
    procedure SetCompanyCode(const Value: string);
    procedure SetDatabaseName(const Value: string);
    procedure SetPassword(const Value: string);
    procedure SetSeverName(const Value: string);
    procedure SetUserName(const Value: string);
    procedure SetDatabaseUserName(const Value: string);
    procedure SetDepartmentCode(const Value: string);
  public
    { Public declarations }
    //K001, K002, K003, K004, K005, K006, K007, K008: integer;
    UpdateHISStatus: Boolean;
    PP: OleVariant;
    SQL: String;
    function Login: string;
    function NestPrintServer(MICS: TMISC; PRT: TPRT; Nest: boolean=True; Design: boolean=false; ShowPrint: boolean=false): boolean;
    procedure Search;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property SeverName: string read FSeverName write SetSeverName;
    property DatabaseName: string read FDatabaseName write SetDatabaseName;
    property DatabaseUserName: string read FDatabaseUserName write SetDatabaseUserName;
    property UserName: string read FUserName write SetUserName;
    property Password: string read FPassword write SetPassword;
    function GetDateTime: TDateTime;
    property DepartmentCode: string read FDepartmentCode write SetDepartmentCode;
  published


  end;

var
  frmBCAR: TfrmBCAR;

implementation

uses UserLoginUnit, frmReportUnit, ARUnit, frmARChangeUnit;

{$R *.dfm}

{ TfrmCreditCard }

function TfrmBCAR.Login: string;
var
  Exit_Program: boolean;
begin
  Enabled := false;
  PP := LoginUser;

  if VarIsEmpty(PP) then
  begin
    Exit_Program := true;
    Exit;
  end;
  //EnableControl(cxTabSheet2, 1);
  //EnableControl(cxTabSheet4, 1);
  ///DisableControl(cxTabSheet2, 2);
  User.pb_cmp_cd := VarToStr(PP[0]);
  User.pb_cmp_des := VarToStr(PP[1]);
  User.pb_cmp_des_e := VarToStr(PP[2]);

  User.pb_user_cd := VarToStr(PP[3]);
  User.pb_user_pwd := VarToStr(PP[4]);
  User.pb_user_des := VarToStr(PP[5]);
  User.pb_user_des_e := VarToStr(PP[6]);

  User.pb_emp_cd := VarToStr(PP[7]);
  User.pb_emp_cmp_cd := VarToStr(PP[8]);

  User.dft_cmp_cd := VarToStr(PP[9]);
  User.dft_dep_cd := VarToStr(PP[10]);
  User.pb_dep_cd := User.dft_dep_cd;
  User.pb_dep_des := VarToStr(PP[11]);

  User.user_type := VarToStr(PP[12]);

  user.scm_acc[0] := PP[13];
  user.scm_acc[1] := PP[14];
  user.scm_acc[2] := PP[15];
  user.scm_acc[3] := PP[16];
  user.scm_acc[4] := PP[17];

  e_hospital_cd.Enabled := true;
  {begin
    b_logon.Enabled := false;
    Exit_Program := false;
    {cds_connecttype.CommandText := 'select b.pb_host, b.pb_port, b.pb_odbc, b.PB_PRC_CONNECT, b.pb_username, b.pb_password '+
                                   'from '+
                                   'scm_user_detail a '+
                                   'left join PBM_LINKBC b on(b.PB_LINKBC_CD=a.pb_LINKBC_CD) '+
                                   'where a.PB_CMP_CD='+QtdStr(VarToStr(PP[0]), ' and a.PB_USER=')+QtdStr(VarToStr(PP[3]), '');

    cds_connecttype.Open;}
    //sc_connect.Host := cds_connecttype.FieldByName('pb_host').AsString;
    //sc_connect.ServerName := cds_connecttype.FieldByName('PB_PRC_CONNECT').AsString;
    //sc_connect.Port := cds_connecttype.FieldByName('pb_port').AsInteger;
    //sc_connect.Close;
  {  try
      //sc_connect.Open;
    except
      MessageDlg('ไม่สามารถติดตอกับฐานข้อมูล BC ได้ กรุณาติดต่อผู้ดูแลระบบ', mtError, [mbOK], 0);
      sc_connect.Free;
      F.Free;
      Exit_Program := true;
    end;

    if Exit_Program then
      exit;

    sc_connect.AppServer.Login(VarArrayOf([
      cds_connecttype.FieldByName('pb_odbc').AsString,
      cds_connecttype.FieldByName('pb_username').AsString,
      cds_connecttype.FieldByName('pb_password').AsString]));
    Network.RefreshData;  
    sc_connect.AppServer.UserLogin(VarArrayOf([PP[11], PP[5], Network.TCPIP.HostName+' [ '+Network.TCPIP.Adapter[0].IPAddress.CommaText+' ]']));
    sc_fin.AppServer.UserLogin(VarArrayOf([PP[11], PP[5], Network.TCPIP.HostName+' [ '+Network.TCPIP.Adapter[0].IPAddress.CommaText+' ]']));
    Caption := 'Finance to AR - '+PP[1];
    cds_connecttype.Close;
    Enabled := true;      }
  //end;
end;

procedure TfrmBCAR.b_logonClick(Sender: TObject);
begin
  Login;
  if User.pb_cmp_cd<>'' then
  begin
    //EnableControl(cxTabSheet1, 1);
    b_logon.Enabled := false;
    b_ar_convert.Enabled := false;
    //cbb_bankPropertiesChange(nil);
  end;
end;

procedure TfrmBCAR.b_logoutClick(Sender: TObject);
begin
  //sc_connect.Close;
  DisableControl(cxTabSheet1, 1);
  b_logon.Enabled := true;
end;

procedure TfrmBCAR.FormCreate(Sender: TObject);
var
  F: TIniFile;
  S: string;
begin
  Path := ExtractFilePath(ParamStr(0));
  if not FileExists(Path+'KHSConfig.ini') then
  begin
    MessageDlg('ไม่สามารถ Load Config ได้', mtError, [mbYes], 0);
    close;
  end;
  F := TIniFile.Create(Path+'KHSConfig.ini');
  try
    sc_connect.Host := F.ReadString('REG', 'Server', '127.0.0.1');
    sc_connect.Port := F.ReadInteger('REG', 'Port', 5555);
    sc_connect.ServerName := F.ReadString('REG', 'ServerName', 'AppFinanceXCBDEServII7.Data');
    sc_connect_target.Host := F.ReadString('TARGET', 'Server', '127.0.0.1');
    sc_connect_target.Port := F.ReadInteger('TARGET', 'Port', 5555);
    sc_connect_target.ServerName := F.ReadString('TARGET', 'ServerName', 'AppCreditXCBDEServ7.Data');
    Ahospital := F.ReadString('REG', 'lable_hospital', '');
    Auser := F.ReadString('REG', 'lable_user', '');
    Apwd := F.ReadString('REG', 'lable_password', '');
    dxStatusBar1.Panels[0].Text := 'HIS '+sc_connect.ServerName+' : '+sc_connect.Host+' : '+inttoStr(sc_connect.Port);
    dxStatusBar1.Panels[1].Text := 'BC '+sc_connect_target.ServerName+' : '+sc_connect_target.Host+' : '+inttoStr(sc_connect_target.Port);
    UpdateHISStatus := F.ReadBool('HIS', 'UpdateHISStatus', false);
    sc_connect.Open;
    cb_check.ItemIndex := 0;
    //cds_temp.CommandText := 'select * from '
    //sc_connect_target.Login;
  finally
  
    F.Free;
  end;

  {s := 'select b.* from sysobjects a '+
       'left join syscolumns b on(a.id=b.id) '+
       'where a.name = ''BCAROtherDebt'' ';
  cds_update1.CommandText := s;
  cds_update1.Open;}
  {cds_update1.Filter := 'name=''OP_HN''';
  cds_update1.Filtered := true;
  if cds_update1.IsEmpty then
  begin
    cds_update2.CommandText := 'alter table BCAROtherDebt add OP_HN varchar(20) default ''''; ';
    cds_update2.Execute;
  end;

  cds_update1.Filter := 'name=''PTNAME''';
  if cds_update1.IsEmpty then
  begin
    cds_update2.CommandText := 'alter table BCAROtherDebt add PTNAME varchar(150) default ''''; ';
    cds_update2.Execute;
  end;

  cds_update1.Filter := 'name=''FN_PAY_CD''';
  if cds_update1.IsEmpty then
  begin
    cds_update2.CommandText := 'alter table BCAROtherDebt add FN_PAY_CD varchar(20) default ''''; ';
    cds_update2.Execute;
  end;

  cds_update1.Filter := 'name=''fn_doc_no''';
  if cds_update1.IsEmpty then
  begin
    cds_update2.CommandText := 'alter table BCAROtherDebt add fn_doc_no varchar(20) default ''''; ';
    cds_update2.Execute;
  end;

  cds_update1.Filter := 'name=''fn_doc_type''';
  if cds_update1.IsEmpty then
  begin
    cds_update2.CommandText := 'alter table BCAROtherDebt add fn_doc_type varchar(20) default ''''; ';
    cds_update2.Execute;
  end;

  cds_update1.Filter := 'name=''IO_STS''';
  if cds_update1.IsEmpty then
  begin
    cds_update2.CommandText := 'alter table BCAROtherDebt add IO_STS varchar(20) default ''''; ';
    cds_update2.Execute;
  end;

  cds_update1.Filter := 'name=''IP_AN''';
  if cds_update1.IsEmpty then
  begin
    cds_update2.CommandText := 'alter table BCAROtherDebt add IP_AN varchar(20) default ''''; ';
    cds_update2.Execute;
  end; }
  //cds_update1.Close;

  cds_bookcode.CommandText := 'select * from FNM_BC_CODE order by ID';
  cds_bookcode.Open;

  cds_ar.CommandText := 'select * from bcar order by code';
  cds_ar.Open;

  cds_copy_ar.CloneCursor(cds_ar, true);
  cds_ar1.CloneCursor(cds_ar, true);

  cds_sale.CommandText := 'select * from FNM_SALE_CODE order by ID';
  cds_sale.Open;

  cds_company.CommandText := 'select pb_cmp_cd, pb_cmp_des from PBM_CMP order by pb_cmp_id';
  cds_company.Open;
  {FBankList := TStringList.Create;
  cds_update.CommandText := 'select FN_BANK_CD, FN_BANK_DES from FNM_BANK order by  FN_BANK_CD';
  cds_update.Data := cds_update.DataRequest(cds_update.CommandText);
  while not cds_update.Eof do
  begin
    FBankList.Add(cds_update.FieldByName('FN_BANK_CD').AsString);
    //cb_bank.Properties.Items.Add(cds_update.FieldByName('FN_BANK_DES').AsString);
    cds_update.Next;
  end;
  cds_bank.CommandText := 'select * from BCBANK order by name';
  cds_bank.Data := cds_bank.DataRequest(cds_bank.CommandText);

  cds_branch.CommandText := 'select * from BCBANKBRANCH order by name';
  cds_branch.Data := cds_branch.DataRequest(cds_branch.CommandText);

  cds_accounttype.CommandText := 'select * from BCBANKACCOUNT order by name';
  cds_accounttype.Data := cds_accounttype.DataRequest(cds_accounttype.CommandText);
  }
  //cb_bank.ItemIndex := 0;
  de_start.Date := GetDateTimeFromServer(sc_connect);
  de_end.Date := de_start.Date;
  e_doc_no.Enabled := cb_doc_no.Checked;
  DisableControl(cxTabSheet1, 1);
  b_ar_convert.Enabled := false;       
end;

procedure TfrmBCAR.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  FBankList.Free;
end;

procedure TfrmBCAR.b_searchClick(Sender: TObject);
{var
  S: string;

  procedure check;
  begin
    if cb_check.ItemIndex=1 then
      s := s+' and (ip_an='''' or ip_an is null) ';
    if cb_check.ItemIndex=2 then
      s := s+' and (ip_an<>'''') ';
  end;
 }
begin
  {if cb_type.ItemIndex<=3 then
  begin
    S := 'select * from V_FIN_BCAR where 1=1 ';
    case cb_select_show.ItemIndex of
      0: s := s+'and fn_send1=''N'' ';
      1: s := s+'and fn_send1=''Y'' ';
    end;
    case cb_type.ItemIndex of
      0: s := s+'and fn_doc_type=''001'' ';
      1: s := s+'and fn_doc_type=''002'' ';
      2: s := s+'and fn_doc_type=''003'' ';
      3: s := s+'and fn_doc_type=''006'' ';
    end;

    if not cb_doc_no.Checked then
    begin
      s := s+'and (fn_doc_date between '''+
        FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
        FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
    end
    else
    begin
      s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
    end;

    cxPageControl2.Visible := true;
    cxPageControl2.BringToFront;
    Application.ProcessMessages;
    try
      cds_credit.Close;
      check;
      cds_credit.Data := cds_credit.DataRequest(S);
      dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
      SQL := S;
    finally
      cxPageControl2.Visible := false;
      if cds_credit.RecordCount=0 then
        MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
    end;
  end
  else if cb_type.ItemIndex=6 then
  begin
    S := 'select * from V_FIN_BCAR_PLEDGE where 1=1 ';
    case cb_select_show.ItemIndex of
      0: s := s+'and fn_send1=''N'' ';
      1: s := s+'and fn_send1=''Y'' ';
    end;

    if not cb_doc_no.Checked then
    begin
      s := s+'and (fn_doc_date between '''+
        FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
        FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
    end
    else
    begin
      s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
    end;
    cxPageControl2.Visible := true;
    cxPageControl2.BringToFront;
    Application.ProcessMessages;
    try
      //check;
      cds_credit.Data := cds_credit.DataRequest(S);
      dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
      SQL := S;
    finally
      cxPageControl2.Visible := false;
      if cds_credit.RecordCount=0 then
        MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
    end;
  end
  else if cb_type.ItemIndex=4 then
  begin
    S := 'select * from V_FIN_BCAR_EXTRA where 1=1 ';
    case cb_select_show.ItemIndex of
      0: s := s+'and fn_send1=''N'' ';
      1: s := s+'and fn_send1=''Y'' ';
    end;

    if not cb_doc_no.Checked then
    begin
      s := s+'and (fn_doc_date between '''+
        FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
        FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
    end
    else
    begin
      s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
    end;
    cxPageControl2.Visible := true;
    cxPageControl2.BringToFront;
    Application.ProcessMessages;
    try
      //check;
      cds_credit.Data := cds_credit.DataRequest(S);
      dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
      SQL := S;
    finally
      cxPageControl2.Visible := false;
      if cds_credit.RecordCount=0 then
        MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
    end;
  end
  else if cb_type.ItemIndex=5 then
  begin
    S := 'select * from V_FIN_BCAR_DEPOSIT where 1=1 ';
    case cb_select_show.ItemIndex of
      0: s := s+'and fn_send1=''N'' ';
      1: s := s+'and fn_send1=''Y'' ';
    end;

    if not cb_doc_no.Checked then
    begin
      s := s+'and (fn_doc_date between '''+
        FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
        FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
    end
    else
    begin
      s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
    end;
    cxPageControl2.Visible := true;
    cxPageControl2.BringToFront;
    Application.ProcessMessages;
    try
      //check;
      cds_credit.Data := cds_credit.DataRequest(S);
      dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
      SQL := S;
    finally
      cxPageControl2.Visible := false;
      if cds_credit.RecordCount=0 then
        MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
    end;
  end;}
  Search;
end;

procedure TfrmBCAR.b_checkallClick(Sender: TObject);
var
  b: TBookmark;
begin
  if not cds_credit.Active then
  begin
    MessageDlg('ต้องค้อนหาก่อน', mtWarning, [mbOK], 0);
    exit;
  end;
  b := cds_credit.GetBookmark;
  cds_credit.DisableControls;
  cds_credit.First;
  try
    while not cds_credit.Eof do
    begin
      if cds_credit.FieldByName('fn_send1').AsString='N' then
      begin
        cds_credit.Edit;
        cds_credit.FieldByName('fn_send1').AsString:='Y';
        cds_credit.Post;
      end;
      cds_credit.Next;
    end;
  finally
    cds_credit.GotoBookmark(b);
    cds_credit.EnableControls;
  end;
end;

procedure TfrmBCAR.b_clearClick(Sender: TObject);
begin
  e_hn_local.Text := '';
  e_an.Text := '';
  e_doc_no.Text := '';
  cb_check.Text := '';
  e_ar_cd.Text := '';
  e_ar_cd.ExitControl;
end;

procedure TfrmBCAR.b_clr_allClick(Sender: TObject);
var
  b: TBookmark;
begin
  if not cds_credit.Active then
  begin
    MessageDlg('ต้องค้อนหาก่อน', mtWarning, [mbOK], 0);
    exit;
  end;
  b := cds_credit.GetBookmark;
  cds_credit.DisableControls;
  cds_credit.First;
  try
    while not cds_credit.Eof do
    begin
      if cds_credit.FieldByName('fn_send2').AsString='Y' then
      begin
        cds_credit.Edit;
        cds_credit.FieldByName('fn_send1').AsString := 'N';
        cds_credit.Post;
      end;
      cds_credit.Next;
    end;
  finally
    cds_credit.GotoBookmark(b);
    cds_credit.EnableControls;
  end;
end;

{procedure TfrmBCAR.b_saveClick(Sender: TObject);
var
  b: TBookmark;
  s, ss, OD: string;
  v: OleVariant;
  N, C: Double;
  io: string;
  count: integer;
label xExit;
begin
  if not cds_credit.Active then
  begin
    MessageDlg('ต้องทำการค้นหาก่อน', mtWarning, [mbOK], 0);
    exit;
  end;
  
  if cds_credit.State<>dsBrowse then
    cds_credit.Post;

  b := cds_credit.GetBookmark;
  cds_credit.DisableControls;
  try
    cds_credit.First;
    C := 0;
    N := 0;
    while not cds_credit.Eof do
    begin
      if cds_credit.FieldByName('fn_send1').AsString='Y' then
      begin
        N := N+cds_credit.FieldByName('FN_PAID').AsFloat;
        C := C+cds_credit.FieldByName('FN_DISC').AsFloat;
      end;
      cds_credit.Next;
    end;
  finally
    cds_credit.GotoBookmark(b);
    cds_credit.EnableControls;
  end;

  if (C=0) and (N=0) then
  begin
    MessageDlg('ต้องเลือกที่จะส่งก่อน', mtWarning, [mbOK], 0);
    exit;
  end;

  frmAR := TfrmAR.Create(Application);
  try
    frmAR.e_name.Text := user.pb_cmp_des;
    frmAR.ce_total.Value := N;
    frmAR.ce_disc.Value := C;
    if frmAR.ShowModal=id_cancel then
    begin
      exit;
    end;

    cds_BCARTRANSFORM.Close;
    cds_BCARTRANSFORM.CommandText := 'select FN_DOC_TYPE, fn_cd, BC_CD, CB_STS, IO_STS  from BCARTRANSFORM where sts=''Y'' order by pb_cmp_cd ASC, fn_cd ASC, cb_sts DESC';
    cds_BCARTRANSFORM.Open;
    cds_BCARTRANSFORM.Filter := '';
    cds_BCARTRANSFORM.Filtered := true;

    cxPageControl2.Visible := true;
    cxPageControl2.BringToFront;
    Application.ProcessMessages;

    cds_credit.DisableControls;
    cds_credit.Filter := 'FN_SEND1=''Y''';
    cds_credit.Filtered := true;
    cds_credit.First;

        
    while not cds_credit.Eof do
    begin
      if cds_credit.fieldbyname('FN_SEND1').AsString='Y' then
      begin
        cds_checkdata.Close;
        cds_checkdata.CommandText := 'select docno from BCTrans where docno='''+
          cds_credit.FieldByName('fn_doc_type').AsString+'-'+cds_credit.FieldByName('fn_doc_no').AsString+'''';
        cds_checkdata.Open;
        if cds_checkdata.RecordCount>0 then
        begin
          goto xExit;
        end;
        cds_updatetarget.CommandText := 'insert into BCTrans(BookCode, DocDate, DocNo, Amount, FAmount, FExchangeRate, '+
        'Source, TransType, IsManualKey, IsConfirm, IsCancel, IsPassError, TaxCount, CheqCount)values('+
        ':BookCode, :DocDate, :DocNo, :Amount, :FAmount, :FExchangeRate, '+
        ':Source, :TransType, :IsManualKey, :IsConfirm, :IsCancel, :IsPassError, :TaxCount, :CheqCount) ';

        cds_updatetarget.Params.ParamByName('BookCode').AsString := '02';
        cds_updatetarget.Params.ParamByName('DocDate').AsDateTime := cds_credit.FieldByName('fn_doc_date').AsDateTime;
        cds_updatetarget.Params.ParamByName('DocNo').AsString := cds_credit.FieldByName('FN_DOC_TYPE').AsString+'-'+cds_credit.FieldByName('FN_DOC_NO').AsString;
        cds_updatetarget.Params.ParamByName('Amount').AsFloat := cds_credit.FieldByName('fn_paid').AsFloat;
        cds_updatetarget.Params.ParamByName('FAmount').AsFloat := 0;
        cds_updatetarget.Params.ParamByName('FExchangeRate').AsInteger := 0;

        cds_updatetarget.Params.ParamByName('Source').AsInteger := 0; //<< ??
        cds_updatetarget.Params.ParamByName('TransType').AsInteger := 3;
        cds_updatetarget.Params.ParamByName('IsManualKey').AsInteger := 0;
        cds_updatetarget.Params.ParamByName('IsConfirm').AsInteger := 0;
        cds_updatetarget.Params.ParamByName('IsCancel').AsInteger := 0;
        cds_updatetarget.Params.ParamByName('IsPassError').AsInteger := 0;
        cds_updatetarget.Params.ParamByName('TaxCount').AsInteger := 0;
        cds_updatetarget.Params.ParamByName('CheqCount').AsInteger := 0;
        cds_updatetarget.Execute;

        select b.bc_cd, b.cb_sts, b.io_sts, sum(a.FN_PAID_AMT), sum(a.FN_DISC_AMT) from fnt_recept_detail a
        inner join BCARTransform b on(a.FN_CD=b.FN_CD and a.PB_CMP_CD=b.pb_cmp_cd and a.FN_DOC_type=b.fn_doc_type and b.sts='Y')
        where a.fn_doc_no='2008029393' and a.fn_doc_type='001' and b.IO_STS='O'
        group by b.bc_cd, b.cb_sts, b.io_sts
        order by b.CB_STS desc

        if trim(cds_credit.FieldByName('ip_an').AsString)='' then
        begin
          io := 'O';
        end
        else
        begin
          io := 'I';
        end;

        

        while not cds_detail.Eof do
        begin
          cds_BCARTRANSFORM.Filter := 'fn_cd='''+cds_detail.FieldByName('fn_cd').AsString+''' and IO_STS='''+io+''' and fn_doc_type='''+cds_detail.FieldByName('fn_doc_type').AsString+'''';
          cds_BCARTRANSFORM.First;
          //cds_BCARTRANSFORM.Filtered := true;
          count := 0;
          while not cds_BCARTRANSFORM.Eof do
          begin
            cds_updatetarget.CommandText := 'insert into BCTransSub(LineNumber, BookCode, DocDate, DocNo, AccountCode, '+
              'Debit, Credit, FDebit, FCredit, Source, IsManualKey, IsCancel, IsConfirm)values('+
              ':LineNumber, :BookCode, :DocDate, :DocNo, :AccountCode, '+
              ':Debit, :Credit, :FDebit, :FCredit, :Source, :IsManualKey, :IsCancel, :IsConfirm)';
            cds_updatetarget.Params.ParamByName('LineNumber').AsInteger := count;
            cds_updatetarget.Params.ParamByName('BookCode').AsString := '02';
            cds_updatetarget.Params.ParamByName('DocDate').AsDateTime := cds_credit.FieldByName('fn_doc_date').AsDateTime;
            cds_updatetarget.Params.ParamByName('DocNo').AsString := cds_credit.FieldByName('FN_DOC_TYPE').AsString+'-'+cds_credit.FieldByName('FN_DOC_NO').AsString;
            cds_updatetarget.Params.ParamByName('AccountCode').AsString := cds_BCARTRANSFORM.FieldByName('BC_CD').AsString;
            if cds_BCARTRANSFORM.FieldByName('CB_STS').AsString='D' then
            begin
              cds_updatetarget.Params.ParamByName('Debit').AsFloat :=  cds_credit.FieldByName('fn_paid').AsFloat;
              cds_updatetarget.Params.ParamByName('FDebit').AsFloat := 0;
            end
            else
            begin
              cds_updatetarget.Params.ParamByName('Debit').AsFloat :=  0;
              cds_updatetarget.Params.ParamByName('FDebit').AsFloat := 0;
            end;
            if cds_BCARTRANSFORM.FieldByName('CB_STS').AsString='C' then
            begin
              cds_updatetarget.Params.ParamByName('Credit').AsFloat := cds_credit.FieldByName('fn_paid').AsFloat;
              cds_updatetarget.Params.ParamByName('FCredit').AsFloat := 0;
            end
            else
            begin
              cds_updatetarget.Params.ParamByName('Credit').AsFloat := 0;
              cds_updatetarget.Params.ParamByName('FCredit').AsFloat := 0;
            end;
            cds_updatetarget.Params.ParamByName('Source').AsInteger := 0;
            cds_updatetarget.Params.ParamByName('IsManualKey').AsInteger := 0;
            cds_updatetarget.Params.ParamByName('IsCancel').AsInteger := 0;
            cds_updatetarget.Params.ParamByName('IsConfirm').AsInteger := 0;
            cds_updatetarget.Execute;
            cds_BCARTRANSFORM.Next;
            inc(count);
          end;
          cds_detail.Next;
        end;
        cds_update.CommandText := 'update FNT_RECEPT_HEAD set POSTARBC_STS=''Y'', '+
          'POSTARBC_PB_USER=:POSTARBC_PB_USER, POSTARBC_PB_NOW=current timestamp where IDX_HNO=:IDX_HNO';
        cds_update.Params.ParamByName('POSTARBC_PB_USER').AsString := user.pb_user_cd;
        cds_update.Params.ParamByName('IDX_HNO').AsInteger := cds_credit.FieldByName('IDX_HNO').AsInteger;           
        cds_update.Execute;
      end;
xExit:
      cds_credit.Next;
    end;

  finally
    //cds_credit.GotoBookmark(b);
    frmAR.Free;
    cds_credit.Filtered := false;
    cds_credit.EnableControls;
    cds_credit.Data := cds_credit.DataRequest(SQL);
    dxStatusBar1.Panels[0].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
    cxPageControl2.Visible := false;
    MessageDlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
    Application.ProcessMessages;
  end;
end; }

function TfrmBCAR.GetDateTime: TDateTime;
begin
  cds_datatimeserver.CommandText := 'GETDATETIME';
  cds_datatimeserver.Execute;
  result := cds_datatimeserver.Params.ParamByName('DT').AsDateTime;
end;


procedure TfrmBCAR.b_saveClick(Sender: TObject);
var
  b: TBookmark;
  s, ss, OD: string;
  v: OleVariant;
  N, C: Double;
  io: string;
  count: integer;
  DT: TDateTime;
  cmp_cd: string;
  DocumentCode: string;
  //resulthis: TList<THisResult>;
label xExit;
begin
  if not cds_credit.Active then
  begin
    MessageDlg('ต้องทำการค้นหาก่อน', mtWarning, [mbOK], 0);
    exit;
  end;
  
  if cds_credit.State<>dsBrowse then
    cds_credit.Post;

  cds_credit.DisableControls;
  b := cds_credit.GetBookmark;
  cds_credit.Filter := 'FN_SEND1=''Y''';
  cds_credit.Filtered := true;
  cds_credit.First;
  try
    while not cds_credit.Eof do
    begin
      cds_temp.Close;
      try
        cds_temp.CommandText := 'select POSTBC_STS from fnt_recept_head where pb_cmp_cd='''+
          cds_credit.FieldByName('pb_cmp_cd').AsString+''' and fn_doc_no='''+
          cds_credit.FieldByName('fn_doc_no').AsString+''' and fn_doc_date='+
          QtdBDMY_WO_TIME(cds_credit.FieldByName('fn_doc_date'), ' and op_hn=''')+
          cds_credit.FieldByName('op_hn').AsString+''' and POSTBC_STS=''''';
        cds_temp.Open;
        if cds_temp.IsEmpty then
        begin
          ShowMessage('HIS - '+e_hospital_cd.Text+'-'+cds_credit.FieldByName('fn_doc_type').AsString+cds_credit.FieldByName('fn_doc_no').AsString+'  ข้อมูลซ้ำ');
          exit;
        end;
      finally
        cds_temp.Close;
      end;
      cds_credit.Next;
    end;
  finally
    cds_credit.EnableControls;
    cds_credit.Filtered := false;
    cds_credit.GotoBookmark(b);
  end;
  b := cds_credit.GetBookmark;
  cds_credit.DisableControls;
  try
    cds_credit.First;
    C := 0;
    N := 0;
    while not cds_credit.Eof do
    begin
      if cds_credit.FieldByName('fn_send1').AsString='Y' then
      begin
        N := N+cds_credit.FieldByName('FN_PAID').AsFloat;
        C := C+cds_credit.FieldByName('FN_DISC').AsFloat;
      end;
      cds_credit.Next;
    end;
  finally
    cds_credit.GotoBookmark(b);
    cds_credit.EnableControls;
  end;

  try
    b := cds_credit.GetBookmark;
    cds_credit.DisableControls;
    cds_credit.First;
    while not cds_credit.Eof do
    begin
      if cds_credit.fieldbyname('FN_SEND1').AsString='Y' then
      begin
        cds_checkdata.Close;
        cds_checkdata.CommandText := 'select docno from BCTrans where docno='''+e_hospital_cd.Text+'-'+
          cds_credit.FieldByName('fn_doc_type').AsString+cds_credit.FieldByName('fn_doc_no').AsString+'''';
        cds_checkdata.Open;
        if cds_checkdata.RecordCount>0 then
        begin
          ShowMessage(e_hospital_cd.Text+'-'+cds_credit.FieldByName('fn_doc_type').AsString+cds_credit.FieldByName('fn_doc_no').AsString+'  ข้อมูลซ้ำ');
          exit;
        end;
      end;
      cds_credit.Next;
    end;
  finally
    cds_checkdata.Close;
    cds_credit.GotoBookmark(b);
    cds_credit.EnableControls;
  end;

  if (C=0) and (N=0) then
  begin
    MessageDlg('ต้องเลือกที่จะส่งก่อน', mtWarning, [mbOK], 0);
    exit;
  end;

  frmAR := TfrmAR.Create(Application);
  try
    frmAR.e_name.Text := user.pb_cmp_des;
    frmAR.ce_total.Value := N;
    frmAR.ce_disc.Value := C;
    frmAR.hbe_bookcode.Text := '02';
    frmAR.hbe_sale.Text := '01';
    frmAR.hbe_bookcode.ExitControl;
    frmAR.hbe_sale.ExitControl;
    cxTabSheet1.Enabled := false;

    if frmAR.ShowModal=id_cancel then
    begin
      exit;
    end;
              
    //cds_bc.Close;
    //cds_bc.CommandText := 'select * from BCARTransform where pb_cmp_cd='''+user.pb_cmp_cd+''' order by PB_CMP_CD';
    //cds_bc.Open;
    //cds_bc.Filtered := true;

    {cds_BCARTRANSFORM.Close;
    cds_BCARTRANSFORM.CommandText := 'select FN_DOC_TYPE, fn_cd, BC_CD, CB_STS, IO_STS '+
      'from BCARTRANSFORM where sts=''Y'' order by pb_cmp_cd ASC, fn_cd ASC, cb_sts DESC';
    cds_BCARTRANSFORM.Open;
    cds_BCARTRANSFORM.Filter := '';
    cds_BCARTRANSFORM.Filtered := true;}

    cxPageControl2.Visible := true;
    cxPageControl2.BringToFront;
    Application.ProcessMessages;

    cds_credit.DisableControls;
    cds_credit.Filter := 'FN_SEND1=''Y''';
    cds_credit.Filtered := true;
    cds_credit.First;
    DT := GetDateTime;
    //cmp_cd := e_hospital_cd.Text;

    cmp_cd := e_hospital_cd.Text;

    while not cds_credit.Eof do
    begin
      if cds_credit.fieldbyname('FN_SEND1').AsString='Y' then
      begin
        {cds_checkdata.Close;
        cds_checkdata.CommandText := 'select docno from BCTrans where docno='''+e_hospital_cd.Text+'-'+
          cds_credit.FieldByName('fn_doc_type').AsString+cds_credit.FieldByName('fn_doc_no').AsString+'''';
        cds_checkdata.Open;
        if cds_checkdata.RecordCount>0 then
        begin
          goto xExit;
        end;}

        ///cds_bc.Filter := 'HISBC_CD=''GL'+cds_credit.FieldByName('fn_doc_type').AsString+'''';

        if trim(cds_credit.FieldByName('ip_an').AsString)='' then
        begin
          io := 'O';
        end
        else
        begin
          io := 'I';
        end;
        if (cds_credit.FieldByName('fn_doc_type').AsString='004') or
           (cds_credit.FieldByName('fn_doc_type').AsString='007') or
           (cds_credit.FieldByName('fn_doc_type').AsString='008') then
          io := 'N';

        DocumentCode := cmp_cd+'-'+
            cds_credit.FieldByName('FN_DOC_TYPE').AsString+
            cds_credit.FieldByName('FN_DOC_NO').AsString;

        if (cds_credit.FieldByName('fn_doc_type').AsString='002') then
        begin
          //cds_updatetarget.Params.Clear;
          cds_updatetarget.CommandText := 'insert into BCAROtherDebt(DocNo, DocDate, ArCode, GLBookCode, IsPostGL, SumofDebit, SumofCredit, '+
          'CreditDay, DueDate, PayBillDate, IsConfirm, PayBillStatus, NetDebtAmount, BillBalance, ExchangeRate, IsCancel, CreatorCode, '+
          //'CreateDateTime, PayBillAmount, BillTemporary, OP_HN, PTNAME, FN_PAY_CD, fn_doc_no, fn_doc_type, IO_STS, IP_AN, ProjectCode, MyDescription, SaleCode)'+
          'CreateDateTime, PayBillAmount, BillTemporary, CompanyCode, CompanyBranchCode, OP_HN, OP_HN_LOCAL, FN_PAY_CD, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, '+
          'fn_doc_no, fn_doc_type, IO_STS, IP_AN, Prefix, Firstname, Lastname, ProjectCode, IsImported, SaleCode, PT_TYPE_STS, PTNAME, ar_company)'+
          'values(:DocNo, :DocDate, :ArCode, :GLBookCode, :IsPostGL, :SumofDebit, :SumofCredit, :CreditDay, :DueDate, :PayBillDate, '+
          ':IsConfirm, :PayBillStatus, :NetDebtAmount, :BillBalance, :ExchangeRate, :IsCancel, :CreatorCode, :CreateDateTime, :PayBillAmount, '+
          //':BillTemporary, :OP_HN, :PTNAME, :FN_PAY_CD, :fn_doc_no, :fn_doc_type, :IO_STS, :IP_AN, :ProjectCode, :MyDescription, :SaleCode)';
          ':BillTemporary, :CompanyCode, :CompanyBranchCode, :OP_HN, :OP_HN_LOCAL, :FN_PAY_CD, :OP_VT_DATE, :OP_VT_NO, :OP_ASGN_DATE, '+
          //':OP_ASGN_NO,
          //':fn_doc_no, :fn_doc_type, :IO_STS, :IP_AN, :Prefix, :Firstname, :Lastname, :ProjectCode, :IsImported, :SaleCode)';
          ':fn_doc_no, :fn_doc_type, :IO_STS, :IP_AN, :Prefix, :Firstname, :Lastname, :ProjectCode, :IsImported, :SaleCode, :PT_TYPE_STS, :PTNAME, :ar_company)';
          //cds_updatetarget.

          cds_updatetarget.Params.ParamByName('DocNo').AsString := DocumentCode;
          cds_updatetarget.Params.ParamByName('DocDate').AsDateTime := cds_credit.FieldByName('fn_doc_date').AsDateTime;
          cds_updatetarget.Params.ParamByName('ArCode').AsString := cds_credit.FieldByName('ar_cd').AsString;
          cds_updatetarget.Params.ParamByName('GLBookCode').AsString := frmAR.hbe_bookcode.Text;//cds_bc.FieldByName('HISBC_GL').AsString;
          cds_updatetarget.Params.ParamByName('IsPostGL').AsInteger := 0;
          cds_updatetarget.Params.ParamByName('SumofDebit').AsFloat := cds_credit.FieldByName('fn_paid').AsFloat;
          cds_updatetarget.Params.ParamByName('SumofCredit').AsFloat := cds_credit.FieldByName('fn_paid').AsFloat;
          cds_updatetarget.Params.ParamByName('CreditDay').AsInteger := 0;
          cds_updatetarget.Params.ParamByName('DueDate').AsDateTime := cds_credit.FieldByName('fn_doc_date').AsDateTime;
          cds_updatetarget.Params.ParamByName('PayBillDate').IsNull;

          cds_updatetarget.Params.ParamByName('IsConfirm').AsInteger := 0;
          cds_updatetarget.Params.ParamByName('PayBillStatus').AsInteger := 0;
          cds_updatetarget.Params.ParamByName('NetDebtAmount').AsFloat := cds_credit.FieldByName('fn_paid').AsFloat;
          cds_updatetarget.Params.ParamByName('BillBalance').AsFloat := cds_credit.FieldByName('fn_paid').AsFloat;
          cds_updatetarget.Params.ParamByName('ExchangeRate').AsInteger := 1;
          cds_updatetarget.Params.ParamByName('IsCancel').AsInteger := 0;
          cds_updatetarget.Params.ParamByName('CreatorCode').AsString := user.pb_user_cd;
          cds_updatetarget.Params.ParamByName('CreateDateTime').AsDateTime := DT;
          cds_updatetarget.Params.ParamByName('PayBillAmount').AsFloat := cds_credit.FieldByName('fn_paid').AsFloat;

          cds_updatetarget.Params.ParamByName('BillTemporary').AsFloat := cds_credit.FieldByName('fn_paid').AsFloat;
          //cds_updatetarget.Params.ParamByName('CompanyCode').AsString := cds_credit.FieldByName('pb_cmp_cd').AsString;
          cds_updatetarget.Params.ParamByName('CompanyCode').AsString := cmp_cd;
          //cds_updatetarget.Params.ParamByName('CompanyBranchCode').AsString := cds_credit.FieldByName('pb_cmp_cd').AsString;
          cds_updatetarget.Params.ParamByName('CompanyBranchCode').AsString := cmp_cd;//cds_credit.FieldByName('pb_cmp_cd').AsString;
          cds_updatetarget.Params.ParamByName('OP_HN').AsString := cds_credit.FieldByName('OP_HN').AsString;
          cds_updatetarget.Params.ParamByName('OP_HN_LOCAL').AsString := cds_credit.FieldByName('OP_HN_LOCAL').AsString;
          cds_updatetarget.Params.ParamByName('FN_PAY_CD').AsString := cds_credit.FieldByName('FN_PAY_CD').AsString;
          {cds_updatetarget.Params.ParamByName('OP_VT_DATE').AsFloat := cds_credit.FieldByName('fn_paid').AsString;
          cds_updatetarget.Params.ParamByName('OP_VT_NO').AsFloat := cds_credit.FieldByName('fn_paid').AsString;
          cds_updatetarget.Params.ParamByName('OP_ASGN_DATE').AsFloat := cds_credit.FieldByName('fn_paid').AsString;
          cds_updatetarget.Params.ParamByName('OP_ASGN_NO').AsFloat := cds_credit.FieldByName('fn_paid').AsString;}
          cds_updatetarget.Params.ParamByName('fn_doc_no').AsString := cds_credit.FieldByName('fn_doc_no').AsString;
          cds_updatetarget.Params.ParamByName('fn_doc_type').AsString := cds_credit.FieldByName('fn_doc_type').AsString;
          cds_updatetarget.Params.ParamByName('IO_STS').AsString := IO;
          cds_updatetarget.Params.ParamByName('IP_AN').AsString := cds_credit.FieldByName('IP_AN').AsString;

          cds_updatetarget.Params.ParamByName('Prefix').AsString := cds_credit.FieldByName('pb_pfx_des').AsString;
          cds_updatetarget.Params.ParamByName('Firstname').AsString := cds_credit.FieldByName('op_name').AsString;
          cds_updatetarget.Params.ParamByName('Lastname').AsString := cds_credit.FieldByName('op_sname').AsString;
          //cds_updatetarget.Params.ParamByName('ProjectCode').AsString := frmAR.cb_project.Text;
          cds_updatetarget.Params.ParamByName('ProjectCode').AsString := IO;
          cds_updatetarget.Params.ParamByName('IsImported').AsBoolean := True;

          //cds_updatetarget.Params.ParamByName('OP_HN').AsString := cds_credit.FieldByName('op_hn_local').AsString;
          cds_updatetarget.Params.ParamByName('PTNAME').AsString := cds_credit.FieldByName('pt_name').AsString;
          cds_updatetarget.Params.ParamByName('ar_company').AsString := cds_credit.FieldByName('ar_cd').AsString;
          cds_updatetarget.Params.ParamByName('FN_PAY_CD').AsString := cds_credit.FieldByName('FN_PAY_CD').AsString;
          {
          cds_updatetarget.Params.ParamByName('fn_doc_no').AsString := cds_credit.FieldByName('fn_doc_no').AsString;
          cds_updatetarget.Params.ParamByName('fn_doc_type').AsString := cds_credit.FieldByName('fn_doc_type').AsString;
          }
          cds_updatetarget.Params.ParamByName('PT_TYPE_STS').AsString := IO;
          {
          cds_updatetarget.Params.ParamByName('IP_AN').AsString := cds_credit.FieldByName('IP_AN').AsString;
          cds_updatetarget.Params.ParamByName('ProjectCode').AsString := frmAR.cb_project.Text;
          cds_updatetarget.Params.ParamByName('MyDescription').AsString := cds_credit.FieldByName('op_hn_local').AsString+', '+
            cds_credit.FieldByName('IP_AN').AsString+', '+
            cds_credit.FieldByName('pt_name').AsString; }
          cds_updatetarget.Params.ParamByName('SaleCode').AsString := frmAR.hbe_sale.Text;
          try
            cds_updatetarget.Execute;
          except
            //on E : Exception do
            //begin
            //  ShowMessage(E.Message);
            //end;
            ShowMessage('บัญชีนี้ถูกส่งเข้าไปแล้ว');

            exit;
          end;
        end;

        if (cds_credit.FieldByName('fn_doc_type').AsString='002') //or
           //(cds_credit.FieldByName('fn_doc_type').AsString='001')
        then
        begin
          //cds_updatetarget.CommandText := 'insert into BCTrans(BookCode, DocDate, DocNo, Amount, FAmount, FExchangeRate, '+
          //  'Source, TransType, IsManualKey, IsConfirm, IsCancel, IsPassError, TaxCount, CheqCount, OP_HN, PTNAME, FN_PAY_CD, fn_doc_no, fn_doc_type, IO_STS, BatchNo, IP_AN, MyDescription)values('+
          //  ':BookCode, :DocDate, :DocNo, :Amount, :FAmount, :FExchangeRate, '+
          //  ':Source, :TransType, :IsManualKey, :IsConfirm, :IsCancel, :IsPassError, :TaxCount, :CheqCount, :OP_HN, :PTNAME, :FN_PAY_CD, :fn_doc_no, :fn_doc_type, :IO_STS, :BatchNo, :IP_AN, :MyDescription)';
          cds_updatetarget.CommandText := 'insert into BCTrans(BookCode, DocDate, DocNo, Amount, FAmount, FExchangeRate, '+
            'Source, TransType, IsManualKey, IsConfirm, IsCancel, IsPassError, TaxCount, CheqCount, BatchNo, MyDescription, RefDate, ARCode)values('+
            ':BookCode, :DocDate, :DocNo, :Amount, :FAmount, :FExchangeRate, '+
            ':Source, :TransType, :IsManualKey, :IsConfirm, :IsCancel, :IsPassError, :TaxCount, :CheqCount, :BatchNo, :MyDescription, :RefDate, :ARCode)';
        end
        else
        begin
          //cds_updatetarget.CommandText := 'insert into BCTrans(BookCode, DocDate, DocNo, Amount, FAmount, FExchangeRate, '+
          //  'Source, TransType, IsManualKey, IsConfirm, IsCancel, IsPassError, TaxCount, CheqCount, OP_HN, PTNAME, FN_PAY_CD, fn_doc_no, fn_doc_type, IO_STS, BatchNo, RefDate, IP_AN, MyDescription)values('+
          //  ':BookCode, :DocDate, :DocNo, :Amount, :FAmount, :FExchangeRate, '+
          //  ':Source, :TransType, :IsManualKey, :IsConfirm, :IsCancel, :IsPassError, :TaxCount, :CheqCount, :OP_HN, :PTNAME, :FN_PAY_CD, :fn_doc_no, :fn_doc_type, :IO_STS, :BatchNo, :RefDate, :IP_AN, :MyDescription)';
          cds_updatetarget.CommandText := 'insert into BCTrans(BookCode, DocDate, DocNo, Amount, FAmount, FExchangeRate, '+
            'Source, TransType, IsManualKey, IsConfirm, IsCancel, IsPassError, TaxCount, CheqCount, BatchNo, RefDate, MyDescription)values('+
            ':BookCode, :DocDate, :DocNo, :Amount, :FAmount, :FExchangeRate, '+
            ':Source, :TransType, :IsManualKey, :IsConfirm, :IsCancel, :IsPassError, :TaxCount, :CheqCount, :BatchNo, :RefDate, :MyDescription)';
        end;

        cds_updatetarget.Params.ParamByName('BookCode').AsString := frmAR.hbe_bookcode.Text;//cds_bc.FieldByName('HISBC_GL').AsString;
        cds_updatetarget.Params.ParamByName('DocDate').AsDateTime := cds_credit.FieldByName('fn_doc_date').AsDateTime;
        cds_updatetarget.Params.ParamByName('DocNo').AsString := DocumentCode;
        cds_updatetarget.Params.ParamByName('Amount').AsFloat := cds_credit.FieldByName('fn_paid').AsFloat;
        //cds_updatetarget.Params.ParamByName('FN_PAY_CD').AsFloat := cds_credit.FieldByName('FN_PAY_CD').AsFloat;
        cds_updatetarget.Params.ParamByName('FExchangeRate').AsInteger := 0;

        if cds_credit.FieldByName('fn_doc_type').AsString='002' then
        begin
          cds_updatetarget.Params.ParamByName('Source').AsInteger := 30;
          cds_updatetarget.Params.ParamByName('TransType').AsInteger := 0;
          cds_updatetarget.Params.ParamByName('FAmount').AsFloat := cds_credit.FieldByName('fn_paid').AsFloat;
          cds_updatetarget.Params.ParamByName('BatchNo').AsString := 'GLNULL';
          cds_updatetarget.Params.ParamByName('RefDate').AsDateTime := cds_credit.FieldByName('fn_doc_date').AsDateTime;
          cds_updatetarget.Params.ParamByName('ARCode').AsString := cds_credit.FieldByName('ar_cd').AsString;
          //cds_updatetarget.Params.ParamByName('RefDate').
        end
        else
        begin
          cds_updatetarget.Params.ParamByName('Source').AsInteger := 0;
          cds_updatetarget.Params.ParamByName('TransType').AsInteger := 3;
          //cds_updatetarget.Params.ParamByName('FAmount').AsFloat := 0;
          cds_updatetarget.Params.ParamByName('FAmount').AsFloat := cds_credit.FieldByName('fn_paid').AsFloat;
          cds_updatetarget.Params.ParamByName('BatchNo').AsString := 'GLNULL';
          cds_updatetarget.Params.ParamByName('RefDate').AsDateTime := cds_credit.FieldByName('fn_doc_date').AsDateTime;
        end;

        cds_updatetarget.Params.ParamByName('IsManualKey').AsInteger := 0;
        cds_updatetarget.Params.ParamByName('IsConfirm').AsInteger := 0;
        cds_updatetarget.Params.ParamByName('IsCancel').AsInteger := 0;
        cds_updatetarget.Params.ParamByName('IsPassError').AsInteger := 0;
        cds_updatetarget.Params.ParamByName('TaxCount').AsInteger := 0;
        cds_updatetarget.Params.ParamByName('CheqCount').AsInteger := 0;
        //cds_updatetarget.Params.ParamByName('OP_HN').AsString := cds_credit.FieldByName('op_hn_local').AsString;
        //cds_updatetarget.Params.ParamByName('PTNAME').AsString := cds_credit.FieldByName('pt_name').AsString;
        //cds_updatetarget.Params.ParamByName('FN_PAY_CD').AsString := cds_credit.FieldByName('FN_PAY_CD').AsString;
        //cds_updatetarget.Params.ParamByName('fn_doc_no').AsString := cds_credit.FieldByName('fn_doc_no').AsString;
        //cds_updatetarget.Params.ParamByName('fn_doc_type').AsString := cds_credit.FieldByName('fn_doc_type').AsString;
        //cds_updatetarget.Params.ParamByName('IO_STS').AsString := IO;
        //cds_updatetarget.Params.ParamByName('IP_AN').AsString := cds_credit.FieldByName('IP_AN').AsString;
        //cds_updatetarget.Params.ParamByName('MyDescription').AsString := cds_credit.FieldByName('op_hn_local').AsString+', '+
        //  cds_credit.FieldByName('IP_AN').AsString+', '+
        //  cds_credit.FieldByName('pt_name').AsString;
        cds_updatetarget.Execute;

        if (cds_credit.FieldByName('fn_doc_type').AsString='001') or
           (cds_credit.FieldByName('fn_doc_type').AsString='002') or
           (cds_credit.FieldByName('fn_doc_type').AsString='003') or
           (cds_credit.FieldByName('fn_doc_type').AsString='004') or
           (cds_credit.FieldByName('fn_doc_type').AsString='006') then           
        begin
          {s :=  'select b.bc_cd, b.cb_sts, b.FN_CD, sum(a.FN_PAID_AMT) as FN_PAID '+
                'from fnt_recept_detail a '+
                'inner join fnt_recept_head c on(c.FN_DOC_NO=a.fn_doc_no and c.FN_DOC_TYPE=a.fn_doc_type and c.PB_CMP_CD=a.PB_CMP_CD) '+
                'inner join BCARTransform b on(a.FN_CD=b.FN_CD and a.PB_CMP_CD=b.pb_cmp_cd and a.FN_DOC_type=b.fn_doc_type and b.sts=''T'') '+
                'where a.fn_doc_no='''+cds_credit.FieldByName('fn_doc_no').AsString+
                ''' and a.fn_doc_type='''+cds_credit.FieldByName('fn_doc_type').AsString+
                ''' and a.PB_CMP_CD='''+e_hospital_cd.Text+''' and b.IO_STS='''+io+
                //''' and b.fn_pay_cd='''+cds_credit.FieldByName('fn_pay_cd').AsString+
                ''' group by b.bc_cd, b.cb_sts, b.FN_CD '+
                'order by b.FN_CD, b.CB_STS desc ';}
          s := 'select PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts, sum(FN_PAID) as FN_PAID from BC_VIEW '+
               'where fn_doc_no='''+cds_credit.FieldByName('fn_doc_no').AsString+''' AND fn_doc_type='''+
               cds_credit.FieldByName('fn_doc_type').AsString+''' AND PB_CMP_CD='''+e_hospital_cd.Text+'''AND IO_STS='''+io+''' '+
               'group by PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts '+
               'order by bc_cd, cb_sts desc ';
        end
        else if (cds_credit.FieldByName('fn_doc_type').AsString='008') or
                (cds_credit.FieldByName('fn_doc_type').AsString='007') then
        begin
          s := 'select bc_cd, cb_sts, fn_cd, '+QtdStr(cds_credit.FieldByName('fn_pay').AsInteger, ' as FN_PAID ')+
               ' from BCARTransform where fn_doc_type='''+cds_credit.FieldByName('fn_doc_type').AsString+''' and PB_CMP_CD='''+e_hospital_cd.Text+''' and IO_STS=''N'' order by CB_STS desc';
        end;

        cds_detail.close;
        cds_detail.CommandText := s;
        cds_detail.Open;

        //resulthis := TList<THisResult>.Create;


        count := 0;
        while not cds_detail.Eof do
        begin
          cds_updatetarget.CommandText := 'insert into BCTransSub(LineNumber, DepartCode, BookCode, DocDate, DocNo, AccountCode, '+
            'Debit, Credit, FDebit, FCredit, Source, IsManualKey, IsCancel, IsConfirm, ProjectCode, ARCode)values('+
            ':LineNumber, :DepartCode, :BookCode, :DocDate, :DocNo, :AccountCode, '+
            ':Debit, :Credit, :FDebit, :FCredit, :Source, :IsManualKey, :IsCancel, :IsConfirm, :ProjectCode, :ARCode)';
          cds_updatetarget.Params.ParamByName('LineNumber').AsInteger := count;
          cds_updatetarget.Params.ParamByName('DepartCode').AsString := DepartmentCode;
          cds_updatetarget.Params.ParamByName('BookCode').AsString := frmAR.hbe_bookcode.Text;//cds_bc.FieldByName('HISBC_GL').AsString;
          cds_updatetarget.Params.ParamByName('DocDate').AsDateTime := cds_credit.FieldByName('fn_doc_date').AsDateTime;
          cds_updatetarget.Params.ParamByName('DocNo').AsString := DocumentCode;
          cds_updatetarget.Params.ParamByName('AccountCode').AsString := cds_detail.FieldByName('BC_CD').AsString;
          cds_updatetarget.Params.ParamByName('ArCode').AsString := cds_credit.FieldByName('ar_cd').AsString;
          if cds_detail.FieldByName('CB_STS').AsString='D' then
          begin
            cds_updatetarget.Params.ParamByName('Debit').AsFloat :=  cds_detail.FieldByName('fn_paid').AsFloat;
            cds_updatetarget.Params.ParamByName('FDebit').AsFloat := 0;
          end
          else
          begin
            cds_updatetarget.Params.ParamByName('Debit').AsFloat :=  0;
            cds_updatetarget.Params.ParamByName('FDebit').AsFloat := 0;
          end;

          if cds_detail.FieldByName('CB_STS').AsString='C' then
          begin
            cds_updatetarget.Params.ParamByName('Credit').AsFloat := cds_detail.FieldByName('fn_paid').AsFloat;
            cds_updatetarget.Params.ParamByName('FCredit').AsFloat := 0;
          end
          else
          begin
            cds_updatetarget.Params.ParamByName('Credit').AsFloat := 0;
            cds_updatetarget.Params.ParamByName('FCredit').AsFloat := 0;
          end;

          if cds_credit.FieldByName('fn_doc_type').AsString='002' then
          begin
            cds_updatetarget.Params.ParamByName('Source').AsInteger := 30
          end
          else
          begin
            cds_updatetarget.Params.ParamByName('Source').AsInteger := 0;
          end;

          cds_updatetarget.Params.ParamByName('IsManualKey').AsInteger := 0;
          cds_updatetarget.Params.ParamByName('IsCancel').AsInteger := 0;
          cds_updatetarget.Params.ParamByName('IsConfirm').AsInteger := 0;
          //cds_updatetarget.Params.ParamByName('ProjectCode').AsString := frmAR.cb_project.Text;
          cds_updatetarget.Params.ParamByName('ProjectCode').AsString := io;
          cds_updatetarget.Execute;
          inc(count);
          cds_detail.Next;
        end;
        cds_detail.Close;
        if (cds_credit.FieldByName('fn_doc_type').AsString='001') or
           (cds_credit.FieldByName('fn_doc_type').AsString='002') or
           (cds_credit.FieldByName('fn_doc_type').AsString='003') or
           (cds_credit.FieldByName('fn_doc_type').AsString='004') or
           (cds_credit.FieldByName('fn_doc_type').AsString='006') then
        begin
          cds_update.Params.Clear;
          cds_update.CommandText := 'update FNT_RECEPT_HEAD set POSTBC_STS=''Y'', '+
            'POSTBC_PB_USER='''+user.pb_user_cd+''', POSTBC_PB_NOW=current timestamp where IDX_HNO='+cds_credit.FieldByName('IDX_HNO').AsString;
          //cds_update.Params.ParamByName('POSTBC_PB_USER').AsString := user.pb_user_cd;
          //cds_update.Params.ParamByName('IDX_HNO').AsInteger := cds_credit.FieldByName('IDX_HNO').AsInteger;
          //if UpdateHISStatus then
// --- REMARK
          cds_update.Execute;
        end;
        if cds_credit.FieldByName('fn_doc_type').AsString='008' then
        begin
          //cds_update.Params.Clear;
          cds_update.CommandText := 'update FNT_DEPOSIT_H set POSTARBC_STS=''Y'', '+
            'POSTARBC_PB_USER=:POSTARBC_PB_USER, POSTARBC_PB_NOW=current timestamp where '+
            'fn_doc_no=:fn_doc_no and pb_cmp_c d=:pb_cmp_cd and op_hn=:op_hn';
          cds_update.Params.ParamByName('POSTARBC_PB_USER').AsString := user.pb_user_cd;
          cds_update.Params.ParamByName('fn_doc_no').AsString := cds_credit.FieldByName('fn_doc_no').AsString;
          cds_update.Params.ParamByName('pb_cmp_cd').AsString := e_hospital_cd.Text;
          cds_update.Params.ParamByName('op_hn').AsString := cds_credit.FieldByName('op_hn').AsString;
          //cds_update.Execute;
        end;

        if cds_credit.FieldByName('fn_doc_type').AsString='007' then
        begin
          //cds_update.Params.Clear;
          cds_update.CommandText := 'update FNT_HEAD_DEPOSIT set POSTBC_STS=''Y'', '+
            'POSTBC_PB_USER=:POSTBC_PB_USER, POSTBC_PB_NOW=current timestamp where '+
            'FN_DEPOSIT_NO=:FN_DEPOSIT_NO and pb_cmp_cd=:pb_cmp_cd and op_hn=:op_hn';
          cds_update.Params.ParamByName('POSTBC_PB_USER').AsString := user.pb_user_cd;
          cds_update.Params.ParamByName('FN_DEPOSIT_NO').AsString := cds_credit.FieldByName('fn_doc_no').AsString;
          cds_update.Params.ParamByName('pb_cmp_cd').AsString := e_hospital_cd.Text;
          cds_update.Params.ParamByName('op_hn').AsString := cds_credit.FieldByName('op_hn').AsString;
          ///cds_update.Execute;
        end;
      end;
xExit:
      cds_credit.Next;
    end;  

    MessageDlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
    cds_credit.Filtered := false;
    cds_credit.EnableControls;
    cds_credit.Data := cds_credit.DataRequest(SQL);
    dxStatusBar1.Panels[0].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
    cxPageControl2.Visible := false;
  finally
    //cds_credit.GotoBookmark(b);
    ///cds_bc.Filtered := false;
    ///cds_bc.Close;
    frmAR.Free;
    cxTabSheet1.Enabled := true;
    {cds_credit.Filtered := false;
    cds_credit.EnableControls;
    cds_credit.Data := cds_credit.DataRequest(SQL);
    dxStatusBar1.Panels[0].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
    cxPageControl2.Visible := false;}
    Application.ProcessMessages;
  end;
end;

procedure TfrmBCAR.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled := false;
  b_logonClick(nil);
end;

procedure TfrmBCAR.FormShow(Sender: TObject);
begin
  Timer1.Enabled := true;
end;

{procedure TfrmBCAR.b_reportClick(Sender: TObject);
var
  s, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmReport := TfrmReport.create(Application);
  try
    frmReport.de_start.Date := GetDateTimeFromServer(sc_connect);
    frmReport.de_end.Date := frmReport.de_start.Date;
    //frmReport.cb_bank.Properties.Items.Assign(cb_bank.Properties.Items);
    if frmReport.ShowModal=ID_CANCEL then
      Exit;
    s2 := 'select * '+
      'from V_FIN_BCAR where fn_doc_date between '''+
      FormatDateTime('yyyy-mm-dd 00:00:00', frmReport.de_start.Date)+''' and '''+
      FormatDateTime('yyyy-mm-dd 23:59:59', frmReport.de_end.Date)+''' ';
    case frmReport.cb_select_show.ItemIndex of
      0: begin
           s2 := s2+' and (fn_send1=''N'') ';
         end;
      1: begin
           s2 := s2+' and (fn_send1=''Y'') ';
         end;
    end;
    s2 := '"'+s2+'"';
    PRT.DeviceType := PChar('Screen');

    S := FormatDateTime('ตั้งแต่วันที่ dd/mm/yyyy ถึงวันที่ ', frmReport.de_start.Date)+FormatDateTime('dd/mm/yyyy', frmReport.de_end.Date);
    S := '"select PB_CMP_DES, '''+S+''' as date from PBM_CMP where pb_cmp_cd='''+user.pb_cmp_cd+'''";';
    S := S+s2;

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
    if FileExists(path+'PRH Reports\Report02.rtm') then
    begin
      PRT.AFile := PChar(path+'PRH Reports\Report02.rtm');
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'Report02.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
   NestPrintServer(MISC, PRT, true, frmReport.cb_design.Checked, True);
  finally
    frmReport.free;
  end;
end;}

procedure TfrmBCAR.b_reportClick(Sender: TObject);
var
  s, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmReport := TfrmReport.create(Application);
  try
    frmReport.de_start.Date := GetDateTimeFromServer(sc_connect);
    frmReport.de_end.Date := frmReport.de_start.Date;
    if frmReport.ShowModal=ID_CANCEL then
      Exit;
    if frmReport.cb_type.ItemIndex<=3 then
    begin
      S := 'select * from V_FIN_BCAR where 1=1 ';
      case frmReport.cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;
      case frmReport.cb_type.ItemIndex of
        0: s := s+'and fn_doc_type=''001'' ';
        1: s := s+'and fn_doc_type=''002'' ';
        2: s := s+'and fn_doc_type=''003'' ';
        3: s := s+'and fn_doc_type=''006'' ';
      end;
      s := s+'and (fn_doc_date between '''+
        FormatDateTime('yyyy-mm-dd 00:00:00', frmReport.de_start.Date)+''' and '''+
        FormatDateTime('yyyy-mm-dd 23:59:59', frmReport.de_end.Date)+''') ';
    end
    else if frmReport.cb_type.ItemIndex=6 then
    begin
      S := 'select * from V_FIN_BCAR_PLEDGE where 1=1 ';
      case frmReport.cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;
      s := s+'and (fn_doc_date between '''+
        FormatDateTime('yyyy-mm-dd 00:00:00', frmReport.de_start.Date)+''' and '''+
        FormatDateTime('yyyy-mm-dd 23:59:59', frmReport.de_end.Date)+''') ';
    end
    else if frmReport.cb_type.ItemIndex=4 then
    begin
      S := 'select * from V_FIN_BCAR_EXTRA where 1=1 ';
      case frmReport.cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;

      s := s+'and (fn_doc_date between '''+
        FormatDateTime('yyyy-mm-dd 00:00:00', frmReport.de_start.Date)+''' and '''+
        FormatDateTime('yyyy-mm-dd 23:59:59', frmReport.de_end.Date)+''') ';
    end;
    s2 := '"'+s+'"';
    S := FormatDateTime('ตั้งแต่วันที่ dd/mm/yyyy ถึงวันที่ ', frmReport.de_start.Date)+FormatDateTime('dd/mm/yyyy', frmReport.de_end.Date);
    S := '"select PB_CMP_DES, '''+S+''' as date from PBM_CMP where pb_cmp_cd='''+user.pb_cmp_cd+'''";';
    S := s+s2;

    PRT.DeviceType := PChar('Screen');
    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
    if FileExists(path+'PRH Reports\Report02.rtm') then
    begin
      PRT.AFile := PChar(path+'PRH Reports\Report02.rtm');
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'Report02.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
    NestPrintServer(MISC, PRT, true, frmReport.cb_design.Checked, True);
  finally
    frmReport.free;
  end;
end;

function TfrmBCAR.NestPrintServer(MICS: TMISC; PRT: TPRT; Nest: boolean=True; Design: boolean=false; ShowPrint: boolean=false): boolean;
var
  i: integer;
  FSplit: TStringList;
begin
  //frmCommon := TfrmCommon.Create(nil);
  //ShowMessage('1');
  FSplit := TStringList.Create;
  try
    //with dm_prinserver do
    begin
      if Nest then
      begin
        if (trim(StrPas(PRT.command_str1)) <> '') then
        begin
          cds_h1.Close;
          cds_d1.Close;
          if StrPas(PRT.AFile)<>'' then
          begin
            rp.Template.FileName := StrPas(PRT.AFile);
            rp.Template.LoadFromFile;
          end
          else
          begin
            rp.Template.New;
          end;

          cds_h1.RemoteServer := sc_connect; //MICS.RemoteServer;
          cds_h1.ProviderName := 'dsp_nest';
          cds_d1.RemoteServer := nil;
          cds_d1.ProviderName := '';
          cds_h1.CommandText := StrPas(PRT.command_str1);
          FSplit.Delimiter := ';';
          FSplit.DelimitedText := cds_h1.CommandText;

          //cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
          cds_h1.Data := cds_h1.DataRequest(VarArrayOf([FSplit[0], FSplit[1]]));
          {if TppLabel(FindComponent('ppl_cerrentcy'))<>nil then
            TppLabel(FindComponent('ppl_cerrentcy')).OnGetText := ppLabel1GetText;}

          //FindPrintThai;
          cds_d1.DataSetField := TDataSetField(cds_h1.Fields[cds_h1.Fields.Count-1]);
          if cds_d1.IsEmpty then
          begin
            MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0);
            exit;
          end;

          if PRT.PRT<>nil then
            rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
          if PRT.DeviceType<>nil then
            rp.DeviceType := StrPas(PRT.DeviceType);
          if PRT.caption<>nil then
            ppDesigner1.Caption := StrPas(PRT.caption);
          rp.ShowCancelDialog := false;
          rp.ShowPrintDialog := ShowPrint;
          if ShowPrint then
          begin
            rp.AllowPrintToFile := true; 
          end;
          if Design then
            ppDesigner1.ShowModal
          else
            rp.PrintReport;
        end;
      end
      else
      begin
        //Showmessage('2');
        if (trim(StrPas(PRT.command_str1)) <> '') and
           (trim(StrPas(PRT.command_str1)) <> '') then
        begin
          cds_h1.Close;
          cds_d1.Close;
          if StrPas(PRT.AFile)<>'' then
          begin
            rp.Template.FileName := StrPas(PRT.AFile);
            rp.Template.LoadFromFile;
          end
          else
          begin
            rp.Template.New;
          end;
          //cds_h1.RemoteServer := MICS.RemoteServer;
          cds_h1.RemoteServer := sc_connect;
          cds_h1.ProviderName := 'dsp_cmd';
          //cds_d1.RemoteServer := MICS.RemoteServer;
          cds_d1.RemoteServer := sc_connect;
          cds_d1.ProviderName := 'dsp_cmd';
          cds_h1.CommandText := StrPas(PRT.command_str1);
          cds_d1.CommandText := StrPas(PRT.command_str2);
          //Showmessage('3');
          //if TppLabel(FindComponent('ppl_cerrentcy'))<>nil then
          //  TppLabel(FindComponent('ppl_cerrentcy')).OnGetText := ppLabel1GetText;
          //FindPrintThai;

          cds_d1.Data := cds_d1.DataRequest(cds_d1.CommandText);
          if cds_d1.IsEmpty then
          begin
            MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0);
            exit;
          end;
          cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);

          if PRT.PRT<>nil then
            rp.PrinterSetup.PrinterName := StrPas(PRT.PRT);
          //Showmessage('4');
          if PRT.DeviceType<>nil then
            rp.DeviceType := StrPas(PRT.DeviceType);
          //Showmessage('5');
          if PRT.caption<>nil then
            ppDesigner1.Caption := StrPas(PRT.caption);
          rp.ShowCancelDialog := false;
          rp.ShowPrintDialog := ShowPrint;
          if ShowPrint then
          begin
            rp.AllowPrintToFile := true; 
          end;
          if Design then
            ppDesigner1.ShowModal
          else
            rp.PrintReport;
        end;
      end;
    end;
  finally
    cds_h1.Close;
    cds_h1.Close;
    result := true;
    FSplit.Free;
    //dm_prinserver.Free;
  end;
end;

procedure TfrmBCAR.b_exitClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmBCAR.cxGrid1DBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    if (ARecord.Values[cxGrid1DBTableView1Column6.Index]='Y') then
    begin
      AStyle := cxStyle1;
    end;
  end;
end;

procedure TfrmBCAR.cb_doc_noPropertiesChange(Sender: TObject);
begin
  e_doc_no.Enabled := cb_doc_no.Checked;
  de_start.Enabled := not cb_doc_no.Checked;
  de_end.Enabled := not cb_doc_no.Checked;
end;

procedure TfrmBCAR.de_startPropertiesChange(Sender: TObject);
begin
  de_end.Date := de_start.Date;
end;

procedure TfrmBCAR.e_hospital_cdPropertiesChange(Sender: TObject);
begin
  if e_hospital_cd.Text='' then
    exit;
  CompanyCode := e_hospital_cd.Text;
  cds_connection.Close;
  cds_connection.CommandText := 'select * from ConnectAccount where pb_cmp_cd='''+CompanyCode+'''';
  cds_connection.Open;
  try
    if cds_connection.IsEmpty then
    begin
      SeverName := '';
      DatabaseName := '';
      DatabaseUserName := '';
      Password := '';
      e_hospital_cd.Text := '';
      DisableControl(cxTabSheet1, 1);
      dxStatusBar1.Panels[2].Text := '';
    end
    else
    begin
      SeverName := cds_connection.FieldByName('Servername').AsString;
      DatabaseName := cds_connection.FieldByName('DatabaseName').AsString;
      DatabaseUserName := cds_connection.FieldByName('UserName').AsString;
      Password := cds_connection.FieldByName('Password').AsString;
      sc_connect_target.DatabaseServer.Server := SeverName;
      sc_connect_target.DatabaseServer.DatabaseName := DatabaseName;
      sc_connect_target.DatabaseServer.DatabaseUserName := DatabaseUserName;
      sc_connect_target.DatabaseServer.UserName := UserName;
      sc_connect_target.DatabaseServer.Password := Password;
      sc_connect_target.Login;
      EnableControl(cxTabSheet1, 1);
      dxStatusBar1.Panels[2].Text := SeverName+' ; '+DatabaseName+' ; '+UserName;
      try
        cds_temp.Close;
        cds_temp.CommandText := 'select pb_dep_cd from BCDepart where pb_cmp_cd='''+CompanyCode+'''';
        cds_temp.Open;
        DepartmentCode := cds_temp.FieldByName('pb_dep_cd').AsString;
      finally
        cds_temp.Close;
      end;
    end;
  finally
    cds_connection.Close;
  end;
  cds_credit.Close;
end;

procedure TfrmBCAR.b_ar_convertClick(Sender: TObject);
begin
  if not cds_credit.Active then
  begin
    MessageDlg('ไม่ได้เลือกข้อมูล', mtError, [mbOK], 0);
    exit;
  end;
  if cds_credit.IsEmpty then
  begin
    MessageDlg('ไม่ได้เลือกข้อมูล', mtError, [mbOK], 0);
    exit;
  end;
  frmARChangeExec(CompanyCode, cds_credit.FieldByName('AR_CD').AsString, cds_credit.FieldByName('AR_CD').AsString);
end;

procedure TfrmBCAR.cb_typePropertiesChange(Sender: TObject);
begin
  case TcxComboBox(Sender).ItemIndex of
    1, 2: begin
            b_ar_convert.Enabled := true;
          end;
    else
      b_ar_convert.Enabled := false;      
  end;
end;

procedure TfrmBCAR.Search;
var
  S: string;
  
  procedure check;
  begin
    if cb_check.ItemIndex=1 then
      s := s+' and (ip_an='''' or ip_an is null) ';
    if cb_check.ItemIndex=2 then
      s := s+' and (ip_an<>'''') ';
  end;

begin
  if (cb_check.ItemIndex=0) then
  begin
    if cb_type.ItemIndex<=3 then
    begin
      //S := 'select * from V_FIN_BCAR_IPD where pb_cmp_cd='''+CompanyCode+''' ';
      S := 'select * from V_FIN_BCAR where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;
      case cb_type.ItemIndex of
        0: s := s+'and fn_doc_type=''001'' ';
        1: s := s+'and fn_doc_type=''002'' ';
        2: s := s+'and fn_doc_type=''003'' ';
        3: s := s+'and fn_doc_type=''006'' ';
      end;

      if trim(e_hn_local.Text)<>'' then
      begin
        s := s + ' and op_hn_local='''+e_hn_local.Text+''' ';
      end;

      if trim(e_an.Text)<>'' then
      begin
        s := s + ' and ip_an='''+e_an.Text+''' ';
      end;

      if trim(e_ar_cd.Text)<>'' then
      begin
        s := s + ' and ar_cd='''+e_ar_cd.Text+''' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;

      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        cds_credit.Close;
        check;
        cds_credit.Data := cds_credit.DataRequest(S);
        //dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end
    else if cb_type.ItemIndex=6 then
    begin
      S := 'select * from V_FIN_BCAR_PLEDGE where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;
      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        //check;
        cds_credit.Data := cds_credit.DataRequest(S);
        dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end
    else if cb_type.ItemIndex=4 then
    begin
      S := 'select * from V_FIN_BCAR_EXTRA where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;
      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        //check;
        cds_credit.Data := cds_credit.DataRequest(S);
        dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end
    else if cb_type.ItemIndex=5 then
    begin
      S := 'select * from V_FIN_BCAR_DEPOSIT where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;
      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        //check;
        cds_credit.Data := cds_credit.DataRequest(S);
        dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end;
  end else
  if (cb_check.ItemIndex=1) then
  begin
    if cb_type.ItemIndex<=3 then
    begin
      S := 'select * from V_FIN_BCAR_OPD where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;
      case cb_type.ItemIndex of
        0: s := s+'and fn_doc_type=''001'' ';
        1: s := s+'and fn_doc_type=''002'' ';
        2: s := s+'and fn_doc_type=''003'' ';
        3: s := s+'and fn_doc_type=''006'' ';
      end;

      if trim(e_hn_local.Text)<>'' then
      begin
        s := s + ' and op_hn_local='''+e_hn_local.Text+''' ';
      end;

      if trim(e_an.Text)<>'' then
      begin
        s := s + ' and ip_an='''+e_an.Text+''' ';
      end;

      if trim(e_ar_cd.Text)<>'' then
      begin
        s := s + ' and ar_cd='''+e_ar_cd.Text+''' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;

      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        cds_credit.Close;
        check;
        cds_credit.Data := cds_credit.DataRequest(S);
        //dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end
    else if cb_type.ItemIndex=6 then
    begin
      S := 'select * from V_FIN_BCAR_PLEDGE where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;
      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        //check;
        cds_credit.Data := cds_credit.DataRequest(S);
        dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end
    else if cb_type.ItemIndex=4 then
    begin
      S := 'select * from V_FIN_BCAR_EXTRA where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;
      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        //check;
        cds_credit.Data := cds_credit.DataRequest(S);
        dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end
    else if cb_type.ItemIndex=5 then
    begin
      S := 'select * from V_FIN_BCAR_DEPOSIT where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;
      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        //check;
        cds_credit.Data := cds_credit.DataRequest(S);
        dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end;
  end
  else
  if (cb_check.ItemIndex=2) then
  begin
    if cb_type.ItemIndex<=3 then
    begin
      S := 'select * from V_FIN_BCAR_IPD where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;
      case cb_type.ItemIndex of
        0: s := s+'and fn_doc_type=''001'' ';
        1: s := s+'and fn_doc_type=''002'' ';
        2: s := s+'and fn_doc_type=''003'' ';
        3: s := s+'and fn_doc_type=''006'' ';
      end;

      if trim(e_hn_local.Text)<>'' then
      begin
        s := s + ' and op_hn_local='''+e_hn_local.Text+''' ';
      end;

      if trim(e_an.Text)<>'' then
      begin
        s := s + ' and ip_an='''+e_an.Text+''' ';
      end;

      if trim(e_ar_cd.Text)<>'' then
      begin
        s := s + ' and ar_cd='''+e_ar_cd.Text+''' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;

      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        cds_credit.Close;
        check;
        cds_credit.Data := cds_credit.DataRequest(S);
        //dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end
    else if cb_type.ItemIndex=6 then
    begin
      S := 'select * from V_FIN_BCAR_PLEDGE where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;
      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        //check;
        cds_credit.Data := cds_credit.DataRequest(S);
        dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end
    else if cb_type.ItemIndex=4 then
    begin
      S := 'select * from V_FIN_BCAR_EXTRA where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;
      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        //check;
        cds_credit.Data := cds_credit.DataRequest(S);
        dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end
    else if cb_type.ItemIndex=5 then
    begin
      S := 'select * from V_FIN_BCAR_DEPOSIT where pb_cmp_cd='''+CompanyCode+''' ';
      case cb_select_show.ItemIndex of
        0: s := s+'and fn_send1=''N'' ';
        1: s := s+'and fn_send1=''Y'' ';
      end;

      if not cb_doc_no.Checked then
      begin
        s := s+'and (fn_doc_date between '''+
          FormatDateTime('yyyy-mm-dd 00:00:00', de_start.Date)+''' and '''+
          FormatDateTime('yyyy-mm-dd 23:59:59', de_end.Date)+''') ';
      end
      else
      begin
        s := s+'and FN_DOC_NO='+QtdStr(trim(e_doc_no.Text), ' ');
      end;
      cxPageControl2.Visible := true;
      cxPageControl2.BringToFront;
      Application.ProcessMessages;
      try
        //check;
        cds_credit.Data := cds_credit.DataRequest(S);
        dxStatusBar1.Panels[2].Text := 'Record count : '+FormatFloat('#,##0', cds_credit.RecordCount);
        SQL := S;
      finally
        cxPageControl2.Visible := false;
        if cds_credit.RecordCount=0 then
          MessageDlg('ไม่มีข้อมูล', mtInformation, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TfrmBCAR.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TfrmBCAR.SetDatabaseName(const Value: string);
begin
  FDatabaseName := Value;
end;

procedure TfrmBCAR.SetDatabaseUserName(const Value: string);
begin
  FDatabaseUserName := Value;
end;

procedure TfrmBCAR.SetDepartmentCode(const Value: string);
begin
  FDepartmentCode := Value;
end;

procedure TfrmBCAR.SetPassword(const Value: string);
begin
  FPassword := Value;
end;

procedure TfrmBCAR.SetSeverName(const Value: string);
begin
  FSeverName := Value;
end;

procedure TfrmBCAR.SetUserName(const Value: string);
begin
  FUserName := Value;
end;

end.
