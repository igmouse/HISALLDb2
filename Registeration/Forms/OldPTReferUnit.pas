unit OldPTReferUnit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, cxLookAndFeelPainters,
  cxButtons, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxButtonEdit, cxGroupBox, cxRadioGroup, cxCheckBox, CommonKHS, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxNavigator, cxDBNavigator,
  cxDBEdit, cxDropDownEdit, DBClient, cxLookupEdit, dxmdaset,
  cxDBLookupEdit, cxDBLookupComboBox, SConnect, MConnect, cxMemo, XPMan,
  Menus, cxPC, cxLookAndFeels, HisComboBox, siComp, ActnList, Grids,
  DBGrids, CommonDll, CommonDllClient, CommonDllStaticUnit, ppParameter,
  ppBands,
  jpeg, ppCtrls, myChkBox, ppStrtch, ppMemo, ppPrnabl, ppClass, ppCache,
  ppComm, ppRelatv, ppProd, ppReport, ppVar, ppEndUsr, ppBarCod, raFunc, ppRTTI,
  raIDE,
  ppTypes, daIDE, ppDsgner, Contract, Variants, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxImage, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  ImgList, RzLabel, Generics.Collections, Generics.Defaults, AssignUnit,
  ppDesignLayer, cxCurrencyEdit, DateUtils, CheckSSOUnit;
{$INCLUDE ..\..\DEF.PAS}

type
  TOldPTStatus = (osAdd, osEdit, osNone);

  TOldPTReferFrm = class(TForm)
    g_assignDBTableView1: TcxGridDBTableView;
    g_assignLevel1: TcxGridLevel;
    g_assign: TcxGrid;
    Panel1: TPanel;
    Label1: TLabel;
    Label17: TLabel;
    e_hos_des: TcxTextEdit;
    e_hn_des: TcxTextEdit;
    e_hn_cd: TcxTextEdit;
    e_hos_cd: TcxTextEdit;
    Label4: TLabel;
    g_assignDBTableView1DBPay: TcxGridDBColumn;
    g_assignDBTableView1DBDepartment: TcxGridDBColumn;
    g_assignDBTableView1DBRight: TcxGridDBColumn;
    g_assignDBTableView1DBFirstDisease: TcxGridDBColumn;
    g_assignDBTableView1DBDoctorAssign: TcxGridDBColumn;
    p_assign: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    e_dep_cd: THisButtonEdit;
    e_dep_des: TcxTextEdit;
    e_doctor_cd: THisButtonEdit;
    e_doctor_des: TcxTextEdit;
    e_pay_cd: THisButtonEdit;
    e_pay_des: TcxTextEdit;
    e_ar_cd: THisButtonEdit;
    e_ar_des: TcxTextEdit;
    Label8: TLabel;
    Label9: TLabel;
    ds_assign: TDataSource;
    Panel3: TPanel;
    b_insert: TcxButton;
    b_del: TcxButton;
    ds_specify_sts: TDataSource;
    ds_assign_sts: TDataSource;
    cds_specify_sts: TClientDataSet;
    cds_assign_sts: TClientDataSet;
    cds_assign: TdxMemData;
    cds_assignpb_doctor_cd: TStringField;
    cds_assignpb_dep_cd: TStringField;
    cds_assignpb_pay_cd: TStringField;
    cds_assignpb_right: TStringField;
    cds_assignpb_first_disease: TStringField;
    cds_assignar_cd: TStringField;
    cds_assign_op_specify_sts: TStringField;
    cds_assignop_assign_sts: TStringField;
    lcb_specify_doctor: TcxComboBox;
    lcb_assign_send: TcxComboBox;
    m_first_disease: TcxMemo;
    b_edit: TcxButton;
    Panel4: TPanel;
    cxButton3: TcxButton;
    b_post: TcxButton;
    cds_change: TClientDataSet;
    cds_assignID: TIntegerField;
    g_assignDBTableView1DBspecify_sts: TcxGridDBColumn;
    g_assignDBTableView1DBassign_sts: TcxGridDBColumn;
    b_cancel: TcxButton;
    cds_assignpb_dep_cmp_cd: TStringField;
    cds_assigndr_cmp_cd: TStringField;
    Label10: TLabel;
    e_local_hn_cd: TcxTextEdit;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Image1: TImage;
    Shape1: TShape;
    siLang1: TsiLang;
    ActionList1: TActionList;
    ac_delete: TAction;
    ac_insert: TAction;
    ac_edit: TAction;
    ac_cancel: TAction;
    ac_post: TAction;
    ac_save: TAction;
    ac_back: TAction;
    cb_checkup: TcxCheckBox;
    Label11: TLabel;
    e_ar_des1: TcxTextEdit;
    e_package: THisButtonEdit;
    e_package_name: TcxTextEdit;
    cds_assignmk_package_cd: TStringField;
    g_assignDBTableView1DBPackage: TcxGridDBColumn;
    ClientDataSet1: TClientDataSet;
    ac_checkup_change: TAction;
    b_save: TcxButton;
    ppReport1: TppReport;
    ppParameterList1: TppParameterList;
    cb_preview: TcxCheckBox;
    ppHeaderBand1: TppHeaderBand;
    ppShape16: TppShape;
    ppShape15: TppShape;
    ppShape13: TppShape;
    ppShape9: TppShape;
    ppShape5: TppShape;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppShape3: TppShape;
    ppShape4: TppShape;
    ppShape6: TppShape;
    ppShape7: TppShape;
    ppShape8: TppShape;
    ppShape11: TppShape;
    ppShape10: TppShape;
    ppShape12: TppShape;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel11: TppLabel;
    ppLabel10: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    ppLabel29: TppLabel;
    ppLabel30: TppLabel;
    ppLabel31: TppLabel;
    ppLabel32: TppLabel;
    ppLabel33: TppLabel;
    ppLabel34: TppLabel;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppLabel37: TppLabel;
    ppLabel38: TppLabel;
    ppShape2: TppShape;
    ppMemo1: TppMemo;
    ppMemo2: TppMemo;
    ppShape14: TppShape;
    ppLabel14: TppLabel;
    myCheckBox1: TmyCheckBox;
    myCheckBox2: TmyCheckBox;
    myCheckBox3: TmyCheckBox;
    l_pt_name: TppLabel;
    ppImage1: TppImage;
    l_op_hn: TppLabel;
    l_birth_date: TppLabel;
    l_physician: TppLabel;
    l_chiefcompl: TppLabel;
    l_Allergies: TppLabel;
    l_ages: TppLabel;
    l_Sex: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppDesigner1: TppDesigner;
    at_chief: TAction;
    HisButtonEdit1: THisButtonEdit;
    b_ar: TcxButton;
    at_ar: TAction;
    cds_accept: TClientDataSet;
    cds_check: TClientDataSet;
    cds_code: TClientDataSet;
    cxImage1: TcxImage;
    bCapture: TcxButton;
    bSave: TcxButton;
    cds_temp: TClientDataSet;
    ImageList1: TImageList;
    lscan_status: TRzLabel;
    cds_assignpb_dep_des: TStringField;
    cds_assignpb_doctor_des: TStringField;
    cds_assignpb_pay_des: TStringField;
    cds_assignpb_right_des: TStringField;
    cds_assignar_des: TStringField;
    cds_assignop_specify_des: TStringField;
    cds_assignop_assign_des: TStringField;
    cbConsent: TcxCheckBox;
    cbAssign: TcxCheckBox;
    cbEvaluation: TcxCheckBox;
    cbEducate: TcxCheckBox;
    cbOpdCurrentSummary: TcxCheckBox;
    cds_assignAssign_check: TBooleanField;
    cds_assignEvaluation_check: TBooleanField;
    cds_assignEducate_check: TBooleanField;
    cds_assignConsent_check: TBooleanField;
    cds_assignOpdCurrentSummary_check: TBooleanField;
    g_assignDBTableView1Column1: TcxGridDBColumn;
    g_assignDBTableView1Column2: TcxGridDBColumn;
    g_assignDBTableView1Column3: TcxGridDBColumn;
    g_assignDBTableView1Column4: TcxGridDBColumn;
    g_assignDBTableView1Column5: TcxGridDBColumn;
    cb_aia_group: TcxCheckBox;
    cb_doctor: TcxCheckBox;
    cb_claim_opd: TcxCheckBox;
    cb_claim_er: TcxCheckBox;
    cb_aia_month: TcxCheckBox;
    cds_assigndoctor: TBooleanField;
    cds_assignclaim_opd_check: TBooleanField;
    cds_assignclaim_er_check: TBooleanField;
    cds_assignaia_group_check: TBooleanField;
    cds_assignaia_month_check: TBooleanField;
    g_assignDBTableView1Column6: TcxGridDBColumn;
    g_assignDBTableView1Column7: TcxGridDBColumn;
    g_assignDBTableView1Column8: TcxGridDBColumn;
    g_assignDBTableView1Column9: TcxGridDBColumn;
    g_assignDBTableView1Column10: TcxGridDBColumn;
    cds_assigncomment: TStringField;
    g_assignDBTableView1Column11: TcxGridDBColumn;
    cds_assignfn_pay_cd2_check: TBooleanField;
    ppReport2: TppReport;
    ppParameterList2: TppParameterList;
    ppDesignLayers2: TppDesignLayers;
    ppDesignLayer2: TppDesignLayer;
    ppHeaderBand2: TppHeaderBand;
    ppDetailBand2: TppDetailBand;
    Label12: TLabel;
    e_insur_des: TcxTextEdit;
    e_insure_cd: THisButtonEdit;
    ds_insure99: TDataSource;
    cds_insure99: TClientDataSet;
    cds_assignar_insur_des: TStringField;
    cds_assigninsur_code: TStringField;
    g_assignDBTableView1Column12: TcxGridDBColumn;
    e_startdate: TcxTextEdit;
    Label13: TLabel;
    Label14: TLabel;
    e_enddate: TcxTextEdit;
    cxButton1: TcxButton;
    b_rigth: TcxButton;
    cds_ar: TClientDataSet;
    ds_ar: TDataSource;
    cds_assignpriority: TIntegerField;
    g_assignDBTableView1Column13: TcxGridDBColumn;
    g_assignDBTableView1Column14: TcxGridDBColumn;
    cds_assignfn_amount: TFloatField;
    Label15: TLabel;
    text_fn_amount: TcxTextEdit;
    cb_type: TcxComboBox;
    cxCheckBox1: TcxCheckBox;
    cxCheckBox2: TcxCheckBox;
    cxCheckBox3: TcxCheckBox;
    cxCheckBox4: TcxCheckBox;
    cxCheckBox5: TcxCheckBox;
    cxCheckBox6: TcxCheckBox;
    cxCheckBox7: TcxCheckBox;
    cxCheckBox8: TcxCheckBox;
    cxCheckBox9: TcxCheckBox;
    cxCheckBox10: TcxCheckBox;
    RadioGroup1: TRadioGroup;
    cds_assignaccident: TStringField;
    g_assignDBTableView1Column15: TcxGridDBColumn;
    t_ref_no: TcxTextEdit;
    t_hcode: TcxTextEdit;
    Label16: TLabel;
    Label18: TLabel;
    procedure b_insertClick(Sender: TObject);
    procedure b_delClick(Sender: TObject);
    procedure b_editClick(Sender: TObject);
    procedure b_postClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure b_cancelClick(Sender: TObject);
    procedure ac_deleteExecute(Sender: TObject);
    procedure ac_insertExecute(Sender: TObject);
    procedure ac_editExecute(Sender: TObject);
    procedure ac_cancelExecute(Sender: TObject);
    procedure ac_postExecute(Sender: TObject);
    procedure ac_backExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ac_saveExecute(Sender: TObject);
    procedure cb_checkupClick(Sender: TObject);
    procedure cds_assignAfterScroll(DataSet: TDataSet);
    procedure m_first_diseaseEnter(Sender: TObject);
    procedure ac_checkup_changeExecute(Sender: TObject);
    procedure e_packageEnter(Sender: TObject);
    procedure HisButtonEdit1PropertiesChange(Sender: TObject);
    procedure at_arExecute(Sender: TObject);
    procedure e_dep_cdExit(Sender: TObject);
    procedure e_ar_cdKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure e_ar_cdExit(Sender: TObject);
    procedure e_insure_cdEnter(Sender: TObject);
    procedure e_insure_cdExit(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure b_rigthClick(Sender: TObject);
    procedure text_fn_amountKeyPress(Sender: TObject; var Key: Char);
    procedure text_fn_amountEnter(Sender: TObject);
    procedure cb_typePropertiesCloseUp(Sender: TObject);
    procedure cxCheckBox1Click(Sender: TObject);
    procedure cxCheckBox2Click(Sender: TObject);
    procedure cxCheckBox3Click(Sender: TObject);
    procedure cxCheckBox4Click(Sender: TObject);
    procedure cxCheckBox5Click(Sender: TObject);
    procedure cxCheckBox6Click(Sender: TObject);
    procedure cxCheckBox7Click(Sender: TObject);
    procedure cxCheckBox8Click(Sender: TObject);
    procedure cxCheckBox9Click(Sender: TObject);
    procedure cxCheckBox10Click(Sender: TObject);
  private
    { Private declarations }
    FSocket_conn: TSocketConnection;
    FNew_Sts: string;
    FRegClient: TRegClient;
    FHN: string;
    FCount: integer;
    FOldPTStatus: TOldPTStatus;
    FInsur_code: string;
    FTempName: string;
    FTempSurname: string;
    procedure DoAdd;
    procedure DoEdit;
    procedure DoDelete;
    procedure DoPost;
    procedure DoSave;
    procedure DoCancel;
    function DoCheck: boolean;
    procedure SetHN(const Value: string);
    procedure EnableEdit(E: boolean);
    procedure SetCount(const Value: integer);
    procedure PrintDepartment;
    procedure PrintDepartmentJCI;
    procedure Track;
    procedure ChangeTeypShow(Sender: TObject);
    procedure InsertRights;
    function Gen_UC_COUPON_NO: integer;
    procedure call_insur_code(ar_code: string);
    procedure SetInsur_code(const Value: string);
    procedure SetTempName(const Value: string);
    procedure SetTempSurname(const Value: string);
    procedure clearCheckbox_fnpay(tag: integer);

  public
    { Public declarations }
    TRANFER: TTRANFER;
    select_section: integer;
    sText: String;
    sPriority: integer;
    procedure SetActiveButton(b: boolean);
    function GetVISITNO: integer;
    property Count: integer read FCount write SetCount;
    procedure SetDefault;
    procedure SetEdit;
    procedure ReadOPCurrentSummery;
    procedure ReadConsent;
    procedure ReadEvaluation;
    procedure ReadEducate;
    function ReadBoolEducate: boolean;
    property HN: string read FHN write SetHN;
    property Insur_code: string read FInsur_code write SetInsur_code;
    function Call_ID13(sGHN: string): boolean;
    property TempName: string read FTempName write SetTempName;
    property TempSurname: string read FTempSurname write SetTempSurname;
    procedure GetAR;

    procedure pay_cd_with_checkbox(cxcheckbox: tcxcheckbox; Seq: integer);
  end;

var
  ChkAuthenHos_cd: string = '';
  ChkAuthen_code: string = '';
  AuthenError: boolean = False;
  Authen_success: boolean = False;
  Sub_rights: string = '';
  Authen_ExpDate: string = '';
  ChildMonth: integer = 12;
  VComment: string = '';
  Uc_Birth: string;

  sAr: string = '';
  sRight: string = '';
  AddRightAuto: boolean = False;
  NoRight: string = 'false';
  RightNotUse: string = 'false';

  CouponAge: integer = 0;

  sPT_ID13: string = '';

  check_DefaultNurse_price: string;

  V_e_pay_cd: string = '';

  xDep_cd, xDr_cd: string;

    //แก้เรื่องหมอวิรัตนัด
//  xDr_cd_Appt, xDep_cd_Appt: string;

  xSave_status: boolean;

  accident_chk: boolean;
  accident_index: integer;
  accident_flag: string;

  // var
  // OldPTReferFrm: TOldPTReferFrm;

  // function OldPTReferExec(socket_conn: TSocketConnection; HOSPITAL_CD, HOSPITAL_DES, OP_HN, OP_LOCAL_HN, OP_NAME: string): boolean;
function OldPTReferExec(socket_conn: TSocketConnection; TRAN: TTRANFER;
  section: integer = 1; Consent: boolean = False;
  Educate: boolean = False): boolean;

implementation

uses dmRegUnit, dmMasterUnit, SendToUnit, dmPrintUnit, MainUnit,
  PasswordUnit, FrmCommentUnit, ChangTypeTranfer, ARInsureMaster, frmARBelowHNUnit;
{$R *.DFM}
Procedure OpenForm; stdcall; external 'Chk_SSO_List_dll.dll';
Procedure OpenFormBlend; stdcall; external 'Chk_SSO_List_dll.dll';
procedure Ptdata(sCmp_Cd, sID, sHN, sPtname, sVtno, sVtdate, sPb_user_create,
  sPb_user_last, sPb_user_now: PChar); stdcall; external 'Chk_SSO_List_dll.dll';

function TOldPTReferFrm.Call_ID13(sGHN: string): boolean;
begin
  result := False;
  sPT_ID13 := '';

  cds_check.close;
  cds_check.CommandText :=
    'select OP_ID_NO from opm_pt where op_hn=''' + sGHN + '''';
  cds_check.Open;
  try
    if Length(trim(cds_check.FieldByName('OP_ID_NO').AsString)) = 13 then
    begin
      sPT_ID13 := trim(cds_check.FieldByName('OP_ID_NO').AsString);
      result := true;
    end;
  finally
    cds_check.close;
  end;
end;

procedure TOldPTReferFrm.ReadOPCurrentSummery;
begin
  try
    cds_temp.close;
    cds_temp.CommandText :=
      'select op_opd_cur_sum from opm_pt_local where pb_cmp_cd=' + QtdStr
      (User.pb_cmp_cd, ' and op_hn=') + QtdStr(HN, '');
    cds_temp.Open;
    cbOpdCurrentSummary.Checked := cds_temp.FieldByName('op_opd_cur_sum')
      .AsString <> 'T';
  finally
    cds_temp.close;
  end;
end;

procedure TOldPTReferFrm.ReadConsent;
begin
  try
    cds_temp.close;
    cds_temp.CommandText :=
      'select op_consent from opm_pt_local where pb_cmp_cd=' + QtdStr
      (User.pb_cmp_cd, ' and op_hn=') + QtdStr(HN, '');
    cds_temp.Open;
    cbConsent.Checked := cds_temp.FieldByName('op_consent').AsString <> 'T';
  finally
    cds_temp.close;
  end;
end;

procedure TOldPTReferFrm.ReadEvaluation;
begin
  try
    cds_temp.close;
    cds_temp.CommandText :=
      'select op_evaluation from opm_pt_local where pb_cmp_cd=' + QtdStr(User.pb_cmp_cd, ' and op_hn=') + QtdStr(HN, '');
    cds_temp.Open;
    cbEvaluation.Checked := cds_temp.FieldByName('op_evaluation').AsString <> 'T';
  finally
    cds_temp.close;
  end;
end;

procedure TOldPTReferFrm.ReadEducate;
begin
  try
    cds_temp.close;
    cds_temp.CommandText :=
      'select op_educate from opm_pt_local where pb_cmp_cd=' + QtdStr
      (User.pb_cmp_cd, ' and op_hn=') + QtdStr(HN, '');
    cds_temp.Open;
    cbEducate.Checked := cds_temp.FieldByName('op_educate').AsString <> 'T';
  finally
    cds_temp.close;
  end;
end;

function TOldPTReferFrm.ReadBoolEducate: boolean;
begin
  try
    cds_temp.close;
    cds_temp.CommandText :=
      'select op_educate from opm_pt_local where pb_cmp_cd=' + QtdStr
      (User.pb_cmp_cd, ' and op_hn=') + QtdStr(HN, '');
    cds_temp.Open;
    result := cds_temp.FieldByName('op_educate').AsString <> 'T';
  finally
    cds_temp.close;
  end;
end;

function OldPTReferExec(socket_conn: TSocketConnection; TRAN: TTRANFER;
  section: integer = 1; Consent: boolean = False;
  Educate: boolean = False): boolean;
var
  OldPTReferFrm: TOldPTReferFrm;
  b: TBitmap;
  v: string;

begin
  OldPTReferFrm := TOldPTReferFrm.Create(application);
  try
    with OldPTReferFrm do
    begin
      check_DefaultNurse_price := '';

    //cds_assignAfterScroll(cds_assign);
//      Nevigator := ntAdd;
      // dm_master.GetBCAR;
      cbConsent.Checked := Consent;
      cbEducate.Checked := Educate;
      cbOpdCurrentSummary.Checked := Educate;
      cds_assign.AfterScroll := nil;
      select_section := section;

      // IdTCPClient1.Host := serverreg;
      e_hos_cd.Text := TRAN.HOSPITAL_CD;
      e_hos_des.Text := TRAN.HOSPITAL_DES;
      e_hn_cd.Text := TRAN.OP_HN;
      e_doctor_cd.Text := TRAN.DEFAULT_DOC;
      e_doctor_cd.ExitControl;

      HN := TRAN.OP_HN;

      GetAR;      //ทำเพิ่ม ประกันของตัวผู้ป่วย

      e_hn_des.Text := TRAN.OP_NAME;
      e_local_hn_cd.Text := TRAN.OP_LOCAL_HN;
      FSocket_conn := socket_conn;
      cds_change.RemoteServer := socket_conn;
      cds_change.ProviderName := 'dsp_cmd';
      // cds_specify_sts.RemoteServer := socket_conn;
      dm_master.cds_specify_sts.First;
      ReadConsent;
      ReadEducate;
      ReadEvaluation;
      while not dm_master.cds_specify_sts.Eof do
      begin
        lcb_specify_doctor.Properties.Items.Append(dm_master.cds_specify_sts.FieldByName('PB_REC_des').AsString);
        dm_master.cds_specify_sts.Next;
      end;

      dm_master.cds_assign_sts.First;
      while not dm_master.cds_assign_sts.Eof do
      begin
        lcb_assign_send.Properties.Items.Append(dm_master.cds_assign_sts.FieldByName('PB_REC_des').AsString);
        dm_master.cds_assign_sts.Next;
      end;


      //check insur    art
     { cds_temp.Close;
      cds_temp.CommandText := 'select pb_em_cd from opm_pt where op_hn = '''+HN+''' ';
      cds_temp.Open;
      if cds_temp.FieldByName('pb_em_cd').AsString <> '' then
      begin
        Insur_code := cds_temp.FieldByName('pb_em_cd').AsString;
        e_ar_cd.Text := Insur_code;
        e_insure_cd.ExitControl;
      end
      else
        Insur_code := '';       }

      //check insur    art
      cds_temp.Close;
      cds_temp.CommandText := 'select op_ar_code_default from OPM_PT_EXTEND where op_hn = '''+HN+''' ';
      cds_temp.Open;
      if (not cds_temp.IsEmpty) and (cds_temp.FieldByName('op_ar_code_default').AsString <> '') then
      begin
        Insur_code := cds_temp.FieldByName('op_ar_code_default').AsString;
        e_ar_cd.Text := Insur_code;
        e_insure_cd.ExitControl;
      end
      else
      begin
        cds_temp.Close;
        cds_temp.CommandText := 'select pb_em_cd from opm_pt where op_hn = '''+HN+''' ';
        cds_temp.Open;
        if cds_temp.FieldByName('pb_em_cd').AsString <> '' then
        begin
          Insur_code := cds_temp.FieldByName('pb_em_cd').AsString;
          e_ar_cd.Text := Insur_code;
          e_insure_cd.ExitControl;
        end
        else
          Insur_code := '';
      end;

      call_insur_code(Insur_code); //close for test


      //end check insur

      // cds_specify_sts.ProviderName := 'dsp_cmd';
      // cds_specify_sts.CommandText := 'select * from pbm_record_status where pb_rec_cd like ''ASGNSPECIFYDR%''';
      // cds_specify_sts.Open;
      // for v in dm_master.specify_sts.Keys do
      // begin
      // lcb_specify_doctor.Properties.Items.Append(v);
      // end;

      // for v in dm_master.assign_send.Keys do
      // begin
      // lcb_assign_send.Properties.Items.Append(v);
      // end;
      { cds_assign_sts.RemoteServer := socket_conn;
        cds_assign_sts.ProviderName := 'dsp_cmd';
        cds_assign_sts.CommandText := 'select f_cardsts('''+e_hos_cd.Text+''', '''+e_hn_cd.Text+''') from opm_pt where op_hn='''+e_hn_cd.Text+'''';
        cds_assign_sts.Open; }
      // b := TBitmap.Create;
      { if cds_assign_sts.Fields[0].AsString='T' then
        begin
        //ImageList1.
        //im_status.Canvas.TransparentDraw(0, 0, b, ;
        //im_status.Transparent := true;
        lscan_status.Blinking := false;
        lscan_status.Color := clBlue;
        lscan_status.Caption := 'ใบยา Scan แล้ว';
        end
        else
        begin
        //ImageList1.GetBitmap(0, im_status.Picture.Bitmap);
        //im_status.Transparent := true;
        lscan_status.BlinkColor := clRed;
        lscan_status.Color := clBlack;
        lscan_status.Blinking := true;
        lscan_status.Caption := 'ยังไม่ได้Scan';
        end; }

      // cds_assign_sts.Close;
      // cds_assign_sts.ProviderName := 'dsp_cmd';
      // cds_assign_sts.CommandText := 'select * from pbm_record_status where pb_rec_cd like ''ASGNSENDSTS%''';
      // cds_assign_sts.Open;
      e_dep_cd.HISProperties.CommandDef := 'pb_dep_cmp_cd=' + QuotedStr
        (TRAN.HOSPITAL_CD) + ' and pb_dep_sts=''F''';
      e_doctor_cd.HISProperties.CommandDef := 'em_cmp_cd=' + QuotedStr
        (TRAN.HOSPITAL_CD);
      // e_package.Enabled := false;
      TRANFER := TRAN;
      if DefaultJCI.DefaultJCI then
      begin
        PrintDepartmentJCI;
//        if not DefaultPRT.PRT_OPD_ASSIGN then
//          cbAssign.Visible := False;
        if not DefaultPRT.PRT_OPD_EVALUATION then
          cbEvaluation.Visible := False;
        if not DefaultPRT.PRT_OPD_CONSENT then
          cbConsent.Visible := False;
      end
      else
      begin
        PrintDepartment;
//        if not DefaultPRT.PRT_OPD_ASSIGN then
//          cbAssign.Visible := False;
        if not DefaultPRT.PRT_OPD_EVALUATION then
          cbEvaluation.Visible := False;
        if not DefaultPRT.PRT_OPD_CONSENT then
          cbConsent.Visible := False;
      end;

      result := ShowModal = id_ok;
    end;
  finally
    FreeAndNil(OldPTReferFrm);

    // OldPTReferFrm.Free;
  end;
end;

procedure TOldPTReferFrm.DoAdd;
begin
  // FRegClient := rgHNADD;

  { g_assign.Enabled := false;
    cds_assign.Append;
    cds_assign.FieldByName('ID').AsInteger := 1;
    cds_assign.FieldByName('pb_pay_cd').AsString := TRANFER.DEFAULT_PAY;
    cds_assign.FieldByName('pb_dep_cd').AsString := TRANFER.DEFAULT_DEP;
    cds_assign.FieldByName('pb_doctor_cd').AsString := TRANFER.DEFAULT_DOC;
    cds_assign.FieldByName('ar_cd').AsString := TRANFER.DEFAULT_AR;
    cds_assign.FieldByName('op_specify_sts').AsString := 'ASGNSPECIFYDR0';
    cds_assign.FieldByName('op_assign_sts').AsString := 'ASGNSENDSTS0';
    }
  FOldPTStatus := osAdd;
  SetDefault;
  EnableControl(p_assign, 1);

  DisableControl(p_assign, 99);   //checkbox สิทธิ์การรักษา

  ac_delete.Enabled := False;
  ac_insert.Enabled := False;
  ac_edit.Enabled := False;
  ac_cancel.Enabled := true;
  ac_post.Enabled := true;
  ac_save.Enabled := False;
  g_assign.Enabled := False;
  e_dep_cd.SetFocus;
  cds_assign.AfterScroll := nil;



  if accident_chk = true then
  begin
    cxCheckBox10.Checked := true;
    RadioGroup1.Enabled := cxCheckBox10.Checked = true;
    RadioGroup1.ItemIndex := accident_index;
  end;

end;

procedure TOldPTReferFrm.DoDelete;
begin
  cds_assign.Delete;
  ac_delete.Enabled := cds_assign.RecordCount <> 0;
end;

procedure TOldPTReferFrm.DoEdit;
begin
  EnableControl(p_assign, 1);

  g_assign.Enabled := False;
  ac_delete.Enabled := False;
  ac_insert.Enabled := False;
  ac_edit.Enabled := False;
  ac_cancel.Enabled := true;
  ac_post.Enabled := true;
  ac_save.Enabled := False;
  FOldPTStatus := osEdit;
  cds_assign.AfterScroll := nil;

  disableControl(p_assign, 99);   //checkbox สิทธิ์การรักษา
end;

procedure TOldPTReferFrm.DoSave;
begin

end;

procedure TOldPTReferFrm.EnableEdit(E: boolean);
begin
  e_dep_cd.Enabled := E;
  lcb_assign_send.Enabled := E;
  lcb_specify_doctor.Enabled := E;
  e_doctor_cd.Enabled := E;
  e_pay_cd.Enabled := E;
  e_ar_cd.Enabled := E;
  text_fn_amount.Enabled := E;

  e_insure_cd.Enabled := E;

  e_package.Enabled := E;
  m_first_disease.Enabled := E;
end;

procedure TOldPTReferFrm.SetActiveButton(b: boolean);
begin
end;

procedure TOldPTReferFrm.SetCount(const Value: integer);
begin
  FCount := Value;
end;

procedure TOldPTReferFrm.SetDefault;
var
  xsender: TObject;
begin
  {if Insur_code <> '' then   21/04/2564 ส่งตัวโดย checkbox
    e_pay_cd.Text := '2'
  else
    e_pay_cd.Text := TRANFER.DEFAULT_PAY;}

  if V_e_pay_cd = 'ปก' then
    e_ar_cd.HISProperties.CommandDef := 'MK_PRIVILEGESUB1_STS = 2 '
  else
    e_ar_cd.HISProperties.CommandDef := '';
//  else
  if V_e_pay_cd = 'other' then
     e_pay_cd.HISProperties.CommandDef := 'fn_pay_cd <> ''1'' and fn_pay_cd <> ''ปก'' '
        +'and fn_pay_cd <> ''6'' and fn_pay_cd <> ''2'' and fn_pay_cd <> ''5'' '
        +'and fn_pay_cd <> ''3'' and fn_pay_cd <> ''9'' '
        +'and fn_pay_cd <> ''H'' and fn_pay_cd <> ''M'' and fn_pay_cd <> ''N'' '
        +'and fn_pay_cd <> ''ก'' and fn_pay_cd <> ''ข'' and fn_pay_cd <> ''พก'' '
        +'and fn_pay_cd <> ''H01'' and fn_pay_cd <> ''H03'' and fn_pay_cd <> ''H04'' '
        +'and fn_pay_cd <> ''H10'' and fn_pay_cd <> ''H11'' and fn_pay_cd <> ''H12''and fn_pay_cd <> ''H13'' '
        +'and fn_pay_cd <> ''H14'' and fn_pay_cd <> ''H15'' and fn_pay_cd <> ''H16'' '
        +'and fn_pay_cd <> ''H17'' and fn_pay_cd <> ''H18'' and fn_pay_cd <> ''H19'' and fn_pay_cd <> ''H20'' '
        +'and fn_pay_cd <> ''H21'' and fn_pay_cd <> ''H22'' and fn_pay_cd <> ''H23'' and fn_pay_cd <> ''H24'' '
        +'and fn_pay_cd <> ''H25'' and fn_pay_cd <> ''H26'' '
        +'and fn_pay_cd <> ''H27'' and fn_pay_cd <> ''H28'' and fn_pay_cd <> ''H29'' and fn_pay_cd <> ''H30'' '
        +'and fn_pay_cd <> ''H31'' and fn_pay_cd <> ''H32'' and fn_pay_cd <> ''H33'' and fn_pay_cd <> ''H34'' '
        +'and fn_pay_cd <> ''H35'' and fn_pay_cd <> ''H36'' '
        +'and fn_pay_cd <> ''H37'' and fn_pay_cd <> ''H38'' and fn_pay_cd <> ''H39'' and fn_pay_cd <> ''H40'' '
        +'and fn_pay_cd <> ''H41'' and fn_pay_cd <> ''H42'' and fn_pay_cd <> ''H43'' and fn_pay_cd <> ''H44'' '
        +'and fn_pay_cd <> ''H45'' and fn_pay_cd <> ''H46'' '
        +'and fn_pay_cd <> ''H47'' and fn_pay_cd <> ''H48'' and fn_pay_cd <> ''H49'' and fn_pay_cd <> ''H50'' '
        +'and fn_pay_cd <> ''H51'' and fn_pay_cd <> ''H52'' and fn_pay_cd <> ''H53'' and fn_pay_cd <> ''H54'' '
        +'and fn_pay_cd <> ''H55'' and fn_pay_cd <> ''H56'' '
        +'and fn_pay_cd <> ''H57'' and fn_pay_cd <> ''H58'' and fn_pay_cd <> ''H59'' and fn_pay_cd <> ''H60'' '
        +'and fn_pay_cd <> ''H61'' and fn_pay_cd <> ''H62'' and fn_pay_cd <> ''H63'' and fn_pay_cd <> ''H64'' '
        +'and fn_pay_cd <> ''H65'' '
  else
  if V_e_pay_cd = '13' then
    e_pay_cd.HISProperties.CommandDef := 'uc_sts = ''Y'' '
  else
     e_pay_cd.HISProperties.CommandDef := '';

  if V_e_pay_cd = 'other' then
    e_pay_cd.Text := ''
  else
  if V_e_pay_cd <> '' then
    e_pay_cd.Text := V_e_pay_cd
  else
    e_pay_cd.Text := TRANFER.DEFAULT_PAY;

  e_pay_cd.ExitControl;

  if e_pay_cd.Text = '6' then
    text_fn_amount.text := '30000'
  else
  if e_pay_cd.Text = '5' then
    text_fn_amount.text := '50000'
  else
    text_fn_amount.text := '0';

//  if ((trim(xDep_cd_Appt) <> '') and (xDr_cd_Appt = '341111')) then
  {   //แก้เรื่องหมอวิรัตนัด
  if xDr_cd_Appt = '341111' then
  begin
    e_dep_cd.Text := xDep_cd_Appt;
    xDep_cd := xDep_cd_Appt;
  end
  else}
  if trim(xDep_cd) <> '' then
    e_dep_cd.Text := xDep_cd
  else
  begin
    if trim(DefaultVAR.SENT_TO_DEP) <> '' then
      e_dep_cd.Text := DefaultVAR.SENT_TO_DEP // ให้ส่งตัวออกตามแผนกที่ default
    else
      e_dep_cd.Text := TRANFER.DEFAULT_DEP;
  end;

  e_dep_cd.ExitControl;

//  if ((trim(xDr_cd_Appt) <> '') and (xDr_cd_Appt = '341111'))  then
  {    //แก้เรื่องหมอวิรัตนัด
  if xDr_cd_Appt = '341111' then
  begin
    e_doctor_cd.Text := xDr_cd_Appt;
    xDr_cd := xDr_cd_Appt;
  end
  else}
  if trim(xDr_cd) <> '' then
    e_doctor_cd.Text := xDr_cd
  else
    e_doctor_cd.Text := TRANFER.DEFAULT_DOC;

  e_doctor_cd.ExitControl;

  {if Insur_code <> '' then        21/04/2564    ส่งตัวโดย checkbox
  begin
    e_ar_cd.Text := Insur_code;
    call_insur_code(Insur_code);
//    cds_insure.First; close for test commandef
    e_insure_cd.Text := cds_insure99.FieldByName('INSUR_CODE').AsString;   //add for test
    e_insure_cd.ExitControl;
  end
  else
    e_ar_cd.Text := TRANFER.DEFAULT_AR;

  e_ar_cd.ExitControl;}

  e_ar_cd.Text := '';
//  e_ar_cd.SetFocus;

//  text_fn_amount.text := '0';

  dm_master.cds_specify_sts.Locate('PB_REC_CD', 'ASGNSPECIFYDR0', []);
  lcb_specify_doctor.Text := dm_master.cds_specify_sts.FieldByName('PB_REC_DES').AsString;
  dm_master.cds_assign_sts.Locate('PB_REC_CD', 'ASGNSENDSTS0', []);
  lcb_assign_send.Text := dm_master.cds_assign_sts.FieldByName('PB_REC_DES').AsString;
end;

procedure TOldPTReferFrm.SetEdit;
begin
  e_pay_cd.Text := cds_assign.FieldByName('pb_pay_cd').AsString;
  e_pay_cd.ExitControl;
  e_dep_cd.Text := cds_assign.FieldByName('pb_dep_cd').AsString;
  e_dep_cd.ExitControl;
  e_doctor_cd.Text := cds_assign.FieldByName('pb_doctor_cd').AsString;
  e_doctor_cd.ExitControl;
  e_ar_cd.Text := cds_assign.FieldByName('ar_cd').AsString;
  e_ar_cd.ExitControl;

  text_fn_amount.Text := FloatToStr(cds_assign.FieldByName('fn_amount').AsFloat);

//  e_insure_cd.Text := cds_assign.FieldByName('ar_insur_cd').AsString;
  e_insure_cd.Text := cds_assign.FieldByName('INSUR_CODE').AsString;
  e_insure_cd.ExitControl;

  if dm_master.cds_specify_sts.Locate('PB_REC_CD', cds_assign.FieldByName('op_specify_sts').AsString, []) then
    lcb_specify_doctor.Text := dm_master.cds_specify_sts.FieldByName('PB_REC_DES').AsString;

  if dm_master.cds_assign_sts.Locate('PB_REC_CD', cds_assign.FieldByName('op_assign_sts').AsString, []) then
    lcb_assign_send.Text := dm_master.cds_assign_sts.FieldByName('PB_REC_DES').AsString;

  m_first_disease.Text := cds_assign.FieldByName('pb_first_disease').AsString;
  cbAssign.Checked := cds_assign.FieldByName('Assign_check').AsBoolean;
  cbEvaluation.Checked := cds_assign.FieldByName('Evaluation_check').AsBoolean;
  cbEducate.Checked := cds_assign.FieldByName('Educate_check').AsBoolean;
  cbConsent.Checked := cds_assign.FieldByName('Consent_check').AsBoolean;
  cbOpdCurrentSummary.Checked := cds_assign.FieldByName('OpdCurrentSummary_check').AsBoolean;
  cb_doctor.Checked := cds_assign.FieldByName('doctor_check').AsBoolean;
  cb_claim_opd.Checked := cds_assign.FieldByName('claim_opd_check').AsBoolean;
  cb_claim_er.Checked := cds_assign.FieldByName('claim_er_check').AsBoolean;
  cb_aia_group.Checked := cds_assign.FieldByName('aia_group_check').AsBoolean;
  cb_aia_month.Checked := cds_assign.FieldByName('aia_month_check').AsBoolean;

  if cds_assign.FieldByName('accident').AsString <> '' then
  begin
    cxCheckBox10.Checked := true;
    if cds_assign.FieldByName('accident').AsString = 'F' then
      RadioGroup1.ItemIndex := 0
    else
      RadioGroup1.ItemIndex := 1;
  end
  else
  begin
    cxCheckBox10.Checked := false;
    RadioGroup1.ItemIndex := -1;
    cxCheckBox10.Checked := false;
  end;

end;

procedure TOldPTReferFrm.SetHN(const Value: string);
begin
  FHN := Value;
end;

procedure TOldPTReferFrm.SetInsur_code(const Value: string);
begin
  FInsur_code := Value;
end;

procedure TOldPTReferFrm.SetTempName(const Value: string);
begin
  FTempName := Value;
end;

procedure TOldPTReferFrm.SetTempSurname(const Value: string);
begin
  FTempSurname := Value;
end;

procedure TOldPTReferFrm.DoPost;
var
  S: String;
begin
  if trim(e_dep_cd.Text) = '' then
  begin
    MessageDlg('ค่า แผนก ต้องไม่ว่าง', mtError, [mbOK], 0);
    e_dep_cd.SetFocus;
    exit;
  end;

  if trim(e_pay_cd.Text) = '' then
  begin
    MessageDlg('ค่า ประเภทการใช้สิทธิ์ ต้องไม่ว่าง', mtError, [mbOK], 0);
    e_pay_cd.SetFocus;
    exit;
  end;

  if trim(lcb_assign_send.Text) = '' then
  begin
    MessageDlg('ค่า การพบแพทย์ ต้องไม่ว่าง', mtError, [mbOK], 0);
    lcb_specify_doctor.SetFocus;
    exit;
  end;

  if trim(lcb_specify_doctor.Text) = '' then
  begin
    MessageDlg('ค่า สร้างใบยาเพื่อ ต้องไม่ว่าง', mtError, [mbOK], 0);
    lcb_assign_send.SetFocus;
    exit;
  end;

  S :=
    'select fn_pay_cd1 from fnm_pay where fn_pay_cd=''' + e_pay_cd.Text + ''' and show_sts = ''Y'' ';
  cds_check.CommandText := S;
  cds_check.Open;
  S := cds_check.FieldByName('fn_pay_cd1').AsString;
  cds_check.close;

  if trim(S) <> '001' then
  begin
    if trim(e_ar_cd.Text) = '' then
    begin
      MessageDlg('ต้องระบุบริษัทด้วย', mtWarning, [mbOK], 0);
      e_ar_cd.SetFocus;
      exit;
    end;
  end;

  g_assign.Enabled := true;
  if not(cds_assign.State = dsBrowse) then
    cds_assign.Post;
  DisableControl(p_assign, 1);
  ac_delete.Enabled := true;
  ac_insert.Enabled := true;
  ac_edit.Enabled := true;
  ac_cancel.Enabled := False;
  ac_post.Enabled := False;
  ac_save.Enabled := true;
end;

procedure TOldPTReferFrm.b_insertClick(Sender: TObject);
begin
  DoAdd;
end;

procedure TOldPTReferFrm.b_delClick(Sender: TObject);
begin
  DoDelete;
end;

procedure TOldPTReferFrm.b_editClick(Sender: TObject);
begin
  DoEdit;
end;

procedure TOldPTReferFrm.b_postClick(Sender: TObject);
begin
  if not DoCheck then
    exit;
  DoPost;
end;

procedure TOldPTReferFrm.GetAR;
begin
  sText := 'select rtrim(CAST(CAST(ROW_NUMBER() OVER () AS CHAR(3)) AS VARCHAR(3))) id,pb_cmp_cd,op_hn, '
        +'op_ar_cd ar_cd,op_ar_des ar_des,op_opd_amount,op_er_amount,op_importance '
//  sText := 'select ROW_NUMBER() OVER () id,pb_cmp_cd,op_hn,op_ar_cd ar_cd,op_ar_des ar_des,op_opd_amount,op_importance '
        +'from V_FNM_AR_M3 '
        +'where pb_cmp_cd='''+user.pb_cmp_cd+''' and op_hn='''+HN+''' and op_end >= '''+FormatDateTime('yyyy-mm-dd', dm_master.GetDateTime)+''' order by op_importance';
  cds_ar.Close;
  cds_ar.CommandText := sText;
  cds_ar.Open;
end;

procedure TOldPTReferFrm.b_rigthClick(Sender: TObject);
begin
  frmARBelowHN := TfrmARBelowHN.Create(nil);
  try
    frmARBelowHN.HN_LOCAL := e_local_hn_cd.Text;
    frmARBelowHN.PTNAME := e_hn_des.Text;
    frmARBelowHN.HN := HN;
    frmARBelowHN.ShowModal;
  finally
    GetAR;
    frmARBelowHN.free;
  end;
end;

procedure TOldPTReferFrm.FormCreate(Sender: TObject);
begin
  Count := 1;
  cds_assign.Open;
  sPriority := 0;
end;

procedure TOldPTReferFrm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  cds_assign.close;
end;

procedure TOldPTReferFrm.b_cancelClick(Sender: TObject);
begin
  DoCancel;
end;

procedure TOldPTReferFrm.clearCheckbox_fnpay(tag: integer);
var
  i: integer;
begin
  for i := 0 to ComponentCount - 1 do
  begin
    if Components[i] is TcxCheckBox then
    begin
      if TcxCheckBox(Components[i]).Tag = tag then
        TcxCheckBox(Components[i]).Checked := false;
    end;
  end;
  V_e_pay_cd := '';
//  text_fn_amount.text := '0';
end;

procedure TOldPTReferFrm.DoCancel;
begin
  cds_assign.Cancel;
  ac_delete.Enabled := true;
  ac_insert.Enabled := true;
  ac_edit.Enabled := true;
  ac_cancel.Enabled := False;
  ac_post.Enabled := False;
  ac_save.Enabled := true;
  g_assign.Enabled := true;
  cds_assign.AfterScroll := cds_assignAfterScroll;

  FOldPTStatus := osNone;

  EnableControl(p_assign, 99);   //checkbox สิทธิ์การรักษา
  clearCheckbox_fnpay(99);

  DisableControl(p_assign, 1);

end;

function TOldPTReferFrm.GetVISITNO: integer;
begin
  cds_change.CommandText := 'select max(op_vt_no), op_vt_date from opt_visit '
end;

function TOldPTReferFrm.DoCheck: boolean;
begin
  result := true;

  { if trim(e_req_opd_cd.Text)='' then
    begin
    showmessage('ต้องใส่ข้อมูลส่ง OPD Card ไปให้ที่แผนกก่อน');
    e_req_opd_cd.SetFocus;
    result := false;
    exit;
    end;
    }
  if trim(cds_assign.FieldByName('pb_dep_cd').AsString) = '' then
  begin
    showmessage('ต้องใส่แผนกก่อน');
    e_dep_cd.SetFocus;
    result := False;
    exit;
  end;

  if trim(cds_assign.FieldByName('pb_doctor_cd').AsString) = '' then
  begin
    showmessage('ต้องใส่ชื่อแพทย์ก่อน');
    e_doctor_cd.SetFocus;
    result := False;
    exit;
  end;

  if trim(cds_assign.FieldByName('pb_pay_cd').AsString) = '' then
  begin
    showmessage('ต้องใส่ประเภทการใช้สิทธิ์ก่อน');
    e_pay_cd.SetFocus;
    result := False;
    exit;
  end;

  if trim(cds_assign.FieldByName('ar_cd').AsString) = '' then
  begin
    showmessage('ต้องใส่เครดิตของบริษัทก่อน');
    e_ar_cd.SetFocus;
    result := False;
    exit;
  end;

  if trim(cds_assign.FieldByName('op_specify_sts').AsString) = '' then
  begin
    showmessage('ต้องเลือกการพบแพทย์ก่อน');
    lcb_specify_doctor.SetFocus;
    result := False;
    exit;
  end;

  if trim(cds_assign.FieldByName('op_assign_sts').AsString) = '' then
  begin
    showmessage('ต้องเลือกสร้างใบยาเพื่อก่อน');
    lcb_assign_send.SetFocus;
    result := False;
    exit;
  end;

end;

procedure TOldPTReferFrm.ac_deleteExecute(Sender: TObject);
begin
  DoDelete;
end;

procedure TOldPTReferFrm.ac_insertExecute(Sender: TObject);
begin
//  DoAdd;
end;

procedure TOldPTReferFrm.ac_editExecute(Sender: TObject);
begin
  RadioGroup1.Enabled := cxCheckBox10.Checked = true;

  DoEdit;
end;

procedure TOldPTReferFrm.ac_cancelExecute(Sender: TObject);
begin
  RadioGroup1.Enabled := false;
  DoCancel;
end;

procedure TOldPTReferFrm.ac_postExecute(Sender: TObject);
var
  S: String;
  // A: TPair<TKey,TValue>
  chk_fn_pay_cd2: string;
  Dateserver: string;
label l1;

  function chk_e_pay_cd(e_pay_cd: string): string;
  begin
    result := '';

    S := 'select fn_pay_cd2 from fnm_pay where fn_pay_cd=''' + e_pay_cd + ''' and show_sts = ''Y'' ';
    cds_check.CommandText := S;
    cds_check.Open;
    S := cds_check.FieldByName('fn_pay_cd2').AsString;
    cds_check.close;

    result := S;
  end;

  function convertsttodate(S: string): TDate;
  var
    y11, m11, d11: integer;
  begin
    if S <> '' then
    begin
      d11 := StrToInt(Copy(S, 7, 2));
      m11 := StrToInt(Copy(S, 5, 2));
      y11 := StrToInt(Copy(S, 1, 4)) - 543; // dd/mm/yyyy
      S := FormatDateTime('dd/mm/yyyy',
        StrToDate(Copy(S, 7, 2) + '/' + Copy(S, 5, 2) + '/' + IntToStr(y11)));
      // mm/dd/yyyy
      result := StrToDate(S);
    end;
  end;

  function chk_birth_month(HN: string): integer;
  begin
    result := 12;

    S := 'select timestampdiff (64, char( ' +
      'current timestamp-op_birth)) agemonth ' +
      'from opm_pt where op_hn =''' + HN + '''';
    cds_check.CommandText := S;
    cds_check.Open;
    S := cds_check.FieldByName('agemonth').AsString;
    cds_check.close;

    result := StrToInt(S);

  end;

begin

  if DefaultVAR.KNT3_DISABLERIGTH = 'Y' then
    goto l1;

  ChildMonth := chk_birth_month(e_hn_cd.Text);

  chk_fn_pay_cd2 := chk_e_pay_cd(e_pay_cd.Text);

//  check_DefaultNurse_price := check_DefaultNurse_price+check_DefaultNurse_price;

  if (ChildMonth <= 1) and (chk_fn_pay_cd2 <> 'S') then
    goto l1;

  if (e_pay_cd.Text = '26') or (e_pay_cd.Text = 'ว') or (e_pay_cd.Text = '9')
    or (e_pay_cd.Text = 'ษ') or (e_pay_cd.Text = '1.5') then
    goto l1;

  if (e_pay_cd.Text = '8') and ((e_ar_cd.Text <> '400162') and
      (e_ar_cd.Text <> '600029')) then
  begin
    showmessage('สิทธิ์ 8 ส่งได้เฉพาะ รหัส AR 400162 หรือ 600029 เท่านั้น');
    e_ar_cd.Text := '';
    e_ar_cd.SetFocus;
    exit;
  end;

  if ((e_pay_cd.Text = 'ฮ') and (e_ar_cd.Text <> '510261')) then
  begin
    showmessage('สิทธิ์  ฮ  ส่งได้เฉพาะ รหัส AR 510261 เท่านั้น');
    e_ar_cd.Text := '';
    e_ar_cd.SetFocus;
    exit;
  end;

  // claim uc
  {case cb_type.ItemIndex  of     //22/04/2564  เปลี่ยนส่งตัวแบบ checkbox
    0 : begin
          if StrToFloat(text_fn_amount.text) > cds_ar.FieldByName('OP_OPD_AMOUNT').AsFloat then
          begin
            showmessage('ยอดเงินเกินกว่าที่กำหนด กรุณาตรวจสอบ');
            text_fn_amount.SetFocus;
            exit;
          end;
    end;

    1 : begin
          if StrToFloat(text_fn_amount.text) > cds_ar.FieldByName('OP_ER_AMOUNT').AsFloat then
          begin
            showmessage('ยอดเงินเกินกว่าที่กำหนด กรุณาตรวจสอบ');
            text_fn_amount.SetFocus;
            exit;
          end;
    end;
  end;}
  // claim uc

  if (AuthenError = False) and (Authen_success = true) then
  begin
    // chk_fn_pay_cd2 := chk_e_pay_cd(e_pay_cd.Text);

    if (ChkAuthenHos_cd <> '11583') then
    begin
      if (ChkAuthen_code = 'OFC') then
      begin
        if ((e_pay_cd.Text = 'ฮ') or (e_pay_cd.Text = '8')) then
        begin
          e_pay_cd.Text := '';
          MessageDlg('         สิทธิข้าราชการ/สิทธิหน่วยงานรัฐ ' + sLineBreak +
              '           ไม่สามารถใช้สิทธิ ฮ หรือ 8 ได้', mtError, [mbOK], 0);
          e_pay_cd.SetFocus;
          exit;
        end
        else if ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) and
          (e_pay_cd.Text <> 'UR') then
        begin
          e_pay_cd.Text := '';
          MessageDlg('         สิทธิข้าราชการ/สิทธิหน่วยงานรัฐ ' + sLineBreak +
              'ไม่สามารถใช้สิทธิ ปกส. หรือ UC หรือ พก ของ รพ.กล้วยน้ำไท',
            mtError, [mbOK], 0);
          e_pay_cd.SetFocus;
          exit;
        end;
      end
      else
      { if (ChkAuthen_code = 'WEL') then
        begin
        if (Sub_rights = '74') and (e_pay_cd.Text <> 'พก') and ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
        begin
        e_pay_cd.Text := '';
        MessageDlg('ส่งตัวได้เฉพาะสิทธิ พก เท่านั้น', mtError, [mbOK], 0);
        e_pay_cd.SetFocus;
        Exit;
        end;
        end }
      if (ChkAuthen_code = 'WEL') then
      begin
        // if (e_pay_cd.Text <> 'พก') and (Sub_rights = '74') and ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
        if (Sub_rights = '74') then
        begin
          if (e_pay_cd.Text <> 'พก') and
            ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
          begin
            e_pay_cd.Text := '';
            MessageDlg('ผู้ป่วยนี้ใช้สิทธิ UC หรือ ปกส. หรือ 8 ไม่ได้' +
                sLineBreak + 'ใช้ได้เฉพาะสิทธิ พก ของรพ.กล้วยน้ำไทเท่านั้น',
              mtError, [mbOK], 0);
            e_pay_cd.SetFocus;
            exit;
          end
          else if (e_pay_cd.Text = '8') then
          begin
            e_pay_cd.Text := '';
            MessageDlg('ผู้ป่วยนี้ใช้สิทธิ UC หรือ ปกส. หรือ 8 ไม่ได้' +
                sLineBreak + 'ใช้ได้เฉพาะสิทธิ พก ของรพ.กล้วยน้ำไทเท่านั้น',
              mtError, [mbOK], 0);
            e_pay_cd.SetFocus;
            exit;
          end
        end
        else if (Sub_rights <> '74') then
        begin
          if ((e_pay_cd.Text = 'ฝ') or (e_pay_cd.Text = '8') or (chk_fn_pay_cd2 = 'S')) then
          begin
            e_pay_cd.Text := '';
            MessageDlg('ผู้ป่วยนี้มีสิทธิ UC ใช้สิทธิ ปกส. / พก  ไม่ได้',
              mtError, [mbOK], 0);
            e_pay_cd.SetFocus;
            exit;
          end
          else if ((e_pay_cd.Text = 'พก') or (chk_fn_pay_cd2 = 'S')) then
          begin
            e_pay_cd.Text := '';
            MessageDlg('ผู้ป่วยนี้มีสิทธิ UC ใช้สิทธิ ปกส. / พก  ไม่ได้',
              mtError, [mbOK], 0);
            e_pay_cd.SetFocus;
            exit;
          end;
        end;
      end
      else if (ChkAuthen_code = 'DIS') then
      begin
        if ((e_pay_cd.Text = 'พก') or (e_pay_cd.Text = '8')) or ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
        begin
          e_pay_cd.Text := '';
          MessageDlg('ผู้ป่วยใช้สิทธิ ปกส. / UC / พก ไม่ได้', mtError, [mbOK],
            0);
          e_pay_cd.SetFocus;
          exit;
        end;
      end
      else if (ChkAuthen_code = 'SSS') and
        ((e_pay_cd.Text = '3.1') or (e_pay_cd.Text = 'ฮ')) then
      begin
        e_pay_cd.Text := '';
        MessageDlg('ผู้ป่วยนี้ใช้สิทธิ 3.1 / ฮ ไม่ได้', mtError, [mbOK], 0);
        e_pay_cd.SetFocus;
        exit;
      end
      else if (ChkAuthen_code = 'SSS') and
        ((e_pay_cd.Text = 'UR') or (e_pay_cd.Text = 'ส')) then
      begin
        goto l1;
      end
      else if (ChkAuthen_code = 'UCS') and (e_pay_cd.Text = 'H') then
      begin
        goto l1;
      end
      else
      begin
        if ((ChkAuthen_code = 'SSS') or ((ChkAuthen_code = 'UCS')
            { and (e_pay_cd.Text <> 'พก') } )) then
        begin
          if { (e_pay_cd.Text <> 'พก') and }
          ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
          // if ((e_pay_cd.Text = '3') or (e_pay_cd.Text = 'M') or (e_pay_cd.Text = 'N')
          // or (e_pay_cd.Text = 'ก') or (e_pay_cd.Text = 'ข')) then
          begin
            e_pay_cd.Text := '';
            MessageDlg('ผู้ป่วยนี้ไม่มีสิทธิ ปกส. หรือ UC รพ.กล้วยน้ำไท' +
                sLineBreak + '                ไม่สามารถส่งตัวได้', mtError,
              [mbOK], 0);
            e_pay_cd.SetFocus;
            exit;
          end;
        end
        else if (ChkAuthenHos_cd = '') and
          ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
        begin
          e_pay_cd.Text := '';
          MessageDlg('ผู้ป่วยนี้ไม่มีสิทธิ ปกส. หรือ UC ' + sLineBreak +
              'ของรพ.กล้วยน้ำไท ไม่สามารถส่งตัวได้', mtError, [mbOK], 0);
          e_pay_cd.SetFocus;
          exit;
        end;
      end;
    end
    else if (ChkAuthenHos_cd = '11583') then
    begin
      // Authen_ExpDate := '25610716';
      if (Authen_ExpDate <> '') and (Authen_ExpDate <> 'NoExp') and
        ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
      // เช็ควันหมดอายุบัตร
      begin
        Dateserver := '';
        Dateserver := FormatDateTime('dd/mm/yyyy', dm_master.GetDateTime);
        if StrToDate(Dateserver) > convertsttodate(Authen_ExpDate) then
        begin
          e_pay_cd.Text := '';
          MessageDlg('บัตรหมดอายุไม่สามารถส่งตัวได้', mtError, [mbOK], 0);
          e_pay_cd.SetFocus;
          exit;
        end;
      end;

      if (ChkAuthen_code = 'SSS') and
        ((e_pay_cd.Text = 'ฮ') or (chk_fn_pay_cd2 = 'U')) then
      begin
        e_pay_cd.Text := '';
        MessageDlg('ผู้ป่วยนี้มีสิทธิ ปกส. ใช้สิทธิ ฮ/ UC  ไม่ได้', mtError,
          [mbOK], 0);
        e_pay_cd.SetFocus;
        exit;
      end
      else if (ChkAuthen_code = 'SSS') and
        ((e_pay_cd.Text = 'พก') or (chk_fn_pay_cd2 = 'U')) then
      // (e_pay_cd.Text = 'N') then
      begin
        e_pay_cd.Text := '';
        MessageDlg('ผู้ป่วยนี้มีสิทธิ ปกส. ใช้สิทธิ  UC / พก  ไม่ได้', mtError,
          [mbOK], 0);
        e_pay_cd.SetFocus;
        exit;
      end
      else if (ChkAuthen_code = 'UCS') and
        ((e_pay_cd.Text = 'ฝ') or (e_pay_cd.Text = '8') or
          (chk_fn_pay_cd2 = 'S')) then // (e_pay_cd.Text = '3') then
      begin
        e_pay_cd.Text := '';
        MessageDlg('ผู้ป่วยนี้มีสิทธิ UC ใช้สิทธิ ปกส. / พก  ไม่ได้', mtError,
          [mbOK], 0);
        e_pay_cd.SetFocus;
        exit;
      end
      else if (ChkAuthen_code = 'UCS') and
        ((e_pay_cd.Text = 'พก') or (chk_fn_pay_cd2 = 'S')) then
      // (e_pay_cd.Text = '3') then
      begin
        e_pay_cd.Text := '';
        MessageDlg('ผู้ป่วยนี้มีสิทธิ UC ใช้สิทธิ ปกส. / พก  ไม่ได้', mtError,
          [mbOK], 0);
        e_pay_cd.SetFocus;
        exit;
      end
      else if (ChkAuthen_code = 'WEL') then
      begin
        // if (e_pay_cd.Text <> 'พก') and (Sub_rights = '74') and ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
        if (Sub_rights = '74') then
        begin
          if (e_pay_cd.Text <> 'พก') and
            ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
          begin
            e_pay_cd.Text := '';
            MessageDlg('ผู้ป่วยนี้ใช้สิทธิ UC หรือ ปกส. หรือ 8 ไม่ได้' +
                sLineBreak + 'ใช้ได้เฉพาะสิทธิ พก ของรพ.กล้วยน้ำไทเท่านั้น',
              mtError, [mbOK], 0);
            e_pay_cd.SetFocus;
            exit;
          end
          else if (e_pay_cd.Text = '8') then
          begin
            e_pay_cd.Text := '';
            MessageDlg('ผู้ป่วยนี้ใช้สิทธิ UC หรือ ปกส. หรือ 8 ไม่ได้' +
                sLineBreak + 'ใช้ได้เฉพาะสิทธิ พก ของรพ.กล้วยน้ำไทเท่านั้น',
              mtError, [mbOK], 0);
            e_pay_cd.SetFocus;
            exit;
          end
        end
        else if (Sub_rights <> '74') then
        begin
          if ((e_pay_cd.Text = 'ฝ') or (e_pay_cd.Text = '8') or
              (chk_fn_pay_cd2 = 'S')) then
          begin
            e_pay_cd.Text := '';
            MessageDlg('ผู้ป่วยนี้มีสิทธิ UC ใช้สิทธิ ปกส. / พก  ไม่ได้',
              mtError, [mbOK], 0);
            e_pay_cd.SetFocus;
            exit;
          end
          else if ((e_pay_cd.Text = 'พก') or (chk_fn_pay_cd2 = 'S')) then
          begin
            e_pay_cd.Text := '';
            MessageDlg('ผู้ป่วยนี้มีสิทธิ UC ใช้สิทธิ ปกส. / พก  ไม่ได้',
              mtError, [mbOK], 0);
            e_pay_cd.SetFocus;
            exit;
          end;
        end;
      end
      else if (ChkAuthen_code = 'DIS') then
      begin
        if (e_pay_cd.Text <> 'พก') and ((chk_fn_pay_cd2 = 'S') or
            (chk_fn_pay_cd2 = 'U')) then
        begin
          e_pay_cd.Text := '';
          MessageDlg('ผู้ป่วยนี้ใช้สิทธิ UC หรือ ปกส. ไม่ได้' + sLineBreak +
              'ใช้ได้เฉพาะสิทธิ พก ของรพ.กล้วยน้ำไทเท่านั้น', mtError, [mbOK],
            0);
          e_pay_cd.SetFocus;
          exit;
        end;
      end;
    end;
  end
  else
  // ให้ระบุเหตุผลที่จะส่งตัวกรณีตรวจสอบสิทธิไม่ได้
  begin
    if trim(VComment) = '' then
    begin
      if ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
      begin
        try
          FrmComment := TFrmComment.Create(application);
          if FrmComment.ShowModal = mrCancel then
          begin
            VComment := '';
            e_pay_cd.Text := '';
            MessageDlg('ไม่ระบุเหตุผลไม่สามารถส่งตัวได้', mtError, [mbOK], 0);
            e_pay_cd.SetFocus;
            exit;
          end
          else
            VComment := FrmComment.Memo_comment.Lines.Text;
        finally
          FrmComment.Free;
        end;
      end;
    end;
  end;

l1 :

  S := 'select fn_pay_cd1 from fnm_pay where fn_pay_cd=''' + e_pay_cd.Text + ''' and show_sts = ''Y'' ';
  cds_check.CommandText := S;
  cds_check.Open;
  S := cds_check.FieldByName('fn_pay_cd1').AsString;
  cds_check.close;

  if trim(S) <> '001' then
  begin
    cds_check.close;
    cds_check.CommandText := 'select OP_ID_NO from opm_pt where op_hn=''' + e_hn_cd.Text + '''';
    cds_check.Open;
    try
      if Length(trim(cds_check.FieldByName('OP_ID_NO').AsString)) <> 13 then
      begin
        MessageDlg('ไม่มีเลขที่บัตรประชาชน', mtInformation, [mbOK], 0);
        // exit;
      end;
    finally
      cds_check.close;
    end;
  end;

  if trim(e_dep_cd.Text) = '' then
  begin
    MessageDlg('ค่า แผนก ต้องไม่ว่าง', mtError, [mbOK], 0);
    e_dep_cd.SetFocus;
    exit;
  end;

  if trim(e_pay_cd.Text) = '' then
  begin
    MessageDlg('ค่า ประเภทการใช้สิทธิ์ ต้องไม่ว่าง', mtError, [mbOK], 0);
    e_pay_cd.SetFocus;
    exit;
  end;

  if trim(lcb_assign_send.Text) = '' then
  begin
    MessageDlg('ค่า การพบแพทย์ ต้องไม่ว่าง', mtError, [mbOK], 0);
    lcb_specify_doctor.SetFocus;
    exit;
  end;

  if trim(lcb_specify_doctor.Text) = '' then
  begin
    MessageDlg('ค่า สร้างใบยาเพื่อ ต้องไม่ว่าง', mtError, [mbOK], 0);
    lcb_assign_send.SetFocus;
    exit;
  end;

  if (e_pay_cd.Text = 'ปก') then
  begin
    if (text_fn_amount.text = '') or (StrToInt(text_fn_amount.text) = 0) then
    begin
      ShowMessage('วงเงินต้องมากกว่า 0');
      text_fn_amount.SetFocus;
      exit;
    end;
  end;

  S := 'select fn_pay_cd1 from fnm_pay where fn_pay_cd=''' + e_pay_cd.Text + ''' and show_sts = ''Y'' ';
  cds_check.CommandText := S;
  cds_check.Open;
  S := cds_check.FieldByName('fn_pay_cd1').AsString;
  cds_check.close;

  if trim(S) <> '001' then
  begin
    if trim(e_ar_cd.Text) = '' then
    begin
      MessageDlg('ต้องระบุบริษัทด้วย', mtWarning, [mbOK], 0);
      e_ar_cd.SetFocus;
      exit;
    end;
  end;

  clearCheckbox_fnpay(99);
  EnableControl(p_assign, 99);   //checkbox สิทธิ์การรักษา

  DisableControl(p_assign, 1);
  ac_delete.Enabled := true;
  ac_insert.Enabled := true;
  ac_edit.Enabled := true;
  ac_cancel.Enabled := False;
  ac_post.Enabled := False;
  ac_save.Enabled := true;

  if dm_master.FinanceShowMessage(e_pay_cd.Text) then
  begin
    if FOldPTStatus = osAdd then
    begin
      cds_assign.Append;
      cds_assign.FieldByName('ID').AsInteger := Count;
    end
    else if FOldPTStatus = osEdit then
      cds_assign.Edit;

    cds_assign.FieldByName('pb_pay_cd').AsString := e_pay_cd.Text;
//    cds_assign.FieldByName('pb_dep_cd').AsString := e_dep_cd.Text;

//    if xDep_cd = '' then
//    begin
//      cds_assign.FieldByName('pb_dep_cd').AsString := e_dep_cd.Text;
//      xDep_cd := e_dep_cd.Text;
//    end
//    else
//    begin
//      cds_assign.FieldByName('pb_dep_cd').AsString := xDep_cd;
//      e_dep_cd.Text := xDep_cd;
//    end


    if xSave_status = true then
    begin
      e_dep_cd.Text := xDep_cd;
      e_doctor_cd.Text := xDr_cd;
      cds_assign.FieldByName('pb_dep_cd').AsString := xDep_cd;
      cds_assign.FieldByName('pb_doctor_cd').AsString := xDr_cd;
    end
    else
    begin
         //แก้เรื่องหมอวิรัตนัด
//      xDr_cd_Appt := '';
//      xDep_cd_Appt := '';

      cds_assign.FieldByName('pb_dep_cd').AsString := e_dep_cd.Text;
      cds_assign.FieldByName('pb_doctor_cd').AsString := e_doctor_cd.Text;
      xDr_cd := e_doctor_cd.Text;
      xDep_cd := e_dep_cd.Text;
    end;

    if cxCheckBox10.Checked then
    begin
      accident_chk := True;
      RadioGroup1.Enabled := true;
      accident_index := RadioGroup1.ItemIndex;
    end;

    case accident_index of
      -1 : accident_flag := '';
       0  : accident_flag := 'F';
       1 : accident_flag := 'C';
    end;


//    cds_assign.FieldByName('pb_doctor_cd').AsString := e_doctor_cd.Text;
    cds_assign.FieldByName('accident').AsString := accident_flag;
    cds_assign.FieldByName('ar_cd').AsString := e_ar_cd.Text;
    dm_master.cds_specify_sts.Locate('PB_REC_DES', lcb_specify_doctor.Text, []);
    cds_assign.FieldByName('op_specify_sts').AsString := dm_master.cds_specify_sts.FieldByName('PB_REC_CD').AsString;
    dm_master.cds_assign_sts.Locate('PB_REC_DES', lcb_assign_send.Text, []);
    cds_assign.FieldByName('op_assign_sts').AsString := dm_master.cds_assign_sts.FieldByName('PB_REC_CD').AsString;
    cds_assign.FieldByName('pb_dep_des').AsString := e_dep_des.Text;
    cds_assign.FieldByName('pb_pay_des').AsString := e_pay_des.Text;
    cds_assign.FieldByName('pb_doctor_des').AsString := e_doctor_des.Text;
    cds_assign.FieldByName('ar_des').AsString := e_ar_des.Text;

//    cds_assign.FieldByName('ar_insur_cd').AsString := e_insure_cd.Text;
    cds_assign.FieldByName('INSUR_CODE').AsString := e_insure_cd.Text;
    cds_assign.FieldByName('ar_insur_des').AsString := e_insur_des.Text;

    if FOldPTStatus = osAdd then
    begin
      sPriority := sPriority+1;
      cds_assign.FieldByName('priority').AsInteger := sPriority;
    end;
//    else
//      cds_assign.FieldByName('priority').AsInteger             //เพิ่มลำดับ การส่งตัว

    cds_assign.FieldByName('fn_amount').AsString := text_fn_amount.Text;    //วงเงินประกัน

    cds_assign.FieldByName('op_specify_des').AsString := lcb_specify_doctor.Text;
    cds_assign.FieldByName('op_assign_des').AsString := lcb_assign_send.Text;
    cds_assign.FieldByName('pb_first_disease').AsString := m_first_disease.Text;

    cds_assign.FieldByName('Assign_check').AsBoolean := cbAssign.Checked;
    cds_assign.FieldByName('Evaluation_check').AsBoolean := cbEvaluation.Checked;
    cds_assign.FieldByName('Educate_check').AsBoolean := cbEducate.Checked;
    cds_assign.FieldByName('Consent_check').AsBoolean := cbConsent.Checked;
    cds_assign.FieldByName('OpdCurrentSummary_check').AsBoolean := cbOpdCurrentSummary.Checked;

    cds_assign.FieldByName('doctor_check').AsBoolean := cb_doctor.Checked;
    cds_assign.FieldByName('claim_opd_check').AsBoolean := cb_claim_opd.Checked;
    cds_assign.FieldByName('claim_er_check').AsBoolean := cb_claim_er.Checked;
    cds_assign.FieldByName('aia_group_check').AsBoolean := cb_aia_group.Checked;
    cds_assign.FieldByName('aia_month_check').AsBoolean := cb_aia_month.Checked;

    cds_assign.FieldByName('fn_pay_cd2_check').AsBoolean := chk_e_pay_cd(e_pay_cd.Text) = 'U';
    // หมายเหตุที่ส่งตัวตอนเช็คสิทธิ online ไม่ได้edit by art
    cds_assign.FieldByName('comment').AsString := VComment;
    VComment := '';

    cds_assign.Post;
    if FOldPTStatus = osAdd then
    begin
      Count := Count + 1;
    end;
  end;
  g_assign.Enabled := true;
  RadioGroup1.Enabled := false;
  FOldPTStatus := osNone;
  cds_assign.AfterScroll := cds_assignAfterScroll;
  // cb_doctor.Checked := false;
  // cb_claim_opd.Checked := false;
  // cb_claim_er.Checked := false;
  // cb_aia_group.Checked := false;
  // cb_aia_month.Checked := false;

  { try
    cds_temp.Close;
    cds_temp.CommandText := 'select fn_show_message from fnm_pay_show where pb_cmp_cd='+
    QtdStr(user.pb_cmp_cd, ' and fn_pay_cd=')+
    QtdStr(e_pay_cd.Text, ' and fn_sts='''' and fn_show_sts=''T''');
    cds_temp.Open;
    if not cds_temp.IsEmpty then
    begin
    if trim(cds_temp.FieldByName('fn_show_message').AsString)<>'' then
    ShowMessage(cds_temp.FieldByName('fn_show_message').AsString);
    end;
    finally
    cds_temp.Close;
    end; }

end;

procedure TOldPTReferFrm.ac_backExecute(Sender: TObject);
begin
  close;
end;

procedure TOldPTReferFrm.InsertRights;
var
  S: string;
begin
  S := 'INSERT INTO OPT_RIGTH ' + '(PB_CMP_CD, OP_HN, OP_NO_RIGTH, ' +
    'OP_RIGTH_NOT_USE, OP_RIGTH_AR, PB_USER_CREATE,  ' +
    'PB_USER_LAST, PB_USER_NOW) VALUES ' + '(''' + User.pb_cmp_cd + ''',''' +
    e_hn_cd.Text + ''',''' + NoRight + ''', ' + '''' + RightNotUse + ''',''' +
    sAr + ''',''' + frmLogin.e_user.Text + ''', ' + '''' +
    frmLogin.e_user.Text + ''',''' + frmLogin.e_user.Text + ''') ';
  cds_change.CommandText := S;
  cds_change.Execute;
end;

function TOldPTReferFrm.Gen_UC_COUPON_NO: integer;
var
  CommandsStr, CommandsStr1: TStringList;
  DTA: TDateTime;
  Visit, Assignx, A, i: integer;
  v: OleVariant;
begin
  // DTA := dm_master.GetDateTime;
  result := 0;
  try
    v := dm_reg.cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL',
        User.pb_cmp_cd, 'UC_COUPON', '']));
    v := trim(v[0]);
    // Visit := StrToInt(v);
    result := StrToInt(v);
  except
    result := 0;
  end;
end;

procedure TOldPTReferFrm.ChangeTeypShow(Sender: TObject);
begin
  FrmChangTypeTranfer := TFrmChangTypeTranfer.Create(self);
  try
    FrmChangTypeTranfer.ShowModal;

    if AddRightAuto = true then
    begin
      ac_postExecute(Sender);
      DoAdd;
      e_pay_cd.Text := sRight;
      e_pay_cd.ExitControl;
      e_ar_cd.Text := sAr;
      e_ar_cd.ExitControl;
      ac_postExecute(Sender);
    end;
  finally
    FrmChangTypeTranfer.Free;
  end;
end;

procedure TOldPTReferFrm.FormShow(Sender: TObject);
var
  cmp, dispaly: string;
begin
  cmp := 'select * from fnm_pay where show_sts = ''Y'' order by pb_rec_no';
  dispaly := XMLPath+'cds_pay.xml';
  dm_master.GetLookup( cmp, XMLPath+'cds_pay.xml', dm_master.cds_pay);

  xDep_cd := '';
  xDr_cd := '';
  xSave_status := false;

  accident_chk := false;
  accident_index := -1;

  EnableControl(p_assign, 99);

  DisableControl(p_assign, 1);
  ac_delete.Enabled := true;
  ac_insert.Enabled := true;
  ac_edit.Enabled := true;
  ac_cancel.Enabled := False;
  ac_post.Enabled := False;
  ac_save.Enabled := true;
  // ac_insertExecute(nil);

//  DoAdd;   ปิดไว้เพื่อใช้ checkbox    21/04/2564

  // visible for program nurse station
//  if (User.pb_cmp_cd <> '1') or (DefaultVAR.FOR_NURSE_STATION = 'Y') then
//  begin
    cbAssign.Visible := False;
    cbEvaluation.Visible := False;
    cbEducate.Visible := False;
    cbConsent.Visible := False;
    cbOpdCurrentSummary.Visible := False;
    cb_doctor.Visible := False;
    cb_claim_opd.Visible := False;
    cb_claim_er.Visible := False;
    cb_aia_group.Visible := False;
    cb_aia_month.Visible := False;
//  end;

  //ปิดไม่ให้ print เพื่อที่จะเก็บ user ที่ print
  {if (User.pb_cmp_cd = '1') then
    cbAssign.Visible := true;

  cbAssign.Checked := DefaultVAR.PRINT_OPD_CARD_X = 'Y';}

  cb_doctor.Visible := False;

  if DefaultVAR.CLINIC_PRANA <> 'Y' then
    ChangeTeypShow(Sender); // เลือกมีประกันหรือไม่

  // e_package.Enabled := false;
end;

procedure TOldPTReferFrm.ac_saveExecute(Sender: TObject);
var
  CommandsStr, CommandsStr1: TStringList;
  Nurse_Price, Cmp, S: string;
  WStr: String;
  DT: TDateTime;
  Visit, Assignx, A, i: integer;
  sec_cmp, sec, FNEW, StrA: string;
  SentTo_cd: string;
  HNData: THNData;
  MISC: TMISC;
  DOC: TDOC;
  P: PChar;
  H: THandle;
  v: OleVariant;
  Nurse: TStringList;
  Assignxs: TList<TAssign>;
  Assignw: TAssign;
  Que, s1: string;
  dep, print_dep: string;
  Coupon_NO: integer;

  { procedure ANurse(Nu: TStringList; CD: String);
    var
    ic: integer;
    begin
    //Result := '';
    for ic := 0 to Nu.Count-1 do
    begin
    if CD=Trim(Nu[ic]) then
    begin
    Exit;
    end;
    end;
    cmp := 'insert into fnt_op_keep('+
    'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
    'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
    'FN_CD, FN_AMT, '+
    ' FN_DISC_AMT, '+
    'FN_SERVCHR_AMT, '+
    'PB_USER_CREATE, PB_USER_NOW) values ('+
    QtdStr(user.pb_cmp_cd)+
    ' current date, current time, '+
    QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', DT))+
    QtdStr(Visit)+
    QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', DT))+
    QtdStr(Assignx)+
    QtdStr(e_hn_cd.Text)+
    QtdStr(user.pb_cmp_cd)+QtdStr(user.pb_cmp_cd)+
    QtdStr(DefaultNurse.Nurse_cd)+
    QtdStr(DefaultNurse.Nurse_Price)+
    QtdStr(0)+
    QtdStr(0)+
    QtdStr(user.pb_user_cd)+
    QtdStr(user.pb_user_cd, ')');
    CommandsStr.Add(cmp);
    end; }
  procedure InsertForDrugbank;
  begin
    cds_change.CommandText := 'INSERT INTO PBT_PATIENT_QUEUE(' + 'PB_CMP_CD,' +
      'OP_VT_DATE,' + 'OP_VT_NO,' + 'OP_ASGN_DATE,' + 'OP_ASGN_NO,' +
      'PB_DEP_CD,' + 'PB_CT_CD,' + 'PB_QUEUE_NO,' + 'PB_QUEUE_DATETIME,' +
      'OP_HN,' + 'OP_HN_LOCAL,' + 'PB_CT_STS_CD,' + 'PB_USER_CREATE,' +
      'PB_USER_LAST,' + 'PB_USER_NOW) VALUES(' + QuotedStr(User.pb_cmp_cd)
      + ',' + QuotedStr(FormatDateTime('yyyy-mm-dd', DT)) + ',' + IntToStr
      (Visit) + ',' + QuotedStr(FormatDateTime('yyyy-mm-dd', DT))
      + ',' + IntToStr(Assignx) + ',' + QuotedStr(DefaultVAR.Q_PHARDEPART)
      + ',' + QuotedStr(DefaultVAR.Q_PHARCOUNTER) + ',' + QuotedStr(Que)
      + ',' + 'CURRENT TIMESTAMP,' + QuotedStr(e_hn_cd.Text)
      + ',' + QuotedStr(e_local_hn_cd.Text) + ',' + QuotedStr('PHARSTS01')
      + ',' + QuotedStr(User.pb_user_cd) + ',' + QuotedStr(User.pb_user_cd)
      + ',' + QuotedStr(User.pb_user_cd) + ');';
    cds_change.Execute;

    cds_change.CommandText := ' UPDATE OPT_ASSIGN SET ' +
      ' OP_DISCHARGE_DATE = CURRENT TIMESTAMP ' + ' WHERE PB_CMP_CD = ' +
      QuotedStr(User.pb_cmp_cd) + ' AND OP_VT_DATE = ' + QuotedStr
      (FormatDateTime('yyyy-mm-dd', DT)) + ' AND OP_VT_NO = ' + IntToStr
      (Visit) + ' AND OP_ASGN_DATE = ' + QuotedStr
      (FormatDateTime('yyyy-mm-dd', DT)) + ' AND OP_ASGN_NO = ' + IntToStr
      (Assignx);
    cds_change.Execute;

  end;

  function ANurse(CD: String): string;
  var
    ic: integer;
  begin
    result := '';
    cds_accept.close;
    cds_accept.CommandText :=
      'select fn_fee_amt, fn_cd from fnm_pay where fn_pay_cd=''' + CD + ''' and show_sts = ''Y'' ';
    cds_accept.Open;

    if not cds_accept.IsEmpty then
    begin
      if (cds_accept.FieldByName('fn_cd').AsString) <> '' then
      begin
        DefaultPRT.BUSINESSUNIT := Get_BU_From_Dep_Opd(e_hn_cd.Text, User.pb_cmp_cd, Assignx, DT, dm_master.socket_conn);
        result := 'insert into fnt_op_keep(' +
          'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, ' +
          'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, ' +
          'FN_CD, FN_AMT, ' + ' FN_DISC_AMT, ' + 'FN_SERVCHR_AMT, ' +
          'PB_USER_CREATE, PB_USER_NOW,PB_BU_CD) values (' + QtdStr
          (User.pb_cmp_cd) + ' current date, current time, ' + QtdStr
          (FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Visit) + QtdStr
          (FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Assignx)
          + QtdStr(e_hn_cd.Text) + QtdStr(User.pb_cmp_cd) + QtdStr
          (User.pb_cmp_cd) + QtdStr(cds_accept.FieldByName('fn_cd')) + QtdStr
          (cds_accept.FieldByName('fn_fee_amt')) + QtdStr(0) + QtdStr(0)
          + QtdStr(User.pb_user_cd) + QtdStr(User.pb_user_cd) + QtdStr
          (DefaultPRT.BUSINESSUNIT, ')');
        CommandsStr.Add(result);
      end;
    end;

    cds_accept.close;
  end;

  procedure DefaultNurse(CD: String);
  var
    ic: integer;
    Code: string;
    result: string;
    v: OleVariant;
  begin
    result := '';
    DefaultPRT.BUSINESSUNIT := Get_BU_From_Dep_Opd(e_hn_cd.Text, User.pb_cmp_cd, Assignx, DT, dm_master.socket_conn);
    cds_accept.close;
    cds_accept.CommandText :=
      'select fn_pay_cd2 from fnm_pay where fn_pay_cd=''' + CD + ''' and show_sts = ''Y'' ';
    cds_accept.Open;
    Code := cds_accept.FieldByName('fn_pay_cd2').AsString;
    cds_accept.close;
    cds_code.close;
    cds_code.CommandText := 'select fn_cd, fn_amt from FNM_DEFAULT_PAID where pb_cmp_cd=''' +
      User.pb_cmp_cd + ''' and fn_pay_cd=''' + Code + ''' and fn_sts=''''';
    cds_code.Open;
    while not cds_code.Eof do
    begin
      result := 'insert into fnt_op_keep(' +
        'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, ' +
        'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, ' +
        'FN_CD, FN_AMT, ' + 'FN_DISC_AMT, ' + 'FN_SERVCHR_AMT, ' +
        'PB_USER_CREATE, PB_USER_NOW,PB_BU_CD) values (' + QtdStr
        (User.pb_cmp_cd) + ' current date, current time, ' + QtdStr
        (FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Visit) + QtdStr
        (FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Assignx) + QtdStr
        (e_hn_cd.Text) + QtdStr(User.pb_dep_cd) + QtdStr(User.pb_cmp_cd)
        + QtdStr(cds_code.FieldByName('fn_cd')) + QtdStr
        (cds_code.FieldByName('fn_amt')) + QtdStr(0) + QtdStr(0) + QtdStr
        (User.pb_user_cd) + QtdStr(User.pb_user_cd) + QtdStr
        (DefaultPRT.BUSINESSUNIT, ')');
      CommandsStr.Add(result);
      cds_code.Next;
    end;
    cds_code.close;
    cds_accept.close;
  end;

  function sumDefaultNurse(CD: String): string;
  var
    ic: integer;
    Code: string;
//    result: string;
    v: OleVariant;
    vprice: double;
    pay_code: string;
  begin
    result := '';
    vprice := 0;

    try
      cds_assign.First;
      cds_assign.DisableControls;
//      while not cds_assign.Eof do
//      begin

      cds_accept.close;
      cds_accept.CommandText := 'select fn_pay_cd2 from fnm_pay where fn_pay_cd=''' + cds_assign.FieldByName('pb_pay_cd').AsString + ''' and show_sts = ''Y'' ';
      cds_accept.Open;
      Code := cds_accept.FieldByName('fn_pay_cd2').AsString;
      cds_accept.close;

      cds_code.CommandText := 'select fn_pay_cd,sum(fn_amt) xsum from FNM_DEFAULT_PAID where pb_cmp_cd=''' +
        User.pb_cmp_cd + ''' and fn_pay_cd = (''' + code + ''') and fn_sts='''' group by fn_pay_cd ';
      cds_code.Open;

//      cds_code.First;
//      while not cds_code.eof do
//      begin
//        if vprice < cds_code.FieldByName('xsum').AsFloat then
//        begin
          vprice := cds_code.FieldByName('xsum').AsFloat;
          result := cds_assign.FieldByName('pb_pay_cd').AsString;//cds_code.FieldByName('fn_pay_cd').AsString;
//          pay_code := cds_assign.FieldByName('pb_pay_cd').AsString;
//        end;
//        cds_code.Next;
//      end;

      cds_code.close;
//      cds_assign.Next;
//      end;
    except
      cds_assign.EnableControls;
    end;
  end;

  procedure AutoInsertName;
  var
    H: THandle;
    OP_NAME, op_sname, op_name_eng, op_sname_eng: string;
  begin
    H := FindWindow(PChar('ThunderRTForm'), PChar('Thai Romanization 1.4'));
    if H = 0 then
    begin
      exit;
    end;
    cds_temp.close;
    cds_temp.CommandText :=
      'select op_name, op_sname, op_name_eng, op_sname_eng from opm_pt where op_hn='
      + QtdStr(HN, '');
    cds_temp.Open;
    OP_NAME := cds_temp.FieldByName('op_name').AsString;
    op_sname := cds_temp.FieldByName('op_sname').AsString;
    op_name_eng := cds_temp.FieldByName('op_name_eng').AsString;
    op_sname_eng := cds_temp.FieldByName('op_sname_eng').AsString;
    cds_temp.close;
    if trim(op_name_eng) = '' then
    begin
      // H := FindWindow(Pchar('ThunderRTForm'), PChar('Thai Romanization 1.4'));
      // if H=0 then
      // begin
      // exit;
      // end;
      op_name_eng := dm_master.GetThaiToENG(trim(OP_NAME));
      op_sname_eng := dm_master.GetThaiToENG(trim(op_sname));
      if trim(op_name_eng) <> '' then
      begin
        cds_temp.close;
        cds_temp.CommandText := 'update opm_pt set op_name_eng=' + QtdStr
          (op_name_eng, ', op_sname_eng=') + QtdStr(op_sname_eng,
          ' where op_hn=') + QtdStr(HN, '');
        cds_temp.Execute;
      end;
    end;
  end;

  procedure SetConsent;
  begin
    cds_temp.close;
    cds_temp.CommandText :=
      'update opm_pt_local set op_consent=''T'' ' + 'where pb_cmp_cd=' + QtdStr
      (User.pb_cmp_cd, ' ') + ' and op_hn=' + QtdStr(HN, '');
    cds_temp.Execute;
  end;

  procedure SetEducate;
  begin
    cds_temp.close;
    cds_temp.CommandText :=
      'update opm_pt_local set op_educate=''T'' ' + 'where pb_cmp_cd=' + QtdStr
      (User.pb_cmp_cd, ' ') + ' and op_hn=' + QtdStr(HN, '');
    cds_temp.Execute;
  end;

  procedure SetEvaluation;
  begin
    cds_temp.close;
    cds_temp.CommandText :=
      'update opm_pt_local set op_evaluation=''T'' ' + 'where pb_cmp_cd=' +
      QtdStr(User.pb_cmp_cd, ' ') + ' and op_hn=' + QtdStr(HN, '');
    cds_temp.Execute;
  end;

  procedure SetOpdCurrentSummerry;
  begin
    cds_temp.close;
    cds_temp.CommandText :=
      'update opm_pt_local set OP_OPD_CUR_SUM=''T'' ' + 'where pb_cmp_cd=' +
      QtdStr(User.pb_cmp_cd, ' ') + ' and op_hn=' + QtdStr(HN, '');
    cds_temp.Execute;
  end;

  function Check_print_coupon(pb_cmp_cd, HN: string; vtdate: TDateTime;
    Vtno: integer): boolean;
  begin
    result := False;
    cds_check.close;
    cds_check.CommandText := 'select * from opt_visit_con ' +
      'where pb_cmp_cd = ''' + pb_cmp_cd + ''' and op_hn = ''' + HN +
      ''' and op_vt_date = ''' + FormatDateTime('YYYY-MM-DD 00:00:00', vtdate)
      + ''' ' + 'and op_vt_no = ' + IntToStr(Vtno) + ' ';
    cds_check.Open;
    if not cds_check.IsEmpty then
      result := true;
  end;

  procedure Call_Check_SSO_List_DLL(id13: string);
  begin // id13
    Ptdata(PChar(User.pb_cmp_cd), PChar(id13), PChar(e_hn_cd.Text),
      PChar(e_hn_des.Text), PChar(IntToStr(Assignw.VisitNo)),
      PChar(DateToStr(Assignw.VisitDate)), PChar(User.pb_user_cd),
      PChar(User.pb_user_cd), PChar(User.pb_user_cd));
    OpenFormBlend;
    OpenForm;
  end;

  procedure AddTo_OPM_PT_Extend(Ghn, Oparcodedefault: string);
  begin
    cds_check.close;
    cds_check.CommandText := 'select op_hn from OPM_PT_EXTEND ' +
      'where op_hn = '''+Ghn+''' ';
    cds_check.Open;
    if cds_check.IsEmpty then
    begin
    cds_temp.close;
    cds_temp.CommandText :=
      'insert into OPM_PT_EXTEND(op_hn,op_ar_code_default)values('''+Ghn+''','''+Oparcodedefault+''') ';
    cds_temp.Execute;
    end
    else
    begin
    cds_temp.close;
    cds_temp.CommandText :=
      'update OPM_PT_EXTEND set op_ar_code_default = '''+Oparcodedefault+''' where op_hn = '''+Ghn+''' ';
    cds_temp.Execute;
    end;
  end;

  function CheckDrViritAppt(pb_cmp_cd, Ghn: string; am_xstart: TDateTime): boolean;
  begin
    result := false;
    cds_check.close;
    cds_check.CommandText := 'select count(*) countappt from AMT_HEAD '
      +'where pb_cmp_cd = '''+pb_cmp_cd+''' and op_hn = '''+Ghn+''' and am_by_dr_cd = ''341111'' '
      +'and date(am_xstart) = '''+FormatDateTime('YYYY-MM-DD', am_xstart)+''' ';
    cds_check.Open;
    if cds_check.FieldByName('countappt').AsInteger > 0 then
      result := true;
  end;

var
  CheckClam: boolean;
  Count_ins_coupon: boolean;
  fnpaycode: string;
  Onecomepay: boolean;
  suserFullname:string;
  //เช็คว่ามีการนัดจากหมอวิรัตน์
//  DrViritAppt: boolean;

label l1;
begin
  fnpaycode := '';
  Count_ins_coupon := False;
  CheckClam := False;
  ac_save.Enabled := False;
//  xSave_status := true;
  try


    if DefaultVAR.FOR_CLINIC <> 'Y' then //clinic ไม่ต้องใส่สิทธิ์เงินสดต่อท้าย
    begin
      //เช็คสิทธิ์เงินสด ถ้าไม่มีให้ใส่ต่อท้าย ให้มีเงินสดทุกราย
      if not cds_assign.Locate('pb_pay_cd', '1', []) then
      begin
        xSave_status := true;
        cxCheckBox1.Checked := true;
  //      cxCheckBox1Click(sender);
        ac_postExecute(Sender);
      end;
    end;

    //-------------------------------------------------------------------------------


    // if
    // frmLogin.e_user.Text := (user.pb_user_cd);
    frmLogin.e_user.Text := '';
    // frmLogin.e_password.Text :=  (user.pb_user_pwd);
    frmLogin.e_password.Text := '';
    AutoInsertName;

    if frmLogin.ShowModal = mrCancel then
      exit;

    suserFullname := userFullname(cds_check, User.pb_cmp_cd, frmLogin.e_user.Text);

    //เช็คว่ามีการนัดจากหมอวิรัตน์
//    DrViritAppt := false;


//    if (cds_assign.FieldByName('pb_doctor_cd').AsString = '341111') and (Timeof(dm_master.GetDateTime) < EncodeTime(8, 0, 0, 0)) then
//    //(formatdatetime('HH.MM', dm_master.GetDateTime) < EncodeTime(8, 0, 0, 0)) then
//      DrViritAppt := CheckDrViritAppt(User.pb_cmp_cd, e_hn_cd.Text, dm_master.GetDateTime);

    with dm_reg do
    begin
      // DT := GetDateTimeFromServer(dm_master.socket_conn);

      //เช็คว่ามีการนัดจากหมอวิรัตน์
     { if DrViritAppt then
      begin
        if (Timeof(dm_master.GetDateTime) < EncodeTime(7, 0, 0, 0)) then
          DT := IncHour(dm_master.GetDateTime, 2)
        else
        if (Timeof(dm_master.GetDateTime) < EncodeTime(8, 0, 0, 0)) then
          DT := IncHour(dm_master.GetDateTime);
      end
      else }
        DT := dm_master.GetDateTime;

      v := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', User.pb_cmp_cd, 'VISIT', '']));
      v := trim(v[0]);
      Visit := StrToInt(v);
      CommandsStr := TStringList.Create;
      CommandsStr1 := TStringList.Create;

      Cmp :=
        'insert into opt_visit(pb_cmp_cd, op_hn, op_hn_local, op_vt_date, op_vt_no,'
        + 'op_vt_time, pb_user_create, ' + // op_new_sts, '+
        'pb_user_last, pb_user_now, REFER_CODE, REFER_HCODE' + ')values(' + QtdStr(User.pb_cmp_cd)
        + QtdStr(e_hn_cd.Text) + QtdStr(e_local_hn_cd.Text) + QtdStr
        (FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Visit) + QtdStr
        (FormatDateTime('hh:mm:ss', DT)) + QtdStr(frmLogin.e_user.Text)
        + QtdStr(frmLogin.e_user.Text) + QtdStr(frmLogin.e_user.Text)+ QtdStr(trim(t_ref_no.Text))+QtdStr(trim(t_hcode.Text), ')');
      CommandsStr.Add(Cmp);

      // ChkAuthen_code := 'UCS'; เก็บข้อมูลคูปอง UC
      { if (CouponAge >= 12) and (CouponAge <= 60) and (ChkAuthen_code = 'UCS') and (ChkAuthenHos_cd = '11583') and (DefaultPRT.PRINT_COUPON = 'Y')
        and (cds_assign.FieldByName('fn_pay_cd2_check').AsBoolean = true) then
        begin
        Coupon_NO := Gen_UC_COUPON_NO;
        Cmp :=
        'insert into opt_visit_con(pb_cmp_cd, op_hn, op_vt_date, op_vt_no,'
        + 'op_uc_num, pb_user_create, '
        +'pb_user_last, pb_user_now' + ')values '
        +'(' + QtdStr(User.pb_cmp_cd)
        + QtdStr(e_hn_cd.Text) + QtdStr(FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Visit)
        +''+IntToStr(Coupon_NO)+', '
        + QtdStr(frmLogin.e_user.Text)
        + QtdStr(frmLogin.e_user.Text) + QtdStr(frmLogin.e_user.Text, ')');
        CommandsStr.Add(Cmp);
        end; }

      InsertRights; // เก็บข้อมูล ที่user ถามผู้ป่วยเกี่ยวกับสิทประกัน

      { if DefaultNurse.Nurse_EXCEPT<>'' then
        begin
        Nurse := TStringList.Create;
        Nurse.Delimiter := ',';
        Nurse.DelimitedText := DefaultNurse.Nurse_EXCEPT;
        end; }

      //check ค่าเหยียบแผ่นดิน

      fnpaycode := sumDefaultNurse('');
      Onecomepay := false;

      {try
        cds_assign.DisableControls;
        cds_assign.First;
        while not cds_assign.eof do
        begin
          cds_accept.close;
          cds_accept.CommandText :=
            'select fn_pay_cd2 from fnm_pay where fn_pay_cd=''' + cds_assign.FieldByName('pb_pay_cd').AsString + '''';
          cds_accept.Open;

          if check_DefaultNurse_price = '' then
            check_DefaultNurse_price := cds_accept.FieldByName('fn_pay_cd2').AsString
          else
            check_DefaultNurse_price := ''''+check_DefaultNurse_price+''''+','+''''+cds_accept.FieldByName('fn_pay_cd2').AsString+'''';

          cds_accept.close;
          cds_assign.Next;
        end;
      except
        cds_assign.EnableControls;
      end;}



      try
        cds_assign.DisableControls;
        // cds_assign.First;
        { cds_temp.Close;
          while not cds_assign.Eof do
          begin
          try
          cds_temp.CommandText := 'select fn_show_message from fnm_pay_show where pb_cmp_cd='+
          QtdStr(user.pb_cmp_cd, ' and fn_pay_cd')+
          QtdStr(cds_assign.FieldByName('pb_pay_cd').AsString, ' and fn_sts='''' and fn_show_sts=''T''');
          cds_temp.Open;
          if not cds_temp.IsEmpty then
          begin
          if trim(cds_assign.FieldByName('fn_show_message').AsString)<>'' then
          ShowMessage(cds_assign.FieldByName('fn_show_message').AsString);
          end;
          finally
          cds_temp.Close;
          end;
          end; }

        cds_assign.First;
        MISC.App := application;
        MISC.RemoteServer := dm_master.socket_conn;
        MISC.User := User;
        MISC.self := self;
        Assignxs := TList<TAssign>.Create;
        e_dep_cd.OnExit := nil;

        while not cds_assign.Eof do
        begin
          // ChkAuthen_code := 'UCS'; เก็บข้อมูลคูปอง UC
          if (CouponAge >= 12) and (CouponAge <= 59) and
            (ChkAuthen_code = 'UCS') and (ChkAuthenHos_cd = '11583') and
            (DefaultPRT.PRINT_COUPON = 'Y') and
            (cds_assign.FieldByName('fn_pay_cd2_check').AsBoolean = true) and
            (Count_ins_coupon = False) then
          begin
            Coupon_NO := Gen_UC_COUPON_NO;
            Cmp :=
              'insert into opt_visit_con(pb_cmp_cd, op_hn, op_vt_date, op_vt_no,'
              + 'op_uc_num, pb_user_create, ' + 'pb_user_last, pb_user_now' +
              ')values ' + '(' + QtdStr(User.pb_cmp_cd) + QtdStr(e_hn_cd.Text)
              + QtdStr(FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr
              (Visit) + '' + IntToStr(Coupon_NO) + ', ' + QtdStr
              (frmLogin.e_user.Text) + QtdStr(frmLogin.e_user.Text) + QtdStr
              (frmLogin.e_user.Text, ')');
            CommandsStr.Add(Cmp);
            Count_ins_coupon := true;
          end;

          if cds_assign.FieldByName('claim_opd_check').AsBoolean = true then
            CheckClam := true;

          v := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', User.pb_cmp_cd, 'ASSIGN', '']));
          v := trim(v[0]);
          Assignx := StrToInt(v);
          cds_change.CommandText := 'select em_cmp_cd, pb_sec_cmp_cd, pb_sec_cd, pb_dep_cd, pb_dep_cmp_cd, '
            + 'em_cd from emm_employee where em_cmp_cd=' + QtdStr(User.pb_cmp_cd, ' and em_cd=') + QtdStr(cds_assign.FieldByName('pb_doctor_cd'), ' and EM_TYPE=''D''');

          cds_change.Data := cds_change.DataRequest(cds_change.CommandText);
          DOC.pb_sec_cmp_cd := PChar(cds_change.FieldByName('pb_sec_cmp_cd').AsString);
          DOC.pb_sec_cd := PChar(cds_change.FieldByName('pb_sec_cd').AsString);
          DOC.pb_dep_cd := PChar(cds_change.FieldByName('pb_dep_cd').AsString);
          DOC.pb_dep_cmp_cd := PChar(cds_change.FieldByName('pb_dep_cmp_cd').AsString);
          DOC.em_cd := PChar(cds_change.FieldByName('em_cd').AsString);
          DOC.em_cmp_cd := PChar(cds_change.FieldByName('em_cmp_cd').AsString);
          dep := trim(cds_assign.FieldByName('PB_DEP_CD').AsString);
          Cmp := 'insert into opt_assign(pb_cmp_cd, op_hn,op_hn_local,op_vt_date, op_vt_no,' +
            'op_asgn_date, op_asgn_no, op_asgn_time, ' +
            'OP_CHIEF, PB_DEP_CD, PB_DEP_CMP_CD, ' +
            'DR_CD, DR_CMP_CD, OP_SEND_STS, ' +
            'OP_SPECIFY_DR_STS, AR_CODE, insur_code, fn_pay_cd,fn_amount,' +
            'MK_PACK_CD, pb_sec_cmp_cd, pb_sec_cd, ' +
            'accident, '+
{$IFDEF SERIAL}
          'pb_frm_cd, pb_frm_stamp, pb_frm_type, pb_now_cd, pb_now_stamp, pb_now_type, ' +
{$ENDIF}
          'pb_user_create, pb_user_last, pb_user_now, pb_device' + ')values(' + QtdStr
            (User.pb_cmp_cd) + QtdStr(e_hn_cd.Text) + QtdStr
            (e_local_hn_cd.Text) + QtdStr(FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Visit) +

            QtdStr(FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Assignx)
            + QtdStr(FormatDateTime('hh:mm:ss', DT)) +

            QtdStr(cds_assign.FieldByName('pb_first_disease')) + QtdStr(cds_assign.FieldByName('PB_DEP_CD')) +
          // QtdStr(DOC.pb_dep_cmp_cd)+
            QtdStr(User.pb_cmp_cd) +

            QtdStr(cds_assign.FieldByName('pb_doctor_cd')) + QtdStr(DOC.em_cmp_cd) + QtdStr(cds_assign.FieldByName('op_assign_sts')) +

            QtdStr(cds_assign.FieldByName('op_specify_sts')) + QtdStr(cds_assign.FieldByName('ar_cd')) + QtdStr(cds_assign.FieldByName('INSUR_CODE')) + QtdStr//insru
//            (cds_assign.FieldByName('ar_insur_cd')) + QtdStr//insru
            (cds_assign.FieldByName('pb_pay_cd')) +
            //QtdStr(cds_assign.FieldByName('fn_amount'))+

            ''+FormatFloat('0', cds_assign.FieldByName('fn_amount').AsFloat)+', '+

            QtdStr(cds_assign.FieldByName('mk_package_cd')) + QtdStr(DOC.pb_sec_cmp_cd) + QtdStr(DOC.pb_sec_cd) +
            QtdStr(cds_assign.FieldByName('accident')) +
{$IFDEF SERIAL}
          QtdStr(User.pb_dep_cd) + QtdStrDateTime() + QtdStr('DEPART') + QtdStr(cds_assign.FieldByName('PB_DEP_CD')) + QtdStrDateTime() + QtdStr('DEPART') +
{$ENDIF}
          QtdStr(frmLogin.e_user.Text) + QtdStr(frmLogin.e_user.Text) + QtdStr(frmLogin.e_user.Text, ',''HIS_ALL_PC'')');
          CommandsStr.Add(Cmp);

          try
          // เก็บข้อมูล ส่งตัวแบบตรวจสอบสิทธิ online ไม่ได้ edit by art
            if trim(cds_assign.FieldByName('comment').AsString) <> '' then
            begin
              Cmp := 'insert into opt_assign_rigth ' + '(pb_cmp_cd, op_hn, ' +
                'op_vt_date, op_vt_no,op_asgn_date, ' +
                'op_asgn_no, op_pay_cd, comment, ' +
                'pb_user_create, pb_user_last, pb_user_now' + ')values(' + QtdStr(User.pb_cmp_cd) + QtdStr(e_hn_cd.Text) + QtdStr(FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Visit)
                + QtdStr(FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Assignx) + QtdStr(cds_assign.FieldByName('pb_pay_cd')) + QtdStr(cds_assign.FieldByName('comment')) +
                QtdStr(frmLogin.e_user.Text) + QtdStr(frmLogin.e_user.Text) + QtdStr(frmLogin.e_user.Text, ')');
              CommandsStr.Add(Cmp);

              reg_sent_sso_alert('หน้าส่งตัวผู้ป่วย' ,User.pb_cmp_des, e_hn_des.Text ,e_hn_cd.Text, suserFullname,
                FormatDateTime('dd/mm/yyyy', DT), IntToStr(Visit),
                FormatDateTime('dd/mm/yyyy', DT), IntToStr(Assignx),
                cds_assign.FieldByName('pb_pay_des').AsString, cds_assign.FieldByName('comment').AsString,
                'https://ntfy.sh/reg_sent_sso_alert');
            end;
          except

          end;

          // ----------------------------------------------------------------------------------
{$IFDEF SERIAL}
          Cmp := 'insert into PBT_PATIENT_MOVE(' +
            'pb_cmp_cd, OP_VT_DATE, OP_VT_NO, ' +
            'OP_ASGN_DATE, OP_ASGN_NO, PB_FRM_TYPE, ' +
            'PB_FRM_CD, PB_NOW_TYPE, PB_NOW_CD, ' + 'PB_FRM_STAMP) ' +
            'values ( ' + QtdStr(User.pb_cmp_cd) + QtdStr
            (FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Visit) +

            QtdStr(FormatDateTime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(Assignx)
            + QtdStr('DEPART') +

            QtdStr(User.pb_dep_cd) + QtdStr('DEPART') + QtdStr
            (cds_assign.FieldByName('PB_DEP_CD')) + QtdStrDateTime(')');

          CommandsStr.Add(Cmp);
{$ENDIF}
          dm_master.cds_dr.Filter := 'em_cd=' + QtdStr(cds_assign.FieldByName('pb_doctor_cd'), '');
          dm_master.cds_dr.Filtered := true;
          HNData.dr_cmp_cd := PChar(dm_master.cds_dr.FieldByName('em_cmp_cd').AsString);
          dm_master.cds_dr.Filtered := False;

          HNData.DatetimeA := DT;
          HNData.pack_cd := PChar(cds_assign.FieldByName('mk_package_cd').AsString);
          HNData.HN := PChar(e_hn_cd.Text);
          HNData.IP_AN := PChar('');
          HNData.DR_CD := PChar(cds_assign.FieldByName('pb_doctor_cd').AsString);
          HNData.pb_dep_cd := PChar(User.pb_dep_cd);
          HNData.pb_dep_cmp_cd := PChar(User.pb_dep_cd);
          HNData.VT.vt_date := DT;
          HNData.VT.asgn_date := DT;
          HNData.VT.vt_no := Visit;
          HNData.VT.asgn_no := Assignx;

          { if DefaultNurse.Nurse_EXCEPT<>'' then
            begin
            ANurse(Nurse, cds_assign.FieldByName('pb_pay_cd').AsString);
            end; }

          { if DefaultNurse.Nurse_s<>'' then
            begin
            ANurse(Nurse, cds_assign.FieldByName('pb_pay_cd').AsString);
            end; }
          // ANurse(cds_assign.FieldByName('pb_pay_cd').AsString);
          { if DefaultHN.DefaultFinance='Y' then
            begin
            // 'select op_hn where pb_cmp_cd='''+user.pb_cmp_cd
            cds_accept.Close;
            cds_accept.CommandText := 'select op_hn from opt_visit where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and op_hn=')+
            QtdStr(e_hn_cd.Text, ' and op_vt_date=')+QtdBDMY_WO_TIME(DT, ' and op_vt_no=')+QtdStr(Visit, ' FETCH FIRST 1 ROW ONLY ');
            cds_accept.Open;
            try
            if cds_accept.IsEmpty then
            DefaultNurse(cds_assign.FieldByName('pb_pay_cd').AsString);
            finally
            cds_accept.Close;
            end;
            end; }
          Assignw := TAssign.Create;
          Assignw.GHN := e_hn_cd.Text;
          Assignw.VisitNo := Visit;
          Assignw.VisitDate := DT;
          Assignw.AssignNo := Assignx;
          Assignw.AssignDate := DT;
          Assignxs.Add(Assignw);
          if cb_checkup.Checked then
          begin
            P := dm_prinserver.DoCheckup(MISC, HNData, DOC, cds_assign.FieldByName('ar_cd').AsString);
            CommandsStr1.Delimiter := ';';
            CommandsStr1.DelimitedText := (P);
            Dispose(P);
          end;

          if CommandsStr <> nil then
          begin
            for i := 0 to CommandsStr.Count - 1 do
            begin
              cds_change.CommandText := CommandsStr[i];
              cds_change.DataRequest(cds_change.CommandText);
            end;
            CommandsStr.Clear;
          end;

          if CommandsStr1 <> nil then
          begin
            for i := 0 to CommandsStr1.Count - 1 do
            begin
              cds_change.CommandText := CommandsStr1[i];
              cds_change.DataRequest(cds_change.CommandText);
            end;
            CommandsStr1.Clear;
          end;

          if DefaultVAR.Q_PHARACTIVE then
          begin
            if trim(cds_assign.FieldByName('op_assign_sts').AsString) = 'ASGNSENDSTS1' then
            begin
              v := dm_master.cds_pro.DataRequest(VarArrayOf(['GENARATE_Q', User.pb_cmp_cd, DefaultVAR.Q_PHARDEPART, DefaultVAR.Q_PHARCOUNTER]));
              Que := v[0];
              s1 := StrPas(StrScan(PChar(Que), '-'));
              Que := StringReplace(Que, s1, '', [rfReplaceAll]);
              InsertForDrugbank;
            end;
          end;

          if ((DefaultHN.DefaultFinance = 'Y') and (Onecomepay = false)) then
          begin
             if cds_assign.FieldByName('pb_pay_cd').AsString = fnpaycode then
             begin
                DefaultNurse(cds_assign.FieldByName('pb_pay_cd').AsString);
                Onecomepay := true;
             end;
            {cds_accept.close;
            cds_accept.CommandText :=
              'select op_hn from opt_assign where pb_cmp_cd=' + QtdStr
              (User.pb_cmp_cd, ' and op_hn=') + QtdStr(e_hn_cd.Text,
              ' and op_vt_date=') + QtdBDMY_WO_TIME(DT, ' and op_vt_no=')
              + QtdStr(Visit, ''); // ' FETCH FIRST 1 ROW ONLY ');
            cds_accept.Open;
            try
              if cds_accept.RecordCount = 1 then
                DefaultNurse(cds_assign.FieldByName('pb_pay_cd').AsString);
            finally
              cds_accept.close;
            end;}
          end;
          cds_assign.Next;
        end;

        // CommandsStr.Clear;
        cds_assign.First;
        Cmp := 'update opm_pt_local set op_card_sts=''SENDTO'', op_opd_card_date=' +QtdBDMY_WO_TIME(DT) + ' op_opd_card_time=' + QtdBDMY_WO_DATE(DT)
          + ' op_dep_cd=' + QtdStr(cds_assign.FieldByName('pb_dep_cd').AsString) + 'pb_right_cd=' + QtdStr(cds_assign.FieldByName('pb_pay_cd').AsString)
          + 'op_new_sts=' + QtdStr(TRANFER.NEW, ' where op_hn=') + QtdStr(e_hn_cd.Text, ' and op_hn_local=') + QtdStr(e_local_hn_cd.Text,' and pb_cmp_cd=') + QtdStr(User.pb_cmp_cd, '');
        CommandsStr.Add(Cmp);

        Cmp := 'update opm_pt set FN_PAY_CD3=' + QtdStr(cds_assign.FieldByName('pb_pay_cd').AsString) +
          'pb_user_last=pb_user_now , pb_user_now=''' +
        // user.pb_user_cd+''' where op_hn='+QtdStr(e_hn_cd.Text, ' ');
          frmLogin.e_user.Text + ''' where op_hn=' + QtdStr(e_hn_cd.Text, ' ');
        CommandsStr.Add(Cmp);

        for i := 0 to CommandsStr.Count - 1 do
        begin
          cds_change.CommandText := CommandsStr[i];
          cds_change.DataRequest(cds_change.CommandText);
        end;

        AddTo_OPM_PT_Extend(e_hn_cd.Text, cds_assign.FieldByName('ar_cd').AsString);     //เก็บเพื่อใช้ในการส่งตัวครั้งต่อไปใน OPM_PT_EXTEND


        { if DefaultVAR.Q_PHARACTIVE then
          begin
          if  trim(cds_assign.FieldByName('op_assign_sts').AsString)='ASGNSENDSTS1' then
          begin
          V := dm_master.cds_pro.DataRequest(VarArrayOf(['GENARATE_Q', user.pb_cmp_cd, DefaultVAR.Q_PHARDEPART, DefaultVAR.Q_PHARCOUNTER]));
          Que := V[0];
          s1 := StrPas(StrScan(PChar(Que), '-'));
          Que := StringReplace(Que, s1, '', [rfReplaceAll]);
          InsertForDrugbank;
          end;
          end;
          if CommandsStr1<>nil then
          for i:=0 to CommandsStr1.Count-1 do
          begin
          cds_change.CommandText := CommandsStr1[i];
          cds_change.DataRequest(cds_change.CommandText);
          end; }
        { for Assignw in Assignxs do
          begin
          dm_prinserver.PrintAssign(user.pb_cmp_cd,
          Assignw.GHN,
          Assignw.VisitNo,
          Assignw.VisitDate,
          Assignw.AssignNo,
          Assignw.AssignDate,'reg_assign.rtm', cb_preview.Checked, MainFrm.bb_option.Down);
          end; }

        // if cbAssign.Checked then
        {
          if cbAssign.Checked then
          if DefaultPRT.PRT_OPD_ASSIGN then
          begin
          print_dep := 'reg_assign_'+user.pb_cmp_cd+'_'+dep+'.rtm';
          if not FileExists(path+F_REPORT_PATH+print_dep) then
          begin
          print_dep := 'reg_assign.rtm';
          end;
          dm_prinserver.PrintSlip(user.pb_cmp_cd, Assignw.GHN, Assignw.VisitNo,
          Assignw.VisitDate, Assignw.AssignNo, Assignw.AssignDate,
          print_dep, cb_preview.Checked, MainFrm.bb_option.Down);
          //dm_prinserver.PrintSlip(user.pb_cmp_cd, Assignw.GHN, Assignw.VisitNo,
          //  Assignw.VisitDate, Assignw.AssignNo, Assignw.AssignDate,
          //  'reg_assign.rtm', cb_preview.Checked, MainFrm.bb_option.Down);
          end;

          if cbEvaluation.Checked then
          if DefaultPRT.PRT_OPD_EVALUATION then
          begin
          print_dep := 'reg_evaluation_'+user.pb_cmp_cd+'_'+dep+'.rtm';
          if not FileExists(path+F_REPORT_PATH+print_dep) then
          begin
          print_dep  := 'reg_evaluation.rtm';
          end;
          dm_prinserver.PrinteValuationForm(user.pb_cmp_cd, Assignw.GHN,
          Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
          Assignw.AssignDate, print_dep, cb_preview.Checked,
          MainFrm.bb_option.Down);
          end;

          if cbEducate.Checked then
          if DefaultPRT.PRT_OPD_EDUCATE then
          begin
          print_dep := 'reg_educate_'+user.pb_cmp_cd+'_'+dep+'.rtm';
          if not FileExists(path+F_REPORT_PATH+print_dep) then
          begin
          print_dep  := 'reg_educate.rtm';
          end;
          dm_prinserver.PrintEducateForm(user.pb_cmp_cd, Assignw.GHN,
          Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
          Assignw.AssignDate, print_dep, cb_preview.Checked,
          MainFrm.bb_option.Down);
          end;

          if cbOpdCurrentSummary.Checked then
          if DefaultPRT.PRT_OPD_CURRENT_SUMMERRY then
          begin
          print_dep := 'reg_CurrentSummary_'+user.pb_cmp_cd+'_'+dep+'.rtm';
          if FileExists(path+F_REPORT_PATH+print_dep) then
          begin
          dm_prinserver.PrintOpdCurrentSummaryForm(user.pb_cmp_cd, Assignw.GHN,
          Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
          Assignw.AssignDate, print_dep, cb_preview.Checked,
          MainFrm.bb_option.Down);
          end;
          end;

          if cbConsent.Checked then
          if DefaultPRT.PRT_OPD_CONSENT then
          begin
          SetConsent;
          dm_prinserver.PrinteConsent(user.pb_cmp_cd, Assignw.GHN,
          Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
          Assignw.AssignDate, 'reg_consent.rtm', cb_preview.Checked,
          MainFrm.bb_option.Down);
          end;
          }
        // cds_assign.First;
        // for Assignw in Assignxs do
        // begin

        if CheckClam = true then
        begin
          cds_assign.First;
          for Assignw in Assignxs do
          begin
            if cds_assign.FieldByName('claim_opd_check').AsBoolean = true then
              goto l1;
            cds_assign.Next;
          end;
        end;

      l1 :

        // PRINT BARCODE
        if (DefaultVAR.FOR_NURSE_STATION = 'Y') then
        begin
          if DefaultVAR.PRINT_TO_FASTTRACK_DEP <> dep then
            print_dep := 'reg_assign_barcodePT.rtm'
          else
            print_dep := 'reg_assign_barcodePT_FT.rtm';

          dm_prinserver.PrintBarcodePT(User.pb_cmp_cd, Assignw.GHN, '',
            Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
            Assignw.AssignDate, print_dep, cb_preview.Checked,
            MainFrm.bb_option.Down);

          if cbAssign.Checked then
            if DefaultPRT.PRT_OPD_ASSIGN then
            begin
              print_dep := 'reg_assign_' + User.pb_cmp_cd + '_' + dep + '.rtm';
              if not FileExists(path + F_REPORT_PATH + print_dep) then
              begin
                print_dep := 'reg_assign.rtm';
              end;

              dm_prinserver.PrintSlip_BMI(User.pb_cmp_cd, Assignw.GHN,
                Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
                Assignw.AssignDate, print_dep, cb_preview.Checked, False
                // true
                { MainFrm.bb_option.Down } , 0);
//               dm_prinserver.PrintSlip(user.pb_cmp_cd, Assignw.GHN, Assignw.VisitNo,
//               Assignw.VisitDate, Assignw.AssignNo, Assignw.AssignDate,
//               'reg_assign.rtm', cb_preview.Checked, MainFrm.bb_option.Down);
            end;

          if cds_assign.Locate('PB_PAY_CD', 'ปก', []) then
          begin
            dm_prinserver.PrinteCliamOPD(User.pb_cmp_cd, Assignw.GHN,
              Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
              Assignw.AssignDate, 'reg_claim_opd.rtm', cb_preview.Checked,
              MainFrm.bb_option.Down);
          end;
        end;

        // END PRINT BARCODE
//        if (User.pb_cmp_cd = '1') and (DefaultVAR.FOR_NURSE_STATION = 'Y') then
//        begin
//          if (trim(DefaultPRT.PRT_KIDNEY_DEPART) = trim(dep)) or
//              (trim(DefaultPRT.PRT_DENTAL_DEPART) = trim(dep)) or
//              (trim(DefaultPRT.PRT_PHYSICAL_DEPART) = trim(dep)) then
//          begin
//            print_dep := 'reg_assign.rtm';
//
//            dm_prinserver.PrintSlip_BMI(User.pb_cmp_cd, Assignw.GHN,
//              Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
//              Assignw.AssignDate, print_dep, cb_preview.Checked, False
//              // true
//              { MainFrm.bb_option.Down } , 0);
//          end;
//        end;

        if (User.pb_cmp_cd = '1') and (DefaultVAR.FOR_NURSE_STATION <> 'Y') then
        begin
          if DefaultJCI.DefaultJCI = true then
          begin
            if cbAssign.Checked then
              if DefaultPRT.PRT_OPD_ASSIGN then
              begin
                print_dep := 'reg_assign_' + User.pb_cmp_cd + '_' + dep +
                  '.rtm';
                if not FileExists(path + F_REPORT_PATH + print_dep) then
                begin
                  print_dep := 'reg_assign.rtm';
                end;
                // dm_prinserver.PrintSlip(User.pb_cmp_cd, Assignw.GHN,
                // Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
                // Assignw.AssignDate, print_dep, cb_preview.Checked,
                // MainFrm.bb_option.Down);

                dm_prinserver.PrintSlip_BMI(User.pb_cmp_cd, Assignw.GHN,
                  Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
                  Assignw.AssignDate, print_dep, cb_preview.Checked, False
                  // true
                  { MainFrm.bb_option.Down } , 0);

                // dm_prinserver.PrintSlip(user.pb_cmp_cd, Assignw.GHN, Assignw.VisitNo,
                // Assignw.VisitDate, Assignw.AssignNo, Assignw.AssignDate,
                // 'reg_assign.rtm', cb_preview.Checked, MainFrm.bb_option.Down);
              end;

            if cbEvaluation.Checked then
              if DefaultPRT.PRT_OPD_EVALUATION then
              begin
                // art print kidney for jci
                if not((trim(DefaultPRT.PRT_KIDNEY_DEPART) = trim(dep)) or
                    (trim(DefaultPRT.PRT_DENTAL_DEPART) = trim(dep)) or
                    (trim(DefaultPRT.PRT_PHYSICAL_DEPART) = trim(dep))) then
                begin
                  // end art
                  print_dep := 'reg_evaluation_' + User.pb_cmp_cd + '_' + dep +
                    '.rtm';
                  if not FileExists(path + F_REPORT_PATH + print_dep) then
                  begin
                    print_dep := 'reg_evaluation.rtm';
                  end;
                  dm_prinserver.PrinteValuationForm(User.pb_cmp_cd,
                    Assignw.GHN, Assignw.VisitNo, Assignw.VisitDate,
                    Assignw.AssignNo, Assignw.AssignDate, print_dep,
                    cb_preview.Checked, MainFrm.bb_option.Down);
                  SetEvaluation;
                end;
              end;

            if cbEducate.Checked then
              if DefaultPRT.PRT_OPD_EDUCATE then
              begin
                print_dep := 'reg_educate_' + User.pb_cmp_cd + '_' + dep +
                  '.rtm';
                if not FileExists(path + F_REPORT_PATH + print_dep) then
                begin
                  print_dep := 'reg_educate.rtm';
                end;
                dm_prinserver.PrintEducateForm(User.pb_cmp_cd, Assignw.GHN,
                  Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
                  Assignw.AssignDate, print_dep, cb_preview.Checked,
                  MainFrm.bb_option.Down);
                SetEducate;
              end;

            if cbOpdCurrentSummary.Checked then
            // if DefaultPRT.PRT_OPD_CURRENT_SUMMERRY then
            begin
              print_dep := 'reg_CurrentSummary_' + User.pb_cmp_cd + '_' + dep +
                '.rtm';
              if FileExists(path + F_REPORT_PATH + print_dep) then
              begin
                SetOpdCurrentSummerry;
                PRT_FROM_KIDNEY_DEP := true;
                dm_prinserver.PrintOpdCurrentSummaryForm(User.pb_cmp_cd,
                  Assignw.GHN, Assignw.VisitNo, Assignw.VisitDate,
                  Assignw.AssignNo, Assignw.AssignDate, print_dep,
                  cb_preview.Checked, MainFrm.bb_option.Down);
              end;
            end;

            if cbConsent.Checked then
              if DefaultPRT.PRT_OPD_CONSENT then
              begin
                SetConsent;
                dm_prinserver.PrinteConsent(User.pb_cmp_cd, Assignw.GHN,
                  Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
                  Assignw.AssignDate, 'reg_consent.rtm', cb_preview.Checked,
                  MainFrm.bb_option.Down);
              end;
          end
          else
          begin
            if cds_assign.FieldByName('Assign_check').AsBoolean then
              if DefaultPRT.PRT_OPD_ASSIGN then
              begin
                print_dep := 'reg_assign_' + User.pb_cmp_cd + '_' + dep +
                  '.rtm';
                if not FileExists(path + F_REPORT_PATH + print_dep) then
                begin
                  print_dep := 'reg_assign.rtm';
                end;
                // dm_prinserver.PrintSlip(User.pb_cmp_cd, Assignw.GHN,
                // Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
                // Assignw.AssignDate, print_dep, cb_preview.Checked,
                // MainFrm.bb_option.Down);

                dm_prinserver.PrintSlip_BMI(User.pb_cmp_cd, Assignw.GHN,
                  Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
                  Assignw.AssignDate, print_dep, cb_preview.Checked, False
                  // true
                  { MainFrm.bb_option.Down } , 0);
                // dm_prinserver.PrintSlip(user.pb_cmp_cd, Assignw.GHN, Assignw.VisitNo,
                // Assignw.VisitDate, Assignw.AssignNo, Assignw.AssignDate,
                // 'reg_assign.rtm', cb_preview.Checked, MainFrm.bb_option.Down);
              end;

            // if trim(DefaultPRT.PRT_PHYSICAL_DEPART)<>trim(dep) then
            // begin
            // if cbEvaluation.Checked then
            // if TRANFER.NEW='NEW' then
            // begin
            if cds_assign.FieldByName('Evaluation_check').AsBoolean then
              if DefaultPRT.PRT_OPD_EVALUATION then
              begin
                { if trim(DefaultPRT.PRT_KIDNEY_DEPART)<>trim(dep) then
                  begin }
                SetEvaluation;
                print_dep := 'reg_evaluation_' + User.pb_cmp_cd + '_' + dep +
                  '.rtm';
                if not FileExists(path + F_REPORT_PATH + print_dep) then
                begin
                  print_dep := 'reg_evaluation.rtm';
                end;
                dm_prinserver.PrinteValuationForm(User.pb_cmp_cd, Assignw.GHN,
                  Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
                  Assignw.AssignDate, print_dep, cb_preview.Checked,
                  MainFrm.bb_option.Down);
                // end;
              end;

            // if cbEducate.Checked then
            if cds_assign.FieldByName('Educate_check').AsBoolean then
              if DefaultPRT.PRT_OPD_EDUCATE then
              begin
                SetEducate;
                print_dep := 'reg_educate_' + User.pb_cmp_cd + '_' + dep +
                  '.rtm';
                if not FileExists(path + F_REPORT_PATH + print_dep) then
                begin
                  print_dep := 'reg_educate.rtm';
                end;
                dm_prinserver.PrintEducateForm(User.pb_cmp_cd, Assignw.GHN,
                  Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
                  Assignw.AssignDate, print_dep, cb_preview.Checked,
                  MainFrm.bb_option.Down);
              end;
            // end;

            // if cbOpdCurrentSummary.Checked then
            if cds_assign.FieldByName('OpdCurrentSummary_check').AsBoolean then
              if DefaultPRT.PRT_OPD_KIDNEY then
              begin
                print_dep := 'reg_CurrentSummary_' + User.pb_cmp_cd + '_' +
                  dep + '.rtm';
                if FileExists(path + F_REPORT_PATH + print_dep) then
                begin
                  dm_prinserver.PrintOpdCurrentSummaryForm(User.pb_cmp_cd,
                    Assignw.GHN, Assignw.VisitNo, Assignw.VisitDate,
                    Assignw.AssignNo, Assignw.AssignDate, print_dep,
                    cb_preview.Checked, MainFrm.bb_option.Down);
                end;
              end;

            // if cbConsent.Checked then
            if cds_assign.FieldByName('Consent_check').AsBoolean then
              if DefaultPRT.PRT_OPD_CONSENT then
              begin
                { if not((trim(DefaultPRT.PRT_KIDNEY_DEPART)=trim(dep)) or
                  (trim(DefaultPRT.PRT_DENTAL_DEPART)=trim(dep)) or
                  (trim(DefaultPRT.PRT_PHYSICAL_DEPART)=trim(dep)))
                  then
                  begin }
                SetConsent;
                dm_prinserver.PrinteConsent(User.pb_cmp_cd, Assignw.GHN,
                  Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
                  Assignw.AssignDate, 'reg_consent.rtm', cb_preview.Checked,
                  MainFrm.bb_option.Down);
                // end;
              end;

            // end;
          end;

          // 4/10/2562 ให้ยกเลิกการ print ใบนี้
          // if cds_assign.FieldByName('doctor_check').AsBoolean then
          // begin
          // dm_prinserver.PrinteDoctorER(User.pb_cmp_cd, Assignw.GHN,
          // Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
          // Assignw.AssignDate, 'reg_doctor_er.rtm', cb_preview.Checked,
          // MainFrm.bb_option.Down);
          // end;

          if (cds_assign.FieldByName('claim_opd_check').AsBoolean)
          { or  {(CheckClam = True) } then
          begin
            dm_prinserver.PrinteCliamOPD(User.pb_cmp_cd, Assignw.GHN,
              Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
              Assignw.AssignDate, 'reg_claim_opd.rtm', cb_preview.Checked,
              MainFrm.bb_option.Down);
          end;

          if cds_assign.FieldByName('claim_er_check').AsBoolean then
          begin
            dm_prinserver.PrinteCliamER(User.pb_cmp_cd, Assignw.GHN,
              Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
              Assignw.AssignDate, 'reg_claim_er.rtm', cb_preview.Checked,
              MainFrm.bb_option.Down);
          end;

          if cds_assign.FieldByName('aia_group_check').AsBoolean then
          begin
            dm_prinserver.PrinteAiaGroup(User.pb_cmp_cd, Assignw.GHN,
              Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
              Assignw.AssignDate, 'reg_aia_group.rtm', cb_preview.Checked,
              MainFrm.bb_option.Down);
          end;

          if cds_assign.FieldByName('aia_month_check').AsBoolean then
          begin
            dm_prinserver.PrinteAiaMonth(User.pb_cmp_cd, Assignw.GHN,
              Assignw.VisitNo, Assignw.VisitDate, Assignw.AssignNo,
              Assignw.AssignDate, 'reg_aia_month.rtm', cb_preview.Checked,
              MainFrm.bb_option.Down);
          end;
          // print coupon
          // if (CouponAge >= 12) and (CouponAge <= 60) and
          // (ChkAuthen_code = 'UCS') and (ChkAuthenHos_cd = '11583') and (DefaultPRT.PRINT_COUPON = 'Y') and (cds_assign.FieldByName('fn_pay_cd2_check').AsBoolean = true) then
          if Check_print_coupon(User.pb_cmp_cd, e_hn_cd.Text,
            Assignw.VisitDate, Assignw.VisitNo) = true then
          begin
            print_dep := 'reg_coupon30.rtm';
            dm_prinserver.PrintCouponUC(Coupon_NO,
              { Assignw.GHN } e_local_hn_cd.Text, e_hn_des.Text,
              User.pb_user_des, cds_assignpb_dep_des.AsString,
              Assignw.VisitDate, print_dep, cb_preview.Checked,
              MainFrm.bb_option.Down);
          end;
        end
        else
        begin
          { print_dep := 'reg_assign.rtm';
            dm_prinserver.PrintSlip(User.pb_cmp_cd, Assignw.GHN, Assignw.VisitNo,
            Assignw.VisitDate, Assignw.AssignNo, Assignw.AssignDate, print_dep,
            cb_preview.Checked, MainFrm.bb_option.Down); }
        end;
        // cds_assign.Next;
        // end
      finally
        { if DefaultNurse.Nurse_EXCEPT<>'' then
          begin
          Nurse.Free;
          end; }
        e_dep_cd.OnExit := e_dep_cdExit;
        Assignxs.Clear;
        Assignxs.Free;
        CommandsStr.Free;
        if CommandsStr1 <> nil then
          CommandsStr1.Free;
        cds_assign.EnableControls;
      end;
    end;
    DefaultVAR.CHK_SSO_ITEMS_ID13 := '';
    cds_change.close;
    ModalResult := id_ok;
  finally
    ac_save.Enabled := true;
  end;

  // try
  // if (ChkAuthen_code = 'SSS') and (DefaultPRT.CHK_SSO_DATA_LIST = 'Y') then
  // begin
  // if FileExists(Path+'Chk_SSO_List_dll.dll') then
  // begin
  // if Call_ID13(e_hn_cd.Text) = true then
  // Call_Check_SSO_List_DLL(sPT_ID13);
  // end
  // else
  // ShowMessage('ไม่พบ file Chk_SSO_List_dll.dll หรือไม่ได้กำหนด CHK_SSO_DATA_LIST = Y '+sLineBreak+'ไม่สามารถดูรายการตรวจของ ปกส.ได้');
  // end;
  //
  // if (ChkAuthen_code = 'SSS') and (DefaultPRT.CHK_SSO_DATA_LIST = 'Y') then
  // begin
  // if FileExists(Path+'Chk_SSO_List_dll.dll') then
  // begin
  // if Call_ID13(e_hn_cd.Text) = true then
  // Call_Check_SSO_List_DLL(sPT_ID13);
  // end
  // else
  // ShowMessage('ไม่พบ file Chk_SSO_List_dll.dll หรือไม่ได้กำหนด CHK_SSO_DATA_LIST = Y '+sLineBreak+'ไม่สามารถดูรายการตรวจของ ปกส.ได้');
  // end;
  // except
  //
  // end;

end;

procedure TOldPTReferFrm.cb_checkupClick(Sender: TObject);
begin
  { if cb_checkup.Checked then
    begin
    //e_ar_cd1.Enabled := true;
    //e_ar_des1.Enabled := true;
    e_ar_cd.Enabled := false;
    //e_ar_des.Enabled := false;
    e_package.Enabled := true;
    exit;
    end;
    //e_ar_cd1.Enabled := false;
    //e_ar_des1.Enabled := false;
    e_ar_cd.Enabled := true;
    //e_ar_des.Enabled := true;
    e_package.Enabled := false; }
end;

procedure TOldPTReferFrm.cb_typePropertiesCloseUp(Sender: TObject);
begin
  if cds_ar.IsEmpty then
    exit;

  case cb_type.ItemIndex  of
    0 : text_fn_amount.Text := FloatToStr(cds_ar.FieldByName('OP_OPD_AMOUNT').AsFloat);
    1 : text_fn_amount.Text := FloatToStr(cds_ar.FieldByName('OP_ER_AMOUNT').AsFloat);
  end;
end;

procedure TOldPTReferFrm.cds_assignAfterScroll(DataSet: TDataSet);
begin
  { if trim(DataSet.FieldByName('mk_package_cd').AsString)<>'' then
    begin
    cb_checkup.Checked := true;
    //e_ar_cd.Enabled := false;
    e_package.Enabled := true;
    end
    else
    begin
    cb_checkup.Checked := false;
    //e_ar_cd.Enabled := true;
    e_package.Enabled := false;
    end; }
  SetEdit;
end;

procedure TOldPTReferFrm.m_first_diseaseEnter(Sender: TObject);
begin
  if not cb_checkup.Checked then
    exit;
  dm_master.cds_package.Filter := 'pack_cd=' + QtdStr
    (cds_assign.FieldByName('mk_package_cd').AsString, '');
  dm_master.cds_package.Filtered := true;
  if cds_assign.State = dsBrowse then
  begin
    cds_assign.Edit;
  end;
  cds_assign.FieldByName('ar_cd').AsString := dm_master.cds_package.FieldByName
    ('ar_cd').AsString;
  dm_master.cds_package.Filtered := False;
end;

procedure TOldPTReferFrm.ac_checkup_changeExecute(Sender: TObject);
begin
  cb_checkup.Checked := not cb_checkup.Checked;
end;

procedure TOldPTReferFrm.Track;
begin
  if (trim(e_dep_cd.Text) <> '') and (trim(e_pay_cd.Text) <> '') then
    if ((FOldPTStatus = osEdit) or (FOldPTStatus = osAdd)) then
    begin
      if ((e_dep_cd.Text = '332') or (e_dep_cd.Text = '330') or
          (e_dep_cd.Text = '317')) and
        ((e_pay_cd.Text = 'ปก') or (e_pay_cd.Text = '2.1')) then
      begin
        cb_claim_opd.Checked := true;
      end
      else
      begin
        cb_claim_opd.Checked := False;
      end;
    end;
end;

procedure TOldPTReferFrm.PrintDepartmentJCI;
begin
//  cbAssign.Checked := False; // art for nurse station
  cbAssign.Checked := DefaultVAR.PRINT_OPD_CARD_X = 'Y';
  // cbOpdCurrentSummary.Checked := false;
  cbOpdCurrentSummary.Checked := False; // art
  cbEvaluation.Checked := False; // art
  cbConsent.Checked := False;
  // cbEducate.Checked := false;
  cbEducate.Checked := true; // art

  // ShowMessage('dep : '+e_dep_cd.Text+ ' pay : '+e_pay_cd.Text);

  Track;

  if DefaultPRT.PRT_KIDNEY_DEPART = e_dep_cd.Text then
  begin
    // ReadOPCurrentSummery; art for jci
    ReadEducate;
    ReadConsent;
    // ReadEvaluation;
    { cbEvaluation.Checked := false;
      cbConsent.Checked := false;
      if cbOpdCurrentSummary.Checked then
      begin
      cbEducate.Checked := true;
      end
      else
      begin
      cbEducate.Checked := false;
      end; }
    // art for jci
    cbOpdCurrentSummary.Checked := true;
    cbEvaluation.Checked := False;
    cbConsent.Checked := False;
    // cbEducate.Checked := false;
    cbEducate.Checked := true; // art
    // end
    exit;
  end;

  if { (DefaultPRT.PRT_OPD_DEPART = e_dep_cd.Text) or }// art
    (DefaultPRT.PRT_ER_DEPART = e_dep_cd.Text) // or art
  { (DefaultPRT.PRT_PCU_DEPART = e_dep_cd.Text) art } then
  begin
    if not ReadBoolEducate then
    begin
      // cbEvaluation.Checked :=  false;
      cbConsent.Checked := False;
      // cbEducate.Checked := false;
      cbEducate.Checked := true; // art
      exit;
    end;
    ReadEducate;
    ReadConsent;
    cbEducate.Checked := true; // art
    // ReadEvaluation;
    exit;
  end;
  // art
  if (DefaultPRT.PRT_OPD_DEPART = e_dep_cd.Text) or
    (DefaultPRT.PRT_PCU_DEPART = e_dep_cd.Text) then
  begin
    if not ReadBoolEducate then
    begin
      // cbEvaluation.Checked :=  false;
      cbConsent.Checked := False;
      // cbEducate.Checked := false;
      cbEducate.Checked := true; // art
      exit;
    end;
    ReadEducate;
    ReadConsent;
    // ReadEvaluation;
    cbEducate.Checked := true; // art
    exit;
  end;
  // end art

  if (DefaultPRT.PRT_CASH_DEPART = e_dep_cd.Text) or
    (DefaultPRT.PRT_DENTAL_DEPART = e_dep_cd.Text) then
  begin
    ReadEducate;
    cbOpdCurrentSummary.Checked := False;
    if cbEducate.Checked then
    begin
//      cbAssign.Checked := true;
      // ReadEvaluation;
      ReadConsent;
    end
    else
    begin
      cbEvaluation.Checked := False; // true; art
      cbConsent.Checked := False;
      cbEducate.Checked := False;
    end;
    cbEducate.Checked := true; // art
    exit;
  end;

  cbOpdCurrentSummary.Checked := False;
  ReadEducate;
  ReadConsent;
  ReadEvaluation;
  cbEducate.Checked := true; // art
  {
    if DefaultPRT.PRT_KIDNEY_DEPART=e_dep_cd.Text then
    begin
    ReadOPCurrentSummery;
    cbEvaluation.Checked := false;
    cbConsent.Checked := false;
    if cbOpdCurrentSummary.Checked then
    begin
    cbEducate.Checked := true;
    end
    else
    begin
    cbEducate.Checked := false;
    end;
    end
    else
    if DefaultPRT.PRT_PHYSICAL_DEPART=e_dep_cd.Text then
    begin
    ReadEducate;
    cbConsent.Checked := false;
    if cbEducate.Checked then
    begin
    cbEvaluation.Checked := true;
    end
    else
    begin
    cbEvaluation.Checked := false;
    end;
    end
    else
    begin
    cbEvaluation.Checked := true;
    cbOpdCurrentSummary.Checked := false;
    ReadEducate;
    ReadConsent;
    end; }

end;

procedure TOldPTReferFrm.PrintDepartment;
begin
//  cbAssign.Checked := False;
  cbAssign.Checked := DefaultVAR.PRINT_OPD_CARD_X = 'Y';

  Track;
  if DefaultPRT.PRT_KIDNEY_DEPART = e_dep_cd.Text then
  begin
    ReadOPCurrentSummery;
    exit;
  end;

  if (DefaultPRT.PRT_OPD_DEPART = e_dep_cd.Text) or
    (DefaultPRT.PRT_ER_DEPART = e_dep_cd.Text) or
    (DefaultPRT.PRT_PCU_DEPART = e_dep_cd.Text) then
  begin
    if not ReadBoolEducate then
    begin
      cbEvaluation.Checked := False;
      cbConsent.Checked := False;
      cbEducate.Checked := False;
      exit;
    end;
    ReadEducate;
    ReadConsent;
    ReadEvaluation;
    exit;
  end;

  if (DefaultPRT.PRT_CASH_DEPART = e_dep_cd.Text) or
    (DefaultPRT.PRT_DENTAL_DEPART = e_dep_cd.Text) then
  begin
    ReadEducate;
    cbOpdCurrentSummary.Checked := False;
    if cbEducate.Checked then
    begin
//      cbAssign.Checked := true;
      ReadEvaluation;
      ReadConsent;
    end
    else
    begin
      cbEvaluation.Checked := true;
      cbConsent.Checked := False;
      cbEducate.Checked := False;
    end;
    exit;
  end;

  cbOpdCurrentSummary.Checked := False;
  ReadEducate;
  ReadConsent;
  ReadEvaluation;

end;

procedure TOldPTReferFrm.call_insur_code(ar_code: string);
var
  s: string;
begin
  s := 'select ar_insur_cd INSUR_CODE, ar_insur_des, ar_start_date, ar_end_date '
    +'from bcar_insure '
    +'where ar_cd = '''+ar_code+''' '
//    +'and ar_start_date <= date(current timestamp) and ar_end_date >= date(current timestamp) '
    +'and ar_sts = '''' '
    +'order by ar_end_date asc ';
  cds_insure99.Close;
  cds_insure99.CommandText := s;
  cds_insure99.Open;
end;

procedure TOldPTReferFrm.e_ar_cdExit(Sender: TObject);
begin
//  if e_ar_cd.Text <> Insur_code then
//  begin
//    e_insure_cd.Text := '';
//    e_insur_des.Text := '';
//    call_insur_code(e_ar_cd.Text);
//    e_insure_cd.SetFocus;
//    cds_insure99.First; //close for test commandef
//    e_insure_cd.Text := cds_insure99.FieldByName('INSUR_CODE').AsString;   //add for test
//    e_insure_cd.ExitControl;
//  end;


  {sPriority := 0;           //21/04/2564 เปลี่ยนส่งตัวแบบ checkbox
  if e_ar_cd.Text <> '' then
  begin
    sPriority := StrToInt(cds_ar.FieldByName('id').AsString);

    if e_dep_cd.Text = '333' then
    begin
      cb_type.ItemIndex := 1;
      text_fn_amount.Text := FloatToStr(cds_ar.FieldByName('OP_ER_AMOUNT').AsFloat);
    end
    else
    begin
      cb_type.ItemIndex := 0;
      text_fn_amount.Text := FloatToStr(cds_ar.FieldByName('OP_OPD_AMOUNT').AsFloat);
    end;
  end; }
end;

procedure TOldPTReferFrm.e_ar_cdKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if DefaultVAR.CLINIC_PRANA = 'Y' then
    if UpperCase(e_ar_cd.Text) = 'G' then
      e_ar_cd.Text := 'GENERAL';
end;

procedure TOldPTReferFrm.e_dep_cdExit(Sender: TObject);
begin
  if (DefaultVAR.CLINIC_PRANA = 'Y') or (User.pb_cmp_cd <> '1') then
  begin
    cbAssign.Checked := False;
    cbEvaluation.Checked := False;
    cbEducate.Checked := False;
    cbConsent.Checked := False;
    exit;
  end;

//  cbAssign.Checked := False;

//  cbAssign.Checked := DefaultVAR.PRINT_OPD_CARD_X = 'Y';

  if DefaultJCI.DefaultJCI then
    PrintDepartmentJCI
  else
    PrintDepartment;
  // art
  if (trim(e_dep_cd.Text) <> '') then
    if ((FOldPTStatus = osEdit) or (FOldPTStatus = osAdd)) then
    begin
      if (e_dep_cd.Text = '330') then
        cbEvaluation.Checked := False;
    end;

  if (trim(e_dep_cd.Text) <> '') then
    if ((FOldPTStatus = osEdit) or (FOldPTStatus = osAdd)) then
    begin
      if (e_dep_cd.Text = '333') and (e_pay_cd.Text = 'ปก') then
        cb_claim_opd.Checked := true;
    end;

  if (trim(e_dep_cd.Text) <> '') then
    if ((FOldPTStatus = osEdit) or (FOldPTStatus = osAdd)) then
    begin
      { if (e_pay_cd.Text = 'พก') or (e_pay_cd.Text = '27')  or (e_pay_cd.Text = '28') then
        cb_doctor.Checked := true
        else
        cb_doctor.Checked := False; }
      cb_doctor.Checked := (e_pay_cd.Text = 'พก') or (e_pay_cd.Text = '27') or
        (e_pay_cd.Text = '28');
    end;
end;

procedure TOldPTReferFrm.e_insure_cdEnter(Sender: TObject);
begin
  e_insure_cd.HISProperties.CommandDef := 'AR_CD=' + QtdStr(e_ar_cd.Text, '');
end;

procedure TOldPTReferFrm.e_insure_cdExit(Sender: TObject);
begin
//  if (trim(e_insure_cd.Text) = '') then
//  begin
//    e_startdate.Text := '';
//    e_enddate.Text := '';
//  end
//  else
//  if not dm_master.cds_insure.IsEmpty  then
//  begin
//    e_startdate.Text := DateToStr(dm_master.cds_insure.FieldByName('ar_start_date').AsDateTime);
//    e_enddate.Text := DateToStr(dm_master.cds_insure.FieldByName('ar_end_date').AsDateTime);
//  end
end;

procedure TOldPTReferFrm.e_packageEnter(Sender: TObject);
begin
  e_package.HISProperties.CommandDef := 'AR_CD=' + QtdStr
    (cds_assign.FieldByName('ar_cd').AsString, '');
end;

procedure TOldPTReferFrm.HisButtonEdit1PropertiesChange(Sender: TObject);
begin
  m_first_disease.Text := m_first_disease.Text + ' ' + HisButtonEdit1.Text;
end;

procedure TOldPTReferFrm.at_arExecute(Sender: TObject);
begin
  ContractFrm := TContractFrm.Create(self);
  try
    ContractFrm.Str := e_ar_cd.Text;
    ContractFrm.ShowModal;
  finally
    ContractFrm.Free;
  end;

end;

procedure TOldPTReferFrm.cxButton1Click(Sender: TObject);
begin
  FrmARInsureMaster := TFrmARInsureMaster.Create(self);
  try
    FrmARInsureMaster.e_ar_cd.Enabled := False;
    FrmARInsureMaster.sCode := e_ar_cd.Text;
    FrmARInsureMaster.e_ar_cd.Text := e_ar_cd.Text;
    FrmARInsureMaster.e_ar_cd.ExitControl;
    FrmARInsureMaster.ShowModal;
    if FrmARInsureMaster.ModalResult = mrok then
    begin
      e_insure_cd.Text := FrmARInsureMaster.cds_insure999.FieldByName('AR_INSUR_CD').AsString;
      e_insure_cd.ExitControl;
    end;
  finally
    FrmARInsureMaster.DoRefresh;
    FrmARInsureMaster.Free;
  end;
end;

procedure TOldPTReferFrm.pay_cd_with_checkbox(cxcheckbox: tcxcheckbox; Seq: integer);
begin
  if cxCheckBox.Checked then
  begin
    case seq of
     1 : V_e_pay_cd := '1';
     2 : V_e_pay_cd := 'ปก';
     3 : V_e_pay_cd := '6';
     4 : V_e_pay_cd := '2';
     5 : V_e_pay_cd := '5';
     6 : V_e_pay_cd := '3';
     7 : V_e_pay_cd := '13';
     8 : V_e_pay_cd := '9';
     9 : V_e_pay_cd := 'other'
    end;

    DoAdd;
  end;
end;

procedure TOldPTReferFrm.cxCheckBox10Click(Sender: TObject);
begin
//  if cxCheckBox10.Checked then
  RadioGroup1.ItemIndex := -1;

  RadioGroup1.Enabled := cxCheckBox10.Checked;
end;

procedure TOldPTReferFrm.cxCheckBox1Click(Sender: TObject);
begin
  pay_cd_with_checkbox(cxCheckBox1, 1);
end;

procedure TOldPTReferFrm.cxCheckBox2Click(Sender: TObject);
begin
  pay_cd_with_checkbox(cxCheckBox2, 2);
end;

procedure TOldPTReferFrm.cxCheckBox3Click(Sender: TObject);
begin
  pay_cd_with_checkbox(cxCheckBox3, 3);
end;

procedure TOldPTReferFrm.cxCheckBox4Click(Sender: TObject);
begin
  pay_cd_with_checkbox(cxCheckBox4, 4);
end;

procedure TOldPTReferFrm.cxCheckBox5Click(Sender: TObject);
begin
  pay_cd_with_checkbox(cxCheckBox5, 5);
end;

procedure TOldPTReferFrm.cxCheckBox6Click(Sender: TObject);
begin
  if (DefaultVAR.KNT3_DISABLERIGTH='Y') then
  begin
    pay_cd_with_checkbox(cxCheckBox6, 6);
    exit;
  end;
  if (SSO_date_no_start <> '') and (cxCheckBox6.Checked) then
  begin
//    showmessage('วันที่เริ่มสิทธิ์ประกันสังคมคือวันที่ : '+SSO_date_no_start);
    MessageDlg('วันที่เริ่มสิทธิ์ประกันสังคมคือวันที่ : '+SSO_date_no_start, mtError, [mbok], 0);
    cxCheckBox6.Checked := false;
    exit;
  end;

  if (Msg_SSO_date_expire <> '') and (cxCheckBox6.Checked) then
  begin
//    showmessage('หมดอายุประกันสังคมตั้งแต่วันที่  : '+Msg_SSO_date_expire);
    MessageDlg('หมดอายุประกันสังคมตั้งแต่วันที่  : '+Msg_SSO_date_expire, mtError, [mbok], 0);
    cxCheckBox6.Checked := false;
    exit;
  end;

  if (noIdd13_ssoId = True) and (cxCheckBox6.Checked) then
  begin
    MessageDlg('ไม่มีเลขบัตรประชาชน ใช้สิทธิ์ ปกส. ไม่ได้', mtError, [mbok], 0);
    cxCheckBox6.Checked := false;
    exit;
  end;

  if (trim(HospCd) = '') and (cxCheckBox6.Checked) then
  begin
     MessageDlg('ไม่มีสิทธิ์ ปกส.', mtError, [mbok], 0);
    cxCheckBox6.Checked := false;
    exit;
  end;


  pay_cd_with_checkbox(cxCheckBox6, 6);
end;

procedure TOldPTReferFrm.cxCheckBox7Click(Sender: TObject);
begin
  if (noIdd13_ssoId = True) and (cxCheckBox7.Checked) then
  begin
    MessageDlg('ไม่มีเลขบัตรประชาชน ใช้สิทธิ์ บัตรทอง  ไม่ได้', mtError, [mbok], 0);
    cxCheckBox7.Checked := false;
    exit;
  end;

  pay_cd_with_checkbox(cxCheckBox7, 7);
end;

procedure TOldPTReferFrm.cxCheckBox8Click(Sender: TObject);
begin
  pay_cd_with_checkbox(cxCheckBox8, 8);
end;

procedure TOldPTReferFrm.cxCheckBox9Click(Sender: TObject);
begin
  pay_cd_with_checkbox(cxCheckBox9, 9);
end;

procedure TOldPTReferFrm.text_fn_amountEnter(Sender: TObject);
begin
  {if e_ar_cd.Text <> '' then
  begin
    text_fn_amount.Text := FloatToStr(cds_ar.FieldByName('op_opd_amount').AsFloat);
  end; }
end;

procedure TOldPTReferFrm.text_fn_amountKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    e_insure_cd.SetFocus;

  if (not (Key in ['0'..'9', '.', #8, #9])) OR ( (Key = '.') and (pos('.',TcxTextEdit(Sender).Text)>0) ) then
    Key := #0;
end;

end.
