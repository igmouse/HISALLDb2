unit TranferedUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxLookAndFeelPainters, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  ExtCtrls, cxCheckBox, StdCtrls, cxButtons, cxContainer, cxDBEdit,
  cxButtonEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxSpinEdit,
  DBClient, cxSplitter, ActnList, SConnect, MConnect, commonkhs, ImgList,
  ppBands, ppCache, ppClass, ppComm, ppRelatv, ppProd, ppReport, Grids,
  DBGrids, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMemo, Menus,
  cxLookAndFeels, siComp, HisComboBox, CommonDllClient, CommonDll, CommonDllStaticUnit,
  ppParameter, ppVar, jpeg, ppCtrls, myChkBox, ppStrtch, ppMemo, ppPrnabl,
  ppEndUsr, ppBarCod, raFunc, ppRTTI, raIDE, ppTypes, daIDE, ppDsgner,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxNavigator, ComCtrls, dxCore, cxDateUtils, ppDesignLayer,
  cxCurrencyEdit, CheckSSOUnit, InvokeRegistry, Rio, SOAPHTTPClient;//, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  //dxSkinOffice2010Silver;

  const
   InputBoxMessage = WM_USER + 200;

type
  TTranferedFra = class(TFrame)
    Panel3: TPanel;
    cxButton30: TcxButton;
    b_add: TcxButton;
    b_edit: TcxButton;
    b_save: TcxButton;
    b_cancel: TcxButton;
    cxButton60: TcxButton;
    b_return_cancel: TcxButton;
    cb_preview: TcxCheckBox;
    Panel7: TPanel;
    PharShape: TShape;
    Label112: TLabel;
    LabShape: TShape;
    Label113: TLabel;
    XrayShape: TShape;
    Label114: TLabel;
    DfShape: TShape;
    Label115: TLabel;
    PhyShape: TShape;
    Label116: TLabel;
    KnyShape: TShape;
    Label117: TLabel;
    DtlShape: TShape;
    Label118: TLabel;
    OthrShape: TShape;
    Label119: TLabel;
    AdmitShape: TShape;
    Label120: TLabel;
    ORShape: TShape;
    Label121: TLabel;
    HeartShape: TShape;
    Label135: TLabel;
    g_old_trafer_d: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    g_old_trafer_h: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    Panel4: TPanel;
    Label31: TLabel;
    Label33: TLabel;
    Label32: TLabel;
    Label39: TLabel;
    Label11: TLabel;
    Label68: TLabel;
    Label54: TLabel;
    Label57: TLabel;
    e_hospital: TcxTextEdit;
    e_name: TcxTextEdit;
    e_surname: TcxTextEdit;
    e_old_search: TcxButton;
    b_old_clr: TcxButton;
    e_bydate: TcxDateEdit;
    e_hn: TcxTextEdit;
    e_id_no: TcxTextEdit;
    e_local_hn: TcxTextEdit;
    e_passport_no: TcxTextEdit;
    Label55: TLabel;
    se_no: TcxSpinEdit;
    cxGridDBTableView1DBvisit_no: TcxGridDBColumn;
    cxGridDBTableView1DBop_hn: TcxGridDBColumn;
    cxGridDBTableView1DBop_local_hn: TcxGridDBColumn;
    cxGridDBTableView1DBpt_name: TcxGridDBColumn;
    cxGridDBTableView1DBcard_id: TcxGridDBColumn;
    cxGridDBTableView1DBpassport_id: TcxGridDBColumn;
    cxGridDBTableView1DBAges: TcxGridDBColumn;
    cxGridDBTableView1DBnew_sts: TcxGridDBColumn;
    cxGridDBTableView1DBvisit_sts: TcxGridDBColumn;
    ds_trafered_h: TDataSource;
    cds_trafered_d: TClientDataSet;
    ds_trafered_d: TDataSource;
    ac_tranfer: TActionList;
    at_search: TAction;
    cds_trafered_h: TClientDataSet;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    cds_trafered_hsdq_detail1: TDataSetField;
    cds_trafered_hcal_age_yr: TStringField;
    cxGridDBTableView2DBfn_pay_cd: TcxGridDBColumn;
    cxGridDBTableView2DBar_cd: TcxGridDBColumn;
    cxGridDBTableView2DBasgndatetime: TcxGridDBColumn;
    cxGridDBTableView2DBop_asgn_no: TcxGridDBColumn;
    cxGridDBTableView2DBdr_cd: TcxGridDBColumn;
    cxGridDBTableView2DBpb_sec_des: TcxGridDBColumn;
    at_clear: TAction;
    at_add_assign: TAction;
    at_edit_assign: TAction;
    at_cancel_assign: TAction;
    at_save_assign: TAction;
    at_cancel: TAction;
    b_post: TcxButton;
    at_post: TAction;
    delta: TClientDataSet;
    DataSource1: TDataSource;
    Update: TClientDataSet;
    b_chief: TcxButton;
    cds_specify_sts: TClientDataSet;
    ds_specify_sts: TDataSource;
    cds_assign_sts: TClientDataSet;
    ds_assign_sts: TDataSource;
    sb_control: TScrollBox;
    Label1: TLabel;
    cxGridDBTableView2DBop_asgn_sts: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    at_return_cancel: TAction;
    cds_trafered_hop_name: TStringField;
    cds_trafered_hop_sname: TStringField;
    Label44: TLabel;
    l_oldcount: TLabel;
    l_newcount: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    l_recordcount: TLabel;
    cxselection: TcxStyle;
    siLang1: TsiLang;
    Label2: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    e_dep_cd: THisDBButtonEdit;
    e_dep_des: TcxDBLookupComboBox;
    e_doctor_cd: THisDBButtonEdit;
    e_doctor_des: TcxDBLookupComboBox;
    e_pay_cd: THisDBButtonEdit;
    e_pay_des: TcxDBLookupComboBox;
    e_ar_des: TcxDBLookupComboBox;
    lcb_specify_doctor: TcxDBLookupComboBox;
    lcb_assign_send: TcxDBLookupComboBox;
    m_first_disease: TcxDBMemo;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    Label12: TLabel;
    e_package: THisDBButtonEdit;
    e_package_name: TcxDBLookupComboBox;
    cb_checkup: TcxCheckBox;
    cds_trafered_hpb_cmp_cd: TStringField;
    cb_serachbydate: TcxCheckBox;
    siLangDispatcher1: TsiLangDispatcher;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    CancelShape: TShape;
    Label16: TLabel;
    at_changedate: TAction;
    OBSERVEShape: TShape;
    Label18: TLabel;
    ppReport1: TppReport;
    ppParameterList1: TppParameterList;
    cds_change: TClientDataSet;
    ppDesigner1: TppDesigner;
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
    ppLine1: TppLine;
    HisButtonEdit1: THisButtonEdit;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cds_trafered_hop_birth: TDateTimeField;
    cxGridDBTableView2op_asgn_fn_sts: TcxGridDBColumn;
    cds_trafered_hop_vt_date_str: TStringField;
    cds_trafered_hop_vt_date: TDateField;
    cds_accept: TClientDataSet;
    cds_code: TClientDataSet;
    bPrintAssign: TcxButton;
    aPrintAssign: TAction;
    b_evaluation: TcxButton;
    bConsent: TcxButton;
    b_educate: TcxButton;
    b_opd_current_summarry: TcxButton;
    cds_update: TClientDataSet;
    b_doctor: TcxButton;
    b_claim_opd: TcxButton;
    b_claim_er: TcxButton;
    b_aia_group: TcxButton;
    b_aia_month: TcxButton;
    cxButton1: TcxButton;
    Cds_Coupon: TClientDataSet;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    Label17: TLabel;
    cds_insure: TClientDataSet;
    ds_insure: TDataSource;
    e_insure_cd1: THisButtonEdit;
    e_insur_des1: TcxTextEdit;
    e_insure_cd: THisDBButtonEdit;
    e_insur_des: TcxDBLookupComboBox;
    cxGridDBTableView2DBinsur_code: TcxGridDBColumn;
    Label19: TLabel;
    e_startdate: TcxTextEdit;
    Label20: TLabel;
    e_enddate: TcxTextEdit;
    cds_insure99: TClientDataSet;
    ds_insure99: TDataSource;
    Label21: TLabel;
    ds_ar: TDataSource;
    cds_ar: TClientDataSet;
    cxGridDBTableView2Column1: TcxGridDBColumn;
    e_fn_amount: TcxDBTextEdit;
    e_ar_cd: THisDBButtonEdit;
    Button1: TButton;
    cds_temp: TClientDataSet;
    cds_trafered_hop_ssn_no: TStringField;
    bConsentEng: TcxButton;
    cxGridDBTableView2Column2: TcxGridDBColumn;
    cds_check: TClientDataSet;
    HTTPRIO1: THTTPRIO;
    procedure cds_trafered_hCalcFields(DataSet: TDataSet);
    procedure at_searchExecute(Sender: TObject);
    procedure at_clearExecute(Sender: TObject);
    procedure edb_pb_dep_cdPropertiesChange(Sender: TObject);
    procedure edb_pb_dep_cdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edb_pb_dep_cdExit(Sender: TObject);
    procedure edb_dr_cdPropertiesChange(Sender: TObject);
    procedure edb_dr_cdExit(Sender: TObject);
    procedure edb_dr_cdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edb_ar_codePropertiesChange(Sender: TObject);
    procedure edb_ar_codeExit(Sender: TObject);
    procedure edb_fn_pay_cdPropertiesChange(Sender: TObject);
    procedure edb_fn_pay_cdExit(Sender: TObject);
    procedure at_add_assignExecute(Sender: TObject);
    procedure at_cancelExecute(Sender: TObject);
    procedure at_edit_assignExecute(Sender: TObject);
    procedure at_postExecute(Sender: TObject);
    procedure cds_trafered_dBeforePost(DataSet: TDataSet);
    procedure ds_trafered_dDataChange(Sender: TObject; Field: TField);
    procedure at_save_assignExecute(Sender: TObject);
    procedure at_cancel_assignExecute(Sender: TObject);
    procedure cxGridDBTableView2StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure at_return_cancelExecute(Sender: TObject);
    procedure cds_trafered_dAfterScroll(DataSet: TDataSet);
    procedure cds_trafered_hAfterScroll(DataSet: TDataSet);
    procedure m_first_diseaseEnter(Sender: TObject);
    procedure cb_checkupPropertiesChange(Sender: TObject);
    procedure cb_checkupClick(Sender: TObject);
    procedure e_packageEnter(Sender: TObject);
    procedure e_bydateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure at_changedateExecute(Sender: TObject);
    procedure HisButtonEdit1PropertiesChange(Sender: TObject);
    procedure aPrintAssignExecute(Sender: TObject);
    procedure bPrintAssignClick(Sender: TObject);
    procedure b_evaluationClick(Sender: TObject);
    procedure bConsentClick(Sender: TObject);
    procedure b_educateClick(Sender: TObject);
    procedure b_opd_current_summarryClick(Sender: TObject);
    procedure b_doctorClick(Sender: TObject);
    procedure b_claim_opdClick(Sender: TObject);
    procedure b_claim_erClick(Sender: TObject);
    procedure b_aia_groupClick(Sender: TObject);
    procedure b_aia_monthClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure e_insure_cdEnter(Sender: TObject);
    procedure e_ar_cdExit(Sender: TObject);
    procedure e_insure_cdExit(Sender: TObject);
    procedure e_fn_amountKeyPress(Sender: TObject; var Key: Char);
    procedure e_pay_cdExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure bConsentEngClick(Sender: TObject);
  private
    { Private declarations }
    FSocket_conn: TSocketConnection;
    procedure DoSearch;
    function DoCheck: boolean;
    function DoSeenStatus: boolean;
    procedure DoMessagePaySts;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Loaded; override;
    procedure call_insur_code(ar_code: string);
//    procedure chk_sso;
    function chk_sso: boolean;
    procedure chk_sso_Old;


    procedure InputBoxSetPasswordChar(var Msg: TMessage); message InputBoxMessage;
  public
    { Public declarations }
    sPriority: integer;
    sText: string;
    HOSPITAL_CD, HOSPITAL_DES: string;
    FOwner: TComponent;
    FForm: TForm;
    OwnerHandle: THandle;
    FTiming: integer;
    procedure Checkup(HD: THNData);
    procedure XLabel(Control: TWinControl);
    procedure Initialize;
    procedure Finallylize;
    procedure GetAR(cmp, hn: string);
  end;

var
  ChkAuthenHos_cd: string = '';
  ChkAuthen_code: string = '';
  AuthenError: boolean = False;
  Authen_success: boolean = False;
  Sub_rights: string = '';
  Authen_ExpDate: string = '';
  xVComment: string = '';
  ChildMonth: integer = 12;
  sAlert: string;
  sApproveCode: string;
  sApproveFullname: string;
  sOld_pay_cd: string;

function TranferedFraRun(self: TComponent; socket_conn: TSocketConnection): TTranferedFra;

implementation

uses dmRegUnit, RegDailyUnit, dmMasterUnit, DateUtils, MainUnit, dmPrintUnit, PasswordUnit, FrmCommentUnit, frmAuthenticateUnit, UCWSTokenP11;

{$I ..\..\DEF.PAS}

{$R *.dfm}

{ TTranferedFra }

function TranferedFraRun(self: TComponent; socket_conn: TSocketConnection): TTranferedFra;
begin
  result := TTranferedFra.Create(self);
  try
    DisableControl(result.sb_control, 1);
    with result do
    begin
      FSocket_conn := Socket_conn;
      OwnerHandle := TWinControl(self.Owner.Owner).Handle;
      result.Parent := TWinControl(self);
      Initialize;
    end;
  finally

  end;
end;

procedure TTranferedFra.Checkup(HD: THNData);
begin

end;

procedure TTranferedFra.GetAR(cmp, hn: string);
begin
  sText := 'select rtrim(CAST(CAST(ROW_NUMBER() OVER () AS CHAR(3)) AS VARCHAR(3))) id, '
        +'pb_cmp_cd,op_hn,op_ar_cd ar_cd,op_ar_des ar_des,op_opd_amount,op_importance '
//  sText := 'select ROW_NUMBER() OVER () id,pb_cmp_cd,op_hn,op_ar_cd ar_cd,op_ar_des ar_des,op_opd_amount,op_importance '
        +'from V_FNM_AR_M3 '
        +'where pb_cmp_cd='''+cmp+''' and op_hn='''+hn+''' and op_end >= '''+FormatDateTime('yyyy-mm-dd', dm_master.GetDateTime)+''' order by op_importance';
  cds_ar.Close;
  cds_ar.CommandText := sText;
  cds_ar.Open;
end;

procedure TTranferedFra.DoSearch;
var
  s1, s2, s: string;
  no: integer;
  cmp, dispaly: string;
begin
  if (trim(e_bydate.Text)='') and
     (trim(e_hn.Text)='') and
     (trim(e_name.Text)='') and
     (trim(e_surname.Text)='') and
     (trim(e_id_no.Text)='') and
     (trim(e_passport_no.Text)='') and
     (trim(e_local_hn.Text)='') then
  begin
    if siLang1.ActiveLanguage=1 then
      messagedlg('ค่าที่ค้นหาต้องไม่ว่าง.', mtError, [mbOK], 0)
    else
      messagedlg('Please insert query.', mtWarning, [mbOK], 0);

    exit;
  end;

    cmp := 'select * from fnm_pay where show_sts = ''Y'' order by pb_rec_no';
    dispaly := XMLPath+'cds_pay.xml';
    dm_master.GetLookup( cmp, XMLPath+'cds_pay.xml', dm_master.cds_pay);

  //s2 := 'select * from tranfer_hn_d where pb_cmp_cd=:pb_cmp_cd and op_vt_no=:op_vt_no and op_vt_date=:op_vt_date and '+
  //       'op_asgn_sts<>''PAY'' and op_asgn_sts<>''PARTIAL'' ';
  s2 := 'select * from tranfer_hn_d2 where pb_cmp_cd=:pb_cmp_cd and op_vt_no=:op_vt_no and op_vt_date=:op_vt_date ';
  s1 := 'select * from tranfer_hn_h2 '+
        'where '+
        'pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and ');

  try
    if trim(e_bydate.Text)<>'' then
    begin
      s1 := s1+' op_vt_date='+QtdBDMY(e_bydate.Date, '00:00:00', ' and ');
    end;

    if se_no.Value>0 then
    begin
      no := Round(se_no.Value);
      s1 := s1+' op_vt_no = '+QtdStr(no, ' and ');
    end;

    if trim(e_hn.Text)<>'' then
    begin
      s1 := s1+' op_hn = '+QtdStr(e_hn.Text, ' and ');
      exit;
    end;

    if trim(e_local_hn.Text)<>'' then
    begin
      s1 := s1+' op_hn_local = '+QtdStr(e_local_hn.text, ' and ');
      exit;
    end;

    if trim(e_name.Text)<>'' then
    begin
      s1 := s1+' op_name like '+QtdStr(e_name.Text+'%', ' and ');
    end;

    if trim(e_surname.Text)<>'' then
    begin
      s1 := s1+' op_sname like '+QtdStr(e_surname.Text+'%', ' and ');
    end;

    if trim(e_id_no.Text)<>'' then
    begin
      s1 := s1+' op_id_no = '+QtdStr(e_id_no.Text, ' and ');
    end;

    if trim(e_passport_no.Text)<>'' then
    begin
      s1 := s1+' op_passport_no = '+QtdStr(e_passport_no.Text, ' and ');
    end;
  finally
    s1 := ACQtdStr(s1, 5)+'';
    //cds_trafered_h.Close;
    //cds_trafered_d.Close;
    //cds_trafered_h.CommandText := s1+s2;

    cds_trafered_h.AfterScroll := nil;
    cds_trafered_d.AfterScroll := nil;
    //cds_trafered_h.DisableControls;
    //cds_trafered_d.DisableControls;
    cds_trafered_h.CommandText := s1;
    cds_trafered_d.CommandText := s2;
    cds_trafered_h.Data := cds_trafered_h.DataRequest(VarArrayOf([s1, s2]));
    //ClientDataSet1.Data := ClientDataSet1.DataRequest(VarArrayOf([s1, s2]));
    //ClientDataSet1.Data := ClientDataSet1.DataRequest(s1+s2);
    //cds_trafered_h.EnableControls;
    //cds_trafered_d.EnableControls;
    //cds_trafered_h.AfterScroll := cds_trafered_hAfterScroll;
    //cds_trafered_d.AfterScroll := cds_trafered_dAfterScroll;
    if cds_trafered_h.IsEmpty then
    begin
      if siLang1.ActiveLanguage=1 then
        showmessage('ไม่พบข้อมูล')
      else
        showmessage('No data.');
    end
    else
    begin
      try
        at_add_assign.Enabled := true;
        at_edit_assign.Enabled := true;
        at_cancel_assign.Enabled := true;
        at_return_cancel.Enabled := true;
        l_recordcount.Caption := format('%d', [cds_trafered_h.RecordCount]);
        cds_trafered_h.DisableControls;
        cds_trafered_d.DisableControls;
        cds_trafered_h.Filter := 'op_new_sts=''NEW''';
        cds_trafered_h.Filtered := true;
        l_newcount.Caption := format('%d', [cds_trafered_h.RecordCount]);
        cds_trafered_h.Filter := 'op_new_sts=''OLD''';
        cds_trafered_h.Filtered := true;
        l_oldcount.Caption := format('%d', [cds_trafered_h.RecordCount]);
        cds_trafered_h.Filtered := false;

        GetAR(user.pb_cmp_cd, cds_trafered_h.FieldByName('op_hn').AsString);//get ar ตาม hn

      finally
        cds_trafered_h.EnableControls;
        cds_trafered_d.EnableControls;
        cds_trafered_h.AfterScroll := cds_trafered_hAfterScroll;
        cds_trafered_d.AfterScroll := cds_trafered_dAfterScroll;
        cds_trafered_hAfterScroll(cds_trafered_h);
        cds_trafered_dAfterScroll(cds_trafered_d);
        //cds_trafered_h.EnableControls;
        //cds_trafered_d.EnableControls;
      end;
    end;
  end;
end;

procedure TTranferedFra.cds_trafered_hCalcFields(DataSet: TDataSet);
var
  //A: TAges;
  S: string;
begin
  if not DataSet.FieldByName('op_birth').IsNull then
  begin
    //A := GetAges(DataSet.FieldByName('op_birth').AsDateTime);
    //DataSet.FieldByName('cal_age_yr').AsString := 'อายุ '+A.Ages+' ปี '+A.Month+' เดือน';
    S := Ages(DataSet.FieldByName('op_birth').AsDateTime, now);
    DataSet.FieldByName('cal_age_yr').AsString := S;
  end;
end;

procedure TTranferedFra.at_searchExecute(Sender: TObject);
//var
  //i: integer;
begin
  //i := GetTickCount;
  if not showing then
    exit;
  FTiming := GetTickCount;
  DoSearch;
  ShowTiming(GetTickCount-FTiming);
  //showmessage(inttostr(GetTickCount-i));
  //e_package.Enabled := false;
end;

procedure TTranferedFra.bConsentClick(Sender: TObject);
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;
  {dm_prinserver.PrintAssign(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
    'reg_evaluation.rtm', cb_preview.Checked, MainFrm.bb_option.Down);}
  dm_prinserver.PrinteConsent(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          'reg_consent.rtm', cb_preview.Checked, MainFrm.bb_option.Down);
end;

procedure TTranferedFra.bConsentEngClick(Sender: TObject);
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;
  {dm_prinserver.PrintAssign(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
    'reg_evaluation.rtm', cb_preview.Checked, MainFrm.bb_option.Down);}
  dm_prinserver.PrinteConsent_Eng(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          'reg_consent_eng.rtm', cb_preview.Checked, MainFrm.bb_option.Down);
end;

procedure TTranferedFra.bPrintAssignClick(Sender: TObject);
var
  print_dep, dep: string;
  VComment: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;
  {dm_prinserver.PrintAssign(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
    'reg_assign.rtm', cb_preview.Checked, MainFrm.bb_option.Down);}
  if cds_trafered_d.IsEmpty then
    exit;


  VComment := '';
  try
    FrmComment := TFrmComment.Create(application);
    FrmComment.Caption := 'ระบุเหตุผลที่พิมพ์ OPD Card';
    if FrmComment.ShowModal = mrCancel then
    begin
      MessageDlg('ไม่ระบุเหตุผลไม่สามารถพิมพ์ OPD Card ได้', mtError, [mbOK], 0);
      exit;
    end
    else
      VComment := FrmComment.Memo_comment.Lines.Text;
  finally
    FrmComment.Free;
  end;

  frmLogin.e_user.Text := '';
  // frmLogin.e_password.Text :=  (user.pb_user_pwd);
  frmLogin.e_password.Text := '';

  if frmLogin.ShowModal = mrCancel then
    exit;

  dep := cds_trafered_d.FieldByName('pb_dep_cd').AsString;
  print_dep := 'reg_assign_'+user.pb_cmp_cd+'_'+dep+'.rtm';
  if not FileExists(path+F_REPORT_PATH+print_dep) then
  begin
    print_dep := 'reg_assign.rtm';
  end;
//  dm_prinserver.PrintSlip(user.pb_cmp_cd,
//          cds_trafered_h.FieldByName('op_hn').AsString,
//          cds_trafered_h.FieldByName('op_vt_no').AsInteger,
//          cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
//          cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
//          cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
//          print_dep, cb_preview.Checked, MainFrm.bb_option.Down);

  dm_prinserver.PrintSlip_BMI(user.pb_cmp_cd,
          cds_trafered_h.FieldByName('op_hn').AsString,
          cds_trafered_h.FieldByName('op_vt_no').AsInteger,
          cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
          cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
          cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          print_dep, cb_preview.Checked, MainFrm.bb_option.Down, 0);


  // เก็บข้อมูล เหตุผล + ใคร  Print OPD Card add by art
  try
    sText := 'insert into opdcard_print_log '
          + '(pb_cmp_cd, '
          +'op_hn, '
          +'op_vt_date, '
          +'op_vt_no, '
          +'op_asgn_date, '
          +'op_asgn_no, '
          +'comment, '
          +'pb_user, '
          +'pb_dep_print) values '
          +'( '''+(User.pb_cmp_cd)+''', '
          +''''+cds_trafered_h.FieldByName('op_hn').AsString+''' , '
          +''''+FormatDateTime('yyyy-mm-dd 00:00:00', cds_trafered_h.FieldByName('op_vt_date').AsDateTime)+''', '
          +''+IntToStr(cds_trafered_h.FieldByName('op_vt_no').AsInteger)+', '
          +''''+FormatDateTime('yyyy-mm-dd 00:00:00', cds_trafered_d.FieldByName('op_asgn_date').AsDateTime)+''', '
          +''+IntToStr(cds_trafered_d.FieldByName('op_asgn_no').AsInteger)+', '
          +''''+VComment+''', '
          +''''+frmLogin.e_user.Text+''', '
          +''''+dep+''') ';
    Update.CommandText := sText;
    Update.Execute;
  except

  end;

  {dm_prinserver.PrintSlip(user.pb_cmp_cd,
          cds_trafered_h.FieldByName('op_hn').AsString,
          cds_trafered_h.FieldByName('op_vt_no').AsInteger,
          cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
          cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
          cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          'reg_assign.rtm', cb_preview.Checked, MainFrm.bb_option.Down);}
end;

procedure TTranferedFra.Button1Click(Sender: TObject);
begin
  if cds_trafered_h.IsEmpty then
    exit;

  if AdmitShape.Brush.Color=clred then
  begin
    MessageDlg('Admit แล้วไม่สามารถส่งได้', mtWarning, [mbOK], 0);
    exit;
  end;

  frmLogin.e_user.Text := '';
  //frmLogin.e_password.Text :=  (user.pb_user_pwd);
  frmLogin.e_password.Text := '';

  if frmLogin.ShowModal=mrCancel then
    exit;

  if not showing then
    exit;

  try
  Update.CommandText := 'update opt_assign set AD_STS = ''ADMITINFORM'', '
               +'PB_USER_LAST = PB_USER_CREATE, '
               +'PB_USER_NOW = '''+user.pb_user_cd+''' '
               +' where pb_cmp_cd='+
                QtdStr(user.pb_cmp_cd, ' and op_hn=')+
                QtdStr(cds_trafered_h.FieldByName('op_hn'), ' and op_vt_date=')+
                QtdBDMY_WO_TIME(cds_trafered_d.FieldByName('op_vt_date'), ' and op_vt_no=')+
                QtdStr(cds_trafered_d.FieldByName('op_vt_no'), ' and op_asgn_date=')+
                QtdBDMY_WO_TIME(cds_trafered_d.FieldByName('op_asgn_date'), ' and op_asgn_no=')+
                QtdStr(cds_trafered_d.FieldByName('op_asgn_no'), ' ');
  Update.Execute;

  Update.CommandText := 'update opt_visit set op_vt_sts = ''ADMIT'', '
       +'PB_USER_LAST = PB_USER_CREATE, '
       +'PB_USER_NOW = '''+user.pb_user_cd+''' '
       +'where pb_cmp_cd='+
       QtdStr(user.pb_cmp_cd, ' and op_hn=')+
       QtdStr(cds_trafered_h.FieldByName('op_hn'), ' and op_vt_date=')+
       QtdBDMY_WO_TIME(cds_trafered_d.FieldByName('op_vt_date'), ' and op_vt_no=')+
       QtdStr(cds_trafered_d.FieldByName('op_vt_no'), ' ');
  Update.Execute;

  except
    raise Exception.Create('ส่ง Admit ไม่สำเร็จ กรุณาลองอีกครั้ง');
  end;

  DoSearch;

  ShowMessage('ส่ง Admit แล้ว');
end;

procedure TTranferedFra.b_aia_groupClick(Sender: TObject);
var
  print_dep, dep: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;
  if cds_trafered_d.IsEmpty then
    exit;
  dep := cds_trafered_d.FieldByName('pb_dep_cd').AsString;
  print_dep := 'reg_aia_group.rtm';
  if FileExists(path+F_REPORT_PATH+print_dep) then
  begin
    dm_prinserver.PrinteAiaGroup(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          print_dep, cb_preview.Checked, MainFrm.bb_option.Down);
  end;
end;

procedure TTranferedFra.b_aia_monthClick(Sender: TObject);
var
  print_dep, dep: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;
  if cds_trafered_d.IsEmpty then
    exit;
  dep := cds_trafered_d.FieldByName('pb_dep_cd').AsString;
  print_dep := 'reg_aia_month.rtm';
  if FileExists(path+F_REPORT_PATH+print_dep) then
  begin
    dm_prinserver.PrinteAiaMonth(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          print_dep, cb_preview.Checked, MainFrm.bb_option.Down);
  end;
end;

procedure TTranferedFra.b_claim_erClick(Sender: TObject);
var
  print_dep, dep: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;
  if cds_trafered_d.IsEmpty then
    exit;
  dep := cds_trafered_d.FieldByName('pb_dep_cd').AsString;
  print_dep := 'reg_claim_er.rtm';
  if FileExists(path+F_REPORT_PATH+print_dep) then
  begin
    dm_prinserver.PrinteCliamER(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          print_dep, cb_preview.Checked, MainFrm.bb_option.Down);
  end;
end;

procedure TTranferedFra.b_claim_opdClick(Sender: TObject);
var
  print_dep, dep: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;
  if cds_trafered_d.IsEmpty then
    exit;
  dep := cds_trafered_d.FieldByName('pb_dep_cd').AsString;
  print_dep := 'reg_claim_opd.rtm';
  if FileExists(path+F_REPORT_PATH+print_dep) then
  begin
    dm_prinserver.PrinteCliamOPD2(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          print_dep, cb_preview.Checked, MainFrm.bb_option.Down);
  end;
end;

procedure TTranferedFra.b_doctorClick(Sender: TObject);
var
  print_dep, dep: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;
  if cds_trafered_d.IsEmpty then
    exit;
  dep := cds_trafered_d.FieldByName('pb_dep_cd').AsString;
  print_dep := 'reg_doctor_er.rtm';
  if FileExists(path+F_REPORT_PATH+print_dep) then
  begin
    dm_prinserver.PrinteDoctorER(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          print_dep, cb_preview.Checked, MainFrm.bb_option.Down);
  end;
end;

procedure TTranferedFra.b_educateClick(Sender: TObject);
var
  print_dep, dep: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;
  {dm_prinserver.PrintAssign(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
    'reg_evaluation.rtm', cb_preview.Checked, MainFrm.bb_option.Down);}
  if cds_trafered_d.IsEmpty then
    exit;
  dep := cds_trafered_d.FieldByName('pb_dep_cd').AsString;
  print_dep := 'reg_educate_'+user.pb_cmp_cd+'_'+dep+'.rtm';
  if not FileExists(path+F_REPORT_PATH+print_dep) then
  begin
    print_dep := 'reg_educate.rtm';
  end;
  dm_prinserver.PrinteValuationForm(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          print_dep, cb_preview.Checked, MainFrm.bb_option.Down);
end;

procedure TTranferedFra.b_evaluationClick(Sender: TObject);
var
  print_dep, dep: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;
  {dm_prinserver.PrintAssign(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
    'reg_evaluation.rtm', cb_preview.Checked, MainFrm.bb_option.Down);}
  if cds_trafered_d.IsEmpty then
    exit;
  dep := cds_trafered_d.FieldByName('pb_dep_cd').AsString;
  print_dep := 'reg_evaluation_'+user.pb_cmp_cd+'_'+dep+'.rtm';
  if not FileExists(path+F_REPORT_PATH+print_dep) then
  begin
    print_dep := 'reg_evaluation.rtm';
  end;
  dm_prinserver.PrinteValuationForm(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          print_dep, cb_preview.Checked, MainFrm.bb_option.Down);
  {if DefaultPRT.PRT_OPD_EVALUATION1 then
    dm_prinserver.PrinteValuationForm(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          'reg_evaluation1.rtm', cb_preview.Checked, MainFrm.bb_option.Down);}
  {dm_prinserver.PrinteValuationForm(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          'reg_evaluation-contentious.rtm', cb_preview.Checked, MainFrm.bb_option.Down);}
end;

procedure TTranferedFra.b_opd_current_summarryClick(Sender: TObject);
var
  print_dep, dep: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;
  if cds_trafered_d.IsEmpty then
    exit;
  dep := cds_trafered_d.FieldByName('pb_dep_cd').AsString;
  print_dep := 'reg_CurrentSummary_'+user.pb_cmp_cd+'_'+dep+'.rtm';
  if FileExists(path+F_REPORT_PATH+print_dep) then
  begin
    PRT_FROM_KIDNEY_DEP := True;
    dm_prinserver.PrintOpdCurrentSummaryForm(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          print_dep, cb_preview.Checked, MainFrm.bb_option.Down);
  end;
end;

procedure TTranferedFra.at_clearExecute(Sender: TObject);
begin
  if not showing then
    exit;
  SetPanalTextDef(Panel4, 1);
  //e_bydate.Text := '';
  se_no.Value := 0;
  if e_bydate.Enabled then
    e_bydate.SetFocus
  else
    e_local_hn.SetFocus;
end;

procedure TTranferedFra.edb_pb_dep_cdPropertiesChange(Sender: TObject);
begin
  TcxTextEdit(Sender).OnExit := edb_pb_dep_cdExit;
end;

procedure TTranferedFra.edb_pb_dep_cdKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  NextKeyEnter(FForm.Handle, Key, Shift);
end;

procedure TTranferedFra.edb_pb_dep_cdExit(Sender: TObject);
var
  C: TCommonSearch;
begin
  with dm_reg do
  begin
    try
      if trim(cds_trafered_d.FieldByName('pb_dep_cd').AsString)='' then
      begin
        cds_trafered_d.FieldByName('pb_dep_cd').AsString := '';
        cds_trafered_d.FieldByName('pb_dep_des').AsString := '';
        exit;
      end;

      C := Search(cds_search, 'select pb_dep_cd, pb_dep_des from pbm_depart where pb_dep_cd like '+
           QtdStr(cds_trafered_d.FieldByName('pb_dep_cd').AsString+'%', '')+' order by pb_dep_cd', 'pb_dep_cd;pb_dep_des');
      if C.code<>'' then
      begin
        cds_trafered_d.FieldByName('pb_dep_cd').AsString := C.code;
        cds_trafered_d.FieldByName('pb_dep_des').AsString := C.description;
      end
      else
        TcxTextEdit(Sender).SetFocus;
    finally
      TcxTextEdit(Sender).OnExit := nil;
    end;
  end;
end;

procedure TTranferedFra.edb_dr_cdPropertiesChange(Sender: TObject);
begin
  TcxTextEdit(Sender).OnExit := edb_dr_cdExit;
end;

procedure TTranferedFra.edb_dr_cdExit(Sender: TObject);
var
  C: TCommonSearch;
begin
  with dm_reg do
  begin
    try
      if trim(cds_trafered_d.FieldByName('dr_cd').AsString)='' then
      begin
        cds_trafered_d.FieldByName('dr_cd').AsString := '';
        cds_trafered_d.FieldByName('dr_des').AsString := '';
        exit;
      end;
      C := Search(cds_search, 'select em_cd, (pb_pfx_des||'' ''||em_name||'' ''||em_sname) as doc_name from emm_employee where em_cmp_cd='+
                   QtdStr(user.pb_cmp_cd, ' and em_type=''D'' and em_cd like ')+QtdStr(cds_trafered_d.FieldByName('dr_cd').AsString+'%', ''),
                   'em_cd;doc_name');
      if C.code<>'' then
      begin
        cds_trafered_d.FieldByName('dr_cd').AsString := C.code;
        cds_trafered_d.FieldByName('dr_des').AsString := C.description;
      end
      else
        TcxTextEdit(Sender).SetFocus;
    finally
      TcxTextEdit(Sender).OnExit := nil;
    end;
  end;
end;

procedure TTranferedFra.edb_dr_cdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  TcxTextEdit(Sender).OnExit := edb_dr_cdExit;
end;

procedure TTranferedFra.edb_ar_codePropertiesChange(Sender: TObject);
begin
  TcxTextEdit(Sender).OnExit := edb_ar_codeExit;
end;

procedure TTranferedFra.edb_ar_codeExit(Sender: TObject);
var
  C: TCommonSearch;
begin
  with dm_reg do
  begin
    try
      if trim(cds_trafered_d.FieldByName('ar_code').AsString)='' then
      begin
        cds_trafered_d.FieldByName('ar_code').AsString := '';
        cds_trafered_d.FieldByName('ar_name').AsString := '';
        exit;
      end;
      C := Search(cds_search, 'select code, rtrim(firstname)||'' ''||rtrim(name1) as name from bcar where code like '+
           QtdStr(cds_trafered_d.FieldByName('ar_code').AsString+'%', '')+' order by code',
           'code;name');
      if C.code<>'' then
      begin
        cds_trafered_d.FieldByName('ar_code').AsString := C.code;
        cds_trafered_d.FieldByName('ar_name').AsString := C.description;
      end
      else
        TcxTextEdit(Sender).SetFocus;
    finally
      TcxTextEdit(Sender).OnExit := nil;
    end;
  end;
end;


procedure TTranferedFra.edb_fn_pay_cdPropertiesChange(Sender: TObject);
begin
  TcxTextEdit(Sender).OnExit := edb_fn_pay_cdExit;
end;

procedure TTranferedFra.edb_fn_pay_cdExit(Sender: TObject);
var
  C: TCommonSearch;
begin
  with dm_reg do
  begin
    try
      if trim(cds_trafered_d.FieldByName('fn_pay_cd').AsString)='' then
      begin
        cds_trafered_d.FieldByName('fn_pay_cd').AsString := '';
        cds_trafered_d.FieldByName('fn_pay_des').AsString := '';
        exit;
      end;
      C := Search(cds_search, 'select fn_pay_cd, fn_pay_des from fnm_pay where fn_pay_cd like '+
           QtdStr(cds_trafered_d.FieldByName('fn_pay_cd').AsString+'%', '')+' order by fn_pay_cd',
             'fn_pay_cd;fn_pay_des');
      if C.code<>'' then
      begin
        cds_trafered_d.FieldByName('fn_pay_cd').AsString := C.code;
        cds_trafered_d.FieldByName('fn_pay_des').AsString := C.description;
      end
      else
        TcxTextEdit(Sender).SetFocus;
    finally
      TcxTextEdit(Sender).OnExit := nil;
    end;
  end;
end;

procedure TTranferedFra.aPrintAssignExecute(Sender: TObject);
begin
  //
  dm_prinserver.PrintAssign(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_h.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_h.FieldByName('op_asgn_date').AsDateTime,
    'reg_assign.rtm', cb_preview.Checked, MainFrm.bb_option.Down);
end;

procedure TTranferedFra.at_add_assignExecute(Sender: TObject);
begin
  xVComment := '';
  if not showing then
    exit;
  cds_trafered_d.Append;
  EnableControl(sb_control, 1);
  at_add_assign.Enabled := false;
  at_edit_assign.Enabled := false;
  at_cancel_assign.Enabled := false;
  at_return_cancel.Enabled := false;
  at_save_assign.Enabled := false;
  at_cancel.Enabled := true;
  at_post.Enabled := true;
  at_search.Enabled := false;
  at_clear.Enabled := false;
  g_old_trafer_h.Enabled := false;
  g_old_trafer_d.Enabled := false;
  XLabel(sb_control);

  e_package.Enabled := true;
  if trim(cds_trafered_d.FieldByName('mk_pack_cd').AsString)<>'' then
    begin
      cb_checkup.Checked := true;
      e_ar_cd.Enabled := false;
      e_insure_cd.Enabled := e_ar_cd.Enabled;
      //e_package.Enabled := true;
    end
    else
    begin
      cb_checkup.Checked := false;
      e_ar_cd.Enabled := true;
      e_insure_cd.Enabled := e_ar_cd.Enabled;
      //e_package.Enabled := false;
    end;
  //cds_trafered_d.Insert;
  cds_trafered_d.FieldByName('op_send_sts').AsString := 'ASGNSENDSTS0';//'ASGNSPECIFYDR0';
  cds_trafered_d.FieldByName('op_specify_dr_sts').AsString := 'ASGNSPECIFYDR1';
  cds_trafered_d.FieldByName('dr_cd').AsString := 'NODOC';
  cds_trafered_d.FieldByName('fn_pay_cd').AsString := '1';
  cds_trafered_d.FieldByName('ar_code').AsString := '.';
  cds_trafered_d.FieldByName('INSUR_CODE').AsString := '';
  cds_trafered_d.FieldByName('fn_amount').AsString := '0.00';
  e_dep_cd.SetFocus;
end;

procedure TTranferedFra.Finallylize;
var
   hInputForm, hEdit, hButton: HWND;
begin
   hInputForm := Screen.Forms[0].Handle;
   if (hInputForm <> 0) then
   begin
     hEdit := FindWindowEx(hInputForm, 0, 'TEdit', nil);
     {
       // Change button text:
       hButton := FindWindowEx(hInputForm, 0, 'TButton', nil);
       SendMessage(hButton, WM_SETTEXT, 0, Integer(PChar('Cancel')));
     }
     SendMessage(hEdit, EM_SETPASSWORDCHAR, Ord('*'), 0);
   end;
end;

procedure TTranferedFra.Initialize;
begin
  DisableControl(sb_control, 1);
  ActionDisableControl(self);
  e_bydate.Date := now;
  at_search.Enabled := true;
  at_clear.Enabled := true;
  cds_specify_sts.CommandText := 'select * from pbm_record_status where pb_rec_cd like ''ASGNSPECIFYDR%''';
  cds_specify_sts.Open;
  cds_assign_sts.CommandText := 'select * from pbm_record_status where pb_rec_cd like ''ASGNSENDSTS%''';
  cds_assign_sts.Open;
end;

procedure TTranferedFra.InputBoxSetPasswordChar(var Msg: TMessage);
var
   hInputForm, hEdit, hButton: HWND;
begin
   hInputForm := Screen.Forms[0].Handle;
   if (hInputForm <> 0) then
   begin
     hEdit := FindWindowEx(hInputForm, 0, 'TEdit', nil);
     {
       // Change button text:
       hButton := FindWindowEx(hInputForm, 0, 'TButton', nil);
       SendMessage(hButton, WM_SETTEXT, 0, Integer(PChar('Cancel')));
     }
     SendMessage(hEdit, EM_SETPASSWORDCHAR, Ord('*'), 0);
   end;
end;

procedure TTranferedFra.at_cancelExecute(Sender: TObject);
begin
  if not showing then
    exit;
  sOld_pay_cd := '';
  cds_trafered_d.Cancel;
  DisableControl(sb_control, 1);
  at_add_assign.Enabled := true;
  at_edit_assign.Enabled := true;
  at_cancel_assign.Enabled := true;
  at_return_cancel.Enabled := true;
  at_cancel.Enabled := false;
  at_post.Enabled := false;
  at_search.Enabled := true;
  at_clear.Enabled := true;
  g_old_trafer_h.Enabled := true;
  g_old_trafer_d.Enabled := true;
  //at_save_assign.Enabled := true;
end;

procedure TTranferedFra.at_edit_assignExecute(Sender: TObject);
begin
  xVComment := '';
  sOld_pay_cd := '';
  if cds_trafered_d.FieldByName('op_asgn_fn_sts').AsString<>'' then
  begin
    ShowMessage('ปิดใบยาเรียบร้อยแล้วไม่สามารถแก้ไขได้');
    exit;
  end;

  if not showing then
    exit;

  sOld_pay_cd := cds_trafered_d.FieldByName('fn_pay_cd').AsString;
  cds_trafered_d.Edit;
  EnableControl(sb_control, 1);
  at_add_assign.Enabled := false;
  at_edit_assign.Enabled := false;
  at_cancel_assign.Enabled := false;
  at_return_cancel.Enabled := false;
  at_save_assign.Enabled := false;
  at_cancel.Enabled := true;
  at_post.Enabled := true;
  at_search.Enabled := false;
  at_clear.Enabled := false;
  DoMessagePaySts;
  //XLabel(sb_control);
  g_old_trafer_h.Enabled := false;
  g_old_trafer_d.Enabled := false;
  //at_save_assign.Enabled := true;
  cb_checkup.Enabled := false;
  e_package.Enabled := false;
  if cb_checkup.Checked then
  begin
    e_ar_cd.Enabled := false;
    e_insure_cd.Enabled := e_ar_cd.Enabled;
  end;
  {if trim(cds_trafered_d.FieldByName('mk_pack_cd').AsString)<>'' then
    begin
      cb_checkup.Checked := true;
      e_ar_cd.Enabled := false;
      e_package.Enabled := true;
    end
    else
    begin
      cb_checkup.Checked := false;
      e_ar_cd.Enabled := true;
      e_package.Enabled := false;
    end;}
end;

procedure TTranferedFra.at_postExecute(Sender: TObject);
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
var
  Dateserver: string;
  s: string;
  chk_fn_pay_cd2: string;

  NewString: string;
  ClickedOK: Boolean;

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

 var
   InputString: string;

begin
  AuthenError := False;
  Authen_success := False;

  if e_pay_cd.Text ='3' then
  begin

    s := 'select count(*) xcount from opt_assign '
      +'where op_vt_date = '''+FormatDateTime('yyyy-mm-dd 00:00:00', cds_trafered_h.FieldByName('op_vt_date').AsDateTime)+''' '
      +'and op_vt_no = '+IntToStr(cds_trafered_h.FieldByName('op_vt_no').AsInteger)+' '
      +'and op_hn = '''+cds_trafered_h.FieldByName('op_hn').AsString+''' '
      +'and dr_cd = '''+cds_trafered_d.FieldByName('dr_cd').AsString+''' '
      +'and pb_dep_cd = '''+e_dep_cd.Text+''' '
      +'and fn_pay_cd = ''3'' and op_asgn_sts <> ''CANCEL'' ';
    cds_temp.Data := cds_temp.DataRequest(s);

    if cds_temp.FieldByName('xcount').AsInteger > 0 then
    begin
      cds_trafered_d.CancelUpdates;
      DisableControl(sb_control, 1);
      at_add_assign.Enabled := true;
      at_edit_assign.Enabled := true;
      at_cancel_assign.Enabled := true;
      at_return_cancel.Enabled := true;
      at_cancel.Enabled := false;
      at_post.Enabled := false;
      at_search.Enabled := true;
      at_clear.Enabled := true;
      g_old_trafer_h.Enabled := true;
      g_old_trafer_d.Enabled := true;
      cds_temp.Close;
      ShowMessage('มีสิทธิ์ ปกส กับ หมอนี้แล้วไม่สามารถใช้ได้');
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

  if (trim(cds_trafered_h.FieldByName('op_id_no').AsString) = '') and (trim(cds_trafered_h.FieldByName('op_ssn_no').AsString) = '') then
  begin
    if ((sOld_pay_cd = '1') and (e_pay_cd.Text ='3')) then
    begin

      if (MessageDlg('ผู้ป่วยไม่มีเลขบัตรประชาชนและเลขประกันสังคม'+sLineBreak
        +'ยืนยันการเปลี่ยนสิทธิ์ ต้อง ให้ หน.งาน Approve ', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        sApproveCode := '';
        sApproveFullname := '';


//        PostMessage(Handle, InputBoxMessage, 0, 0);
//        InputString := InputBox('Password', 'Please Enter a Password', '');
//       InputString := '';
//       if ((not InputQuery('ใส่รหัสผ่าน เพื่อ Approve','รหัสผ่าน',InputString)) or (trim(InputString) = '')) then
//       begin
//         at_cancelExecute(Sender);
//         exit;
//       end;
        frmLogin.sWhere := 'and b.reg_approve = ''Y'' ';
        frmLogin.e_user.Text := '';
        frmLogin.e_password.Text := '';
//        AutoInsertName;

        if frmLogin.ShowModal = mrCancel then
        begin
          at_cancelExecute(Sender);
          exit;
        end;

        sApproveCode := frmLogin.e_user.Text;
        sApproveFullname := userFullname(cds_temp, User.pb_cmp_cd, sApproveCode);

        goto l1;
      end
      else
      begin
        at_cancelExecute(Sender);
        exit;
      end;
    end;
  end;


  xVComment := '';

  if not showing then
    exit;

  if not DoCheck then
    exit;


//เช็คสิทธิ์ก่อนส่งตัว

  if e_pay_cd.Text = '1' then
    goto l1;

  if DefaultVAR.KNT3_DISABLERIGTH = 'Y' then
    goto l1;


  if chk_sso = false then
  begin
    at_cancelExecute(Sender);
    Exit;
  end;

  ChildMonth := chk_birth_month(e_hn.Text);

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
        if ((e_pay_cd.Text = 'พก') or (e_pay_cd.Text = '8')) or
          ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
        begin
          e_pay_cd.Text := '';
          MessageDlg('ผู้ป่วยใช้สิทธิ ปกส. / UC / พก ไม่ได้', mtError, [mbOK], 0);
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
                sLineBreak + '                ไม่สามารถส่งตัวได้', mtError, [mbOK], 0);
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
        MessageDlg('ผู้ป่วยนี้มีสิทธิ ปกส. ใช้สิทธิ ฮ/ UC  ไม่ได้', mtError, [mbOK], 0);
        e_pay_cd.SetFocus;
        exit;
      end
      else if (ChkAuthen_code = 'SSS') and
        ((e_pay_cd.Text = 'พก') or (chk_fn_pay_cd2 = 'U')) then
      // (e_pay_cd.Text = 'N') then
      begin
        e_pay_cd.Text := '';
        MessageDlg('ผู้ป่วยนี้มีสิทธิ ปกส. ใช้สิทธิ  UC / พก  ไม่ได้', mtError, [mbOK], 0);
        e_pay_cd.SetFocus;
        exit;
      end
      else if (ChkAuthen_code = 'UCS') and
        ((e_pay_cd.Text = 'ฝ') or (e_pay_cd.Text = '8') or
          (chk_fn_pay_cd2 = 'S')) then // (e_pay_cd.Text = '3') then
      begin
        e_pay_cd.Text := '';
        MessageDlg('ผู้ป่วยนี้มีสิทธิ UC ใช้สิทธิ ปกส. / พก  ไม่ได้', mtError, [mbOK], 0);
        e_pay_cd.SetFocus;
        exit;
      end
      else if (ChkAuthen_code = 'UCS') and
        ((e_pay_cd.Text = 'พก') or (chk_fn_pay_cd2 = 'S')) then
      // (e_pay_cd.Text = '3') then
      begin
        e_pay_cd.Text := '';
        MessageDlg('ผู้ป่วยนี้มีสิทธิ UC ใช้สิทธิ ปกส. / พก  ไม่ได้', mtError, [mbOK], 0);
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
              'ใช้ได้เฉพาะสิทธิ พก ของรพ.กล้วยน้ำไทเท่านั้น', mtError, [mbOK], 0);
          e_pay_cd.SetFocus;
          exit;
        end;
      end;
    end;
  end
  else
  // ให้ระบุเหตุผลที่จะส่งตัวกรณีตรวจสอบสิทธิไม่ได้
  begin
    if trim(xVComment) = '' then
    begin
      if ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
      begin
        try
          FrmComment := TFrmComment.Create(application);
          if FrmComment.ShowModal = mrCancel then
          begin
            xVComment := '';
            e_pay_cd.Text := '';
            MessageDlg('ไม่ระบุเหตุผลไม่สามารถส่งตัวได้', mtError, [mbOK], 0);
            e_pay_cd.SetFocus;
            exit;
          end
          else
            xVComment := FrmComment.Memo_comment.Lines.Text;
        finally
          FrmComment.Free;
        end;
      end;
    end;
  end;

//end เช็คสิทธิ์ก่อนส่งตัว

l1:

  if cds_trafered_d.State=dsBrowse then
    cds_trafered_d.Edit;

  dm_master.FinanceShowMessage(e_pay_cd.Text);
  Update.CommandText := 'select pb_sec_cmp_cd, pb_sec_cd from emm_employee where em_cmp_cd='+
                                  QtdStr(user.pb_cmp_cd, ' and em_cd=')+
                                  QtdStr(cds_trafered_D.FieldByName('dr_cd'), ' ');

  Update.Data := Update.DataRequest(Update.CommandText);
  cds_trafered_D.FieldByName('pb_sec_cmp_cd').AsString := Update.FieldByName('pb_sec_cmp_cd').AsString;
  cds_trafered_D.FieldByName('pb_sec_cd').AsString := Update.FieldByName('pb_sec_cd').AsString;
  //cds_trafered_D.Post;

  cds_trafered_d.Post;
  DisableControl(sb_control, 1);
  at_add_assign.Enabled := true;
  at_edit_assign.Enabled := true;
  at_cancel_assign.Enabled := true;
  at_return_cancel.Enabled := true;
  at_cancel.Enabled := false;
  at_post.Enabled := false;
  at_search.Enabled := true;
  at_clear.Enabled := true;
  g_old_trafer_h.Enabled := true;
  g_old_trafer_d.Enabled := true;
  at_save_assign.Enabled := cds_trafered_d.ChangeCount>0
end;

procedure TTranferedFra.cds_trafered_dBeforePost(DataSet: TDataSet);
var
  D: TDateTime;
  AYear, AMonth, ADay, AHour, AMinute, ASecond, AMilliSecond: Word;
begin
  //ass.op_asgn_date, ass.op_asgn_time, ltrim(rtrim(substr(char(day(ass.op_asgn_date)),1,2))) ||''/''|| ltrim(rtrim(substr(char(month(ass.op_asgn_date)),1,2))) ||''/''|| substr(char(year(ass.op_asgn_date)+543),1,4) ||'' ''|| char(time(ass.op_asgn_time)) as asgndatetime, '+
  with dm_reg do
  begin
    case DataSet.State of
      dsInsert: begin
                  //D := GetDateTimeFromServer(dm_master.socket_conn);
                  D := dm_master.GetDateTime;
                  DataSet.FieldByName('op_vt_no').AsInteger := cds_trafered_h.FieldByName('op_vt_no').AsInteger;
                  DataSet.FieldByName('op_vt_date').Value := cds_trafered_h.FieldByName('op_vt_date').Value;
                  DataSet.FieldByName('op_asgn_no').AsInteger := 1;
                  DataSet.FieldByName('op_asgn_date').AsString := FormatDateTime('dd/mm/yyyy', D);
                  DataSet.FieldByName('op_asgn_time').AsString := FormatDateTime('hh:mm:ss', D);
                  DataSet.FieldByName('op_hn').AsString := cds_trafered_h.Fieldbyname('op_hn').AsString;
                  DecodeDateTime(D, AYear, AMonth, ADay, AHour, AMinute, ASecond, AMilliSecond);
                  DataSet.FieldByName('asgndatetime').AsString := inttostr(ADay)+'/'+inttostr(AMonth)+'/'+inttostr(AYear+543)+' '+FormatDateTime('h:m:ss', D);
                  DataSet.FieldByName('pb_user_create').AsString := user.pb_user_cd;
                  DataSet.FieldByName('fn_amount').Value := e_fn_amount.Text;
                  //DataSet.FieldByName('pb_user_last').AsString := user.pb_user;
                  //DataSet.FieldByName('pb_user_now').AsString := user.pb_user;
                end;
      dsEdit  : begin
                  if trim(DataSet.fieldbyname('PB_USER_LAST').AsString)<>'' then
                  begin
                    DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_CREATE').AsString;
                    DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user_cd;
                  end
                  else
                  begin
                    DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_NOW').AsString;
                    DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user_cd;
                  end;
                end;
    end;
  end;
end;

procedure TTranferedFra.ds_trafered_dDataChange(Sender: TObject;
  Field: TField);
begin
  //if cds_trafered_d.ChangeCount>0 then
  //  at_save_assign.Enabled := true
  //else
    //at_save_assign.Enabled := false;
  at_save_assign.Enabled := cds_trafered_d.ChangeCount>0;
  if  cds_trafered_d.FieldByName('op_asgn_sts').AsString='C' then
  begin
    b_return_cancel.Glyph := nil;
    b_return_cancel.Action := at_return_cancel;
  end
  else
  begin
    b_return_cancel.Glyph := nil;
    b_return_cancel.Action := at_cancel_assign;
  end;

end;

procedure TTranferedFra.at_save_assignExecute(Sender: TObject);
var
  DeltaH, DeltaD: TClientDataSet;
  S1, S2, S3, S4, S5, Cmp, OLD, NEW: string;
  Assignx, I: integer;
  V: OleVariant;
  H, D: TBookmark;
  HD: THNData;
  DOC: TDOC;
  MISC: TMISC;
  P: PChar;
  CommandsStr1: TStringList;
  DT, VT_DATE, ASGN_DATE: TDateTime;
  //Nurse_c, Nurse_r, Nurse_u, Nurse_s: TStringList;
  Visit: integer;
  op_hn, cmd: string;

  function ANurse(CD: String): string;
  var
    ic: integer;
  begin
    Result := '';
    {for ic := 0 to Nu.Count-1 do
    begin
      if CD=Trim(Nu[ic]) then
      begin
        Exit;
      end;
    end;}
    cds_accept.Close;
    cds_accept.CommandText := 'select fn_fee_amt, fn_cd from fnm_pay where fn_pay_cd='''+CD+''' and show_sts = ''Y'' ';
    cds_accept.Open;

    if not cds_accept.IsEmpty then
    begin
      DefaultPRT.BUSINESSUNIT := Get_BU_From_Dep_Opd(op_hn, user.pb_cmp_cd, Assignx, DeltaD.FieldByName('op_asgn_date').AsDateTime, dm_master.socket_conn);

      Result := 'insert into fnt_op_keep('+
          'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
          'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
          'FN_CD, FN_AMT, '+
          ' FN_DISC_AMT, '+
          'FN_SERVCHR_AMT, '+
          'PB_USER_CREATE, PB_USER_NOW,PB_BU_CD) values ('+
          QtdStr(user.pb_cmp_cd)+
          ' current date, current time, '+
          QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', DeltaD.FieldByName('op_vt_date').AsDateTime))+
          QtdStr(Visit)+
          QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', DeltaD.FieldByName('op_asgn_date').AsDateTime))+
          QtdStr(Assignx)+
          QtdStr(op_hn)+
          QtdStr(user.pb_cmp_cd)+QtdStr(user.pb_cmp_cd)+
          QtdStr(cds_accept.FieldByName('fn_cd'))+
          QtdStr(cds_accept.FieldByName('fn_fee_amt'))+
          QtdStr(0)+
          QtdStr(0)+
          QtdStr(user.pb_user_cd)+
          QtdStr(user.pb_user_cd)+ QtdStr
            (DefaultPRT.BUSINESSUNIT, ')');
    end;
    cds_accept.Close;
  end;


  procedure DefaultNurse(CD: String);
  var
    ic: integer;
    Code: string;
    Result: string;
  begin
    Result := '';
    DefaultPRT.BUSINESSUNIT := Get_BU_From_Dep_Opd(op_hn, user.pb_cmp_cd, Assignx, DT, dm_master.socket_conn);
    cds_accept.Close;
    cds_accept.CommandText := 'select fn_pay_cd2 from fnm_pay where fn_pay_cd='''+CD+''' and show_sts = ''Y'' ';
    cds_accept.Open;
    Code := cds_accept.FieldByName('fn_pay_cd2').AsString;
    cds_accept.Close;
    cds_code.Close;
    cds_code.CommandText := 'select fn_cd, fn_amt from FNM_DEFAULT_PAID where pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_pay_cd='''+code+''' and fn_sts=''''';
    cds_code.Open;
    while not cds_code.Eof do
    begin
      Result := 'insert into fnt_op_keep('+
            'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
            'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
            'FN_CD, FN_AMT, '+
            'FN_DISC_AMT, '+
            'FN_SERVCHR_AMT, '+
            'PB_USER_CREATE, PB_USER_NOW,PB_BU_CD) values ('+
            QtdStr(user.pb_cmp_cd)+
            ' current date, current time, '+
            QtdBDMY_WO_TIME(DeltaD.FieldByName('op_vt_date').AsDateTime)+
            QtdStr(Visit)+
            QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', DT))+
            QtdStr(Assignx)+
            QtdStr(op_hn)+
            QtdStr(user.pb_cmp_cd)+QtdStr(user.pb_cmp_cd)+
            QtdStr(cds_code.FieldByName('fn_cd'))+
            QtdStr(cds_code.FieldByName('fn_amt'))+
            QtdStr(0)+
            QtdStr(0)+
            QtdStr(user.pb_user_cd)+
            QtdStr(user.pb_user_cd)+  QtdStr
           (DefaultPRT.BUSINESSUNIT, ')');
      Update.CommandText := Result;
      Update.Execute;
      cds_code.next;
    end;
    cds_code.Close;
    cds_accept.Close;
  end;

var
  suserFullname: string;
begin
  //
  frmLogin.e_user.Text := '';
  //frmLogin.e_password.Text :=  (user.pb_user_pwd);
  frmLogin.e_password.Text := '';

  if frmLogin.ShowModal=mrCancel then
    exit;

  if not showing then
    exit;

  if cds_trafered_h.ChangeCount=0 then
    exit;

  if trim(e_pay_cd.Text)='' then
  begin
    exit;
  end;

  suserFullname := userFullname(cds_temp, User.pb_cmp_cd, frmLogin.e_user.Text);


  {if cds_trafered_d.State=dsBrowse then
    cds_trafered_d.Edit;
  Update.CommandText := 'select pb_sec_cmp_cd, pb_sec_cd from emm_employee where em_cmp_cd='+
                                  QtdStr(user.pb_cmp_cd_cd, ' and em_cd=')+
                                  QtdStr(cds_trafered_D.FieldByName('dr_cd'), ' ');

  Update.Data := Update.DataRequest(Update.CommandText);
  cds_trafered_D.FieldByName('pb_sec_cmp_cd').AsString := Update.FieldByName('pb_sec_cmp_cd').AsString;
  cds_trafered_D.FieldByName('pb_sec_cd').AsString := Update.FieldByName('pb_sec_cd').AsString;
  cds_trafered_D.Post;    }
  DT := dm_master.GetDateTime;
  DeltaH := TClientDataSet.Create(self);
  DeltaD := TClientDataSet.Create(self);
  DeltaH.Data := cds_trafered_h.Delta;
  DeltaD.DataSetField := TDataSetField(DeltaH.Fields[DeltaH.fieldcount-1]);

  {if DefaultNurse.Nurse_EXCEPT<>'' then
  begin
    Nurse := TStringList.Create;
    Nurse.Delimiter := ',';
    Nurse.DelimitedText := DefaultNurse.Nurse_EXCEPT;
  end;}

  {if trim(DefaultNurse.Nurse_cd_c)<>'' then
  begin
    Nurse := TStringList.Create;
    Nurse.Delimiter := ',';
    Nurse.DelimitedText := DefaultNurse.Nurse_EXCEPT;
  end;}

  while not DeltaH.Eof do
  begin
    case DeltaH.UpdateStatus of
      usUnmodified: begin
                      while not DeltaD.Eof do
                      begin
                        S1 := DeltaH.FieldByName('op_hn').AsString;
                        S2 := QtdBDMY_WO_TIME(DeltaH.FieldByName('op_vt_date'), '');
                        S3 := DeltaH.FieldByName('op_vt_no').AsString;
                        case DeltaD.UpdateStatus of
                          usUnmodified: begin
                                          S1 := DeltaH.FieldByName('op_hn').AsString;
                                          S2 := QtdBDMY_WO_TIME(DeltaD.FieldByName('op_vt_date'), '');
                                          S3 := DeltaD.FieldByName('op_vt_no').AsString;
                                          s4 := DeltaD.FieldByName('op_asgn_no').AsString;
                                          VT_DATE := DeltaD.FieldByName('op_vt_date').AsDateTime;
                                          ASGN_DATE := DeltaD.FieldByName('op_asgn_date').AsDateTime;
                                          S5 := QtdBDMY_WO_TIME(DeltaD.FieldByName('op_asgn_date'), '');
                                          OLD := DeltaD.FieldByName('PB_DEP_CD').OldValue;
                                          //NEW := DeltaD.FieldByName('PB_DEP_CD').NewValue;
                                          DeltaD.Next;
                                          {$IFDEF SERIAL}
                                          //if DeltaD.FieldByName('PB_DEP_CD').OldValue<>DeltaD.FieldByName('PB_DEP_CD').NewValue then
                                          if OLD<>DeltaD.FieldByName('PB_DEP_CD').NewValue then
                                          begin
                                            DT := dm_master.GetDateTime;
                                            cmp := 'insert into PBT_PATIENT_MOVE('+
                                                   'pb_cmp_cd, OP_VT_DATE, OP_VT_NO, '+
                                                   'OP_ASGN_DATE, OP_ASGN_NO, PB_FRM_TYPE, '+
                                                   'PB_FRM_CD, PB_NOW_TYPE, PB_NOW_CD, '+
                                                   'PB_FRM_STAMP) '+
                                                   'values ( '+
                                                    QtdStr(user.pb_cmp_cd)+
                                                    QtdBDMY_WO_TIME(VT_DATE)+ //Formatdatetime('yyyy-mm-dd 00:00:00', DT))+
                                                    //QtdStr(DeltaD.FieldByName('OP_VT_NO'))+
                                                    S3+', '+
                                                    QtdBDMY_WO_TIME(ASGN_DATE)+
                                                    //QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', DT))+
                                                    //QtdStr(Assignx)+
                                                    //QtdStr(DeltaD.FieldByName('OP_ASGN_NO'))+
                                                    s4+', '+
                                                    QtdStr('DEPART')+

                                                    //QtdStr(user.pb_dep_cd)+
                                                    QtdStr(OLD)+
                                                    QtdStr('DEPART')+
                                                    //QtdStr(cds_assign.FieldByName('PB_DEP_CD'))+
                                                    QtdStr(DeltaD.FieldByName('PB_DEP_CD').AsString)+
                                                    QtdStrDateTime(')');

                                            Update.CommandText := cmp;
                                            Update.Execute;
                                          end;
                                          {$ENDIF}

                                          Update.CommandText := 'update opt_assign set '+
                                                SQLUpdate(DeltaD.FieldByName('OP_CHIEF'))+
                                                SQLUpdate(DeltaD.FieldByName('PB_DEP_CD'))+
                                                SQLUpdate(DeltaD.FieldByName('DR_CD'))+

                                                SQLUpdate(DeltaD.FieldByName('pb_sec_cmp_cd'))+
                                                SQLUpdate(DeltaD.FieldByName('pb_sec_cd'))+

                                                SQLUpdate(DeltaD.FieldByName('fn_amount'))+


                                                SQLUpdate(DeltaD.FieldByName('OP_SEND_STS'))+
                                                SQLUpdate(DeltaD.FieldByName('OP_SPECIFY_DR_STS'))+
                                                SQLUpdate(DeltaD.FieldByName('AR_CODE'))+
                                                SQLUpdate(DeltaD.FieldByName('INSUR_CODE'))+
                                                SQLUpdate(DeltaD.FieldByName('fn_pay_cd'))+
                                                //SQLUpdate(DeltaD.FieldByName('op_asgn_sts'))+
                                                SQLUpdate(DeltaD.FieldByName('pb_user_last'))+
                                                SQLUpdate(DeltaD.FieldByName('pb_user_now'));
                                          Update.CommandText := ACQtdStr(Update.CommandText)+
                                                ' where op_hn='+QtdStr(S1, ' and op_vt_date=')+
                                                S2+' and op_vt_no='+S3+' and op_asgn_no='+S4+' and pb_cmp_cd='+
                                                QtdStr(user.pb_cmp_cd, ' and op_asgn_date=')+S5;
                                          Update.Execute;

                                          try
                                            if sApproveCode <> '' then
                                            begin
                                            //บันทึก เปลี่ยนสิทฺธิ์ จาก 1 เป็น 3

                                              Cmp := 'insert into change_fncd_rigth ' +
                                                          '(pb_cmp_cd, op_hn, op_vt_date, '+
                                                          'op_vt_no, op_asgn_date, op_asgn_no, '+
                                                          'op_pay_cd, change_to_pay_cd, comment, ' +
                                                          'sent_sts, pb_user_create, pb_user_change, '+
                                                          ' pb_user_approve)values' +
                                                          '('''+User.pb_cmp_cd+''', '''+S1+''', '''+Formatdatetime('yyyy-mm-dd 00:00:00', VT_DATE)+''' , '+
                                                          ''''+S3+''', '''+Formatdatetime('yyyy-mm-dd 00:00:00', ASGN_DATE)+''', '+s4+', '+
                                                          '''1'', ''3'', '''', '+
                                                          '''Y'', '''+cds_trafered_d.FieldByName('pb_user_create').AsString+''', '''+user.pb_user_cd+''', '+
                                                          ''''+sapproveCode+''')';

                                               Update.CommandText := Cmp;
                                               Update.Execute;


                                               sAlert := 'แผนก เวชระเบียน '+sLineBreak
                                                      +'หน้าผู้ป่วยที่ส่งตัวแล้ว'+sLineBreak
                                                      +'รายละเอียด: เปลี่ยนสิทธิ์จาก เงินสด เป็น ปกส.'+sLineBreak
                                                      +'- ไม่มีเลขบัตรประชาชน '+sLineBreak
                                                      +'- ไม่มีเลข ปกส. '+sLineBreak+sLineBreak

                                                      +'GHN: '+ S1+sLineBreak
                                                      +'ชื่อ-สกุล ผู้ป่วย: '+cds_trafered_h.FieldByName('ptname').AsString+sLineBreak
                                                      +'visit no: '+S3+sLineBreak
                                                      +'visit date: '+Formatdatetime('yyyy-mm-dd', VT_DATE)+sLineBreak
                                                      +'Pn: '+s4+sLineBreak
                                                      +'Pn date: '+Formatdatetime('yyyy-mm-dd', ASGN_DATE)+sLineBreak+sLineBreak

                                                      +'จนท: ' + User.pb_cmp_des+sLineBreak
                                                      +'Approve by:  '+sApproveFullname+sLineBreak
                                                      +'วันที่-เวลา: '+DateTimeThai(DT, DT);

                                               try
                                                 dm_master.SentLineauto(token_changePaycd_Alert, sAlert, false,1,1);
                                               except
                                                 Cmp := 'update change_fncd_rigth set sent_sts = '''' '+
                                                      ' where op_hn='+QtdStr(S1, ' and op_vt_date=')+
                                                      S2+' and op_vt_no='+S3+' and op_asgn_no='+S4+' and pb_cmp_cd='+
                                                      QtdStr(user.pb_cmp_cd, ' and op_asgn_date=')+S5;
                                                 Update.CommandText := Cmp;
                                                 Update.Execute;
                                               end;

                                            end;

                                          except

                                          end;




                                        end;
                          usInserted  : begin

                                          //V := dm_reg.cds_genno.DataRequest(user.pb_cmp_cd+';ASSIGN');
                                          //V := Trim(V);
                                          //V := copy(V, 5, Length(V)-4);


                                          V := dm_reg.cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, 'ASSIGN', '']));
                                          V := trim(V[0]);
                                          Assignx := strtoint(V);
                                          Visit := DeltaD.FieldByName('op_vt_no').AsInteger;
                                          op_hn := DeltaD.FieldByName('op_hn').AsString;
                                          Update.CommandText :=
                                              'insert into opt_assign(mk_pack_cd, op_hn, pb_cmp_cd, op_vt_date, op_vt_no,'+
                                              'op_asgn_date, op_asgn_no, op_asgn_time, '+
                                              'op_chief, pb_dep_cd, pb_dep_cmp_cd, '+
                                              'dr_cd, dr_cmp_cd, op_send_sts, '+
                                              'op_specify_dr_sts, ar_code, insur_code, fn_pay_cd,'+
                                              'pb_sec_cmp_cd, pb_sec_cd, fn_amount, '+
                                              'pb_user_create, pb_user_last, pb_user_now,'+
                                              'pb_device)values('+
                                              QtdStr(DeltaD.FieldByName('mk_pack_cd'))+
                                              QtdStr(DeltaD.FieldByName('op_hn'))+
                                              QtdStr(user.pb_cmp_cd)+
                                              QtdStr(DeltaD.FieldByName('op_vt_date'))+
                                              QtdStr(DeltaD.FieldByName('op_vt_no'))+
                                              QtdStr(DeltaD.FieldByName('op_asgn_date'))+
                                              QtdStr(Assignx)+
                                              QtdStr(DeltaD.FieldByName('op_asgn_time'))+
                                              QtdStr(DeltaD.FieldByName('op_chief'))+
                                              QtdStr(DeltaD.FieldByName('pb_dep_cd'))+
                                              QtdStr(user.pb_cmp_cd)+
                                              QtdStr(DeltaD.FieldByName('dr_cd'))+
                                              QtdStr(user.pb_cmp_cd)+
                                              QtdStr(DeltaD.FieldByName('op_send_sts'))+
                                              QtdStr(DeltaD.FieldByName('op_specify_dr_sts'))+
                                              QtdStr(DeltaD.FieldByName('ar_code'))+
                                              QtdStr(DeltaD.FieldByName('insur_code'))+
                                              QtdStr(DeltaD.FieldByName('fn_pay_cd'))+

                                              QtdStr(DeltaD.FieldByName('pb_sec_cmp_cd'))+
                                              QtdStr(DeltaD.FieldByName('pb_sec_cd'))+
                                              QtdStr(DeltaD.FieldByName('fn_amount'))+

                                              QtdStr(user.pb_user_cd)+
                                              QtdStr(user.pb_user_cd)+
                                              QtdStr(user.pb_user_cd, ',''HIS_ALL_PC'')');

                                          Update.Execute;

                                          try
//                                            xVComment := 'test';
                                            if xVComment <> '' then
                                            begin

                                              Cmp := 'insert into opt_assign_rigth '
                                                +'(pb_cmp_cd, op_hn, '
                                                +'op_vt_date, op_vt_no,op_asgn_date, '
                                                +'op_asgn_no, op_pay_cd, comment, '
                                                +'pb_user_create, pb_user_last, pb_user_now)values '
                                                +'('''+(User.pb_cmp_cd)+''', '''+DeltaD.FieldByName('op_hn').AsString+''', '
                                                +''''+DeltaD.FieldByName('op_vt_date').AsString+''', '+DeltaD.FieldByName('op_vt_no').AsString+', '''+DeltaD.FieldByName('op_asgn_date').AsString+''', '
                                                +''+IntToStr(Assignx)+', '''+DeltaD.FieldByName('fn_pay_cd').AsString+''', '''+xVComment+''', '
                                                +''''+user.pb_user_cd+''', '''+user.pb_user_cd+''', '''+user.pb_user_cd+''') ';
                                               Update.CommandText := Cmp;
                                               Update.Execute;

                                                cds_temp.Close;
                                                cds_temp.CommandText := 'select fn_pay_cd, fn_pay_des from fnm_pay where fn_pay_cd = '''+DeltaD.FieldByName('fn_pay_cd').AsString+''' ';
                                                cds_temp.Open;

                                                reg_sent_sso_alert('หน้าผู้ป่วยที่ส่งตัวแล้ว' ,User.pb_cmp_des, cds_trafered_h.FieldByName('ptname').AsString, DeltaD.FieldByName('op_hn').AsString, suserFullname
                                                  ,DeltaD.FieldByName('op_vt_date').AsString, DeltaD.FieldByName('op_vt_no').AsString
                                                  ,DeltaD.FieldByName('op_asgn_date').AsString, IntToStr(Assignx)
                                                  ,cds_temp.FieldByName('fn_pay_des').AsString, xVComment,
//                                                  ,cds_trafered_d.FieldByName('fn_pay_des').AsString, xVComment,
                                                  'https://ntfy.sh/reg_sent_sso_alert');
                                            end;
                                          except

                                          end;

//                                          DefaultNurse(DeltaD.FieldByName('fn_pay_cd').AsString);     แก้เรื่องเพิ่มใบยาไม่ต้องใส่ค่าเหยียบแผ่นดิน
                                          //if DefaultNurse.Nurse_EXCEPT<>'' then
                                          {begin
                                            cmd := ANurse(DeltaD.FieldByName('fn_pay_cd').AsString);
                                            if cmd<>'' then
                                            begin
                                              Update.CommandText := cmd;
                                              Update.Execute;
                                            end;
                                          end;}

                                          {ppReport1.Template.FileName := path+'reports\RSU_OPD.rtm';
                                          ppReport1.Template.LoadFromFile;

                                          Cmp := 'select op_sex, op_birth, op_allergy from opm_pt where op_hn='''+cds_trafered_h.FieldByName('op_hn').AsString+'''';
                                          cds_change.Data := cds_change.DataRequest(cmp);
                                          l_pt_name.Caption := cds_trafered_h.FieldByName('ptname').AsString;
                                          l_op_hn.Caption := cds_trafered_h.FieldByName('op_hn').AsString;
                                          l_birth_date.Caption := cds_change.fieldbyname('op_birth').AsString;
                                          l_physician.Caption := e_doctor_des.Text;
                                          l_chiefcompl.Caption := m_first_disease.Text;
                                          l_Allergies.Caption := cds_change.fieldbyname('op_allergy').AsString;
                                          l_ages.Caption := cds_trafered_h.FieldByName('cal_age_yr').AsString;
                                          l_Sex.Caption := cds_change.fieldbyname('op_sex').AsString;
                                          ppReport1.ShowCancelDialog := false;
                                          ppReport1.ShowPrintDialog := false;
                                          if cb_preview.Checked then
                                          begin
                                            ppReport1.DeviceType := 'Screen';
                                          end
                                          else
                                          begin
                                            ppReport1.DeviceType := 'Printer';
                                          end;
                                          ppReport1.PrinterSetup.PrinterName := 'REG01_PRT';
                                          if MainFrm.bb_option.Down then
                                            ppDesigner1.ShowModal
                                          else
                                            ppReport1.Print;
                                          }
                                          cds_change.Close;
                                          if trim(DeltaD.FieldByName('mk_pack_cd').AsString)<>'' then
                                          begin
                                            dm_master.cds_dr.Filter := 'em_cd='+QtdStr(DeltaD.FieldByName('dr_cd'), '');
                                            dm_master.cds_dr.Filtered := true;
                                            HD.dr_cmp_cd := PChar(dm_master.cds_dr.fieldbyname('em_cmp_cd').AsString);
                                            dm_master.cds_dr.Filtered := false;

                                            Update.CommandText := 'select em_cmp_cd, pb_sec_cmp_cd, pb_sec_cd, pb_dep_cd, pb_dep_cmp_cd, em_cd from emm_employee where em_cmp_cd='+
                                                                      QtdStr(user.pb_cmp_cd, ' and em_cd=')+
                                                                      QtdStr(cds_trafered_d.FieldByName('dr_cd'), ' ');

                                            Update.Data := Update.DataRequest(Update.CommandText);
                                            DOC.pb_sec_cmp_cd := PChar(Update.FieldByName('pb_sec_cmp_cd').AsString);
                                            DOC.pb_sec_cd := PChar(Update.FieldByName('pb_sec_cd').AsString);
                                            DOC.pb_dep_cd := PChar(Update.FieldByName('pb_dep_cd').AsString);
                                            DOC.pb_dep_cmp_cd := PChar(Update.FieldByName('pb_dep_cmp_cd').AsString);
                                            DOC.em_cd := PChar(Update.FieldByName('em_cd').AsString);
                                            DOC.em_cmp_cd := PChar(Update.FieldByName('em_cmp_cd').AsString);

                                            HD.DatetimeA := DeltaD.FieldByName('op_vt_date').AsDateTime;
                                            HD.pack_cd := PChar(DeltaD.FieldByName('mk_pack_cd').AsString);
                                            HD.HN := PChar(DeltaD.FieldByName('op_hn').AsString);
                                            HD.IP_AN := PChar('');
                                            HD.DR_CD := PChar(DeltaD.FieldByName('dr_cd').AsString);
                                            HD.PB_DEP_CD := PChar(user.pb_dep_cd);
                                            HD.pb_dep_cmp_cd := PChar(user.pb_dep_cd);

                                            HD.VT.vt_date := DeltaD.FieldByName('op_vt_date').AsDateTime;
                                            HD.VT.asgn_date := DeltaD.FieldByName('op_asgn_date').AsDateTime;
                                            HD.VT.vt_no := DeltaD.FieldByName('op_vt_no').AsInteger;
                                            HD.VT.asgn_no := Assignx;
                                            HD.XUser := user;
                                            HD.cds_genno := dm_reg.cds_genno;

                                            MISC.App := Application;
                                            MISC.User := User;
                                            Misc.RemoteServer := dm_master.socket_conn;

                                            {ppReport1.Template.FileName := path+'reports\RSU_OPD.rtm';
                                            ppReport1.Template.LoadFromFile;
                                            Cmp := 'select op_sex, op_birth, op_allergy from opm_pt where op_hn='''+cds_trafered_h.FieldByName('op_hn').AsString+'''';
                                            cds_change.Data := cds_change.DataRequest(cmp);
                                            l_pt_name.Caption := cds_trafered_h.FieldByName('ptname').AsString;
                                            l_op_hn.Caption := cds_trafered_h.FieldByName('op_hn').AsString;
                                            l_birth_date.Caption := cds_change.fieldbyname('op_birth').AsString;
                                            l_physician.Caption := e_doctor_des.Text;
                                            l_chiefcompl.Caption := m_first_disease.Text;
                                            l_Allergies.Caption := cds_change.fieldbyname('op_allergy').AsString;
                                            l_ages.Caption := cds_trafered_h.FieldByName('cal_age_yr').AsString;
                                            l_Sex.Caption := cds_change.fieldbyname('op_sex').AsString;
                                            if cb_preview.Checked then
                                            begin
                                              ppReport1.DeviceType := 'Screen';
                                            end
                                            else
                                            begin
                                              ppReport1.DeviceType := 'Printer';
                                            end;
                                            ppReport1.PrinterSetup.PrinterName := 'REG01_PRT';
                                            ppReport1.Print;

                                            cds_change.Close;    }

                                            P := dm_prinserver.DoCheckup(MISC, HD, DOC, DeltaD.FieldByName('ar_code').AsString);
                                            CommandsStr1 := TStringList.Create;
                                            try
                                              CommandsStr1.Delimiter := ';';
                                              CommandsStr1.DelimitedText := StrPas(P);
                                              if CommandsStr1<>nil then
                                              for i:=0 to CommandsStr1.Count-1 do
                                              begin
                                                Update.CommandText := CommandsStr1[i];
                                                Update.Execute;
                                              end;
                                            finally
                                              CommandsStr1.Free;
                                              Dispose(P);
                                            end;

                                          end;

                                        end;
                        end;
                        DeltaD.Next;
                      end;
                    end;
    end;
    //{$IFDEF SERIAL}
    {if DeltaD.FieldByName('PB_DEP_CD').OldValue<>DeltaD.FieldByName('PB_DEP_CD').NewValue then
    begin
      DT := dm_master.GetDateTime;
      cmp := 'insert into PBT_PATIENT_MOVE('+
             'pb_cmp_cd, OP_VT_DATE, OP_VT_NO, '+
             'OP_ASGN_DATE, OP_ASGN_NO, PB_FRM_TYPE, '+
             'PB_FRM_CD, PB_NOW_TYPE, PB_NOW_CD, '+
             'PB_FRM_STAMP) '+
             'values ( '+
              QtdStr(user.pb_cmp_cd)+
              QtdBDMY_WO_TIME(DeltaD.FieldByName('OP_VISIT_DATE').AsDateTime)+ //Formatdatetime('yyyy-mm-dd 00:00:00', DT))+
              QtdStr(DeltaD.FieldByName('OP_VISIT_NO'))+

              QtdBDMY_WO_TIME(DeltaD.FieldByName('OP_ASIGN_DATE').AsDateTime)+
              //QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', DT))+
              //QtdStr(Assignx)+
              QtdStr(DeltaD.FieldByName('OP_ASIGN_NO'))+
              QtdStr('DEPART')+

              //QtdStr(user.pb_dep_cd)+
              QtdStr(DeltaD.FieldByName('PB_DEP_CD').OldValue)+
              QtdStr('DEPART')+
              //QtdStr(cds_assign.FieldByName('PB_DEP_CD'))+
              QtdStr(DeltaD.FieldByName('PB_DEP_CD').NewValue)+
              QtdStrDateTime(')');

      Update.CommandText := cmp;
      Update.Execute;
    end;}
    //{$ENDIF}
    DeltaH.Next;
  end;


  xVComment := '';

  try
    H := cds_trafered_h.GetBookmark;
    D := cds_trafered_D.GetBookmark;
    cds_trafered_h.Close;
    cds_trafered_h.AfterScroll := nil;
    cds_trafered_d.AfterScroll := nil;
    cds_trafered_h.DisableControls;
    cds_trafered_d.DisableControls;
    cds_trafered_h.Data := cds_trafered_h.DataRequest(vararrayof([cds_trafered_h.CommandText, cds_trafered_d.CommandText]));
    cds_trafered_h.GotoBookmark(H);
    cds_trafered_D.GotoBookmark(D);
    cds_trafered_h.AfterScroll := cds_trafered_hAfterScroll;
    cds_trafered_d.AfterScroll := cds_trafered_dAfterScroll;
    cds_trafered_hAfterScroll(cds_trafered_h);
    cds_trafered_dAfterScroll(cds_trafered_d);

  finally
    {if DefaultNurse.Nurse_EXCEPT<>'' then
    begin
      Nurse.Free;
    end;}
    cds_trafered_h.EnableControls;
    cds_trafered_d.EnableControls;
  end;

  {while not Delta.Eof do
  begin
    case Delta.UpdateStatus of
      usUnmodified: begin

                    end;
    end;
  end;
  }
end;

procedure TTranferedFra.at_cancel_assignExecute(Sender: TObject);
begin
  if not showing then
    exit;

  if CancelShape.Brush.Color=clred then
  begin
    MessageDlg('ใบยาถูกยกเลิกไปแล้ว', mtWarning, [mbOK], 0);
    exit;
  end;

  if (PharShape.Brush.Color=clred) or
     (LabShape.Brush.Color=clred) or
     (XrayShape.Brush.Color=clred) or
     (HeartShape.Brush.Color=clred) or
     (DfShape.Brush.Color=clred) or
     (PhyShape.Brush.Color=clred) or
     (KnyShape.Brush.Color=clred) or
     (DtlShape.Brush.Color=clred) or
     (OthrShape.Brush.Color=clred) or
     (AdmitShape.Brush.Color=clred) or
     (ORShape.Brush.Color=clred) or
     (OBSERVEShape.Brush.Color=clred) then
  begin
    MessageDlg('ใบยาใบนี้ถูกทำการไปแล้ว', mtWarning, [mbOK], 0);
    exit;
  end;

  if trim(cds_trafered_d.FieldByName('op_asgn_fn_sts').AsString)<>'' then
  begin
    MessageDlg('ใบยาถูกเก็บเงินไปแล้ว', mtWarning, [mbOK], 0);
    exit;
  end;

  if siLang1.ActiveLanguage=1 then
  begin
    if MessageDlg('คุณต้องการยกเลิกใบยานี้หรือไม่', mtConfirmation, [mbNo,mbYES], 0)=Id_yes then
    begin
      Update.CommandText := 'update opt_assign set op_asgn_sts=''CANCEL'' where pb_cmp_cd='+
          QtdStr(user.pb_cmp_cd, ' and op_hn=')+
          QtdStr(cds_trafered_h.FieldByName('op_hn'), ' and op_vt_date=')+
          QtdBDMY_WO_TIME(cds_trafered_d.FieldByName('op_vt_date'), ' and op_vt_no=')+
          QtdStr(cds_trafered_d.FieldByName('op_vt_no'), ' and op_asgn_date=')+
          QtdBDMY_WO_TIME(cds_trafered_d.FieldByName('op_asgn_date'), ' and op_asgn_no=')+
          QtdStr(cds_trafered_d.FieldByName('op_asgn_no'), ' ');
      Update.Execute;
    end;
  end
  else
  begin
    if MessageDlg('Would you like to cancel?', mtConfirmation, [mbNo,mbYES], 0)=Id_yes then
    begin
      Update.CommandText := 'update opt_assign set op_asgn_sts=''CANCEL'' where pb_cmp_cd='+
          QtdStr(user.pb_cmp_cd, ' and op_hn=')+
          QtdStr(cds_trafered_h.FieldByName('op_hn'), ' and op_vt_date=')+
          QtdBDMY_WO_TIME(cds_trafered_d.FieldByName('op_vt_date'), ' and op_vt_no=')+
          QtdStr(cds_trafered_d.FieldByName('op_vt_no'), ' and op_asgn_date=')+
          QtdBDMY_WO_TIME(cds_trafered_d.FieldByName('op_asgn_date'), ' and op_asgn_no=')+
          QtdStr(cds_trafered_d.FieldByName('op_asgn_no'), ' ');
      Update.Execute;
    end;
  end;
  e_hn.Text := '';
  e_name.Text := '';
  e_surname.Text := '';
  e_id_no.Text := '';
  e_passport_no.Text := '';
  se_no.Value := 0;
  DoSearch;
  //at_searchExecute(nil);
end;

procedure TTranferedFra.cxButton1Click(Sender: TObject);
var
  print_dep, dep: string;
  sql: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;

  if cds_trafered_d.IsEmpty then
    exit;

//  sql := 'select c.pb_cmp_cd,c.op_hn '
//      +'from opt_visit_con c '
//      +'left join opm_pt_local l on(l.op_hn = c.op_hn and l.pb_cmp_cd = c.pb_cmp_cd) '
//      +'where c.pb_cmp_cd = '''+user.pb_cmp_cd+''' and c.op_hn = '''+cds_trafered_h.FieldByName('op_hn').AsString+''' '
//      +'and op_vt_date = '''+Formatdatetime('yyyy-mm-dd 00:00:00', cds_trafered_h.FieldByName('op_vt_date').AsDateTime)+''' '
//      +'and op_vt_no = '+IntToStr(cds_trafered_h.FieldByName('op_vt_no').AsInteger)+' ';

  sql := 'select pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_uc_num '
      +'from opt_visit_con '
      +'where pb_cmp_cd = '''+user.pb_cmp_cd+''' and op_hn = '''+cds_trafered_h.FieldByName('op_hn').AsString+''' '
      +'and op_vt_date = '''+Formatdatetime('yyyy-mm-dd 00:00:00', cds_trafered_h.FieldByName('op_vt_date').AsDateTime)+''' '
      +'and op_vt_no = '+IntToStr(cds_trafered_h.FieldByName('op_vt_no').AsInteger)+' ';
  Cds_Coupon.Close;
  Cds_Coupon.CommandText := sql;
  Cds_Coupon.Open;

  if Cds_Coupon.IsEmpty then
   exit;


  dep := cds_trafered_d.FieldByName('pb_dep_cd').AsString;
//  print_dep := 'reg_assign_'+user.pb_cmp_cd+'_'+dep+'.rtm';
  print_dep := 'reg_coupon30.rtm';
  if not FileExists(path+F_REPORT_PATH+print_dep) then
  begin
    print_dep := 'reg_coupon30.rtm';
  end;

  dm_prinserver.PrintCouponUC(Cds_Coupon.FieldByName('op_uc_num').AsInteger, cds_trafered_h.FieldByName('op_hn_local').AsString,
    cds_trafered_h.FieldByName('ptname').AsString, user.pb_user_des, e_dep_des.Text, cds_trafered_h.FieldByName('op_vt_date').AsDateTime, print_dep,
      cb_preview.Checked, MainFrm.bb_option.Down);
end;

procedure TTranferedFra.cxButton2Click(Sender: TObject);
var
  print_dep, dep: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;

  {dm_prinserver.PrintAssign(user.pb_cmp_cd,
    cds_trafered_h.FieldByName('op_hn').AsString,
    cds_trafered_h.FieldByName('op_vt_no').AsInteger,
    cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
    'reg_assign.rtm', cb_preview.Checked, MainFrm.bb_option.Down);}
  if cds_trafered_d.IsEmpty then
    exit;
  dep := cds_trafered_d.FieldByName('pb_dep_cd').AsString;
  print_dep := 'reg_assign_'+user.pb_cmp_cd+'_'+dep+'.rtm';
  if not FileExists(path+F_REPORT_PATH+print_dep) then
  begin
    print_dep := 'reg_assign _page3.rtm';
  end;
  dm_prinserver.PrintSlip(user.pb_cmp_cd,
          cds_trafered_h.FieldByName('op_hn').AsString,
          cds_trafered_h.FieldByName('op_vt_no').AsInteger,
          cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
          cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
          cds_trafered_d.FieldByName('op_asgn_date').AsDateTime,
          print_dep, cb_preview.Checked, MainFrm.bb_option.Down);

end;

procedure TTranferedFra.cxButton3Click(Sender: TObject);
var
  print_dep, dep: string;
  sql: string;
begin
  if not cds_trafered_h.Active then
  begin
    ShowMessage('ต้องคนหาก่อน');
    exit;
  end;

  if cds_trafered_d.IsEmpty then
    exit;

  if DefaultVAR.PRINT_TO_FASTTRACK_DEP <> cds_trafered_d.FieldByName('pb_dep_cd').AsString then
    print_dep := 'reg_assign_barcodePT.rtm'
  else
    print_dep := 'reg_assign_barcodePT_FT.rtm';

  if cds_trafered_h.FieldByName('op_id_no').AsString <> '' then
    DefaultVAR.CHK_SSO_ITEMS_ID13 := cds_trafered_h.FieldByName('op_id_no').AsString
  else
    DefaultVAR.CHK_SSO_ITEMS_ID13 := cds_trafered_h.FieldByName('op_ssn_no').AsString;

//  print_dep := 'reg_assign_barcodePT.rtm';
  dm_prinserver.PrintBarcodePT(User.pb_cmp_cd, cds_trafered_h.FieldByName('op_hn').AsString,'',
    cds_trafered_h.FieldByName('op_vt_no').AsInteger, cds_trafered_h.FieldByName('op_vt_date').AsDateTime,
    cds_trafered_d.FieldByName('op_asgn_no').AsInteger,
    cds_trafered_d.FieldByName('op_asgn_date').AsDateTime, print_dep, cb_preview.Checked,
    MainFrm.bb_option.Down);

end;

procedure TTranferedFra.cxGridDBTableView2StylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  // if (ARecord is TcxGridDataRow) and not ARecord.Selected and
  if (ARecord.Values[cxGridDBTableView2DBop_asgn_sts.Index]='CANCEL') then
    AStyle := cxStyle3
  else
    AStyle := cxStyle2;
  {if (ARecord.Values[cxGridDBTableView2op_asgn_fn_sts.Index]='') then
  begin
    AStyle := cxStyle3;
  end;}
end;

procedure TTranferedFra.at_return_cancelExecute(Sender: TObject);
begin
  if not showing then
    exit;

  if cds_trafered_d.FieldByName('op_asgn_sts').AsString = 'C' then
  begin
    cds_trafered_d.Edit;
    cds_trafered_d.FieldByName('op_asgn_sts').AsString := '';
    cds_trafered_d.Post;
    //b_return_cancel.Action := at_cancel_assign;
  end
end;

function TTranferedFra.DoSeenStatus: boolean;
var
  sender: TObject;
begin
  result := false;
  if cds_trafered_d.FieldByName('ph_sts').asstring = '' then
    PharShape.Brush.Color := clWhite
  else
  begin
    PharShape.Brush.Color := clRed;
    result := true;
  end;
  if cds_trafered_d.FieldByName('lb_sts').asstring = '' then
    LabShape.Brush.Color := clWhite
  else
  begin
    LabShape.Brush.Color := clRed;
    result := true;
  end;
  if cds_trafered_d.FieldByName('xr_sts').asstring = '' then
    XrayShape.Brush.Color := clWhite
  else
  begin
    XrayShape.Brush.Color := clRed;
    result := true;
  end;
  if cds_trafered_d.FieldByName('df_sts').asstring = '' then
    DfShape.Brush.Color := clWhite
  else
  begin
    DfShape.Brush.Color := clRed;
    result := true;
  end;

  if (cds_trafered_d.FieldByName('ad_sts').asstring = '') or
     (cds_trafered_d.FieldByName('ad_sts').asstring = 'OBSERVE') then
    AdmitShape.Brush.Color := clWhite
  else
  begin
    AdmitShape.Brush.Color := clRed;
    result := true;
  end;

  if cds_trafered_d.FieldByName('phy_sts').asstring = '' then
    PhyShape.Brush.Color := clWhite
  else
  begin
    PhyShape.Brush.Color := clRed;
    result := true;
  end;

  if cds_trafered_d.FieldByName('kny_sts').asstring = '' then
    KnyShape.Brush.Color := clWhite
  else
  begin
    KnyShape.Brush.Color := clRed;
    result := true;
  end;

  if cds_trafered_d.FieldByName('den_sts').asstring = '' then
    DtlShape.Brush.Color := clWhite
  else
  begin
    DtlShape.Brush.Color := clRed;
    result := true;
  end;

  if cds_trafered_d.FieldByName('othr_sts').asstring = '' then
    OthrShape.Brush.Color := clWhite
  else
  begin
    OthrShape.Brush.Color := clRed;
    result := true;
  end;

  if cds_trafered_d.FieldByName('ad_sts').asstring = 'OBSERVE' then
  begin
    OBSERVEShape.Brush.Color := clRed;
    result := true;
  end
  else
    OBSERVEShape.Brush.Color := clWhite;

  if cds_trafered_d.FieldByName('or_sts').asstring = '' then
    ORShape.Brush.Color := clWhite
  else
  begin
    ORShape.Brush.Color := clRed;
    result := true;
  end;

  if cds_trafered_d.FieldByName('op_asgn_sts').asstring = 'CANCEL' then
  begin
    CancelShape.Brush.Color := clRed;
    result := true;
  end
  else
    CancelShape.Brush.Color := clWhite;

  if cds_trafered_d.FieldByName('op_asgn_fn_sts').asstring <> '' then
  begin
    //CancelShape.Brush.Color := clRed;
    result := true;
  end;

  e_insure_cdExit(Sender);

  at_cancel_assign.Enabled := not result;

end;

procedure TTranferedFra.cds_trafered_dAfterScroll(DataSet: TDataSet);
begin
  DoSeenStatus;

  {if DataSet.IsEmpty then
    at_cancel_assign.Enabled := false
  else
    at_cancel_assign.Enabled := true;}
  if trim(DataSet.FieldByName('mk_pack_cd').AsString)<>'' then
  begin
    cb_checkup.Checked := true;
    e_package.Enabled := false;
    e_ar_cd.Enabled := false;
    e_insure_cd.Enabled := e_ar_cd.Enabled;
  end
  else
  begin
    cb_checkup.Checked := false;
    e_package.Enabled := false;
    e_ar_cd.Enabled := false;
    e_insure_cd.Enabled := e_ar_cd.Enabled;
  end;

end;

procedure TTranferedFra.DoMessagePaySts;
begin
  {if (cds_trafered_d.FieldByName('ph_sts').asstring<>'') or
     (cds_trafered_d.FieldByName('lb_sts').asstring<>'') or
     (cds_trafered_d.FieldByName('xr_sts').asstring<>'') or
     (cds_trafered_d.FieldByName('df_sts').asstring<>'') or
     (cds_trafered_d.FieldByName('ad_sts').asstring<>'') or
     (cds_trafered_d.FieldByName('phy_sts').asstring<>'') or
     (cds_trafered_d.FieldByName('kny_sts').asstring<>'') or
     (cds_trafered_d.FieldByName('den_sts').asstring<>'') or
     (cds_trafered_d.FieldByName('othr_sts').asstring<>'') then
   begin
     edb_fn_pay_cd.Enabled := false;
     edb_ar_code.Enabled := false;
     mm_message.Visible := true;
   end
   else
   begin
     edb_fn_pay_cd.Enabled := true;
     edb_ar_code.Enabled := true;
     mm_message.Visible := false;
   end;}
end;

procedure TTranferedFra.chk_sso_Old;
var
  TokenFile, TokenPid, TxtToken : String;
  s: TStringList;
  x : string;
  Sql: string;
  label a1;
begin
//  result := false;

//  TokenPid := '';
//  TokenFile := 'c:\NHSOAuthen\nhso_token.txt';
//
//  Sql := 'SELECT PB_TOKEN FROM PBM_TOKEN WHERE PB_TYPE = ''UC'' ';
//  cds_temp.Close;
//  cds_temp.CommandText := Sql;
//  cds_temp.Open;
//
////  if FileExists(TokenFile) then
////  begin
//    s := TStringList.Create;
//    try
////      s.Loadfromfile(TokenFile);
//      s.Text := cds_temp.FieldByName('PB_TOKEN').AsString;
//      x := s.Text;
//      x := StringReplace(x, '#', ',', [rfReplaceAll]);
//      s.CommaText := x;
//      TokenPid := s[0];
////      TxtPid.Text := copy(s[0],1,length(s[0])-3)+'XXX';
//      TxtToken := s[1];
//    finally
//      s.Free;
//    end;

  FrmCheckSSO.TxtSearchCID.Text := '';
//  TCID := '';

  try
    if (Trim(cds_trafered_h.FieldByName('op_id_no').AsString) <> '') or (cds_trafered_h.FieldByName('op_ssn_no').AsString <> '') then
    begin
      if (FrmCheckSSO.TxtSearchCID.Text <> cds_trafered_h.FieldByName('op_id_no').AsString) or (FrmCheckSSO.TxtSearchCID.Text <> cds_trafered_h.FieldByName('op_ssn_no').AsString) then
      begin
        if (Trim(cds_trafered_h.FieldByName('op_id_no').AsString) <> '') then
          FrmCheckSSO.TxtSearchCID.Text := cds_trafered_h.FieldByName('op_id_no').AsString
        else
          FrmCheckSSO.TxtSearchCID.Text := cds_trafered_h.FieldByName('op_ssn_no').AsString;

        TranferPT := True;
        Chk_press := false;
        HospCd := '';
        ChkAuthenHos_cd := '';
        ChkAuthen_code := '';
        //FrmCheckSSO.b_checkdata.Click;
        FrmCheckSSO.Checkdata;
        FrmCheckSSO.ShowModal;
      end;

      if (HospCd <> '') then
      begin
        if HospCd = 'WEL74' then
        begin
          ChkAuthenHos_cd := '11583';
          ChkAuthen_code := 'WEL';
          Sub_rights := '74';
        end
        else
        if HospCd = 'nonknt' then
        begin
          ChkAuthenHos_cd := 'NONE';
          ChkAuthen_code := 'DIS';
        end
        else
        if HospCd = '11583' then
        begin
          ChkAuthenHos_cd := '11583';
          ChkAuthen_code := 'SSS';
        end
        else
        if HospCd = 'OthSSS' then
        begin
          ChkAuthenHos_cd := '';
          ChkAuthen_code := 'SSS';
        end;
        if SSO_Expdate <> 0 then
//           Authen_ExpDate := FormatDateTime('dd/mm/yyyy', SSO_Expdate);
           Authen_ExpDate := sSSO_Expdate;

        Authen_success := true;
      end
      else
         Authen_success := false;
      {else
      begin

        if TCID <> Trim(cds_old_search.FieldByName('op_id_no').AsString) then
        begin
          TCID := Trim(cds_old_search.FieldByName('op_id_no').AsString);
          nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID(TokenPid, TxtToken,
                        Trim(cds_old_search.FieldByName('op_id_no').AsString) );

          if (nhsoD.ws_status <> 'NHSO-00003') then
          begin
            ChkAuthenHos_cd := nhsoD.hmain;
            ChkAuthen_code := nhsoD.maininscl;
            Sub_rights := nhsoD.subinscl;

            if Length(nhsoD.expdate) < 8 then
              nhsoD.expdate := 'NoExp';

            Authen_ExpDate := nhsoD.expdate;
            Authen_success := true;

            Uc_Birth := copy(nhsoD.birthdate,7,2)+'/'+copy(nhsoD.birthdate,5,2)+'/'+IntToStr(strtoint(copy(nhsoD.birthdate,1,4))-543);
            OldPTReferUnit.CouponAge := YearsBetween(now, StrToDate(Uc_Birth));
          end
          else
            Authen_success := False;
        end;}
//      end;
    end;
  except
    AuthenError := True;
    Authen_success := false;
  end;

  {if Authen_success = true then
  begin
    if (ChkAuthenHos_cd = '11583') then
    begin
      if (ChkAuthen_code = 'SSS') then
      begin

      end;
//        result := true;
    end;
  end;}
//    else
//      result := false;
//
//  if Authen_success = false then
//    if MessageDlg('ตรวจสอบสิทธิ์ online ไม่ได้ Internet มีปัญหา หรือ user ไม่ได้ login เข้าระบบ NSHO ต้องการทำรายการต่อหรือไม่'
//      , mtWarning, [mbYes, mbNo],0) = mrNo then
//      exit;
end;




function TTranferedFra.chk_sso: boolean;
var
  nhsoD: nhsoDataSetC1;
  TokenFile, TokenPid, TxtToken: String;
  s: TStringList;
  x: string;
  Sql: string;
label a1;
begin
  result := false;
  AuthenError := false;
  Authen_success := false;

  TokenPid := '';
  TokenFile := 'c:\NHSOAuthen\nhso_token.txt';

  Sql := 'SELECT PB_TOKEN FROM PBM_TOKEN WHERE PB_TYPE = ''UC'' ';
  cds_temp.Close;
  cds_temp.CommandText := Sql;
  cds_temp.Open;

  s := TStringList.Create;
  try
    s.Text := cds_temp.FieldByName('PB_TOKEN').AsString;
    x := s.Text;
    x := StringReplace(x, '#', ',', [rfReplaceAll]);
    s.CommaText := x;
    TokenPid := s[0];
    TxtToken := s[1];
  finally
    s.free;
  end;

  FrmCheckSSO.TxtSearchCID.Text := '';
  TCID := '';

//  dm_master.GetDBMasterTranfer;

  // OldPTReferUnit.CouponAge := YearsBetween(now, cds_old_search.FieldByName('op_birth').Asdatetime);

  // ChkAuthenHos_cd := '';
  // ChkAuthen_code := '';
  try
    if (trim(cds_trafered_h.FieldByName('op_id_no').AsString) <> '') or
      (trim(cds_trafered_h.FieldByName('op_ssn_no').AsString) <> '') then
    begin
      if (FrmCheckSSO.TxtSearchCID.Text <> cds_trafered_h.FieldByName('op_id_no').AsString) or
        (FrmCheckSSO.TxtSearchCID.Text <> cds_trafered_h.FieldByName('op_ssn_no').AsString) then
      begin
        if cds_trafered_h.FieldByName('op_id_no').AsString <> '' then
        begin
          FrmCheckSSO.TxtSearchCID.Text := cds_trafered_h.FieldByName('op_id_no').AsString;
          DefaultVAR.CHK_SSO_ITEMS_ID13 := cds_trafered_h.FieldByName('op_id_no').AsString;
        end
        else
        begin
          FrmCheckSSO.TxtSearchCID.Text := cds_trafered_h.FieldByName('op_ssn_no').AsString;
          DefaultVAR.CHK_SSO_ITEMS_ID13 := cds_trafered_h.FieldByName('op_ssn_no').AsString;
        end;

        TranferPT := true;
        Chk_press := false;
        HospCd := '';
        // FrmCheckSSO.b_checkdata.Click;
        FrmCheckSSO.Checkdata;
        FrmCheckSSO.ShowModal;
      end;

      if (HospCd <> '') then
      begin
        if HospCd = 'WEL74' then
        begin
          ChkAuthenHos_cd := '11583';
          ChkAuthen_code := 'WEL';
          Sub_rights := '74';
        end
        else if HospCd = 'nonknt' then
        begin
          ChkAuthenHos_cd := 'NONE';
          ChkAuthen_code := 'DIS';
        end
        else if HospCd = '11583' then
        begin
          ChkAuthenHos_cd := '11583';
          ChkAuthen_code := 'SSS';
        end
        else if HospCd = 'OthSSS' then
        begin
          ChkAuthenHos_cd := '';
          ChkAuthen_code := 'SSS';
        end;
        if SSO_Expdate <> 0 then
          // Authen_ExpDate := FormatDateTime('dd/mm/yyyy', SSO_Expdate);
          Authen_ExpDate := sSSO_Expdate;

        Authen_success := true;
      end
      else
      begin

        if (TCID <> trim(cds_trafered_h.FieldByName('op_id_no').AsString)) or
          (TCID <> cds_trafered_h.FieldByName('op_ssn_no').AsString) then
        begin
          if trim(cds_trafered_h.FieldByName('op_id_no').AsString) <> '' then
          begin
            TCID := trim(cds_trafered_h.FieldByName('op_id_no').AsString);
            nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID(TokenPid,TxtToken, trim(cds_trafered_h.FieldByName('op_id_no').AsString));
          end
          else
          begin
            TCID := trim(cds_trafered_h.FieldByName('op_ssn_no').AsString);
            nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID(TokenPid,
              TxtToken, trim(cds_trafered_h.FieldByName('op_ssn_no').AsString));
          end;

          if (nhsoD.ws_status <> 'NHSO-00003') then
          begin
            ChkAuthenHos_cd := nhsoD.hmain;
            ChkAuthen_code := nhsoD.maininscl;
            Sub_rights := nhsoD.subinscl;

            if Length(nhsoD.expdate) < 8 then
              nhsoD.expdate := 'NoExp';

            Authen_ExpDate := nhsoD.expdate;
            Authen_success := true;

          end
          else
            Authen_success := false;
        end;
      end;
    end;
  except
    AuthenError := true;
  end;

  if SSO_date_no_start <> '' then
  begin
    Authen_success := false;
    goto a1;
  end;

a1 :

  if Authen_success = false then
  begin
    if messagedlg('ตรวจสอบสิทธิ์ online ไม่ได้ Internet มีปัญหา หรือ user ไม่ได้ login เข้าระบบ NSHO ต้องการทำรายการต่อหรือไม่', mtWarning, [mbYes, mbNO], 0) = mrNO then
    begin
      result := false;
      exit;
    end
    else
      result := True;
  end
  else
    result := true;
end;

procedure TTranferedFra.cds_trafered_hAfterScroll(DataSet: TDataSet);
begin
  if not DataSet.Active then
    exit;
  if DataSet.IsEmpty then
    exit;

  e_bydate.Date := DataSet.Fieldbyname('op_vt_date').AsDateTime;
  e_hn.Text := DataSet.Fieldbyname('op_hn').AsString;
  e_local_hn.Text  := DataSet.Fieldbyname('op_hn_local').AsString;
  e_name.Text := DataSet.Fieldbyname('op_name').AsString;
  e_surname.Text := DataSet.Fieldbyname('op_sname').AsString;
  e_id_no.Text := DataSet.Fieldbyname('op_id_no').AsString;
  e_passport_no.Text := DataSet.Fieldbyname('op_passport_no').AsString;
  se_no.Value := DataSet.Fieldbyname('op_vt_no').AsInteger;
end;

function TTranferedFra.DoCheck: boolean;
begin
  result := true;
  with cds_trafered_d do
  begin
    if trim(FieldByName('pb_dep_cd').AsString)='' then
    begin
      //showmessage('ต้องใส่แผนกก่อน');
      if siLang1.ActiveLanguage=1 then
        showmessage('ต้องใส่แผนกก่อน')
      else
        showmessage('Request department');

      e_dep_cd.SetFocus;
      result := false;
      exit;
    end;

    if trim(FieldByName('dr_cd').AsString)='' then
    begin
      //showmessage('ต้องใส่ชื่อแพทย์ก่อน');
      if siLang1.ActiveLanguage=1 then
        showmessage('ต้องใส่ชื่อแพทย์ก่อน')
      else
        showmessage('Request doctor name');

      e_doctor_cd.SetFocus;
      result := false;
      exit;
    end;

    if trim(FieldByName('fn_pay_cd').AsString)='' then
    begin
      //showmessage('ต้องใส่ประเภทการใช้สิทธิ์ก่อน');
      if siLang1.ActiveLanguage=1 then
        showmessage('ต้องใส่ประเภทการใช้สิทธิ์ก่อน')
      else
        showmessage('Request eligibility');
      e_pay_cd.SetFocus;
      result := false;
      exit;
    end;

    {if trim(FieldByName('fn_pay_cd').AsString)='3' then
    begin
      if chk_sso = true then
      begin
        if (ChkAuthenHos_cd = '11583') then
        begin
          // Authen_ExpDate := '25610716';
          if (Authen_ExpDate <> '') and (Authen_ExpDate <> 'NoExp') then //and  ((chk_fn_pay_cd2 = 'S') or (chk_fn_pay_cd2 = 'U')) then
          // เช็ควันหมดอายุบัตร
          begin
            Dateserver := '';
            Dateserver := FormatDateTime('dd/mm/yyyy', dm_master.GetDateTime);
            if StrToDate(Dateserver) > convertsttodate(Authen_ExpDate) then
            begin
              e_pay_cd.Text := '';
              MessageDlg('บัตรหมดอายุไม่สามารถส่งตัวได้', mtError, [mbOK], 0);
              e_pay_cd.SetFocus;
              result := false;
              exit;
            end;
          end;

          if (ChkAuthen_code <> 'SSS') then //and ((e_pay_cd.Text = 'ฮ') or (chk_fn_pay_cd2 = 'U')) then
          begin
            e_pay_cd.Text := '';
            MessageDlg('ผู้ป่วยนี้ไม่มีมีสิทธิ ปกส. รพ.กล้วยน้ำไท', mtError, [mbOK], 0);
            e_pay_cd.SetFocus;
            result := false;
            exit;
          end
        end;
      end
      else
      begin
        MessageDlg('ผู้ป่วยนี้ไม่มีมีสิทธิ ปกส. รพ.กล้วยน้ำไท', mtError, [mbOK], 0);
        e_pay_cd.Text := '';
        e_pay_cd.SetFocus;
        result := false;
        exit;
      end;
    end;}


    if trim(FieldByName('OP_SPECIFY_DR_STS').AsString)='' then
    begin
      //showmessage('ต้องเลือกการพบแพทย์ก่อน');
      if siLang1.ActiveLanguage=1 then
        showmessage('ต้องเลือกการพบแพทย์ก่อน')
      else
        showmessage('Request rigth');
      lcb_specify_doctor.SetFocus;
      result := false;
      exit;
    end;

    if trim(FieldByName('OP_SEND_STS').AsString)='' then
    begin
      //showmessage('ต้องเลือกสร้างใบยาเพื่อก่อน');
      if siLang1.ActiveLanguage=1 then
        showmessage('ต้องเลือกสร้างใบยาเพื่อก่อน')
      else
        showmessage('Request Issue PN');
      lcb_assign_send.SetFocus;
      result := false;
      exit;
    end;

    {try
      cds_update.Close;
      cds_update.CommandText := 'select fn_pay_cd2 from fnm_pay where fn_pay_cd='''+e_pay_cd.Text+'''';
      cds_update.Open;
      if cds_update.FieldByName('fn_pay_cd2').AsString='R' then
      begin
        if trim(e_ar_cd.Text)='' then
        begin
          ShowMessage('ไม่มีบริษัท AR');
          result := false;
          e_ar_cd.SetFocus;
          exit;
        end;

        if trim(e_ar_cd.Text)='.' then
        begin
          ShowMessage('ไม่มีบริษัท AR');
          result := false;
          e_ar_cd.SetFocus;
          exit;
        end;
      end;
    finally
      cds_update.Close;
    end; }
  end;
end;

procedure TTranferedFra.XLabel(Control: TWinControl);
var
  i: integer;
begin
  for i:=0 to Control.ComponentCount-1 do
  begin
    if Control.Components[i] is TLabel then
      TLabel(Control.Components[i]).Refresh;
  end;
end;

constructor TTranferedFra.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FOwner := AOwner;
end;

destructor TTranferedFra.Destroy;
begin
  inherited;
end;

procedure TTranferedFra.Loaded;
begin
  FForm := TForm(FOwner);
  inherited Loaded;
end;

procedure TTranferedFra.m_first_diseaseEnter(Sender: TObject);
begin
  if not cb_checkup.Checked then
    exit;
  dm_master.cds_package.Filter := 'mk_cmp_cd='+QtdStr(User.pb_cmp_cd, ' and pack_cd=')+QtdStr(cds_trafered_d.FieldByName('mk_pack_cd').AsString, '');
  dm_master.cds_package.Filtered := true;
  if cds_trafered_d.State=dsBrowse then
  begin
    cds_trafered_d.Edit;
  end;
  cds_trafered_d.FieldByName('ar_code').AsString := dm_master.cds_package.fieldbyname('ar_cd').AsString;
  if cds_trafered_d.State=dsEdit then
  begin
    cds_trafered_d.Post;
  end;
  dm_master.cds_package.Filtered := false;
end;


procedure TTranferedFra.call_insur_code(ar_code: string);
var
  s: string;
begin
  s := 'select ar_insur_cd, ar_insur_des, ar_start_date, ar_end_date '
    +'from bcar_insure '
    +'where ar_cd = '''+ar_code+''' '
//    +'and ar_start_date <= date(current timestamp) and ar_end_date >= date(current timestamp) '
    +'order by ar_end_date asc ';
  cds_insure.Close;
  cds_insure.CommandText := s;
  cds_insure.Open;
end;

procedure TTranferedFra.cb_checkupPropertiesChange(Sender: TObject);
begin
  if e_dep_cd.Enabled then
  begin
    cb_checkup.Checked := not cb_checkup.Checked;
  end;

  if cb_checkup.Checked then
  begin
    e_ar_cd.Enabled := false;
    e_insure_cd.Enabled := e_ar_cd.Enabled;
    e_package.Enabled := true;
    exit;
  end;
  e_ar_cd.Enabled := true;
  e_insure_cd.Enabled := e_ar_cd.Enabled;
  e_package.Enabled := false;
end;

procedure TTranferedFra.cb_checkupClick(Sender: TObject);
begin
  if e_dep_cd.Enabled then
  begin
    if cb_checkup.Checked then
    begin
      e_ar_cd.Enabled := false;
      e_insure_cd.Enabled := e_ar_cd.Enabled;
      e_package.Enabled := true;
      exit;
    end;
    e_ar_cd.Enabled := true;
    e_insure_cd.Enabled := e_ar_cd.Enabled;
    e_package.Enabled := false;
  end;

end;

procedure TTranferedFra.e_packageEnter(Sender: TObject);
begin
  e_package.HISProperties.CommandDef := 'AR_CD='+QtdStr(cds_trafered_d.fieldbyname('ar_code').AsString, '');
end;

procedure TTranferedFra.e_pay_cdExit(Sender: TObject);
begin
ShowMessage('');
end;

procedure TTranferedFra.e_ar_cdExit(Sender: TObject);
begin
  e_insure_cd.Text := '';
  e_insur_des.Text := '';
//  call_insur_code(e_ar_cd.Text);
//  cds_insure.First; //close for test commandef
//  e_insure_cd.Text := cds_insure.FieldByName('ar_insur_cd').AsString;   //add for test
//  e_insure_cd.ExitControl;

  sPriority := 0;
  if e_ar_cd.Text <> '' then
  begin
    sPriority := StrToInt(cds_ar.FieldByName('id').AsString);
    e_fn_amount.Text := FloatToStr(cds_ar.FieldByName('OP_OPD_AMOUNT').AsFloat)
  end;
end;

procedure TTranferedFra.e_bydateKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //NextKeyEnter(FForm.Handle, key, shift, at_search);
  if not (ssRight	in Shift) then
    if not (ssMiddle in Shift) then
      if not (ssDouble in Shift) then
        if not (ssLeft in Shift) then
          if not (ssShift in Shift) then
            if not (ssAlt in Shift)  then
              if not (ssCtrl in Shift)    then
                case key of
                  VK_RETURN: begin
                               at_search.Execute;
                             end;
                  VK_UP    : begin
                               cds_trafered_h.Next;
                             end;
                  VK_DOWN  : begin
                               cds_trafered_h.Prior;
                             end;
                end;
end;

procedure TTranferedFra.e_fn_amountKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    e_insure_cd.SetFocus;
end;

procedure TTranferedFra.e_insure_cdEnter(Sender: TObject);
begin
  e_insure_cd.HISProperties.CommandDef := 'AR_CD='+QtdStr(cds_trafered_d.fieldbyname('ar_code').AsString, '');

  if e_ar_cd.Text <> '' then// Insur_code then
  begin
    e_insure_cd.Text := '';
    call_insur_code(e_ar_cd.Text);
//    cds_insure.First; //close for test commandef
    e_insure_cd.Text := cds_insure.FieldByName('ar_insur_cd').AsString;   //add for test
    e_insure_cd.ExitControl;
  end;
end;

procedure TTranferedFra.e_insure_cdExit(Sender: TObject);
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
//  end;
end;

procedure TTranferedFra.at_changedateExecute(Sender: TObject);
begin
  TAction(Sender).Checked := not TAction(Sender).Checked;
  if TAction(Sender).Checked then
  begin
    e_bydate.Enabled := true;
    e_hn.Enabled := false;
    e_name.Enabled := false;
    se_no.Enabled := true;
    e_local_hn.Enabled := false;
    e_surname.Enabled := false;
    e_passport_no.Enabled := false;
    e_id_no.Enabled := false;
    e_bydate.SetFocus;
  end
  else
  begin
    e_bydate.Enabled := false;
    e_hn.Enabled := true;
    e_name.Enabled := true;
    se_no.Enabled := false;
    e_local_hn.Enabled := true;
    e_surname.Enabled := true;
    e_passport_no.Enabled := true;
    e_id_no.Enabled := true;
    e_local_hn.SetFocus;
  end;
end;

procedure TTranferedFra.HisButtonEdit1PropertiesChange(Sender: TObject);
begin
  cds_trafered_d.FieldByName('op_chief').AsString := cds_trafered_d.FieldByName('op_chief').AsString+' '+HisButtonEdit1.Text;
end;

end.
