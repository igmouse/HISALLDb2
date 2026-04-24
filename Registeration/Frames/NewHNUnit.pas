unit NewHNUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, Menus, cxLookAndFeelPainters, cxCheckBox, StdCtrls,
  cxButtons, cxTextEdit, ExtCtrls, cxCurrencyEdit, cxMemo, cxDBEdit,
  cxButtonEdit, cxDropDownEdit, cxMaskEdit, cxCalendar, cxContainer,
  cxEdit, cxPC, cxControls, HisComboBox, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, ActnList, CommonKHS, DB, DBClient, DateUtils, Grids,
  DBGrids, Mask, AppEvnts, siComp, CommonDll, CommonRegUnit, jpeg, ppCtrls,
  ppBands, myChkBox, ppStrtch, ppMemo, ppPrnabl, ppClass, ppCache,
  ppParameter, ppComm, ppRelatv, ppProd, ppReport, RegRepertUnit,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsForm, Buttons, cxRadioGroup,
  cxImage, EnScan, EnDiGrph, EnJpgGr, DSUtils, DirectShow9,
  ExtDlgs, ImageService, SmoothJPG, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxPCdxBarPopupMenu, ComCtrls, dxCore, cxDateUtils,
  PersonalUnit, MD_PCSC, cxLabel, InvokeRegistry, Rio, SOAPHTTPClient, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid;//, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  //dxSkinOffice2010Silver;

{$INCLUDE ..\..\DEF.PAS}

type
  TNewHNFrame = class(TFrame)
    p_newpatient: TScrollBox;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label63: TLabel;
    b_hn_hurry: TcxButton;
    b_hn_add: TcxButton;
    b_hn_edit: TcxButton;
    b_hn_save: TcxButton;
    b_printopd: TcxButton;
    b_hn_cancel: TcxButton;
    cxButton48: TcxButton;
    cxButton64: TcxButton;
    b_no_hn: TcxButton;
    cb_tranfer: TcxCheckBox;
    Bevel11: TBevel;
    Bevel8: TBevel;
    Bevel9: TBevel;
    Label3: TLabel;
    Label4: TLabel;
    s: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label53: TLabel;
    Label122: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label34: TLabel;
    Label38: TLabel;
    Label9: TLabel;
    l_ages: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Bevel4: TBevel;
    Bevel5: TBevel;
    Bevel2: TBevel;
    Bevel3: TBevel;
    Label10: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label25: TLabel;
    Label51: TLabel;
    Label69: TLabel;
    Label94: TLabel;
    Label96: TLabel;
    Label130: TLabel;
    Label131: TLabel;
    Label26: TLabel;
    Label8: TLabel;
    Label27: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label7: TLabel;
    Label72: TLabel;
    Label5: TLabel;
    Label40: TLabel;
    Label65: TLabel;
    Label41: TLabel;
    Label128: TLabel;
    Bevel12: TBevel;
    Bevel10: TBevel;
    Label50: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    Bevel6: TBevel;
    Bevel7: TBevel;
    Label42: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label64: TLabel;
    Label66: TLabel;
    Bevel13: TBevel;
    Bevel14: TBevel;
    Label6: TLabel;
    Label46: TLabel;
    Label76: TLabel;
    cb_bld_grp: TcxComboBox;
    cb_bld_rh: TcxComboBox;
    cb_sex: TcxComboBox;
    eb_mry_sts: TcxComboBox;
    cb_select_ages: TcxComboBox;
    e_ages: TcxCurrencyEdit;
    e_pfx: THisButtonEdit;
    e_card_dep_cd: THisButtonEdit;
    e_dep_cd: THisButtonEdit;
    e_ar_cd: THisButtonEdit;
    e_natl_cd: THisButtonEdit;
    e_occp_cd: THisButtonEdit;
    e_ctry_cd: THisButtonEdit;
    e_ampr_cd: THisButtonEdit;
    e_dist_cd: THisButtonEdit;
    e_prov_cd: THisButtonEdit;
    e_reli_cd: THisButtonEdit;
    e_right_cd: THisButtonEdit;
    e_opinion_right_cd: THisButtonEdit;
    e_new_right_cd: THisButtonEdit;
    be_street: THisButtonEdit;
    e_race_cd: THisButtonEdit;
    e_hospital: TcxTextEdit;
    e_name: TcxTextEdit;
    e_sname: TcxTextEdit;
    e_ref_name: TcxTextEdit;
    e_ref_addr1: TcxTextEdit;
    e_ref_addr2: TcxTextEdit;
    e_ref_tel: TcxTextEdit;
    e_dep: TcxTextEdit;
    e_dep1: TcxTextEdit;
    e_ar: TcxTextEdit;
    e_name_eng: TcxTextEdit;
    e_sname_eng: TcxTextEdit;
    e_alias_name: TcxTextEdit;
    e_nick_name: TcxTextEdit;
    e_father_name: TcxTextEdit;
    e_mother_name: TcxTextEdit;
    e_post_cd: TcxTextEdit;
    e_tel: TcxTextEdit;
    e_drug_reaction: TcxTextEdit;
    e_food_reaction: TcxTextEdit;
    e_email: TcxTextEdit;
    e_right: TcxTextEdit;
    e_opinion_right: TcxTextEdit;
    e_new_right: TcxTextEdit;
    e_id_home: TcxTextEdit;
    e_sounddex: TcxTextEdit;
    e_post_cd1: TcxTextEdit;
    e_tel1: TcxTextEdit;
    e_id_home1: TcxTextEdit;
    e_hn: TcxTextEdit;
    e_local_hn: TcxTextEdit;
    ActionList1: TActionList;
    at_new_urgent_hn: TAction;
    at_new_hn: TAction;
    at_non_hn: TAction;
    at_cancel_hn: TAction;
    at_edit_hn: TAction;
    at_save_hn: TAction;
    em_ssn_no: TcxMaskEdit;
    em_car_licence_no: TcxMaskEdit;
    em_other1: TcxMaskEdit;
    em_id30_no: TcxMaskEdit;
    em_passport_no: TcxMaskEdit;
    em_other2: TcxMaskEdit;
    e_reli: TcxTextEdit;
    e_natl: TcxTextEdit;
    e_occp: TcxTextEdit;
    e_race: TcxTextEdit;
    e_ctry: TcxTextEdit;
    e_prov: TcxTextEdit;
    e_ampr: TcxTextEdit;
    e_dist: TcxTextEdit;
    e_ctry_cd1: THisButtonEdit;
    e_ctry1: TcxTextEdit;
    e_prov_cd1: THisButtonEdit;
    e_prov1: TcxTextEdit;
    e_ampr_cd1: THisButtonEdit;
    e_ampr1: TcxTextEdit;
    e_dist1: TcxTextEdit;
    e_dist_cd1: THisButtonEdit;
    be_street_des1: THisButtonEdit;
    cds_datachange: TClientDataSet;
    e_birth: TcxDateEdit;
    e_op_card_date: TcxDateEdit;
    mm_addr: TcxMemo;
    mm_addr1: TcxMemo;
    mm_ages: TcxMemo;
    Label11: TLabel;
    siLang1: TsiLang;
    ac_disable: TAction;
    ac_init: TAction;
    cds_check: TClientDataSet;
    cb_preview: TcxCheckBox;
    Label31: TLabel;
    b_def: TcxButton;
    at_def: TAction;
    cb_disease: TcxComboBox;
    Label32: TLabel;
    CheckBox1: TCheckBox;
    Qcount: TClientDataSet;
    HNTemp: TEdit;
    l_furture_hn: TLabel;
    e_sex: TcxTextEdit;
    b_paste: TcxButton;
    at_paste: TAction;
    Button1: TButton;
    em_id_no: TcxMaskEdit;
    me_date: TcxMaskEdit;
    sb_eng: TSpeedButton;
    cimg_id_image: TcxImage;
    cimg_card_image: TcxImage;
    b_id_savepicture: TcxButton;
    b_capture: TcxButton;
    b_cap_savepicture: TcxButton;
    b_scan_pic: TcxButton;
    b_scan_id: TcxButton;
    b_scan_setup: TcxButton;
    cimg_card_back_image: TcxImage;
    rb_front: TcxRadioButton;
    rb_back: TcxRadioButton;
    opd_dialog: TOpenPictureDialog;
    sbSmartCard: TSpeedButton;
    sb_picture_form_sc: TSpeedButton;
    rb_thai: TcxRadioButton;
    rb_FOREIGN: TcxRadioButton;
    l_appointment: TcxLabel;
    HTTPRIO1: THTTPRIO;
    Label33: TLabel;
    e_cmp_cd: THisButtonEdit;
    e_cmp: TcxTextEdit;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    Label39: TLabel;
    cds_insure99: TClientDataSet;
    ds_insure99: TDataSource;
    Label43: TLabel;
    e_checkup_id: TcxTextEdit;
    procedure e_ctry_cdExit(Sender: TObject);
    procedure e_prov_cdExit(Sender: TObject);
    procedure e_ampr_cdExit(Sender: TObject);
    procedure e_nameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure at_new_hnExecute(Sender: TObject);
    procedure at_new_urgent_hnExecute(Sender: TObject);
    procedure at_non_hnExecute(Sender: TObject);
    procedure at_cancel_hnExecute(Sender: TObject);
    procedure at_edit_hnExecute(Sender: TObject);
    procedure at_save_hnExecute(Sender: TObject);
    procedure cb_select_agesExit(Sender: TObject);
    procedure e_ctry_cd1Exit(Sender: TObject);
    procedure e_prov_cd1Exit(Sender: TObject);
    procedure e_ampr_cd1Exit(Sender: TObject);
    procedure e_birthExit(Sender: TObject);
    procedure e_agesExit(Sender: TObject);
    procedure e_snameExit(Sender: TObject);
    procedure ApplicationEvents1Message(var Msg: tagMSG;
      var Handled: Boolean);
    procedure ApplicationEvents1Activate(Sender: TObject);
    procedure ApplicationEvents1Deactivate(Sender: TObject);
    procedure ac_disableExecute(Sender: TObject);
    procedure ac_initExecute(Sender: TObject);
    procedure b_printopdClick(Sender: TObject);
    procedure cxButton48Click(Sender: TObject);
    procedure at_defExecute(Sender: TObject);
    procedure e_nameEnter(Sender: TObject);
    procedure at_pasteExecute(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure em_id_noExit(Sender: TObject);
    procedure me_dateExit(Sender: TObject);
    procedure e_birthPropertiesChange(Sender: TObject);
    procedure sb_engClick(Sender: TObject);
    procedure b_captureClick(Sender: TObject);
    procedure b_scan_idClick(Sender: TObject);
    procedure b_cap_savepictureClick(Sender: TObject);
    procedure b_scan_setupClick(Sender: TObject);
    procedure b_id_savepictureClick(Sender: TObject);
    procedure cimg_id_imageClick(Sender: TObject);
    procedure sbSmartCardClick(Sender: TObject);
    procedure sb_picture_form_scClick(Sender: TObject);
    procedure e_cmp_cdExit(Sender: TObject);
    procedure cxGrid1DBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure rb_thaiClick(Sender: TObject);
    procedure rb_FOREIGNClick(Sender: TObject);
    procedure e_telKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    FOwner: TComponent;
    FForm: TForm;
    FRegClient: TRegClient;
    FActived: boolean;
    FShowingForm: boolean;
    FFaceStatus: TPictureStatus;
    FImageFlag_card_back: boolean;
    FImageFlag: boolean;
    FImageFlag_card: boolean;
    FIDFrontStatus: TPictureStatus;
    FIDBCackStatus: TPictureStatus;
    FGobalHN: string;
    FLocalHN: string;
    FAppointmentStatus: boolean;
    procedure DoAdd(Optional: TRegClient); //virtual;
    procedure DoCancel; //virtual;
    procedure DoSave; //virtual;
    procedure DoEdit; //virtual;
    procedure DoTranfer; //virtual;
    function GenerateHN: string;
    function HNADDSave(HN: string; user_name: string): string;
    function NOHNSave: string;
    function HNEDITSave: Boolean;
    //function SaveLocal(HN: string; LHN: string=''): boolean;
    function SaveLocal(HN: string; var LHN: string): boolean;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Loaded; override;
    procedure SetShowingForm(const Value: boolean);
    function CheckSumID(ID: string): boolean;
    procedure SetFaceStatus(const Value: TPictureStatus);
    procedure SetImageFlag(const Value: boolean);
    procedure SetImageFlag_card(const Value: boolean);
    procedure SetImageFlag_card_back(const Value: boolean);
    procedure FTPShowPicture;
    procedure SetIDBackStatus(const Value: TPictureStatus);
    procedure SetIDFrontStatus(const Value: TPictureStatus);
    procedure OnAcquire( const DibHandle    : THandle;
                               const XDpi         : Word;
                               const YDpi         : Word;
                               const CallBackData : LongInt );
    procedure SetHN(const Value: string);
    procedure SetLocalHN(const Value: string);
    procedure SetGobalHN(const Value: string);
    procedure SaveImage(HNGlogel: string);
    procedure GetImage;
    procedure SetAppointmentStatus(const Value: boolean);
    procedure call_insur_code(ar_code: string);
  public
    { Public declarations }
//    Thai_sts: string;
    FUserLast: string;
    HOSPITAL_CD, HOSPITAL_DES: string;
    user_now: string;
    TRANFER: TTRANFER;
    procedure FurtureHN;
    procedure GetData(LHN: string);
    //procedure GetPicture()
    procedure GetDataA(LHN: string);
    procedure DataQuary(Edit: TcxTextEdit; FieldValue: string);
    procedure NewHN;
    procedure ClearTextAll;
    procedure DisableTextControls;
    procedure EnableTextControls;
    function CheckHNSave: boolean;
    property ShowingForm: boolean read FShowingForm write SetShowingForm;
    property FaceStatus: TPictureStatus read FFaceStatus write SetFaceStatus;
    property ImageFlag: boolean read FImageFlag write SetImageFlag default false;
    property ImageFlag_card: boolean read FImageFlag_card write SetImageFlag_card default false;
    property ImageFlag_card_back: boolean read FImageFlag_card_back write SetImageFlag_card_back default false;
    property IDBackStatus: TPictureStatus read FIDBCackStatus write SetIDBackStatus;
    property IDFrontStatus: TPictureStatus read FIDFrontStatus write SetIDFrontStatus;
    property GobalHN: string read FGobalHN write SetGobalHN;
    property LocalHN: string read FLocalHN write SetLocalHN;
    property AppointmentStatus: boolean read FAppointmentStatus write SetAppointmentStatus;
  end;

function Soundex(Name, Surname: String): string;  

implementation

uses dmMasterUnit, dmRegUnit, OldPTReferUnit, SearchRegDailyUnit, RegDailyUnit,
  dmPrintUnit, MainUnit, SetHNUnit, PasswordUnit, CopyPasteUnit, Math, DMFinOPDUnit,
  CaptureUnit, frmShowImageUnit,
  //ตรวจสอบสิทธิจาก สปสช.
  frmAuthenticateUnit, UCWSTokenP11,
  //ตรวจสอลสิทธิจาก ปกส.
  CheckSSOUnit;

{$R *.dfm}

procedure TNewHNFrame.call_insur_code(ar_code: string);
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

function Soundex(Name, Surname: String): string;
var
  Str1,S: String;
  Str: String;
  FX: Boolean;
  V, i : integer;
  C: char;
begin
  Result := '00000000';
  name := LowerCase(Trim(name));
  Surname := LowerCase(Trim(Surname));
  if (name='') or (Surname='') then
    Exit;
  S := '';

  for i := 1 to 3 do
    S := S + Surname[i];
  if S = 'แซ่' then
  begin
    S := '';
    for i := 4 to Length(Surname) do
      S := S + Surname[i];
    Surname := S;
  end;

  V := 0;
  i := 1;
  Str := '';
  FX := false;

  Surname := LowerCase(Surname);
  for i:= 1 to Length(Surname) do
  begin
    if Surname[i] in ['ก','ข','ค','ฆ','ง','จ','ม','ว','ส','ษ','ศ','ฉ','ช','ซ','ห','อ','ฮ','ฌ','ญ','ย','น','ณ','ล','ฬ','ร','ฤ','ด',
       'ต','ฎ','ฏ','ฐ','ฑ','ฒ','ถ','ท','ธ','บ','ป','ผ','ฝ','พ','ฟ','ภ',
       'a', 'p', 'g', 'r', 'y', 'b', 's', 'h', 'q', 'z', 'd', 't', 'i', 'u', 'k', 'c', 'j', 'v', 'l', 'e', 'n', 'w', 'm', 'f', 'o', 'x'] then
    begin
      if not FX then
      begin
        FX := True;
        C := Surname[i];
      end
      else
        Str := Str+Surname[i];
    end;
  end;

  Str1 := '';
  FX := false;
  for i:= 1 to Length(name) do
  begin
    if name[i] in ['ก','ข','ค','ฆ','ง','จ','ม','ว','ส','ษ','ศ','ฉ','ช','ซ','ห','อ','ฮ','ฌ','ญ','ย','น','ณ','ล','ฬ','ร','ฤ','ด','ต','ฎ','ฏ','ฐ','ฑ','ฒ','ถ','ท','ธ','บ','ป','ผ','ฝ','พ','ฟ','ภ',
      'a', 'p', 'g', 'r', 'y', 'b', 's', 'h', 'q', 'z', 'd', 't', 'i', 'u', 'k', 'c', 'j', 'v', 'l', 'e', 'n', 'w', 'm', 'f', 'o', 'x'] then
    begin
      Str1 := Str1+name[i];
    end;
  end;
  //Str1 := LowerCase(Str1);
  //Str := LowerCase(Str);
  Result := C;
  for i := 1 to 3 do
    if Length(Str)<3 then
      Str := Str+'0';

  for i := 1 to 3 do
  begin
    case Str[i] of
      'ก','ข','ค','ฆ','ง','จ','a', 'p', 'g', 'r', 'y': Result := Result+'1';
      'ม','ว','ศ','ษ','ส','b', 's', 'h', 'q', 'z': Result := Result+'2';
      'ฉ','ช','ซ','ห','อ','ฮ','ฌ', 'd', 't', 'i', 'u': Result := Result+'3';
      'ญ','ย','น','ณ','ล','ฬ','ร','ฤ', 'k', 'c', 'j', 'v': Result := Result+'4';
      'ด','ต','ฎ','ฏ','ฐ','ฑ','ฒ','ถ','ท','ธ','l', 'e', 'n', 'w': Result := Result+'5';
      'บ','ป','ผ','ฝ','พ','ฟ','ภ','m', 'f', 'o', 'x': Result := Result+'6';
      '0': Result:=Result+'0';
    end;
  end;

  //Str1 := LowerCase(Str1);
  for i := 1 to 4 do
    if Length(Str1)<4 then
      Str1 := Str1+'0';

  for i := 1 to 4 do
  begin
    case Str1[i] of
      'ก','ข','ค','ฆ','ง','จ','a', 'p', 'g', 'r', 'y': Result := Result+'1';
      'ม','ว','ศ','ษ','ส', 's', 'h', 'q', 'z': Result := Result+'2';
      'ฉ','ช','ซ','ห','อ','ฮ','ฌ', 'd', 't', 'i', 'u': Result := Result+'3';
      'ญ','ย','น','ณ','ล','ฬ','ร','ฤ','k', 'c', 'j', 'v': Result := Result+'4';
      'ด','ต','ฎ','ฏ','ฐ','ฑ','ฒ','ถ','ท','ธ','l', 'e', 'n', 'w': Result := Result+'5';
      'บ','ป','ผ','ฝ','พ','ฟ','ภ','m', 'f', 'o', 'x': Result := Result+'6';
      '0': Result:=Result+'0';
    end;
  end;

  S := Result;
  Result := '';
  if Length(S)>=3 then
  begin
    for i :=1 to 4 do
    begin
      result := result+S[i];
    end;
    result := result+'-';
    if Length(S)>=6 then
    begin
      for i :=5 to 6 do
      begin
        result := result+S[i];
      end;
      result := result+'-';
      if Length(S)>=7 then
      begin
        for i :=7 to 8 do
        begin
          result := result+S[i];
        end;
      end;
    end;
  end;
  result := UpperCase(result);
end;

procedure TNewHNFrame.e_ctry_cdExit(Sender: TObject);
begin
  if trim(e_ctry_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    try
    e_prov_cd.HISProperties.CommandDef := 'pb_ctry_cd='+QuotedStr(e_ctry_cd.HISProperties.PrimaryKeyValue);
    e_prov_cd.Text := '';
    e_ampr_cd.Text := '';
    e_dist_cd.Text := '';
    e_prov.Text := '';
    e_ampr.Text := '';
    e_dist.Text := '';
    except
    end;
    //e_ampr_cd.SearchDef := e_prov_cd.SearchDef;

    //e_dist_cd.SearchDef := e_ampr_cd.SearchDef;
  end;
end;

procedure TNewHNFrame.e_prov_cdExit(Sender: TObject);
begin
  if trim(e_prov_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    try
    e_ampr_cd.HISProperties.CommandDef := e_prov_cd.HISProperties.CommandDef+' and pb_prov_cd='+QuotedStr(e_prov_cd.HISProperties.PrimaryKeyValue);
    e_ampr_cd.Text := '';
    e_dist_cd.Text := '';
    e_ampr.Text := '';
    e_dist.Text := '';
    except
    end;
    //e_dist_cd.SearchDef := e_ampr_cd.SearchDef;
  end;
end;

procedure TNewHNFrame.e_ampr_cdExit(Sender: TObject);
begin
  if trim(e_ampr_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    try
    e_dist_cd.HISProperties.CommandDef := e_ampr_cd.HISProperties.CommandDef+' and pb_ampr_cd='+QuotedStr(e_ampr_cd.HISProperties.PrimaryKeyValue);
    e_dist_cd.Text := '';
    e_dist.Text := '';
    e_post_cd.Text := dm_master.cds_ampr.FieldByName('pb_post_cd').AsString;
    except
    end;
  end;
end;

procedure TNewHNFrame.ClearTextAll;
begin
  SetPanalTextDef(cxTabSheet1, 1);
  SetPanalTextDef(cxTabSheet1, 0);
  mm_addr.Clear;
  mm_addr1.Clear;
end;

procedure TNewHNFrame.Loaded;
begin
  FForm := TForm(FOwner);
  inherited Loaded;
end;

constructor TNewHNFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FOwner := AOwner;
  FRegClient := rgNone;
  FShowingForm := false;
end;

destructor TNewHNFrame.Destroy;
begin
  inherited;
end;

procedure TNewHNFrame.e_nameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(FForm.Handle, Key, Shift);
  if Sender is TcxComboBox then
  begin

  end;
end;

procedure TNewHNFrame.at_new_hnExecute(Sender: TObject);
begin
  //if not ShowingForm then
    //exit;
  at_def.Enabled := true;  
  FurtureHN;
  cb_tranfer.Checked := true;
  e_birth.Date := dm_master.GetDateTime;
  me_date.Text := e_birth.Text;
  DoAdd(rgHNADD);
end;

procedure TNewHNFrame.DoAdd(Optional: TRegClient);
begin
  //TRegClient=(rgNone, rgNOHN, rgHNHurry, rgHNADD, rgHNCANCEL, rgHNEDIT, rgHNSAVE);
  FRegClient := Optional;
  b_def.Enabled := true;
  e_hn.Text := '';
  e_local_hn.Text := '';
  at_new_urgent_hn.Enabled := false;
  at_new_hn.Enabled := false;
  at_non_hn.Enabled := false;
  at_edit_hn.Enabled := false;
  at_save_hn.Enabled := true;
  at_cancel_hn.Enabled := true;
  SetPanalTextDef(cxTabSheet1, 1);
  //e_op_card_date.Date := GetDateTimeFromServer(dm_master.socket_conn);
  e_op_card_date.Date := dm_master.GetDateTime;
  EnableTextControls;
  cb_select_ages.ItemIndex := 0;
  e_reli_cd.Text := DefaultHN.RELI;
  e_reli_cd.ExitControl;
  e_natl_cd.Text := DefaultHN.NATION;
  e_natl_cd.ExitControl;
  e_occp_cd.Text := DefaultHN.OCCP;
  e_occp_cd.ExitControl;
  e_race_cd.Text := DefaultHN.RACE;
  e_race_cd.ExitControl;
  be_street.Text := '.';
  e_birth.Enabled := true;
  me_date.Enabled := true;
  e_ages.Enabled := false;
  e_card_dep_cd.Text := user.pb_dep_cd;
  e_card_dep_cd.ExitControl;
  e_dep_cd.Text := user.pb_dep_cd;
  e_dep_cd.ExitControl;
  e_right_cd.Text := '1';
  e_right_cd.ExitControl;
  e_pfx.SetFocus;
  e_ctry_cd.Text := DefaultHN.ctry;
  e_ctry_cd.ExitControl;
  mm_ages.Text := '';
  call_insur_code(e_cmp_cd.Text);

end;

procedure TNewHNFrame.DoEdit;
begin
  FRegClient := rgHNEDIT;
  at_new_urgent_hn.Enabled := false;
  at_new_hn.Enabled := false;
  at_non_hn.Enabled := false;
  at_edit_hn.Enabled := false;
  at_save_hn.Enabled := true;
  at_cancel_hn.Enabled := true;
  call_insur_code(e_cmp_cd.Text);
  EnableTextControls;
  e_pfx.SetFocus;
end;

procedure TNewHNFrame.at_new_urgent_hnExecute(Sender: TObject);
begin
  //if not ShowingForm then
    //exit;
  FurtureHN;
  eb_mry_sts.ItemIndex := 0;
  cb_tranfer.Checked := true;
  DoAdd(rgHNHurry);
  e_name.Text := DefaultHN.NAME;
  e_sname.Text := DefaultHN.SNAME;
  cb_sex.ItemIndex := 0;
  e_pfx.Text := DefaultHN.PFX;
  e_reli_cd.Text := DefaultHN.RELI;
  e_reli_cd.ExitControl;
  eb_mry_sts.ItemIndex := 3;
  cb_bld_rh.ItemIndex := 2;
  cb_bld_grp.ItemIndex := 4;
  e_natl_cd.Text := DefaultHN.NATION;
  e_natl_cd.ExitControl;
  e_occp_cd.Text := DefaultHN.OCCP;
  e_occp_cd.ExitControl;
  e_race_cd.Text := DefaultHN.RACE;
  e_race_cd.ExitControl;
  e_birth.Date := now;
  me_date.text := e_birth.Text;
  e_dep_cd.Text := user.pb_dep_cd;//'352';
  e_dep_cd.ExitControl;
  mm_addr.Text := DefaultHN.Address;
  e_right_cd.Text := DefaultHN.rigth;
  e_right_cd.ExitControl;
  be_street.Text := DefaultHN.street;
  e_ctry_cd.Text := DefaultHN.ctry;
  e_ctry_cd.ExitControl;
  e_ctry_cdExit(nil);
  e_prov_cd.Text := DefaultHN.prov;
  e_prov_cd.ExitControl;
  e_prov_cdExit(nil);
  e_ampr_cd.Text := DefaultHN.ampr;
  e_ampr_cd.ExitControl;
  e_ampr_cdExit(nil);
  e_dist_cd.Text := DefaultHN.dist;
  e_dist_cd.ExitControl;
  e_card_dep_cd.Text := user.pb_dep_cd; //'352';
  e_card_dep_cd.ExitControl;
  e_pfx.SetFocus;
end;

procedure TNewHNFrame.at_non_hnExecute(Sender: TObject);
begin
  //if not ShowingForm then
  //  exit;
  cb_tranfer.Checked := true;
  DoAdd(rgNOHN);
end;

procedure TNewHNFrame.DoCancel;
begin
  FRegClient := rgNone;
  at_new_urgent_hn.Enabled := true;
  at_new_hn.Enabled := true;
  at_non_hn.Enabled := true;
  at_edit_hn.Enabled := true;
  at_save_hn.Enabled := false;
  at_cancel_hn.Enabled := false;
  at_def.Enabled := false;
  //SetPanalTextDef(cxTabSheet1, 1);

  DisableTextControls;
  call_insur_code(e_cmp_cd.Text);
end;

procedure TNewHNFrame.DoSave;
var
  HN: string;
  LHN: TGeneralHN;
  TRAN: TTRANFER;
  LHN_L: string;
  label l1,l2;

  Function CheckAuth: boolean;
  var
    TokenFile, TokenPid, TxtToken : String;
    s: TStringList;
    x : string;
    SearchCID: string;
    nhsoD : nhsoDataSetC1;
    sql: string;
  begin
    TokenPid := '';
    TokenFile := 'c:\NHSOAuthen\nhso_token.txt';
    {if FileExists(TokenFile) then
    begin
      s := TStringList.Create;
      try
        s.Loadfromfile(TokenFile);
        x := s.Text;
        x := StringReplace(x, '#', ',', [rfReplaceAll]);
        s.CommaText := x;
        TokenPid := s[0];
        TxtToken := s[1];
      finally
        s.Free;
      end;
    end;}

    Sql := 'SELECT PB_TOKEN FROM PBM_TOKEN WHERE PB_TYPE = ''UC'' ';
    cds_check.Close;
    cds_check.CommandText := Sql;
    cds_check.Open;

  //  if FileExists(TokenFile) then
  //  begin
      s := TStringList.Create;
      try
  //      s.Loadfromfile(TokenFile);
        s.Text := cds_check.FieldByName('PB_TOKEN').AsString;
        x := s.Text;
        x := StringReplace(x, '#', ',', [rfReplaceAll]);
        s.CommaText := x;
        TokenPid := s[0];
  //      TxtPid.Text := copy(s[0],1,length(s[0])-3)+'XXX';
        TxtToken := s[1];
      finally
        s.Free;
      end;

  try
    SearchCID := '';
    SearchCID := StringReplace(em_id_no.Text, '-', '', [rfReplaceAll]);
    if Trim(SearchCID) <> '' then
    begin
      if FrmCheckSSO.TxtSearchCID.Text <> SearchCID then
      begin
        FrmCheckSSO.TxtSearchCID.Text := SearchCID;
        TranferPT := True;
        Chk_press := false;
        HospCd := '';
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
           Authen_ExpDate := FormatDateTime('dd/mm/yyyy', SSO_Expdate);;

        Authen_success := true;
      end
      else
      begin

        if TCID <> Trim(SearchCID) then
        begin
          TCID := Trim(SearchCID);
          nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID(TokenPid, TxtToken,
                        Trim(SearchCID) );

          if (nhsoD.ws_status <> 'NHSO-00003') then
          begin
            {ChkAuthenHos_cd := nhsoD.hmain;
            ChkAuthen_code := nhsoD.maininscl;
            Sub_rights := nhsoD.subinscl;
            Authen_ExpDate := nhsoD.expdate;
            Authen_success := true;}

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
        end;
      end;
    end;
  except
    AuthenError := True;
  end;

  if Authen_success = true then
  begin
    if (ChkAuthenHos_cd = '11583') then
    begin
      if (ChkAuthen_code = 'SSS') then
        TRAN.DEFAULT_PAY := '3'
//      else
//      if (ChkAuthen_code = 'UCS') then
//        TRAN.DEFAULT_PAY := PChar(cds_old_search.FieldByName('fn_pay_cd3').AsString);;//'N';
    end;
  end;
//    else
//      TRAN.DEFAULT_PAY := PChar(cds_old_search.FieldByName('fn_pay_cd3').AsString);;//'N';

  {if Authen_success = false then
    if MessageDlg('ตรวจสอบสิทธิ์ online ไม่ได้ Internet มีปัญหา หรือ user ไม่ได้ login เข้าระบบ NSHO ต้องการทำรายการต่อหรือไม่'
      , mtWarning, [mbYes, mbNo],0) = mrNo then
      exit; }

    Result := Authen_success;
  end;

begin
  if CheckHNSave then
  begin
    if (FRegClient=rgHNHurry) or (FRegClient=rgHNAdd) then
    begin
      cds_check.CommandText := 'select c.pb_cmp_des, a.op_hn, b.op_hn_local '+
                                 'from opm_pt a '+
                                 'left join opm_pt_local b on(a.op_hn=b.op_hn) '+
                                 'left join pbm_cmp c on(b.pb_cmp_cd=c.pb_cmp_cd) '+
                                 'where b.op_card_sts<>''CANCEL'' and a.op_name='+QtdStr(e_name.Text, ' and a.op_sname=')+
                                 QtdStr(e_sname.Text, '');
      cds_check.Data := cds_check.DataRequest(cds_check.CommandText);
      if not cds_check.IsEmpty then
      begin
        //if siLang1.ActiveLanguage=1 then
        begin
//          if MessageDlg('คนไข้คนนี้มีอยู่แล้วใน '+cds_check.fieldbyname('pb_cmp_des').AsString+
//            '  HN : '+cds_check.fieldbyname('op_hn').AsString+' คุณต้องการเพิ่มหรือไม่' , mtWarning, [mbYes, mbNo], 0)=mrNo then
//            exit;
          MessageDlg('คนไข้คนนี้มีอยู่แล้วใน '+cds_check.fieldbyname('pb_cmp_des').AsString+
            '  GHN : '+cds_check.fieldbyname('op_hn').AsString+'  HN : '+cds_check.fieldbyname('op_hn_local').AsString , mtError, [mbok], 0);
          exit;
        end
//        else
//        begin
//          if MessageDlg('Name is exist in '+cds_check.fieldbyname('pb_cmp_des').AsString+
//            '  HN : '+cds_check.fieldbyname('op_hn').AsString+' Would you like to add? ่' , mtWarning, [mbYes, mbNo], 0)=mrNo then
//            exit;
//        end;

      end;

      if trim(em_id_no.Text)<>'' then
      begin
        cds_check.CommandText := 'select c.pb_cmp_des, a.op_hn, b.op_hn_local '+
                                 'from opm_pt a '+
                                 'left join opm_pt_local b on(a.op_hn=b.op_hn and b.op_card_sts<>''CANCEL'' and b.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ') ')+
                                 'left join pbm_cmp c on(b.pb_cmp_cd=c.pb_cmp_cd) '+
                                 'where a.op_id_no='+QtdStr(em_id_no.Text, ' and b.op_card_sts<>''CANCEL''');
        cds_check.Data := cds_check.DataRequest(cds_check.CommandText);
        if not cds_check.IsEmpty then
        begin
          if siLang1.ActiveLanguage=1 then
          begin
            MessageDlg('คนไข้คนนี้มีอยู่แล้วใน บริษัท '+cds_check.fieldbyname('pb_cmp_des').AsString+
            '  GHN : '+cds_check.fieldbyname('op_hn').AsString +'  HN : '+cds_check.fieldbyname('op_hn_local').AsString, mtError, [mbOK], 0);
            em_id_no.Text := 'HN ซ้ำ';
            exit;
          end
          else
          begin
            MessageDlg('Name is exist in '+cds_check.fieldbyname('pb_cmp_des').AsString+
            '  HN : '+cds_check.fieldbyname('op_hn').AsString , mtError, [mbOK], 0);
            em_id_no.Text := 'HN ซ้ำ';
            exit;
          end;  
        end;
      end;
    end;

    if (FRegClient=rgHNEDIT) then
    begin
      cds_check.CommandText := 'select op_hn '+
                                 'from opm_pt '+
                                 'where op_name='+QtdStr(e_name.Text, ' and op_sname=')+
                                 QtdStr(e_sname.Text, ' ');// ' and op_hn<>')+QtdStr(e_hn.Text, '');
      cds_check.Data := cds_check.DataRequest(cds_check.CommandText);
      {if cds_check.RecordCount>1 then
        //if cds_check.FieldByName('op_hn').AsString<>e_hn.Text  then
        begin
          cds_check.CommandText := 'select c.pb_cmp_des, a.op_hn '+
                             'from opm_pt a '+
                             'left join opm_pt_local b on(a.op_hn=b.op_hn) '+
                             'left join pbm_cmp c on(b.pb_cmp_cd=c.pb_cmp_cd) '+
                             'where a.op_name='+QtdStr(e_name.Text, ' and a.op_sname=')+
                             QtdStr(e_sname.Text, '');
          cds_check.Data := cds_check.DataRequest(cds_check.CommandText);


          if siLang1.ActiveLanguage=1 then
          begin
            if MessageDlg('คนไข้คนนี้มีอยู่แล้วใน '+cds_check.fieldbyname('pb_cmp_des').AsString+
              '  HN : '+cds_check.fieldbyname('op_hn').AsString+' คุณต้องการเพิ่มหรือไม่' , mtWarning, [mbYes, mbNo], 0)=mrNo then
            exit;
          end
          else
          begin
            if MessageDlg('Name is exist in '+cds_check.fieldbyname('pb_cmp_des').AsString+
              '  HN : '+cds_check.fieldbyname('op_hn').AsString+' คุณต้องการเพิ่มหรือไม่' , mtWarning, [mbYes, mbNo], 0)=mrNo then
            exit;
          end;
        end;  }

      if trim(em_id_no.Text)<>'' then
      begin
        cds_check.CommandText := 'select op_hn '+
                                 'from opm_pt '+
                                 'where op_id_no='+QtdStr(em_id_no.Text, ' and op_hn<>')+QtdStr(e_hn.Text, '');
        cds_check.Data := cds_check.DataRequest(cds_check.CommandText);
        if not cds_check.RecordCount>0 then
        begin
          cds_check.CommandText := 'select c.pb_cmp_des, a.op_hn '+
                                   'from opm_pt a '+
                                   'left join opm_pt_local b on(a.op_hn=b.op_hn) '+
                                   'left join pbm_cmp c on(b.pb_cmp_cd=c.pb_cmp_cd) '+
                                   'where a.op_id_no='+QtdStr(em_id_no.Text, '');
          cds_check.Data := cds_check.DataRequest(cds_check.CommandText);

          if siLang1.ActiveLanguage=1 then
          begin
            MessageDlg('คนไข้คนนี้มีอยู่แล้วใน '+cds_check.fieldbyname('pb_cmp_des').AsString+
            '  HN : '+cds_check.fieldbyname('op_hn').AsString , mtError, [mbOK], 0);
            exit;
          end
          else
          begin
            MessageDlg('Name is exist in '+cds_check.fieldbyname('pb_cmp_des').AsString+
            '  HN : '+cds_check.fieldbyname('op_hn').AsString , mtError, [mbOK], 0);
            exit;
          end;
        end;
      end;
    end;

    {if frmLogin.e_user.Text='' then
    begin
      frmLogin.e_user.Text := user.pb_user_cd;
    end;}
    frmLogin.e_user.Text := '';
    frmLogin.e_password.Text := '';
    if FRegClient<>rgNOHN then
    begin
      if frmLogin.ShowModal=mrCancel then
        exit;
    end;

    case FRegClient of
      rgHNADD, rgHNHurry
                : begin
                  // EDIT BY THIWA
                  {if CheckBox1.Checked then
                     HN :=HNTemp.Text
                  else}
                    HN := GenerateHN;
                    LHN_L := '';
                    if not SaveLocal(HNADDSave(HN, frmLogin.e_user.text), LHN_L) then
                    begin
                      if siLang1.ActiveLanguage=1 then
                        MessageDlg('ข้อมูลผิดพลาดโปรดแก้ไขข้อมูล', mtError, [mbOK], 0)
                      else
                        MessageDlg('Data incollect', mtError, [mbOK], 0);
                      exit;
                    end;
                    HN := LHN_L;
                    GetData(HN);
                    FUserLast := dm_reg.cds_reg_edit.fieldbyname('PB_USER_NOW').AsString;
                    if cb_tranfer.Checked then
                    begin
                      TRAN.HOSPITAL_CD := (hospital_cd);
                      TRAN.HOSPITAL_DES := (e_hospital.Text);
                      TRAN.OP_HN := (e_hn.Text);
                      TRAN.OP_LOCAL_HN := (e_local_hn.Text);
                      TRAN.OP_NAME := (e_pfx.Text+' '+e_name.Text+' '+e_sname.Text);
                      TRAN.OP_AGES := (mm_ages.Text);
                      TRAN.DEFAULT_AR  := (e_ar_cd.Text);//PChar(DEFAULT_AR);
                      TRAN.DEFAULT_PTCompany := (e_cmp_cd.Text);//บริษัทที่ทำงาน
                      TRAN.DEFAULT_DEP := (DEFAULT_DEP);
                      TRAN.NEW := ('NEW');
                      if not AppointmentStatus then
                      begin
                        TRAN.DEFAULT_PAY := (e_new_right_cd.Text);
                        TRAN.DEFAULT_DOC := (DEFAULT_DOC);
                      end
                      else
                      begin
                        TRAN.DEFAULT_PAY := Tranfer.DEFAULT_PAY;
                        TRAN.DEFAULT_DOC := Tranfer.DEFAULT_DOC;
                      end;
                      if cb_tranfer.Checked then
                      begin
                        if DefaultVAR.CLINIC_PRANA <> 'Y' then
                        begin
                        if CheckAuth = false then
                          if MessageDlg('ตรวจสอบสิทธิ์ online ไม่ได้ Internet มีปัญหา หรือ user ไม่ได้ login เข้าระบบ NSHO ต้องการทำรายการต่อหรือไม่'
                            , mtWarning, [mbYes, mbNo],0) = mrNo then
                            goto l1;
                        end
                        else
                          begin
                            TRAN.DEFAULT_PAY := '1';
                          end;

                        OldPTReferExec(dm_master.socket_conn, TRAN, 1, true);
                      end
                      else
                      begin
                        if siLang1.ActiveLanguage=1 then
                          MessageDlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0)
                        else
                          MessageDlg('Save complete', mtInformation, [mbOK], 0);
                      end;
                    end;
l1:
                    DoCancel;
                  end;
      rgNOHN:     begin
                    LHN := SetHNExec;
                    LHN.LocalHN := Trim(LHN.LocalHN);
                    if LHN.LocalHN='' then
                      exit;
                    if frmLogin.ShowModal=mrCancel then
                      exit;

                    HN :=GenerateHN;

                    if not SaveLocal(HNADDSave(HN, frmLogin.e_user.Text), LHN.LocalHN) then
                    begin
                      if siLang1.ActiveLanguage=1 then
                        MessageDlg('ข้อมูลผิดพลาดโปรดแก้ไขข้อมูล', mtError, [mbOK], 0)
                      else
                        MessageDlg('Data incollect', mtError, [mbOK], 0);
                      exit;
                    end;
                    HN := LHN.LocalHN;
                    GetData(HN);
                    FUserLast := dm_reg.cds_reg_edit.fieldbyname('PB_USER_NOW').AsString;
                    if cb_tranfer.Checked then
                    begin
                      {
                      TRAN.HOSPITAL_CD := PChar(hospital_cd);
                      TRAN.HOSPITAL_DES := PChar(e_hospital.Text);
                      TRAN.OP_HN := PChar(e_hn.Text);
                      TRAN.OP_LOCAL_HN := PChar(e_local_hn.Text);
                      TRAN.OP_NAME := PChar(e_pfx.Text+' '+e_name.Text+' '+e_sname.Text);
                      TRAN.DEFAULT_DEP := PChar(DEFAULT_DEP);
                      TRAN.DEFAULT_PAY := PChar(e_new_right_cd.Text);
                      TRAN.DEFAULT_DOC := PChar(DEFAULT_DOC);
                      TRAN.DEFAULT_AR  := pchar(e_ar_cd.Text);//PChar(DEFAULT_AR);
                      TRAN.OP_AGES := Pchar(mm_ages.Text);
                      TRAN.NEW := PChar('NEW');
                      }
                      TRAN.HOSPITAL_CD := (hospital_cd);
                      TRAN.HOSPITAL_DES := (e_hospital.Text);
                      TRAN.OP_HN := (e_hn.Text);
                      TRAN.OP_LOCAL_HN := (e_local_hn.Text);
                      TRAN.OP_NAME := (e_pfx.Text+' '+e_name.Text+' '+e_sname.Text);
                      TRAN.DEFAULT_DEP := (DEFAULT_DEP);
                      TRAN.DEFAULT_PAY := (e_new_right_cd.Text);
                      TRAN.DEFAULT_DOC := (DEFAULT_DOC);
                      TRAN.DEFAULT_AR  := (e_ar_cd.Text);//PChar(DEFAULT_AR);
                      TRAN.DEFAULT_PTCompany := (e_cmp_cd.Text);//บริษัทที่ทำงาน
                      TRAN.OP_AGES := (mm_ages.Text);
                      TRAN.NEW := ('NEW');
                      if cb_tranfer.Checked then
                      begin
                        if DefaultVAR.CLINIC_PRANA <> 'Y' then
                        begin
                        if CheckAuth = false then
                          if MessageDlg('ตรวจสอบสิทธิ์ online ไม่ได้ Internet มีปัญหา หรือ user ไม่ได้ login เข้าระบบ NSHO ต้องการทำรายการต่อหรือไม่'
                            , mtWarning, [mbYes, mbNo],0) = mrNo then
                            goto l2;
                        end
                        else
                          begin
                            TRAN.DEFAULT_PAY := '1';
                          end;

                        OldPTReferExec(dm_master.socket_conn, TRAN, 1, true)
                      end
                      else
                      begin
                        if siLang1.ActiveLanguage=1 then
                          MessageDlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0)
                        else
                          MessageDlg('Save complete', mtInformation, [mbOK], 0);
                      end;
                    end;
l2:
                    DoCancel;
                  end;
      rgHNEDIT:   begin
                    if not HNEDITSave then
                    begin
                      if siLang1.ActiveLanguage=1 then
                        MessageDlg('ข้อมูลผิดพลาดโปรดแก้ไขข้อมูล', mtError, [mbOK], 0)
                      else
                        MessageDlg('Data incollect', mtError, [mbOK], 0);
                      exit;
                    end;
                    GetData(LocalHN);
                    FUserLast := dm_reg.cds_reg_edit.fieldbyname('PB_USER_NOW').AsString;
                    DoCancel;
                  end;
    end;
  end;
end;

function TNewHNFrame.HNADDSave(HN: string; user_name: string): string;
var
  s: string;
  Thai_sts: string;
  op_disease_sts: string;
begin

  case cb_disease.ItemIndex of
    0: begin
         op_disease_sts := '';
       end;
    1: begin
         op_disease_sts := 'T';
       end;
    2: begin
         op_disease_sts := 'D';
       end;
  end;


  Result := HN;
  if trim(Result)='' then
    exit;

  if rb_thai.Checked then
    Thai_sts := 'THAI'
  else
    Thai_sts := 'FOREIGN';

  s :=  'insert into opm_pt(pb_race_cd,op_hn,pb_pfx_des,op_name,op_sname,op_name_eng, '+
        'op_sname_eng,op_alias_name,op_nick_name, op_bld_grp, '+
        'op_bld_rh,op_id_no,op_ssn_no,op_id30_no,op_passport_no, '+
        'op_car_licence_no,op_other_no,op_other_no1,op_birth,op_sex, '+
        'op_mry_sts,pb_natl_cd,pb_reli_cd,pb_occp_cd,op_addr, '+
        'pb_dist_cd,pb_ampr_cd,pb_prov_cd,pb_ctry_cd,pb_post_cd, '+
        'op_tel, op_ref_name, op_ref_addr1, '+
        'op_ref_addr2, op_ref_tel, '+
        'ar_code,op_allergy, '+
        'op_food, '+
        'op_sounddex,op_thai_sts,fn_pay_cd,fn_pay_cd2, '+
        'fn_pay_cd3, pb_user_create, pb_street_des, op_email, '+
        'op_addr1, '+
        'pb_dist_cd1,pb_ampr_cd1,pb_prov_cd1,pb_ctry_cd1,pb_post_cd1, '+
        'op_tel1,op_father_name,op_mother_name,op_id_home,op_id_home1,pb_street_des1, op_disease_sts, '+
        'pb_user_last, pb_user_now, pb_em_cd, checkup_id'+
        ')values('+
        QtdStrNull(e_race_cd.Text)+
        QtdStrNull(Result)+
        QtdStrNull(e_pfx.Text)+
        QtdStrNull(e_name.Text)+
        QtdStrNull(e_sname.Text)+
        QtdStrNull(e_name_eng.Text, ', ')+

        QtdStrNull(e_sname_eng.Text)+
        QtdStrNull(e_alias_name.Text)+
        QtdStrNull(e_nick_name.Text)+
        //QtdStrNull(e_card_dep_cd.Text)+
        QtdStrNull(cb_bld_grp.Text, ', ')+

        QtdStrNull(cb_bld_rh.Text)+
        QtdStrNull(cuttext(em_id_no.Text))+
        QtdStrNull(cuttext(em_ssn_no.Text))+
        QtdStrNull(em_id30_no.Text)+
        QtdStrNull(em_passport_no.Text, ', ')+

        QtdStrNull(em_car_licence_no.Text)+
        QtdStrNull(em_other1.Text)+
        QtdStrNull(em_other2.Text)+
        QtdBDMY_WO_TIME(e_birth.Date)+
        QtdStrNull(cb_sex.Text, ', ')+

        QtdStrNull(eb_mry_sts.Text)+
        QtdStrNull(e_natl_cd.Text)+
        QtdStrNull(e_reli_cd.Text)+
        QtdStrNull(e_occp_cd.Text)+
        QtdStrNull(string(mm_addr.Lines.GetText), ', ')+

        QtdStrNull(e_dist_cd.Text)+
        QtdStrNull(e_ampr_cd.Text)+
        QtdStrNull(e_prov_cd.Text)+
        QtdStrNull(e_ctry_cd.Text)+
        QtdStrNull(e_post_cd.Text, ', ')+

        QtdStrNull(e_tel.Text)+
        QtdStrNull(e_ref_name.Text)+
        QtdStrNull(e_ref_addr1.Text, ', ')+

        QtdStrNull(e_ref_addr2.Text)+
        QtdStrNull(e_ref_tel.Text, ', ')+

        QtdStrNull(e_ar_cd.Text)+
        QtdStrNull(e_drug_reaction.Text)+

        QtdStrNull(e_food_reaction.Text)+
        //'''0'', '+

        QtdStrNull(e_sounddex.Text)+
        QtdStrNull(Thai_sts)+
        QtdStrNull(e_right_cd.Text)+
        QtdStrNull(e_opinion_right_cd.Text, ', ')+

        QtdStrNull(e_new_right_cd.Text)+
        QtdStrNull(frmLogin.e_user.Text)+
        QtdStrNull(be_street.Text)+
        QtdStrNull(e_email.Text, ', ')+

        QtdStrNull(string(mm_addr1.Lines.GetText), ', ')+

        QtdStrNull(e_dist_cd1.Text)+
        QtdStrNull(e_ampr_cd1.Text)+
        QtdStrNull(e_prov_cd1.Text)+
        QtdStrNull(e_ctry_cd1.Text)+
        QtdStrNull(e_post_cd1.Text, ', ')+

        QtdStrNull(e_tel1.Text)+
        QtdStrNull(e_father_name.Text)+
        QtdStrNull(e_mother_name.Text)+
        QtdStrNull(e_id_home.Text)+
        QtdStrNull(e_id_home1.Text)+
        QtdStrNull(be_street_des1.Text, ', ')+

        QtdStrNull(op_disease_sts)+
        QtdStrNull(frmLogin.e_user.Text)+
        QtdStrNull(frmLogin.e_user.Text)+
        QtdStr(e_cmp_cd.Text)+     //บริษัทที่ทำงาน
        QtdStr(e_checkup_id.Text, ')'); //เลขที่ checkup

  cds_datachange.CommandText := s;
  cds_datachange.Execute;
  //cds_datachange.DataRequest(cds_datachange.CommandText);
  //cds_datachange.Close;

end;

procedure TNewHNFrame.at_cancel_hnExecute(Sender: TObject);
begin
  //if not ShowingForm then
    //exit;
  AppointmentStatus := false;
  DoCancel;
  SetPanalTextDef(cxTabSheet1, 1);
  SetPanalTextDef(cxTabSheet1, 0);

  cds_insure99.Close;
end;

procedure TNewHNFrame.at_edit_hnExecute(Sender: TObject);
begin
  //if not ShowingForm then
    //exit;
  cb_tranfer.Checked := false;
  DoEdit;
  //DisableTextControls;
end;

procedure TNewHNFrame.at_save_hnExecute(Sender: TObject);
var
  d, m, y: word;
  dd, ee: TDatetime;
  x: char;
  xx: string;
  i: integer;

begin
  if (CheckBox1.Checked) and (HNTemp.Text='') then
  begin
    showmessage('กรุณารับุ HN ที่ช่องระบุเองด้วย ');
    HNTemp.SetFocus;
    exit;
  end;
  if (CheckBox1.Checked) and (HNTemp.Text<>'') then
  begin
    Qcount.Data := Qcount.DataRequest('select count(*) as no from opm_pt where op_hn='''+HNTemp.Text+'''');
    if Qcount.Fieldbyname('no').Value>0 then
    begin
      showmessage(' HN มีอยู่แล้ว ');
      HNTemp.SetFocus;
      exit;
    end;
  end;

//  if rb_FOREIGN.Checked = true then
//  begin
//      i := 1;
//      X := me_date.Text[i];
//      xx := '';
//      while x<>'/' do
//      begin
//        xx := xx + x;
//        inc(i);
//        X := me_date.Text[i];
//      end;
//      d := strtoint(xx);
//      inc(i);
//      X := me_date.Text[i];
//      xx := '';
//      while x<>'/' do
//      begin
//        xx := xx + x;
//        inc(i);
//        X := me_date.Text[i];
//      end;
//      m := strtoint(xx);
//      inc(i);
//      X := me_date.Text[i];
//      xx := '';
//      while i<>Length(me_date.Text)+1 do
//      begin
//        xx := xx + x;
//        inc(i);
//        X := me_date.Text[i];
//      end;
//      y := strtoint(xx);
//
//    if y < 2400 then
//    begin
//      y := y+543;
//
//      DD := EncodeDate(y, m, d);
//
//      e_birth.Text := DateToStr(dd);//me_date.text;
//      //Thai_sts := 'FOREIGN';
//    end;
//    else
//    begin
//      e_birth.Text := me_date.text;
//
//      //Thai_sts := 'THAI'
//    end;

  DoSave;
  CheckBox1.Checked:=false;
  FurtureHN;
  AppointmentStatus := false;
  HNTemp.Clear;
  call_insur_code(e_cmp_cd.Text);
end;

procedure TNewHNFrame.cb_select_agesExit(Sender: TObject);
begin
  e_birth.Enabled := cb_select_ages.ItemIndex=0;
  me_date.Enabled := e_birth.Enabled;
  e_ages.Enabled  := not e_birth.Enabled;
end;

procedure TNewHNFrame.e_cmp_cdExit(Sender: TObject);
begin
  call_insur_code(e_cmp_cd.Text);
end;

procedure TNewHNFrame.e_ctry_cd1Exit(Sender: TObject);
begin
  if trim(e_ctry_cd1.HISProperties.PrimaryKeyValue)<>'' then
  begin
    e_prov_cd1.HISProperties.CommandDef := 'pb_ctry_cd='+QuotedStr(e_ctry_cd1.HISProperties.PrimaryKeyValue);
    e_prov_cd1.Text := '';
    e_ampr_cd1.Text := '';
    e_dist_cd1.Text := '';
    e_prov1.Text := '';
    e_ampr1.Text := '';
    e_dist1.Text := '';
  end;
end;

procedure TNewHNFrame.e_prov_cd1Exit(Sender: TObject);
begin
  if trim(e_prov_cd1.HISProperties.PrimaryKeyValue)<>'' then
  begin
    e_ampr_cd1.HISProperties.CommandDef := e_prov_cd1.HISProperties.CommandDef+' and pb_prov_cd='+QuotedStr(e_prov_cd1.HISProperties.PrimaryKeyValue);
    e_ampr_cd1.Text := '';
    e_dist_cd1.Text := '';
    e_ampr1.Text := '';
    e_dist1.Text := '';
  end;
end;

procedure TNewHNFrame.e_ampr_cd1Exit(Sender: TObject);
begin
  if trim(e_ampr_cd1.HISProperties.PrimaryKeyValue)<>'' then
  begin
    e_dist_cd1.HISProperties.CommandDef := e_ampr_cd1.HISProperties.CommandDef+' and pb_ampr_cd='+QuotedStr(e_ampr_cd1.HISProperties.PrimaryKeyValue);
    e_dist_cd1.Text := '';
    e_dist1.Text := '';
  end;
end;

procedure TNewHNFrame.DisableTextControls;
begin
  DisableControl(cxTabSheet1, 1);
  DisableControl(cxTabSheet1, 10);
end;

procedure TNewHNFrame.EnableTextControls;
begin
  EnableControl(cxTabSheet1, 1);
  EnableControl(cxTabSheet1, 10);
end;

function TNewHNFrame.CheckHNSave: boolean;
begin
  result := true;
  {$IFDEF SERIAL}
  if trim(e_reli_cd.Text)='' then
    e_reli_cd.Text := '.';
  if trim(e_natl_cd.Text)='' then
    e_natl_cd.Text := '.';
  if trim(e_occp_cd.Text)='' then
    e_occp_cd.Text := '.';
  if trim(eb_mry_sts.Text)='' then
  begin
    eb_mry_sts.ItemIndex := 3;
  end;
  if trim(e_race_cd.Text)='' then
    e_race_cd.Text := '.';

  {$ENDIF}

  if eb_mry_sts.ItemIndex=-1 then
  begin
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องระบุสถานะ');
    //else
    //  showmessage('Request Prefix');
    eb_mry_sts.SetFocus;
    result := false;
    exit;
  end; 
  
  if trim(e_pfx.Text)='' then
  begin
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่คำนำหน้าก่อน')
    else
      showmessage('Request Prefix');
    e_pfx.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_name.Text)='' then
  begin
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่ชื่อก่อน')
    else
      showmessage('Request Name');
    e_name.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_sname.Text)='' then
  begin
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่นามสกุลก่อน')
    else
      showmessage('Request Surname');
    //showmessage('ต้องใส่นามสกุลก่อน');
    e_sname.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_sounddex.Text)='' then   
    e_sounddex.Text := Soundex(e_name.Text, e_sname.Text);

  {
  if trim(e_birth.Text)='' then
  begin
    //showmessage('ต้องวันเกิดก่อน');
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องวันเกิดก่อน')
    else
      showmessage('Request birthday');
    e_birth.SetFocus;
    result := false;
    exit;
  end;
  }

  if trim(me_date.Text)='' then
  begin
    //showmessage('ต้องวันเกิดก่อน');
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องวันเกิดก่อน')
    else
      showmessage('Request birthday');
    me_date.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_reli_cd.Text)='' then
  begin

    //showmessage('ต้องใส่ศาสนาก่อน');

    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่ศาสนาก่อน')
    else
      showmessage('Request religion');
    e_reli_cd.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_natl_cd.Text)='' then
  begin
    //showmessage('ต้องใส่สัญชาติก่อน');
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่สัญชาติก่อน')
    else
      showmessage('Request nationality');
    e_natl_cd.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_race_cd.Text)='' then
  begin
    showmessage('ต้องใส่เชื้อชาติก่อน');

    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่เชื้อชาติก่อน')
    else
      showmessage('Request rece');
    e_race_cd.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_occp_cd.Text)='' then
  begin
    //showmessage('ต้องใส่อาชีพก่อน');
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่อาชีพก่อน')
    else
      showmessage('Request occupation');
    e_occp_cd.SetFocus;
    result := false;
    exit;
  end;

  if trim(mm_addr.Lines.Text)='' then
  begin
    //showmessage('ต้องใส่ที่อยู่ก่อน');
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่ที่อยู่ก่อน')
    else
      showmessage('Request address');
    mm_addr.SetFocus;
    result := false;
    exit;
  end;

  {if trim(be_street.Text)='' then
  begin
    //showmessage('ต้องใส่ถนนนก่อน');
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่ถนนนก่อน')
    else
      showmessage('Request street');
    be_street.SetFocus;
    result := false;
    exit;
  end;}

  if trim(e_ctry_cd.Text)='' then
  begin
    //showmessage('ต้องใส่ประเทศก่อน');

    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่ประเทศก่อน')
    else
      showmessage('Request city');
    e_ctry_cd.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_prov_cd.Text)='' then
  begin
    //showmessage('ต้องใส่จังหวัดก่อน');
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่จังหวัดก่อน')
    else
      showmessage('Request province');
    e_prov_cd.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_ampr_cd.Text)='' then
  begin
    //showmessage('ต้องใส่อำเภอก่อน');
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่อำเภอก่อน')
    else
      showmessage('Request subdivision of province');
    e_ampr_cd.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_dist_cd.Text)='' then
  begin
    //showmessage('ต้องใส่ตำบลก่อน');
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่อำเภอก่อน')
    else
      showmessage('Request district');
    e_dist_cd.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_op_card_date.Text)='' then
  begin
    //showmessage('ต้องใส่วันที่ลงทะเบียนก่อน');
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่วันที่ลงทะเบียนก่อน')
    else
      showmessage('Request date of registration');
    e_op_card_date.SetFocus;
    result := false;
    exit;
  end;


  if trim(e_dep_cd.Text)='' then
  begin
    //showmessage('ต้องใส่ประวัติอยู่ที่ก่อน');
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่ประวัติอยู่ที่ก่อน')
    else
      showmessage('Request Department for Registration :');
    e_dep_cd.SetFocus;
    result := false;
    exit;
  end;

  if trim(e_card_dep_cd.Text)='' then
  begin
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่แผนกลงทะเบียน ก่อน')
    else
      showmessage('Request MRC');
    e_card_dep_cd.SetFocus;
    result := false;
    exit;
  end;
end;

procedure TNewHNFrame.e_birthExit(Sender: TObject);
begin
  {if trim(e_birth.Text)<>'' then
    mm_ages.Text := Ages(e_birth.Date, now+DateTimeFromServer, cb_select_ages.ItemIndex = 1);}

end;

procedure TNewHNFrame.NewHN;
begin

end;

procedure TNewHNFrame.e_agesExit(Sender: TObject);
var
  D: TDatetime;
begin
  //e_birth.Date := StartOfTheYear(IncYear(now+DateTimeFromServer, -Round(e_ages.Value)));
  //e_birth.Date := StartOfTheYear(IncYear(dm_master.GetDateTime, -Round(e_ages.Value)));
  //D := StartOfTheYear(IncYear(dm_master.GetDateTime, -Round(e_ages.Value)));
  //IncYear(D, 543);
  e_birth.Properties.OnChange := nil;
  e_birth.Date := StartOfTheYear(IncYear(dm_master.GetDateTime, -Round(e_ages.Value)));
  me_date.Text := e_birth.Text;
  e_birth.Properties.OnChange := e_birthPropertiesChange;

  //me_date.Text := FormatDateTime('dd/mm/yyyy', D);
  //e_birthExit(nil);
end;

procedure TNewHNFrame.e_snameExit(Sender: TObject);
var
  Str: string;
  HN: string;
  i: integer;
begin
  e_sounddex.Text := Soundex(e_name.Text, e_sname.Text);
  if (FRegClient=rgHNADD) or (FRegClient=rgHNHurry) then
  begin
    cds_check.close;
    cds_check.CommandText := 'select op_hn, (pb_pfx_des||'' ''||'+
      'op_name||'' ''||op_sname) as ptname from opm_pt where op_name='+
      QuotedStr(e_name.Text)+' and op_sname='+QuotedStr(e_sname.Text);      
    //cds_check.Data := cds_check.DataRequest(cds_check.CommandText);
    cds_check.open;
    HN := cds_check.FieldByName('op_hn').AsString;
    cds_check.close;
    cds_check.CommandText := 'select pb_cmp_des, op_hn_local '+
      'from opm_pt_local a '+
      'left join pbm_cmp b on (a.PB_CMP_CD=b.pb_cmp_cd) where a.op_hn='''+HN+'''';    
    cds_check.open;
    HN := 'GHN='+HN;
    if not cds_check.IsEmpty then
    begin
      frmRegRepert := TfrmRegRepert.Create(Application);
      frmRegRepert.mm_list.Lines.add(HN);
      while not cds_check.eof do
      //for i:=0 to cds_check.RecordCount-2 do
      begin
        frmRegRepert.mm_list.Lines.add(cds_check.fieldbyname('pb_cmp_des').AsString+'='+cds_check.fieldbyname('op_hn_local').AsString);
        cds_check.next;
      end;
      cds_check.close;
      try
        frmRegRepert.ShowModal;
      finally
        frmRegRepert.Free;
      end;
    end;
    //if not cds_check.IsEmpty then
    //begin
    //  ShowMessage('HN : '+cds_check.FieldByName('op_hn').AsString+'  ชื่อ: '+cds_check.FieldByName('ptname').AsString);
    //end;
  end;
end;

procedure TNewHNFrame.e_telKeyPress(Sender: TObject; var Key: Char);
begin
// #8 is Backspace
  if not (Key in [#8, '0'..'9']) then begin
    // Discard the key
    Key := #0;
  end;
end;

procedure TNewHNFrame.SaveImage(HNGlogel: string);
var
  ms: TMemoryStream;
begin
  if not ImageRegURL.Enable then
    exit;
  ms := TMemoryStream.Create;
  try
    if FaceStatus=psChange then
    begin
      cimg_id_image.Picture.Graphic.SaveToStream(ms);
      ImageService.SaveService(rsFace, HNGlogel, ms);
    end;
    if IDFrontStatus=psChange then
    begin
      cimg_card_image.Picture.Graphic.SaveToStream(ms);
      ImageService.SaveService(rsFrontID, HNGlogel, ms);
    end;
    if IDBackStatus=psChange then
    begin
      cimg_card_back_image.Picture.Graphic.SaveToStream(ms);
      ImageService.SaveService(rsBackID, HNGlogel, ms);
    end;
  finally
    ms.Free;
  end;
end;

function TNewHNFrame.SaveLocal(HN: string; Var LHN: string): boolean;
var
  A: TGeneralHN;
  s, LocalHN: string;
  year, count: integer;
  V: OleVariant;
begin
  result := false;
  if trim(HN)='' then
    exit;

  if FRegClient=rgNOHN then
  begin
    LocalHN := LHN;
  end
  else
  begin
    V := dm_reg.cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_HN_LOCAL_CALL, DefaultGEN.GEN_HN_LOCAL]));
    LocalHN := Trim(VarToStr(V[0]));
    LHN := LocalHN;
  end;

  s := 'insert into opm_pt_local(OP_HN, PB_CMP_CD, OP_HN_LOCAL, OP_CARD_STS, OP_NEW_STS, '+
       'OP_DEP_CD, OP_CARD_DATE, OP_HIS_DEP_CD, PB_RIGHT_CD, '+
       'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
       QtdStrNull(HN)+
       QtdStrNull(user.pb_cmp_cd)+
       QtdStrNull(LocalHN)+
       QtdStrNull('NORMAL')+
       QtdStrNull('NEW')+

       QtdStrNull(e_card_dep_cd.Text)+
       QtdBDMY_WO_TIME(e_op_card_date.date)+
       QtdStrNull(e_dep_cd.Text)+
       QtdStrNull(e_new_right_cd.Text)+

       QtdStrNull(frmLogin.e_user.Text)+
       QtdStrNull(frmLogin.e_user.Text)+
       QtdStrNull(frmLogin.e_user.Text, ')');

  cds_datachange.CommandText := s;
  cds_datachange.DataRequest(cds_datachange.CommandText);
  cds_datachange.close;
  SaveImage(HN);
  result := true;
end;

procedure TNewHNFrame.sbSmartCardClick(Sender: TObject);
var
  Personal: TPersonal;
  //PCSC: TPCSC;
begin
  //PCSC := TPCSC.Create;
  //PCSC.Start;
  try
    Personal := GetPersonal(FPCSC, false);
    if Personal=nil then
      exit;
    try
      em_id_no.Text := ConvertTextStr(Personal.CID);
      e_pfx.Text := Personal.PrefixThai;
      e_name.Text := Personal.FirstNameThai;
      e_sname.Text := Personal.LastNameThai;
      e_name_eng.Text := Personal.FirstNameEng;
      e_sname_eng.Text := Personal.LastNameEng;
      e_birth.Date := Personal.BirthDate;
      if Personal.Road<>'' then
        be_street.Text := Personal.Road;
      if Personal.Sex='1' then
        cb_sex.ItemIndex := 0
      else
        cb_sex.ItemIndex := 1;
      mm_addr.Text := Personal.Address;
      //if false then
      //cimg_id_image.Picture.Graphic := SmoothResizeJpegMemoryStream2Jpeg(Personal.ImageMemory);
      e_ctry_cd.Text := 'ท01';
      e_ctry_cd.ExitControl;
      if dm_master.cds_prov.Locate('pb_ctry_cd;pb_prov_des',
        VarArrayOf([e_ctry_cd.Text, Personal.ProvinceName]), [loPartialKey]) then
        //StringReplace(Personal.ProvinceName, 'จังหวัด', '', [rfreplaceall])]), [loPartialKey]) then
      begin
        e_prov_cd.Text := dm_master.cds_prov.FieldByName('pb_prov_cd').AsString;
        e_prov_cd.ExitControl;
        if dm_master.cds_ampr.Locate('pb_ctry_cd;pb_prov_cd;pb_ampr_des',
          VarArrayOf([e_ctry_cd.Text, e_prov_cd.Text, Personal.AmphurName]), [loPartialKey]) then
          //StringReplace(Personal.AmphurName, 'อำเภอ', '', [rfreplaceall])]), [loPartialKey]) then
        begin
          e_ampr_cd.Text := dm_master.cds_ampr.FieldByName('pb_ampr_cd').AsString;
          e_ampr_cd.ExitControl;
          if dm_master.cds_dist.Locate('pb_ctry_cd;pb_prov_cd;pb_ampr_cd;pb_dist_des',
            VarArrayOf([e_ctry_cd.Text, e_prov_cd.Text, e_ampr_cd.Text, Personal.TambolName]), [loPartialKey]) then
            //StringReplace(Personal.TambolName, 'ตำบล', '', [rfreplaceall])]), [loPartialKey]) then
          begin
            e_dist_cd.Text := dm_master.cds_dist.FieldByName('pb_dist_cd').AsString;
            e_dist_cd.ExitControl;
          end;
        end;
      end;

      mm_addr1.Text := mm_addr.Text;
      e_ctry_cd1.Text := e_ctry_cd.Text;
      e_ctry_cd1.ExitControl;
      e_prov_cd1.Text := e_prov_cd.Text;
      e_prov_cd1.ExitControl;
      e_ampr_cd1.Text := e_ampr_cd.Text;
      e_ampr_cd1.ExitControl;
      e_dist_cd1.Text := e_dist_cd.Text;
      e_dist_cd1.ExitControl;
      e_post_cd1.Text := e_post_cd.Text;
    finally
      Personal.free;
    end;
  finally
    //FreeAndNil(PCSC);
  end;
end;

procedure TNewHNFrame.sb_engClick(Sender: TObject);
var
  H: THandle;
begin
  H := FindWindow(Pchar('ThunderRTForm'), PChar('Thai Romanization 1.4'));
//  H := FindWindow(Pchar('TRoman'), PChar('Thai Romanization 1.4'));
  if H=0 then
  begin
    ShowMessage('ไม่พบ Thai Romanization 1.4');
    exit;
  end;
  if trim(e_name.Text)='' then
    exit;
  if trim(e_sname.Text)='' then
    exit;

  if trim(e_name_eng.Text)<>'' then
    if MessageDlg('ชื่อภาษาอังกฤษมีอยู่แล้วจะดำเนินการแปลหรือไม่', mtWarning, [mbOK, mbCancel], 0)=mrCancel then
      exit;

  e_name_eng.Text := dm_master.GetThaiToENG(trim(e_name.Text));
  e_sname_eng.Text := dm_master.GetThaiToENG(trim(e_sname.Text));
end;

procedure TNewHNFrame.sb_picture_form_scClick(Sender: TObject);
var
  P: TPersonal;
  //PCSC: TPCSC;
begin
  //PCSC := TPCSC.Create;
  //PCSC.Start;
  try
    P := GetPersonal(FPCSC, true);
    if P=nil then
      exit;
    try
      cimg_id_image.Picture.Graphic := SmoothResizeJpegMemoryStream2Jpeg(P.ImageMemory);
    finally
      P.Free;
    end;
  finally
    //FreeAndNil(PCSC);
  end;
end;

function TNewHNFrame.NOHNSave: string;
begin

end;

procedure TNewHNFrame.OnAcquire(const DibHandle: THandle; const XDpi,
  YDpi: Word; const CallBackData: Integer);
var
  Graphic    : TDibGraphic;
  pScanInfo  : TpScanInfo;
  H: HBITMAP;
  B: TBitmap;
  S: TMemoryStream;
  Jpg: TJPEGImage;
begin
    //{$WARNINGS OFF}
    pScanInfo := TpScanInfo(CallBackData);
    Graphic := TDibGraphic.Create;
    try
      Graphic.AssignFromDIBHandle(DibHandle);
      Graphic.XDotsPerInch := XDpi;
      Graphic.YDotsPerInch := YDpi;
      //Image1.Picture.Graphic := Graphic;
      //Image2.Picture.Bitmap.PixelFormat := pf8bit;
      B := TBitmap.Create;
      B.Assign(Graphic);
      Jpg := TJPEGImage.Create;
      jpg.PixelFormat := jf8Bit;
      Jpg.Assign(B);
      //S := TMemoryStream.Create;
      //Jpg.SaveToStream(S);
      if rb_front.Checked then
      begin
        cimg_card_image.Picture.Assign(Jpg);
        ImageFlag_card := true;
        IDFrontStatus := psChange;
        //FaceStatus := psChange;
      end;

      if rb_back.Checked then
      begin
        cimg_card_back_image.Picture.Assign(Jpg);
        ImageFlag_card_back := true;
        IDBackStatus := psChange;
      end;

      {cds_image.Insert;
      //cds_image.FieldByName('roworder').AsInteger := Roworder;
      cds_image.FieldByName('pb_cmp_cd').AsString := user.pb_cmp_cd;
      cds_image.FieldByName('op_hn').AsString := HN;
      cds_image.FieldByName('op_ar_cd').AsString := e_ar_cd.Text;
      TBlobField(cds_image.FieldByName('fn_image')).LoadFromStream(S);
      cds_image.Post;
      cds_image.ApplyUpdates(-1);
      Roworder := Roworder-1;}

      //S.Free;
    finally
      Jpg.Free;
      B.Free;
      Graphic.Free;
    end;
    //{$WARNINGS ON}
end;

procedure TNewHNFrame.rb_FOREIGNClick(Sender: TObject);
begin
//  me_dateExit(Sender);
end;

procedure TNewHNFrame.rb_thaiClick(Sender: TObject);
begin
//  me_dateExit(Sender);
end;

function TNewHNFrame.GenerateHN: string;
var
  V: OleVariant;
  //s: string;
  //year, count: integer;

begin
  V := dm_reg.cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', '1', DefaultGEN.GEN_HN_CALL, DefaultGEN.GEN_HN]));
  result := Trim(VarToStr(V[0]));
  //count := strtoint(trim(copy(s, 5, length(s))));
  {$IFDEF SERIAL}
  //result := inttostr(count);
  {$ENDIF}

  //{$IFDEF PARALEL}
  //year  := strtoint(copy(s, 1, 4));
  //count := strtoint(trim(copy(s, 5, length(s))));
  //result := inttostr(year)+Generate(count, 6);
  //{$ENDIF}

end;

procedure TNewHNFrame.GetData(LHN: string);
var
  cmp: string;
begin
  at_cancel_hnExecute(nil);
  GetDataA(LHN);
{  with dm_reg.cds_reg_edit do
  begin
    cmp := 'select a.*, b.* from opm_pt a '+
           'left join opm_pt_local b on(a.op_hn=b.op_hn) '+
           'where a.op_hn='+QtdStr(HN, ' and pb_cmp_cd=')+QtdStr(user.pb_cmp, '');
    Data := DataRequest(cmp);
    cb_thai_sts.Checked := fieldbyname('OP_THAI_STS').AsString='THAI';
    e_pfx.Text  := fieldbyname('PB_PFX_DES').AsString;
    e_name.Text := fieldbyname('OP_NAME').AsString;
    e_sname.Text := fieldbyname('OP_SNAME').AsString;
    e_name_eng.Text := fieldbyname('OP_NAME_ENG').AsString;
    e_sname_eng.Text := fieldbyname('OP_SNAME_ENG').AsString;
    cb_sex.Text := fieldbyname('OP_SEX').AsString;
    e_alias_name.Text := fieldbyname('OP_ALIAS_NAME').AsString;
    e_nick_name.Text := fieldbyname('OP_NICK_NAME').AsString;
    e_father_name.Text := fieldbyname('OP_FATHER_NAME').AsString;
    e_mother_name.Text := fieldbyname('OP_MOTHER_NAME').AsString;
    cb_bld_grp.Text := fieldbyname('OP_BLD_GRP').AsString;
    cb_bld_rh.Text := fieldbyname('OP_BLD_RH').AsString;

    cb_select_ages.ItemIndex := 0;
    e_birth.Date := fieldbyname('OP_BIRTH').AsDateTime;
    e_birthExit(nil);

    e_reli_cd.Text := fieldbyname('PB_RELI_CD').AsString;
    e_reli_cd.ExitControl;
    
    e_natl_cd.Text := fieldbyname('PB_NATL_CD').AsString;
    e_natl_cd.ExitControl;

    e_occp_cd.Text := fieldbyname('PB_OCCP_CD').AsString;
    e_occp_cd.ExitControl;

    eb_mry_sts.Text := fieldbyname('OP_MRY_STS').AsString;
    e_race_cd.Text := fieldbyname('PB_RACE_CD').AsString;
    e_race_cd.ExitControl;
    em_id_no.EditText := fieldbyname('OP_ID_NO').AsString;
    em_ssn_no.EditText := fieldbyname('OP_SSN_NO').AsString;

    em_car_licence_no.Text := fieldbyname('OP_CAR_LICENCE_NO').AsString;
    em_other1.Text := fieldbyname('OP_OTHER_NO').AsString;
    em_id30_no.EditText := fieldbyname('OP_ID30_NO').AsString;
    em_passport_no.Text := fieldbyname('OP_PASSPORT_NO').AsString;
    em_other2.Text := fieldbyname('OP_OTHER_NO1').AsString;
    e_id_home.Text := fieldbyname('OP_ID_HOME').AsString;
    mm_addr.Text := fieldbyname('OP_ADDR').AsString;
    be_street.Text := fieldbyname('PB_STREET_DES').AsString;
    e_post_cd.Text := fieldbyname('PB_POST_CD').AsString;
    e_tel.Text := fieldbyname('OP_TEL').AsString;

    e_card_dep_cd.Text := fieldbyname('OP_DEP_CD').AsString;
    e_card_dep_cd.ExitControl;
    
    e_op_card_date.Date := fieldbyname('OP_CARD_DATE').AsDateTime;
    e_dep_cd.Text := fieldbyname('OP_HIS_DEP_CD').AsString;
    e_dep_cd.ExitControl;
    e_ar_cd.Text := fieldbyname('AR_CODE').AsString;
    e_drug_reaction.Text := fieldbyname('OP_ALLERGY').AsString;

    e_food_reaction.Text := fieldbyname('OP_FOOD').AsString;
    e_email.Text := fieldbyname('OP_EMAIL').AsString;
    e_right_cd.Text := fieldbyname('FN_PAY_CD').AsString;
    e_right_cd.ExitControl;
    e_opinion_right_cd.Text := fieldbyname('FN_PAY_CD2').AsString;
    e_opinion_right_cd.ExitControl;
    e_new_right_cd.Text := fieldbyname('FN_PAY_CD3').AsString;
    e_new_right_cd.ExitControl;
    e_ref_name.Text := fieldbyname('OP_REF_NAME').AsString;
    e_ref_addr1.Text := fieldbyname('OP_REF_ADDR1').AsString;
    e_ref_addr2.Text := fieldbyname('OP_REF_ADDR2').AsString;
    e_ref_tel.Text := fieldbyname('OP_REF_TEL').AsString;
    e_id_home1.Text := fieldbyname('OP_ID_HOME1').AsString;
    mm_addr1.Text := fieldbyname('OP_ADDR1').AsString;
    be_street_des1.Text := fieldbyname('PB_STREET_DES1').AsString;

    e_tel1.Text := fieldbyname('OP_TEL1').AsString;

    e_sounddex.Text := fieldbyname('OP_SOUNDDEX').AsString;
    e_hn.Text := fieldbyname('OP_HN').AsString;
    e_local_hn.Text := fieldbyname('OP_HN_LOCAL').AsString;

    e_ctry_cd.Text := fieldbyname('PB_CTRY_CD').AsString;
    e_ctry_cd.ExitControl;  

    e_prov_cd.Text := fieldbyname('PB_PROV_CD').AsString;
    e_prov_cd.ExitControl;

    e_ampr_cd.Text := fieldbyname('PB_AMPR_CD').AsString;
    e_ampr_cd.ExitControl;

    e_dist_cd.Text := fieldbyname('PB_DIST_CD').AsString;
    e_dist_cd.ExitControl;

    e_ctry_cd1.Text := fieldbyname('PB_CTRY_CD1').AsString;
    e_ctry_cd1.ExitControl;

    e_prov_cd1.Text := fieldbyname('PB_PROV_CD1').AsString;
    e_prov_cd1.ExitControl;

    e_ampr_cd1.Text := fieldbyname('PB_AMPR_CD1').AsString;
    e_ampr_cd1.ExitControl;

    e_dist_cd1.Text := fieldbyname('PB_DIST_CD1').AsString;
    e_dist_cd1.ExitControl;

    e_post_cd1.Text := fieldbyname('PB_POST_CD1').AsString;

    FUserLast := fieldbyname('PB_USER_NOW').AsString;
    // Reculcurate sign
    e_pfx.Properties.MaxLength := fieldbyname('PB_PFX_DES').DataSize-1;;
    e_name.Properties.MaxLength := fieldbyname('OP_NAME').DataSize-1;;
    e_sname.Properties.MaxLength := fieldbyname('OP_SNAME').DataSize-1;;
    e_name_eng.Properties.MaxLength := fieldbyname('OP_NAME_ENG').DataSize-1;;
    e_sname_eng.Properties.MaxLength := fieldbyname('OP_SNAME_ENG').DataSize-1;;
    cb_sex.Properties.MaxLength := fieldbyname('OP_SEX').DataSize-1;;
    e_alias_name.Properties.MaxLength := fieldbyname('OP_ALIAS_NAME').DataSize-1;;
    e_nick_name.Properties.MaxLength := fieldbyname('OP_NICK_NAME').DataSize-1;;
    e_father_name.Properties.MaxLength := fieldbyname('OP_FATHER_NAME').DataSize-1;;
    e_mother_name.Properties.MaxLength := fieldbyname('OP_MOTHER_NAME').DataSize-1;;
    cb_bld_grp.Properties.MaxLength := fieldbyname('OP_BLD_GRP').DataSize-1;;
    cb_bld_rh.Properties.MaxLength := fieldbyname('OP_BLD_RH').DataSize-1;;

    e_birth.Date := fieldbyname('OP_BIRTH').AsDateTime;
    e_reli_cd.Properties.MaxLength := fieldbyname('PB_RELI_CD').DataSize-1;;

    e_natl_cd.Properties.MaxLength := fieldbyname('PB_NATL_CD').DataSize-1;;

    e_occp_cd.Properties.MaxLength := fieldbyname('PB_OCCP_CD').DataSize-1;;


    eb_mry_sts.Properties.MaxLength := fieldbyname('OP_MRY_STS').DataSize-1;;
    e_race_cd.Properties.MaxLength := fieldbyname('PB_RACE_CD').DataSize-1;;
    em_car_licence_no.Properties.MaxLength := fieldbyname('OP_CAR_LICENCE_NO').DataSize-1;;
    em_other1.Properties.MaxLength := fieldbyname('OP_OTHER_NO').DataSize-1;;
    em_passport_no.Properties.MaxLength := fieldbyname('OP_PASSPORT_NO').DataSize-1;;
    em_other2.Properties.MaxLength := fieldbyname('OP_OTHER_NO1').DataSize-1;;
    e_id_home.Properties.MaxLength := fieldbyname('OP_ID_HOME').DataSize-1;;
    mm_addr.Properties.MaxLength := fieldbyname('OP_ADDR').DataSize-1;;
    be_street.Properties.MaxLength := fieldbyname('PB_STREET_DES').DataSize-1;;
    e_post_cd.Properties.MaxLength := fieldbyname('PB_POST_CD').DataSize-1;;
    e_tel.Properties.MaxLength := fieldbyname('OP_TEL').DataSize-1;;

    e_card_dep_cd.Properties.MaxLength := fieldbyname('OP_DEP_CD').DataSize-1;;

    e_op_card_date.Date := fieldbyname('OP_CARD_DATE').AsDateTime;
    e_dep_cd.Properties.MaxLength := fieldbyname('OP_HIS_DEP_CD').DataSize-1;;
    e_ar_cd.Properties.MaxLength := fieldbyname('AR_CODE').DataSize-1;;
    e_drug_reaction.Properties.MaxLength := fieldbyname('OP_ALLERGY').DataSize-1;;

    e_food_reaction.Properties.MaxLength := fieldbyname('OP_FOOD').DataSize-1;;
    e_email.Properties.MaxLength := fieldbyname('OP_EMAIL').DataSize-1;;
    e_right_cd.Properties.MaxLength := fieldbyname('FN_PAY_CD').DataSize-1;;
    e_opinion_right_cd.Properties.MaxLength := fieldbyname('FN_PAY_CD2').DataSize-1;;
    e_new_right_cd.Properties.MaxLength := fieldbyname('FN_PAY_CD3').DataSize-1;;
    e_ref_name.Properties.MaxLength := fieldbyname('OP_REF_NAME').DataSize-1;;
    e_ref_addr1.Properties.MaxLength := fieldbyname('OP_REF_ADDR1').DataSize-1;;
    e_ref_addr2.Properties.MaxLength := fieldbyname('OP_REF_ADDR2').DataSize-1;;
    e_ref_tel.Properties.MaxLength := fieldbyname('OP_REF_TEL').DataSize-1;;
    e_id_home1.Properties.MaxLength := fieldbyname('OP_ID_HOME1').DataSize-1;;
    mm_addr1.Properties.MaxLength := fieldbyname('OP_ADDR1').DataSize-1;;
    be_street_des1.Properties.MaxLength := fieldbyname('PB_STREET_DES1').DataSize-1;;

    e_tel1.Properties.MaxLength := fieldbyname('OP_TEL1').DataSize-1;;

    e_sounddex.Properties.MaxLength := fieldbyname('OP_SOUNDDEX').DataSize-1;;
    e_hn.Properties.MaxLength := fieldbyname('OP_HN').DataSize-1;;
    e_local_hn.Properties.MaxLength := fieldbyname('OP_HN_LOCAL').DataSize-1;;

    e_ctry_cd.Properties.MaxLength := fieldbyname('PB_CTRY_CD').DataSize-1;;


    e_prov_cd.Properties.MaxLength := fieldbyname('PB_PROV_CD').DataSize-1;;


    e_ampr_cd.Properties.MaxLength := fieldbyname('PB_AMPR_CD').DataSize-1;;


    e_dist_cd.Properties.MaxLength := fieldbyname('PB_DIST_CD').DataSize-1;


    e_ctry_cd1.Properties.MaxLength := fieldbyname('PB_CTRY_CD1').DataSize-1;


    e_prov_cd1.Properties.MaxLength := fieldbyname('PB_PROV_CD1').DataSize-1;


    e_ampr_cd1.Properties.MaxLength := fieldbyname('PB_AMPR_CD1').DataSize-1;


    e_dist_cd1.Properties.MaxLength := fieldbyname('PB_DIST_CD1').DataSize-1;


    e_post_cd1.Properties.MaxLength := fieldbyname('PB_POST_CD1').DataSize-1;
  end; }
end;

procedure TNewHNFrame.DataQuary(Edit: TcxTextEdit; FieldValue: string);
begin
  //Edit.Text := fieldbyname('PB_PFX_DES').AsString;
end;

function TNewHNFrame.HNEDITSave: boolean;
var
  FNew_Sts, s: string;
  op_disease_sts, Thai_sts: string;
begin

  case cb_disease.ItemIndex of
    0: begin
         op_disease_sts := '';
       end;
    1: begin
         op_disease_sts := 'T';
       end;
    2: begin
         op_disease_sts := 'D';
       end;
  end;


  if rb_thai.Checked then
    Thai_sts := 'THAI'
  else
    Thai_sts := 'FOREIGN';

  s :=  'update opm_pt set '+
        'pb_race_cd='+QtdStrNull(e_race_cd.Text)+
        'pb_pfx_des='+QtdStrNull(e_pfx.Text)+
        'op_name='+QtdStrNull(e_name.Text)+
        'op_sname='+QtdStrNull(e_sname.Text)+
        'op_name_eng='+QtdStrNull(e_name_eng.Text)+

        'op_sname_eng='+QtdStrNull(e_sname_eng.Text)+
        'op_alias_name='+QtdStrNull(e_alias_name.Text)+
        'op_nick_name='+QtdStrNull(e_nick_name.Text)+
        //'pb_dep_cd='+QtdStrNull(e_card_dep_cd.Text)+
        'op_bld_rh='+QtdStrNull(cb_bld_rh.Text)+

        'op_bld_grp='+QtdStrNull(cb_bld_grp.Text)+
        'op_id_no='+QtdStrNull(cuttext(em_id_no.Text))+
        'op_ssn_no='+QtdStrNull(cuttext(em_ssn_no.Text))+
        'op_id30_no='+QtdStrNull(em_id30_no.Text)+
        'op_passport_no='+QtdStrNull(em_passport_no.Text)+

        'op_car_licence_no='+QtdStrNull(em_car_licence_no.Text)+
        'op_other_no='+QtdStrNull(em_other2.Text)+
        'op_other_no1='+QtdStrNull(em_other1.Text)+
        'op_birth='+QtdBDMY_WO_TIME(e_birth.Date)+
        'op_sex='+QtdStrNull(cb_sex.Text)+

        'op_mry_sts='+QtdStrNull(eb_mry_sts.Text)+
        'pb_natl_cd='+QtdStrNull(e_natl_cd.Text)+
        'pb_reli_cd='+QtdStrNull(e_reli_cd.Text)+
        'pb_occp_cd='+QtdStrNull(e_occp_cd.Text)+
        'op_addr='+QtdStrNull(string(mm_addr.Lines.GetText))+

        'pb_dist_cd='+QtdStrNull(e_dist_cd.Text)+
        'pb_ampr_cd='+QtdStrNull(e_ampr_cd.Text)+
        'pb_prov_cd='+QtdStrNull(e_prov_cd.Text)+
        'pb_ctry_cd='+QtdStrNull(e_ctry_cd.Text)+
        'pb_post_cd='+QtdStrNull(e_post_cd.Text)+

        'op_tel='+QtdStrNull(e_tel.Text)+
        'op_ref_name='+QtdStrNull(e_ref_name.Text)+
        'op_ref_addr1='+QtdStrNull(e_ref_addr1.Text)+

        'op_ref_addr2='+QtdStrNull(e_ref_addr2.Text)+
        'op_ref_tel='+QtdStrNull(e_ref_tel.Text)+
        //'op_carder_cd='+QtdStrNull(e_card_dep_cd.Text)+
        //'op_card_date='+QtdBDMY_WO_TIME(e_op_card_date.Date)+
        //'op_card_dep='+QtdStrNull(e_dep_cd.Text)+
        
        //'op_add_sts='+QtdStrNull(e_name_eng.Text)+
        'ar_code='+QtdStrNull(e_ar_cd.Text)+
        //'an='+QtdStrNull(e_name_eng.Text)+
        'pb_em_cd='+QtdStr(e_cmp_cd.Text)+  //บริษัทที่ทำงาน
        //'op_disc_perc='+QtdStrNull(e_name_eng.Text)+
        //'ip_disc_perc='+QtdStrNull(e_name_eng.Text)+
        //'op_servchr_perc='+QtdStrNull(e_name_eng.Text)+
        //'ip_servchr_perc='+QtdStrNull(e_name_eng.Text)+

        //'ad_sts='+QtdStrNull(e_name_eng.Text)+
        
        //'op_card_sts='+QtdStrNull(e_name_eng.Text)+
        //'card_cancel_user='+QtdStrNull(e_name_eng.Text)+
        'op_allergy='+QtdStrNull(e_drug_reaction.Text)+
        'op_food='+QtdStrNull(e_food_reaction.Text)+
        //'op_disease_sts='+QtdStrNull(e_name_eng.Text)+
        //'op_memo='+QtdStrNull(e_name_eng.Text)+
        //'op_new_type='+QtdStrNull(e_name_eng.Text)+
        //'op_new_type_dr='+QtdStrNull(e_name_eng.Text)+

        'op_sounddex='+QtdStrNull(e_sounddex.Text)+
        'op_thai_sts='+QtdStrNull(Thai_sts)+
        //'op_memo2='+QtdStrNull(e_name_eng.Text)+
        'fn_pay_cd='+QtdStrNull(e_right_cd.Text)+
        'fn_pay_cd2='+QtdStrNull(e_opinion_right_cd.Text)+
        'fn_pay_cd3='+QtdStrNull(e_new_right_cd.Text)+

        //'op_allergy_memo='+QtdStrNull(e_name_eng.Text)+
        'pb_street_des='+QtdStrNull(be_street.Text)+
        'op_email='+QtdStrNull(e_email.Text)+
        'op_addr1='+QtdStrNull(string(mm_addr1.Lines.GetText))+
        'pb_dist_cd1='+QtdStrNull(e_dist_cd1.Text)+

        'pb_ampr_cd1='+QtdStrNull(e_ampr_cd1.Text)+
        'pb_prov_cd1='+QtdStrNull(e_prov_cd1.Text)+
        'pb_ctry_cd1='+QtdStrNull(e_ctry_cd1.Text)+
        'pb_post_cd1='+QtdStrNull(e_post_cd1.Text)+''+
        'op_tel1='+QtdStrNull(e_tel1.Text)+
        'op_father_name='+QtdStrNull(e_father_name.Text)+
        'op_mother_name='+QtdStrNull(e_mother_name.Text)+
        'op_id_home='+QtdStrNull(e_id_home.Text)+
        'op_id_home1='+QtdStrNull(e_id_home1.Text)+
        'pb_street_des1='+QtdStrNull(be_street_des1.Text)+

        'checkup_id='+QtdStrNull(e_checkup_id.Text)+

        'op_disease_sts='+QtdStrNull(op_disease_sts)+
        'pb_user_last='+QtdStrNull(FUserLast)+
        //'op_non_birth='+QtdStrNull(e_name_eng.Text)+
        'pb_user_now='+QtdStrNull(frmLogin.e_user.Text, ' ')+
        //'pb_user_now='+QtdStrNull(frmLogin.e_user.Text, ' ')+
        'where op_hn='+QuotedStr(e_hn.Text);
  try
    cds_datachange.RemoteServer := dm_master.socket_conn;
    cds_datachange.ProviderName := 'dsp_cmd';
    cds_datachange.CommandText := s;
    cds_datachange.DataRequest(cds_datachange.CommandText);
    //cds_datachange.close;
    {cds_datachange.CommandText := 'select op_hn from opt_visit where op_hn='+
      QtdStr(e_hn.Text, ' and pb_cmp_cd=''')+user.pb_cmp+'''';
    cds_datachange.Data := cds_datachange.DataRequest(cds_datachange.CommandText);
    cds_datachange.close;

    if cds_datachange.IsEmpty then
    begin
      FNew_Sts := opm_pt_op_new_type_new;
    end
    else
    begin
      FNew_Sts := opm_pt_op_new_type_old;
    end;}

    s := 'update opm_pt_local set '+
          'pb_user_last=pb_user_now, '+
          'pb_user_now='+QtdStrNull(frmLogin.e_user.Text)+
          'op_dep_cd='+QtdStrNull(e_card_dep_cd.Text)+
          'op_card_date='+QtdBDMY_WO_TIME(e_op_card_date.Date)+
          'op_his_dep_cd='+QtdStrNull(e_dep_cd.Text, ' where op_hn_local=')+
          //'op_new_sts='+QtdStr(FNew_Sts, ' ')+
          QtdStr(e_local_hn.Text, ' and op_hn=')+
          QtdStr(e_hn.Text, ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');
          
          //'where pb_cmp_cd='+QtdStr(user.pb_cmp,' and op_hn=')+
          //QtdStr(e_hn.Text, ' and op_hn_local=')+QtdStr(e_local_hn.Text, '');

    cds_datachange.CommandText := s;
    cds_datachange.DataRequest(cds_datachange.CommandText);
    SaveImage(GobalHN);
    //MessageDlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
    if siLang1.ActiveLanguage=1 then
      MessageDlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0)
    else
      MessageDlg('Save complete', mtInformation, [mbOK], 0);

    result := true;
  except
    result := false;
  end;
end;

procedure TNewHNFrame.ApplicationEvents1Message(var Msg: tagMSG;
  var Handled: Boolean);
var
  zDelta: integer;  
begin
  if not FActived then
    exit;
    
  case Msg.message of
    WM_MOUSEWHEEL: begin

                     zDelta := HIWORD(Msg.wParam);
                     if zDelta>120 then
                     begin
                       p_newpatient.VertScrollBar.Position := p_newpatient.VertScrollBar.Position+8;
                     end
                     else
                     if zDelta=120 then
                     begin
                       p_newpatient.VertScrollBar.Position := p_newpatient.VertScrollBar.Position-8;
                       //Label31.Caption := inttostr(zDelta);
                     end;
                   end;
  end;
end;

procedure TNewHNFrame.ApplicationEvents1Activate(Sender: TObject);
begin
  FActived := true;
end;

procedure TNewHNFrame.ApplicationEvents1Deactivate(Sender: TObject);
begin
    FActived := false;
end;

procedure TNewHNFrame.DoTranfer;
begin
  // Do not thing
end;

procedure TNewHNFrame.ac_disableExecute(Sender: TObject);
begin
  //if not ShowingForm then
    //exit;
  at_new_urgent_hn.Enabled := false;
  at_new_hn.Enabled := false;
  at_non_hn.Enabled := false;
  at_cancel_hn.Enabled := false;
  at_edit_hn.Enabled := false;
  at_save_hn.Enabled := false;
end;

procedure TNewHNFrame.ac_initExecute(Sender: TObject);
begin
  //if not ShowingForm then
    //exit;
  at_new_urgent_hn.Enabled := true;
  at_new_hn.Enabled := true;
  at_non_hn.Enabled := true;
  at_cancel_hn.Enabled := false;
  at_edit_hn.Enabled := true;
  at_save_hn.Enabled := false;
end;

procedure TNewHNFrame.SetAppointmentStatus(const Value: boolean);
begin
  FAppointmentStatus := Value;
  if Value then
  begin
    l_appointment.Caption := 'Appointment';
  end
  else
  begin
    l_appointment.Caption := '';
  end;
end;

procedure TNewHNFrame.SetFaceStatus(const Value: TPictureStatus);
begin
  FFaceStatus := Value;
end;

procedure TNewHNFrame.SetGobalHN(const Value: string);
begin
  FGobalHN := Value;
end;

procedure TNewHNFrame.SetHN(const Value: string);
begin

end;

procedure TNewHNFrame.SetIDBackStatus(const Value: TPictureStatus);
begin
  FIDBCackStatus := Value;
end;

procedure TNewHNFrame.SetIDFrontStatus(const Value: TPictureStatus);
begin
  FIDFrontStatus := Value;
end;

procedure TNewHNFrame.SetImageFlag(const Value: boolean);
begin
  FImageFlag := Value;
end;

procedure TNewHNFrame.SetImageFlag_card(const Value: boolean);
begin
  FImageFlag_card := Value;
end;

procedure TNewHNFrame.SetImageFlag_card_back(const Value: boolean);
begin
  FImageFlag_card_back := Value;
end;

procedure TNewHNFrame.SetLocalHN(const Value: string);
begin
  FLocalHN := Value;
end;

procedure TNewHNFrame.SetShowingForm(const Value: boolean);
begin
  FShowingForm := Value;
end;

procedure TNewHNFrame.b_captureClick(Sender: TObject);
var
  SysDev: TSysDevEnum;
  JpegImage: TJPEGImage;
begin
  SysDev := TSysDevEnum.Create(CLSID_VideoInputDeviceCategory);
  try
    if SysDev.CountFilters = 0 then
    begin
      MessageDlg('ไม่มีอุปกรณ์ถ่ายภาพ', mtError, [mbOK], 0);
      exit;
    end;
  finally
    SysDev.Free;
  end;
  frmCapture := TfrmCapture.Create(self);
  try
    if frmCapture.ShowModal=id_ok then
    begin
      try
        JpegImage := SmoothResizeBitmap2Jpeg(frmCapture.PicAccept[frmCapture.ACount].Bitmap, 500);
        if JpegImage<>nil then
        begin
          cimg_id_image.Picture.Assign(JpegImage);
          FaceStatus := psChange;
        end;
      finally
        if JpegImage<>nil then
        begin
          FreeAndNil(JpegImage);
          ImageFlag := true;
        end;
      end;
    end;
  finally
    frmCapture.Free;
  end;
end;

procedure TNewHNFrame.b_cap_savepictureClick(Sender: TObject);
var
  J: TJPEGImage;
  B: TBitmap;
begin
  if opd_dialog.Execute then
  begin
    if UpperCase(ExtractFileExt(opd_dialog.FileName))='.BMP' then
    begin
      if rb_front.Checked then
      begin
        {try
          B := TBitmap.Create;
          B.LoadFromFile(opd_dialog.FileName);
          J := TJPEGImage.Create;
          J.CompressionQuality := 80;
          J.Performance := jpBestQuality;
          J.Assign(B);
          cimg_card_image.Picture.Assign(J);
        finally
          J.Free;
          B.Free;
        end;}

        {B := TBitmap.Create;
        B.LoadFromFile(opd_dialog.FileName);
        if b.Width>500 then
        begin
          J := SmoothJpeg(B, 500);
        end
        else
        begin
          J := TJPEGImage.Create;
          J.CompressionQuality := 80;
          J.Performance := jpBestQuality;
          J.Assign(Temp);
          J.Compress;
        end;
        }
        try
          J := SmoothResizeBitmapFile2Jpeg(opd_dialog.FileName);
          if J<>nil then
          begin
            cimg_id_image.Picture.Assign(J);
            IDFrontStatus := psChange;
            ImageFlag_card := true;
          end;
        finally
          if J<>nil then
            FreeAndNil(J);
        end;
      end;
      if rb_back.Checked then
      begin
        {try
          B := TBitmap.Create;
          B.LoadFromFile(opd_dialog.FileName);
          J := TJPEGImage.Create;
          J.CompressionQuality := 80;
          J.Performance := jpBestQuality;
          J.Assign(B);
          cimg_card_back_image.Picture.Assign(J);
        finally
          J.Free;
          B.Free;
        end;
        IDBackStatus := psChange;
        ImageFlag_card_back := true;}
        try
          J := SmoothResizeBitmapFile2Jpeg(opd_dialog.FileName);
          if J<>nil then
          begin
            cimg_id_image.Picture.Assign(J);
            IDBackStatus := psChange;
            ImageFlag_card_back := true;
          end;
        finally
          if J<>nil then
            FreeAndNil(J);
        end;
      end;
    end
    else
    if UpperCase(ExtractFileExt(opd_dialog.FileName))='.JPG' then
    begin
      try
        {J := TJPEGImage.Create;
        J.LoadFromFile(opd_dialog.FileName);
        J.CompressionQuality := 80;
        J.Performance := jpBestQuality;}
        if rb_front.Checked then
        begin
          try
            J := SmoothResizeJpegFile2Jpeg(opd_dialog.FileName);
            if J<>nil then
            begin
              cimg_card_image.Picture.Assign(J);
              IDFrontStatus := psChange;
              ImageFlag_card := true;
            end;
          finally
            if J<>nil then
              FreeAndNil(J);
          end;
          {cimg_card_image.Picture.Assign(J);
          IDFrontStatus := psChange;
          ImageFlag_card := true;}
        end
        else
        begin
          try
            J := SmoothResizeJpegFile2Jpeg(opd_dialog.FileName);
            if J<>nil then
            begin
              cimg_card_back_image.Picture.Assign(J);
              IDBackStatus := psChange;
              ImageFlag_card_back := true;
            end;
          finally
            if J<>nil then
              FreeAndNil(J);
          end;
          {cimg_card_back_image.Picture.Assign(J);
          IDBackStatus := psChange;
          ImageFlag_card_back := true;}
        end;
      finally
        B.Free;
      end;
    end;
  end;
end;

procedure TNewHNFrame.b_id_savepictureClick(Sender: TObject);
var
  J, J1: TJPEGImage;
  B: TBitmap;
  Temp: TBitmap;

//function Smooth(OldBMP: TBitmap): TBitmap;
//var
  //Temp: TBitmap;
begin
  if opd_dialog.Execute then
  begin
    ImageFlag := true;
    if UpperCase(ExtractFileExt(opd_dialog.FileName))='.BMP' then
    begin
      try
        {B := TBitmap.Create;
        B.LoadFromFile(opd_dialog.FileName);
        if b.Width>500 then
        begin
          J := SmoothJpeg(B, 500);
        end
        else
        begin
          J := TJPEGImage.Create;
          J.CompressionQuality := 80;
          J.Performance := jpBestQuality;
          J.Assign(Temp);
          J.Compress;
        end;
        }
        J := SmoothResizeBitmapFile2Jpeg(opd_dialog.FileName);
        if J<>nil then
        begin
          cimg_id_image.Picture.Assign(J);
          FaceStatus := psChange;
        end;
      finally
        if J<>nil then
          FreeAndNil(J);
      end;
    end
    else
    if UpperCase(ExtractFileExt(opd_dialog.FileName))='.JPG' then
    begin
      try
        {J := TJPEGImage.Create;
        B := TBitmap.Create;
        //J.CompressionQuality := 80;
        //J.Performance := jpBestQuality;
        J.LoadFromFile(opd_dialog.FileName);
        //J.Compress;
        B.Assign(J);}
        J := SmoothResizeJpegFile2Jpeg(opd_dialog.FileName);
        if J<>nil then
        begin
          cimg_id_image.Picture.Assign(J);
          FaceStatus := psChange;
        end;
      finally
        if J<>nil then
          FreeAndNil(J);
      end;
    end;
  end;
end;

procedure TNewHNFrame.b_printopdClick(Sender: TObject);
var
  S: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(e_name.Text)='' then
  begin
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่ชื่อก่อน')
    else
      showmessage('Request Name');
    e_name.SetFocus;
    exit;
  end;

  if trim(e_sname.Text)='' then
  begin
    if siLang1.ActiveLanguage=1 then
      showmessage('ต้องใส่นามสกุลก่อน')
    else
      showmessage('Request Surname');
    e_sname.SetFocus;
    exit;
  end;

  if trim(e_sounddex.Text)='' then   
    e_sounddex.Text := Soundex(e_name.Text, e_sname.Text);

  s := 'select a.*, '''+e_hospital.Text+''' as op_cmp_des, '''+mm_ages.Text+
       ''' as op_ages from prt_reg_opd a where a.pb_cmp_cd='''+user.pb_cmp_cd+
       ''' and a.pt_op_hn='''+e_hn.Text+'''';
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.AFile := pchAR(path+F_REPORT_PATH+'reg_opd.rtm');
  if cb_preview.Checked then
    PRT.DeviceType := Pchar('Screen')
  else
    PRT.DeviceType := Pchar('Printer');
  PRT.command_str1 := PCHAR(S);
  PRT.caption := pchar(PRT.AFile);
  PRT.PRT := pchar('REG01_PRT');
  dm_prinserver.PrintServerReg(MISC, PRT, e_hn.Text, MainFrm.bb_option.Down);
end;

procedure TNewHNFrame.b_scan_idClick(Sender: TObject);
var
  ScanInfo: TScanInfo;
begin
  if not Scanner.IsConfigured then
  begin
      ShowMessage('A scanner is not configured on your computer');
      Exit;
  end;
  FillChar(ScanInfo, SizeOf(ScanInfo), 0);
  try
    ScanInfo.MultiPage := False;
    Self.Enabled := False;
    try
      Scanner.OpenSource;
      {$Warnings off}
      Scanner.AcquireWithSourceOpen(OnAcquire, LongInt(@ScanInfo));
      {$Warnings on}
    finally
      Scanner.CloseSource;
    end;
  finally
    Self.Enabled := true;
  end;
end;

procedure TNewHNFrame.b_scan_setupClick(Sender: TObject);
begin
  Scanner.SelectScanner;
end;


procedure TNewHNFrame.cxButton48Click(Sender: TObject);
var
  S, A: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  //s := 'select a.*, '''+e_hospital.Text+''' as op_cmp_des, '''+mm_ages.Text+''' as op_ages from prt_reg_opd a where a.pb_cmp_cd='''+user.pb_cmp+''' and a.pt_op_hn='''+e_hn.Text+'''';
  {MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.AFile := pchAR(path+F_REPORT_PATH+'reg_opd.rtm');
  if cb_preview.Checked then
    PRT.DeviceType := Pchar('Printer')
  else
    PRT.DeviceType := Pchar('Screen');
  PRT.command_str1 := PCHAR(S);
  PRT.caption := pchar(PRT.AFile);
  PRT.PRT := pchar('REG01_PRT');}
  
  //dm_prinserver.PrintServer(MISC, PRT, MainFrm.bb_option.Down);
  MISC.App := Application;
  MISC.RemoteServer := dm_master.socket_conn;
  if FileExists(path+F_REPORT_PATH+'reg_opd_new_con.rtm') then
  begin
    PRT.AFile := pchAR(path+F_REPORT_PATH+'reg_opd_new_con.rtm');
  end
  else
  begin
    PRT.AFile := pchAR('');
  end;
  
  if cb_preview.Checked then
    PRT.DeviceType := Pchar('Screen')
  else
    PRT.DeviceType := Pchar('Printer');

  PRT.caption := pchar(PRT.AFile);
  PRT.PRT := pchar('REG01_PRT');
  s := e_pfx.Text+' '+E_NAME.Text+' '+E_SNAME.Text;
  A := mm_ages.Text;
  S := 'select '''+S+''' as ptname, '''+A+''' as Ages, '''+
       e_local_hn.Text+''' as LHN, '''+e_right.Text+''' as right from opm_pt where op_hn='''+e_hn.Text+'''';
  PRT.command_str1 := PCHAR(S);
  dm_prinserver.PrintServer(MISC, PRT, MainFrm.bb_option.Down);
end;  

procedure TNewHNFrame.cxGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Sdate, Endate: tdatetime;
begin

  Sdate := StrToDate(FormatDateTime('dd/mm/yyyy',AViewInfo.GridRecord.Values[1]));
  endate := StrToDate(FormatDateTime('dd/mm/yyyy',AViewInfo.GridRecord.Values[2]));

  if (endate < dm_master.GetDateTime) then
    begin
      ACanvas.Font.Color :=  clRed;
    end;

    ACanvas.Canvas.FillRect(AViewInfo.Bounds);
end;

procedure TNewHNFrame.at_defExecute(Sender: TObject);
begin
  cb_tranfer.Checked := true;
  //DoAdd(rgHNHurry);
  e_name.Text := DefaultHN.NAME;
  e_sname.Text := DefaultHN.SNAME;
  cb_sex.ItemIndex := 0;
  e_pfx.Text := DefaultHN.PFX;
  e_reli_cd.Text := DefaultHN.RELI;
  e_reli_cd.ExitControl;
  eb_mry_sts.ItemIndex := 3;
  cb_bld_rh.ItemIndex := 2;
  cb_bld_grp.ItemIndex := 4;
  e_natl_cd.Text := DefaultHN.NATION;
  e_natl_cd.ExitControl;
  e_occp_cd.Text := DefaultHN.OCCP;
  e_occp_cd.ExitControl;
  e_race_cd.Text := DefaultHN.RACE;
  e_race_cd.ExitControl;
  e_birth.Date := dm_master.GetDateTime;
  me_date.Text := e_birth.Text;
  e_dep_cd.Text := user.pb_dep_cd;//'352';
  e_dep_cd.ExitControl;
  mm_addr.Text := DefaultHN.Address;
  e_right_cd.Text := DefaultHN.rigth;
  e_right_cd.ExitControl;
  be_street.Text := DefaultHN.street;
  e_ctry_cd.Text := DefaultHN.ctry;
  e_ctry_cd.ExitControl;
  e_ctry_cdExit(nil);
  e_prov_cd.Text := DefaultHN.prov;
  e_prov_cd.ExitControl;
  e_prov_cdExit(nil);
  e_ampr_cd.Text := DefaultHN.ampr;
  e_ampr_cd.ExitControl;
  e_ampr_cdExit(nil);
  e_dist_cd.Text := DefaultHN.dist;
  e_dist_cd.ExitControl;
  e_card_dep_cd.Text := user.pb_dep_cd; //'352';
  e_card_dep_cd.ExitControl;
  e_pfx.SetFocus;

end;

procedure TNewHNFrame.FTPShowPicture;
var
  P: TJPEGImage;
  PSStatus: TPictureStatus;
  X: TPicture;
begin
  {X := TPicture.Create;
  try
    P := dmPicture.GetFace(User.pb_cmp_cd, HN, PSStatus);
    FaceStatus := PSStatus;
    if PSStatus=psNotChange then
    begin
      cimg_id_image.Picture.Assign(P);
      P.Free;
    end
    else
    begin
      cimg_id_image.Picture.Assign(X);
    end;

    P := dmPicture.GetFront(User.pb_cmp_cd, HN, PSStatus);
    IDFrontStatus := PSStatus;
    if PSStatus=psNotChange then
    begin
      cimg_card_image.Picture.Assign(P);
      P.Free;
    end
    else
    begin
      cimg_card_image.Picture.Assign(X);
    end;

    P := dmPicture.GetBack(User.pb_cmp_cd, HN, PSStatus);
    IDBackStatus := PSStatus;
    if PSStatus=psNotChange then
    begin
      cimg_card_back_image.Picture.Assign(P);
      P.Free;
    end
    else
    begin
      cimg_card_back_image.Picture.Assign(X);
    end;
  finally
    X.Free;
  end;}
end;

procedure TNewHNFrame.FurtureHN;
var
  S: string;
begin
  S := 'select pb_run_no, pb_run_yr from pbm_ctrl_detail where pb_run_cd=''HN_KHS'' and pb_cmp_cd='+
    QtdStr(user.pb_cmp_cd, '');
  cds_check.Data := cds_check.DataRequest(s);
  //l_furture_hn.Caption := cds_check.FieldByName('pb_run_yr').AsString+
  //                        Generate(cds_check.FieldByName('pb_run_no').AsInteger, 6);

  {$IFDEF SERIAL}
  l_furture_hn.Caption := inttostr(cds_check.FieldByName('pb_run_no').AsInteger);
  {$ENDIF}

  {$IFDEF PARALEL}
  l_furture_hn.Caption := cds_check.FieldByName('pb_run_yr').AsString+
                          Generate(cds_check.FieldByName('pb_run_no').AsInteger, 6);
  {$ENDIF}
  cds_check.Close;
end;

procedure TNewHNFrame.e_nameEnter(Sender: TObject);
begin
  if (FRegClient=rgHNHurry) or (FRegClient=rgHNADD) then
  begin
    cb_sex.Text := e_sex.Text;
  end;
end;

procedure TNewHNFrame.at_pasteExecute(Sender: TObject);
begin
  {if not e_pfx.Enabled then
  begin
    MessageDlg('ข้อมูลยังไม่มีการเพิ่มเติม', mtWarning, [mbOK], 0);
    Exit;
  end;}
  FrmCopyPaste := TFrmCopyPaste.Create(Self);
  try
    //with  FrmCopyPaste do
    //begin
      if FrmCopyPaste.ShowModal=id_ok then
      begin
        //e_local_hn.Text;
        if FRegClient=rgNOHN then
        begin
          DoAdd(rgNOHN);
        end
        else
          DoAdd(rgHNADD);
        GetDataA(FrmCopyPaste.e_local_hn.Text);
        e_local_hn.Text := '';
        //e_name.Text := '';
        //e_sname.Text := '';
        //e_name_eng.Text := '';
        //e_sname_eng.Text := '';
        //e_sounddex.Text := '';
      end;
    //end
  finally
    FrmCopyPaste.Free;
  end;
end;

procedure TNewHNFrame.GetDataA(LHN: string);
var
  cmp: string;
begin
  with dm_reg.cds_reg_edit do
  begin
    cmp := 'select a.*, b.* from opm_pt_local a '+
           'left join opm_pt b on(b.op_hn=a.op_hn) '+
           'where a.OP_HN_LOCAL='+QtdStr(LHN, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');
//    cmp := 'select a.*, b.* from opm_pt_local a '+
//           'left join opm_pt b on(b.op_hn=a.op_hn) '+
//           'where a.OP_HN_LOCAL='+QtdStr(LHN, ' and a.pb_cmp_cd=')+QtdStr(CompanyCode, '');
    LocalHN := LHN;
    Data := DataRequest(cmp);
    rb_thai.Checked := fieldbyname('OP_THAI_STS').AsString='THAI';
    rb_FOREIGN.Checked := fieldbyname('OP_THAI_STS').AsString='FOREIGN';
    e_pfx.Text  := fieldbyname('PB_PFX_DES').AsString;
    e_name.Text := fieldbyname('OP_NAME').AsString;
    e_sname.Text := fieldbyname('OP_SNAME').AsString;
    e_name_eng.Text := fieldbyname('OP_NAME_ENG').AsString;
    e_sname_eng.Text := fieldbyname('OP_SNAME_ENG').AsString;
    cb_sex.Text := fieldbyname('OP_SEX').AsString;
    e_alias_name.Text := fieldbyname('OP_ALIAS_NAME').AsString;
    e_nick_name.Text := fieldbyname('OP_NICK_NAME').AsString;
    e_father_name.Text := fieldbyname('OP_FATHER_NAME').AsString;
    e_mother_name.Text := fieldbyname('OP_MOTHER_NAME').AsString;
    cb_bld_grp.Text := fieldbyname('OP_BLD_GRP').AsString;
    cb_bld_rh.Text := fieldbyname('OP_BLD_RH').AsString;

    cb_select_ages.ItemIndex := 0;
    e_birth.Date := fieldbyname('OP_BIRTH').AsDateTime;
    e_birthExit(nil);
    me_date.Text := e_birth.Text;
    e_reli_cd.Text := trim(fieldbyname('PB_RELI_CD').AsString);
    e_reli_cd.ExitControl;

    e_natl_cd.Text := trim(fieldbyname('PB_NATL_CD').AsString);
    e_natl_cd.ExitControl;

    e_occp_cd.Text := trim(fieldbyname('PB_OCCP_CD').AsString);
    e_occp_cd.ExitControl;

    eb_mry_sts.Text := fieldbyname('OP_MRY_STS').AsString;
    e_race_cd.Text := trim(fieldbyname('PB_RACE_CD').AsString);
    e_race_cd.ExitControl;
    em_id_no.EditText := ConvertTextStr(fieldbyname('OP_ID_NO').AsString);
    em_ssn_no.EditText := ConvertTextStr(fieldbyname('OP_SSN_NO').AsString);

    em_car_licence_no.Text := fieldbyname('OP_CAR_LICENCE_NO').AsString;
    em_other1.Text := fieldbyname('OP_OTHER_NO').AsString;
    em_id30_no.EditText := fieldbyname('OP_ID30_NO').AsString;
    em_passport_no.Text := fieldbyname('OP_PASSPORT_NO').AsString;
    em_other2.Text := fieldbyname('OP_OTHER_NO1').AsString;
    e_id_home.Text := fieldbyname('OP_ID_HOME').AsString;
    mm_addr.Text := fieldbyname('OP_ADDR').AsString;
    be_street.Text := fieldbyname('PB_STREET_DES').AsString;
    e_post_cd.Text := fieldbyname('PB_POST_CD').AsString;
    e_tel.Text := fieldbyname('OP_TEL').AsString;

    e_card_dep_cd.Text := trim(fieldbyname('OP_DEP_CD').AsString);
    e_card_dep_cd.ExitControl;
    
    e_op_card_date.Date := fieldbyname('OP_CARD_DATE').AsDateTime;
    e_dep_cd.Text := trim(fieldbyname('OP_HIS_DEP_CD').AsString);
    e_dep_cd.ExitControl;
    e_ar_cd.Text := trim(fieldbyname('AR_CODE').AsString);


    e_cmp_cd.Text := trim(fieldbyname('PB_EM_CD').AsString);//บริษัทที่ทำงาน
    e_cmp_cd.ExitControl;
    call_insur_code(e_cmp_cd.Text);//บริษัทประกันที่ผูกกับบริษัทที่ทำงาน

    e_checkup_id.Text := trim(fieldbyname('checkup_id').AsString);//เลขที่ใบ checkup

    e_drug_reaction.Text := fieldbyname('OP_ALLERGY').AsString;

    e_food_reaction.Text := fieldbyname('OP_FOOD').AsString;
    e_email.Text := fieldbyname('OP_EMAIL').AsString;
    e_right_cd.Text := trim(fieldbyname('FN_PAY_CD').AsString);
    e_right_cd.ExitControl;
    e_opinion_right_cd.Text := trim(fieldbyname('FN_PAY_CD2').AsString);
    e_opinion_right_cd.ExitControl;
    e_new_right_cd.Text := trim(fieldbyname('FN_PAY_CD3').AsString);
    e_new_right_cd.ExitControl;
    e_ref_name.Text := fieldbyname('OP_REF_NAME').AsString;
    e_ref_addr1.Text := fieldbyname('OP_REF_ADDR1').AsString;
    e_ref_addr2.Text := fieldbyname('OP_REF_ADDR2').AsString;
    e_ref_tel.Text := fieldbyname('OP_REF_TEL').AsString;
    e_id_home1.Text := fieldbyname('OP_ID_HOME1').AsString;
    mm_addr1.Text := fieldbyname('OP_ADDR1').AsString;
    be_street_des1.Text := fieldbyname('PB_STREET_DES1').AsString;

    e_tel1.Text := fieldbyname('OP_TEL1').AsString;

    e_sounddex.Text := fieldbyname('OP_SOUNDDEX').AsString;
    e_hn.Text := fieldbyname('OP_HN').AsString;
    GobalHN := fieldbyname('OP_HN').AsString;
    e_local_hn.Text := fieldbyname('OP_HN_LOCAL').AsString;

    e_ctry_cd.Text := trim(fieldbyname('PB_CTRY_CD').AsString);
    e_ctry_cd.ExitControl;  

    e_prov_cd.Text := trim(fieldbyname('PB_PROV_CD').AsString);
    e_prov_cd.ExitControl;

    e_ampr_cd.Text := trim(fieldbyname('PB_AMPR_CD').AsString);
    e_ampr_cd.ExitControl;

    e_dist_cd.Text := trim(fieldbyname('PB_DIST_CD').AsString);
    e_dist_cd.ExitControl;

    e_ctry_cd1.Text := trim(fieldbyname('PB_CTRY_CD1').AsString);
    e_ctry_cd1.ExitControl;

    e_prov_cd1.Text := trim(fieldbyname('PB_PROV_CD1').AsString);
    e_prov_cd1.ExitControl;

    e_ampr_cd1.Text := trim(fieldbyname('PB_AMPR_CD1').AsString);
    e_ampr_cd1.ExitControl;

    e_dist_cd1.Text := trim(fieldbyname('PB_DIST_CD1').AsString);
    e_dist_cd1.ExitControl;

    e_post_cd1.Text := trim(fieldbyname('PB_POST_CD1').AsString);

    FUserLast := fieldbyname('PB_USER_NOW').AsString;
    // Reculcurate sign
    e_pfx.Properties.MaxLength := fieldbyname('PB_PFX_DES').DataSize-1;;
    e_name.Properties.MaxLength := fieldbyname('OP_NAME').DataSize-1;;
    e_sname.Properties.MaxLength := fieldbyname('OP_SNAME').DataSize-1;;
    e_name_eng.Properties.MaxLength := fieldbyname('OP_NAME_ENG').DataSize-1;;
    e_sname_eng.Properties.MaxLength := fieldbyname('OP_SNAME_ENG').DataSize-1;;
    cb_sex.Properties.MaxLength := fieldbyname('OP_SEX').DataSize-1;;
    e_alias_name.Properties.MaxLength := fieldbyname('OP_ALIAS_NAME').DataSize-1;;
    e_nick_name.Properties.MaxLength := fieldbyname('OP_NICK_NAME').DataSize-1;;
    e_father_name.Properties.MaxLength := fieldbyname('OP_FATHER_NAME').DataSize-1;;
    e_mother_name.Properties.MaxLength := fieldbyname('OP_MOTHER_NAME').DataSize-1;;
    cb_bld_grp.Properties.MaxLength := fieldbyname('OP_BLD_GRP').DataSize-1;;
    cb_bld_rh.Properties.MaxLength := fieldbyname('OP_BLD_RH').DataSize-1;;

    e_birth.Date := fieldbyname('OP_BIRTH').AsDateTime;
    me_date.Text := e_birth.Text;
    e_reli_cd.Properties.MaxLength := fieldbyname('PB_RELI_CD').DataSize-1;;

    e_natl_cd.Properties.MaxLength := fieldbyname('PB_NATL_CD').DataSize-1;;

    e_occp_cd.Properties.MaxLength := fieldbyname('PB_OCCP_CD').DataSize-1;;


    eb_mry_sts.Properties.MaxLength := fieldbyname('OP_MRY_STS').DataSize-1;;
    e_race_cd.Properties.MaxLength := fieldbyname('PB_RACE_CD').DataSize-1;;
    em_car_licence_no.Properties.MaxLength := fieldbyname('OP_CAR_LICENCE_NO').DataSize-1;;
    em_other1.Properties.MaxLength := fieldbyname('OP_OTHER_NO').DataSize-1;;
    em_passport_no.Properties.MaxLength := fieldbyname('OP_PASSPORT_NO').DataSize-1;;
    em_other2.Properties.MaxLength := fieldbyname('OP_OTHER_NO1').DataSize-1;;
    e_id_home.Properties.MaxLength := fieldbyname('OP_ID_HOME').DataSize-1;;
    mm_addr.Properties.MaxLength := fieldbyname('OP_ADDR').DataSize-1;;
    be_street.Properties.MaxLength := fieldbyname('PB_STREET_DES').DataSize-1;;
    e_post_cd.Properties.MaxLength := fieldbyname('PB_POST_CD').DataSize-1;;
    e_tel.Properties.MaxLength := 10;//fieldbyname('OP_TEL').DataSize-1;;

    e_card_dep_cd.Properties.MaxLength := fieldbyname('OP_DEP_CD').DataSize-1;;

    e_op_card_date.Date := fieldbyname('OP_CARD_DATE').AsDateTime;
    e_dep_cd.Properties.MaxLength := fieldbyname('OP_HIS_DEP_CD').DataSize-1;;
    e_ar_cd.Properties.MaxLength := fieldbyname('AR_CODE').DataSize-1;;
    e_cmp_cd.Properties.MaxLength := fieldbyname('PB_EM_CD').DataSize-1;//บริษัทที่ทำงาน
    e_drug_reaction.Properties.MaxLength := fieldbyname('OP_ALLERGY').DataSize-1;;

    e_food_reaction.Properties.MaxLength := fieldbyname('OP_FOOD').DataSize-1;;
    e_email.Properties.MaxLength := fieldbyname('OP_EMAIL').DataSize-1;;
    e_right_cd.Properties.MaxLength := fieldbyname('FN_PAY_CD').DataSize-1;;
    e_opinion_right_cd.Properties.MaxLength := fieldbyname('FN_PAY_CD2').DataSize-1;;
    e_new_right_cd.Properties.MaxLength := fieldbyname('FN_PAY_CD3').DataSize-1;;
    e_ref_name.Properties.MaxLength := fieldbyname('OP_REF_NAME').DataSize-1;;
    e_ref_addr1.Properties.MaxLength := fieldbyname('OP_REF_ADDR1').DataSize-1;;
    e_ref_addr2.Properties.MaxLength := fieldbyname('OP_REF_ADDR2').DataSize-1;;
    e_ref_tel.Properties.MaxLength := fieldbyname('OP_REF_TEL').DataSize-1;;
    e_id_home1.Properties.MaxLength := fieldbyname('OP_ID_HOME1').DataSize-1;;
    mm_addr1.Properties.MaxLength := fieldbyname('OP_ADDR1').DataSize-1;;
    be_street_des1.Properties.MaxLength := fieldbyname('PB_STREET_DES1').DataSize-1;;

    e_tel1.Properties.MaxLength := fieldbyname('OP_TEL1').DataSize-1;;

    e_sounddex.Properties.MaxLength := fieldbyname('OP_SOUNDDEX').DataSize-1;;
    e_hn.Properties.MaxLength := fieldbyname('OP_HN').DataSize-1;;
    e_local_hn.Properties.MaxLength := fieldbyname('OP_HN_LOCAL').DataSize-1;;

    e_ctry_cd.Properties.MaxLength := fieldbyname('PB_CTRY_CD').DataSize-1;;


    e_prov_cd.Properties.MaxLength := fieldbyname('PB_PROV_CD').DataSize-1;;


    e_ampr_cd.Properties.MaxLength := fieldbyname('PB_AMPR_CD').DataSize-1;;


    e_dist_cd.Properties.MaxLength := fieldbyname('PB_DIST_CD').DataSize-1;


    e_ctry_cd1.Properties.MaxLength := fieldbyname('PB_CTRY_CD1').DataSize-1;


    e_prov_cd1.Properties.MaxLength := fieldbyname('PB_PROV_CD1').DataSize-1;


    e_ampr_cd1.Properties.MaxLength := fieldbyname('PB_AMPR_CD1').DataSize-1;


    e_dist_cd1.Properties.MaxLength := fieldbyname('PB_DIST_CD1').DataSize-1;


    e_post_cd1.Properties.MaxLength := fieldbyname('PB_POST_CD1').DataSize-1;
    GetImage;
    me_dateExit(nil);
  end;
end;

procedure TNewHNFrame.GetImage;
var
  jpg: TJPEGImage;
  P: TPicture;
begin
  if not ImageRegURL.Enable then
    exit;
  try
    P := TPicture.Create;
    jpg := ImageService.GetJPGService(rsFace, GobalHN);
    if jpg.Empty then
    begin
      cimg_id_image.Picture.Assign(P);
      FaceStatus := psNotValue;
    end
    else
    begin
      cimg_id_image.Picture.Bitmap.Assign(jpg);
      FaceStatus := psNotChange;
    end;

    jpg := ImageService.GetJPGService(rsFrontID, GobalHN);
    if jpg.Empty then
    begin
      cimg_card_image.Picture.Assign(P);
      IDFrontStatus := psNotValue;
    end
    else
    begin
      cimg_card_image.Picture.Bitmap.Assign(jpg);
      IDFrontStatus := psNotChange;
    end;

    jpg := ImageService.GetJPGService(rsBackID, GobalHN);
    if jpg.Empty then
    begin
      cimg_card_back_image.Picture.Assign(P);
      IDBackStatus := psNotValue;
    end
    else
    begin
      cimg_card_back_image.Picture.Bitmap.Assign(jpg);
      IDBackStatus := psNotChange;
    end;
  finally
    if jpg<>nil then
      SysUtils.FreeAndNil(jpg);
  end;
end;

procedure TNewHNFrame.Button1Click(Sender: TObject);
{ar
  v: OleVariant;
  s: string;}
begin
{ V := dm_reg.cds_genno(['GENARATE_FULL', user.pb_cmp_cd, 'REFERNO', 'YYYYNNNNNN']));
  V := trim(V[0]);
  s := VarToStr(v);
  edit1.Text := s;}
  {dm_finopd := Tdm_finopd.Create(nil);
  dm_finopd.ClientDataSet1.Params.ParamByName('op_hn').AsString := '1998012327';
  dm_finopd.ClientDataSet1.Execute;
  l_furture_hn.Caption := dm_finopd.ClientDataSet1.Params.ParamByName('pb_cmp_cd').AsString;
  dm_finopd.Free;}
end;

procedure TNewHNFrame.em_id_noExit(Sender: TObject);
var
  count, sum: integer;
begin
  if Length(Cuttext(em_id_no.Text))=0 then
  begin
    exit;
  end;
  if Length(Cuttext(em_id_no.Text))<>13 then
  begin
    MessageDlg('คุณกำหนดหมายเลขบัตรประชาชนผิด', mtError, [mbOK], 0);
    exit;
  end;
  sum := 0;
  for Count := 1 To 12 do
  begin
    Sum := Sum + strtoint(Copy(Cuttext(em_id_no.Text), Count, 1)) * (14 - Count);
  end;
  if not (copy(Cuttext(em_id_no.Text), 13, 1) = copy(inttostr(11-(Sum Mod 11)), Length(inttostr(11-(Sum Mod 11))), 1)) Then
  begin
    MessageDlg('รหัสบัตรไม่ถูกต้องโปรดคีย์รหัสใหม่ หรือไม่ต้องคีย์', mtError, [mbOK], 0);
    em_id_no.SetFocus;
    exit;
  end;

  cds_check.Close;
  cds_check.CommandText := 'select * from GetDupicateID where op_card_sts<>''CANCEL'' and op_id_no='''+Cuttext(em_id_no.Text)+'''';
  cds_check.Open;
  if not cds_check.IsEmpty then
  begin
    frmRegRepert := TfrmRegRepert.Create(self);
    frmRegRepert.Caption := 'บัตรประชาชนซ้ำ';
    while not cds_check.Eof do
    begin
      frmRegRepert.mm_list.Lines.Add(cds_check.FieldByName('pb_cmp_des').AsString+#9+cds_check.FieldByName('op_hn_local').AsString+#9+cds_check.FieldByName('pt_name').AsString);
      cds_check.Next;
    end;
    frmRegRepert.ShowModal;
    freeandnil(frmRegRepert);
  end;
  cds_check.Close;
end;

function TNewHNFrame.CheckSumID(ID: string): boolean;
var
  count, sum: integer;
begin
  result := false;
  if Length(Cuttext(ID))=0 then
  begin
    exit;
  end;
  sum := 0;
  for Count := 1 To 12 do
  begin
    Sum := Sum + strtoint(Copy(Cuttext(ID), Count, 1)) * (14 - Count);
  end;
  if not (copy(Cuttext(ID), 13, 1) = copy(inttostr(11-(Sum Mod 11)), Length(inttostr(11-(Sum Mod 11))), 1)) Then
  begin
    MessageDlg('รหัสบัตรประชาชนไม่ถูกต้องโปรดคีย์รหัสใหม่ หรือใหม่ก็ไม่ต้องคีย์', mtError, [mbOK], 0);
    result := true;
  end;
end;

procedure TNewHNFrame.cimg_id_imageClick(Sender: TObject);
begin
  if TcxImage(Sender).Picture.Graphic=nil then
    exit;
  
  if TcxImage(Sender).Picture.Graphic.Empty then
    exit;
  frmShowImage := TfrmShowImage.Create(application);
  frmShowImage.im_id.Picture.Assign(TcxImage(Sender).Picture);
  frmShowImage.Top := (frmShowImage.im_id.Picture.Graphic.Height div 2);
  frmShowImage.Left := (frmShowImage.im_id.Picture.Graphic.Width div 2);
  frmShowImage.Width := frmShowImage.im_id.Picture.Graphic.Width;
  frmShowImage.Height := frmShowImage.im_id.Picture.Graphic.Height;
  frmShowImage.ShowModal;
  frmShowImage.Free;
end;

procedure TNewHNFrame.me_dateExit(Sender: TObject);
var
  d, m, y: word;
  dd, ee: TDatetime;
  x: char;
  xx: string;
  i: integer;
begin
  if trim(me_date.Text)<>'' then
  begin
    i := 1;
    X := me_date.Text[i];
    xx := '';
    while x<>'/' do
    begin
      xx := xx + x;
      inc(i);
      X := me_date.Text[i];
    end;
    d := strtoint(xx);
    inc(i);
    X := me_date.Text[i];
    xx := '';
    while x<>'/' do
    begin
      xx := xx + x;
      inc(i);
      X := me_date.Text[i];
    end;
    m := strtoint(xx);
    inc(i);
    X := me_date.Text[i];
    xx := '';
    while i<>Length(me_date.Text)+1 do
    begin
      xx := xx + x;
      inc(i);
      X := me_date.Text[i];
    end;
    y := strtoint(xx);

    if (y<2400) then
    begin
      y := y+543;
      me_date.OnExit := nil;
      me_date.Text := inttostr(d)+'/'+inttostr(m)+'/'+inttostr(y);
      me_date.OnExit := me_dateExit;
      //dd := EncodeDate(y, m, d);
    end;
    dd := EncodeDate(y-543, m, d);


//    if y > 2500 then
//    begin
//      y := y-543;
////      rb_thai.Checked := true;
//
//      Thai_sts := 'THAI'
//    end
//    else
//    begin
////      y := y-543;
////       rb_FOREIGN.Checked := true;
//      Thai_sts := 'FOREIGN';
//    end;
////    else
////      y := y-543;


    //DD := EncodeDate(y, m, d);
    mm_ages.Text := Ages(DD, dm_master.GetDateTime, cb_select_ages.ItemIndex = 1);
  end;
  e_birth.Text := me_date.Text;
end;

procedure TNewHNFrame.e_birthPropertiesChange(Sender: TObject);
begin
  me_date.Text := e_birth.Text;
  if me_date.CanFocus then
    me_date.SetFocus;
end;

end.
