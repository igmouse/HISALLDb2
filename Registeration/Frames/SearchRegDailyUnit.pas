unit SearchRegDailyUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls, cxButtonEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, cxButtons, cxContainer,
  cxTextEdit, ToolWin, ActnMan, ActnCtrls, ActnList, ImgList, DBClient,
  HisComboBox, CommonKHS, cxLookAndFeels, siComp, CommonDllClient, CommonDll,
  cxDBEdit, CommonRegUnit, cxCheckBox, Mask, DBCtrls, cxDBLookupComboBox,
  Grids, DBGrids, AppEvnts, cxMemo, ppParameter, ppBands,
  jpeg, ppCtrls, myChkBox, ppStrtch, ppMemo, ppPrnabl, ppClass, ppCache,
  ppComm, ppRelatv, ppProd, ppReport, cxImageComboBox,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxImage, DSPack, DSUtil, DirectShow9, DSUtils, cxPC,
  ImageService, SmoothJPG, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, Generics.Collections, DataTypeIdUnit,
  DllPDFViewerUnit,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxPCdxBarPopupMenu, cxNavigator, PersonalUnit, InvokeRegistry, Rio, DateUtils,
  SOAPHTTPClient, ppEndUsr, ppDesignLayer, EnJpgGr; // , dxSkinOffice2010Black, dxSkinOffice2010Blue,
// dxSkinOffice2010Silver;
{$I ..\..\DEF.PAS}

type
  TSearchOldFram = class(TFrame)
    cxPageControl1: TcxPageControl;
    p_search: TcxTabSheet;
    Label31: TLabel;
    Label33: TLabel;
    Label32: TLabel;
    Label39: TLabel;
    Label11: TLabel;
    Label67: TLabel;
    Label54: TLabel;
    Label57: TLabel;
    e_name: TcxTextEdit;
    e_surname: TcxTextEdit;
    e_search: TcxButton;
    b_clear: TcxButton;
    e_hn: TcxTextEdit;
    e_local_hn: TcxTextEdit;
    e_passport_no: TcxTextEdit;
    p_general: TPanel;
    b_tranfer: TcxButton;
    b_req_card: TcxButton;
    b_get_local_hn: TcxButton;
    cxButton47: TcxButton;
    b_moving_opd_card: TcxButton;
    cxButton66: TcxButton;
    cxButton68: TcxButton;
    cxButton69: TcxButton;
    b_return_card: TcxButton;
    b_cancel: TcxButton;
    b_icd910: TcxButton;
    g_search: TcxGrid;
    g_searchDBTableView1: TcxGridDBTableView;
    g_searchDBTableView1DBOrder: TcxGridDBColumn;
    g_searchDBTableView1DBop_card_sts: TcxGridDBColumn;
    g_searchDBTableView1DBOP_HN: TcxGridDBColumn;
    g_searchDBTableView1DBLocal_HN: TcxGridDBColumn;
    g_searchDBTableView1DBop_id_no: TcxGridDBColumn;
    g_searchDBTableView1DBptname: TcxGridDBColumn;
    g_searchDBTableView1DBcal_age_yr: TcxGridDBColumn;
    g_searchDBTableView1DBpb_dep_des: TcxGridDBColumn;
    g_searchDBTableView1DBop_opd_card_date: TcxGridDBColumn;
    g_searchDBTableView1DBfn_pay_des: TcxGridDBColumn;
    g_searchDBTableView1DBAdmitSts: TcxGridDBColumn;
    g_searchDBTableView1DBDiseaseStatus: TcxGridDBColumn;
    g_searchDBTableView1DBop_memo: TcxGridDBColumn;
    g_searchDBTableView1DBop_birth: TcxGridDBColumn;
    g_searchDBTableView1DBAddress: TcxGridDBColumn;
    g_searchLevel1: TcxGridLevel;
    ImageList1: TImageList;
    ac_list: TActionList;
    ac_tranfer: TAction;
    ac_edit: TAction;
    ac_returndep: TAction;
    ac_search: TAction;
    ac_req_card: TAction;
    ac_return_card: TAction;
    ac_cancel: TAction;
    ac_save: TAction;
    ac_cancelall: TAction;
    ac_dead: TAction;
    ac_moving_opd_card: TAction;
    ac_icd910: TAction;
    ac_clear: TAction;
    e_hospital: TcxTextEdit;
    e_department: TcxTextEdit;
    cxStyleRepository1: TcxStyleRepository;
    cxRed: TcxStyle;
    cxBlue: TcxStyle;
    cxCancel: TcxStyle;
    cxDead: TcxStyle;
    cxNormal: TcxStyle;
    cxRed1: TcxStyle;
    cxBlue1: TcxStyle;
    cxCancel1: TcxStyle;
    cxDead1: TcxStyle;
    cxNormal1: TcxStyle;
    siLang1: TsiLang;
    b_return_req_card: TcxButton;
    cds_old_search: TClientDataSet;
    cds_old_searchcal_order: TIntegerField;
    cds_old_searchop_hn: TStringField;
    cds_old_searchop_id_no: TStringField;
    cds_old_searchpb_dep_des: TStringField;
    cds_old_searchfn_pay_des: TStringField;
    cds_old_searchop_card_sts: TStringField;
    cds_old_searchptname: TStringField;
    cds_old_searchdisease_sts: TStringField;
    cds_old_searchcal_age_yr: TStringField;
    cds_old_searchop_hn_local: TStringField;
    cds_old_searchop_name: TStringField;
    cds_old_searchop_sname: TStringField;
    cds_old_searchop_passport_no: TStringField;
    cds_old_searchpb_dep_cd: TStringField;
    cds_old_searchop_vt_date: TDateField;
    ds_old_search: TDataSource;
    cds_update: TClientDataSet;
    e_id: TcxMaskEdit;
    cds_search: TClientDataSet;
    ac_return_req_card: TAction;
    pm_search: TPopupMenu;
    mi_tranfer: TMenuItem;
    mi_return_card: TMenuItem;
    mi_cancel: TMenuItem;
    mi_dead: TMenuItem;
    mi_ICD9101: TMenuItem;
    mi_req_card: TMenuItem;
    mi_return_req_card: TMenuItem;
    ac_get_local_hn: TAction;
    cds_datachange: TClientDataSet;
    cds_old_searchop_opd_card_time: TTimeField;
    g_searchDBTableView1Column1: TcxGridDBColumn;
    b_reqest_card: TcxButton;
    ac_requst_card: TAction;
    cds_old_searchfn_pay_cd: TStringField;
    cds_sts: TClientDataSet;
    ds_sts: TDataSource;
    cds_old_searchpb_rec_des: TStringField;
    g_searchDBTableView1pb_rec_des: TcxGridDBColumn;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    b_edit: TcxButton;
    ApplicationEvents1: TApplicationEvents;
    cxDBMemo1: TcxDBMemo;
    b_dead: TcxButton;
    cds_old_searchAD_STS: TStringField;
    cds_old_searchar_code: TStringField;
    b_reg_con: TcxButton;
    ac_reg_dep: TAction;
    cds_message: TClientDataSet;
    DataSource1: TDataSource;
    cds_old_searchcard_sts: TStringField;
    b_message: TcxButton;
    at_message: TAction;
    cds_old_searchop_gen_id: TFloatField;
    at_copy: TAction;
    cds_old_searchpb_now: TDateTimeField;
    cds_old_searchop_opd_card_date: TStringField;
    cds_old_searchop_birth: TDateTimeField;
    cds_old_searchop_birth_local: TStringField;
    cds_old_searchop_opd_card_datetime: TStringField;
    cds_old_searchop_memo: TMemoField;
    cds_old_searchFN_PAY_CD3: TStringField;
    g_searchDBTableView1Column2: TcxGridDBColumn;
    cds_old_searchpb_cmp_des: TStringField;
    cds_old_searchpb_cmp_cd: TStringField;
    cb_all: TcxCheckBox;
    cds_mul_hn: TClientDataSet;
    cds_old_searchAddress: TStringField;
    g_searchDBTableView1Column3: TcxGridDBColumn;
    g_searchDBTableView1Column4: TcxGridDBColumn;
    b_scaner: TcxButton;
    cds_old_searchip_admit_an: TStringField;
    cds_old_searchip_admit_datetime: TStringField;
    cds_old_searchScan_sts: TStringField;
    g_searchDBTableView1Column5: TcxGridDBColumn;
    img_hn: TcxImage;
    b_capture: TcxButton;
    bCapture: TcxButton;
    cds_temp: TClientDataSet;
    bPrintCard: TcxButton;
    at_printcard: TAction;
    bPPItemized: TcxButton;
    at_ppitemized: TAction;
    bTranferPatients: TcxButton;
    at_patient: TAction;
    e_hospital_cd: THisButtonEdit;
    e_department_cd: THisButtonEdit;
    bPrintSticker: TcxButton;
    at_print_one_ppitemmized: TAction;
    at_print_two_ppitemmized: TAction;
    at_print_Three_ppitemmized: TAction;
    at_print_Four_ppitemmized: TAction;
    at_print_ppitemmized: TAction;
    mi_print_one_ppitemmized: TMenuItem;
    mi_print_two_ppitemmized: TMenuItem;
    mi_print_Three_ppitemmized: TMenuItem;
    mi_print_Four_ppitemmized: TMenuItem;
    N1: TMenuItem;
    mi_print_ppitemmized: TMenuItem;
    g_searchDBTableView1Column6: TcxGridDBColumn;
    cds_old_searchSS: TStringField;
    g_searchDBTableView1Column7: TcxGridDBColumn;
    g_searchDBTableView1Column8: TcxGridDBColumn;
    cds_old_searchend_sso_date: TDateField;
    cds_old_searchstart_sso_date: TDateField;
    bScan: TcxButton;
    at_scan: TAction;
    bOPDCardScan: TcxButton;
    at_OPDCardScan: TAction;
    ImageList2: TImageList;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    mm_address: TcxMemo;
    at_timeprocess: TAction;
    b_process: TcxButton;
    b_appointment: TcxButton;
    at_appointment: TAction;
    b_opdcard_old: TcxButton;
    at_opdcard_old: TAction;
    N2: TMenuItem;
    ac_ar_checkup: TAction;
    b_Authenticate: TcxButton;
    ac_Authenticate: TAction;
    HTTPRIO1: THTTPRIO;
    bIPDScan: TcxButton;
    at_ipd_scan: TAction;
    bPrtQRCodeIPD: TcxButton;
    b_summary_rept: TcxButton;
    cds_chonic: TClientDataSet;
    cds_old_searchchonic: TStringField;
    g_searchDBTableView1Column9: TcxGridDBColumn;
    cxButton4: TcxButton;
    ppReport1: TppReport;
    ppDesignLayers1: TppDesignLayers;
    ppDesignLayer1: TppDesignLayer;
    ppParameterList1: TppParameterList;
    ppDesigner1: TppDesigner;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppLabel1: TppLabel;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppLine5: TppLine;
    ppImage1: TppImage;
    ppLabel2: TppLabel;
    ppLine6: TppLine;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    myCheckBox1: TmyCheckBox;
    myCheckBox2: TmyCheckBox;
    myCheckBox3: TmyCheckBox;
    myCheckBox4: TmyCheckBox;
    myCheckBox5: TmyCheckBox;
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
    myCheckBox6: TmyCheckBox;
    ppLabel39: TppLabel;
    myCheckBox7: TmyCheckBox;
    ppLabel40: TppLabel;
    ppLabel41: TppLabel;
    myCheckBox8: TmyCheckBox;
    ppLabel42: TppLabel;
    ppLabel43: TppLabel;
    ppLabel44: TppLabel;
    ppLabel45: TppLabel;
    ppLabel46: TppLabel;
    ppLabel47: TppLabel;
    ppLabel48: TppLabel;
    myCheckBox9: TmyCheckBox;
    ppLabel49: TppLabel;
    myCheckBox10: TmyCheckBox;
    ppLabel50: TppLabel;
    myCheckBox11: TmyCheckBox;
    ppLabel51: TppLabel;
    ppLabel52: TppLabel;
    ppLabel53: TppLabel;
    ppLabel54: TppLabel;
    ppLabel55: TppLabel;
    ppLabel56: TppLabel;
    ppLabel57: TppLabel;
    ppLabel58: TppLabel;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppLabel59: TppLabel;
    ppLabel60: TppLabel;
    ppLabel61: TppLabel;
    ppLabel62: TppLabel;
    ppLabel63: TppLabel;
    ppLabel64: TppLabel;
    ppLabel65: TppLabel;
    ppLabel66: TppLabel;
    ppLabel67: TppLabel;
    ppLabel68: TppLabel;
    ppLabel69: TppLabel;
    ppLabel70: TppLabel;
    ppLabel71: TppLabel;
    ppLabel72: TppLabel;
    ppLabel73: TppLabel;
    ppLabel74: TppLabel;
    ppLabel75: TppLabel;
    ppLabel76: TppLabel;
    ppLabel77: TppLabel;
    ppLabel78: TppLabel;
    ppLabelptname1: TppLabel;
    ppLabelid13: TppLabel;
    ppLabelptname2: TppLabel;
    ppLabelptname3: TppLabel;
    ppLine4: TppLine;
    ppLabel79: TppLabel;
    ppLabel80: TppLabel;
    ppLabel81: TppLabel;
    ppLabel82: TppLabel;
    ppLabel83: TppLabel;
    ppLabel84: TppLabel;
    ppLabel85: TppLabel;
    ppLabel86: TppLabel;
    ppLabel87: TppLabel;
    ppLabel88: TppLabel;
    ppLabel89: TppLabel;
    cds_old_searchop_ssn_no: TStringField;
    g_searchDBTableView1Column10: TcxGridDBColumn;
    procedure ac_clearExecute(Sender: TObject);
    procedure e_hospital_cdExit(Sender: TObject);

    procedure e_hospital_cdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure g_searchDBTableView1StylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cds_old_searchAfterScroll(DataSet: TDataSet);
    procedure ac_cancelExecute(Sender: TObject);
    procedure ac_deadExecute(Sender: TObject);
    procedure ac_tranferExecute(Sender: TObject);
    procedure ac_return_cardExecute(Sender: TObject);
    procedure ac_icd910Execute(Sender: TObject);
    procedure ac_req_cardExecute(Sender: TObject);
    procedure ac_return_req_cardExecute(Sender: TObject);
    procedure ac_get_local_hnExecute(Sender: TObject);
    procedure cds_old_searchCalcFields(DataSet: TDataSet);
    procedure ac_requst_cardExecute(Sender: TObject);
    procedure cb_serach_by_dateClick(Sender: TObject);
    procedure e_hospital_cdPropertiesChange(Sender: TObject);
    procedure ac_moving_opd_cardExecute(Sender: TObject);
    procedure g_searchDBTableView1DblClick(Sender: TObject);
    procedure e_passport_noKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cds_old_searchAfterOpen(DataSet: TDataSet);
    procedure ac_reg_depExecute(Sender: TObject);
    procedure g_searchDBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure at_messageExecute(Sender: TObject);
    procedure g_searchDBTableView1SelectionChanged
      (Sender: TcxCustomGridTableView);
    procedure b_copyClick(Sender: TObject);
    procedure cb_allPropertiesChange(Sender: TObject);
    procedure b_scanerClick(Sender: TObject);
    procedure b_captureClick(Sender: TObject);
    procedure img_hnClick(Sender: TObject);
    procedure bCaptureClick(Sender: TObject);
    procedure at_printcardExecute(Sender: TObject);
    procedure at_ppitemizedExecute(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure at_patientExecute(Sender: TObject);
    procedure bPrintStickerClick(Sender: TObject);
    procedure mi_print_one_ppitemmizedClick(Sender: TObject);
    procedure mi_print_ppitemmizedClick(Sender: TObject);
    procedure ScanClick(Sender: TObject);
    // procedure at_scanExecute(Sender: TObject);
    procedure at_OPDCardScanExecute(Sender: TObject);
    procedure bScanClick(Sender: TObject);
    procedure at_scanExecute(Sender: TObject);
    procedure ac_searchExecute(Sender: TObject);
    procedure at_timeprocessExecute(Sender: TObject);
    procedure at_opdcard_oldExecute(Sender: TObject);
    procedure ac_ar_checkupExecute(Sender: TObject);
    procedure ac_AuthenticateExecute(Sender: TObject);
    procedure at_ipd_scanExecute(Sender: TObject);
    procedure bPrtQRCodeIPDClick(Sender: TObject);
    procedure b_summary_reptClick(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
  private
    { Private declarations }
    FOwner: TComponent;
    FForm: TForm;
    FShowingForm: Boolean;
    FTiming: integer;
    FPicture: TPicture;
    FGobalHN: string;
    FTypeId: TList<TDataTypeId>;
    procedure SetTypeId(const Value: TList<TDataTypeId>);
    // FShowingFrom: boolean;
    property TypeId: TList<TDataTypeId>read FTypeId write SetTypeId;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Loaded; override;
    procedure SetShowingForm(const Value: Boolean);
    // procedure GetTickImage(HN: string);
    procedure SetGobal(const Value: string);
    procedure PPItemizedPrint(PrintCount: integer);
  public
    { Public declarations }
    DllHandle: THandle;
    HN_COPY: string;
{$IFDEF SERIAL}
    procedure PrintReqCard(pb_cmp_cd, op_hn: string);
{$ENDIF}
    procedure Ref;
    procedure cds_old_search_refresh;
    procedure LocalAfterScroll(DataSet: TDataSet);
    procedure Search;
    function CheckInCompany(HN: string): Boolean;
    function SaveLocal(HN: string): Boolean;
    property ShowingForm: Boolean read FShowingForm write SetShowingForm;
    property GobalHN: string read FGobalHN write SetGobal;
    // procedure GetNewHNFormAppointment; virtual;
  end;

  // function ShowMemoDlg(MainApp: TApplication; fdm: TCustomRemoteServer; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, flhn :OleVariant): OleVariant; StdCall; External 'MemoDlg.dll';
  { procedure ShowSearchOPDCardPicture(OPDCardPictureServer, Title, CompanyCode,
    HN: PAnsiChar; Counts: Integer); external 'Bin\OPDCardPicture.dll'; }
procedure ShowSearchOPDCardPicture(OPDCardPictureServer, TypeId, DefaultTypeId,
  Title, CompanyCode, HN: PAnsiChar; Counts: integer);
external 'Bin\OPDCardPicture.dll';

implementation

uses RegDailyUnit, dmMasterUnit, dmRegUnit, ConfirmUnit, OldPTReferUnit,
  MainUnit,
  dmPrintUnit, MessageUnit, PasswordUnit, SendMsgFrm, AppointmentShowMsgUnit,
  RegRepertUnit,
  CaptureUnit, frmShowImageUnit, frmLoadPatientUnit,
  frmPPItemizedUnit, frmReaderForPPItemizedUnit, frmOPDCardScanPictureUnit,
  frmIPDCardScanPictureUnit,
  // ตรวจสอบสิทธิจาก สปสช.
  frmAuthenticateUnit, UCWSTokenP11,
  // ตรวจสอลสิทธิจาก ปกส.
  CheckSSOUnit,
  // Print QRCode IPD
  PrintQRCodeIPDUnit,
  // sumaryreport
  frmGetSummaryReportUnit;
{$R *.dfm}

procedure TSearchOldFram.ac_clearExecute(Sender: TObject);
begin
  // if not ShowingForm then
  // exit;

  FrmCheckSSO.TxtSearchCID.Text := '';
  SetPanalTextDef(p_search, 1);
  e_department_cd.Text := '';
  e_department_cd.ExitControl;
  // e_bydate.Text := '';
  e_id.Text := '';
  e_local_hn.SetFocus;
end;

procedure TSearchOldFram.e_hospital_cdExit(Sender: TObject);
begin
  if trim(e_hospital_cd.HISProperties.PrimaryKeyValue) <> '' then
  begin
    e_department_cd.HISProperties.CommandDef := 'pb_dep_cmp_cd=' + QuotedStr
      (e_hospital_cd.HISProperties.PrimaryKeyValue) + ' and pb_dep_sts=''F'' ';
  end;
end;

procedure TSearchOldFram.ac_searchExecute(Sender: TObject);
var
  s: string;
  i: integer;
  HN: string;
  Personal: TPersonal;
  function PrefixHN(Prx: string): string;
  begin
    if Copy(Prx, 5, 1) = '-' then
    begin
      result := Copy(Prx, 1, 4) + Copy(Prx, 6, 6);
    end
    else
    begin
      result := Prx;
    end;
  end;

begin
  FrmCheckSSO.TxtSearchCID.Text := '';
  TCID := '';
  FTiming := GetTickCount;
  if (trim(e_department_cd.Text) = '') and (trim(e_hn.Text) = '') and
    (trim(e_name.Text) = '') and (trim(e_surname.Text) = '') and
    (trim(e_id.Text) = '') and (trim(e_local_hn.Text) = '') then
  begin
    if siLang1.ActiveLanguage = 2 then
      messagedlg('Please insert query.', mtWarning, [mbOK], 0)
    else
      messagedlg('กรุณาใส่ข้อมูลก่อนทำการค้นหา.', mtWarning, [mbOK], 0);
    exit;
  end;

  try
    ac_search.Enabled := false;
    s := 'select * from search_old_hn_mtc5_2 where 1=1 and ';

    if not cb_all.Checked then
      s := s + ' pb_cmp_cd=' + QuotedStr(e_hospital_cd.Text) + ' and ';

    if trim(e_local_hn.Text) <> '' then
    begin
      s := s + ' op_hn_local = ' + QtdStr(PrefixHN(trim(e_local_hn.Text)),
        ' and ');
      exit;
    end;

    if trim(e_hn.Text) <> '' then
    begin
      s := s + ' op_hn = ' + QtdStr(e_hn.Text, ' and ');
      exit;
    end;

    if trim(e_department_cd.Text) <> '' then
    begin
      s := s + ' op_dep_cd=' + QtdStr(trim(e_department_cd.Text), ' and ');
    end;

    if trim(e_name.Text) <> '' then
    begin
      s := s + ' op_name like ' + QtdStr(e_name.Text + '%', ' and ');
    end;

    if trim(e_surname.Text) <> '' then
    begin
      s := s + ' op_sname like ' + QtdStr(e_surname.Text + '%', ' and ');
    end;

    if trim(e_id.Text) <> '' then
    begin
      s := s + ' op_id_no=' + QtdStr(e_id.Text, ' and ');
    end;
  finally
    ac_search.Enabled := true;
    s := ACQtdStr(s, 5);
    s := s + ' order by op_hn, op_vt_date desc ';
    cds_old_search.Close;
    cds_old_search.AfterScroll := nil;

    cds_old_search.CommandText := s;
    // cds_old_search.Open;
    cds_old_search.Data := cds_old_search.DataRequest
      (cds_old_search.CommandText);

    { if not cds_old_search.IsEmpty then
      begin
      HN := cds_old_search.FieldByName('OP_HN').AsString;
      cds_old_search.Next;
      while not cds_old_search.Eof do
      begin
      if HN = cds_old_search.FieldByName('OP_HN').AsString then
      begin
      cds_old_search.Delete;
      cds_old_search.Next;
      HN := cds_old_search.FieldByName('OP_HN').AsString;
      end
      else
      begin
      HN := cds_old_search.FieldByName('OP_HN').AsString;
      cds_old_search.Next;
      end;
      end;
      cds_old_search.First;
      end; }
    cds_old_search.AfterScroll := cds_old_searchAfterScroll;
    cds_old_searchAfterScroll(cds_old_search);

    if e_hospital_cd.Text = user.pb_cmp_cd then
      ac_get_local_hn.Enabled := false
    else
      ac_get_local_hn.Enabled := true;

    if cds_old_search.IsEmpty then
    begin
      if siLang1.ActiveLanguage = 2 then
        messagedlg('No data', mtWarning, [mbOK], 0)
      else
        messagedlg('ไม่พบข้อมูลที่ต้องการค้นหา', mtWarning, [mbOK], 0);
    end
    else
    begin
      g_search.SetFocus;
    end;
    ShowTiming(GetTickCount - FTiming);

  end;
end;

function TSearchOldFram.CheckInCompany(HN: string): Boolean;
begin
  try
    cds_temp.Close;
    cds_temp.CommandText :=
      'select op_hn from opm_pt_local where pb_cmp_cd=' + QtdStr
      (user.pb_cmp_cd, ' and op_hn=') + QtdStr(HN, '');
    cds_temp.Open;
    result := true;
    if cds_temp.IsEmpty then
    begin
      result := false;
    end;
  finally
    cds_temp.Close;
  end;
end;

constructor TSearchOldFram.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FShowingForm := false;
  FOwner := AOwner;
  FPicture := TPicture.Create;
  cds_old_search.OnCalcFields := cds_old_searchCalcFields;
  // cds_old_search.DataRequest(cds_old_search.CommandText);
end;

procedure TSearchOldFram.cxButton1Click(Sender: TObject);
begin
  frmLoadPatient := TfrmLoadPatient.Create(nil);
  frmLoadPatient.ShowModal;
  frmLoadPatient.free;
end;

procedure TSearchOldFram.cxButton4Click(Sender: TObject);
begin
  if not cds_old_search.Active then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    e_local_hn.SetFocus;
    exit;
  end;

  if cds_old_search.IsEmpty then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    e_local_hn.SetFocus;
    exit;
  end;

  ppReport1.Template.FileName := path + 'KNT REPORTS\CLAIM_SSO.rtm';
  ppReport1.Template.LoadFromFile;

  ppLabelptname1.Caption := cds_old_search.FieldByName('ptname').AsString;
  ppLabelid13.Caption := cds_old_search.FieldByName('op_id_no').AsString;
  ppLabelptname2.Caption := cds_old_search.FieldByName('ptname').AsString;
  ppLabelptname3.Caption := cds_old_search.FieldByName('ptname').AsString;
  // Cmp := 'select op_sex, op_birth, op_allergy from opm_pt where op_hn='''+cds_trafered_h.FieldByName('op_hn').AsString+'''';
  // cds_change.Data := cds_change.DataRequest(cmp);
  // l_pt_name.Caption := cds_trafered_h.FieldByName('ptname').AsString;
  // l_op_hn.Caption := cds_trafered_h.FieldByName('op_hn').AsString;
  // l_birth_date.Caption := cds_change.fieldbyname('op_birth').AsString;
  // l_physician.Caption := e_doctor_des.Text;
  // l_chiefcompl.Caption := m_first_disease.Text;
  // l_Allergies.Caption := cds_change.fieldbyname('op_allergy').AsString;
  // l_ages.Caption := cds_trafered_h.FieldByName('cal_age_yr').AsString;
  // l_Sex.Caption := cds_change.fieldbyname('op_sex').AsString;
  // if cb_preview.Checked then
  // begin
  ppReport1.DeviceType := 'Screen';
  // end
  // else
  // begin
  // ppReport1.DeviceType := 'Printer';
  // end;
  // ppReport1.PrinterSetup.PrinterName := 'REG01_PRT';
  ppReport1.PrintToDevices;
  ppReport1.Print;

  // cds_change.Close;
end;

destructor TSearchOldFram.Destroy;
begin
  FPicture.free;
  inherited;
end;

procedure TSearchOldFram.Loaded;
begin
  FForm := TForm(FOwner);
  inherited Loaded;
end;

procedure TSearchOldFram.e_hospital_cdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // NextKeyEnter(FForm.Handle, Key, Shift);
  NextKeyEnter(FForm.handle, Key, Shift, Self.ac_search);
  UpDownKey(Key, Shift, cds_old_search);
end;

procedure TSearchOldFram.g_searchDBTableView1StylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    if ARecord.Values[g_searchDBTableView1Column5.Index] = 'T' then
    begin
      // GetTickImage(ARecord.Values[g_searchDBTableView1DBOP_HN.Index]);
      ac_requst_card.Enabled := false;
    end
    else
    begin
      ac_requst_card.Enabled := true;
    end;
  end;
  {
    if (ARecord is TcxGridDataRow) then
    begin
    if ARecord.Values[g_searchDBTableView1DBOP_HN.Index]<>'' then
    begin
    GetTickImage(ARecord.Values[g_searchDBTableView1DBOP_HN.Index]);
    end;
    end;
    }

  { if (ARecord is TcxGridDataRow) then
    begin
    if (ARecord.Values[g_searchDBTableView1DBop_card_sts.Index]='NORMAL') or
    (ARecord.Values[g_searchDBTableView1DBop_card_sts.Index]='NORMAL_BORROW') then
    begin
    AStyle := cxNormal;
    end;

    if  (ARecord.Values[g_searchDBTableView1DBop_card_sts.Index]='SENDTO') then
    begin
    AStyle := cxRed;
    end;

    if  (ARecord.Values[g_searchDBTableView1DBop_card_sts.Index]='BORROW') then
    begin
    AStyle := cxBlue;
    end;

    if  (ARecord.Values[g_searchDBTableView1DBop_card_sts.Index]='CANCEL') then
    begin
    AStyle := cxCancel;
    end;

    if  (ARecord.Values[g_searchDBTableView1DBop_card_sts.Index]='DEAD') then
    begin
    AStyle := cxDead;
    end;
    end;
    }
end;

procedure TSearchOldFram.img_hnClick(Sender: TObject);
begin
  { if TcxImage(Sender).Picture.Graphic=nil then
    exit;

    if TcxImage(Sender).Picture.Graphic.Empty then
    exit;

    frmShowImage := TfrmShowImage.Create(application);
    try
    frmShowImage.im_id.Picture.Assign(TcxImage(Sender).Picture);
    frmShowImage.Top := (frmShowImage.im_id.Picture.Graphic.Height div 2);
    frmShowImage.Left := (frmShowImage.im_id.Picture.Graphic.Width div 2);
    frmShowImage.Width := frmShowImage.im_id.Picture.Graphic.Width;
    frmShowImage.Height := frmShowImage.im_id.Picture.Graphic.Height;
    frmShowImage.ShowModal;
    finally
    frmShowImage.Free;
    end; }
  ShowImage(TcxImage(Sender));
end;

procedure TSearchOldFram.LocalAfterScroll(DataSet: TDataSet);
begin
  { if DataSet.FieldByName('op_card_sts').IsNull then
    exit;

    if DataSet.IsEmpty then
    ac_icd910.Enabled := false
    else
    ac_icd910.Enabled := true;

    ac_returndep.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)='1';
    ac_tranfer.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)='0';
    ac_req_card.Enabled := ac_tranfer.Enabled;
    ac_return_card.Enabled := not ac_tranfer.Enabled;
    ac_cancel.Enabled := ac_tranfer.Enabled;
    //ac_do_cancel.Enabled := not dm_reg.cds_old_search.IsEmpty;
    ac_save.Enabled := dm_reg.cds_old_search.ChangeCount>0;
    ac_dead.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)<>'D';
    ac_moving_opd_card.Enabled := dm_reg.cds_old_search.RecordCount>0;

    e_hn.Text := DataSet.Fieldbyname('op_hn').AsString;
    e_local_hn.Text  := DataSet.Fieldbyname('op_hn_local').AsString;
    e_name.Text := DataSet.Fieldbyname('op_name').AsString;
    e_surname.Text := DataSet.Fieldbyname('op_sname').AsString;
    e_id.Text := DataSet.Fieldbyname('op_id_no').AsString;
    e_passport_no.Text := DataSet.Fieldbyname('op_passport_no').AsString;
    e_department_cd.Text := DataSet.Fieldbyname('pb_dep_cd').AsString;
    e_department_cd.ExitControl; }
end;

procedure TSearchOldFram.mi_print_one_ppitemmizedClick(Sender: TObject);
begin
  PPItemizedPrint(TAction(Sender).Tag);
end;

procedure TSearchOldFram.mi_print_ppitemmizedClick(Sender: TObject);
begin
  bPrintStickerClick(Sender);
end;

procedure TSearchOldFram.cds_old_searchAfterScroll(DataSet: TDataSet);
var
  s: string;
  Jpg: TJPEGImage;
begin
  { if DataSet.State=dsOpening then
    exit; }
  try
    // GobalHN := DataSet.FieldByName('op_hn').AsString;

    cds_old_search.AfterScroll := nil;
    // g_search.Enabled := false;
    // g_searchDBTableView1.BeginUpdate;

    GetFaceImage(img_hn, DataSet.FieldByName('op_hn').AsString);
    { if DataSet.FieldByName('op_hn').AsString='' then

      if FileExists(UpperCase(defaultCapture.path+DataSet.FieldByName('op_hn').AsString+'.jpg')) then
      begin
      img_hn.picture.LoadFromFile(defaultCapture.path+DataSet.FieldByName('op_hn').AsString+'.jpg');
      end
      else
      begin
      img_hn.Clear;
      end; }

    { if ImageRegURL.Enable then
      begin
      Jpg := ImageService.GetJPGService(rsFace, DataSet.FieldByName('op_hn').AsString);
      try
      if Jpg.Empty then
      begin
      img_hn.Picture.Assign(FPicture)
      end
      else
      begin
      img_hn.Picture.Bitmap.Assign(Jpg);
      end;
      finally
      SysUtils.FreeAndNil(jpg);
      end;
      end; }

    ac_returndep.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)
      = 'SENDTO';
    ac_tranfer.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)
      = 'NORMAL';
    ac_req_card.Enabled := ac_tranfer.Enabled;
    ac_return_card.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)
      = 'SENDTO';
    ac_cancel.Enabled := ac_tranfer.Enabled;
    ac_dead.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)
      <> 'DEAD';
    ac_return_req_card.Enabled := DataSet.FieldByName('op_card_sts')
      .AsString = 'BORROW';

    mm_address.Text := cds_old_searchAddress.AsString;
    e_hn.Text := DataSet.FieldByName('op_hn').AsString;
    e_local_hn.Text := DataSet.FieldByName('op_hn_local').AsString;
    e_name.Text := DataSet.FieldByName('op_name').AsString;
    e_surname.Text := DataSet.FieldByName('op_sname').AsString;
    e_id.Text := DataSet.FieldByName('op_id_no').AsString;
    e_passport_no.Text := DataSet.FieldByName('op_passport_no').AsString;
    e_department_cd.Text := DataSet.FieldByName('op_dep_cd').AsString;
    e_department_cd.ExitControl;
    e_local_hn.SelectAll;
    if DataSet.FieldByName('op_card_sts').IsNull then
    begin
      exit;
    end;

    // S := 'select * from opt_visit '

    // S :=
    { if not ClientDataSet1.IsEmpty then
      begin
      frmMessage.dbmm.DataBinding.DataSource := DataSource1;
      frmMessage.dbmm.DataBinding.DataField := 'op_memo';
      frmMessage.Show;
      end
      else
      begin
      frmMessage.Hide;
      end; }

    { S := 'select op_memo from opm_pt_local where op_hn='''+
      DataSet.FieldByName('op_hn').AsString+
      ''' and pb_cmp_cd='''+ (user.pb_cmp_cd)+'''';
      cds_message.Data := cds_message.DataRequest(S);
      }
    { if trim(cds_message.FieldByName('OP_MEMO').value) <> '' then
      begin
      ShowMemoDlg(application,
      dm_master.socket_conn,
      1,
      (user.pb_user_cd),
      (user.pb_cmp_cd),
      (user.pb_emp_cmp_cd),
      (user.pb_emp_cd),
      (user.pb_emp_cmp_cd),
      (user.pb_dep_cd),
      'USERTYPE0',
      DataSet.fieldbyname('OP_HN_LOCAL').asstring);
      end;
      cds_message.Close; }
    if e_hospital_cd.Text = user.pb_cmp_cd then
    begin
      if trim(DataSet.FieldByName('OP_MEMO').Value) <> '' then
      begin
        ShowMemoDlg(application, dm_master.socket_conn, 1, (user.pb_user_cd),
          (user.pb_cmp_cd), (user.pb_emp_cmp_cd), (user.pb_emp_cd),
          (user.pb_emp_cmp_cd), (user.pb_dep_cd), 'USERTYPE0',
          DataSet.FieldByName('OP_HN_LOCAL').AsString);
      end;
      if DataSet.FieldByName('op_vt_date').AsString <> '' then
      begin
        s := 'select a.am_by_dr_cd,a.am_to_dep_cd,a.op_hn, a.AM_REQ_NO, a.AM_XMESSAGE, '
          +'(b.pb_pfx_des||'' ''||b.em_name||'' ''||b.em_sname) as doc_name, '
          +'a.am_xstart '
          +'from amt_head a '
          + 'left join emm_employee b on(b.em_cd=a.AM_TO_DR_CD and b.em_cmp_cd=a.AM_TO_DEP_CMP_CD) '
          + 'where a.pb_cmp_cd=' + QtdStr(user.pb_cmp_cd, ' and a.op_hn=') + QtdStr(DataSet.FieldByName('op_hn').AsString, ' and date(a.am_xstart)=') + QtdBDMY_WO_TIME(now, '');
        // ''' and op_vt_date='+QtdBDMY_WO_TIME(DataSet.FieldByName('op_vt_date'), ' and op_vt_no=')+
        // DataSet.FieldByName('op_vt_no').AsString+
        // ''' and a.am_xstart between '+QtdBDMY(now, '00:00:00.000000', ' and ')+QtdBDMY(now, '23:59:59.000000', '');
        frmAppointmentShowmsg.cds_apt.Data := frmAppointmentShowmsg.cds_apt.DataRequest(s);

        // แก้เรื่องหมอวิรัตนัด
        // xDr_cd_Appt := '';
        // xDep_cd_Appt := '';

        if not frmAppointmentShowmsg.cds_apt.IsEmpty then
        begin
          // a.am_by_dr_cd,

          // แก้เรื่องหมอวิรัตนัด
          // xDr_cd_Appt := frmAppointmentShowmsg.cds_apt.FieldByName('am_by_dr_cd').AsString;
          // xDep_cd_Appt := frmAppointmentShowmsg.cds_apt.FieldByName('am_to_dep_cd').AsString;

          frmAppointmentShowmsg.l_hn_local.Caption := DataSet.FieldByName('op_hn_local').AsString;
          frmAppointmentShowmsg.ShowModal;
        end;
        frmAppointmentShowmsg.cds_apt.Close;

        s := 'select a.am_prevent_note '
          +'from amt_head a '
          + 'left join emm_employee b on(b.em_cd=a.AM_TO_DR_CD and b.em_cmp_cd=a.AM_TO_DEP_CMP_CD) '
          + 'where a.pb_cmp_cd=' + QtdStr(user.pb_cmp_cd, ' and a.op_hn=') + QtdStr(DataSet.FieldByName('op_hn').AsString, ' and date(a.am_xstart)=') + QtdBDMY_WO_TIME(now, '');
        // ''' and op_vt_date='+QtdBDMY_WO_TIME(DataSet.FieldByName('op_vt_date'), ' and op_vt_no=')+
        // DataSet.FieldByName('op_vt_no').AsString+
        // ''' and a.am_xstart between '+QtdBDMY(now, '00:00:00.000000', ' and ')+QtdBDMY(now, '23:59:59.000000', '');
        cds_update.Data := cds_update.DataRequest(s);
        cds_update.First;
        while not cds_update.eof do
        begin
          if cds_update.FieldByName('am_prevent_note').AsString <> '' then
          begin
            MessageDlg(cds_update.FieldByName('am_prevent_note').AsString, mtWarning, [mbok], 0);
            cds_update.close;
            break;
          end;
          cds_update.Next;
        end;
      end;
    end;

    if DataSet.IsEmpty then
      ac_icd910.Enabled := false
    else
      ac_icd910.Enabled := true;

    if trim(DataSet.FieldByName('card_sts').AsString) <> '' then
    begin
      ac_tranfer.Enabled := false;
      ac_return_card.Enabled := false;
      ac_cancel.Enabled := false;
      ac_dead.Enabled := false;
      ac_icd910.Enabled := false;
      ac_req_card.Enabled := false;
      ac_icd910.Enabled := false;
      ac_req_card.Enabled := false;
      ac_return_req_card.Enabled := false;
      ac_requst_card.Enabled := false;
      ac_get_local_hn.Enabled := false;
      exit;
    end;

    // if trim(e_hospital_cd.Text)<>trim(user.pb_cmp_cd) then
    if trim(DataSet.FieldByName('pb_cmp_cd').AsString) <> trim(user.pb_cmp_cd)
      then
    begin
      ac_tranfer.Enabled := false;
      ac_return_card.Enabled := false;
      ac_cancel.Enabled := true;
      ac_dead.Enabled := false;
      ac_icd910.Enabled := false;
      ac_req_card.Enabled := false;
      ac_icd910.Enabled := false;
      ac_req_card.Enabled := false;
      ac_return_req_card.Enabled := false;
      ac_requst_card.Enabled := false;
      // ac_get_local_hn.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)='NORMAL';
      ac_get_local_hn.Enabled := trim(DataSet.FieldByName('op_card_sts')
          .AsString) = 'NORMAL';
      { if ac_get_local_hn.Enabled then
        begin
        if trim(DataSet.FieldByName('op_hn_local').AsString)<>'' then
        ac_get_local_hn.Enabled := false;
        end; }

      { if e_hospital_cd.Text=user.pb_cmp_cd then
        ac_get_local_hn.Enabled := false
        else
        ac_get_local_hn.Enabled := true;
        exit; }
    end
    else
    begin
      ac_get_local_hn.Enabled := trim(DataSet.FieldByName('op_card_sts')
          .AsString) = 'NORMAL';
      { if ac_get_local_hn.Enabled then
        begin
        if trim(DataSet.FieldByName('op_hn_local').AsString)<>'' then
        ac_get_local_hn.Enabled := false;
        end; }
      // ac_get_local_hn.Enabled := false;
    end;

    if trim(DataSet.FieldByName('op_card_sts').AsString) = 'DEAD' then
    begin
      b_icd910.Enabled := false;
      b_dead.Enabled := false;
      ac_requst_card.Enabled := false;
    end
    else if trim(DataSet.FieldByName('op_card_sts').AsString) = 'CANCEL' then
    begin
      b_icd910.Enabled := false;
      b_dead.Enabled := false;
      ac_requst_card.Enabled := false;
    end
    else
    begin
      b_icd910.Enabled := true;
      b_dead.Enabled := true;
      ac_requst_card.Enabled := true;
    end;

    { ac_returndep.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)='SENDTO';
      ac_tranfer.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)='NORMAL';
      ac_req_card.Enabled := ac_tranfer.Enabled;
      ac_return_card.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)='SENDTO';
      ac_cancel.Enabled := ac_tranfer.Enabled;
      ac_dead.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)<>'DEAD';
      ac_return_req_card.Enabled := DataSet.FieldByName('op_card_sts').AsString='BORROW';

      e_hn.Text := DataSet.Fieldbyname('op_hn').AsString;
      e_local_hn.Text  := DataSet.Fieldbyname('op_hn_local').AsString;
      e_name.Text := DataSet.Fieldbyname('op_name').AsString;
      e_surname.Text := DataSet.Fieldbyname('op_sname').AsString;
      e_id.Text := DataSet.Fieldbyname('op_id_no').AsString;
      e_passport_no.Text := DataSet.Fieldbyname('op_passport_no').AsString;
      e_department_cd.Text := DataSet.Fieldbyname('op_dep_cd').AsString;
      e_department_cd.ExitControl; }
  finally
    cds_old_search.AfterScroll := cds_old_searchAfterScroll;
    // g_searchDBTableView1.EndUpdate;
    // g_search.Enabled := true;
    // g_search.SetFocus;
  end;
end;

procedure TSearchOldFram.ac_ar_checkupExecute(Sender: TObject);
type
  TShowDataTracing = function(MainApp: TApplication; fdm: TCustomRemoteServer;
    flang, fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, fskin,
    fhn, fvisitNo, fassignNo: OleVariant; fvisitDate, fassignDate: Tdate)
    : OleVariant; StdCall;
var
  LibHandle: THandle;
  ShowDataTracing: TShowDataTracing;
begin
  if not cds_old_search.Active then
    exit;

  LibHandle := LoadLibrary(pchar(ExtractFilePath(ParamStr(0))+ 'bin\DataTracing.dll'));
  try
    if LibHandle = 0 then
      ShowMessage('Unable to Load DataTracing.Dll');
    @ShowDataTracing := GetProcAddress(LibHandle, 'ShowDataTracing');
    if not(@ShowDataTracing = nil) then
    begin
      ShowDataTracing(application, dm_master.socket_conn,
        siLang1.ActiveLanguage, user.pb_user_cd, user.pb_cmp_cd,
        user.pb_emp_cmp_cd, user.pb_emp_cd, user.dft_cmp_cd, user.dft_dep_cd,
        user.user_type, '', cds_old_search.FieldByName('op_hn').AsString, 0, 0,
        0, 0);
    end;
  finally
    freelibrary(LibHandle);
  end;
end;

procedure TSearchOldFram.ac_AuthenticateExecute(Sender: TObject);
var
  TokenFileLocation: String;
begin
  AuthenError := false;
  Authen_success := false;

  if (cds_old_search.IsEmpty) or
    ((cds_old_search.FieldByName('op_id_no').AsString = '') and
      (cds_old_search.FieldByName('op_ssn_no').AsString = ''))
    then
    exit;

  FrmCheckSSO.TxtSearchCID.Text := '';
  TCID := '';
  TranferPT := false;
  if cds_old_search.FieldByName('op_id_no').AsString <> '' then
    FrmCheckSSO.TxtSearchCID.Text := cds_old_search.FieldByName('op_id_no').AsString
  else
    FrmCheckSSO.TxtSearchCID.Text := cds_old_search.FieldByName('op_ssn_no').AsString;

  Chk_press := false;
  HospCd := '';
  FrmCheckSSO.b_checkdata.Click;
  FrmCheckSSO.ShowModal;
  // if (FrmCheckSSO.HospCd <> '') and (FrmCheckSSO.Chk_press = true) then
  // if (FrmCheckSSO.HospCd <> '') and (FrmCheckSSO.HospCd <> 'cripple') then
  if (HospCd <> '') then
    exit;

  TokenFileLocation := 'c:\NHSOAuthen\nhso_token.txt';
  // TokenFile := 'c:\NHSOAuthen4_2017\NHSOAuthen4.2017\nhso_token.txt';

  { if not FileExists(TokenFileLocation) then
    begin
    ShowMessage('ไม่สามารถตรวจสอบสิทธิได้'+ sLineBreak +'ไม่พบไฟล์ nhso_token.txt ที่  Path: c:\NHSOAuthen\');
    Exit;
    end; }

  // AuthenticateFrm.
  // if (cds_old_search.IsEmpty) or (cds_old_search.FieldByName('op_id_no').AsString = '')then
  // exit;

  AuthenticateFrm := TAuthenticateFrm.Create(application);

  if cds_old_search.FieldByName('op_id_no').AsString <> '' then
    AuthenticateFrm.TxtSearchCID.Text := cds_old_search.FieldByName('op_id_no').AsString
  else
    FrmCheckSSO.TxtSearchCID.Text := cds_old_search.FieldByName('op_ssn_no').AsString;

  AuthenticateFrm.ShowModal;
end;

procedure TSearchOldFram.ac_cancelExecute(Sender: TObject);
begin
  // if not ShowingForm then
  // exit;

  { frmLogin.e_user.Text := user.pb_user;
    frmLogin.e_password.Text := '';
    if frmLogin.ShowModal=mrCancel then
    exit; }
  if messagedlg('การล้มแฟ้มผู้ป่วย หมายถึง ยกเลิกประวัติถาวร', mtWarning,
    [mbYes, mbNO], 0) = mrNO then
  begin
    exit;
  end;

  ConfirmFrm := TConfirmFrm.Create(application);
  try
    ConfirmFrm.l_hn.Caption := 'HN: ' + cds_old_search.FieldByName('op_hn')
      .AsString;
    if ConfirmFrm.ShowModal = mrOk then
    begin
      if ConfirmFrm.e_password.Text = user.pb_user_pwd then
      begin
        { cds_update.CommandText := 'update opm_pt set op_card_sts=''C'' where op_hn='+
          QtdStr(cds_old_search.FieldByName('op_hn').AsString, ' and op_hn_local=')+
          QtdStr(cds_old_search.FieldByName('op_hn_local').AsString, ' and pb_cmp_cd=')+
          QtdStr(user.pb_cmp, '');
          }
        // cds_update.CommandText := 'update opm_pt_local set op_card_sts=''CANCEL'', pb_user_now='+
        // QtdStr(frmLogin.e_user.Text, ' ')+' where pb_cmp_cd='+QtdStr(user.pb_cmp, ' and op_hn_local')+
        // QtdStr(cds_old_search.FieldByName('op_hn_local').AsString, ' ');

        // cds_update.Execute;
        // dm_master.cds_procedure.get(VarArrayOf(['NOOUTPUT',  (user.pb_cmp), cds_old_search.FieldByName('op_hn_local').AsString,  (user.pb_user)]);
        SQLProcedure(VarArrayOf(['CANCELLHN', (user.pb_cmp_cd),
            cds_old_search.FieldByName('op_hn_local').AsString,
            (user.pb_user_cd)]));
        cds_old_search_refresh;
        // cds_old_search.Data := cds_old_search.DataRequest(cds_old_search.CommandText);
        messagedlg('บันทึกเรียบร้อยแล้ว', mtWarning, [mbOK], 0);
      end
      else
      begin
        messagedlg('รหัสไม่ถูกต้อง', mtError, [mbOK], 0);
      end;
    end;
  finally
    ConfirmFrm.free;
  end;
end;

procedure TSearchOldFram.ac_deadExecute(Sender: TObject);
begin
  if messagedlg('ผู้ป่วยได้เสียชิวิตจริง', mtWarning, [mbYes, mbNO], 0)
    = mrNO then
  begin
    exit;
  end;

  ConfirmFrm := TConfirmFrm.Create(application);
  try
    ConfirmFrm.l_hn.Caption := 'HN: ' + cds_old_search.FieldByName('op_hn')
      .AsString;
    if ConfirmFrm.ShowModal = mrOk then
    begin
      cds_update.CommandText :=
        'update opm_pt_local set op_card_sts=''DEAD'' where op_hn=' + QtdStr
        (cds_old_search.FieldByName('op_hn').AsString, ' and op_hn_local=')
        + QtdStr(cds_old_search.FieldByName('op_hn_local').AsString,
        ' and pb_cmp_cd=') + QtdStr(user.pb_cmp_cd, '');
      cds_update.Execute;
      cds_update.CommandText :=
        'update opm_pt set op_card_sts=''DEAD'' where op_hn=' + QtdStr
        (cds_old_search.FieldByName('op_hn').AsString, ' ');
      // SQLProcedure(VarArrayOf(['NOOUTPUT', 'ASSIGN_DEAD', cds_old_search.FieldByName('op_hn').AsString,  (user.pb_user_cd)]));
      cds_update.Execute;
      messagedlg('บันทึกเรียบร้อยแล้ว', mtWarning, [mbOK], 0);
      // cds_old_search.Data := cds_old_search.DataRequest(cds_old_search.CommandText);
      cds_old_search_refresh;
    end;
  finally
    ConfirmFrm.free;
  end;
end;

procedure TSearchOldFram.ac_tranferExecute(Sender: TObject);
var
  TRAN: TTRANFER;
  nhsoD: nhsoDataSetC1;
  { procedure AutoInsertName;
    var
    H: THandle;
    op_name, op_sname, op_name_eng, op_sname_eng: string;
    begin
    cds_temp.close;
    cds_temp.CommandText := 'select op_name, op_sname, op_name_eng, op_sname_eng from opm_pt where op_hn='+QtdStr(cds_old_search.fieldbyname('op_hn').AsString, '');
    cds_temp.open;
    op_name := cds_temp.FieldByName('op_name').AsString;
    op_sname := cds_temp.FieldByName('op_sname').AsString;
    op_name_eng := cds_temp.FieldByName('op_name_eng').AsString;
    op_sname_eng := cds_temp.FieldByName('op_sname_eng').AsString;
    cds_temp.close;
    if trim(op_name_eng)='' then
    begin
    H := FindWindow(Pchar('ThunderRTForm'), PChar('Thai Romanization 1.4'));
    if H=0 then
    begin
    exit;
    end;
    op_name_eng := dm_master.GetThaiToENG(trim(op_name));
    op_sname_eng := dm_master.GetThaiToENG(trim(op_sname));
    if trim(op_name_eng)<>'' then
    begin
    cds_temp.close;
    cds_temp.CommandText := 'update opm_pt set op_name_eng='+QtdStr(op_name_eng, ', op_sname_eng=')+QtdStr(op_sname_eng, ' where op_hn=')+QtdStr(cds_old_search.fieldbyname('op_hn').AsString, '');
    cds_temp.Execute;
    end;
    end;
    end; }

var
  TokenFile, TokenPid, TxtToken: String;
  s: TStringList;
  x: string;
  Sql: string;
label a1;
begin
  AuthenError := false;
  Authen_success := false;

  TokenPid := '';
  TokenFile := 'c:\NHSOAuthen\nhso_token.txt';
  { if FileExists(TokenFile) then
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
    end; }

  Sql := 'SELECT PB_TOKEN FROM PBM_TOKEN WHERE PB_TYPE = ''UC'' ';
  cds_temp.Close;
  cds_temp.CommandText := Sql;
  cds_temp.Open;

  // if FileExists(TokenFile) then
  // begin
  s := TStringList.Create;
  try
    // s.Loadfromfile(TokenFile);
    s.Text := cds_temp.FieldByName('PB_TOKEN').AsString;
    x := s.Text;
    x := StringReplace(x, '#', ',', [rfReplaceAll]);
    s.CommaText := x;
    TokenPid := s[0];
    // TxtPid.Text := copy(s[0],1,length(s[0])-3)+'XXX';
    TxtToken := s[1];
  finally
    s.free;
  end;

  FrmCheckSSO.TxtSearchCID.Text := '';
  TCID := '';
  dm_master.GetDBMasterTranfer;
  TRAN.HOSPITAL_CD := pchar(e_hospital_cd.Text);
  TRAN.HOSPITAL_DES := pchar(e_hospital.Text);
  TRAN.op_hn := pchar(cds_old_search.FieldByName('op_hn').AsString);
  TRAN.OP_LOCAL_HN := pchar(cds_old_search.FieldByName('op_hn_local').AsString);
  TRAN.OP_NAME := pchar(cds_old_search.FieldByName('ptname').AsString);
  TRAN.DEFAULT_DEP := pchar(DEFAULT_DEP);
  // TRAN.DEFAULT_PAY := PChar(cds_old_search.fieldbyname('fn_pay_cd').AsString);
  TRAN.DEFAULT_PAY := ''; // PChar(cds_old_search.FieldByName('fn_pay_cd3').AsString);
  TRAN.DEFAULT_DOC := pchar(DEFAULT_DOC);
  TRAN.DEFAULT_AR := pchar(cds_old_search.FieldByName('ar_code').AsString);
  TRAN.OP_AGES := pchar(cds_old_search.FieldByName('cal_age_yr').AsString);
  TRAN.NEW := pchar('OLD');

  if DefaultVAR.KNT3_DISABLERIGTH = 'Y' then
  begin
    TRAN.DEFAULT_PAY := pchar(cds_old_search.FieldByName('fn_pay_cd3').AsString); ; // 'N';
    goto a1;
  end;

  // OldPTReferUnit.CouponAge := YearsBetween(now, cds_old_search.FieldByName('op_birth').Asdatetime);

  // ChkAuthenHos_cd := '';
  // ChkAuthen_code := '';
  noIdd13_ssoId := false;
  Msg_SSO_date_expire := '';

  if DefaultVAR.CLINIC_PRANA = 'Y' then
  begin
    TRAN.DEFAULT_PAY := '1';

    if (trim(cds_old_search.FieldByName('op_id_no').AsString) <> '') or
      (trim(cds_old_search.FieldByName('op_ssn_no').AsString) <> '') then
    begin
      if cds_old_search.FieldByName('op_id_no').AsString <> '' then
      begin
        FrmCheckSSO.TxtSearchCID.Text := cds_old_search.FieldByName('op_id_no').AsString;
        DefaultVAR.CHK_SSO_ITEMS_ID13 := cds_old_search.FieldByName('op_id_no').AsString;
      end
      else
      begin
        FrmCheckSSO.TxtSearchCID.Text := cds_old_search.FieldByName('op_ssn_no').AsString;
        DefaultVAR.CHK_SSO_ITEMS_ID13 := cds_old_search.FieldByName('op_ssn_no').AsString;
      end;

      goto a1;
    end;
  end;

  try
    if (trim(cds_old_search.FieldByName('op_id_no').AsString) <> '') or
      (trim(cds_old_search.FieldByName('op_ssn_no').AsString) <> '') then
    begin
      if (FrmCheckSSO.TxtSearchCID.Text <> cds_old_search.FieldByName('op_id_no').AsString) or
        (FrmCheckSSO.TxtSearchCID.Text <> cds_old_search.FieldByName('op_ssn_no').AsString) then
      begin
        if cds_old_search.FieldByName('op_id_no').AsString <> '' then
        begin
          FrmCheckSSO.TxtSearchCID.Text := cds_old_search.FieldByName('op_id_no').AsString;
          DefaultVAR.CHK_SSO_ITEMS_ID13 := cds_old_search.FieldByName('op_id_no').AsString;
        end
        else
        begin
          FrmCheckSSO.TxtSearchCID.Text := cds_old_search.FieldByName('op_ssn_no').AsString;
          DefaultVAR.CHK_SSO_ITEMS_ID13 := cds_old_search.FieldByName('op_ssn_no').AsString;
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

        if (TCID <> trim(cds_old_search.FieldByName('op_id_no').AsString)) or
          (TCID <> cds_old_search.FieldByName('op_ssn_no').AsString) then
        begin
          if trim(cds_old_search.FieldByName('op_id_no').AsString) <> '' then
          begin
            TCID := trim(cds_old_search.FieldByName('op_id_no').AsString);
            nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID(TokenPid, TxtToken, trim(cds_old_search.FieldByName('op_id_no').AsString));
          end
          else
          begin
            TCID := trim(cds_old_search.FieldByName('op_ssn_no').AsString);
            nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID(TokenPid, TxtToken, trim(cds_old_search.FieldByName('op_ssn_no').AsString));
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

            if copy(nhsoD.birthdate, 5, Length(nhsoD.birthdate)) = '0000' then
              Uc_Birth := '01/01/' + IntToStr(strtoint(Copy(nhsoD.birthdate, 1, 4)) - 543)
            else
              Uc_Birth := Copy(nhsoD.birthdate, 7, 2) + '/' + Copy(nhsoD.birthdate, 5, 2) + '/' + IntToStr(strtoint(Copy(nhsoD.birthdate, 1, 4)) - 543);

            OldPTReferUnit.CouponAge := YearsBetween(now, StrToDate(Uc_Birth));
          end
          else
            Authen_success := false;
        end;
      end;
    end
    else
    begin
      noIdd13_ssoId := true;
      TRAN.DEFAULT_PAY := '1';
    end;
  except
    AuthenError := true;
  end;

  if SSO_date_no_start <> '' then
  begin
    Authen_success := false;
    goto a1;
  end;

  if Authen_success = false then
  begin
    if (ChkAuthenHos_cd = '11583') then
    begin
      if (ChkAuthen_code = 'SSS') then
        TRAN.DEFAULT_PAY := '3'
      else if (ChkAuthen_code = 'UCS') then
        TRAN.DEFAULT_PAY := pchar(cds_old_search.FieldByName('fn_pay_cd3').AsString); ; // 'N';
    end;
  end
  else
//    if noIdd13_ssoId = false then
      TRAN.DEFAULT_PAY := pchar(cds_old_search.FieldByName('fn_pay_cd3').AsString); ; // 'N';

  if ((Authen_success = false) and (noIdd13_ssoId = false)) then
    if messagedlg(
      'ตรวจสอบสิทธิ์ online ไม่ได้ Internet มีปัญหา หรือ user ไม่ได้ login เข้าระบบ NSHO ต้องการทำรายการต่อหรือไม่', mtWarning, [mbYes, mbNO], 0) = mrNO then
      exit;

a1 :
  // AutoInsertName;
  OldPTReferExec(dm_master.socket_conn, TRAN);

  cds_old_search_refresh;
  // cds_old_search.Data := cds_old_search.DataRequest(cds_old_search.CommandText);
end;

procedure TSearchOldFram.ac_return_cardExecute(Sender: TObject);
 var
 S: string;
 DT: TDateTime;
begin
  // if not ShowingForm then
  // exit;

  // S := 'select * from opm_pt '

  // cds_old_search.AfterScroll := nil;
  { if not b_tranfer.Enabled then
    begin
    cds_update.CommandText := 'select max(op_vt_date), OP_VT_FN_STS from opt_visit where pb_cmp_cd='+
    QtdStr(user.pb_cmp, ' and op_hn=')+QtdStr(cds_old_search.FieldByName('op_hn'), ' group by OP_VT_FN_STS');
    cds_update.Open;
    if cds_update.FieldByName('OP_VT_FN_STS').AsString='TRN'
    end; }

  //ห้ามรับบัตรคืนภายในวันเดียวกัน


  DT := dm_master.GetDateTime;

  cds_temp.Close;
  cds_temp.CommandText :=
    'select op_vt_date from opt_visit '
    +'where pb_cmp_cd = '''+user.pb_cmp_cd+''' and op_hn = '''+cds_old_search.FieldByName('op_hn').AsString+''' '
    +'and op_vt_date = '''+FormatDateTime('yyyy-mm-dd', DT)+'''  ';
  cds_temp.Open;

  if not cds_temp.IsEmpty then
  begin
    ShowMessage('ไม่สามารถรับบัตรคืนภายในวันเดียวกันได้'+sLineBreak+ '        ให้ใช้การเพิ่มใบยา');
    exit;
  end;

  //end ห้ามรับบัตรคืนภายในวันเดียวกัน

  try
    cds_update.CommandText :=
      'update opm_pt_local set op_card_sts=''NORMAL'', op_dep_cd=' +
      QtdStr(REG_DEP, ' ') + 'where op_hn=' +
      QtdStr(cds_old_search.FieldByName('op_hn').AsString, ' and op_hn_local=') +
      QtdStr(cds_old_search.FieldByName('op_hn_local').AsString, ' and pb_cmp_cd=') + QtdStr(user.pb_cmp_cd, '');
    cds_update.DataRequest(cds_update.CommandText);
  except
  end;
  // cds_update.Execute;
  try
    cds_update.CommandText :=
      'update opt_visit set op_vt_sts=''RECEIVE'' ' + 'where op_hn=' +
      QtdStr(cds_old_search.FieldByName('op_hn').AsString, ' and op_vt_date=')+
      QtdBDMY_WO_TIME(cds_old_search.FieldByName('op_vt_date'),' and op_vt_no=') +
      QtdStr(cds_old_search.FieldByName('op_vt_no').AsInteger, ' and pb_cmp_cd=') +
      QtdStr(user.pb_cmp_cd, '');
    cds_update.DataRequest(cds_update.CommandText);
  except
  end;
  // cds_update.Execute;
  // cds_old_search.Data := cds_old_search.DataRequest(cds_old_search.CommandText);
  messagedlg('คืนบัตรเรียบร้อยแล้ว', mtWarning, [mbOK], 0);
  // cds_old_search_refresh;

  // cds_old_search.AfterScroll := cds_old_searchAfterScroll;
end;

procedure TSearchOldFram.ac_icd910Execute(Sender: TObject);
var
  ICD10: TICD10Exec;
  GetICD910Exec: TGetICD910Exec;
begin
  // if not ShowingForm then
  // exit;

  DllHandle := 0;
  DllHandle := LoadLibrary(pchar(path + 'bin\HISICD910.dll'));
  try
    if DllHandle = HINSTANCE_ERROR then
      raise Exception.Create('Unable to Load HISICD910.dll');
    @GetICD910Exec := GetProcAddress(DllHandle, 'GetICD910Exec');
    ICD10.MISC.App := application;
    ICD10.MISC.Self := Self;
    ICD10.MISC.RemoteServer := dm_master.socket_conn;
    ICD10.MISC.LangDispatcher := dm_master.siLangDispatcher1;
    // ICD10.MICS.LookAndFeelController := MainFrm.lafc_main;
    ICD10.user := user;
    ICD10.Genaral.HN := pchar(cds_old_search.FieldByName('op_hn').AsString);
    ICD10.Genaral.AN := pchar('');
    ICD10.Genaral.LocalHN := pchar(cds_old_search.FieldByName('op_hn_local').AsString);
    ICD10.Genaral.PTNAME := pchar(cds_old_search.FieldByName('ptname').AsString);
    ICD10.VT.vt_date := cds_old_search.FieldByName('op_vt_date').AsDateTime;
    ICD10.VT.asgn_no := 0;
    ICD10.VT.asgn_date := now;
    ICD10.VT.vt_no := 1;
    if GetICD910Exec(ICD10) then
    begin
    end;
  finally
    if DllHandle <> 0 then
      freelibrary(DllHandle);
  end;
end;

procedure TSearchOldFram.ac_req_cardExecute(Sender: TObject);
var
  ReqCardExec: TReqCardExec;
  RC: TReturnCard;
  // MISC: TMISC;
  // General: TGeneral;
begin
  // if not ShowingForm then
  // exit;
  if not FileExists(path + 'bin\HISReqOPD.DLL') then
  begin
    messagedlg('File not exist  ' + path + 'bin\HISReqOPD.DLL', mtError,
      [mbOK], 0);
    exit;
  end;

  if cds_old_search.FieldByName('op_card_sts').AsString <> 'NORMAL' then
  begin
    ShowMessage('บัตรไมได้อยู่ในเวชระเบียน');
    exit;
  end;
  DllHandle := 0;
  DllHandle := LoadLibrary(PWideChar(path + 'bin\HISReqOPD.DLL'));

  if DllHandle = HINSTANCE_ERROR then
  begin
    raise Exception.Create('Unable to Load HISReqOPD.DLL');
    exit;
  end;

  try
    @ReqCardExec := GetProcAddress(DllHandle, 'ReqCardExec');
    RC.MISC.App := application;
    RC.MISC.user := user;
    RC.MISC.RemoteServer := dm_master.socket_conn;
    RC.MISC.LangDispatcher := dm_master.siLangDispatcher1;
    // RC.MISC.LookAndFeelController := MainFrm.lafc_main;
    RC.General.HN := PWideChar(cds_old_search.FieldByName('op_hn').AsString);
    RC.General.LocalHN := PWideChar(cds_old_search.FieldByName('op_hn_local')
        .AsString);
    RC.General.PTNAME := PWideChar(cds_old_search.FieldByName('ptname')
        .AsString);
    RC.Master.cds_dep := dm_master.cds_dep;
    RC.Master.cds_emp := dm_master.cds_emp;
    // if ReqCardExec(Application, user, cds_search, cds_old_search.fieldbyname('op_hn').AsVariant,
    // cds_old_search.fieldbyname('op_hn_local').AsVariant, '', cds_old_search.fieldbyname('ptname').AsVariant) then
    if ReqCardExec(RC) then
    begin
      // cds_old_search.Close;
      // cds_old_search.Open;
      cds_old_search_refresh;
    end;
  finally
    if DllHandle <> 0 then
      freelibrary(DllHandle);
  end;
end;

procedure TSearchOldFram.ac_return_req_cardExecute(Sender: TObject);
var
  ReturnCardExec: TReqCardExec;
  RC: TReturnCard;
begin
  DllHandle := 0;
  DllHandle := LoadLibrary(pchar(path + 'bin\HISReqOPD.DLL'));
  if DllHandle = HINSTANCE_ERROR then
  begin
    raise Exception.Create('Unable to Load HISReqOPD.DLL');
    exit;
  end;
  try
    if DllHandle = HINSTANCE_ERROR then
      raise Exception.Create('Unable to Load HISReqOPD.DLL');
    @ReturnCardExec := GetProcAddress(DllHandle, 'ReturnCardExec');

    RC.MISC.App := application;
    RC.MISC.RemoteServer := dm_master.socket_conn;
    RC.MISC.user := user;
    RC.MISC.LangDispatcher := dm_master.siLangDispatcher1;
    // RC.MISC.LookAndFeelController := MainFrm.lafc_main;
    RC.General.HN := pchar(cds_old_search.FieldByName('op_hn').AsString);
    RC.General.LocalHN := pchar(cds_old_search.FieldByName('op_hn_local')
        .AsString);
    RC.General.PTNAME := pchar(cds_old_search.FieldByName('ptname').AsString);
    RC.Master.cds_emp := dm_master.cds_emp;

    cds_update.CommandText :=
      'select distinct pb_cmp_cd, op_req_cd from opt_req_card where op_gen_id='
      + cds_old_search.FieldByName('op_gen_id').AsString;
    cds_update.Data := cds_update.DataRequest(cds_update.CommandText);
    RC.cmp_rev := pchar(cds_update.FieldByName('pb_cmp_cd').AsString);
    if ReturnCardExec(RC) then
    begin
      // cds_old_search.Close;
      // cds_old_search.Open;
      cds_old_search_refresh;
    end;

  finally
    if DllHandle <> 0 then
      freelibrary(DllHandle);
  end;
end;

procedure TSearchOldFram.ac_get_local_hnExecute(Sender: TObject);
var
  hnx: string;
begin
  cds_mul_hn.Close;
  cds_mul_hn.CommandText :=
    'select a.op_hn, b.op_hn_local, b.pb_cmp_cd ' + 'from opm_pt a ' +
    'left join opm_pt_local b on (a.op_hn=b.op_hn) ' + ' where a.op_hn=''' +
    cds_old_search.FieldByName('op_hn').AsString + ''' and b.pb_cmp_cd=''' +
    user.pb_cmp_cd + '''';
  cds_mul_hn.Open;
  if not cds_mul_hn.IsEmpty then
  begin
    frmRegRepert := TfrmRegRepert.Create(application);
    frmRegRepert.mm_list.Lines.add('HN : ' + cds_mul_hn.FieldByName('op_hn')
        .AsString);
    frmRegRepert.mm_list.Lines.add('GHN : ' + cds_mul_hn.FieldByName
        ('op_hn_local').AsString);
    try
      frmRegRepert.ShowModal;
    finally
      frmRegRepert.free;
    end;
    cds_mul_hn.Close;
    exit;
  end;
  cds_mul_hn.Close;
  if messagedlg('คุณต้องการ รับผุ้ป่วย HN: ' + cds_old_search.FieldByName
      ('op_hn').AsString + ' ในโรงบาลใหนเครือ หรือไม่', mtInformation,
    [mbYes, mbNO], 0) = mrNO then
  begin
    exit;
  end;
  SaveLocal(cds_old_search.FieldByName('op_hn').AsString);
  ac_searchExecute(nil);
end;

function TSearchOldFram.SaveLocal(HN: string): Boolean;
var
  V: OleVariant;
  s, LocalHN: string;
  year, count: integer;
  D: TDateTime;
begin
  result := false;
  if trim(HN) = '' then
    exit;
  { s := widestring(dm_reg.cds_genno.DataRequest(user.pb_cmp_cd+';HN_KHS'));
    s := trim(s);
    year  := strtoint(copy(s, 1, 4));
    count := strtoint(copy(s, 5, length(s)));
    LocalHN := inttostr(year)+Generate(count, 6);
    D := GetDateTimeFromServer(dm_master.socket_conn);
    }
  // V := dm_reg.cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_HN_LOCAL_CALL, DefaultGEN.GEN_HN_LOCAL]));
  V := dm_reg.cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL',
      user.pb_cmp_cd, DefaultGEN.GEN_HN_LOCAL_CALL, DefaultGEN.GEN_HN_LOCAL]));
  LocalHN := trim(VarToStr(V[0]));
  // LHN := LocalHN;

  s :=
    'insert into opm_pt_local(OP_HN, PB_CMP_CD, OP_HN_LOCAL, OP_CARD_STS, '
    +
    'OP_DEP_CD, OP_CARD_DATE, OP_OPD_CARD_DATE, OP_OPD_CARD_TIME, '
    +
    'OP_NEW_STS, '
    +
    'OP_HIS_DEP_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('
    + QtdStrNull(HN) + QtdStrNull(user.pb_cmp_cd) + QtdStrNull(LocalHN)
    + QtdStrNull('NORMAL') + QtdStrNull(user.pb_dep_cd)
    + 'current date, ' + 'current date, ' + 'current time, ' + '''NEW'', ' +
    QtdStrNull(user.pb_dep_cd) + QtdStrNull(user.pb_user_cd) + QtdStrNull
    (user.pb_user_cd) + QtdStrNull(user.pb_user_cd, ')');
  cds_datachange.CommandText := s;
  cds_datachange.Execute;
  messagedlg('Local HN: ' + LocalHN, mtInformation, [mbOK], 0);

  result := true;
end;

procedure TSearchOldFram.ScanClick(Sender: TObject);
begin
  if not cds_old_search.Active then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    exit;
  end;

  if cds_old_search.IsEmpty then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    exit;
  end;
  // CompanyCode, HN, LHN, PTName: string
  OPDCardScanPictureExec(user.pb_cmp_cd,
    cds_old_search.FieldByName('op_hn').AsString,
    cds_old_search.FieldByName('op_hn_local').AsString,
    cds_old_search.FieldByName('ptname').AsString);
end;

procedure TSearchOldFram.cds_old_searchCalcFields(DataSet: TDataSet);
var
  s, x, schonic: string;
begin
  // DataSet.FieldByName('cal_order').AsInteger := DataSet.RecNo;
  if not DataSet.FieldByName('op_birth').IsNull then
  begin
    if DataSet.FieldByName('cal_age_yr').AsString = '' then
    begin
      s := Ages(DataSet.FieldByName('op_birth').AsDateTime, now);
      DataSet.FieldByName('cal_age_yr').AsString := s;
    end;
    // if (not DataSet.FieldByName('op_opd_card_date').IsNull) or ( not DataSet.FieldByName('op_opd_card_time').IsNull) then
    // DataSet.FieldByName('op_opd_card_datetime').AsString :=  DateTimeThai(DataSet.FieldByName('op_opd_card_date').AsDateTime, DataSet.FieldByName('op_opd_card_time').AsDateTime);
  end;

  // if cds_old_search.IsEmpty then
  // exit;
  if DataSet.FieldByName('chonic').AsString = '' then
  begin
    x :=
      'select distinct ''chonic'' as chonic, op_hn from V_CHONIC_JCI where op_hn = '''
      + cds_old_search.FieldByName('op_hn')
      .AsString + ''' and Pb_cmp_cd = ''' +
      user.pb_cmp_cd + ''' ';
    cds_chonic.Data := cds_chonic.DataRequest(x);
    if not cds_chonic.IsEmpty then
    begin
      schonic := cds_chonic.FieldByName('chonic').AsString;
      DataSet.FieldByName('chonic').AsString := schonic;
    end;
  end;
end;

procedure TSearchOldFram.ac_requst_cardExecute(Sender: TObject);
var
  s, disease: string;
begin
  if not cds_old_search.Active then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    exit;
  end;
  if cds_old_search.FieldByName('op_hn').AsString = '' then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    exit;
  end;

  if cds_old_search.FieldByName('scan_sts').AsString <> '' then
  begin
    ShowMessage('คนไข้มี Scan แล้ว');
    exit;
  end;

  cds_update.Close;
  cds_update.CommandText :=
    'select disease from v_PtName where CompanyCode=' + QtdStr(user.pb_cmp_cd,
    ' and HospitalNumber=') + QtdStr(cds_old_search.FieldByName('op_hn'), '');
  cds_update.Open;
  disease := cds_update.Fields[0].AsString;
  cds_update.Close;
  cds_update.CommandText := 'insert into pbt_requestcard(' +
    'pb_cmp_cd, pb_depart_cd, pb_subdepart_cd, op_hn, pb_status, op_chronic_disease, pb_user_create)values(' + QtdStr(user.pb_cmp_cd) + QtdStr(DefaultHN.Department_RequestCard) + QtdStr(DefaultHN.Subdepartment_RequestCard) + QtdStr(cds_old_search.FieldByName('op_hn')) + QtdStr('REQUEST') + QtdStr(disease) + QtdStr(user.pb_user_cd, ');');
  cds_update.Execute;
  ShowMessage(cds_old_search.FieldByName('op_hn_local').AsString +
      ' ส่งคำขอเรียบร้อยแล้วค่ะ');
end;
{ try
  ac_requst_card.Enabled := false;
  if not cds_old_search.Active then
  if cds_old_search.IsEmpty then
  begin
  messagedlg('ไม่มีในฐานข้อมูล', mtWarning, [mbOK], 0);
  exit;
  end;
  {$IFDEF PARALEL }
{ cds_update.CommandText :=
  'insert into opt_request_opd(pb_cmp_cd, op_hn, op_local_hn, OP_DISEASE_STS, OP_LAST_DATETIME, op_rigth, '
  + 'pb_user_create, pb_user_last, pb_user_now, op_sts) ' + 'values(' +
  QtdStr(user.pb_cmp_cd) + QtdStr(cds_old_search.FieldByName('op_hn'))
  + QtdStr(cds_old_search.FieldByName('op_hn_local')) + QtdStr
  (cds_old_search.FieldByName('DISEASE_STS')) + QtdBDMY
  (cds_old_search.FieldByName('op_opd_card_datetime').AsDateTime) + QtdStr
  (cds_old_search.FieldByName('fn_pay_des')) + QtdStr(user.pb_user_cd)
  + QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr
  (cds_old_search.FieldByName('pb_rec_des'), ')');
  cds_update.Execute;
  {$ENDIF }
{ {$IFDEF SERIAL }
// PrintReqCard((user.pb_cmp_cd),
// cds_old_search.FieldByName('op_hn').AsString);
{ {$ENDIF }
{
  messagedlg(cds_old_search.FieldByName('OP_HN').AsString +
  ' ขอบัตรเรียบร้อยแล้ว', mtWarning, [mbOK], 0);
  finally
  ac_requst_card.Enabled := true;
  end;
  end; }

procedure TSearchOldFram.cb_serach_by_dateClick(Sender: TObject);
begin
  { if cb_serach_by_date.Checked then
    begin
    e_bydate.Enabled := true;
    e_department_cd.Enabled := false;
    e_hn.Enabled := false;
    e_name.Enabled := false;
    e_id.Enabled := false;
    e_local_hn.Enabled := false;
    e_surname.Enabled := false;
    e_passport_no.Enabled := false;
    end
    else
    begin
    e_bydate.Enabled := false;
    e_department_cd.Enabled := true;
    e_hn.Enabled := true;
    e_name.Enabled := true;
    e_id.Enabled := true;
    e_local_hn.Enabled := true;
    e_surname.Enabled := true;
    e_passport_no.Enabled := true;
    end;
    }
end;

procedure TSearchOldFram.e_hospital_cdPropertiesChange(Sender: TObject);
begin
  if user.pb_cmp_cd = e_hospital_cd.Text then
  begin
    e_hospital.Style.Font.Color := clNavy;
    e_hospital.Style.TextStyle := [fsBold];
  end
  else
  begin
    e_hospital.Style.Font.Color := clwindowText;
    e_hospital.Style.TextStyle := [];
  end;
end;

procedure TSearchOldFram.ac_moving_opd_cardExecute(Sender: TObject);
var
  ChangeOPDCardExec: TChangeOPDCardExec;
  RC: TRecordCard;
  // MISC: TMISC;
  // General: TGeneral;
begin
  // if not ShowingForm then
  // exit;

  if not cds_old_search.Active then
    if cds_old_search.IsEmpty then
      exit;
  DllHandle := 0;
  DllHandle := LoadLibrary(pchar(path + 'bin\HISReqOPD.DLL'));
  if DllHandle = HINSTANCE_ERROR then
  begin
    raise Exception.Create('Unable to Load HISReqOPD.DLL');
    exit;
  end;
  try
    @ChangeOPDCardExec := GetProcAddress(DllHandle, 'ChangeOPDCardExec');
    RC.MISC.App := application;
    RC.MISC.RemoteServer := dm_master.socket_conn;
    RC.MISC.user := user;
    RC.MISC.LangDispatcher := dm_master.siLangDispatcher1;
    // RC.MISC.LookAndFeelController := MainFrm.lafc_main;
    RC.General.HN := pchar(cds_old_search.FieldByName('op_hn').AsString);
    RC.General.LocalHN := pchar(cds_old_search.FieldByName('op_hn_local')
        .AsString);
    RC.General.PTNAME := pchar(cds_old_search.FieldByName('ptname').AsString);
    RC.GEN := cds_old_search.FieldByName('op_gen_id').AsInteger;
    ChangeOPDCardExec(RC);
    // if ChangeOPDCardExec(MISC, General, cds_old_search.fieldbyname('op_gen_id').AsInteger) then
    begin
      // cds_old_search.Close;
      // cds_old_search.Open;
      cds_old_search_refresh;
    end;
  finally
    if DllHandle <> 0 then
      freelibrary(DllHandle);
  end;
end;

procedure TSearchOldFram.g_searchDBTableView1DblClick(Sender: TObject);
begin
  ac_tranfer.Execute;
end;

procedure TSearchOldFram.e_passport_noKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  e_department_cd.SetFocus;
  UpDownKey(Key, Shift, cds_old_search);
end;

procedure TSearchOldFram.Search;
var
  Personal: TPersonal;
begin
  Personal := GetPersonal(FPCSC, false);
  if Personal <> nil then
  begin
    e_local_hn.Clear;
    e_hn.Clear;
    e_name.Clear;
    e_surname.Clear;
    e_passport_no.Clear;
    e_id.Text := Personal.CID;
  end;
  ac_searchExecute(nil);
end;

procedure TSearchOldFram.SetGobal(const Value: string);
begin
  FGobalHN := Value;
end;

procedure TSearchOldFram.SetShowingForm(const Value: Boolean);
begin
  FShowingForm := Value;
end;

procedure TSearchOldFram.SetTypeId(const Value: TList<TDataTypeId>);
begin
  FTypeId := Value;
end;

procedure TSearchOldFram.cds_old_searchAfterOpen(DataSet: TDataSet);
begin
  ac_edit.Enabled := not cds_old_search.IsEmpty;
  at_copy.Enabled := not cds_old_search.IsEmpty;
end;

procedure TSearchOldFram.ac_reg_depExecute(Sender: TObject);
var
  s, A, SS, memoo: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  MISC.App := application;
  MISC.RemoteServer := dm_master.socket_conn;
  if FileExists(path + F_REPORT_PATH + 'reg_opd_con.rtm') then
  begin
    PRT.AFile := pchar(path + F_REPORT_PATH + 'reg_opd_con.rtm');
  end
  else
  begin
    PRT.AFile := pchar('');
  end;

  PRT.DeviceType := pchar('Printer');

  PRT.Caption := pchar(PRT.AFile);
  PRT.PRT := pchar('REG01_PRT');
  // s := e_pfx.Text+' '+E_NAME.Text+' '+E_SNAME.Text;
  s := cds_old_search.FieldByName('ptname').AsString;
  A := cds_old_search.FieldByName('cal_age_yr').AsString;

  SS :=
    'select OP_HN,PH_GROUP_CD, PH_DRUG_CD, PH_COMBNAME from PHM_ALLERGY where OP_HN='''
    + cds_old_search.FieldByName('op_hn').AsString + ''' order by PH_COMBNAME';
  cds_message.Close;
  cds_message.CommandText := SS;
  cds_message.Open;
  try
    memoo := '';
    cds_message.First;
    while not cds_message.Eof do
    begin
      // if trim(memoo)='' then
      // memoo := memoo+cds_message.Fieldbyname('PH_COMBNAME').AsString
      // else
      memoo := memoo + ', ' + cds_message.FieldByName('PH_COMBNAME').AsString;
      cds_message.Next;
    end;
    memoo := Copy(memoo, 2, Length(memoo) - 2);
  finally
    cds_message.Close;
  end;

  s := 'select ''' + s + ''' as ptname, ''' + A + ''' as Ages, ''' +
    cds_old_search.FieldByName('op_hn_local').AsString + ''' as LHN, ''' +
    cds_old_search.FieldByName('fn_pay_des')
    .AsString + ''' as right, ''' + memoo +
    ''' as message from opm_pt where op_hn=''' + cds_old_search.FieldByName
    ('op_hn').AsString + '''';
  PRT.command_str1 := pchar(s);
  dm_prinserver.PrintServer(MISC, PRT, MainFrm.bb_option.Down);
end;

procedure TSearchOldFram.g_searchDBTableView1CellClick
  (Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  s: string;
begin
  // Label1.Caption := TcxGridDBTableView(Sender).Columns[TcxGridDBTableView(Sender).Controller.FocusedItemIndex].DataBinding.FieldName;
  // ACellViewInfo.DisplayValue;
  // TcxGridDBTableView(Sender).
  { S := 'select op_memo from opm_pt_local where op_hn='''+
    cds_old_search.FieldByName('op_hn').AsString+
    ''' and pb_cmp_cd='''+e_hospital_cd.Text+'''';
    cds_message.Data := cds_message.DataRequest(S);
    if trim(cds_message.FieldByName('OP_MEMO').value) <> '' then
    begin
    ShowMemoDlg(application,
    dm_master.socket_conn,
    1,
    (user.pb_user),
    (user.pb_cmp),
    (user.pb_emp_cmp_cd),
    (user.pb_emp),
    (user.pb_emp_cmp_cd),
    (user.pb_dep_cd),
    'USERTYPE0',
    cds_old_search.fieldbyname('OP_HN_LOCAL').asstring);

    {  dlluser.dll_user,
    dlluser.dll_use_cmp_cd,
    dlluser.dll_em_cmp_cd,
    dlluser.dll_em_cd,
    dlluser.dll_dft_cmp_cd,
    dlluser.dll_dft_dep_cd,
    dlluser.dll_user_type,
    opt_visit.fieldbyname('OP_HN_LOCAL').asstring); }
  // end;
  // cds_message.close;
  { frmMessage.dbmm.DataBinding.DataSource := DataSource1;
    frmMessage.dbmm.DataBinding.DataField := 'op_memo';
    frmMessage.Show; }
end;

procedure TSearchOldFram.at_ipd_scanExecute(Sender: TObject);
begin
  IPDCardScanPictureExecEx;
end;

procedure TSearchOldFram.at_messageExecute(Sender: TObject);
begin
  ShowMemoDlgAdd(application, dm_master.socket_conn, 1, (user.pb_user_cd),
    (user.pb_cmp_cd), (user.pb_emp_cmp_cd), (user.pb_emp_cd),
    (user.pb_emp_cmp_cd), (user.pb_dep_cd), 'USERTYPE0',
    cds_old_search.FieldByName('OP_HN_LOCAL').AsString);
end;

procedure TSearchOldFram.at_OPDCardScanExecute(Sender: TObject);
// var
// uri, Title, CompanyCode, HN, DefaultTypeId: array [1 .. 255] of AnsiChar;
// titles, CompanyCode1: AnsiString;
// titles: string;
// uri, Title, CompanyCode, HN, DefaultTypeId: array [1 .. 255] of AnsiChar;
// typeId: array [1..1024] of AnsiChar;
var
  s: string;
  sCanprint: string;
begin
  if not ImageOPDURL.Enable then
  begin
    ShowMessage('การใช้งานทุกปิด');
    e_local_hn.SetFocus;
    exit;
  end;

  if not cds_old_search.Active then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    e_local_hn.SetFocus;
    exit;
  end;

  if cds_old_search.IsEmpty then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    e_local_hn.SetFocus;
    exit;
  end;

  // s := 'select * from scm_user_access where pb_user = '''+User.pb_user_cd+''' and (sc_pgm_item_cd = ''OPDCARD'') ';
  s := 'select * from scm_user_access where pb_user = ''' + user.pb_user_cd +
    ''' and pb_cmp_cd = ''' + user.pb_cmp_cd + ''' ' +
    'and sc_pgm_cd = ''HISALL'' and sc_pgm_form_cd = ''SEARCHREGDAILY'' and (sc_pgm_item_cd = ''OPDCARD'') ';
  cds_temp.Close;
  cds_temp.CommandText := s;
  cds_temp.Open;
  if cds_temp.FieldByName('sc_pgm_use').AsString <> '1' then
  begin
    ShowMessage('ไม่มีสิทธิ์ในการเข้าดู OPD CARD');
    exit;
  end;

  sCanprint := '';
  // s := 'select * from scm_user_access where pb_user = '''+User.pb_user_cd+''' and (sc_pgm_item_cd = ''REGPRINT'') ';
  s := 'select * from scm_user_access where pb_user = ''' + user.pb_user_cd +
    ''' and pb_cmp_cd = ''' + user.pb_cmp_cd + ''' ' +
    'and sc_pgm_cd = ''HISALL'' and sc_pgm_form_cd = ''REGVIEW'' and (sc_pgm_item_cd = ''REGPRINT'') ';
  cds_temp.Close;
  cds_temp.CommandText := s;
  cds_temp.Open;
  if cds_temp.FieldByName('sc_pgm_use').AsString = '1' then
    sCanprint := '1';

  PDFViewIniURL(ImageOPDURL.ImageURI);
  PDFViewExecuteSkin(user.pb_cmp_cd,
    cds_old_search.FieldByName('op_hn').AsString, 0, DefaultSkin.Skin,
    sCanprint);
  { StrCopy(@uri, PAnsiChar(AnsiString(ImageOPDURL.ImageURL)));
    titles := 'OPD - HN : '+cds_old_search.FieldByName('op_hn_local').AsString+' - '+cds_old_search.FieldByName('ptname').AsString;
    StrCopy(@Title, PAnsiChar(titles));
    CompanyCode1 := user.pb_cmp_cd;
    StrCopy(@CompanyCode, PAnsiChar(CompanyCode1));
    StrCopy(@HN, PAnsiChar(AnsiString(cds_old_search.FieldByName('op_hn').AsString)));
    ShowSearchOPDCardPicture(@uri, @Title, @CompanyCode, @HN, 5); }
  { titles := 'OPD - HN : '+cds_old_search.FieldByName('op_hn_local').AsString+' - '+cds_old_search.FieldByName('ptname').AsString;
    StrCopy(@uri, PAnsiChar(PAnsiChar(AnsiString(ImageOPDURL.ImageURL))));
    StrCopy(@Title, PAnsiChar(titles));
    StrCopy(@CompanyCode, PAnsiChar(user.pb_cmp_cd));
    StrCopy(@HN, PAnsiChar(AnsiString(cds_old_search.FieldByName('op_hn').AsString)));
    {StrCopy(@DefaultTypeId, PAnsiChar(''));
    ShowSearchOPDCardPicture(@uri, @typeId, @DefaultTypeId, @Title, @CompanyCode, @HN, 5); }
end;

procedure TSearchOldFram.at_opdcard_oldExecute(Sender: TObject);
var
  sCanprint: string;
  s: string;
begin
  if not ImageOPDURL.Enable then
  begin
    ShowMessage('การใช้งานทุกปิด');
    e_local_hn.SetFocus;
    exit;
  end;

  if not cds_old_search.Active then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    e_local_hn.SetFocus;
    exit;
  end;

  if cds_old_search.IsEmpty then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    e_local_hn.SetFocus;
    exit;
  end;

  // s := 'select * from scm_user_access where pb_user = '''+User.pb_user_cd+''' and (sc_pgm_item_cd = ''OPDCARD'') ';
  s := 'select * from scm_user_access where pb_user = ''' + user.pb_user_cd +
    ''' and pb_cmp_cd = ''' + user.pb_cmp_cd + ''' ' +
    'and sc_pgm_cd = ''HISALL'' and sc_pgm_form_cd = ''SEARCHREGDAILY'' and (sc_pgm_item_cd = ''OPDCARD'') ';
  cds_temp.Close;
  cds_temp.CommandText := s;
  cds_temp.Open;
  if cds_temp.FieldByName('sc_pgm_use').AsString <> '1' then
  begin
    ShowMessage('ไม่มีสิทธิ์ในการเข้าดู OPD CARD');
    exit;
  end;

  sCanprint := '';
  // s := 'select * from scm_user_access where pb_user = '''+User.pb_user_cd+''' and (sc_pgm_item_cd = ''REGPRINT'') ';
  s := 'select * from scm_user_access where pb_user = ''' + user.pb_user_cd +
    ''' and pb_cmp_cd = ''' + user.pb_cmp_cd + ''' ' +
    'and sc_pgm_cd = ''HISALL'' and sc_pgm_form_cd = ''REGVIEW'' and (sc_pgm_item_cd = ''REGPRINT'') ';
  cds_temp.Close;
  cds_temp.CommandText := s;
  cds_temp.Open;
  if cds_temp.FieldByName('sc_pgm_use').AsString = '1' then
    sCanprint := '1';

  PDFViewIniURL(ImageOPDURL.ImageURIOLD);
  PDFViewExecuteSkin(user.pb_cmp_cd,
    cds_old_search.FieldByName('op_hn').AsString, 0, DefaultSkin.Skin,
    sCanprint);
end;

procedure TSearchOldFram.at_patientExecute(Sender: TObject);
begin
  if user.pb_cmp_cd = '48' then
    LoadPatient;
end;

procedure TSearchOldFram.at_ppitemizedExecute(Sender: TObject);
begin
  if not cds_old_search.Active then
    exit;
  if not CheckInCompany(cds_old_search.FieldByName('OP_HN').AsString) then
  begin
    ShowMessage('ไม่มี HN ในบริษัทนี้');
    exit;
  end;
  PPItemized(user.pb_cmp_cd, cds_old_search.FieldByName('OP_HN').AsString);
  { frmPPItemized := TfrmPPItemized.Create(nil);
    try
    try
    frmPPItemized.ShowModal;
    Except

    end;
    finally
    frmPPItemized.free;
    end; }
end;

procedure TSearchOldFram.at_printcardExecute(Sender: TObject);
var
  s: string;
  MISC: TMISC;
  PRT: TPRT;
  DT: TDateTime;
begin
  DT := dm_master.GetDateTime;
  s := 'select a.*, ''' + e_hospital.Text + ''' as op_cmp_des, ''' + Ages
    (cds_old_search.FieldByName('op_birth').AsDateTime, DT)
    + ''' as op_ages, ''' + AgesEng(cds_old_search.FieldByName('op_birth')
      .AsDateTime, DT) +
    ''' as op_ages_eng from prt_reg_card a where a.pb_cmp_cd=''' +
    cds_old_search.FieldByName('pb_cmp_cd').AsString + ''' and a.pt_op_hn=''' +
    cds_old_search.FieldByName('op_hn').AsString + '''';
  MISC.App := application;
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.AFile := pchar(path + F_REPORT_PATH + 'reg_card.rtm');
  PRT.command_str1 := pchar(s);
  PRT.Caption := pchar(PRT.AFile);
  PRT.PRT := pchar('REG01_PRT');
  dm_prinserver.PrintServerReg(MISC, PRT, e_hn.Text, MainFrm.bb_option.Down);
end;

procedure TSearchOldFram.at_scanExecute(Sender: TObject);
begin
  { if not ImageOPDURL.Enable then
    begin
    ShowMessage('การใช้งานทุกปิด');
    e_local_hn.SetFocus;
    exit;
    end;

    if not cds_old_search.Active then
    begin
    ShowMessage('ต้องค้นหาก่อน');
    e_local_hn.SetFocus;
    exit;
    end;

    if cds_old_search.IsEmpty then
    begin
    ShowMessage('ต้องค้นหาก่อน');
    e_local_hn.SetFocus;
    exit;
    end;
    //CompanyCode, HN, LHN, PTName: string

    OPDCardScanPictureExec(user.pb_cmp_cd,
    cds_old_search.FieldByName('op_hn').AsString,
    cds_old_search.FieldByName('op_hn_local').AsString,
    cds_old_search.FieldByName('ptname').AsString
    );
    }
  OPDCardScanPictureExecEx;
end;

procedure TSearchOldFram.at_timeprocessExecute(Sender: TObject);
var
  s: string;
  MISC: TMISC;
  PRT: TPRT;
  DT: TDateTime;
  chief, rigth: string;
  ts_chief, ts_rigth: TStringList;
  i: integer;
  asgn_time: string;
begin
  if not cds_old_search.Active then
  begin
    ShowMessage('ไม่มีข้อมูล');
    exit;
  end;

  if cds_old_search.IsEmpty then
  begin
    ShowMessage('ไม่มีข้อมูล');
    exit;
  end;

  DT := dm_master.GetDateTime;
  s := 'select op_vt_date, char(time(op_asgn_time), local) as asgn_time from opt_assign where pb_cmp_cd=' + QtdStr
    (user.pb_cmp_cd, ' and op_hn=') + QtdStr
    (cds_old_searchop_hn.AsString
      , ' order by pb_now desc FETCH FIRST 1 ROWS ONLY');
  cds_temp.Close;
  cds_temp.CommandText := s;
  cds_temp.Open;
  if cds_temp.IsEmpty then
    exit;

  DT := cds_temp.FieldByName('op_vt_date').AsDateTime;
  asgn_time := cds_temp.FieldByName('asgn_time').AsString;

  // s := 'select * from opt_assign where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and op_hn=')+
  // QtdStr(cds_old_searchop_hn.AsString, ' and op_vt_date=')+QtdBDMY_WO_TIME(DT, '');
  s := 'select b.fn_pay_des, a.op_chief  from opt_assign a ' +
    'left join FNM_PAY b on(a.FN_PAY_CD=b.fn_pay_cd) ' + 'where a.pb_cmp_cd=' +
    QtdStr(user.pb_cmp_cd, ' and a.op_hn=') + QtdStr
    (cds_old_searchop_hn.AsString, ' and a.op_vt_date=') + QtdBDMY_WO_TIME(DT,
    '');
  cds_temp.Close;
  cds_temp.CommandText := s;
  cds_temp.Open;
  cds_temp.First;
  ts_chief := TStringList.Create;
  ts_chief.Sorted := true;
  ts_chief.Duplicates := dupError;
  ts_rigth := TStringList.Create;
  ts_chief.Sorted := true;
  ts_rigth.Duplicates := dupError;
  try
    while not cds_temp.Eof do
    begin
      try
        ts_chief.add(cds_temp.FieldByName('op_chief').AsString);
      except

      end;
      try
        ts_rigth.add(cds_temp.FieldByName('fn_pay_des').AsString);
      except

      end;
      cds_temp.Next;
    end;
  finally
    cds_temp.Close;
  end;

  chief := '';
  rigth := '';
  for i := 0 to ts_chief.count - 1 do
  begin
    chief := chief + ts_chief[i] + ', ';
  end;

  for i := 0 to ts_rigth.count - 1 do
  begin
    rigth := rigth + ts_rigth[i] + ', ';
  end;

  if Length(chief) > 0 then
    chief := Copy(chief, 0, Length(chief) - 2);

  if Length(rigth) > 0 then
    rigth := Copy(rigth, 0, Length(rigth) - 2);

  DT := dm_master.GetDateTime;
  s := 'select ''' + asgn_time + ''' as asgn_time, ''' + chief +
    ''' as chief1, ''' + rigth + ''' as rigth1, a.*, ''' + e_hospital.Text +
    ''' as op_cmp_des, ''' + Ages(cds_old_search.FieldByName('op_birth')
      .AsDateTime, DT) + ''' as op_ages, ''' + AgesEng
    (cds_old_search.FieldByName('op_birth').AsDateTime, DT) +
    ''' as op_ages_eng from prt_reg_card a where a.pb_cmp_cd=''' +
    cds_old_search.FieldByName('pb_cmp_cd').AsString + ''' and a.pt_op_hn=''' +
    cds_old_search.FieldByName('op_hn').AsString + '''';
  MISC.App := application;
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.AFile := pchar(path + F_REPORT_PATH + 'reg_timeprocess.rtm');
  PRT.command_str1 := pchar(s);
  PRT.command_str2 := pchar(s);
  PRT.Caption := pchar(PRT.AFile);
  PRT.PRT := pchar('REG01_PRT');
  PRT.DeviceType := pchar('Printer');
  dm_prinserver.PrintServerRegProcess(MISC, PRT, e_hn.Text,
    MainFrm.bb_option.Down);
end;

procedure TSearchOldFram.cds_old_search_refresh;
begin
  cds_old_search.AfterScroll := nil;
  cds_old_search.Data := cds_old_search.DataRequest(cds_old_search.CommandText);
  { cds_old_search.Next;
    while cds_old_search.RecordCount>1 do
    begin
    cds_old_search.Delete;
    end; }
  cds_old_search.AfterScroll := cds_old_searchAfterScroll;
  cds_old_searchAfterScroll(cds_old_search);
end;

procedure TSearchOldFram.Ref;
begin
  cds_old_search.AfterScroll := nil;
  cds_old_search.Data := cds_old_search.DataRequest(cds_old_search.CommandText);
  { cds_old_search.Next;
    while cds_old_search.RecordCount>1 do
    begin
    cds_old_search.Delete;
    end; }
  cds_old_search.AfterScroll := cds_old_searchAfterScroll;
  cds_old_searchAfterScroll(cds_old_search);
end;
{$IFDEF SERIAL}

procedure TSearchOldFram.PrintReqCard(pb_cmp_cd, op_hn: string);
var
  s, A: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  MISC.App := application;
  MISC.RemoteServer := dm_master.socket_conn;
  if FileExists(path + F_REPORT_PATH + 'reg_request_card.rtm') then
  begin
    PRT.AFile := pchar(path + F_REPORT_PATH + 'reg_request_card.rtm');
  end
  else
  begin
    PRT.AFile := pchar('');
  end;

  PRT.DeviceType := pchar('Printer');

  PRT.Caption := pchar(PRT.AFile);
  PRT.PRT := pchar(DefaultPRT.PRT_REG);
  s :=
    'select b.op_hn_local, rtrim(ltrim(a.pb_pfx_des||'' ''||a.op_name||'' ''||a.op_sname)) as ptname, ' +
    'rtrim(ltrim(char(timestampdiff(256, char(current timestamp-a.op_birth)))))||'' ปี ''|| '
    + 'rtrim(ltrim(char(timestampdiff(64, char(current timestamp-a.op_birth))-(timestampdiff(256, char(current timestamp-a.op_birth))*12))))||'' เดือน '' as ages, ' + '(select max(x.op_vt_time) '
    + 'from (select max(op_vt_date), op_vt_time, pb_cmp_cd, op_hn from opt_visit group by op_vt_time, pb_cmp_cd, op_hn) as x where x.pb_cmp_cd=b.pb_cmp_cd and x.op_hn=a.op_hn ) as op_vt_time, ' + '(select max(op_vt_date) from opt_visit where pb_cmp_cd=b.pb_cmp_cd and op_hn=a.op_hn) as op_vt_date ' + 'from opm_pt a ' + 'left join opm_pt_local b on(b.op_hn=a.op_hn) ' + 'where b.pb_cmp_cd=' + QtdStr(pb_cmp_cd, ' and a.op_hn=') + QtdStr(op_hn, '');
  PRT.command_str1 := pchar(s);
  dm_prinserver.PrintServer(MISC, PRT, MainFrm.bb_option.Down);
end;
{$ENDIF}

procedure TSearchOldFram.g_searchDBTableView1SelectionChanged
  (Sender: TcxCustomGridTableView);
begin
  // Label1.Caption := TcxGridDBTableView(Sender).Columns[TcxGridDBTableView(Sender).Controller.FocusedItemIndex].DataBinding.FieldName;
  // GetTickImage;
end;

procedure TSearchOldFram.b_copyClick(Sender: TObject);
begin
  HN_COPY := cds_old_search.FieldByName('op_hn_local').AsString;
end;

procedure TSearchOldFram.cb_allPropertiesChange(Sender: TObject);
begin
  g_searchDBTableView1.OptionsView.GroupByBox := cb_all.Checked;
end;

procedure TSearchOldFram.b_scanerClick(Sender: TObject);
type

  TShowScan = function(MainApp: TApplication; fdm: TCustomRemoteServer;
    flang, fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, fhn,
    fan, fvt, fasgn: OleVariant; fvtdate, fasgndate: Tdate): OleVariant;
    StdCall;
var
  ShowScan: TShowScan;
  LibHandle: THandle;
  dlldata: OleVariant;
begin
  if not cds_old_search.Active then
  begin
    messagedlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;
  if cds_old_search.IsEmpty then
  begin
    messagedlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;
  LibHandle := LoadLibrary(pchar(ExtractFilePath(ParamStr(0))
        + 'bin\DocScan.DLL'));
  try
    if LibHandle = 0 then
      messagedlg('Unable to Load DocScan.DLL', mtError, [mbOK], 0);

    @ShowScan := GetProcAddress(LibHandle, 'ShowScan');
    if not(@ShowScan = nil) then
      dlldata := ShowScan(application,
        // dlluser.dll_RemoteServer,
        dm_master.socket_conn,
        OleVariant(dm_master.siLangDispatcher1.ActiveLanguage),
        // olevariant(dlluser.dll_user),
        OleVariant(''),
        // olevariant(dlluser.dll_use_cmp_cd),
        OleVariant(user.pb_cmp_cd),
        // olevariant(dlluser.dll_em_cmp_cd),
        OleVariant(''),
        // olevariant(dlluser.dll_em_cd ),
        OleVariant(''),
        // olevariant(dlluser.dll_dft_cmp_cd),
        OleVariant(''),
        // olevariant(dlluser.dll_dft_dep_cd),
        OleVariant(''),
        // olevariant(dlluser.dll_user_type),
        OleVariant(''),
        // olevariant(opt_visit.FieldByName('OP_HN').value),
        OleVariant(cds_old_search.FieldByName('OP_HN').Value),
        // olevariant(''),
        OleVariant(''),
        // olevariant(opt_visit.FieldByName('OP_VT_NO').value),
        OleVariant('0'),
        // olevariant(opt_visit.FieldByName('OP_ASGN_NO').value),
        OleVariant('0'),
        // opt_visit.FieldByName('OP_VT_DATE').value,
        0,
        // opt_visit.FieldByName('OP_ASGN_DATE').value);
        0);

  finally
    // FreeLibrary(LibHandle);
  end;
end;

procedure TSearchOldFram.b_summary_reptClick(Sender: TObject);
begin
  LoadPatientSummaryReport;
end;

procedure TSearchOldFram.bCaptureClick(Sender: TObject);
var
  SysDev: TSysDevEnum;
  JpegImage: TJPEGImage;
  cimg_id_image: TcxImage;
  ms: TMemoryStream;
begin
  if not(cds_old_search.Active) then
  begin
    ShowMessage('กรุณาค้นหาก่อน');
    exit;
  end;

  if trim(cds_old_search.FieldByName('op_hn').AsString) = '' then
  begin
    ShowMessage('กรุณาค้นหาก่อน');
    exit;
  end;

  frmLogin.e_user.Text := (user.pb_user_cd);
  frmLogin.e_password.Text := '';
  if frmLogin.ShowModal = mrCancel then
    exit;
  SysDev := TSysDevEnum.Create(CLSID_VideoInputDeviceCategory);
  try
    if SysDev.CountFilters = 0 then
    begin
      messagedlg('ไม่มีอุปกรณ์ถ่ายภาพ', mtError, [mbOK], 0);
      exit;
    end;
  finally
    SysDev.free;
  end;
  frmCapture := TfrmCapture.Create(Self);
  try
    if frmCapture.ShowModal = id_ok then
    begin
      try
        JpegImage := SmoothResizeBitmap2Jpeg
          (frmCapture.PicAccept[frmCapture.ACount].Bitmap, 500);
        if JpegImage <> nil then
        begin
          cimg_id_image := TcxImage.Create(Self);
          cimg_id_image.Picture.Assign(JpegImage);
          try
            ms := TMemoryStream.Create;
            cimg_id_image.Picture.Graphic.SaveToStream(ms);
            ImageService.SaveService(rsFace,
              cds_old_search.FieldByName('op_hn').AsString, ms);
            img_hn.Picture.Graphic.LoadFromStream(ms);
            // cds_old_search_refresh;
          finally
            ms.free;
          end;
        end;
      finally
        if JpegImage <> nil then
        begin
          FreeAndNil(cimg_id_image);
          FreeAndNil(JpegImage);
        end;
      end;
    end;
  finally
    frmCapture.free;
  end;
end;

procedure TSearchOldFram.PPItemizedPrint(PrintCount: integer);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if not cds_old_search.Active then
    exit;
  s1 := 'select * from v_Sticker_ppitem where pb_cmp_cd=''' + user.pb_cmp_cd +
    ''' and op_hn=''' + cds_old_search.FieldByName('op_hn').AsString + '''';
  try
    PRT.DeviceType := pchar('Screen');
    MISC.RemoteServer := dm_master.socket_conn;
    PRT.command_str1 := pchar(s1);
    PRT.Caption := pchar(path + F_REPORT_PATH + '');
    if FileExists(path + F_REPORT_PATH + 'Sticker_ppitem.rtm') then
      PRT.AFile := pchar(path + F_REPORT_PATH + 'Sticker_ppitem.rtm')
    else
      PRT.AFile := pchar('');
    PRT.Caption := pchar(PRT.AFile);
    PRT.PRT := pchar('REG01_PRT');
    PRT.DeviceType := pchar('Printer');
    dm_prinserver.PrintServerPPItemized(MISC, PRT, PrintCount,
      MainFrm.bb_option.Down, false);
  finally

  end;
end;

procedure TSearchOldFram.bPrintStickerClick(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if not cds_old_search.Active then
    exit;
  try
    if frmReaderForPPItemized = nil then
    begin
      frmReaderForPPItemized := TfrmReaderForPPItemized.Create(Self);
    end;
    frmReaderForPPItemized.PrintCount := DefaultHN.ppitemized_printcount;
    if frmReaderForPPItemized.ShowModal = id_ok then
    begin
      dm_prinserver.PrintSticker(cds_old_search.FieldByName('op_hn').AsString,
        frmReaderForPPItemized.PrintCount, MainFrm.bb_option.Down);
      { s1 :=
        'select * from v_Sticker_ppitem where pb_cmp_cd=''' +
        user.pb_cmp_cd + ''' and op_hn=''' + cds_old_search.FieldByName
        ('op_hn').AsString + '''';
        PRT.DeviceType := PChar('Screen');
        MISC.RemoteServer := dm_master.socket_conn;
        PRT.command_str1 := PChar(s1);
        PRT.Caption := PChar(Path + F_REPORT_PATH + '');
        if FileExists(Path + F_REPORT_PATH + 'Sticker_ppitem.rtm') then
        PRT.AFile := PChar(Path + F_REPORT_PATH + 'Sticker_ppitem.rtm')
        else
        PRT.AFile := PChar('');
        PRT.Caption := PChar(PRT.AFile);
        PRT.PRT := PChar('REG01_PRT');
        PRT.DeviceType := PChar('Printer');
        dm_prinserver.PrintServerPPItemized(MISC, PRT, frmReaderForPPItemized.PrintCount,
        MainFrm.bb_option.Down, false); }
    end;
  finally

  end;
end;

procedure TSearchOldFram.bPrtQRCodeIPDClick(Sender: TObject);
begin
  FPrintQRCodeIPD := TFPrintQRCodeIPD.Create(Self);
  try
    FPrintQRCodeIPD.ShowModal;
  finally
    FPrintQRCodeIPD.free;
  end;
end;

procedure TSearchOldFram.bScanClick(Sender: TObject);
begin

end;

{ procedure TSearchOldFram.SaveImage(HNGlogel: string);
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
  end; }

procedure TSearchOldFram.b_captureClick(Sender: TObject);

// var
// Jpg: TJPEGImage;
// SysDev: TSysDevEnum;
// begin
// SysDev := TSysDevEnum.Create(CLSID_VideoInputDeviceCategory);
// try
// if SysDev.CountFilters = 0 then
// begin
// messagedlg('ไม่มีอุปกรณ์ถ่ายภาพ', mtError, [mbOK], 0);
// exit;
// end;
// finally
// SysDev.free;
// end;
// if not cds_old_search.Active then
// begin
// messagedlg('ต้องค้นหาก่อน', mtError, [mbOK], 0);
// exit;
// end;
// if cds_old_search.RecordCount = -1 then
// begin
// messagedlg('ต้องค้นหาก่อน', mtError, [mbOK], 0);
// exit;
// end;
// frmCapture := TfrmCapture.Create(Self);
// try
// if frmCapture.ShowModal = id_ok then
// begin
// Jpg := TJPEGImage.Create;
// Jpg.Scale := jsEighth;
// Jpg.Smoothing := true;
// Jpg.ProgressiveEncoding := true;
// Jpg.PixelFormat := jf8Bit;
// Jpg.Assign(frmCapture.PicAccept[frmCapture.ACount].Bitmap);
// Jpg.SaveToFile(UpperCase(defaultCapture.Path + cds_old_search.FieldByName
// ('op_hn').AsString + '.jpg'));
// Jpg.free;
// end;
// finally
// frmCapture.free;
// end;
// end;
var
  SysDev: TSysDevEnum;
  JpegImage: TJPEGImage;
  GHN: string;

  procedure SavePicture;
  var
    ms: TMemoryStream;
  begin
    if not ImageRegURL.Enable then
      exit;
    ms := TMemoryStream.Create;
    try
      JpegImage.SaveToStream(ms);
      ImageService.SaveService(rsFace, GHN, ms);
    finally
      ms.free;
    end;
  end;

begin
  if not cds_old_search.Active then
    exit;
  if cds_old_search.RecordCount = 0 then
    exit;
  GHN := cds_old_search.FieldByName('op_hn').AsString;
  SysDev := TSysDevEnum.Create(CLSID_VideoInputDeviceCategory);
  try
    if SysDev.CountFilters = 0 then
    begin
      messagedlg('ไม่มีอุปกรณ์ถ่ายภาพ', mtError, [mbOK], 0);
      exit;
    end;
  finally
    SysDev.free;
  end;

  frmCapture := TfrmCapture.Create(Self);
  try
    if frmCapture.ShowModal = id_ok then
    begin
      try
        JpegImage := SmoothResizeBitmap2Jpeg
          (frmCapture.PicAccept[frmCapture.ACount].Bitmap, 500);
        if JpegImage <> nil then
        begin
          SavePicture;
          img_hn.Picture.Graphic := JpegImage;
          // JpegImage.SaveToStream();
          // cimg_id_image.Picture.Assign(JpegImage);
          // FaceStatus := psChange;
        end;
      finally
        if JpegImage <> nil then
        begin
          FreeAndNil(JpegImage);
          // ImageFlag := true;
        end;
      end;
    end;
  finally
    frmCapture.free;
  end;
end;

end.
