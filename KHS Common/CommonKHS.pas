unit CommonKHS;

interface

uses Windows, Messages, SysUtils, Classes, Graphics, Controls, {Forms, }SqlTimSt,
     DB, IniFiles, Variants, DBClient, MConnect, SConnect, ADODB, ExtCtrls, cxTextEdit,
     cxEdit, Dialogs, ActnList, cxGridDBTableView, HisComboBox, cxMemo, cxCalendar, Winsock,
     EnDiGrph, ComObj, ActiveX, IdHTTP, IdSSLOpenSSL, IdMultipartFormData, SuperObject, clHttpRequest, clHttp;
   
type
  TRegClient=(rgNone, rgNOHN, rgHNHurry, rgHNADD, rgHNCANCEL, rgHNEDIT, rgHNSAVE);
  TPasswordResult=(pwrNone, pwrNotOK, pwrOK);
//  TNevigator=(ntNone, ntAdd, ntEdit);
  TNevigator = (ntNone, ntAdd, ntEdit, ntNO_HN_Add, ntCloseSTS, ntSave, ntPost, ntCancel, ntDel);

  TPictureStatus = (psNotChange, psChange, psNotValue);
  TpScanInfo = ^TScanInfo;
  TScanInfo = record
    MultiPage: Boolean;
    { supplementary info when MultiPage is True }
    { Dec 23, 2009 Graphic is not a TDibGraphic, which can be a TTiffGraphic or
      TPdfGraphic at run time. PDF multi page saving was saving as TIFF }
    Graphic: TDibGraphic;

    FileName: String;
    Stream: TFileStream;
    ImageCount: LongInt;
  end;

  TUserInfo = record
    dep_cd, user_name, password, IP: string;
  end;

  TConectionServ = record
    DriverName, HostName, DataBase, User_Name, Password: string;

  end;

  TCheckState = (cstAdd, cstEdit, cstCancel, cstDelete,
                cstDisable, cstEnable, cstPost, cstFill1,
                cstFill2, cstSave, cstCancelAll, cstAddAll, cstPost2, cstPost3, cstEditAll, cstErr);
  TStateDP = (sdpDelivery, sdpProduct, sdpMaterial);
  TStateAE = (sEdit, sAdd);

  TActType = (act_insert, act_edit, act_none, act_view);

  TCustomer = record
    code,
    name,
    address,
    fax,
    remark,
    tel:string;
  end;

  PCommonSearch = ^TCommonSearch;

  TCommonSearch = record
    code,
    description: string;
  end;

  TCommonSearchA = record
    code,
    description: OleVariant;
  end;

  TGeneralHN = record
    HN, LocalHN: string;
  end;

  TAccess = record
    
  end;

  TScm_acc=array[0..43] of integer;

  PUserInfomation = ^TUserInfomation;
  TUserInfomation = packed record
    pb_cmp_cd,
    pb_cmp_des,
    pb_cmp_des_e,
    pb_emp_cmp_cd,
    pb_user_cd,
    pb_user_des,
    pb_user_des_e,
    pb_dep_cd,
    pb_dep_des,
    pb_emp_cd,
    dft_cmp_cd,
    dft_dep_cd,
    user_type, 
    pb_user_pwd: String;
    scm_acc: TScm_acc;    
  end;

  TAges = record
    Ages, Month, day: string;
  end;

  PPT = ^TPT;
  TPT = packed record
    op_vt_no: integer;
    op_vt_date: TDatetime;
    op_hn: string;
    //op_hn_local: string;
  end;

  {TFN_Assign = record
    asgns_no: TStringList;
    asgns_date: TStringList;
    asgns_rigth: TStringList;
  end;}

  TFN_Assign = class(TComponent)
  private
  protected

  public
    asgns_no: TStringList;
    asgns_date: TStringList;
    asgns_rigth: TStringList;
    asgns_date_sql: TStringList; 
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

  TDataBase=record
    Driver,
    DataSource,
    UserName,
    Password: string;
  end;

  TDefaultHN = record
    Hospital,
    PFX,
    NAME,
    SNAME,
    RELI,
    RACE,
    NATION,
    OCCP,
    Address,
    rigth,
    street,
    ctry,
    prov,
    ampr,
    dist,
    doctor,
    AR_CD,
    FN_PAY_CD,
    xusername,
    xpassword,
    DefaultFinance,
    cancel_type,
    Post,
    PrintDepartment,
    Department_RequestCard,
    Default_usepassword,
    Subdepartment_RequestCard,
    Sale: string;
    GeneratorPreview: boolean;
    Default_user,
    ppitemized_printcount: integer;
    AccountUser: boolean;
    Alert: string;
  end;

  TKNTOUT = record
    KTB: string;
  end;

  TDefaultGEN = record
    GEN_HN,
    GEN_HN_LOCAL,
    GEN_HN_CALL,
    GEN_HN_LOCAL_CALL,
    GEN_DOC_FN_RECEIVE_CALL, //=FN_RECEIVE 001
    GEN_DOC_FN_INVT_CALL,// =FN_INVT 002
    GEN_DOC_FN_EXPENSES_CALL, //=FN_EXPENSES 003
    GEN_DOC_FN_EXTRA_CALL, //=FN_EXTRA 004
    GEN_DOC_FN_RETURN_CALL, //
    GEN_DOC_FN_PAYOUT_CALL, //=FN_PAYOUT 006
    GEN_DOC_FN_RECEIVE,
    GEN_DOC_FN_INVT,
    GEN_DOC_FN_EXPENSES,
    GEN_DOC_FN_EXTRA,
    GEN_DOC_FN_RETURN,
    GEN_DOC_FN_PAYOUT: string;
  end;

  TWCFURL = record
    Enable: boolean;
    defWSDL, defURL, defSvc, defPrt: string;
  end;

  TDefaultDepartment = record
    REG, FINOPD, FINIPD, URI: string;
  end;

  TImageOPDURL = record
    Enable: boolean;
    ImageURL, ImageURI, ImageURIOLD, UrlReport: string;
  end;

  TXPDURL = record
    URL: string;
  end;

  TDefaultSkin = record
    Skin: string;
  end;

  TDefaultJCI = record
    DefaultJCI: boolean;
  end;

  TDefaultPRT = record
    PRT_REG_CARD,
    PRT_REG,
    PRT_OPD_FN_RECEIVE,
    PRT_OPD_FN_EXPENSES,
    PRT_OPD_FN_EXTRA,
    PRT_OPD_FN_INVT,
    PRT_IPD_FN_RECEIVE,
    PRT_IPD_FN_EXPENSES,
    PRT_IPD_FN_EXTRA,
    PRT_IPD_FN_INVT,
    PRT_SHOP,
    PRT_KIDNEY_DEPART,
    PRT_PHYSICAL_DEPART,
    PRT_DENTAL_DEPART,
    PRT_OPD_DEPART,
    PRT_PCU_DEPART,
    PRT_ER_DEPART,
    PRT_CASH_DEPART: string;
    PRT_OPD_ASSIGN,
    PRT_OPD_EVALUATION,
    PRT_OPD_EVALUATION1,
    PRT_OPD_EDUCATE,
    PRT_OPD_CONSENT,
    PRT_OPD_DENTAL,
    PRT_OPD_KIDNEY: boolean;
    BUSINESSUNIT,
    PRINT_COUPON: string;
    CHK_SSO_DATA_LIST: string;
  end;

  TDefaultVAR =record
    Q_PHARACTIVE: boolean;
    Q_PHARDEPART, Q_PHARCOUNTER: string;
    CLINIC_PRANA: string;
    FOR_NURSE_STATION: string;
    PRINT_OPD_CARD_X: string;
    FOR_CLINIC: string;
    KNT3_DISABLERIGTH: String;
    SENT_TO_DEP: string;
    PRINT_TO_FASTTRACK_DEP: string;
    CHK_SSO_ITEMS: string;
    CHK_SSO_ITEMS_URL: string;
    CHK_SSO_ITEMS_ID13: string;
    SENT_HISTOBC_API_URL: string;
    SENT_HISTOBC_CANCEL_API_URL: string;

  end;

  TDefaultRoom=record
    room_cd1: string;
    room_price1: Double;
    room_cd2: string;
    room_price2: Double;
    room_cd3: string;
    room_price3: Double;
  end;

  TCaptureHN=record
    path: string;
  end;


  {
  TDefaultNurse = record
    Nurse_cd, Nurse_EXCEPT: string;
    Nurse_Price: Double;
    Hospital_cd: string;
    Hospital_price: Double;
  end;
  }

  TDefaultNurse = record
    Nurse_cd_c, Nurse_cd_r, Nurse_cd_s, Nurse_cd_u: string;
    Nurse_accept_c, Nurse_accept_r, Nurse_accept_s, Nurse_accept_u: string;
    Nurse_Price_c, Nurse_Price_r, Nurse_Price_s, Nurse_Price_u: Double;
    Hospital_cd: string;
    Hospital_price: Double;
  end;

  TcxFrameControl = class(TWinControl)
  private
    FFramedControl: TControl;
  protected
    procedure AdjustFrameRgn;
    procedure Resize; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure FrameControl(AControl: TControl);
    procedure UpdateFrameControlPos;
  end;

  // start mobile payment

  TLoginResultJson=record
    Login_key,
    Result_code: string;
  end;

  TFinanceData = record
    CompanyCode: string;
    HospitalNumber: string;
    VisitDate: string;
    VisitNumber: string;
    AssignDate: string;
    AssignNumber: string;
    FinancePay: string;
    UserCreate: string;
    Fnpaysts: string;
  end;

  TFinanceDataX = record
    CompanyCode: string;
    HospitalNumber: string;
    VisitDate: TDate;
    VisitNumber: integer;
    AssignDate: TDate;
    AssignNumber: integer;
    FinancePay: string;
    UserCreate: string;
    Fnpaysts: string;
  end;

  TFinanceRef = record
    Token_FinanceRef: string;
    FinanceReferent: string;
    FinancePay: string;
  end;

  TPatient_login = record
    Luser: string;
    Lpass: string;
  end;

  //end mobile payment

procedure ActionDisableControl(From: TWinControl; Tag: integer=0);
procedure ActionEnableControl(From: TWinControl; Tag: integer=0);
procedure DisableControl(From: TWinControl; Tag: integer=0);
procedure EnableControl(From: TWinControl; Tag: integer=0);
procedure SetText(CustomText: TcxCustomTextEdit; Field: TField); overload;
procedure SetText(CustomText: TcxCustomTextEdit; Field: TField; FormatStr: string); overload;

function QtdStrDateTime(c: string=','): string;
function QtdStr(str: String; c: string=','): string; overload;
function QtdStr(str: PChar; c: string=','): string; overload;
function QtdStr(str: array of Char; c: string=','): string; overload;
function QtdStr(Field: TField; c: string=','): string; overload;
function QtdStr(TextEdit: TcxCustomTextEdit; c: string=','): string; overload;
function QtdStr(Curr: Currency; width: integer=12; prec: integer=2; c: string=','): string; overload;
function DQtdStr(Int: Extended; c: string=','): string; overload;

function QtdStrNull(str: String; c: string=','): string; overload;

function QtdStrNull(FieldByName: string; ComText: TcxCustomTextEdit; LastStr: string=','): string; overload;
function QtdStrNull(FieldByName, FormatDT: string; ComText: TcxCustomTextEdit; LastStr: string=','): string; overload;
procedure NoneEditModified(From: TWinControl; Active: boolean; Tag: integer=0);

function QtdStrIsOldValue(Field: TField; c: string=','): string;
function DateQtdStr(Field: TField; c: string=','): string;
function WQtdStr(Field: TField; c: string=','): string; overload;
function QtdStr(int: integer; c: string=','): string; overload;

function QtdBDMY(Date_ : TDateTime; c: string=','): string; overload; //D=Date, B=Buddhist Era, M=Month, Y= Year
function QtdBDMY_WTIME(Date_ : TDateTime; c: string=','): string;
function QtdBDMYA(Date_ : TDateTime; c: string=','): string; //D=Date, B=Buddhist Era, M=Month, Y= Year
function QtdBDMY(Date_ : TDateTime; Time:string; c: string=','): string; overload; //D=Date, B=Buddhist Era, M=Month, Y= Year
function QtdBDMY(StrDate : string; c: string=','): String; overload;
function QtdBDMY_SQL(Date_ : TDateTime; c: string=','): string;
function QtdBDMY_WO_TIME(Date_ : TDateTime; c: string=','): string; overload;
function QtdBDMY_WO(Date_ : TDateTime; c: string=','): string; overload;
function QtdBDMY_WO_TIME_SQL(Date_ : TDateTime; c: string=','): string; overload;
function QtdBDMY_WO_TIME_SQL(Field: TField; c: string=','): string; overload;
function QtdBDMY_WO_TIME(Field: TField; c: string=','): string; overload;
function QtdBDMY_WO_DATE(Date_ : TDateTime; c: string=','): string; overload;
function QtdBDMY_WO_DATE(Field: TField; c: string=','): string; overload;
function QtdBDMYDB2(Date_ : TDateTime; c: string=','): string;
function QtdBDMY(D, M, Y: string; S: string='/'; c: string=','): string; overload;//D=Date, B=Buddhist Era, M=Month, Y= Year
function QtdBDMY(Field: TField; c: string=','): string; overload; //D=Date, B=Buddhist Era, M=Month, Y= Year
function IsDataEmtry(Command: TADOQuery; SQLCommand: string): boolean;
function SQLUpdate({Value: string; }Field: TField;  ByField:string=''; C: string = ', '): string;
function GenerateSONO(id:integer): string;
function Generate(id, number0:integer): string; overload;
procedure FormatSO(so: string;var Y, Run: integer);
function AQtdStr(A:String): string;
function ACQtdStr(A:String; C: integer=2): string;
function CutOffQtdStr(A: string): string;
function PrimarySONOQtdStr(Field: TField): string;
function PrimaryQtdStr(Field: TField): integer;
// 15-07-2005 create
function Generate(S, placeby:string; number0: integer): string; overload;
function QtdDateTimeDB2(Field: TField; c: string=','): string;
//function GenerateNo(A: string; First: Integer; ): string;
function Generate(cds_genno: TClientDataSet; genno_str: string; number0: integer): string; overload;

function EncodeText(Buffer: string; Key: char='A'): string;
function DecodeText(Buffer: string; Key: char='A'): string;
function GetDateTimeFromServer(connect: TSocketConnection): TDateTime;
procedure SetPanalTextDef(Panel: TPanel; tag: integer); overload;
procedure SetPanalTextDef(WinControl: TWinControl; tag: integer); overload;
function GetAges(BirthDay:TDatetime): TAges;
function Search(cds_search: TClientDataSet; TextForSearch, return: string): TCommonSearch;
function SearchPartial(cds_searchx:TClientDataSet; SQLSearch, Return: string): TStringList;
procedure NextKeyEnter(Handle: THandle; Key: Word; Shift: TShiftState); overload;
procedure NextKeyEnter(Handle: THandle; Key: Word; Shift: TShiftState; at: TAction); overload;
procedure UpDownKey(Key: Word; Shift: TShiftState; DS: TDataSet);
function Ages(D: TDateTime; fnow: TDateTime; non_birth: boolean=false): string;
function AgesEng(D: TDateTime; fnow: TDateTime; non_birth: boolean=false): string;
procedure SetEnable(DBTableView: TcxGridDBTableView);
procedure SetDisable(DBTableView: TcxGridDBTableView);
function GeneratePrimaryKey(S: string; lan: integer): string;
function GeneratePrimaryKeyYYN(S: string; lan: integer): string;
procedure SetLookupExit(WinControl: TWinControl);
function OptReqestCard(cds_change: TClientDataSet; HN: string; DT: TDatetime): boolean; overload;
function OptReqestCard(HN: string; DT: TDatetime): string; overload;
function DateTimeThai(D: TDateTime; T: TDateTime): string;
procedure FreeAndNull(var Obj);
function GetSQLAndOrString(SQLList: TStringList; S: string=''): string;
{Haspital Infomation System}
procedure GroupSum(var cds_search, cds_fnsumkeep, cds_paids: TClientDataSet; asgn_no_grp: string);
procedure GroupSumIPD(var cds_search, cds_fnsumkeep, cds_paids: TClientDataSet; AN: string);
procedure AGroupSumIPD(cds_fnsumkeep, cds_paids: TClientDataSet; AN: string; T: boolean=true);
procedure AGroupSumIPDA(cds_fnsumkeep, cds_paids: TClientDataSet; AN: string; T: boolean=true);
procedure GetBalanced(cds_finkeep: TClientDataSet; asgn_no_grp: string; hn: string; vt_no: integer; vt_date:TDateTime); overload;
procedure GetBalanced(cds_finkeep: TClientDataSet; AN, PB_CMP_CD: string); overload;
//function CheckKey(cds_check: TClientDataSet; KeyValue: string; TableName: string): boolean;
function GetIPFromHost(var HostName, IPaddr, WSAErr: string): Boolean;
function RoundUser(X: Extended): integer;
function Cuttext(S: string):string;
//function WUserName: String;
//Function GetIPAddress:String;
function ConvertHN(S: String): String;
function ConvertVHNTOHN(S: String): String;
function ConvertValue(V: Variant): double;
function ConvertTextStr(S: string):string;
function CreateGuid: string;

//function SetCompDataLink(TextComp: TcxTextEdit; Field: TField): boolean;

function ConvertText(Str: string; A: array of const; B: array of const): string;
function ConvertDateTimeJSONString(date :TDateTime): string;
function Get_BU_From_Dep_Opd(shn, sCmp: string; Iop_asgn_no: integer; Iop_asgn_date: TDateTime; connect: TSocketConnection): string;
function Get_BU_From_Dep_Ipd(shn, sAn, sCmp: string; Iop_asgn_no: integer; Iop_asgn_date: TDateTime; connect: TSocketConnection): string;


procedure reg_sent_sso_alert(page, pb_cmp_cd, ptname, ghn, username, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, op_pay_cd, comment, url: string);
function userFullname(cds_check: TClientDataSet; pb_cmp_cd, pb_user: string): string;



//sector mobile qrpayment
  function GetFinanceLogin(const URL, JSONData: string): string;
  function ParseJsonFinanceLogin(const AJsonStr: string): string;
  function BuildURL_GetFinanceRef(const BaseURL: string; const FinanceData: TFinanceData): string;
  function GetFinanceData(const URL: string; const token: string): string;
  procedure ParseJson(const AJsonStr: string);
  procedure ParseFinanceRef(const AJsonStr: string);
  function PostNotification(const AURL, AKey, AValue: string): string;
  function GetLogin(const url, ghn, password: string): string;
  function ParseResultPostsendNotificationMessage(const AJsonStr: string): string;
//end sector mobile qrpayment

const
  XMonths : array[1..12] of string =
    ('มกราคม',
    'กุมภาพันธ์',
    'มีนาคม',
    'เมษายน',
    'พฤษภาคม' ,
    'มิถุนายน',
    'กรกฎาคม',
    'สิงหาคม',
    'กันยายน',
    'ตุลาคม',
    'พฤศจิกายน',
    'ธันวาคม');

var
  Conserv: TConectionServ;
  User: TUserInfomation;
  Path: string;
  Config: string;
  F: TIniFile;
  T: TFormatSettings;
  TypeDateTime: String;
  GETSONO: string;
  XPrint: boolean; // SO ที่สาทร หรือ โรงงาน
  DateTimeFromServer,
  StartDateTimeFromServer: TDateTime;
  Search_key_press: boolean=true;
  opt_req_card_op_req_sts_normal: string='NORMAL';
  opm_pt_op_new_type_new: string='NEW';
  opm_pt_op_new_type_old: string='OLD';
  ListSQL, ListRigth, FStrList: TStringList;
  XMLPath: string;
  Serverreg: string;
  DataBase: TDataBase;
  FIN: TDataBase;
  BC: TDatabase;
  DefaultHN: TDefaultHN;
  DefaultNurse: TDefaultNurse;
  IP_ADDRESS: string;
  TimeInterval: integer;
  COMNAME: string;
  F_REPORT_PATH: string;
  F_VAT_ENABLE: boolean;
  //F_VAT: double;
  DefaultGEN: TDefaultGEN;
  DefaultPRT: TDefaultPRT;
  kntout: TKNTOUT;
  DefaultJCI: TDefaultJCI;
  DefaultSkin: TDefaultSkin;
  defaultCapture: TCaptureHN;
  INCLUDE_VAT: Double;
  room1, room2, room3, room4, room5 : TDefaultRoom;
  Ahospital, Auser, Apwd, ADefaultHN: string;
  LoadBanlance: string;
  ImageRegURL: TWCFURL;
  ImageOPDURL: TImageOPDURL;
  FinanceXPDURL: TXPDURL;
  DefaultDepartment: TDefaultDepartment;
  DefaultVAR: TDefaultVAR;

  //start mobile payment

  LoginResultJson: TLoginResultJson;
  FinanceRef: TFinanceRef;
  FinanceData: TFinanceData;
  financeDataX: TFinanceDataX;
  Patient_login: TPatient_login;

  //end mobile payment

  //GEN_HN, GEN_DOC_001, GEN_DOC_002, GEN_DOC_003: string;

const

  //sector mobile payment
    Url_Finance_Login: string = 'https://finance.kluaynamthai.co.th/api/Finance/Login';
    Url_Finance_GetFinanceRef: string = 'https://finance.kluaynamthai.co.th/api/Finance/GetFinanceRef';
    Url_GetLogin: string = 'http://www.knthealth.com/KntcliniccheckupService/api/Kntcliniccheckup/GetLogin?';
    Url_PostsendNotificationMessage: string = 'http://www.knthealth.com/KntcliniccheckupService/api/Kntcliniccheckup/PostsendNotificationMessage';
  //end sector mobile payment


  SONODEF='XX-XXXXXX';
  ConfigFile = 'KHSConfig.ini';
  scm_count = 43;
  fn_type_amount = '฿,0.00;-฿,0.00';
  fn_type_percent = '%,0.00;-%,0.00';
  c_scm_user_sts: array[0..scm_count] of string=
  (
    'PB_ADMIT_STS',          //0
    'PB_AP_STS',             //1
    'PB_APPOINT_STS',        //2
    'PB_AR_STS',             //3
    'PB_CHECKUP_STS',        //4
    'PB_CONSTOCK_STS',       //5
    'PB_CONSTOCK_STS',  //6
    'PB_CTSCAN_STS',         //7
    'PB_DENTAL_STS',         //8
    'PB_DOCTORFEE_STS',      //9
    'PB_DOCTOR_STS',         //10
    'PB_EMERGENCY_STS',      //11
    'PB_EXTERNAL_STS',       //12
    'PB_FINOPD_STS',         //13
    'PB_FINIPD_STS',         //14
    'PB_GL_STS',             //15
    'PB_HEART_STS',          //16
    'PB_HEMO_STS',           //17
    'PB_HOUSE_STS',          //18
    'PB_ICU_STS',            //19
    'PB_LAB_STS',            //20
    'PB_LABOR_STS',          //21
    'PB_MARKET_STS',         //22
    'PB_MIS_STS',            //23
    'PB_MAINTAIN_STS',       //24
    'PB_MEDTOOL_STS',    //25
    'PB_REG_STS',      //26
    'PB_NUTRI_STS',      //27
    'PB_OUTPATIENT_STS',     //28
    'PB_OPERATING_STS',      //29
    'PB_PAYROLL_STS',        //30
    'PB_PHARMACY_STS',       //31
    'PB_PHARMACY_STS',  //32
    'PB_PHYSICAL_STS',       //33
    'PB_PUBRELATION_STS',    //34
    'PB_PURCHASE_STS',       //35
    'PB_PURCHASE_STS',  //36
    'PB_SECURE_STS',         //37
    'PB_STOCK_STS',          //38
    'PB_STOCK_STS',     //39
    'PB_STRETCHER_STS',      //40
    'PB_SCHEDULE_STS',   //41
    'PB_ULTRA_STS',     //42
    'PB_WARD_STS');          //43


implementation

uses DateUtils, cxGridCustomTableView, Math, dmmasterunit;

function Get_BU_From_Dep_Opd(shn, sCmp: string; Iop_asgn_no: integer; Iop_asgn_date: TDateTime; connect: TSocketConnection): string;
var
  iDataset: TClientDataSet;
  sText: string;
begin
  iDataset := TClientDataSet.Create(nil);
  iDataset.RemoteServer := connect;
  iDataset.ProviderName := 'dsp_cmd';

  try
    sText := 'SELECT D.PB_BU_CD '
          +'FROM OPT_ASSIGN A '
          +'LEFT JOIN PBM_DEPART D ON A.PB_CMP_CD = D.PB_DEP_CMP_CD AND A.PB_DEP_CD = D.PB_DEP_CD '
          +'WHERE A.PB_CMP_CD = '''+sCmp+''' AND A.OP_HN = '''+shn+''' AND A.OP_ASGN_NO = '+IntToStr(Iop_asgn_no)+' '
          +'AND A.OP_ASGN_DATE = '''+FormatDateTime('YYYY-MM-DD', Iop_asgn_date)+''' ';
//          +'WHERE PB_DEP_CMP_CD = '''+sCmp+''' AND PB_DEP_CD = '''+sDep+''' ';
    iDataset.CommandText := sText;
    iDataset.Data := iDataset.DataRequest(iDataset.CommandText);
    if not iDataset.IsEmpty then
      Result := iDataset.FieldByName('PB_BU_CD').AsString
    else
      Result := '';
  finally
    iDataset.Free;
  end;
end;

function Get_BU_From_Dep_Ipd(shn, sAn, sCmp: string; Iop_asgn_no: integer; Iop_asgn_date: TDateTime; connect: TSocketConnection): string;
var
  iDataset: TClientDataSet;
  sText: string;
begin
  iDataset := TClientDataSet.Create(nil);
  iDataset.RemoteServer := connect;
  iDataset.ProviderName := 'dsp_cmd';

  try
    sText := 'SELECT D.PB_BU_CD '
          +'FROM IPT_VISIT A '
          +'LEFT JOIN PBM_DEPART D ON A.IP_CMP_CD = D.PB_DEP_CMP_CD AND A.IP_ADM_TO_DEP = D.PB_DEP_CD '
          +'WHERE A.IP_CMP_CD = '''+sCmp+''' AND A.OP_HN = '''+shn+''' AND A.IP_AN = '''+sAn+''' AND A.OP_ASGN_NO = '+IntToStr(Iop_asgn_no)+' '
          +'AND A.OP_ASGN_DATE = '''+FormatDateTime('YYYY-MM-DD', Iop_asgn_date)+''' ';
//          +'WHERE PB_DEP_CMP_CD = '''+sCmp+''' AND PB_DEP_CD = '''+sDep+''' ';
    iDataset.CommandText := sText;
    iDataset.Data := iDataset.DataRequest(iDataset.CommandText);
    if not iDataset.IsEmpty then
      Result := iDataset.FieldByName('PB_BU_CD').AsString
    else
      Result := '';
  finally
    iDataset.Free;
  end;
end;

function ConvertDateTimeJSONString(date :TDateTime): string;
begin
  result := FormatDateTime('yyyy-mm-ddThh:mm:ss', date);
end;

function CreateGuid: string;
var
  ID: TGUID;
begin
  Result := '';
  if CoCreateGuid(ID) = S_OK then
  begin
    Result := GUIDToString(ID);
    result := StringReplace(result, '{', '', [rfReplaceAll, rfIgnoreCase]);
    result := StringReplace(result, '}', '', [rfReplaceAll, rfIgnoreCase]);
  end;
end;

function Cuttext(S: string):string;
var
  i: integer;
begin
  result := '';
  for i := 1 to Length(S) do
  begin
    if S[i]<>'-' then
      result := result + S[i];
  end;
end;

{function WUserName: String;
var
  nSize: DWord;
begin
 nSize := 1024;
 SetLength(Result, nSize);
 if GetUserName(PChar(Result), nSize) then
   SetLength(Result, nSize-1)
 else
   RaiseLastOSError;
end;}

{Function GetIPAddress:String;
type
  pu_long = ^u_long;
var
  varTWSAData : TWSAData;
  varPHostEnt : PHostEnt;
  varTInAddr : TInAddr;
  namebuf : Array[0..255] of char;
begin
  If WSAStartup($101,varTWSAData) <> 0 Then
  Result := 'No. IP Address'
  Else Begin
    gethostname(namebuf,sizeof(namebuf));
    varPHostEnt := gethostbyname(namebuf);
    varTInAddr.S_addr := u_long(pu_long(varPHostEnt^.h_addr_list^)^);
    Result := 'IP Address: '+inet_ntoa(varTInAddr);
  End;
  WSACleanup;
end;}

function ConvertHN(S: String): String;
begin
  result := copy(S, 1, 6)+'-'+copy(S, 7, 2);
end;

function ConvertVHNTOHN(S: String): String;
begin
  result := copy(S, 1, 6)+copy(S, 8, 2);
end;

function ConvertTextStr(S: string):string;
var
  i: integer;
begin
  result := '';
  for i := 1 to Length(S) do
  begin
    case i of
      2,6,11,13: result:=result+'-'+S[i];
      else result:=result+S[i];
    end;
  end;
end;

function ConvertValue(V: Variant): double;
var
  S: string;
begin
  S := VarToStr(V);
  if trim(s)='' then
    result := 0
  else
    result := StrToFloat(S);
end;

function GetIPFromHost(var HostName, IPaddr, WSAErr: string): Boolean;
type 
  //Name = array[0..100] of PAnsiChar;
  name = PAnsiChar;
  PName = ^Name; 
var 
  HEnt: pHostEnt; 
  HName: PName; 
  WSAData: TWSAData; 
  i: Integer; 
begin 
  Result := False;     
  if WSAStartup($0101, WSAData) <> 0 then begin 
    WSAErr := 'Winsock is not responding."'; 
    Exit; 
  end; 
  IPaddr := ''; 
  New(HName); 
  if GetHostName(HName^, SizeOf(Name)) = 0 then
  begin 
    HostName := StrPas(HName^); 
    HEnt := GetHostByName(HName^); 
    for i := 0 to HEnt^.h_length - 1 do 
     IPaddr :=
      Concat(IPaddr,
      IntToStr(Ord(HEnt^.h_addr_list^[i])) + '.'); 
    SetLength(IPaddr, Length(IPaddr) - 1); 
    Result := True; 
  end
  else begin 
   case WSAGetLastError of
    WSANOTINITIALISED:WSAErr:='WSANotInitialised'; 
    WSAENETDOWN      :WSAErr:='WSAENetDown'; 
    WSAEINPROGRESS   :WSAErr:='WSAEInProgress'; 
   end; 
  end; 
  Dispose(HName); 
  WSACleanup; 
end;

{
procedure AGroupSumIPD(cds_fnsumkeep, cds_paids: TClientDataSet; AN: string; T: boolean=true);
var
  S: string;
begin
  if T then
  begin
    S := 'select a.ip_an, a.op_hn, a.fn_cd, b.fn_cd_des, b.fn_desthi, '+
         'sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) as fn_pay, sum(a.fn_disc_amt) as fn_disc_amt '+
         'from fnt_ip_keep a '+
         'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
         'where a.ip_an='''+AN+
         ''' group by a.ip_an, a.op_hn, a.fn_cd, b.fn_desthi, b.fn_cd_des order by a.fn_cd, b.fn_cd_des';
  end
  else
  begin
    S := 'select a.ip_an, a.op_hn, a.fn_cd, b.fn_cd_des, b.fn_deseng as fn_desthi, '+
         'sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) as fn_pay, sum(a.fn_disc_amt) as fn_disc_amt '+
         'from fnt_ip_keep a '+
         'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
         'where a.ip_an='''+AN+
         ''' group by a.ip_an, a.op_hn, a.fn_cd, b.fn_deseng, b.fn_cd_des order by a.fn_cd, b.fn_cd_des';
  end;
  cds_fnsumkeep.Filtered := false;
  cds_fnsumkeep.CommandText := S;
  cds_fnsumkeep.Data := cds_fnsumkeep.DataRequest(cds_fnsumkeep.CommandText);

  S:= 'select ip_an, op_hn, fn_cd, '+
      'sum(fn_pay+fn_disc_amt) as fn_paid '+
      'from fnt_recept_detail_ipd '+
      'where fn_sts='''' and ip_an='''+AN+''' group by fn_cd, ip_an, op_hn ';

  cds_paids.CommandText := s;
  cds_paids.Data := cds_paids.DataRequest(cds_paids.CommandText);

  cds_paids.Filtered := true;
  cds_fnsumkeep.First;
  while not cds_fnsumkeep.Eof do
  begin
    cds_paids.Filter := 'fn_cd='+QtdStr(cds_fnsumkeep.FieldByName('fn_cd'), '');
    if not cds_paids.IsEmpty then
    begin
      cds_fnsumkeep.Edit;
      //cds_fnsumkeep.FieldByName('fn_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('fn_pay').AsCurrency-cds_paids.FieldByName('fn_paid').AsCurrency);
      cds_fnsumkeep.FieldByName('fn_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('fn_pay').AsCurrency);
      cds_fnsumkeep.Post;
    end;
    cds_fnsumkeep.Next;
  end;
  cds_paids.Filtered := false;
  cds_fnsumkeep.Filter := 'fn_pay<>0';
  cds_fnsumkeep.Filtered := true;
  cds_paids.Close;
end;
}

procedure AGroupSumIPDA(cds_fnsumkeep, cds_paids: TClientDataSet; AN: string; T: boolean=true);
var
  S: string;
begin

  if T then
  begin
    S := 'select a.ip_an, a.op_hn, a.fn_cd, b.fn_cd_des, b.fn_desthi, '+
         'sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) as fn_pay, sum(round(a.fn_disc_amt, 0)) as fn_disc_amt '+
         'from fnt_ip_keep a '+
         'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
         'where a.ip_an='''+AN+''' and a.fn_amt<>0 and a.pb_cmp_cd='''+user.pb_cmp_cd+
         ''' group by a.ip_an, a.op_hn, a.fn_cd, b.fn_desthi, b.fn_cd_des order by a.fn_cd, b.fn_cd_des';
  end
  else
  begin
    S := 'select a.ip_an, a.op_hn, a.fn_cd, b.fn_cd_des, b.fn_deseng as fn_desthi, '+
         'sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) as fn_pay, sum(round(a.fn_disc_amt, 0)) as fn_disc_amt '+
         'from fnt_ip_keep a '+
         'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
         'where a.ip_an='''+AN+ ''' and a.fn_amt<>0 and a.pb_cmp_cd='''+user.pb_cmp_cd+
         ''' group by a.ip_an, a.op_hn, a.fn_cd, b.fn_deseng, b.fn_cd_des order by a.fn_cd, b.fn_cd_des';
  end;
  cds_fnsumkeep.Filtered := false;
  cds_fnsumkeep.CommandText := S;
  cds_fnsumkeep.Data := cds_fnsumkeep.DataRequest(cds_fnsumkeep.CommandText);

  cds_fnsumkeep.First;
  while not cds_fnsumkeep.Eof do
  begin
    cds_fnsumkeep.Edit;
    cds_fnsumkeep.FieldByName('fn_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('fn_pay').AsCurrency);
    cds_fnsumkeep.Post;
    cds_fnsumkeep.Next;
  end;

//  S:= 'select ip_an, op_hn, fn_cd, '+
//      'sum(fn_pay+fn_disc_amt) as fn_paid '+
//      'from fnt_recept_detail_ipd '+
//      'where fn_sts<>''CANCEL'' and ip_an='''+AN+''' and pb_cmp_cd='''+user.pb_cmp_cd+''' group by fn_cd, ip_an, op_hn ';

//  cds_paids.CommandText := s;
//  cds_paids.Data := cds_paids.DataRequest(cds_paids.CommandText);
//
//  cds_paids.Filtered := true;
//  cds_fnsumkeep.First;
//  while not cds_fnsumkeep.Eof do
//  begin
//    cds_paids.Filter := 'fn_cd='+QtdStr(cds_fnsumkeep.FieldByName('fn_cd'), '');
//    if not cds_paids.IsEmpty then
//    begin
//      cds_fnsumkeep.Edit;
//      cds_fnsumkeep.FieldByName('fn_pay').AsCurrency := cds_fnsumkeep.FieldByName('fn_pay').AsCurrency-cds_paids.FieldByName('fn_paid').AsCurrency;
//      cds_fnsumkeep.FieldByName('fn_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('fn_pay').AsCurrency);
//      cds_fnsumkeep.Post;
//    end;
//    cds_fnsumkeep.Next;
//  end;
//  cds_paids.Filtered := false;
  cds_fnsumkeep.Filter := 'fn_pay<>0';
  cds_fnsumkeep.Filtered := true;
//  cds_paids.Close;
end;


procedure AGroupSumIPD(cds_fnsumkeep, cds_paids: TClientDataSet; AN: string; T: boolean=true);
var
  S: string;
begin

  if T then
  begin
    S := 'select a.ip_an, a.op_hn, a.fn_cd, b.fn_cd_des, b.fn_desthi, '+
         'sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) as fn_pay, sum(round(a.fn_disc_amt, 0)) as fn_disc_amt '+
         'from fnt_ip_keep a '+
         'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
         'where a.ip_an='''+AN+''' and a.pb_cmp_cd='''+user.pb_cmp_cd+
         ''' group by a.ip_an, a.op_hn, a.fn_cd, b.fn_desthi, b.fn_cd_des order by a.fn_cd, b.fn_cd_des';
  end
  else
  begin
    S := 'select a.ip_an, a.op_hn, a.fn_cd, b.fn_cd_des, b.fn_deseng as fn_desthi, '+
         'sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) as fn_pay, sum(round(a.fn_disc_amt, 0)) as fn_disc_amt '+
         'from fnt_ip_keep a '+
         'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
         'where a.ip_an='''+AN+ ''' and a.pb_cmp_cd='''+user.pb_cmp_cd+
         ''' group by a.ip_an, a.op_hn, a.fn_cd, b.fn_deseng, b.fn_cd_des order by a.fn_cd, b.fn_cd_des';
  end;
  cds_fnsumkeep.Filtered := false;
  cds_fnsumkeep.CommandText := S;
  cds_fnsumkeep.Data := cds_fnsumkeep.DataRequest(cds_fnsumkeep.CommandText);

  cds_fnsumkeep.First;
  while not cds_fnsumkeep.Eof do
  begin
    cds_fnsumkeep.Edit;
    cds_fnsumkeep.FieldByName('fn_pay').AsCurrency := (cds_fnsumkeep.FieldByName('fn_pay').AsCurrency);
    cds_fnsumkeep.Post;
    cds_fnsumkeep.Next;
  end;

  S:= 'select ip_an, op_hn, fn_cd, '+
      'sum(fn_pay+fn_disc_amt) as fn_paid '+
      'from fnt_recept_detail_ipd '+
      'where fn_sts<>''CANCEL'' and ip_an='''+AN+''' and pb_cmp_cd='''+user.pb_cmp_cd+''' group by fn_cd, ip_an, op_hn ';

  cds_paids.CommandText := s;
  cds_paids.Data := cds_paids.DataRequest(cds_paids.CommandText);

  cds_paids.Filtered := true;
  cds_fnsumkeep.First;
  while not cds_fnsumkeep.Eof do
  begin
    cds_paids.Filter := 'fn_cd='+QtdStr(cds_fnsumkeep.FieldByName('fn_cd'), '');
    if not cds_paids.IsEmpty then
    begin
      cds_fnsumkeep.Edit;
      cds_fnsumkeep.FieldByName('fn_pay').AsCurrency := cds_fnsumkeep.FieldByName('fn_pay').AsCurrency-cds_paids.FieldByName('fn_paid').AsCurrency;
      cds_fnsumkeep.FieldByName('fn_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('fn_pay').AsCurrency);
      cds_fnsumkeep.Post;
    end;
    cds_fnsumkeep.Next;
  end;
  cds_paids.Filtered := false;
  cds_fnsumkeep.Filter := 'fn_pay<>0';
  cds_fnsumkeep.Filtered := true;
  cds_paids.Close;
end;

function DateTimeThai(D: TDateTime; T: TDateTime): string;
var
  Year, Month, Day, Hour, Min, Sec, MSec: Word;
begin
  DecodeDate(D, Year, Month, Day);
  DecodeTime(T, Hour, Min, Sec, MSec);
  result := Generate(Day, 2)+'/'+Generate(Month, 2)+'/'+Generate(Year+543, 2)+' '+
            Generate(Hour, 2)+':'+Generate(Min, 2)+':'+Generate(Sec, 2);
end;

function AgesEng(D: TDateTime; fnow: TDateTime; non_birth: boolean=false): string;
var
  Years, Days, Y, M: integer;
  Year1, Month1, Day1: Word;
  Year2, Month2, Day2: Word;
  D1: TDateTime;
begin
  if D>fnow then
  begin
    result := 'Error';
    exit;
  end;

  if non_birth then
  begin
    fNow := StartOfTheYear(fnow);
  end;

  Years := YearsBetween(fnow, D);
  Y := YearOf(fnow);
  result := inttostr(Years)+' Years ';
  D1 := D;
  decodedate(fNow, Year1, Month1, Day1);
  decodedate(D, Year2, Month2, Day2);
  D := IncYear(D, Years);
  M := MonthsBetween(fnow, D);
  if M<>0 then
    result := result+inttostr(M)+' Months ';
  //Days := Abs(Day2-Day1);

  if Day2>Day1 then
  begin
    Days := (DayOfTheMonth(D1)-Day2)+Day1;
  end
  else
    Days := Abs(Day2-Day1);
  if Days<>0 then
    result := result+inttostr(Days)+' Days ';
end;

{function Ages(D: TDateTime; fnow: TDateTime; non_birth: boolean=false): string;
var
  Years, Days, Y, M: integer;
  Year1, Month1, Day1: Word;
  Year2, Month2, Day2: Word;
  D1: TDateTime;
begin
  if D>fnow then
  begin
    result := 'Error';
    exit;
  end;

  if non_birth then
  begin
    fNow := StartOfTheYear(fnow);
  end;

  Years := YearsBetween(fnow, D);
  Y := YearOf(fnow);
  result := inttostr(Years)+' ปี ';
  D1 := D;
  decodedate(fNow, Year1, Month1, Day1);
  decodedate(D, Year2, Month2, Day2);
  D := IncYear(D, Years);
  M := MonthsBetween(fnow, D);
  if M<>0 then
    result := result+inttostr(M)+' เดือน ';
  //Days := Abs(Day2-Day1);
  //if Day then
  //DaysBetween(fNow,
  if Day2>Day1 then
  begin
    Days := (DayOfTheMonth(D1)-Day2)+Day1;
  end
  else
    Days := Abs(Day2-Day1);
  if Days<>0 then
    result := result+inttostr(Days)+' วัน ';
end;  }

function DateDifference(d1: TDateTime; d2: TDateTime): string;
var
  increment: integer;
  year1, month1, day1, year2, month2, day2: word;
  year, month, day: word;
  fromDate: TDateTime;
  toDate: TDateTime;
const TMonthDay : array[0..11] of integer = (31, -1, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
begin
  if (d1 > d2) then
  begin
    fromDate := d2;
    toDate := d1;
  end
  else
  begin
    fromDate := d1;
    toDate := d2;
  end;
  increment := 0;
  DecodeDate(fromDate, year1, month1, day1);
  DecodeDate(toDate, year2, month2, day2);
  if (day1>day2) then
  begin
    increment := TMonthDay[month1 - 1];
  end;
  if (increment = -1) then
  begin
    if (IsLeapYear(year1)) then
    begin
      increment := 29;
    end
    else
    begin
      increment := 28;
    end;
  end;
  if (increment <> 0) then
  begin
    day := (Day2 + increment) - Day1;
    increment := 1;
  end
  else
  begin
    day := Day2 - Day1;
  end;

  if (Month1 + increment) > Month2 then
  begin
    month := (Month2 + 12) - (Month1 + increment);
    increment := 1;
  end
  else
  begin
    month := (Month2) - (Month1 + increment);
    increment := 0;
  end;
  year := Year2 - (Year1 + increment);
  result := '';
  if year>0 then
    result := inttostr(year)+ ' ปี ';
  if month>0 then
    result := result+inttostr(month)+ ' เดือน ';
  if day>0 then
    result := result+inttostr(day)+ ' วัน';
  if trim(result) = '' then
  begin
    result := '1 วัน ';
  end;
end;


function Ages(D: TDateTime; fnow: TDateTime; non_birth: boolean=false): string;
//var
  //Years, Month, Days, d2, Y, M: integer;
  //Year1, Month1, Day1: Word;
  //Year2, Month2, Day2: Word;
  //D1: TDateTime;
begin
  if D>fnow then
  begin
    result := 'Error';
    exit;
  end;

  if non_birth then
  begin
    fNow := StartOfTheYear(fnow);
  end;
  result := DateDifference(D, fnow);
end;


{function Ages(D: TDateTime; fnow: TDateTime; non_birth: boolean=false): string;
var
  Years, Days, Y, M: integer;
  Year1, Month1, Day1: Word;
  Year2, Month2, Day2: Word;
begin
  if D>fnow then
  begin
    result := 'Error';
    exit;
  end;

  if non_birth then
  begin
    fNow := StartOfTheYear(fnow);
  end;

  Years := YearsBetween(fnow, D);
  Y := YearOf(fnow);
  if Y>0 then
    result := inttostr(Years)+' ปี ';

  decodedate(D, Year1, Month1, Day1);
  decodedate(fNow, Year2, Month2, Day2);

  //if Month2>Month1 then
  //begin

    Years := MonthsBetween(fnow, D);
  //end;

  D := IncYear(D, Years);
  M := MonthsBetween(fnow, D);

  if M<>0 then
    result := result+inttostr(M)+' เดือน ';
  if Year2>Year1 then
    if Month2>Month1 then
      if Day2>Day1 then
      begin
        if
      end;

  Days := Abs(Day2-Day1);
  if Days<>0 then
    result := result+inttostr(Days)+' วัน ';
end;}

function EncodeText(Buffer: string; Key: char='A'): string;
var
  pBuf, pEnc: string;
  I, EncVal: Integer;
begin
  pBuf := Buffer;
  pEnc := '';
  for I := 1 to system.Length(pBuf) do
  begin
    EncVal := (Ord(pBuf[I]) + Ord(Key)) mod 256;
    pEnc := pEnc+Chr(EncVal);
  end;
  Result := pEnc;
end;

function GeneratePrimaryKey(S: string; lan: integer): string;
var
  year, count: integer;
begin
  year  := strtoint(trim(copy(s, 1, 4)));
  count := strtoint(trim(copy(s, 5, length(s))));
  result := inttostr(year)+Generate(count, lan);
end;

function GeneratePrimaryKeyYYN(S: string; lan: integer): string;
var
  year, count: string;
begin
  year  := copy(s, 3, 2);
  count := copy(s, 5, length(s));
  result := year+Generate(strtoint(count), lan);
end;

function DecodeText(Buffer: string; Key: char='A'): string;
var
  pBuf, pEnc: string;
  I, CountRead, EncVal: Integer;
begin
  pBuf := Buffer;
  pEnc := '';
  for I := 1 to system.Length(pBuf) do
  begin
    EncVal := (Ord(pBuf[I])-Ord(Key)) mod 256;
    pEnc := pEnc+Chr(EncVal);
  end;
  Result := pEnc;
end;

procedure SetText(CustomText: TcxCustomTextEdit; Field: TField);
begin
  CustomText.Properties.MaxLength := Field.Size;
  case Field.DataType of
    ftString, ftInteger, ftSmallint, ftWideString, ftFmtMemo, ftLargeint,
    ftMemo, ftFixedChar, ftWord
    : begin
        CustomText.Text := Field.AsString;
      end;

    ftDateTime, ftTimeStamp, ftTime, ftDate
    : begin
        if CustomText is TcxDateEdit then
        begin
          TcxDateEdit(CustomText).Date := Field.AsDateTime;
        end;
      end;
  end;    


end;

procedure SetText(CustomText: TcxCustomTextEdit; Field: TField; FormatStr: string); overload;
begin
  CustomText.Properties.MaxLength := Field.Size;
  case Field.DataType of
    ftBCD, ftCurrency, ftFloat, ftFMTBcd
    : begin
        CustomText.Text := FormatCurr(FormatStr, Field.AsFloat);
      end;
    {ftDateTime, ftTimeStamp, ftTime, ftDate
    : begin
        if CustomText is TcxDateEdit then
        begin
          TcxDateEdit(CustomText).Date := Field.AsDateTime;
        end;
      end;}
  end;    
end;

function GetDateTimeFromServer(connect: TSocketConnection): TDateTime;
var
  cds_date: TClientDataSet;
begin
  cds_date := TClientDataSet.Create(nil);
  cds_date.RemoteServer := connect;
  cds_date.ProviderName := 'dsp_getdatetime';
  try
    result := cds_date.DataRequest(''); //TDateTime(cds_date.DataRequest(''));
  finally
    cds_date.Free;
  end;
end;

function GenerateSONO(id:integer): string;
var
  i: integer;
begin
  result := '';
  for i := length(inttostr(ID)) to 14 do
  begin
    result := result+'0';
  end;
  result := result+inttostr(ID);
end;

function Generate(id, number0:integer): string;
var
  i: integer;
begin
  result := '';
  for i := length(inttostr(ID)) to number0-1 do
  begin
    result := result+'0';
  end;
  result := result+inttostr(ID);
end;

// 15-07-2005 create
function Generate(S, placeby:string; number0: integer): string;
var
  i: integer;
begin
  result := '';
  S := Trim(S);
  for i := length(S) to number0-1 do
  begin
    result := result+placeby;
  end;
  result := S+result;
end;

function Generate(cds_genno: TClientDataSet; genno_str: string; number0: integer): string;
var
  s: string;
  year, count: integer;
begin
  try
    s := widestring(cds_genno.DataRequest(genno_str));
    year  := strtoint(copy(s, 1, 4));
    count := strtoint(trim(copy(s, 5, length(s))));
    result := inttostr(year)+Generate(count, number0);
  except
    result := '';
  end;  
end;

procedure EnableControl(From: TWinControl; Tag: integer=0);
var
  i: integer;
begin
  for i := 0 to From.ControlCount-1 do
  begin
    if From.Controls[i].Tag=Tag then
    begin
      From.Controls[i].Enabled := True;
    end;
  end;
end;

procedure ActionEnableControl(From: TWinControl; Tag: integer=0);
var
  i: integer;
begin
  for i := 0 to From.ComponentCount -1 do
  begin
    if From.Components[i] is TAction then
      if From.Components[i].Tag=Tag then
      begin
        TAction(From.Components[i]).Enabled := true;
      end;
  end;
end;


procedure ActionDisableControl(From: TWinControl; Tag: integer=0);
var
  i: integer;
begin
  for i := 0 to From.ComponentCount -1 do
  begin
    if From.Components[i] is TAction then
      if From.Components[i].Tag=Tag then
      begin
        TAction(From.Components[i]).Enabled := False;
      end;
  end;
end;

procedure DisableControl(From: TWinControl; Tag: integer=0);
var
  i: integer;
begin
  for i := 0 to From.ControlCount-1 do
  begin
    if From.Controls[i].Tag=Tag then
    begin
      From.Controls[i].Enabled := False;
    end;
  end;
end;

function QtdStrDateTime(c: string=','): string;
begin
  result := ' current timestamp'+c;
end;

function QtdStr(str: String; c: string=','): string;
begin
  result := quotedstr(str)+c;
end;

function QtdStr(str: PChar; c: string=','): string;
begin
  result := quotedstr(StrPas(str))+c;
end;

function QtdStr(str: array of Char; c: string=','): string;
begin
  result := quotedstr(StrPas(str))+c;
end; 

function QtdStr(Curr: Currency; width: integer=12; prec: integer=2; c: string=','): string; overload;
begin
  result := trim(format('%'+inttostr(width)+'.'+inttostr(prec)+'f', [Curr]))+c;
end;

function DQtdStr(Int: Extended; c: string=','): string; overload;
begin
  result := FloatToStr(Int)+c;
end;

function QtdStrNull(str: String; c: string=','): string;
begin
  if trim(str)='' then
  begin
    result := 'null'+c
  end
  else
    result := quotedstr(str)+c
end;

function QtdStrNull(FieldByName: string; ComText: TcxCustomTextEdit; LastStr: string=','): string; overload;
begin
  if ComText.EditModified then
  begin
    if ComText is TcxMemo then
    begin
      result := FieldByName+'='+QuotedStr(TcxMemo(ComText).Lines.GetText)+LastStr;
    end
    else
    begin
      result := FieldByName+'='+QuotedStr(ComText.Text)+LastStr;
    end;
  end
  else
    result := '';
end;

function QtdStrNull(FieldByName, FormatDT: string; ComText: TcxCustomTextEdit; LastStr: string=','): string; overload;
begin
  if ComText is TcxDateEdit then
  begin
    result := FieldByName+'='+QuotedStr(FormatDateTime(FormatDT, TcxDateEdit(ComText).Date))+LastStr;
  end;
end;

procedure NoneEditModified(From: TWinControl; Active: boolean; Tag: integer=0);
var
  i: integer;
begin
  for i := 0 to From.ControlCount-1 do
  begin
    if From.Controls[i].Tag=Tag then
    begin
      TcxCustomTextEdit(From.Controls[i]).EditModified := Active;
    end;
  end;
end;

function QtdStr(int: integer; c: string=','): string;
begin
  result := inttostr(int)+c;
end;

{function QtdBDMY(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd hh:mm:ss', Date_))+c;
end;}

function QtdBDMYA(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd hh:mm:ss', Date_))+c;
end;

function QtdBDMY(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd 00:00:00', Date_))+c;
end;

function QtdBDMY_WTIME(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd hh:mm:ss', Date_))+c;
end;

function QtdBDMY(Date_ : TDateTime; Time:string; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd ', Date_)+time)+c;
end;

function QtdBDMY_SQL(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd hh:mm:ss', Date_))+c;
end;

function QtdBDMY_WO_TIME(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd 00:00:00', Date_))+c;
end;

function QtdBDMY_WO(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd', Date_))+c;
end;

function QtdBDMY_WO_TIME_SQL(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('dd-mm-yyyy', Date_))+c;
end;

function QtdBDMY_WO_TIME(Field: TField; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd 00:00:00', Field.AsDateTime))+c;
end;

function QtdBDMY_WO_TIME_SQL(Field: TField; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd', Field.AsDateTime))+c;
end;

function QtdBDMY_WO_DATE(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('hh:mm:ss', Date_))+c;
end;

function QtdBDMY_WO_DATE(Field: TField; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('hh:mm:ss', Field.AsDateTime))+c;
end;

function QtdBDMYDB2(Date_ : TDateTime; c: string=','): string;
var
  S: TSQLTimeStamp;
begin
  S := DateTimeToSQLTimeStamp(Date_);
  //result := quotedstr(IntToStr(S.Year)+'-'+IntToStr(S.Month)+'-'+IntToStr(S.Day))+c;
  result := quotedstr(IntToStr(S.Day)+'/'+IntToStr(S.Month)+'/'+IntToStr(S.Year+543))+c;
end;


function QtdBDMY(D, M, Y: string; S: string='/'; c: string=','): string;
begin
  result := quotedstr(Y+S+M+S+D)+ C;
end;

function QtdBDMY(StrDate : string; c: string=','): string;
var
  D: TDateTime;
  dd, mm, yy: word;
begin
  T.ShortDateFormat := 'dd/mm/yyyy';
  D := StrToDate(StrDate, T);
  DecodeDate(D, yy, mm, dd);
  //yy := yy-543;
  D := EncodeDate(yy, mm, dd);
  //T.ShortDateFormat := 'dd/mm/yyyy';
  //D := StrToDate(StrDate, T);
  T.ShortDateFormat := 'yyyy/mm/dd';
  result := QtdStr(DateToStr(D, T), c);
end;

function IsDataEmtry(Command: TADOQuery; SQLCommand: string): boolean;
begin
  result := true;
  Command.Close;
  Command.SQL.Text := SQLCommand;
  Command.Open;
  if not Command.IsEmpty then
  begin
    result := false;
  end;
  Command.Close;
end;

function SQLUpdate(Field: TField; ByField:string=''; C: string = ', '): string;
var
  S: string;
  I: integer;
  D: TDateTime;
  FieldName: string;
begin
  result := '';
  if trim(ByField)='' then
    FieldName := Field.FieldName
  else
    FieldName := ByField;

  if VarType(Field.Value)<>varNull then
  begin
    result := '';
    case Field.DataType of
      ftBoolean:begin
                  if Field.AsBoolean then
                  begin
                    result := FieldName+'=1'+C
                  end
                  else
                  begin
                    result := FieldName+'=0'+C
                  end;
                end;
      ftString, ftWord, ftMemo, ftFmtMemo, ftWideString
                : begin
                  S := Field.NewValue;
                  result := FieldName+'='+QtdStr(S, C);
                end;
      ftInteger,
      ftSmallint,
      ftLargeint
              :   begin
                    result := FieldName+'='+Field.NewValue+C;
                  end;
      ftFloat,
      ftCurrency,
      ftBCD,
      ftFMTBcd
                : begin
                    result := FormatFloat('#.##', Field.NewValue);
                    result := FieldName+'='+result+C;
                  end;
      ftDate:     begin
                    result := FieldName+'='+QtdStr(FormatDateTime('yyyy-mm-dd', Field.NewValue), C);
                  end;
      ftTime:     begin
                    result := FieldName+'='+QtdStr(FormatDateTime('hh:mm:ss', Field.NewValue), C);
                  end;            
      ftDateTime,
      ftTimeStamp:begin
                    result := FieldName+'='+QtdStr(FormatDateTime('yyyy-mm-dd hh:mm:ss', Field.NewValue), C);
                  end;
    end;
  end;
end;

function QtdBDMY(Field: TField; c: string=','): string; overload; //D=Date, B=Buddhist Era, M=Month, Y= Year
var
  S: TSQLTimeStamp;
begin
  if Field.IsNull then
  begin
    result := 'null'+c;
    exit;
  end;
  S := DateTimeToSQLTimeStamp(Field.AsDateTime);
  result := quotedstr(IntToStr(S.Year)+'-'+IntToStr(S.Month)+'-'+IntToStr(S.Day))+c;
  //result := quotedstr(IntToStr(S.Day)+'/'+IntToStr(S.Month)+'/'+IntToStr(S.Year))+c;
end;

function QtdDateTimeDB2(Field: TField; c: string=','): string;
begin
  result := quotedstr(FormatDateTime('yyyy-mm-dd hh:mm:ss', Field.AsDateTime))+c;
end;

function DateQtdStr(Field: TField; c: string=','): string;
begin
  if Field.IsNull then
  begin
    result := 'null'+c;
    exit;
  end;
  case Field.DataType of
    ftTimeStamp:begin
                  T.ShortDateFormat := TypeDateTime;
                  result := QtdStr(DateToStr(Field.AsDateTime, T), C);
                end;
  end;
end;

function QtdStr(Field: TField; c: string=','): string; overload;
var
  S: TSQLTimeStamp;
begin
  if Field.IsNull then
  begin
    result := 'null'+c;
    exit;
  end;
  case Field.DataType of
    ftBoolean	: begin
                if Field.AsBoolean then
                    result := '1'+C
                  else
                    result := '0'+C;
                end;
    ftString, ftWord, ftMemo, ftFmtMemo, ftWideString:
              begin
                result := quotedstr(Field.AsString)+c;
              end;
    ftInteger,
    ftCurrency,
    ftFloat,
    ftSmallint,
    ftBCD,
    ftFMTBcd,
    ftLargeint	
            : begin
                {if LowerCase(Field.FieldName)='group' then
                  result := Field.AsString'+c;
                else
                  result := Field.FieldName+'='+QtdStr(Field.NewValue, C);}
                result := Field.AsString+c;
              end;
    ftDate:     begin
                  result := QtdStr(FormatDateTime('yyyy-mm-dd', Field.Value), C);
                end;
    ftTime:     begin
                  result := QtdStr(FormatDateTime('hh:mm:ss', Field.Value), C);
                end;
    ftDateTime,
    ftTimeStamp:begin
                  result := QtdStr(FormatDateTime('yyyy-mm-dd hh:mm:ss', Field.Value), C);
                end;
  end;
end;

function QtdStr(TextEdit: TcxCustomTextEdit; c: string=','): string;
begin
  if TextEdit is TcxMemo then
  begin
    if trim(TcxMemo(TextEdit).Lines.GetText)='' then
      result := 'null'+c
    else
      result := QuotedStr(TcxMemo(TextEdit).Lines.GetText)+c;
  end
  else
  if TextEdit is TcxDateEdit then
  begin
    if trim(TcxDateEdit(TextEdit).Text)='' then
      result := 'null'+c
    else
      result := QuotedStr(FormatDateTime('yyyy-mm-dd hh:mm:ss.000000', TcxDateEdit(TextEdit).Date))+c;
  end
  else
    if trim(TextEdit.Text)='' then
      result := 'null'+c
    else
      result := QuotedStr(TextEdit.Text)+c;
end;

function QtdStrIsOldValue(Field: TField; c: string=','): string;
var
  S: TSQLTimeStamp;
  Str: string;
begin
  if VarType(Field.OldValue)=varNull then
  begin
    result := 'null'+c;
    exit;
  end;
  case Field.DataType of
    ftString: begin
                result := quotedstr(Field.OldValue)+c;
              end;
    ftInteger,
    ftCurrency,
    ftFloat,
    ftSmallint,
    ftBCD,
    ftFMTBcd
            : begin
                Str := Field.OldValue;
                if trim(Str)='' then
                begin
                  result := 'null'+ c;
                  exit;
                end;
                result := Str+c;
              end;
    {ftDateTime,
    ftDate,
    ftTimeStamp:begin
    
                  S := DateTimeToSQLTimeStamp(Field.OldValue);
                  result := quotedstr(IntToStr(S.Year)+'/'+IntToStr(S.Month)+'/'+IntToStr(S.Day))+c;
                end;}
  end;
end;

function AQtdStr(A:String): string;
var
  i: integer;
begin
  Result := '';
  for i:=1 to length(A)-2 do
  begin
    result := result+A[i];
  end;
end;

function ACQtdStr(A:String; C: integer=2): string;
var
  i: integer;
begin
  Result := '';
  for i:=1 to length(A)-C do
  begin
    result := result+A[i];
  end;
end;

function CutOffQtdStr(A: string): string;
var
  i: integer;
  C: char;
begin
  A := trim(A);
  result := A;
  i := Length(A);
  if A[i]=',' then
  begin
    A[i] := ' ';
    result := trim(A);
  end
end;

function WQtdStr(Field: TField; c: string=','): string; overload;
begin
  //result := quotedstr(Field.OldValue)+c;
  //if Field.OldValue>0 then
  //begin
  case Field.DataType of
    ftString: begin
                result := quotedstr(Field.OldValue)+c;
              end;
    ftInteger,
    ftCurrency,
    ftFloat,
    ftSmallint,
    ftBCD,
    ftFMTBcd
            : begin
                result := Field.OldValue+c;
              end;
  end;
  //end;
end;

procedure FormatSO(so: string;var Y, Run: integer);
var
  i: integer;
  S: string;
begin
  s := '';
  for i:=1 to 2 do
  begin
    s := s + so[i]
  end;
  Y := strtoint(s);
  
  s := '';
  for i:=4 to 9 do
  begin
    s := s + so[i]
  end;
  Run := strtoint(s);
  
end;

function PrimarySONOQtdStr(Field: TField): string;
var
  S: string;
begin
  result := '';
  if Field.IsNull then
    exit;
  S := Field.NewValue;
  if uppercase(S)='XX-XXXXXX' then
    exit;
  if trim(S)='' then
    exit;
  result := S;
end;

function PrimaryQtdStr(Field: TField): integer;
var
  i: integer;
begin
  result := 0;
  if not Field.IsNull then
    exit;
  i := Field.NewValue;
  if i>0 then
    exit;
end;

procedure SetPanalTextDef(Panel: TPanel; tag: integer);
var
  i: integer;
begin
  for i := 0 to Panel.ControlCount-1 do
  begin
    if Panel.Controls[i] is TcxDateEdit then
    begin
      if (Panel.Controls[i] as TcxDateEdit).Tag=tag then
      begin
        //TcxDateEdit(Panel.Controls[i]).Date := ;
      end;
    end
    else
    if Panel.Controls[i] is TcxTextEdit then
    begin
      if (Panel.Controls[i] as TcxTextEdit).Tag=tag then
      begin
        TcxTextEdit(Panel.Controls[i]).Text := '';
      end;
    end;
  end;
end;

procedure SetPanalTextDef(WinControl: TWinControl; tag: integer);
var
  i: integer;
begin
  for i := 0 to WinControl.ControlCount-1 do
  begin
    if WinControl.Controls[i] is TcxCustomTextEdit then
    begin
      if (WinControl.Controls[i] as TcxCustomTextEdit).Tag=tag then
      begin
        if WinControl.Controls[i] is TcxDateEdit then
        begin
          if (WinControl.Controls[i] as TcxDateEdit).Tag=tag then
          begin
            //TcxDateEdit(Panel.Controls[i]).Date := 
          end;
        end
        else
        begin
          if (WinControl.Controls[i] as TcxCustomTextEdit).Tag=tag then
          begin
            TcxCustomTextEdit(WinControl.Controls[i]).Text := '';
          end;
        end;
      end;                
    end;
  end;
end;

function GetAges(BirthDay: TDatetime): TAges;
var
  y,m,d,yn,mn,dn : word;
  mysysdate,bdate,sysdate : Tdate;
  str,S : string;
begin
  sysdate := DateTimeFromServer+now;
  S := FormatDateTime('dd/mm/yyyy', BirthDay);
  if (S <> '  /  /    ')then
  begin
    decodedate(sysdate,y,m,d);
    if ((strtoint(copy(S,7,4))) mod 4) = 0 then
    begin
      if copy(S,1,5) = '29/02' then
      begin
        S := '28/02/'+copy(S,7,4);
        bdate := strtodate(S);
        decodedate(bdate,yn,mn,dn);
        bdate := encodedate(yn,mn,dn);
        S := '29/02/'+copy(S,7,4);
      end
      else
      begin
        bdate := strtodate(S);
        decodedate(bdate,yn,mn,dn);
        bdate := encodedate(yn,mn,dn);
      end
    end
    else
    begin
      //Messagedlg('ใส่วันที่ไม่ถูกต้อง',mtwarning,[mbok],0);
      if copy(S,1,5) = '29/02' then
      begin
        S := '28/02/'+copy(S,7,4);
        bdate := strtodate(S);
        decodedate(bdate,yn,mn,dn);
        bdate := encodedate(yn,mn,dn);
        S := '28/02/'+copy(S,7,4);
      end
      else
      begin
        bdate := strtodate(S);
        decodedate(bdate,yn,mn,dn);
        bdate := encodedate(yn,mn,dn);
      end;
    end;

    mysysdate := encodedate(y,m,d);
    if mysysdate >= bdate then
      begin
        decodedate(bdate,yn,mn,dn);
        m := (12-mn)+m;
        if m >= 12 then
          m := m - 12;
        Result.Month := floattostr(m);
        str := floattostr(trunc((mysysdate - bdate)/365));
        Result.Ages := str;
      end
    else
      begin
        messagedlg('กรุณาใส่วันเกิดให้ถูกต้องด้วย',mterror,[mbyes],0);
        Result.Ages := '';
        Result.Month := '';
      end;
  end;
end;

function Search(cds_search: TClientDataSet; TextForSearch, return: string): TCommonSearch;
var
  S: TStringList;
  i: integer;
begin
  S := SearchPartial(cds_search, TextForSearch, return);
  Result.code := '';
  Result.description := '';
  if S<>nil then
  begin
    Result.code := S[0];
    Result.description := S[1];
    s.Free;
  end;
end;

function SearchPartial(cds_searchx:TClientDataSet; SQLSearch, Return: string): TStringList;
var
  S: TStringList;
  i: integer;
begin
  cds_searchx.Close;
  cds_searchx.CommandText := SQLSearch;
  cds_searchx.Open;
  result := nil;
  if cds_searchx.IsEmpty then
    exit;
  Result := TStringList.Create;
  S := TStringList.Create;
  S.Delimiter := ';';
  S.DelimitedText := Return;
  try
    for i:=0 to S.Count-1 do
    begin
      result.Add(cds_searchx.fieldbyname(S[i]).asstring);
    end
  finally
    S.Free;
    cds_searchx.Close;
  end;
end;

{function Search(TextForSearch, return: string): TCommonSearch;
var
  S: TStringList;
  i: integer;
begin
  with dm_reg do
  begin
    S := SearchPartial(cds_search, TextForSearch, return);
    Result.code := '';
    Result.description := '';
    if S<>nil then
    begin
      Result.code := S[0];
      Result.description := S[1];
      s.Free;
    end;
  end;
end;}


{TcxFrameControl}

procedure TcxFrameControl.AdjustFrameRgn;
const AElipsWidth = 4;
var
  ARgn1,ARgn2: HRGN;
  ARect: TRect;
begin
  if Parent <> nil then
  begin
    ARect := Rect(0, 0, Width, Height);
    ARgn1 := CreateRoundRectRgn(ARect.Left, ARect.Top, ARect.Right, ARect.Bottom, AElipsWidth, AElipsWidth);
    InflateRect(ARect, -2, -2);
    ARgn2 := CreateRoundRectRgn(ARect.Left, ARect.Top, ARect.Right, ARect.Bottom, AElipsWidth, AElipsWidth);
    CombineRgn(ARgn1, ARgn2, ARgn1, RGN_XOR);
    SetWindowRgn(Handle, ARgn1, True);
    DeleteObject(ARgn1);
    DeleteObject(ARgn2);
  end;
end;

constructor TcxFrameControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Color := clRed;
end;

procedure TcxFrameControl.FrameControl(AControl: TControl);
begin
  FFramedControl := AControl;
  UpdateFrameControlPos;
end;

procedure TcxFrameControl.Resize;
begin
  AdjustFrameRgn;
  inherited;
end;

procedure TcxFrameControl.UpdateFrameControlPos;
var
  ARect, ADestRect: TRect;
begin
  if not Assigned(FFramedControl) then Exit;
  ARect := FFramedControl.Parent.ClientRect;
  if FFramedControl.Left < 0 then
    ADestRect.Left := 0
  else
    ADestRect.Left := FFramedControl.Left;
  if FFramedControl.Top < 0 then
    ADestRect.Top := 0
  else
    ADestRect.Top := FFramedControl.Top;
  if (FFramedControl.Left +  FFramedControl.Width) >= ARect.Right then
    ADestRect.Right := ARect.Right - ADestRect.Left
  else
    ADestRect.Right := FFramedControl.Width;
  if (FFramedControl.Top + FFramedControl.Height) >= ARect.Bottom then
    ADestRect.Bottom := ARect.Bottom - ADestRect.Top
  else
    ADestRect.Bottom := FFramedControl.Height;
  ADestRect.TopLeft := FFramedControl.Parent.ClientToScreen(ADestRect.TopLeft);
  ADestRect.TopLeft := Parent.ScreenToClient(ADestRect.TopLeft);
  ADestRect.Right := ADestRect.Right + ADestRect.Left;
  ADestRect.Bottom := ADestRect.Bottom + ADestRect.Top;
  BoundsRect := ADestRect;
  BringToFront;
end;

procedure NextKeyEnter(Handle: THandle; Key: Word; Shift: TShiftState);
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

procedure NextKeyEnter(Handle: THandle; Key: Word; Shift: TShiftState; at: TAction); overload;
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       at.Execute;
                     end;
        end;
end;

procedure UpDownKey(Key: Word; Shift: TShiftState; DS: TDataSet);
begin
  if not DS.Active then
    exit;

  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_UP: begin
                   DS.Prior;
                 end;
          VK_DOWN: begin
                     DS.next;
                   end;
        end;
        
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if (ssCtrl in Shift)    then
        case key of
          VK_UP: begin
                   DS.First;
                 end;
          VK_DOWN: begin
                     DS.Last;
                   end;
        end;      
end;

procedure SetEnable(DBTableView: TcxGridDBTableView);
begin
  with DBTableView.OptionsData do
  begin
    Appending := true;
    Deleting  := true;
    DeletingConfirmation := true;
    Editing := true;
    Inserting := true;
  end;
end;

procedure SetDisable(DBTableView: TcxGridDBTableView);
begin
  with DBTableView.OptionsData do
  begin
    Appending := false;
    Deleting  := false;
    DeletingConfirmation := false;
    Editing := false;
    Inserting := false;
  end;
end;

procedure SetLookupExit(WinControl: TWinControl);
var
  i: integer;
begin
  for i := 0 to WinControl.ControlCount-1 do
  begin
    if WinControl.Controls[i] is TCustomHisButtonEdit then
    begin
      TCustomHisButtonEdit(WinControl.Controls[i]).ExitControl;
    end;
  end;
end;

function OptReqestCard(cds_change: TClientDataSet; HN: string; DT: TDatetime): boolean;
begin
  try
    result := false;
    cds_change.CommandText := 'Insert into opt_request_card (PB_CMP_CD, OP_HN, OP_REQ_DATE, OP_REQ_TIME, '+
                              'OP_REQ_CHECK_STS, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW) values ('+
                              QtdStr(user.pb_cmp_cd)+
                              QtdStr(HN)+
                              QtdBDMY_WO_TIME(DT)+
                              QtdBDMY_WO_DATE(DT)+
                              QtdStr('0')+
                              QtdStr(user.pb_user_cd)+
                              QtdStr(user.pb_user_cd)+
                              QtdStr(user.pb_user_cd, ')');
    cds_change.Execute;
  finally
    result := true;
  end;
end;

function OptReqestCard(HN: string; DT: TDatetime): string; overload;
begin
  result := 'Insert into opt_request_card (PB_CMP_CD, OP_HN, OP_REQ_DATE, OP_REQ_TIME, '+
                              'OP_REQ_CHECK_STS, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW) values ('+
                              QtdStr(user.pb_cmp_cd)+
                              QtdStr(HN)+
                              QtdBDMY_WO_TIME(DT)+
                              QtdBDMY_WO_DATE(DT)+
                              QtdStr('0')+
                              QtdStr(user.pb_user_cd)+
                              QtdStr(user.pb_user_cd)+
                              QtdStr(user.pb_user_cd, ')');
end;

procedure FreeAndNull(var Obj);
var
  Temp: TObject;
begin
  Temp := TObject(Obj);
  if not Assigned(TObject(Obj)) then
  begin
    Exit;
  end;
  Temp.Free;
  TObject(Obj) := nil;
end;

function GetSQLAndOrString(SQLList: TStringList; S: string=''): string;
var
  i: integer;
begin
  if trim(S)<>'' then
  begin
    S := S+'.';
  end;
  if SQLList.Count>1 then
  begin
    result := ' and (';
    for i:=0 to SQLList.Count-2 do
    begin
      result := result+' '+S+'op_asgn_no='+SQLList[i] + ' or ';
    end;
    if SQLList.Count>0 then
      result := result+' '+S+'op_asgn_no='+SQLList[i] + ')';
  end
  else
  begin
    result := ' and '+S+'op_asgn_no='+SQLList[0];
  end;
end;


{Haspital Infomation System}
{procedure GroupSum(var cds_search, cds_fnsumkeep, cds_paids: TClientDataSet; asgn_no_grp: string);
var
  S: string;
begin
  S := 'select a.op_hn, a.op_vt_no, a.op_vt_date, a.fn_cd, b.fn_desthi, '+
       '(sum(a.fn_amt)-sum(case when a.fn_disc_type=''%'' then (a.fn_amt*a.fn_disc_amt/100) else (a.fn_disc_amt) end)+ '+
       'sum(case when a.fn_servchr_type=''%'' then (a.fn_amt*a.fn_servchr_amt/100) else (a.fn_servchr_amt) end)) as total_pay, '+
       '0.00 as fn_disc_total, 0.00 as fn_servchr_total '+
       'from fnt_op_keep a '+
       'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
       'where op_hn='+QtdStr(cds_search.FieldByName('op_hn'), ' and op_vt_no=')+
       QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')+
       asgn_no_grp+
       ' group by a.op_hn, a.op_vt_no, a.op_vt_date, a.fn_cd, b.fn_desthi ';

  cds_fnsumkeep.Filtered := false;
  cds_fnsumkeep.CommandText := S;
  cds_fnsumkeep.Data := cds_fnsumkeep.DataRequest(cds_fnsumkeep.CommandText);

  S:= 'select op_hn, fn_cd, '+
      'sum(fn_pay+fn_servchr_amt-fn_disc_amt) as fn_paid '+
      'from fnt_recept_detail_opd '+
      'where fn_sts='''' and op_hn='+
      QtdStr(cds_search.FieldByName('op_hn'), ' and op_vt_no=')+
      QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
      QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')+
      asgn_no_grp+
      ' group by op_hn, fn_cd ';

  cds_paids.CommandText := s;
  cds_paids.Data := cds_paids.DataRequest(cds_paids.CommandText);

  cds_paids.Filtered := true;
  while not cds_fnsumkeep.Eof do
  begin
    cds_paids.Filter := 'fn_cd='+QtdStr(cds_fnsumkeep.FieldByName('fn_cd'), '');
    if not cds_paids.IsEmpty then
    begin
      cds_fnsumkeep.Edit;
      cds_fnsumkeep.FieldByName('total_pay').AsCurrency := cds_fnsumkeep.FieldByName('total_pay').AsCurrency-cds_paids.FieldByName('fn_paid').AsCurrency;
      cds_fnsumkeep.Post;
    end;
    cds_fnsumkeep.Next;
  end;
  cds_paids.Filtered := false;
  cds_fnsumkeep.Filter := 'total_pay<>0';
  cds_fnsumkeep.Filtered := true;
  cds_paids.Close;
end;}

function RoundUser(X: Extended): integer;
var
  E: Real;
begin
  E := Frac(X);
  result := Round(int(X));
  if E>0.5 then
    result := result+1
end;

//procedure GroupSum(var cds_search, cds_fnsumkeep, cds_paids: TClientDataSet; asgn_no_grp: string);
//var
//  S: string;
//  FPUMode: TFPURoundingMode;
//begin
//  cds_fnsumkeep.Close;
//  S := 'select a.op_hn, a.op_vt_no, a.op_vt_date, a.fn_cd, b.fn_desthi, '+
//       'sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) as total_pay, '+
//       //'sum(a.fn_amt-a.fn_disc_amt) as fn_amt, sum(a.FN_GFM_AMT) as FN_GFM_AMT, '+
//       '0.00 as fn_disc_total, 0.00 as fn_servchr_total '+
//       'from fnt_op_keep a '+
//       'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
//       'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and op_hn=')+QtdStr(cds_search.FieldByName('op_hn'), ' and op_vt_no=')+
//       QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')+
//       asgn_no_grp+
//       ' group by a.op_hn, a.op_vt_no, a.op_vt_date, a.fn_cd, b.fn_desthi ';
//
//  cds_fnsumkeep.Filtered := false;
//  cds_fnsumkeep.CommandText := S;
//  cds_fnsumkeep.Data := cds_fnsumkeep.DataRequest(cds_fnsumkeep.CommandText);
//
//  cds_paids.close;
//  S:= 'select op_hn, fn_cd, '+
//      'sum(fn_pay+fn_servchr_amt+fn_disc_amt) as total_pay  '+
//      //'sum(fn_pay-fn_disc_amt) as fn_amt, sum(FN_GFM_AMT) as FN_GFM_AMT '+
//      'from fnt_recept_detail_opd '+
//      'where fn_sts<>''CANCEL'' and pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and op_hn=')+
//      QtdStr(cds_search.FieldByName('op_hn'), ' and op_vt_no=')+
//      QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
//      QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')+
//      asgn_no_grp+
//      ' group by op_hn, fn_cd ';
//
//  {s := 'SELECT '+
//       ' ( '+
//       ' CASE '+
//       '     WHEN (SUM(FNT_RECEPT_DETAIL.FN_PAID_AMT-FNT_RECEPT_DETAIL.FN_DISC_AMT+FNT_RECEPT_DETAIL.FN_SERVCHR_AMT) IS NULL) '+
//       '     THEN 0.00 '+
//       '     ELSE SUM(FNT_RECEPT_DETAIL.FN_PAID_AMT-FNT_RECEPT_DETAIL.FN_DISC_AMT+FNT_RECEPT_DETAIL.FN_SERVCHR_AMT) '+
//       ' END '+
//       ' ) into paid '+
//       'FROM FNT_RECEPT_HEAD '+
//       'LEFT JOIN '+
//       '    FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.PB_CMP_CD=FNT_RECEPT_HEAD.PB_CMP_CD '+
//       '    AND FNT_RECEPT_DETAIL.FN_DOC_TYPE=FNT_RECEPT_HEAD.FN_DOC_TYPE '+
//       '    AND FNT_RECEPT_DETAIL.FN_DOC_NO=FNT_RECEPT_HEAD.FN_DOC_NO '+
//       '    AND FNT_RECEPT_HEAD.FN_PAY_STS<>''CANCEL'') '+
//       'WHERE FNT_RECEPT_HEAD.PB_CMP_CD=icompany '+
//       '    AND FNT_RECEPT_HEAD.OP_VT_DATE=iop_vt_date '+
//       '    AND FNT_RECEPT_HEAD.OP_VT_NO=iop_vt_no '+
//       //'    AND FNT_RECEPT_HEAD.OP_ASGN_DATE=iop_asgn_date '+
//       asgn_no_grp+
//       //'    AND FNT_RECEPT_HEAD.OP_ASGN_NO=iop_asgn_no '+
//       '    AND FNT_RECEPT_HEAD.OP_HN=iop_hn ';
//  }
//  cds_paids.CommandText := s;
//  cds_paids.Data := cds_paids.DataRequest(cds_paids.CommandText);
//
//  FPUMode := GetRoundMode;
//  //SetRoundMode(rmNearest);
//  cds_paids.Filtered := true;
//  try
//    cds_fnsumkeep.DisableControls;
//    while not cds_fnsumkeep.Eof do
//    begin
//      cds_paids.Filter := 'fn_cd='+QtdStr(cds_fnsumkeep.FieldByName('fn_cd'), '');
//      if not cds_paids.IsEmpty then
//      begin
//        cds_fnsumkeep.Edit;
//        if F_VAT_ENABLE then
//        begin
//          cds_fnsumkeep.FieldByName('total_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('total_pay').AsCurrency-cds_paids.FieldByName('total_pay').AsCurrency);
//        end
//        else
//        begin
//          cds_fnsumkeep.FieldByName('total_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('total_pay').AsCurrency-cds_paids.FieldByName('total_pay').AsCurrency);
//        end;
//        //cds_fnsumkeep.FieldByName('FN_GFM_AMT').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('FN_GFM_AMT').AsCurrency-cds_paids.FieldByName('FN_GFM_AMT').AsCurrency);
//        cds_fnsumkeep.Post;
//      end
//      else
//      begin
//        if not F_VAT_ENABLE then
//        begin
//          cds_fnsumkeep.Edit;
//          cds_fnsumkeep.FieldByName('total_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('total_pay').AsCurrency);
//          cds_fnsumkeep.Post;
//        end
//        else
//        begin
//          cds_fnsumkeep.Edit;
//          cds_fnsumkeep.FieldByName('total_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('total_pay').AsCurrency);
//          cds_fnsumkeep.Post;
//        end;
//      end;
//      cds_fnsumkeep.Next;
//    end;
//  finally
//    cds_fnsumkeep.EnableControls;
//    //SetRoundMode(FPUMode);
//  end;
//  cds_paids.Filtered := false;
//  cds_fnsumkeep.Filter := 'total_pay<>0';
//  cds_fnsumkeep.Filtered := true;
//  cds_paids.Close;
//end;

procedure GroupSum(var cds_search, cds_fnsumkeep, cds_paids: TClientDataSet; asgn_no_grp: string);
var
  S: string;
  FPUMode: TFPURoundingMode;
begin
  cds_fnsumkeep.Close;
  if pos('(', asgn_no_grp) > 0 then
  begin
//    S := 'select a.pb_cmp_cd, a.op_hn, a.op_vt_no, a.op_vt_date, a.fn_cd, b.fn_desthi, '+
//         'sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) as total_pay, '+
//         //'sum(a.fn_amt-a.fn_disc_amt) as fn_amt, sum(a.FN_GFM_AMT) as FN_GFM_AMT, '+
//         '0.00 as fn_disc_total, 0.00 as fn_servchr_total, b.fn_orderby '+
//         ',isnull(x.fn_pay_cd,'''') fn_pay_cd '+//,x.fn_pay_cd '+  //art add ให้มองเห็นยานอกบัญชีในสิทธิ์ ปก
//         'from fnt_op_keep a '+
//         'left join fnm_pay x on(a.fn_pay_cd=x.fn_pay_cd) '+//art add ให้มองเห็นยานอกบัญชีในสิทธิ์ ปก
//         'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
//         'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and op_hn=')+QtdStr(cds_search.FieldByName('op_hn'), ' and op_vt_no=')+
//         QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')+
//         asgn_no_grp+
//         ' group by a.pb_cmp_cd, b.fn_orderby, a.op_hn, a.op_vt_no, a.op_vt_date, a.fn_cd, b.fn_desthi '+
//         ',x.fn_pay_cd '+//art add ให้มองเห็นยานอกบัญชีในสิทธิ์ ปก
//         'order by b.fn_orderby ';

     S := 'SELECT '
        +'a.pb_cmp_cd, '
        +'a.op_hn, '
        +'a.op_vt_no, '
        +'a.op_vt_date, '
        +'a.fn_cd, '
        +'a.fn_desthi, '
        +'a.total_pay + COALESCE(b.total_pay, 0) AS total_pay, '
        +'a.fn_disc_total, '
        +'a.fn_servchr_total, '
        +'a.fn_orderby, '
        +'a.fn_pay_cd '
      +'FROM '
        +'(SELECT '
        +'  a.pb_cmp_cd, '
        +'  a.op_hn, '
        +'  a.op_vt_no, '
        +'  a.op_vt_date, '
        +'  a.fn_cd, '
        +'  b.fn_desthi, '
        +'  SUM(a.fn_amt - a.fn_disc_amt + a.fn_servchr_amt) AS total_pay, '
        +'  0.00 AS fn_disc_total, '
        +'  0.00 AS fn_servchr_total, '
        +'  b.fn_orderby, '
        +'  ISNULL(x.fn_pay_cd, '''') fn_pay_cd '
        +'FROM '
        +'  fnt_op_keep a '
        +'LEFT JOIN '
        +'  fnm_pay x ON (a.fn_pay_cd = x.fn_pay_cd) '
        +'LEFT JOIN '
        +'  fnm_code b ON (b.fn_cd = a.fn_cd) '
        +'WHERE '
        +'a.pb_cmp_cd=' + QtdStr(user.pb_cmp_cd, ' AND op_hn=') + QtdStr(cds_search.FieldByName('op_hn'), ' AND op_vt_no=')
        + QtdStr(cds_search.FieldByName('op_vt_no'), ' AND op_vt_date=') + QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')
        + asgn_no_grp
        +'GROUP BY '
        +'  a.pb_cmp_cd, '
        +'  b.fn_orderby, '
        +'  a.op_hn, '
        +'  a.op_vt_no, '
        +'  a.op_vt_date, '
        +'  a.fn_cd, '
        +'  b.fn_desthi, '
        +'  x.fn_pay_cd '
        +'HAVING '
        +'  SUM(a.fn_amt - a.fn_disc_amt + a.fn_servchr_amt) > 0) a '
      +'LEFT JOIN '
        +'(SELECT '
        +'  a.fn_cd, '
        +'  SUM(a.fn_amt - a.fn_disc_amt + a.fn_servchr_amt) AS total_pay '
        +'FROM '
        +'  fnt_op_keep a '
        +'LEFT JOIN '
        +'  fnm_pay x ON (a.fn_pay_cd = x.fn_pay_cd) '
        +'LEFT JOIN '
        +'  fnm_code b ON (b.fn_cd = a.fn_cd) '
        +'WHERE '
        +'a.pb_cmp_cd=' + QtdStr(user.pb_cmp_cd, ' AND op_hn=') + QtdStr(cds_search.FieldByName('op_hn'), ' AND op_vt_no=')
        + QtdStr(cds_search.FieldByName('op_vt_no'), ' AND op_vt_date=') + QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')
        + asgn_no_grp
        +'GROUP BY '
        +'  a.pb_cmp_cd, '
        +'  b.fn_orderby, '
        +'  a.op_hn, '
        +'  a.op_vt_no, '
        +'  a.op_vt_date, '
        +'  a.fn_cd, '
        +'  b.fn_desthi, '
        +'  x.fn_pay_cd '
        +'HAVING '
        +'  SUM(a.fn_amt - a.fn_disc_amt + a.fn_servchr_amt) < 0) b '
      +'ON '
        +'(a.fn_cd = b.fn_cd AND a.total_pay = -b.total_pay) '
      +'WHERE '
        +'(a.total_pay + COALESCE(b.total_pay, 0)) > 0 '
      +'ORDER BY '
        +'a.fn_orderby '







  end
  else
  begin
    S := 'select a.pb_cmp_cd, a.op_hn, a.op_vt_no, a.op_vt_date, a.fn_cd, b.fn_desthi, '+
         'sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) as total_pay, '+
         //'sum(a.fn_amt-a.fn_disc_amt) as fn_amt, sum(a.FN_GFM_AMT) as FN_GFM_AMT, '+
         '0.00 as fn_disc_total, 0.00 as fn_servchr_total, b.fn_orderby '+
         ','' '' fn_pay_cd '+
//         ',isnull(x.fn_pay_cd,'''') fn_pay_cd '+//,x.fn_pay_cd '+  //art add ให้มองเห็นยานอกบัญชีในสิทธิ์ ปก
         'from fnt_op_keep a '+
//         'left join fnm_pay x on(a.fn_pay_cd=x.fn_pay_cd) '+//art add ให้มองเห็นยานอกบัญชีในสิทธิ์ ปก
         'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and op_hn=')+QtdStr(cds_search.FieldByName('op_hn'), ' and op_vt_no=')+
         QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')+
         asgn_no_grp+
         ' group by a.pb_cmp_cd, b.fn_orderby, a.op_hn, a.op_vt_no, a.op_vt_date, a.fn_cd, b.fn_desthi '+
//         ',x.fn_pay_cd '+//art add ให้มองเห็นยานอกบัญชีในสิทธิ์ ปก
         'order by b.fn_orderby ';
  end;

  cds_fnsumkeep.Filtered := false;
  cds_fnsumkeep.CommandText := S;
  cds_fnsumkeep.Data := cds_fnsumkeep.DataRequest(cds_fnsumkeep.CommandText);

  cds_paids.close;
  S:= 'select op_hn, fn_cd, '+
      'sum(fn_pay+fn_servchr_amt+fn_disc_amt) as total_pay  '+
      //'sum(fn_pay-fn_disc_amt) as fn_amt, sum(FN_GFM_AMT) as FN_GFM_AMT '+
      'from fnt_recept_detail_opd '+
      'where fn_sts<>''CANCEL'' and pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and op_hn=')+
      QtdStr(cds_search.FieldByName('op_hn'), ' and op_vt_no=')+
      QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
      QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')+
      asgn_no_grp+
      ' group by op_hn, fn_cd ';

  {s := 'SELECT '+
       ' ( '+
       ' CASE '+
       '     WHEN (SUM(FNT_RECEPT_DETAIL.FN_PAID_AMT-FNT_RECEPT_DETAIL.FN_DISC_AMT+FNT_RECEPT_DETAIL.FN_SERVCHR_AMT) IS NULL) '+
       '     THEN 0.00 '+
       '     ELSE SUM(FNT_RECEPT_DETAIL.FN_PAID_AMT-FNT_RECEPT_DETAIL.FN_DISC_AMT+FNT_RECEPT_DETAIL.FN_SERVCHR_AMT) '+
       ' END '+
       ' ) into paid '+
       'FROM FNT_RECEPT_HEAD '+
       'LEFT JOIN '+
       '    FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.PB_CMP_CD=FNT_RECEPT_HEAD.PB_CMP_CD '+
       '    AND FNT_RECEPT_DETAIL.FN_DOC_TYPE=FNT_RECEPT_HEAD.FN_DOC_TYPE '+
       '    AND FNT_RECEPT_DETAIL.FN_DOC_NO=FNT_RECEPT_HEAD.FN_DOC_NO '+
       '    AND FNT_RECEPT_HEAD.FN_PAY_STS<>''CANCEL'') '+
       'WHERE FNT_RECEPT_HEAD.PB_CMP_CD=icompany '+
       '    AND FNT_RECEPT_HEAD.OP_VT_DATE=iop_vt_date '+
       '    AND FNT_RECEPT_HEAD.OP_VT_NO=iop_vt_no '+
       //'    AND FNT_RECEPT_HEAD.OP_ASGN_DATE=iop_asgn_date '+
       asgn_no_grp+
       //'    AND FNT_RECEPT_HEAD.OP_ASGN_NO=iop_asgn_no '+
       '    AND FNT_RECEPT_HEAD.OP_HN=iop_hn ';
  }
  cds_paids.CommandText := s;
  cds_paids.Data := cds_paids.DataRequest(cds_paids.CommandText);

  FPUMode := GetRoundMode;
  //SetRoundMode(rmNearest);
  cds_paids.Filtered := true;
  try
    cds_fnsumkeep.DisableControls;
    while not cds_fnsumkeep.Eof do
    begin
      cds_paids.Filter := 'fn_cd='+QtdStr(cds_fnsumkeep.FieldByName('fn_cd'), '');
      if not cds_paids.IsEmpty then
      begin
        cds_fnsumkeep.Edit;
        if F_VAT_ENABLE then
        begin
          cds_fnsumkeep.FieldByName('total_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('total_pay').AsCurrency-cds_paids.FieldByName('total_pay').AsCurrency);
        end
        else
        begin
          cds_fnsumkeep.FieldByName('total_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('total_pay').AsCurrency-cds_paids.FieldByName('total_pay').AsCurrency);
        end;
        //cds_fnsumkeep.FieldByName('FN_GFM_AMT').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('FN_GFM_AMT').AsCurrency-cds_paids.FieldByName('FN_GFM_AMT').AsCurrency);
        cds_fnsumkeep.Post;
      end
      else
      begin
        if not F_VAT_ENABLE then
        begin
          cds_fnsumkeep.Edit;
          cds_fnsumkeep.FieldByName('total_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('total_pay').AsCurrency);
          cds_fnsumkeep.Post;
        end
        else
        begin
          cds_fnsumkeep.Edit;
          cds_fnsumkeep.FieldByName('total_pay').AsCurrency := RoundUser(cds_fnsumkeep.FieldByName('total_pay').AsCurrency);
          cds_fnsumkeep.Post;
        end;
      end;
      cds_fnsumkeep.Next;
    end;
  finally
    cds_fnsumkeep.EnableControls;
    //SetRoundMode(FPUMode);
  end;
  cds_paids.Filtered := false;
  cds_fnsumkeep.Filter := 'total_pay<>0';
  cds_fnsumkeep.Filtered := true;
  cds_paids.Close;
end;


procedure GroupSumIPD(var cds_search, cds_fnsumkeep, cds_paids: TClientDataSet; AN: string);
var
  S: string;
begin
  S := 'select a.ip_an, a.op_hn, rtrim(ltrim(a.fn_cd)) as fn_cd, b.fn_desthi, '+
       'sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) as total_pay, '+
       '0.00 as fn_disc_total, 0.00 as fn_servchr_total '+
       'from fnt_ip_keep a '+
       'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
       'where a.ip_an='''+AN+''' and pb_cmp_cd='''+user.pb_cmp_cd+
       ''' group by a.ip_an, a.op_hn, b.fn_desthi, a.fn_cd order by a.fn_cd ';
  cds_fnsumkeep.Filtered := false;
  cds_fnsumkeep.CommandText := S;
  cds_fnsumkeep.Open;

  S:= 'select ip_an, op_hn, rtrim(ltrim(fn_cd)) as fn_cd, '+
      'sum(fn_pay+fn_disc_amt) as fn_paid '+
      'from fnt_recept_detail_ipd '+
      'where fn_sts<>''CANCEL'' and ip_an='''+AN+
      ''' and pb_cmp_cd='''+user.pb_cmp_cd+''' group by ip_an, op_hn, fn_cd';    

  cds_paids.CommandText := s;
  cds_paids.Data := cds_paids.DataRequest(cds_paids.CommandText);

  try
    cds_paids.Filtered := true;
    cds_fnsumkeep.First;
    cds_fnsumkeep.DisableControls;
    while not cds_fnsumkeep.Eof do
    begin
      cds_paids.Filter := 'fn_cd='+QtdStr(cds_fnsumkeep.FieldByName('fn_cd'), '');
      if not cds_paids.IsEmpty then
      begin
        cds_fnsumkeep.Edit;
        cds_fnsumkeep.FieldByName('total_pay').AsCurrency := (cds_fnsumkeep.FieldByName('total_pay').AsCurrency-cds_paids.FieldByName('fn_paid').AsCurrency);
        cds_fnsumkeep.Post;
      end
      else
      begin
        cds_fnsumkeep.Edit;
        cds_fnsumkeep.FieldByName('total_pay').AsCurrency := (cds_fnsumkeep.FieldByName('total_pay').AsCurrency);
        cds_fnsumkeep.Post;
      end;
      cds_fnsumkeep.Next;
    end;
  finally
    cds_paids.Filtered := false;
    cds_fnsumkeep.Filter := 'total_pay<>0';
    cds_fnsumkeep.Filtered := true;
    cds_fnsumkeep.EnableControls;
    cds_paids.Close;
  end;
end;

procedure GetBalanced(cds_finkeep: TClientDataSet; asgn_no_grp: string; hn: string; vt_no: integer; vt_date:TDateTime);
var
  KeepSQL: string;
begin
  KeepSQL := 'select * from fin_balanced_m1 where pb_cmp_cd='''+user.pb_cmp_cd+''' and op_hn='+QtdStr(hn, ' and op_vt_no=')+
             QtdStr(vt_no, ' and op_vt_date=')+QtdBDMY_WO_TIME(vt_date, ' and fn_balanced<>0 ')+asgn_no_grp+
             ' order by op_vt_no, op_asgn_no, fn_cd';

  //cds_finkeep.AfterScroll := nil;
  cds_finkeep.Close;
  cds_finkeep.CommandText := KeepSQL;
  //cds_finkeep.Data := cds_finkeep.DataRequest(cds_finkeep.CommandText);
  cds_finkeep.Open;
  //cds_finkeep.First;
  //cds_finkeep.DisableControls;
  {try
    while not cds_finkeep.Eof do
    begin
      if cds_finkeep.FieldByName('cal_fn_disc_total').AsCurrency=0 then
      begin
        cds_finkeep.Delete;
      end
      else
      begin
        cds_finkeep.Next;
      end;
    end;
  finally
    cds_finkeep.EnableControls;
  end;}
end;

procedure GetBalanced(cds_finkeep: TClientDataSet; AN, PB_CMP_CD: string); overload;
var
  KeepSQL: string;
begin
  KeepSQL := 'select * from fin_ip_balanced_m where ip_an='''+
    AN+''' and pb_cmp_cd='''+PB_CMP_CD+''' order by fn_cd';
  cds_finkeep.Close;
  cds_finkeep.CommandText := KeepSQL;
  //cds_finkeep.Data := cds_finkeep.DataRequest(cds_finkeep.CommandText);
  cds_finkeep.Open;
  //cds_finkeep.First;
end;

function ConvertText(Str: string; A:array of const; B: array of const): string;
var
  i: integer;
  F: TStringList;
begin
  {F := TStringList.Create;
  for i:=0 to HI(A) do
  begin
    FormatCurr Str
    A[i] :=
  end;     }
end;

{function CheckKey(cds_check: TClientDataSet; TableName: string; KeyValue: string; ): boolean;
begin
  cds_check.CommandText := 'select '+KeyValue+' from '+TableName+where
end;}

function userFullname(cds_check: TClientDataSet; pb_cmp_cd, pb_user: string): string;
var
  s: string;
begin
  result := '';
   s := 'SELECT (C.PB_PFX_DES||'' ''||C.EM_NAME||'' ''||C.EM_SNAME) as USER_DES '
     +'FROM SCM_USER A '
     +'INNER JOIN SCM_USER_DETAIL B ON (A.PB_USER=B.PB_USER) '
     +'INNER JOIN EMM_EMPLOYEE C ON (C.EM_CMP_CD=B.EM_CMP_CD and C.EM_CD=B.EM_CD) '
     +'WHERE b.PB_CMP_CD = '''+pb_cmp_cd+''' '
     +'AND a.PB_USER = '''+pb_user+''' ';
  cds_check.Close;
  cds_check.CommandText := s;
  cds_check.Open;

  if not cds_check.IsEmpty then
    result := cds_check.FieldByName('USER_DES').AsString;
end;

procedure reg_sent_sso_alert(page, pb_cmp_cd, ptname, ghn, username, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, op_pay_cd, comment, url: string);
var
  IdHTTP1: TIdHTTP;
  SSLHandler: TIdSSLIOHandlerSocketOpenSSL;
  RequestBody: TStringStream;
  Response: string;
  CustomHeaderValueString: string;
  CustomHeaderValueBytes: TBytes;
  sAlert: string;
begin
  sAlert := 'Title: '+'ตรวจสอบสิทธิ์ไม่ได้'+sLineBreak
    +'สถานะ: ส่งตัวแล้ว '+sLineBreak
    +'บริษัท: '+pb_cmp_cd+sLineBreak
    +'ghn: '+ghn+sLineBreak
    +'ชื่อผู้ป่วย: '+ptname+sLineBreak
    +'จนท: '+username+sLineBreak
    +'วันที่: '+op_vt_date+sLineBreak
    +'Vn: '+op_vt_no+sLineBreak
    +'วันที่ใบยา: '+op_asgn_date+sLineBreak
    +'เลขที่ใบยา: ' +op_asgn_no+sLineBreak
    +'สิทธิ์: '+op_pay_cd+sLineBreak
    +'เหตุผล: '+comment+sLineBreak
    +'ส่งจากหน้า : '+page+sLineBreak
    +'วันเวลาที่ส่ง: '+formatdatetime('dd mmmm yyyy hh:mm:ss',dm_master.GetDateTime);

  IdHTTP1 := TIdHTTP.Create;
//  SSLHandler := TIdSSLIOHandlerSocketOpenSSL.Create(IdHTTP1);
  RequestBody := TStringStream.Create(sAlert, TEncoding.UTF8);

  try
    IdHTTP1.Request.ContentType := 'text/plain';
    IdHTTP1.Request.Accept := '*/*';
    IdHTTP1.Request.Charset := 'utf-8';
    IdHTTP1.Request.CustomHeaders.Values['Priority'] := 'urgent';
    IdHTTP1.Request.CustomHeaders.Values['Tags'] := 'warning';
    Response := IdHTTP1.Post('http://ntfy.sh/reg_sent_sso_alert', RequestBody);
  finally
    RequestBody.Free;
    IdHTTP1.Free;
  end;
end;

function GetLogin(const url, ghn, password: string): string;
var
  IdHTTP: TIdHTTP;
  Params: TStringList;
begin
  IdHTTP := TIdHTTP.Create(nil);
  Params := TStringList.Create;
  try
    Params.Delimiter := '&';  // Add this line to change the delimiter
    Params.Add('ghn=' + ghn);
    Params.Add('password=' + password);

    try
      Result := IdHTTP.Get(url + Params.DelimitedText);
    except
      on E: Exception do
      begin
        Result := 'Error: Generate Qrcode ไม่ได้กรุณาลองใหม่' + E.Message;
      end;
    end;

  finally
    Params.Free;
    IdHTTP.Free;
  end;
end;

procedure ParseJson(const AJsonStr: string);
var
  JsonObject: ISuperObject;
  JsonDataArray: TSuperArray;
  I: Integer;
begin

  JsonObject := SO(AJsonStr);

  if Assigned(JsonObject) then
  begin
    LoginResultJson.Result_code := JsonObject.S['RESULT_CODE'];
    JsonDataArray := JsonObject.A['RESULT_DATA'];
    for I := 0 to JsonDataArray.Length - 1 do
    begin
      LoginResultJson.Login_key := JsonDataArray.O[I].S['LOGIN_KEY'];
//      Memo1.Lines.Add('Login key: ' + JsonDataArray.O[I].S['LOGIN_KEY']);
//      Memo1.Lines.Add('PB Consent Date: ' + JsonDataArray.O[I].S['PB_CONSENT_DATE']);
//      Memo1.Lines.Add('App Version: ' + JsonDataArray.O[I].S['APP_VERSION']);
    end;
  end;
end;

function PostNotification(const AURL, AKey, AValue: string): string;
var
  IdHTTP: TIdHTTP;
  FormData: TIdMultiPartFormDataStream;
begin
  IdHTTP := TIdHTTP.Create(nil);
  FormData := TIdMultiPartFormDataStream.Create;
  try
    FormData.AddFormField(AKey, AValue);
    try
      Result := IdHTTP.Post(AURL, FormData);
    except
      on E: Exception do
      begin
        Result := 'Error: Generate Qrcode ไม่ได้กรุณาลองใหม่' + E.Message;
      end;
    end;
  finally
    FormData.Free;
    IdHTTP.Free;
  end;
end;

function GetFinanceData(const URL: string; const token: string): string;
var
  Response: TStrings;
  NetClient: TclHttp;
  NetClientRequest: TclHttpRequest;
begin
  Response := TStringList.Create;
  NetClient := TclHttp.Create(nil);
  NetClientRequest := TclHttpRequest.Create(nil);
  try
//    NetClientRequest.BuildGetRequest;
    NetClientRequest.Header.Authorization := 'Bearer ' + token;
    NetClientRequest.Header.Charset := 'UTF-8';

    NetClient.Get(URL, NetClientRequest, Response);

    // Return the response text
    Result := Response.Text;
  finally
    Response.Free;
    NetClient.Free;
    NetClientRequest.Free;
  end;
end;

function BuildURL_GetFinanceRef(const BaseURL: string; const FinanceData: TFinanceData): string;
begin
  Result := Format('%s?CompanyCode=%s&HospitalNumber=%s&VisitDate=%s&VisitNumber=%s&AssignDate=%s&AssignNumber=%s&FinancePay=%s&UserCreate=%s', [
    BaseURL,
    FinanceData.CompanyCode,
    FinanceData.HospitalNumber,
    FinanceData.VisitDate,
    FinanceData.VisitNumber,
    FinanceData.AssignDate,
    FinanceData.AssignNumber,
    FinanceData.FinancePay,
    FinanceData.UserCreate]);
end;

function ParseJsonFinanceLogin(const AJsonStr: string): string;
var
  JsonObject: ISuperObject;
  JsonDataArray: TSuperArray;
  I: Integer;
begin
  Result := '';

  JsonObject := SO(AJsonStr);

  if Assigned(JsonObject) then
    Result := JsonObject.S['Token'];
end;

procedure ParseFinanceRef(const AJsonStr: string);
var
  JSONObj, ResultDataObject: ISuperObject;
begin
  JSONObj := SO(AJsonStr); // Parse the JSON data

  if Assigned(JSONObj) then
  begin
    // Access the properties directly
    if IntToStr(JSONObj.I['ResultCode']) = '0' then

    // Access the nested ResultData object
    ResultDataObject := JSONObj.O['ResultData'];

    if Assigned(ResultDataObject) then
    begin
      // Extract values from ResultData
      FinanceRef.FinanceReferent := ResultDataObject.S['FinanceReferent'];
      FinanceRef.FinancePay      := FloatToStr(ResultDataObject.D['FinancePay']);
      // ... extract other values as needed
    end;
  end;
end;

function ParseResultPostsendNotificationMessage(const AJsonStr: string): string;
var
  JsonObject: ISuperObject;
  JsonDataArray: TSuperArray;
  I: Integer;
begin

  JsonObject := SO(AJsonStr);

  if Assigned(JsonObject) then
    result := JsonObject.S['RESULT_CODE'];
end;

function GetFinanceLogin(const URL, JSONData: string): string;
var
  NetClient: TclHttp;
  NetClientRequest: TclHttpRequest;
  Response: TStrings;
begin
  NetClient := TclHttp.Create(nil);
  NetClientRequest := TclHttpRequest.Create(nil);
  Response := TStringList.Create;

  try
    // Prepare the request
    NetClientRequest.BuildJSONRequest(JSONData);
    NetClientRequest.Header.ContentType := 'application/json';
    NetClientRequest.Header.Charset := 'utf-8';

    // Send the request
    NetClient.Post(URL, NetClientRequest, Response);

    // Return the server's response
    Result := Response.Text;
  finally
    NetClient.Free;
    NetClientRequest.Free;
    Response.Free;
  end;
end;






//initialization
  //GetLocaleFormatSettings(LOCALE_SYSTEM_DEFAULT, T);
  //T.ShortDateFormat := 'yyyy/mm/dd';

{ TFN_Assign }

constructor TFN_Assign.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  asgns_no := TStringList.Create;
  asgns_date := TStringList.Create;
  asgns_rigth := TStringList.Create;
  asgns_date_sql := TStringList.Create;
end;

destructor TFN_Assign.Destroy;
begin
  asgns_no.Free;
  asgns_date.Free;
  asgns_rigth.Free;
  asgns_date_sql.free;
  inherited;
end;

initialization
  ListRigth := TStringList.Create;
  FStrList := TStringList.Create;
Finalization
  ListRigth.free;
  FStrList.FRee;

end.
