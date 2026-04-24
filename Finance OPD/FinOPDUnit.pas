unit FinOPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxLookAndFeelPainters, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, StdCtrls,
  ExtCtrls, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxButtonEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxButtons,
  cxContainer, cxTextEdit, ActnList, ImgList, CommonKHS, DBClient,
  cxCheckBox, SConnect, MConnect, Menus, Grids, DBGrids, cxCurrencyEdit,
  cxSplitter, cxPC, siComp, Commondll, CommonDllClient, cxDBEdit,
  cxImageComboBox, RzCommon, IdBaseComponent, IdComponent, IdIPWatch,
  cxImage, cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, ImageService, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  ComCtrls, dxCore, cxDateUtils, cxNavigator, ItemListCheckUnit, FinanceModelUnit, PrtTotalIPDUnit, dmPrintUnit,
  UpdateFinanceXlsxUnit, IdTCPConnection, IdTCPClient, IdHTTP, IdMultipartFormData, ComObj, DBXJSON, DateUtils, SuperObject, supertypes;
{$INCLUDE ..\DEF.PAS}

type
  TFinOPDFra = class(TFrame)
    al_main: TActionList;
    at_doctor_fee: TAction;
    at_order_fin: TAction;
    at_total_money: TAction;
    at_doc_essential: TAction;
    at_free: TAction;
    at_change_right: TAction;
    at_part: TAction;
    at_change: TAction;
    at_seetotal: TAction;
    imgl_main: TImageList;
    at_search: TAction;
    at_clear: TAction;
    cds_search: TClientDataSet;
    ds_search: TDataSource;
    cds_searchop_hn: TStringField;
    cds_searchop_hn_local: TStringField;
    cds_searchptname: TStringField;
    cds_searchop_vt_no: TIntegerField;
    cds_searchop_asgn_no: TIntegerField;
    cds_searchfn_pay_des: TStringField;
    cds_searchdr_name: TStringField;
    cds_searchop_asgn_sts_pb_rec_des: TStringField;
    cds_searchph_sts_pb_rec_des: TStringField;
    cds_searchop_asgn_date: TDateField;
    cds_searchop_ph_date: TDateTimeField;
    cds_searchcal_order: TIntegerField;
    cds_searchop_name: TStringField;
    cds_searchop_sname: TStringField;
    cxSplitter1: TcxSplitter;
    cds_searchph_sts: TStringField;
    cds_searchlb_sts: TStringField;
    cds_searchxr_sts: TStringField;
    cds_searchdf_sts: TStringField;
    cds_searchad_sts: TStringField;
    cds_searchphy_sts: TStringField;
    cds_searchkny_sts: TStringField;
    cds_searchdtl_sts: TStringField;
    cds_searchothr_sts: TStringField;
    cds_update: TClientDataSet;
    cds_searchdr_cd: TStringField;
    cds_searchfn_pay_cd: TStringField;
    cds_searchop_vt_sts: TStringField;
    cds_searchop_asgn_sts: TStringField;
    cds_searchop_vt_date: TDateField;
    cxPageControl1: TcxPageControl;
    p_search: TcxTabSheet;
    Label31: TLabel;
    Label33: TLabel;
    Label32: TLabel;
    Label11: TLabel;
    Label68: TLabel;
    Label54: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label9: TLabel;
    e_name: TcxTextEdit;
    e_surname: TcxTextEdit;
    e_old_search: TcxButton;
    b_old_clr: TcxButton;
    e_bydate: TcxDateEdit;
    e_hn: TcxTextEdit;
    e_local_hn: TcxTextEdit;
    cb_state: TcxComboBox;
    e_hos_cd: TcxTextEdit;
    cb_group_drug: TcxCheckBox;
    e_vt_no: TcxCurrencyEdit;
    e_asgn_no: TcxCurrencyEdit;
    cb_group: TcxCheckBox;
    cxPageControl2: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Panel2: TPanel;
    b_doctor_fee: TcxButton;
    b_order_fin: TcxButton;
    b_total_money: TcxButton;
    b_doc_essential: TcxButton;
    b_free: TcxButton;
    b_change_right: TcxButton;
    b_part: TcxButton;
    b_seetotal: TcxButton;
    g_main: TcxGrid;
    g_mainDBTableView1: TcxGridDBTableView;
    tv_no: TcxGridDBColumn;
    tv_op_asgn_date: TcxGridDBColumn;
    tv_op_hn: TcxGridDBColumn;
    tv_op_hn_local: TcxGridDBColumn;
    tv_ptname: TcxGridDBColumn;
    tv_op_vt_no: TcxGridDBColumn;
    tv_op_asgn_no: TcxGridDBColumn;
    tv_op_asgn_sts_pb_rec_des: TcxGridDBColumn;
    tv_ph_sts_pb_rec_des: TcxGridDBColumn;
    tv_fn_pay_des: TcxGridDBColumn;
    tv_dr_name: TcxGridDBColumn;
    tv_op_ph_date: TcxGridDBColumn;
    g_mainDBTableView1Column1: TcxGridDBColumn;
    g_mainLevel1: TcxGridLevel;
    p_sts: TPanel;
    PharShape: TShape;
    Label4: TLabel;
    Label5: TLabel;
    LabShape: TShape;
    Label6: TLabel;
    XrayShape: TShape;
    Label7: TLabel;
    DfShape: TShape;
    AdmitShape: TShape;
    Label8: TLabel;
    PhyShape: TShape;
    KnyShape: TShape;
    DenShape: TShape;
    OthrShape: TShape;
    Label10: TLabel;
    Label1: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    cxSplitter2: TcxSplitter;
    vt_op_asgn_sts: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxred: TcxStyle;
    cxSoftRed: TcxStyle;
    cxCancel: TcxStyle;
    Shape1: TShape;
    Label14: TLabel;
    Shape2: TShape;
    Label15: TLabel;
    Shape3: TShape;
    Label16: TLabel;
    at_document: TAction;
    cds_searchfn_pay: TCurrencyField;
    cds_searchfn_paid: TCurrencyField;
    tv_fn_pay: TcxGridDBColumn;
    tv_fn_paid: TcxGridDBColumn;
    cds_searchfn_arrear_pay: TCurrencyField;
    tv_fn_arrear_pay: TcxGridDBColumn;
    cxWhite: TcxStyle;
    cxout: TcxStyle;
    siLang1: TsiLang;
    cb_byvnpn: TcxCheckBox;
    cds_common: TClientDataSet;
    cds_searchop_vt_sts_des: TStringField;
    g_mainDBTableView1Column2: TcxGridDBColumn;
    cds_paids: TClientDataSet;
    cds_searchop_vt_fn_sts: TStringField;
    cds_searchop_asgn_fn_sts: TStringField;
    cds_fnsumkeep: TClientDataSet;
    cds_fnsumkeepOP_HN: TStringField;
    cds_fnsumkeepFN_CD: TStringField;
    cds_fnsumkeepFN_DESTHI: TStringField;
    cds_fnsumkeepTOTAL_PAY: TFloatField;
    cds_finkeep: TClientDataSet;
    cds_finkeepfn_cd: TStringField;
    cds_finkeepfn_desthi: TStringField;
    cds_finkeeppb_now: TDateTimeField;
    cds_finkeepfn_amt: TCurrencyField;
    cds_finkeeppb_dep_des: TStringField;
    cds_finkeeppb_dep_cd: TStringField;
    cds_finkeepop_asgn_no: TIntegerField;
    cds_finkeepop_vt_no: TIntegerField;
    cds_finkeepdr_cd: TStringField;
    cds_finkeepdr_des: TStringField;
    cds_finkeepdf_cd: TStringField;
    cds_finkeepdf_des: TStringField;
    cds_finkeepop_asgn_date: TDateField;
    cds_finkeepfn_paid: TCurrencyField;
    cds_finkeepop_vt_date: TDateField;
    cds_finkeepdr_cmp_cd: TStringField;
    cds_finkeepdr_wrk_type: TStringField;
    cds_finkeepdf_amt: TFloatField;
    tv_op_vt_fn_sts: TcxGridDBColumn;
    tv_op_asgn_fn_sts: TcxGridDBColumn;
    cds_fnsumkeepOP_VT_NO: TIntegerField;
    cds_fnsumkeepOP_VT_DATE: TDateField;
    b_fin_split: TcxButton;
    at_fin_spilt: TAction;
    cxButton1: TcxButton;
    at_pay_close: TAction;
    Shape4: TShape;
    Label17: TLabel;
    cxpaidcomplete: TcxStyle;
    b_content: TcxButton;
    at_content: TAction;
    cxButton2: TcxButton;
    vt_fn_disc_amt: TcxGridDBColumn;
    cds_searchfn_disc_amt: TCurrencyField;
    ORShape: TShape;
    Label18: TLabel;
    cds_searchor_sts: TStringField;
    b_extra: TcxButton;
    at_extra: TAction;
    at_deposit: TAction;
    b_deposit: TcxButton;
    at_tranfer: TAction;
    cds_temp: TClientDataSet;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    F121: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    F81: TMenuItem;
    F51: TMenuItem;
    atdocument1: TMenuItem;
    F31: TMenuItem;
    F32: TMenuItem;
    F41: TMenuItem;
    N5: TMenuItem;
    F111: TMenuItem;
    F61: TMenuItem;
    cds_finkeepfn_balanced: TCurrencyField;
    cds_finkeepfn_trn_date: TDateField;
    Action1: TAction;
    cds_message: TClientDataSet;
    b_message: TcxButton;
    at_message: TAction;
    b_chage_doc: TcxButton;
    at_change_doc: TAction;
    g_mainDBTableView1Column3: TcxGridDBColumn;
    cxMaroon: TcxStyle;
    Shape5: TShape;
    Label19: TLabel;
    cds_searchOP_MEMO: TMemoField;
    at_receive: TAction;
    at_unlock: TAction;
    at_action_send: TAction;
    N6: TMenuItem;
    N7: TMenuItem;
    IPD1: TMenuItem;
    NM7: TMenuItem;
    N8: TMenuItem;
    g_mainDBTableView1STS: TcxGridDBColumn;
    cds_searchpb_now_cd: TStringField;
    cds_searchpb_now_type: TStringField;
    il_image: TImageList;
    cds_searchSign: TStringField;
    cxImageList1: TcxImageList;
    cds_searchip_an: TStringField;
    ImageList1: TImageList;
    sts_retry: TShape;
    t_main: TTimer;
    cb_serail: TcxCheckBox;
    g_mainDBTableView1Column4: TcxGridDBColumn;
    cds_searchpb_now_comname: TStringField;
    cb_search_all: TcxCheckBox;
    g_mainDBTableView1Column5: TcxGridDBColumn;
    at_payout: TAction;
    cxButton3: TcxButton;
    b_deposit_extra: TcxButton;
    cxButton4: TcxButton;
    b_scaner: TcxButton;
    cds_check: TClientDataSet;
    b_ar: TcxButton;
    b_extraaccount: TcxButton;
    b_doc_essential_extraacc: TcxButton;
    cxButton5: TcxButton;
    at_cancelfree: TAction;
    img_hn: TcxImage;
    b_auto: TcxButton;
    atAutoFinance: TAction;
    b_autodf: TcxButton;
    cds_searchdr_cmp_cd: TStringField;
    cds_searchar_code: TStringField;
    cxButton6: TcxButton;
    b_rigth: TcxButton;
    cds_searchop_chief: TStringField;
    op_chief: TcxGridDBColumn;
    cds_searchfn_amount: TCurrencyField;
    cds_searchaccident_sts: TStringField;
    g_mainDBTableView1Column6: TcxGridDBColumn;
    g_mainDBTableView1Column7: TcxGridDBColumn;
    cb_optimize: TcxCheckBox;
    cds_fnsumkeepFN_ORDERBY: TIntegerField;
    cds_fnsumkeepPB_CMP_CD: TStringField;
    cds_fnsumkeepfn_pay_cd: TStringField;
    g_mainDBTableView1Column8: TcxGridDBColumn;
    cds_searchSENDDEPDES: TStringField;
    b_pay: TcxButton;
    b_update: TcxButton;
    b_faxclaim: TcxButton;
    SaveDialog1: TSaveDialog;
    b_pack: TcxButton;
    procedure at_clearExecute(Sender: TObject);
    procedure e_vt_noPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure at_searchExecute(Sender: TObject);
    procedure cds_searchCalcFields(DataSet: TDataSet);
    procedure cds_searchAfterScroll(DataSet: TDataSet);
    procedure e_bydateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cb_groupPropertiesChange(Sender: TObject);
    procedure at_doctor_feeExecute(Sender: TObject);
    procedure at_order_finExecute(Sender: TObject);
    procedure g_mainDBTableView1StylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure at_doc_essentialExecute(Sender: TObject);
    procedure cb_group_drugPropertiesChange(Sender: TObject);
    procedure cb_bydatePropertiesChange(Sender: TObject);
    procedure cds_finkeepCalcFields(DataSet: TDataSet);
    procedure at_fin_spiltExecute(Sender: TObject);
    procedure at_freeExecute(Sender: TObject);
    procedure at_pay_closeExecute(Sender: TObject);
    procedure cds_searchAfterClose(DataSet: TDataSet);
    procedure at_contentExecute(Sender: TObject);
    procedure at_extraExecute(Sender: TObject);
    procedure b_changeClick(Sender: TObject);
    procedure at_depositExecute(Sender: TObject);
    procedure at_tranferExecute(Sender: TObject);
    procedure Action1Execute(Sender: TObject);
    procedure b_extraClick(Sender: TObject);
    procedure at_messageExecute(Sender: TObject);
    procedure at_change_docExecute(Sender: TObject);
    procedure at_receiveExecute(Sender: TObject);
    procedure at_unlockExecute(Sender: TObject);
    procedure at_action_sendExecute(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure t_mainTimer(Sender: TObject);
    procedure cb_statePropertiesChange(Sender: TObject);
    procedure e_bydatePropertiesChange(Sender: TObject);
    procedure cb_serailClick(Sender: TObject);
    procedure g_mainDBTableView1EditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure g_mainDBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cb_search_allClick(Sender: TObject);
    procedure at_payoutExecute(Sender: TObject);
    procedure b_deposit_extraClick(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure b_scanerClick(Sender: TObject);
    procedure b_arClick(Sender: TObject);
    procedure b_extraaccountClick(Sender: TObject);
    procedure b_doc_essential_extraaccClick(Sender: TObject);
    procedure at_cancelfreeExecute(Sender: TObject);
    procedure img_hnClick(Sender: TObject);
    procedure atAutoFinanceExecute(Sender: TObject);
    procedure b_autodfClick(Sender: TObject);
    procedure cxButton6Click(Sender: TObject);
    procedure b_rigthClick(Sender: TObject);
    procedure b_payClick(Sender: TObject);
    procedure b_updateClick(Sender: TObject);
    procedure b_faxclaimClick(Sender: TObject);
    procedure b_packClick(Sender: TObject);
  private
    { Private declarations }
    FTiming: integer;
  public
    { Public declarations }
    part: string;
    OwnerHandle: THandle;
    procedure Search_nocommand;

    procedure CommandExec(socket_conn: TSocketConnection);
    procedure Initialize;
    procedure Finallylize;
    procedure SearchNonDate;
    procedure SearchByDate;
    procedure AutoSearch;
    procedure AKeyPreview(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure AOnMessage(var Msg: TMsg; var Handled: Boolean);
    procedure EnableSTS;
    procedure messagepart;
    procedure UploadExcelFile(filename: string);
    procedure ExportJsonToXls_SuperObject(const AJsonText: string);
    procedure ExportJsonToCsv(const path: string; const AJsonText: string);

    function CsvEscape(const S: string): string;
    procedure SaveTextUTF8Bom(const FileName, Text: string);
    procedure ExportRefUpdateJsonToCsv(const AJsonText, AXlsxFileName: string);
    procedure ExportJsonToCsvReadable(const AJsonText, AXlsxFileName: string);
    function check_icd10: Boolean;

    function OpenFinance(companyCode: string; visitDate: TDate; visitNumber: integer;  hospitalnumber: string): TFinances;
//    procedure GetAR;
    // procedure GroupSum(asgn_no_grp: string);
    // procedure GetBalanced(asgn_no_grp: string; vt_no: integer; vt_date:TDateTime);
  end;

  // function FinOPDFraRun(self: TComponent; socket_conn: TSocketConnection): TFinOPDFra;
function ShowPatMove(MainApp: TApplication; Remote: TCustomRemoteServer;
  sndrcv, who, lang, user, usecmp, emp, dftdep, usertype, an,
  asgnno: OleVariant; asgndate: TDate): bool; StdCall; External 'Patmove.dll';

procedure DFChargeAuto(ADm: TCustomRemoteServer; AUser, AUseCmp, AEmpCmp, AEmp, ADftCmp,
  ADftDep, AUsertype, AVtNo, AAsgnNo :OleVariant ; AVtDate, AAsgnDate: Tdate);
  StdCall; External 'bin\DailyDfChargeAuto.dll';

implementation

uses DoctorFeeUnit, OPDKeepFrmUnit, DocumentFNOPDUnit, dmRegUnit,
  dmMasterUnit, FinOrderRigthUnit, ExtraUnit, SendMsgFrm,
  frmDocUnit, FinCheckMainUnit, MainUnit, DepositAPUnit, DepositListUnit,
  DepositPayOutUnit, frmShowImageUnit, frmPasswordUnit,
  Contract, frmExtraAccountUnit, DocumentFAEXTRAAccOPDUnit, frmAutoFinanceUnit, frmARBelowHNUnit;
{$R *.dfm}

// function TFinOPDFra. FinOPDFraRun(self: TComponent; socket_conn: TSocketConnection): TFinOPDFra;
procedure TFinOPDFra.CommandExec(socket_conn: TSocketConnection);
begin
  // e_bydate.Date := Trunc(GetDateTimeFromServer(socket_conn));
  e_bydate.Date := Trunc(dm_master.GetDateTime);
  cb_state.ItemIndex := 0;
  cds_search.RemoteServer := socket_conn;
  cds_search.ProviderName := 'dsp_cmd';
  cds_update.RemoteServer := socket_conn;
  cds_update.ProviderName := 'dsp_cmd';
  cds_common.RemoteServer := socket_conn;
  cds_common.ProviderName := 'dsp_cmd';
  cds_fnsumkeep.RemoteServer := socket_conn;
  cds_fnsumkeep.ProviderName := 'dsp_cmd';
  cds_paids.RemoteServer := socket_conn;
  cds_paids.ProviderName := 'dsp_cmd';
  cds_finkeep.RemoteServer := socket_conn;
  cds_finkeep.ProviderName := 'dsp_cmd';
  e_hos_cd.Text := user.pb_cmp_des;
  Initialize;
{$IFDEF SERIAL}
  AutoSearch;
  // t_main.Enabled := true;
{$ENDIF}
  // t_mainTimer(nil);
  // Application.OnMessage
end;

procedure TFinOPDFra.at_clearExecute(Sender: TObject);
begin
  SetPanalTextDef(p_search, 1);
  if e_vt_no.Enabled then
    e_vt_no.SetFocus
  else
    e_local_hn.SetFocus;
  // e_bydate.Text := '';
end;

procedure TFinOPDFra.Finallylize;
begin
  cb_state.ItemIndex := 0;
  e_bydate.Date := now;
end;

//procedure TFinOPDFra.GetAR;
//begin
//  sText := 'select rtrim(CAST(CAST(ROW_NUMBER() OVER () AS CHAR(3)) AS VARCHAR(3))) id,pb_cmp_cd,op_hn, '
//        +'op_ar_cd ar_cd,op_ar_des ar_des,op_opd_amount,op_er_amount,op_importance '
////  sText := 'select ROW_NUMBER() OVER () id,pb_cmp_cd,op_hn,op_ar_cd ar_cd,op_ar_des ar_des,op_opd_amount,op_importance '
//        +'from V_FNM_AR_M3 '
//        +'where pb_cmp_cd='''+user.pb_cmp_cd+''' and op_hn='''+HN+''' and op_end >= '''+FormatDateTime('yyyy-mm-dd', dm_master.GetDateTime)+''' order by op_importance';
//  cds_ar.Close;
//  cds_ar.CommandText := sText;
//  cds_ar.Open;
//end;

procedure TFinOPDFra.Initialize;
begin
  t_main.Interval := TimeInterval;
  at_doctor_fee.Enabled := false;
  if (DefaultHN.AccountUser) then
    at_order_fin.Enabled := true
  else
    at_order_fin.Enabled := false;
  at_total_money.Enabled := false;
  at_doc_essential.Enabled := false;
  at_free.Enabled := false;
  at_change_right.Enabled := false;
  at_part.Enabled := false;
  at_seetotal.Enabled := false;
  at_change.Enabled := false;
  at_document.Enabled := false;
  at_fin_spilt.Enabled := false;
  at_pay_close.Enabled := false;
  at_content.Enabled := false;
  at_extra.Enabled := false;
  at_deposit.Enabled := false;
  at_search.Enabled := true;
  at_clear.Enabled := true;

  // if cb_byvnpn.Visible then
end;

procedure TFinOPDFra.SearchByDate;
var
  S: string;
  d: Double;
  T: Boolean;
begin
{$IFDEF PARALEL}
  try
    at_search.Enabled := false;
    S := 'select * from fin_op_search6_uc where pb_cmp_cd=' + QtdStr
      (user.pb_cmp_cd, ' and ');
    if cb_byvnpn.Checked then
    begin
      S := S + 'op_vt_date=' + QtdBDMY_WO_TIME(e_bydate.Date, ' and ');

      if trim(e_vt_no.Text) <> '' then
      begin
        S := S + 'op_vt_no=' + QtdStr(strtoint(e_vt_no.Text), ' and ');
      end;

      if trim(e_asgn_no.Text) <> '' then
      begin
        S := S + 'op_asgn_no=' + QtdStr(strtoint(e_asgn_no.Text), ' and ');
      end;
    end
    else
    begin
      S := S + 'op_vt_date=' + QtdBDMY_WO_TIME(e_bydate.Date, ' and ');

      if trim(e_hn.Text) <> '' then
      begin
        S := S + 'op_hn = ' + QtdStr(e_hn.Text, ' and ');
        exit;
      end;

      if trim(e_local_hn.Text) <> '' then
      begin
        S := S + 'op_hn_local = ' + QtdStr(e_local_hn.Text, ' and ');
        exit;
      end;

      if trim(e_name.Text) <> '' then
      begin
        S := S + 'op_name like ' + QtdStr(e_name.Text + '%', ' and ');
      end;

      if trim(e_surname.Text) <> '' then
      begin
        S := S + 'op_sname like ' + QtdStr(e_surname.Text + '%', ' and ');
      end;
    end;
  finally
    case cb_state.ItemIndex of
      0:
        begin
          // s := s+' op_vt_fn_sts='''' and op_asgn_sts<>''CANCEL'' and ';
          S := S + ' op_asgn_fn_sts='''' and op_asgn_sts<>''CANCEL'' and ';
        end;
      1:
        begin
          // s := s+' ((op_vt_fn_sts=''LOCKED'') or (op_vt_fn_sts=''NOPAYMENT'')) and op_asgn_sts<>''CANCEL'' and ';
          S := S +
            ' ((op_asgn_fn_sts=''LOCKED'') or (op_asgn_fn_sts=''NOPAYMENT'')) and op_asgn_sts<>''CANCEL'' and ';
        end;
      2:
        begin
          S := S + ' op_asgn_sts<>''CANCEL'' and ';
        end;
    end;

    S := ACQtdStr(S, 5);
    S := S + ' order by op_vt_no, op_asgn_no ';
    cds_search.CommandText := S;
    /// cds_search.DisableControls;
    try
      cds_search.AfterScroll := nil;
      cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
      T := false;
      if (cds_search.RecordCount > 1) and (cds_search.RecordCount < 3) then
        while not cds_search.Eof do
        begin
          if (cds_search.FieldByName('fn_pay').AsCurrency - (cds_search.FieldByName('fn_disc_amt').AsCurrency + cds_search.FieldByName('fn_paid').AsCurrency) < 0) then
          begin
            // d := (cds_search.FieldByName('fn_disc_amt').AsFloat+cds_search.FieldByName('fn_paid').AsFloat)-cds_search.FieldByName('fn_pay').AsFloat;
            T := true;
          end;
          cds_search.Next;
        end;
      if T then
      begin
        // cds_search.Filter := 'fn_pay>=0 and fn_paid=0';
        // cds_search.Filtered := true;
        cds_search.AutoCalcFields := false;
        cds_search.First;
        {while not cds_search.Eof do
        begin
          cds_search.Edit;
          cds_search.FieldByName('fn_paid').AsCurrency := cds_search.FieldByName
            ('fn_pay').AsCurrency - cds_search.FieldByName('fn_disc_amt')
            .AsCurrency;
          cds_search.FieldByName('fn_paid').AsCurrency := cds_search.FieldByName
            ('fn_pay').AsCurrency - cds_search.FieldByName('fn_disc_amt')
            .AsCurrency;
          cds_search.Post;
          cds_search.Next;
        end;}
      end;

      //
      // cds_search.Filter := 'fn_arrear_pay<0';
      // cds_search.Filtered := true;
      // if (cds_search.FieldByName('fn_pay').AsFloat-(cds_search.FieldByName('fn_disc_amt').AsFloat+cds_search.FieldByName('fn_arrear_pay').AsFloat)>=1) or
      // (cds_search.FieldByName('fn_pay').AsFloat-(cds_search.FieldByName('fn_disc_amt').AsFloat+cds_search.FieldByName('fn_arrear_pay').AsFloat)=0) or
      // (cds_search.FieldByName('fn_pay').AsFloat-(cds_search.FieldByName('fn_disc_amt').AsFloat+cds_search.FieldByName('fn_arrear_pay').AsFloat)<=-1) then
      // begin
      // cds_search.Filter := 'fn_pay>=0';
      // cds_search.Filtered := true;
      // if cds_search.

      // end;
      // cds_search.Last;
    finally
      cds_search.Filter := '';
      cds_search.Filtered := false;
      cds_search.EnableControls;
      cds_search.AfterScroll := cds_searchAfterScroll;
      cds_searchAfterScroll(cds_search);
      cds_search.AutoCalcFields := true;
      at_search.Enabled := true;
      if cds_search.IsEmpty then
      begin
        MessageDlg('ไม่พบข้อมมูล', mtWarning, [mbOK], 0);
      end;
    end;
  end;
{$ENDIF}
{$IFDEF SERIAL}
  try
    S := 'select * from fin_op_search where pb_cmp_cd=' + QtdStr(user.pb_cmp_cd, ' and pb_now_cd=') + QtdStr(user.pb_dep_cd, ' and ');

    if cb_byvnpn.Checked then
    begin
      S := S + 'op_vt_date=' + QtdBDMY_WO_TIME(e_bydate.Date, ' and ');

      if trim(e_vt_no.Text) <> '' then
      begin
        S := S + 'op_vt_no=' + QtdStr(strtoint(e_vt_no.Text), ' and ');
      end;

      if trim(e_asgn_no.Text) <> '' then
      begin
        S := S + 'op_asgn_no=' + QtdStr(strtoint(e_asgn_no.Text), ' and ');
      end;
    end
    else
    begin
      S := S + 'op_vt_date=' + QtdBDMY_WO_TIME(e_bydate.Date, ' and ');

      if trim(e_hn.Text) <> '' then
      begin
        S := S + 'op_hn = ' + QtdStr(e_hn.Text, ' and ');
        exit;
      end;

      if trim(e_local_hn.Text) <> '' then
      begin
        S := S + 'op_hn_local = ' + QtdStr(e_local_hn.Text, ' and ');
        exit;
      end;

      if trim(e_name.Text) <> '' then
      begin
        S := S + 'op_name like ' + QtdStr(e_name.Text + '%', ' and ');
      end;

      if trim(e_surname.Text) <> '' then
      begin
        S := S + 'op_sname like ' + QtdStr(e_surname.Text + '%', ' and ');
      end;
    end;
  finally
    case cb_state.ItemIndex of
      0:
        begin
          S := S + ' op_vt_fn_sts='''' and op_asgn_sts<>''CANCEL'' and ';
        end;
      1:
        begin
          S := S +
            ' ((op_vt_fn_sts=''LOCKED'') or (op_vt_fn_sts=''NOPAYMENT'')) and op_asgn_sts<>''CANCEL'' and ';
        end;
      2:
        begin
          S := S + ' op_asgn_sts<>''CANCEL'' and ';
        end;
    end;

    S := ACQtdStr(S, 5);
    S := S + ' order by op_vt_no, op_asgn_no ';
    cds_search.CommandText := S;
    try
      cds_search.AfterScroll := nil;
      cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
      // if cds_search.fi

    finally
      cds_search.AfterScroll := cds_searchAfterScroll;
      cds_searchAfterScroll(cds_search);
    end;
  end;
{$ENDIF}
end;

procedure TFinOPDFra.SearchNonDate;
begin

end;

procedure TFinOPDFra.e_vt_noPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  if trim(string(DisplayValue)) <> '' then
  begin
    try
      strtoint(DisplayValue);
    except
      ErrorText := 'กรอกข้อมูลเป็นจำนวนเต็มเท่านั้น เช่น 1, 2, 5 ';
      Error := true;
    end;
  end
  else
  begin
    ErrorText := 'กรอกข้อมูลเป็นจำนวนเต็มเท่านั้น เช่น 1, 2, 5 ';
    Error := true;
  end;
end;

procedure TFinOPDFra.at_searchExecute(Sender: TObject);
begin
  // MessageWaiting;
  try
{$IFDEF PARALEL}
    SearchByDate;
{$ENDIF}
{$IFDEF SERIAL}
    AutoSearch;
{$ENDIF}
  finally
    // MessageWaiting(false);
  end;
end;

procedure TFinOPDFra.cds_searchCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cal_order').AsInteger := DataSet.RecNo;
{$IFDEF SERIAL}
  if trim(DataSet.FieldByName('pb_now_comname').AsString) = '' then
  begin
    DataSet.FieldByName('Sign').AsString := 'X';
  end
  else if trim(DataSet.FieldByName('pb_now_comname').AsString) = trim(COMNAME)
    then
  begin
    DataSet.FieldByName('Sign').AsString := 'T';
  end
  else
  begin
    DataSet.FieldByName('Sign').AsString := 'F';
  end;
{$ENDIF}

  // DataSet.FieldByName('fn_arrear_pay').AsCurrency := 0;


  // update 15/01/2008
  { if (DataSet.FieldByName('fn_pay').AsCurrency-DataSet.FieldByName('fn_paid').AsCurrency)=1 then
    begin
    DataSet.FieldByName('fn_pay').AsCurrency := DataSet.FieldByName('fn_pay').AsCurrency-1;
    DataSet.FieldByName('fn_arrear_pay').AsCurrency := 0;
    end
    else
    begin
    DataSet.FieldByName('fn_arrear_pay').AsCurrency := DataSet.FieldByName('fn_pay').AsCurrency-DataSet.FieldByName('fn_paid').AsCurrency;
    end; }

  { if (DataSet.FieldByName('fn_paid').AsCurrency+DataSet.FieldByName('fn_disc_amt').AsCurrency)=
    DataSet.FieldByName('fn_pay').AsCurrency then
    begin
    DataSet.FieldByName('fn_arrear_pay').AsCurrency := 0;
    end
    else
    begin
    DataSet.FieldByName('fn_arrear_pay').AsCurrency :=
    DataSet.FieldByName('fn_pay').AsCurrency-DataSet.FieldByName('fn_paid').AsCurrency+DataSet.FieldByName('fn_disc_amt').AsCurrency;
    end;

    if DataSet.FieldByName('fn_pay').AsInteger=DataSet.FieldByName('fn_paid').AsInteger then
    begin
    DataSet.FieldByName('fn_disc_amt').AsCurrency := 0;
    end;

    if (DataSet.FieldByName('fn_pay').AsInteger=(DataSet.FieldByName('fn_paid').AsInteger+DataSet.FieldByName('fn_disc_amt').AsInteger)) then
    begin
    DataSet.FieldByName('fn_arrear_pay').AsCurrency := 0;
    end; }
  // end update 15/01/2008

  if (DataSet.FieldByName('fn_paid').AsCurrency + DataSet.FieldByName('fn_disc_amt').AsCurrency) = DataSet.FieldByName('fn_pay').AsCurrency then
  begin
    DataSet.FieldByName('fn_arrear_pay').AsCurrency := 0;
  end
  else
  begin
    DataSet.FieldByName('fn_arrear_pay').AsCurrency := round(DataSet.FieldByName('fn_pay').AsCurrency - DataSet.FieldByName('fn_paid').AsCurrency - DataSet.FieldByName('fn_disc_amt').AsCurrency);
    if DataSet.FieldByName('fn_pay').AsFloat > 1 then
    begin
      if DataSet.FieldByName('fn_arrear_pay').AsFloat = 1 then
      begin
        DataSet.FieldByName('fn_pay').AsFloat := DataSet.FieldByName('fn_pay').AsFloat - 1;
        DataSet.FieldByName('fn_arrear_pay').AsFloat := 0;
      end;
      if DataSet.FieldByName('fn_arrear_pay').AsFloat = -1 then
      begin
        DataSet.FieldByName('fn_pay').AsFloat := DataSet.FieldByName('fn_pay').AsFloat + 1;
        DataSet.FieldByName('fn_arrear_pay').AsFloat := 0;
      end;
    end;
  end;

  { if DataSet.FieldByName('fn_pay').AsCurrency=DataSet.FieldByName('fn_paid').AsCurrency then
    begin
    DataSet.FieldByName('fn_disc_amt').AsCurrency := 0;
    end; }

  { if (DataSet.FieldByName('op_vt_fn_sts').AsString='LOCKED') then
    DataSet.FieldByName('op_vt_fn_sts').AsString := 'ปิดใบยา';
    if (DataSet.FieldByName('op_vt_fn_sts').AsString='NOPAYMENT') then
    DataSet.FieldByName('op_vt_fn_sts').AsString := 'ไม่มีค่าใช้จ่าย';

    if (DataSet.FieldByName('op_vt_fn_sts').AsString<>'ปิดใบยา') and
    (DataSet.FieldByName('op_vt_fn_sts').AsString<>'ไม่มีค่าใช้จ่าย') then
    begin
    if DataSet.FieldByName('fn_pay').AsFloat>0 then
    begin
    if ((DataSet.FieldByName('fn_pay').AsFloat-DataSet.FieldByName('fn_disc_amt').AsFloat)=DataSet.FieldByName('fn_paid').AsFloat) then
    begin
    DataSet.FieldByName('op_vt_fn_sts').AsString := 'ชำระแล้ว';

    end
    else
    if DataSet.FieldByName('fn_paid').AsFloat>0 then
    if (DataSet.FieldByName('fn_pay').AsFloat>DataSet.FieldByName('fn_paid').AsFloat) then
    begin
    DataSet.FieldByName('op_vt_fn_sts').AsString := 'ค้างชำระ';
    end;
    end;
    end; }

  DataSet.FieldByName('op_vt_fn_sts').AsString := '';
  if (DataSet.FieldByName('op_asgn_fn_sts').AsString = 'LOCKED') then
    DataSet.FieldByName('op_vt_fn_sts').AsString := 'ปิดใบยา';
  if (DataSet.FieldByName('op_asgn_fn_sts').AsString = 'NOPAYMENT') then
    DataSet.FieldByName('op_vt_fn_sts').AsString := 'ไม่มีค่าใช้จ่าย';

  if (DataSet.FieldByName('op_vt_fn_sts').AsString <> 'ปิดใบยา') and
    (DataSet.FieldByName('op_vt_fn_sts').AsString <> 'ไม่มีค่าใช้จ่าย') then
  begin
    if DataSet.FieldByName('fn_pay').AsFloat > 0 then
    begin
      if ((DataSet.FieldByName('fn_pay').AsFloat - DataSet.FieldByName('fn_disc_amt').AsFloat) = DataSet.FieldByName('fn_paid').AsFloat)
        then
      begin
        DataSet.FieldByName('op_vt_fn_sts').AsString := 'ชำระแล้ว';

      end
      else if DataSet.FieldByName('fn_paid').AsFloat > 0 then
        if (DataSet.FieldByName('fn_pay').AsFloat > DataSet.FieldByName('fn_paid').AsFloat) then
        begin
          DataSet.FieldByName('op_vt_fn_sts').AsString := 'ค้างชำระ';
        end;
    end;
  end;
end;

procedure TFinOPDFra.cds_searchAfterScroll(DataSet: TDataSet);
var
  S: string;

  procedure AssignBrushSts(S: TShape; FieldStr: string);
  begin
    if trim(DataSet.FieldByName(FieldStr).AsString) = '' then
      S.Brush.Color := clWhite
    else
      S.Brush.Color := clRed;
  end;

  procedure DefShape;
  var
    i: integer;
  begin
    for i := 0 to p_sts.ComponentCount - 1 do
    begin
      if p_sts.Components[i] is TShape then
        TShape(p_sts.Components[i]).Brush.Color := clWhite;
    end;
  end;

begin
  GetFaceImage(img_hn, DataSet.FieldByName('op_hn').AsString);
  if not DataSet.Active then
  begin
    DefShape;
    exit;
  end;
//  b_rigth.Enabled := not DataSet.IsEmpty;
  if DataSet.IsEmpty then
  begin
    Initialize;
    DefShape;
    at_message.Enabled := false;
    at_content.Enabled := false;
    at_change_doc.Enabled := false;
    b_rigth.Enabled := false;
    exit;
  end
  else
  begin
    at_content.Enabled := true;
    at_message.Enabled := true;
    at_change_doc.Enabled := true;
    b_rigth.Enabled := true;
  end;
  at_cancelfree.Enabled := false;
{$IFDEF SERIAL}
  if DataSet.FieldByName('pb_now_cd').AsString <> (user.pb_dep_cd) then
  begin
    at_tranfer.Enabled := false;
    at_doctor_fee.Enabled := false;
    at_deposit.Enabled := false;
    if (DefaultHN.AccountUser) then
      at_order_fin.Enabled := true
    else
      at_order_fin.Enabled := false;
    at_fin_spilt.Enabled := false;
    at_doc_essential.Enabled := false;
    at_free.Enabled := false;
    at_content.Enabled := true;
    at_pay_close.Enabled := false;
    at_extra.Enabled := false;
    //at_order_fin.Enabled := false;
    exit;
  end;
{$ENDIF}
  { if DataSet.FieldByName('ad_sts').AsString<>'' then
    begin
    at_doctor_fee.Enabled := false;
    at_order_fin.Enabled := false;
    at_fin_spilt.Enabled := false;
    at_free.Enabled := false;
    at_pay_close.Enabled := false;
    at_doctor_fee.Enabled := false;
    at_doctor_fee.Enabled := false;
    at_doctor_fee.Enabled := false;
    at_doctor_fee.Enabled := false;
    at_doctor_fee.Enabled := false;

    end; }

  { S := 'select op_memo from opm_pt_local where op_hn='''+
    DataSet.FieldByName('op_hn').AsString+
    ''' and pb_cmp_cd='''+ (user.pb_cmp)+'''';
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
    DataSet.fieldbyname('OP_HN_LOCAL').asstring);
    end;
    cds_message.Close; }
{$IFDEF PARALEL}
  if trim(DataSet.FieldByName('OP_MEMO').value) <> '' then
  begin
    ShowMemoDlg(application, dm_master.socket_conn, 1, (user.pb_user_cd),
      (user.pb_cmp_cd), (user.pb_emp_cmp_cd), (user.pb_emp_Cd),
      (user.pb_emp_cmp_cd), (user.pb_dep_cd), 'USERTYPE0',
      DataSet.FieldByName('OP_HN_LOCAL').AsString);
  end;
{$ENDIF}

  // {$IFDEF SERIAL}
  { if (vx<>DataSet.FieldByName('op_vt_no').AsString) and
    (ax<>DataSet.FieldByName('op_asgn_no').AsString) and
    (hx<>DataSet.FieldByName('op_hn').AsString) then
    begin
    if trim(DataSet.FieldByName('OP_MEMO').value) <> '' then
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
    DataSet.fieldbyname('OP_HN_LOCAL').asstring);
    end;
    vx := DataSet.FieldByName('op_vt_no').AsString;
    ax := DataSet.FieldByName('op_asgn_no').AsString;
    hx := DataSet.FieldByName('op_hn').AsString;
    end; }
  // {$ENDIF}

  e_bydate.Date := DataSet.FieldByName('op_vt_date').AsDateTime;
  e_vt_no.Text := DataSet.FieldByName('op_vt_no').AsString;
  e_asgn_no.Text := DataSet.FieldByName('op_asgn_no').AsString;
  e_hn.Text := DataSet.FieldByName('op_hn').AsString;
  e_local_hn.Text := DataSet.FieldByName('op_hn_local').AsString;
  e_name.Text := DataSet.FieldByName('op_name').AsString;
  e_surname.Text := DataSet.FieldByName('op_sname').AsString;

  AssignBrushSts(PharShape, 'ph_sts');
  AssignBrushSts(LabShape, 'lb_sts');
  AssignBrushSts(XrayShape, 'xr_sts');

  if DataSet.FieldByName('df_sts').AsString = '' then
    DfShape.Brush.Color := clWhite
  else if DataSet.FieldByName('df_sts').AsString = 'N' then
    DfShape.Brush.Color := clBlack
  else
    DfShape.Brush.Color := clRed;

  AssignBrushSts(AdmitShape, 'ad_sts');
  AssignBrushSts(PhyShape, 'phy_sts');
  AssignBrushSts(KnyShape, 'kny_sts');
  AssignBrushSts(DenShape, 'den_sts');
  AssignBrushSts(OthrShape, 'othr_sts');
  AssignBrushSts(ORShape, 'or_sts');

  if DataSet.FieldByName('ip_an').AsString = '' then
  begin
    at_tranfer.Enabled := false;
  end
  else
  begin
    at_tranfer.Enabled := true;
    at_doctor_fee.Enabled := true;
    at_order_fin.Enabled := true;
    at_fin_spilt.Enabled := false;
    at_free.Enabled := false;
    at_pay_close.Enabled := false;
    at_change_doc.Enabled := false;
    if (DataSet.FieldByName('op_asgn_fn_sts').AsString = 'TRN') then
    begin
      at_tranfer.Enabled := false;
      at_doctor_fee.Enabled := false;
      at_deposit.Enabled := false;
      if (DefaultHN.AccountUser) then
        at_order_fin.Enabled := true
      else
        at_order_fin.Enabled := false;

      at_fin_spilt.Enabled := false;
      at_doc_essential.Enabled := true;
      at_free.Enabled := false;
      at_content.Enabled := true;
      at_pay_close.Enabled := false;
      at_extra.Enabled := false;
      //at_order_fin.Enabled := false;
      exit;
    end
    else
    begin
      at_tranfer.Enabled := true;
      at_extra.Enabled := true;
      at_doctor_fee.Enabled := true;
      at_deposit.Enabled := true;
      at_order_fin.Enabled := true;
      at_fin_spilt.Enabled := true;
      at_doc_essential.Enabled := true;
      // at_free.Enabled := true;
      at_content.Enabled := true;
    end;
    exit;
  end;

  { e_bydate.Date := DataSet.FieldByName('op_vt_date').AsDateTime;
    e_vt_no.Text := DataSet.FieldByName('op_vt_no').AsString;
    e_asgn_no.Text := DataSet.FieldByName('op_asgn_no').AsString;
    e_hn.Text := DataSet.FieldByName('op_hn').AsString;
    e_local_hn.Text := DataSet.FieldByName('op_hn_local').AsString;
    e_name.Text := DataSet.FieldByName('op_name').AsString;
    e_surname.Text := DataSet.FieldByName('op_sname').AsString; }

  { AssignBrushSts(PharShape, 'ph_sts');
    AssignBrushSts(LabShape, 'lb_sts');
    AssignBrushSts(XrayShape, 'xr_sts');

    if DataSet.FieldByName('df_sts').AsString = '' then
    DfShape.Brush.Color := clWhite
    else
    if DataSet.FieldByName('df_sts').AsString = 'N' then
    DfShape.Brush.Color := clBlack
    else
    DfShape.Brush.Color := clRed;

    AssignBrushSts(AdmitShape, 'ad_sts');
    AssignBrushSts(PhyShape, 'phy_sts');
    AssignBrushSts(KnyShape, 'kny_sts');
    AssignBrushSts(DenShape, 'den_sts');
    AssignBrushSts(OthrShape, 'othr_sts');
    AssignBrushSts(ORShape, 'or_sts'); }

  if DataSet.FieldByName('op_asgn_sts').AsString = 'CANCEL' then
  begin
    if (DefaultHN.AccountUser) then
        at_order_fin.Enabled := true
      else
        at_order_fin.Enabled := false;
    at_order_fin.Enabled := false;
    at_doctor_fee.Enabled := false;
    // at_order_fin.Enabled := false;
    at_fin_spilt.Enabled := false;
    at_deposit.Enabled := false;
    at_doc_essential.Enabled := false;
    at_content.Enabled := true;
    at_free.Enabled := false;
    at_pay_close.Enabled := false;
    at_extra.Enabled := false;
    exit;
  end;

  {if DataSet.FieldByName('op_asgn_sts').AsString = 'CANCEL' then
  begin
    at_order_fin.Enabled := false;
    at_doctor_fee.Enabled := false;
    // at_order_fin.Enabled := false;
    at_fin_spilt.Enabled := false;
    at_deposit.Enabled := false;
    at_doc_essential.Enabled := false;
    at_content.Enabled := true;
    at_free.Enabled := false;
    at_pay_close.Enabled := false;
    at_extra.Enabled := false;
    exit;
  end;}

  if DataSet.FieldByName('fn_pay').AsFloat > 0 then
  begin
    at_free.Enabled := false;

  end
  else
  begin
    at_free.Enabled := true;
  end;

  if (DataSet.FieldByName('op_asgn_fn_sts').AsString = 'LOCKED') or
    (DataSet.FieldByName('op_asgn_fn_sts').AsString = 'NOPAYMENT') then
  begin
    at_doctor_fee.Enabled := false;
    at_deposit.Enabled := false;
    if (DefaultHN.AccountUser) then
      at_order_fin.Enabled := true
    else
      at_order_fin.Enabled := false;
    at_fin_spilt.Enabled := false;
    at_doc_essential.Enabled := true;
    at_free.Enabled := false;
    at_content.Enabled := true;
    at_pay_close.Enabled := false;
    at_extra.Enabled := false;
    //at_order_fin.Enabled := false;
    if (DataSet.FieldByName('op_asgn_fn_sts').AsString = 'NOPAYMENT') then
    begin
      at_cancelfree.Enabled := true;
    end;
    exit;
  end
  else
  begin
    at_extra.Enabled := true;
    at_doctor_fee.Enabled := true;
    at_deposit.Enabled := true;
    at_order_fin.Enabled := true;
    at_fin_spilt.Enabled := true;
    at_doc_essential.Enabled := true;
    // at_free.Enabled := true;
    at_content.Enabled := true;
    // at_pay_close.Enabled := true;
    exit;
  end;

  if (DataSet.FieldByName('fn_pay').AsFloat > 0) and
    (DataSet.FieldByName('fn_arrear_pay').AsFloat = 0) then
  begin
    at_pay_close.Enabled := true;
  end
  else
  begin
    at_pay_close.Enabled := false;
  end;

  if DataSet.FieldByName('fn_pay').AsFloat > 0 then
  begin
    if ((DataSet.FieldByName('fn_pay').AsFloat - DataSet.FieldByName
          ('fn_disc_amt').AsFloat) = DataSet.FieldByName('fn_paid').AsFloat)
      then
    begin
      if (DefaultHN.AccountUser) then
        at_order_fin.Enabled := true
      else
        at_order_fin.Enabled := false;
      at_fin_spilt.Enabled := false;
      // at_pay_close.Enabled := true;
      exit;
    end
    else
    begin
      at_order_fin.Enabled := true;
      at_fin_spilt.Enabled := true;
      // at_pay_close.Enabled := false;
    end;

    if DataSet.FieldByName('fn_paid').AsFloat > 0 then
      if (DataSet.FieldByName('fn_pay').AsFloat > DataSet.FieldByName('fn_paid')
          .AsFloat) then
      begin
        // at_order_fin.Enabled := FALSE;
        at_order_fin.Enabled := true;
        at_fin_spilt.Enabled := true;
        exit;
      end;
  end
  else
  begin
    if (DataSet.FieldByName('fn_paid').AsFloat = 0) and
      (DataSet.FieldByName('fn_arrear_pay').AsFloat = 0) then
    begin
      // at_order_fin.Enabled := false;
      // at_fin_spilt.Enabled := false;
      at_order_fin.Enabled := true;
      at_fin_spilt.Enabled := true;
    end
    else
    begin
      at_order_fin.Enabled := true;
      at_fin_spilt.Enabled := true;
    end;
  end;

end;

procedure TFinOPDFra.e_bydateKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // NextKeyEnter(OwnerHandle, Key, Shift);
  if not(ssRight in Shift) then
    if not(ssMiddle in Shift) then
      if not(ssDouble in Shift) then
        if not(ssLeft in Shift) then
          if not(ssShift in Shift) then
            if not(ssAlt in Shift) then
              if not(ssCtrl in Shift) then
                case Key of
                  VK_RETURN:
                    begin
{$IFDEF PARALEL}
                      SearchByDate;
{$ENDIF}
{$IFDEF SERIAL}
                      AutoSearch;
{$ENDIF}
                    end;
                  VK_UP:
                    begin
                      cds_search.Next;
                    end;
                  VK_DOWN:
                    begin
                      cds_search.Prior;
                    end;
                end;
end;

procedure TFinOPDFra.cb_groupPropertiesChange(Sender: TObject);
begin
  g_mainDBTableView1.OptionsView.GroupByBox := cb_group.Checked;
end;

procedure TFinOPDFra.at_doctor_feeExecute(Sender: TObject);
Type
  TShowDFCharge = function(MainApp: TApplication; fdm: TCustomRemoteServer;
    flang, fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, fmode,
    fan, fasgn_no: OleVariant; fasgn_date: TDate): OleVariant; StdCall;
var
  ShowDFCharge: TShowDFCharge;
  LibHandle: THandle;
  dlldata: OleVariant;
begin
{$IFDEF SERIAL}
  if cds_search.FieldByName('Sign').AsString = 'F' then
  begin
    MessageDlg('มีผู้ใช้กำลังใช้งานอยู่', mtWarning, [mbOK], 0);
    exit;
  end;
  // if cb_serail.Checked then
  // t_main.Enabled := false;
  if cds_search.FieldByName('Sign').AsString = 'X' then
    at_receive.Execute;
  // AutoSearch;
{$ENDIF}
  if trim(cds_search.FieldByName('ad_sts').AsString) <> '' then
  begin
    MessageDlg('คนไข้ Admit แล้วให้ไป Key ไนการเงินใน', mtWarning, [mbOK], 0);
    exit;
  end;
  // t_main.Enabled := false;
  LibHandle := LoadLibrary(pchar(ExtractFilePath(ParamStr(0))
        + 'bin\DailyDFCharge.dll'));
  try
    if LibHandle = 0 then
      MessageDlg('Unable to Load DailyDFCharge.dll', mterror, [mbOK], 0);
    @ShowDFCharge := GetProcAddress(LibHandle, 'ShowDFCharge');
    if not(@ShowDFCharge = nil) then
      dlldata := ShowDFCharge(application, dm_master.socket_conn,
        OleVariant(dm_master.siLangDispatcher1.ActiveLanguage),
        OleVariant((user.pb_user_cd)), OleVariant((user.pb_cmp_cd)),
        OleVariant((user.pb_cmp_cd)), OleVariant((user.pb_emp_Cd)),
        OleVariant((user.pb_cmp_cd)), OleVariant((user.pb_dep_cd)),
        OleVariant(''), OleVariant(''), OleVariant(''),
        OleVariant(cds_search.FieldByName('op_asgn_no').value),
        cds_search.FieldByName('op_asgn_date').value);
  finally
    FreeLibrary(LibHandle);
{$IFDEF SERIAL}
    at_unlock.Execute;
    // AutoSearch;
    // if cb_serail.Checked then
    // t_main.Enabled := true;
{$ENDIF}
    // t_main.Enabled := true;
    // t_main.Enabled := true;
  end;
end;

{ procedure TFinOPDFra.GroupSum(asgn_no_grp: string);
  var
  S: string;
  i: integer;
  d: Double;
  begin
  //S := 'select * from fin_total where op_hn='+QtdStr(cds_search.FieldByName('op_hn'), ' and op_vt_no=')+
  //     QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')+
  //     asgn_no_grp;

  S := 'select a.op_hn, a.fn_cd, b.fn_desthi, '+
  '(sum(a.fn_amt)-sum(case when a.fn_disc_type=''%'' then (a.fn_amt*a.fn_disc_amt/100) else (a.fn_disc_amt) end)+ '+
  'sum(case when a.fn_servchr_type=''%'' then (a.fn_amt*a.fn_servchr_amt/100) else (a.fn_servchr_amt) end)) as total_pay, '+
  '0.00 as fn_disc_total, 0.00 as fn_servchr_total '+
  'from fnt_op_keep a '+
  'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
  'where op_hn='+QtdStr(cds_search.FieldByName('op_hn'), ' and op_vt_no=')+
  QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')+
  asgn_no_grp+
  ' group by a.op_hn, a.fn_cd, b.fn_desthi ';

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
  //cds_fnsumkeep.FieldByName('fn_amt_total').AsCurrency := cds_fnsumkeep.FieldByName('fn_amt_total').AsCurrency-cds_paids.FieldByName('fn_pay').AsCurrency;
  cds_fnsumkeep.FieldByName('total_pay').AsCurrency := cds_fnsumkeep.FieldByName('total_pay').AsCurrency-cds_paids.FieldByName('fn_paid').AsCurrency;
  cds_fnsumkeep.Post;
  end;
  cds_fnsumkeep.Next;
  end;
  cds_paids.Filtered := false;
  cds_paids.Close;

  end; }

procedure TFinOPDFra.at_order_finExecute(Sender: TObject);
var
  i, RecIdx, ColIdx: integer;
  OutputVal: Variant;
  assign: TFN_Assign;
  v, a, h, S: string;
  FDT: TFormatSettings;
  cmp_str: string;
begin
  // if  (user.pb_dep_cd)=cds_search.FieldByName('Sign').AsString then
  // begin

  // end;

  // s := 'select * from PBT_IPD_ICD10H where PB_CMP_CD='

  { if not check_icd10 then
    exit; }
  {$IFDEF SERIAL}
  // not ((cds_search.FieldByName('Sign').AsString='X') or
  if (cds_search.FieldByName('Sign').AsString = 'T') then
  begin
    MessageDlg('มีผู้ใช้กำลังใช้งานอยู่', mtWarning, [mbOK], 0);
    exit;
  end;
  try

    // if cb_serail.Checked then
    // t_main.Enabled := false;
    // t_main.Enabled := false;
    if (cds_search.FieldByName('Sign').AsString = 'X') then
      at_receive.Execute;
    // AutoSearch;
  finally
    // MessageWaiting(false);
  end;
  {$ENDIF}
  assign := TFN_Assign.Create(self);

  { assign.asgns_no := TStringList.Create;
    assign.asgns_date := TStringList.Create;
    assign.asgns_rigth := TStringList.Create; }
  if g_mainDBTableView1.Controller.SelectedRecordCount = -1 then
  begin
    MessageDlg('ต้องเลือกใบยาก่อน', mtWarning, [mbOK], 0);
    exit;
  end;

              //sector mobile payment
    // Fill the FinanceData record
    FinanceData.CompanyCode := '';
    FinanceData.HospitalNumber := '';
    FinanceData.VisitDate := '';
    FinanceData.VisitNumber := '';
    FinanceData.AssignDate := '';
    FinanceData.AssignNumber := '';
    FinanceData.FinancePay := '';
    FinanceData.UserCreate := '';
    FinanceData.Fnpaysts := '';
     //end sector mobile payment

  try



    // MessageWaiting;
    if cb_group_drug.Checked then
    begin
      cds_common.CommandText :=
        'select a.op_asgn_no, a.op_asgn_date, b.fn_pay_des ' +
        'from opt_assign a left join fnm_pay b on(a.fn_pay_cd=b.fn_pay_cd) ' +
        'where a.op_hn=' + QtdStr(cds_search.FieldByName('op_hn'),
        ' and a.op_vt_no=') + QtdStr(cds_search.FieldByName('op_vt_no'),
        ' and a.op_vt_date=') + QtdBDMY_WO_TIME
        (cds_search.FieldByName('op_vt_date'), ' and a.op_asgn_sts='''' and a.pb_cmp_cd=''')+user.pb_cmp_cd+'''';
      cds_common.Data := cds_update.DataRequest(cds_common.CommandText);
      if cds_common.IsEmpty then
      begin

      end
      else
        while not cds_common.Eof do
        begin
          assign.asgns_no.add(cds_common.FieldByName('op_asgn_no').AsString);
          assign.asgns_date.add(FormatDateTime('dd/mm/yyyy', cds_common.FieldByName('op_asgn_date').AsDateTime));
          assign.asgns_date_sql.add(FormatDateTime('yyyy-mm-dd 00:00:00', cds_common.FieldByName('op_asgn_date').AsDateTime));
          assign.asgns_rigth.add(cds_common.FieldByName('fn_pay_des').AsString);

                    //mobile payment
          if cds_common.FieldByName('fn_pay_des').AsString = 'เงินสด' then
            FinanceData.AssignNumber := cds_common.FieldByName('op_asgn_no').AsString;
          //end mobile payment

          cds_common.Next;
        end;

    end
    else
    begin
      // cds_common.Data := cds_update.DataRequest(cds_search.CommandText);
      assign.asgns_no.add(cds_search.FieldByName('op_asgn_no').AsString);
      assign.asgns_date.add(FormatDateTime('dd/mm/yyyy', cds_search.FieldByName('op_asgn_date').AsDateTime));
      assign.asgns_date_sql.add(FormatDateTime('yyyy-mm-dd 00:00:00', cds_search.FieldByName('op_asgn_date').AsDateTime));
      assign.asgns_rigth.add(cds_search.FieldByName('fn_pay_des').AsString);

             //mobile payment
      if cds_search.FieldByName('fn_pay_cd').AsString = '1' then
        FinanceData.AssignNumber := cds_search.FieldByName('op_asgn_no').AsString;
      //end mobile payment
    end;

    cds_common.Close;
    cds_update.Close;

    //sector mobile payment
    // Fill the FinanceData record
//    FinanceData.Fnpaysts := 'W';
    FinanceData.CompanyCode := User.pb_cmp_cd;
    FinanceData.HospitalNumber := cds_search.FieldByName('op_hn').AsString;
    FinanceData.VisitDate := FormatDateTime('yyyy-mm-dd 00:00:00', cds_search.FieldByName('op_vt_date').AsDateTime);
    FinanceData.VisitNumber := cds_search.FieldByName('op_vt_no').AsString;
    FinanceData.AssignDate := FormatDateTime('yyyy-mm-dd 00:00:00', cds_search.FieldByName('op_asgn_date').AsDateTime);
//    FinanceData.AssignNumber := cds_search.FieldByName('op_asgn_no').AsString;
//    FinanceData.FinancePay := '60';
    FinanceData.UserCreate := User.pb_user_cd;
     //end sector mobile payment

    // MessageWaiting(false);
    if FNOPDKeepExec(cds_search, cb_group_drug.Checked, false, assign, at_content, at_tranfer) then
    begin
      // v := cds_search.FieldByName('op_vt_no').AsString;
      // a := cds_search.FieldByName('op_asgn_no').AsString;
      // h := cds_search.FieldByName('op_hn').AsString;
      // cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
      Search_nocommand;
      // cds_search.Locate('op_vt_no;op_asgn_no;op_hn', VarArrayOf([v,a,h]), [loPartialKey]);
    end;

  finally
    assign.Free;
{$IFDEF SERIAL}
    at_unlock.Execute;
    // AutoSearch;

    // if cb_serail.Checked then
    // t_main.Enabled := true;
{$ENDIF}
    { assign.asgns_no.Free;
      assign.asgns_date.Free;
      assign.asgns_rigth.Free; }
  end;
end;

procedure TFinOPDFra.g_mainDBTableView1StylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    at_content.Enabled := true;

    if (ARecord.Values[vt_op_asgn_sts.Index] = 'CANCEL') then
    begin
      AStyle := cxCancel;
      exit;
    end;

    if (ARecord.Values[tv_op_asgn_fn_sts.Index] = 'LOCKED') or
      (ARecord.Values[tv_op_asgn_fn_sts.Index] = 'NOPAYMENT') then
    begin
      AStyle := cxred;
      exit;
    end;

    if ARecord.Values[tv_op_asgn_fn_sts.Index] = 'TRN' then
    begin
      AStyle := cxMaroon;
      exit;
    end;

    if ARecord.Values[tv_fn_pay.Index] > 0 then
    begin
      if ((ARecord.Values[tv_fn_pay.Index] - ARecord.Values
            [vt_fn_disc_amt.Index]) = ARecord.Values[tv_fn_paid.Index])
        then
      begin
        AStyle := cxpaidcomplete;
        exit;
      end;

      if ARecord.Values[tv_fn_paid.Index] > 0 then
        if (ARecord.Values[tv_fn_pay.Index] > ARecord.Values[tv_fn_paid.Index])
          then
        begin
          AStyle := cxout;
          exit;
        end;
    end;

    { at_content.Enabled := true;
      if (ARecord.Values[vt_op_asgn_sts.Index]='CANCEL') then
      begin
      AStyle := cxCancel;
      at_order_fin.Enabled := false;
      at_doctor_fee.Enabled := false;
      at_order_fin.Enabled := false;
      at_fin_spilt.Enabled := false;
      at_deposit.Enabled := false;
      at_doc_essential.Enabled := false;
      at_content.Enabled := false;
      at_free.Enabled := false;
      exit;
      end;
      }
    { if (ARecord.Values[tv_fn_pay.Index]>0) then
      begin
      at_free.Enabled := false;
      end
      else
      begin
      at_free.Enabled := true;
      end;

      if ARecord.Values[tv_op_asgn_fn_sts.Index]='LOCKED' then
      begin
      AStyle := cxred;
      at_doctor_fee.Enabled := false;
      at_deposit.Enabled := false;
      at_order_fin.Enabled := false;
      at_fin_spilt.Enabled := false;
      at_doc_essential.Enabled := true;
      at_free.Enabled := false;
      at_content.Enabled := true;
      exit;
      end;

      at_deposit.Enabled := true;
      at_doctor_fee.Enabled := true;
      at_doc_essential.Enabled := true;

      if ARecord.Values[tv_fn_pay.Index]>0 then
      begin
      if ((ARecord.Values[tv_fn_pay.Index]-ARecord.Values[vt_fn_disc_amt.Index])=ARecord.Values[tv_fn_paid.Index]) then
      begin
      AStyle := cxpaidcomplete;
      at_order_fin.Enabled := false;
      at_fin_spilt.Enabled := false;
      at_pay_close.Enabled := true;
      //at_content.Enabled := true;
      exit;
      end
      else
      begin
      at_order_fin.Enabled := true;
      at_fin_spilt.Enabled := true;
      at_pay_close.Enabled := false;
      //at_content.Enabled := false;
      end;

      if ARecord.Values[tv_fn_paid.Index]>0 then
      if (ARecord.Values[tv_fn_pay.Index]>ARecord.Values[tv_fn_paid.Index]) then
      begin
      AStyle := cxout;

      at_order_fin.Enabled := FALSE;
      at_fin_spilt.Enabled := true;
      exit;
      end;
      end
      else
      begin
      at_order_fin.Enabled := true;
      at_fin_spilt.Enabled := true;
      end;

      at_pay_close.Enabled := false;
      }
  end;
end;

procedure TFinOPDFra.img_hnClick(Sender: TObject);
begin
  ShowImage(TcxImage(Sender));
end;

procedure TFinOPDFra.at_doc_essentialExecute(Sender: TObject);
begin
  { if cds_search.FieldByName('Sign').AsString<>'X' then
    begin
    MessageDlg('มีผู้ใช้กำลังใช้งานอยู่', mtWarning, [mbOK], 0);
    exit;
    end; }
  // t_main.Enabled := false;
  // at_receive.Execute;
  // AutoSearch;
  if not cds_search.IsEmpty then
  begin
    DocumentFNOPDExec(cds_search);
    // begin
    Search_nocommand;
    // cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
    // cds_search.Open;
    // end;
  end;
  // at_unlock.Execute;
{$IFDEF SERIAL}
  AutoSearch;
{$ENDIF}
  // t_main.Enabled := true;
end;

procedure TFinOPDFra.cb_group_drugPropertiesChange(Sender: TObject);
begin
  // if TcxCheckBox(Sender).Checked then
  // begin
  // g_mainDBTableView1.Controller.
  // end;
end;

procedure TFinOPDFra.cb_bydatePropertiesChange(Sender: TObject);
begin
  // if cb_serail.Visible then

  if TcxCheckBox(Sender).Checked then
  begin
    e_vt_no.Enabled := true;
    e_asgn_no.Enabled := true;
    e_hn.Enabled := false;
    e_local_hn.Enabled := false;
    e_name.Enabled := false;
    e_surname.Enabled := false;
{$IF DEFINED(SERIAL)}
    e_bydate.SetFocus;
{$ELSE}
    e_vt_no.SetFocus;
{$IFEND}
  end
  else
  begin
    e_vt_no.Enabled := false;
    e_asgn_no.Enabled := false;
    e_hn.Enabled := true;
    e_local_hn.Enabled := true;
    e_name.Enabled := true;
    e_surname.Enabled := true;
{$IF DEFINED(SERIAL)}
    e_bydate.SetFocus;
{$ELSE}
    e_local_hn.SetFocus;
{$IFEND}
  end;
end;

procedure TFinOPDFra.cds_finkeepCalcFields(DataSet: TDataSet);
var
  value1, value2, value3: Currency;
begin
  value1 := 0;
  value2 := 0;

  { value1 := DataSet.FieldByName('fn_servchr_amt').AsCurrency;
    value2 := DataSet.FieldByName('fn_disc_amt').AsCurrency;

    DataSet.FieldByName('cal_fn_disc_amt').AsCurrency := value2;
    DataSet.FieldByName('cal_fn_servchr_amt').AsCurrency := value1;
    DataSet.FieldByName('cal_fn_disc_total').AsCurrency := DataSet.FieldByName('fn_amt').AsCurrency+value1-value2-value3; }
end;

{ procedure TFinOPDFra.GetBalanced(asgn_no_grp: string; vt_no: integer; vt_date:TDateTime);
  var
  KeepSQL: string;
  begin
  KeepSQL := 'select * from fin_balanced where op_hn='+QtdStr(e_hn.Text, ' and op_vt_no=')+
  QtdStr(vt_no, ' and op_vt_date=')+QtdBDMY_WO_TIME(vt_date, ' ')+asgn_no_grp+
  ' order by op_vt_no, op_asgn_no';

  //cds_finkeep.AfterScroll := nil;
  cds_finkeep.Close;
  cds_finkeep.CommandText := KeepSQL;
  cds_finkeep.Data := cds_finkeep.DataRequest(cds_finkeep.CommandText);
  cds_finkeep.First;
  cds_finkeep.DisableControls;
  try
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
  end;
  end; }

procedure TFinOPDFra.at_fin_spiltExecute(Sender: TObject);
var
  i, RecIdx, ColIdx: integer;
  OutputVal: Variant;
  assign: TFN_Assign;
  v, a, h: string;
  FDT: TFormatSettings;
  cmp_str: string;
begin
  // assign.asgns_no := TStringList.Create;
  // assign.asgns_date := TStringList.Create;
  // assign.asgns_rigth := TStringList.Create;

  { if not check_icd10 then
    exit; }
  if cds_search.FieldByName('fn_arrear_pay').AsFloat <= 0 then
  begin
    MessageDlg('ไม่มีรายการ', mtWarning, [mbOK], 0);
    exit;
  end;
{$IFDEF SERIAL}
  if cds_search.FieldByName('Sign').AsString = 'F' then
  begin
    MessageDlg('มีผู้ใช้กำลังใช้งานอยู่', mtWarning, [mbOK], 0);
    exit;
  end;
  // if cb_serail.Checked then
  // t_main.Enabled := false;
  if cds_search.FieldByName('Sign').AsString = 'X' then
    at_receive.Execute;
  // AutoSearch;
{$ENDIF}
  assign := TFN_Assign.Create(self);
  if g_mainDBTableView1.Controller.SelectedRecordCount = -1 then
  begin
    MessageDlg('ต้องเลือกใบยาก่อน', mtWarning, [mbOK], 0);
    exit;
  end;

    //sector mobile payment
    // Fill the FinanceData record
    FinanceData.CompanyCode := '';
    FinanceData.HospitalNumber := '';
    FinanceData.VisitDate := '';
    FinanceData.VisitNumber := '';
    FinanceData.AssignDate := '';
    FinanceData.AssignNumber := '';
    FinanceData.FinancePay := '';
    FinanceData.UserCreate := '';
    FinanceData.Fnpaysts := '';
     //end sector mobile payment

  try
    if cb_group_drug.Checked then
    begin
      cds_common.Close;
      cds_common.CommandText :=
        'select a.op_asgn_no, a.op_asgn_date, b.fn_pay_des ' +
        'from opt_assign a left join fnm_pay b on(a.fn_pay_cd=b.fn_pay_cd) ' +
        'where a.op_hn=' + QtdStr(cds_search.FieldByName('op_hn'),
        ' and a.op_vt_no=') + QtdStr(cds_search.FieldByName('op_vt_no'),
        ' and a.op_vt_date=') + QtdBDMY_WO_TIME
        (cds_search.FieldByName('op_vt_date'), ' and a.op_asgn_sts='''' ');
      cds_common.Data := cds_update.DataRequest(cds_common.CommandText);
      if cds_common.IsEmpty then
      begin

      end
      else
        while not cds_common.Eof do
        begin
          assign.asgns_no.add(cds_common.FieldByName('op_asgn_no').AsString);
          assign.asgns_date.add(FormatDateTime('dd/mm/yyyy', cds_common.FieldByName('op_asgn_date').AsDateTime));
          assign.asgns_rigth.add(cds_common.FieldByName('fn_pay_des').AsString);
          assign.asgns_date_sql.add(FormatDateTime('yyyy-mm-dd 00:00:00', cds_common.FieldByName('op_asgn_date').AsDateTime));

          //mobile payment
          if cds_common.FieldByName('fn_pay_des').AsString = '???' then
            FinanceData.AssignNumber := cds_common.FieldByName('op_asgn_no').AsString;
          //end mobile payment

          cds_common.Next;
        end;
    end
    else
    begin
      assign.asgns_no.add(cds_search.FieldByName('op_asgn_no').AsString);
      assign.asgns_date.add(FormatDateTime('dd/mm/yyyy', cds_search.FieldByName('op_asgn_date').AsDateTime));
      assign.asgns_rigth.add(cds_search.FieldByName('fn_pay_des').AsString);
      assign.asgns_date_sql.add(FormatDateTime('yyyy-mm-dd 00:00:00', cds_search.FieldByName('op_asgn_date').AsDateTime));

       //mobile payment
      if cds_search.FieldByName('fn_pay_cd').AsString = '1' then
        FinanceData.AssignNumber := cds_search.FieldByName('op_asgn_no').AsString;
      //end mobile payment
    end;

    cmp_str := GetSQLAndOrString(assign.asgns_no);

    //GetBalanced(cds_finkeep, cmp_str, e_hn.Text, cds_search.FieldByName('op_vt_no').AsInteger, cds_search.FieldByName('op_vt_date').AsDateTime);

    //GroupSum(cds_search, cds_fnsumkeep, cds_paids, cmp_str);


    //sector mobile payment
    // Fill the FinanceData record
//    FinanceData.Fnpaysts := 'W';
    FinanceData.CompanyCode := User.pb_cmp_cd;
    FinanceData.HospitalNumber := cds_search.FieldByName('op_hn').AsString;
    FinanceData.VisitDate := FormatDateTime('yyyy-mm-dd 00:00:00', cds_search.FieldByName('op_vt_date').AsDateTime);
    FinanceData.VisitNumber := cds_search.FieldByName('op_vt_no').AsString;
    FinanceData.AssignDate := FormatDateTime('yyyy-mm-dd 00:00:00', cds_search.FieldByName('op_asgn_date').AsDateTime);
//    FinanceData.AssignNumber := cds_search.FieldByName('op_asgn_no').AsString;
//    FinanceData.FinancePay := '60';
    FinanceData.UserCreate := User.pb_user_cd;
     //end sector mobile payment

    {if FinOerderRigthExec(cds_fnsumkeep, cds_finkeep,
      cds_search.FieldByName('op_hn').AsString, cmp_str,
      cb_group_drug.Checked, assign,
      cds_search.FieldByName('ptname').AsString) then}
    if FinOrderRigthAIExec({cds_finkeep,}
        //StrToIntDef(User.pb_cmp_cd, 0),
        //cds_search.FieldByName('pb_cmp_cd').AsString,
        user.pb_cmp_cd,
        cds_search.FieldByName('op_hn').AsString,
        cds_search.FieldByName('op_vt_no').AsInteger,
        cds_search.FieldByName('op_vt_date').AsDateTime,
        cds_search.FieldByName('op_asgn_date').AsDateTime,
        cds_search.FieldByName('op_asgn_no').AsInteger,
        cb_group_drug.Checked, {assign,
        cds_search.FieldByName('ptname').AsString, }cb_optimize.Checked) then
      Search_nocommand;
  finally
    assign.Free;
{$IFDEF SERIAL}
    at_unlock.Execute;
    // AutoSearch;

    // if cb_serail.Checked then
    // t_main.Enabled := true;
{$ENDIF}
    // .asgns_no.Free;
    // assign.asgns_date.Free;
    // assign.asgns_rigth.Free;
  end;
end;


//procedure TFinOPDFra.at_fin_spiltExecute(Sender: TObject);
//var
//  i, RecIdx, ColIdx: integer;
//  OutputVal: Variant;
//  assign: TFN_Assign;
//  v, a, h: string;
//  FDT: TFormatSettings;
//  cmp_str: string;
//  financeOpds: TFinances;
//  rigthFinanceOpds: TRigthFinances;
//begin
//  // assign.asgns_no := TStringList.Create;
//  // assign.asgns_date := TStringList.Create;
//  // assign.asgns_rigth := TStringList.Create;
//
//  { if not check_icd10 then
//    exit; }
//  if cds_search.FieldByName('fn_arrear_pay').AsFloat <= 0 then
//  begin
//    MessageDlg('ไม่มีรายการ', mtWarning, [mbOK], 0);
//    exit;
//  end;
//{$IFDEF SERIAL}
//  if cds_search.FieldByName('Sign').AsString = 'F' then
//  begin
//    MessageDlg('มีผู้ใช้กำลังใช้งานอยู่', mtWarning, [mbOK], 0);
//    exit;
//  end;
//  // if cb_serail.Checked then
//  // t_main.Enabled := false;
//  if cds_search.FieldByName('Sign').AsString = 'X' then
//    at_receive.Execute;
//  // AutoSearch;
//{$ENDIF}
//  assign := TFN_Assign.Create(self);
//  if g_mainDBTableView1.Controller.SelectedRecordCount = -1 then
//  begin
//    MessageDlg('ต้องเลือกใบยาก่อน', mtWarning, [mbOK], 0);
//    exit;
//  end;
//
//    //sector mobile payment
//    // Fill the FinanceData record
//    FinanceData.CompanyCode := '';
//    FinanceData.HospitalNumber := '';
//    FinanceData.VisitDate := '';
//    FinanceData.VisitNumber := '';
//    FinanceData.AssignDate := '';
//    FinanceData.AssignNumber := '';
//    FinanceData.FinancePay := '';
//    FinanceData.UserCreate := '';
//    FinanceData.Fnpaysts := '';
//     //end sector mobile payment
//
//  try
//    if cb_group_drug.Checked then
//    begin
//      cds_common.Close;
//      cds_common.CommandText :=
//        'select a.op_asgn_no, a.op_asgn_date, b.fn_pay_des ' +
//        'from opt_assign a left join fnm_pay b on(a.fn_pay_cd=b.fn_pay_cd) ' +
//        'where a.op_hn=' + QtdStr(cds_search.FieldByName('op_hn'),
//        ' and a.op_vt_no=') + QtdStr(cds_search.FieldByName('op_vt_no'),
//        ' and a.op_vt_date=') + QtdBDMY_WO_TIME
//        (cds_search.FieldByName('op_vt_date'), ' and a.op_asgn_sts='''' ');
//      cds_common.Data := cds_update.DataRequest(cds_common.CommandText);
//      if cds_common.IsEmpty then
//      begin
//
//      end
//      else
//        while not cds_common.Eof do
//        begin
//          assign.asgns_no.add(cds_common.FieldByName('op_asgn_no').AsString);
//          assign.asgns_date.add(FormatDateTime('dd/mm/yyyy', cds_common.FieldByName('op_asgn_date').AsDateTime));
//          assign.asgns_rigth.add(cds_common.FieldByName('fn_pay_des').AsString);
//          assign.asgns_date_sql.add(FormatDateTime('yyyy-mm-dd 00:00:00', cds_common.FieldByName('op_asgn_date').AsDateTime));
//
//          //mobile payment
//          if cds_common.FieldByName('fn_pay_des').AsString = 'เงินสด' then
//            FinanceData.AssignNumber := cds_common.FieldByName('op_asgn_no').AsString;
//          //end mobile payment
//
//          cds_common.Next;
//        end;
//    end
//    else
//    begin
//      assign.asgns_no.add(cds_search.FieldByName('op_asgn_no').AsString);
//      assign.asgns_date.add(FormatDateTime('dd/mm/yyyy', cds_search.FieldByName('op_asgn_date').AsDateTime));
//      assign.asgns_rigth.add(cds_search.FieldByName('fn_pay_des').AsString);
//      assign.asgns_date_sql.add(FormatDateTime('yyyy-mm-dd 00:00:00', cds_search.FieldByName('op_asgn_date').AsDateTime));
//
//       //mobile payment
//      if cds_search.FieldByName('fn_pay_cd').AsString = '1' then
//        FinanceData.AssignNumber := cds_search.FieldByName('op_asgn_no').AsString;
//      //end mobile payment
//    end;
//
//    cmp_str := GetSQLAndOrString(assign.asgns_no);
//
//    GetBalanced(cds_finkeep, cmp_str, e_hn.Text, cds_search.FieldByName('op_vt_no').AsInteger, cds_search.FieldByName('op_vt_date').AsDateTime);
//
//    GroupSum(cds_search, cds_fnsumkeep, cds_paids, cmp_str);
//
//
//    //sector mobile payment
//    // Fill the FinanceData record
////    FinanceData.Fnpaysts := 'W';
//    FinanceData.CompanyCode := User.pb_cmp_cd;
//    FinanceData.HospitalNumber := cds_search.FieldByName('op_hn').AsString;
//    FinanceData.VisitDate := FormatDateTime('yyyy-mm-dd 00:00:00', cds_search.FieldByName('op_vt_date').AsDateTime);
//    FinanceData.VisitNumber := cds_search.FieldByName('op_vt_no').AsString;
//    FinanceData.AssignDate := FormatDateTime('yyyy-mm-dd 00:00:00', cds_search.FieldByName('op_asgn_date').AsDateTime);
////    FinanceData.AssignNumber := cds_search.FieldByName('op_asgn_no').AsString;
////    FinanceData.FinancePay := '60';
//    FinanceData.UserCreate := User.pb_user_cd;
//
////    financeOpds := OpenFinance(User.pb_cmp_cd, cds_search.FieldByName('op_vt_date').AsDateTime, cds_search.FieldByName('op_vt_no').AsInteger, cds_search.FieldByName('op_hn').AsString);
////    rigthFinanceOpds := GetFinanceRigthWithInvoid(User.pb_cmp_cd, cds_search.FieldByName('op_vt_date').AsDateTime, cds_search.FieldByName('op_vt_no').AsInteger, cds_search.FieldByName('op_hn').AsString);
//
//     //end sector mobile payment
//    {if FinOerderRigthExec(cds_fnsumkeep, cds_finkeep,
//      cds_search.FieldByName('op_hn').AsString, cmp_str,
//      cb_group_drug.Checked, assign,
//      cds_search.FieldByName('ptname').AsString) then}
////    if FinOrderRigthExecA1(financeOpds, rigthFinanceOpds, cds_fnsumkeep, cds_finkeep, cds_search.FieldByName('op_hn').AsString, cmp_str, cb_group_drug.Checked, assign,
////        cds_search.FieldByName('ptname').AsString, cb_optimize.Checked) then
//
//    if FinOrderRigthExec(cds_fnsumkeep, cds_finkeep, cds_search.FieldByName('op_hn').AsString, cmp_str, cb_group_drug.Checked, assign,
//        cds_search.FieldByName('ptname').AsString, cb_optimize.Checked) then
//    begin
//      // v := cds_search.FieldByName('op_vt_no').AsString;
//      // a := cds_search.FieldByName('op_asgn_no').AsString;
//      // h := cds_search.FieldByName('op_hn').AsString;
//      // cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
//      Search_nocommand;
//      // cds_search.Locate('op_vt_no;op_asgn_no;op_hn', VarArrayOf([v,a,h]), [loPartialKey]);
//    end;
//  finally
//    assign.Free;
//{$IFDEF SERIAL}
//    at_unlock.Execute;
//    // AutoSearch;
//
//    // if cb_serail.Checked then
//    // t_main.Enabled := true;
//{$ENDIF}
//    // .asgns_no.Free;
//    // assign.asgns_date.Free;
//    // assign.asgns_rigth.Free;
//  end;
//end;

procedure TFinOPDFra.at_freeExecute(Sender: TObject);
var
  CommandsSQL: TStringList;
  cmd: string;
  i: integer;

  procedure PayVisit;
  begin
    { cmd := 'update opt_visit set op_vt_sts=''NOPAYMENT'' where op_hn='+
      QtdStr(cds_search.FieldByName('op_vt_no'), ' and ')+QtdStr(cds_search.FieldByName('op_vt_date'), ' and ')+
      QtdStr(cds_search.FieldByName('op_assgn_no'), ' and ')+QtdStr(cds_search.FieldByName('op_assgn_date'), ' ');
      }
    cmd :=
      'update opt_visit set op_vt_fn_sts=''NOPAYMENT'' where op_hn=' + QtdStr
      (cds_search.FieldByName('op_hn'), ' and op_vt_no=') + QtdStr
      (cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')
      + QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), '');

    CommandsSQL.add(cmd);
  end;

  procedure PayAssign;
  begin
    cmd :=
      'update opt_assign set op_asgn_fn_sts=''NOPAYMENT'' where op_hn=' +
      QtdStr(cds_search.FieldByName('op_hn'), ' and op_vt_no=') + QtdStr
      (cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')
      + QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'),
      ' and op_asgn_no=') + QtdStr(cds_search.FieldByName('op_asgn_no'),
      ' and op_asgn_date=') + QtdBDMY_WO_TIME
      (cds_search.FieldByName('op_asgn_date'), ' ');
    CommandsSQL.add(cmd);
  end;

begin
  // if cds_search.FieldByName('Sign').AsString<>'X' then
  // begin
  // MessageDlg('มีผู้ใช้กำลังใช้งานอยู่', mtWarning, [mbOK], 0);
  // exit;
  // end;
  // t_main.Enabled := false;
  // at_receive.Execute;
  // AutoSearch;
  if not cds_search.IsEmpty then
  begin
    if cds_search.FieldByName('fn_arrear_pay').AsCurrency > 0 then
    begin
      MessageDlg('คนไข้ HN :' + cds_search.FieldByName('op_hn')
          .AsString + ' AN: ' + cds_search.FieldByName('op_asgn_no')
          .AsString + ' มีค่าใช้จ่ายทั้งหมด ' + FormatCurr('#,##0.00',
          cds_search.FieldByName('fn_arrear_pay').AsCurrency), mtWarning,
        [mbOK], 0);
      exit;
    end;

    { if MessageDlg('คนไข้ HN :'+cds_search.FieldByName('op_hn').AsString+' AN: '+cds_search.FieldByName('op_asgn_no').AsString+' นี้ไม่มีค่าใช้จ่าย', mtWarning, [mbYes, mbNo], 0)=id_yes then
      begin
      CommandsSQL := TStringList.Create;
      try
      PayVisit;
      PayAssign;
      for i:=0 to CommandsSQL.Count-1 do
      begin
      cds_update.CommandText := CommandsSQL[i];
      cds_update.Execute;
      end;
      finally
      CommandsSQL.Free;
      end;
      end; }
    if MessageDlg('คนไข้ HN :' + cds_search.FieldByName('op_hn')
        .AsString + ' AN: ' + cds_search.FieldByName('op_asgn_no')
        .AsString + ' นี้ไม่มีค่าใช้จ่าย', mtWarning, [mbYes, mbNo], 0)
      = id_yes then
    begin
      CommandsSQL := TStringList.Create;
      try
        // PayVisit;
        PayAssign;
        for i := 0 to CommandsSQL.Count - 1 do
        begin
          cds_update.CommandText := CommandsSQL[i];
          cds_update.Execute;
        end;
      finally
        CommandsSQL.Free;
      end;
    end;
  end;
  // Search_nocommand;
  // at_unlock.Execute;
{$IFDEF SERIAL}
  AutoSearch;
{$ENDIF}
  Search_nocommand;
  // SearchByDate;
  // t_main.Enabled := true;
  // cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
end;

procedure TFinOPDFra.AKeyPreview(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not(ssShift in Shift) then
    if not(ssAlt in Shift) then
      if not(ssCtrl in Shift) then
        if (Sender is TcxGridDBTableView) then
        begin
          if (cds_search.Active) then
          begin
            case Key of
              VK_UP:
                begin
                  cds_search.Prior;
                end;
              VK_DOWN:
                begin
                  cds_search.Next;
                end;
            end;
          end;
        end;
end;

procedure TFinOPDFra.at_pay_closeExecute(Sender: TObject);
var
  S: string;
  pay, Paid: Double;
  procedure SetAssign;
  begin
    if MessageDlg('HN: ' + cds_search.FieldByName('op_hn')
        .AsString + ' / PN: ' + cds_search.FieldByName('op_asgn_no')
        .AsString + ' จะปิดการเงินหรือไม่', mtInformation, [mbYes, mbNo], 0)
      = id_yes then
    begin
      S :=
        'select fn_deposit_no, fn_deposit_sts from fnt_head_deposit where op_hn='''
        + cds_search.FieldByName('op_hn').AsString +
        ''' and fn_deposit_sts=''''';
      cds_update.Data := cds_update.DataRequest(S);
      if not cds_update.IsEmpty then
      begin
        S := 'select a.fn_deposit_no, ' +
          '((select sum(fn_deposit_amt) from fnt_pay_deposit ' +
          'where fn_deposit_no=a.fn_deposit_no and fn_deposit_sts='''')-' +
          'sum(a.fn_deposit_amt)) as balanced_deposit_amt ' + 'from ' +
          'fnt_detail_deposit a ' + 'where a.fn_deposit_no=''' +
          cds_update.FieldByName('fn_deposit_no').AsString +
          ''' group by  a.fn_deposit_no';

        cds_update.Data := cds_update.DataRequest(S);

        if not cds_update.IsEmpty then
          if MessageDlg('คุณต้องการคืนเงินฝาก ' + FormatCurr('#,##0.00',
              cds_update.FieldByName('balanced_deposit_amt').AsFloat)
              + ' หรือไม่', mtInformation, [mbOK, mbNo], 0) = id_ok then
          begin
            S :=
              'update fnt_head_deposit set FN_DEPOSIT_STS=''D'' where fn_deposit_no='''
              + cds_update.FieldByName('fn_deposit_no').AsString + '''';
            cds_update.Close;
            cds_update.CommandText := S;
            cds_update.Execute;
          end;
      end;

      cds_update.CommandText :=
        'update opt_assign set op_asgn_fn_sts=''LOCKED'' where op_hn=' + QtdStr
        (cds_search.FieldByName('op_hn'), ' and op_vt_no=') + QtdStr
        (cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')
        + QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'),
        ' and op_asgn_no=') + QtdStr(cds_search.FieldByName('op_asgn_no'),
        ' and op_asgn_date=') + QtdBDMY_WO_TIME
        (cds_search.FieldByName('op_asgn_date'), ' and pb_cmp_cd=''')
        + user.pb_cmp_cd + '''';
      cds_update.Execute;
      // Search_nocommand;
    end;
  end;

begin
{$IFDEF SERIAL}
  // if cb_serail.Checked then
  // t_main.Enabled := false;
{$ENDIF}
  // cds_common.CommandText := 'select * from '
  if not cds_search.Active then
  begin
    MessageDlg('ต้องค้นหา', mterror, [mbOK], 0);
    exit;
  end;
  if cds_search.IsEmpty then
  begin
    MessageDlg('ไม่มีข้อมูล', mterror, [mbOK], 0);
    exit;
  end;

  if (cds_search.FieldByName('op_asgn_fn_sts').AsString = 'LOCKED') or
    (cds_search.FieldByName('op_asgn_fn_sts').AsString = 'NOPAYMENT') then
  begin
    MessageDlg('ปิดค่าใช้จ่ายคนไข้แล้ว', mterror, [mbOK], 0);
    exit;
  end;

  if (cds_search.FieldByName('op_asgn_fn_sts').AsString = 'TRN') then
  begin
    MessageDlg('โอนค่าใช้จ่ายแล้ว', mterror, [mbOK], 0);
    exit;
  end;

  if (cds_search.FieldByName('fn_arrear_pay').AsCurrency >= 0) and
    (cds_search.FieldByName('fn_arrear_pay').AsCurrency <= 1) then
  begin
    SetAssign;
  end
  else
  begin
    cds_common.CommandText := 'SELECT ' +
      'sum(a.FN_AMT-a.FN_DISC_AMT+a.FN_SERVCHR_AMT) AS pay ' +
      'FROM fnt_op_keep a ' + 'WHERE a.op_hn=''' + cds_search.FieldByName
      ('op_hn').AsString + ''' ' + 'AND a.pb_cmp_cd=''' + user.pb_cmp_cd +
      ''' ' + 'AND a.op_vt_date=' + QtdBDMY_WO_TIME
      (cds_search.FieldByName('op_vt_date'), ' ')
      + 'AND a.op_vt_no=' + cds_search.FieldByName('op_vt_no')
      .AsString + ' and a.pb_cmp_cd=''' + user.pb_cmp_cd + '''';
    cds_common.Open;
    pay := cds_common.FieldByName('pay').AsFloat;
    cds_common.Close;
    cds_common.CommandText := 'SELECT ' +
      'sum(a.fn_pay+a.fn_disc_amt-a.fn_servchr_amt) as paid ' +
      'FROM fnt_recept_detail_opd a ' + 'WHERE a.op_hn=''' +
      cds_search.FieldByName('op_hn').AsString + ''' ' +
      'AND a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' ' + 'AND a.op_vt_date=' +
      QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' ')
      + 'AND a.op_vt_no=' + cds_search.FieldByName('op_vt_no').AsString +
      ' and a.fn_sts<>''CANCEL'' and a.pb_cmp_cd=''' + user.pb_cmp_cd + '''';
    cds_common.Open;
    Paid := cds_common.FieldByName('paid').AsFloat;
    cds_common.Close;
    if pay = Paid then
      if MessageDlg('HN: ' + cds_search.FieldByName('op_hn').AsString +
          ' จะปิดการรวมทุกใบยาหรือใม่', mtInformation, [mbYes, mbNo], 0)
        = id_yes then
      begin
        cds_update.Close;
        cds_update.CommandText :=
          'update opt_visit set op_vt_fn_sts=''LOCKED'' where op_hn=' + QtdStr
          (cds_search.FieldByName('op_hn'), ' and op_vt_no=') + QtdStr
          (cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')
          + QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'),
          ' and pb_cmp_cd=''') + user.pb_cmp_cd + '''';
        cds_update.Execute;
        cds_update.CommandText :=
          'update opt_assign set op_asgn_fn_sts=''LOCKED'' where op_hn=' +
          QtdStr(cds_search.FieldByName('op_hn'), ' and op_vt_no=') + QtdStr
          (cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')
          + QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'),
          ' and pb_cmp_cd=''') + user.pb_cmp_cd + '''';
        cds_update.Execute;
      end;
  end;
  Search_nocommand;
{$IFDEF SERIAL}
  AutoSearch;
{$ENDIF}
end;

procedure TFinOPDFra.cds_searchAfterClose(DataSet: TDataSet);
begin
  // Initialize;
  { at_doctor_fee.Enabled := false;
    at_order_fin.Enabled := false;
    at_fin_spilt.Enabled := false;
    at_doc_essential.Enabled := false;
    at_free.Enabled := false;
    at_pay_close.Enabled := false; }
end;

procedure TFinOPDFra.at_contentExecute(Sender: TObject);
var
  // LH: THandle;
  cmp_str: string;
  CheckContent: TCheckContent;
  // CheckContentExec: TCheckContentExec;
  asgns_no: TStringList;
begin
{$IFDEF SERIAL}
  // if cb_serail.Checked then
  // t_main.Enabled := false;
{$ENDIF}
  asgns_no := TStringList.Create;
  if cb_group_drug.Checked then
  begin
    cds_common.CommandText :=
      'select a.op_asgn_no, a.op_asgn_date, b.fn_pay_des ' +
      'from opt_assign a left join fnm_pay b on(a.fn_pay_cd=b.fn_pay_cd) ' +
      'where a.op_hn=' + QtdStr(cds_search.FieldByName('op_hn'),
      ' and a.op_vt_no=') + QtdStr(cds_search.FieldByName('op_vt_no'),
      ' and a.op_vt_date=') + QtdStr(cds_search.FieldByName('op_vt_date'),
      ' and a.op_asgn_sts='''' ');
    cds_common.Data := cds_update.DataRequest(cds_common.CommandText);
    if cds_common.IsEmpty then
    begin

    end
    else
      while not cds_common.Eof do
      begin
        asgns_no.add(cds_common.FieldByName('op_asgn_no').AsString);
        cds_common.Next;
      end;
  end
  else
  begin
    // asgns_no.add(cds_common.FieldByName('op_asgn_no').AsString);
    asgns_no.add(cds_search.FieldByName('op_asgn_no').AsString);
  end;

  cmp_str := GetSQLAndOrString(asgns_no);

  try
    // CheckContent.MISC.App := Application;
    // CheckContent.MISC.LangDispatcher := dm_master.siLangDispatcher1;
    // CheckContent.MISC.User := User;
    // CheckContent.MISC.RemoteServer := dm_master.socket_conn;
    CheckContent.General.HN := pchar(cds_search.FieldByName('op_hn').AsString);
    CheckContent.General.LocalHN := pchar(cds_search.FieldByName('op_hn_local')
        .AsString);
    CheckContent.General.PTNAME := pchar(cds_search.FieldByName('ptname')
        .AsString);
    CheckContent.assign := pchar(cmp_str);
    CheckContent.vt_date := cds_search.FieldByName('op_vt_date').AsDateTime;
    CheckContent.vt_no := cds_search.FieldByName('op_vt_no').AsInteger;
    CheckContent.asgn_date := cds_search.FieldByName('op_asgn_date').AsDateTime;
    CheckContent.asgn_no := cds_search.FieldByName('op_asgn_no').AsInteger;
    // @CheckContentExec := GetProcAddress(LH, 'CheckContentExec');
    CheckContentExec(CheckContent);
  finally
    asgns_no.Free;
{$IFDEF SERIAL}
    AutoSearch;
    // if cb_serail.Checked then
    // t_main.Enabled := true;
{$ENDIF}
  end;
end;

procedure TFinOPDFra.at_extraExecute(Sender: TObject);
var
  LibHandle: THandle;
  HISExtraExec: THISExtraExec;
  Extra: TExtraExec;
begin
  LibHandle := LoadLibrary(pchar(Path + 'bin\HISExtra.dll'));
  try
    if LibHandle = HINSTANCE_ERROR then
    begin
      ShowMessage('Unable to Load HISExtra.dll');
      exit;
    end;

    @HISExtraExec := GetProcAddress(LibHandle, 'HISExtraExec');
    Extra.MICS.App := application;
    Extra.MICS.user := user;
    Extra.MICS.LangDispatcher := dm_master.siLangDispatcher1;
    Extra.MICS.RemoteServer := dm_master.socket_conn;
    // TCustomRemoteServer(dm_master.socket_conn);
    Extra.Path := pchar(Path);
    Extra.cds_fn_code := dm_master.cds_fn_code;
    HISExtraExec(Extra);
    // if not (@ShowForm = nil) then
    // dlldata := DepositExec('MISSIONMEDIRECORD','pb_reg_sts');
  finally
    FreeLibrary(LibHandle);
  end;
end;

procedure TFinOPDFra.b_changeClick(Sender: TObject);
var
  S: string;
begin
  S :=
    'select fn_deposit_no, fn_deposit_sts from fnt_head_deposit op_hn='''
    + cds_search.FieldByName('op_hn').AsString + '''';
  cds_update.Data := cds_update.DataRequest(S);
  if not cds_update.IsEmpty then
  begin
    S := 'select sum(fn_deposit_amt) as sum_deposit_amt from fnt_detail_deposit where fn_deposit_no=''' + cds_update.FieldByName('fn_deposit_no').AsString + '''';
    cds_update.Data := cds_update.DataRequest(S);
    cds_update.Data
  end;
end;

procedure TFinOPDFra.at_depositExecute(Sender: TObject);
var
  LibHandle: THandle;
  DepositExec: TDepositExec;
  Dep: TDeposit;
begin
  if not cds_search.Active then
    exit;

  LibHandle := LoadLibrary(pchar(Path + 'bin\HISDeposit.dll'));
  try
    if LibHandle = HINSTANCE_ERROR then
    begin
      ShowMessage('Unable to Load HISDeposit.dll');
      exit;
    end;
    @DepositExec := GetProcAddress(LibHandle, 'DepositExec');
    Dep.MICS.App := application;
    Dep.MICS.user := user;
    Dep.MICS.LangDispatcher := dm_master.siLangDispatcher1;
    Dep.MICS.RemoteServer := dm_master.socket_conn;
    // TCustomRemoteServer(dm_master.socket_conn);
    Dep.General.HN := pchar(cds_search.FieldByName('op_hn').AsString);
    // dep.General.AN := PChar(cds_search.FieldByName('ip_an').AsString);
    Dep.General.an := pchar('');
    Dep.General.PTNAME := pchar(cds_search.FieldByName('ptname').AsString);
    DepositExec(Dep);
    // if not (@ShowForm = nil) then
    // dlldata := DepositExec('MISSIONMEDIRECORD','pb_reg_sts');
  finally
    FreeLibrary(LibHandle);
  end;
end;

procedure TFinOPDFra.at_tranferExecute(Sender: TObject);
var
  S, ip_an: string;
  B: TBookmark;
  DT: TDateTime;
  F: TStringList;
  v: OleVariant;
begin
{$IFDEF SERIAL}
  if cds_search.FieldByName('Sign').AsString = 'F' then
  begin
    MessageDlg('มีผู้ใช้กำลังใช้งานอยู่', mtWarning, [mbOK], 0);
    exit;
  end;
  // if cb_serail.Checked then
  // t_main.Enabled := false;
  if (cds_search.FieldByName('Sign').AsString = 'X') then
    at_receive.Execute;
  // AutoSearch;
{$ENDIF}
  with dm_master do
  begin
    s := 'select op_asgn_fn_sts from opt_assign where pb_cmp_cd='''+
        user.pb_cmp_cd + ''' and op_hn=''' +
        cds_search.FieldByName('op_hn').AsString + ''' and op_vt_no=' +
        cds_search.FieldByName('op_vt_no').AsString + ' and op_vt_date=' +
        QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and op_asgn_fn_sts<>'''' ');
    cds_temp.Data := cds_temp.DataRequest(S);
    if not cds_temp.IsEmpty then
    begin
      ShowMessage('ถูกโอนไปแล้ว');
      exit;
    end
  end;

  with dm_master do
  begin
    s := 'select fn_paid_sts from fnt_ip_keep where pb_cmp_cd='''+
        user.pb_cmp_cd + ''' and op_hn=''' +
        cds_search.FieldByName('op_hn').AsString + ''' and op_vt_no=' +
        cds_search.FieldByName('op_vt_no').AsString + ' and op_vt_date=' +
        QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and fn_paid_sts<>'''' ');
    cds_temp.Data := cds_temp.DataRequest(S);
    if not cds_temp.IsEmpty then
    begin
      ShowMessage('ถูกโอนไปแล้ว');
      exit;
    end
  end;

  at_tranfer.Enabled := false;
  if MessageDlg('ต้องการโอนค่าใช้จ่ายคนไข้นอกไปคนไข้ในหรือไม่', mtWarning,
    [mbOK, mbCancel], 0) = id_cancel then
  begin
    at_tranfer.Enabled := true;
    exit;
  end;


  try
    DT := dm_master.GetDateTime;
    with dm_master do
    begin
      S :=
        'select ip_an, show_sts from ipt_visit where ip_cmp_cd=''' +
        user.pb_cmp_cd + ''' and op_hn=''' +
        cds_search.FieldByName('op_hn').AsString + ''' and op_vt_no=' +
        cds_search.FieldByName('op_vt_no').AsString + ' and op_vt_date=' +
        QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), '');
      cds_temp.Data := cds_temp.DataRequest(S);
      if cds_temp.IsEmpty then
      begin
        ip_an := '';
        ShowMessage('ไม่มีเลขที่ AN.');
        exit;
      end
      else
      begin
        ip_an := cds_temp.FieldByName('ip_an').AsString;
      end;

      // check IP_AN with dischage
      if trim(cds_temp.FieldByName('show_sts').AsString) = 'N' then
      begin
        ShowMessage('AN : ' + cds_temp.FieldByName('ip_an')
            .AsString + ' เก็บเงินไปแล้ว');
        exit;
      end;

      S :=
        'select * from fin_opd_ipd_banlanced1 where op_hn=''' +
        cds_search.FieldByName('op_hn')
        .AsString + ''' and op_vt_no=' + cds_search.FieldByName('op_vt_no')
        .AsString + ' and op_vt_date=' + QtdBDMY_WO_TIME
        (cds_search.FieldByName('op_vt_date'), ' and pb_cmp_cd=''')
        + user.pb_cmp_cd + ''' and fn_balanced<>0 ';
      cds_temp.Data := cds_temp.DataRequest(S);
      cds_fnm_tranfer.Filtered := true;
      while not cds_temp.Eof do
      begin
        cds_fnm_tranfer.Filter := 'fn_cd_source=' + cds_temp.FieldByName('fn_cd').AsString;
        if cds_fnm_tranfer.IsEmpty then
        begin
          S := cds_temp.FieldByName('fn_cd').AsString;
        end
        else
        begin
          S := cds_fnm_tranfer.FieldByName('fn_cd_target').AsString;
        end;

        cds_update.CommandText := 'insert into fnt_ip_keep(' +
          'pb_cmp_cd, fn_trn_date, fn_trn_time, ' +
          'ip_an, op_hn, pb_dep_cd, ' +
          'pb_dep_cmp_cd, fn_cd, fn_amt, ' +
          'op_vt_no, op_vt_date, op_asgn_no, '
          + 'op_asgn_date, dr_cd, dr_cmp_cd, ' +
          'dr_wrk_type, df_cd, df_amt, ' +
          'pb_modu_cd, pb_req_type, pb_req_no, '
          + 'pb_req_cd, PB_REQ_QTY, ' +
          'pb_user_create, pb_user_last, pb_user_now, pb_bu_cd, fn_cost, fn_paid_sts)values(' +

          QtdStr(user.pb_cmp_cd) + QtdBDMY_WO_TIME
          (cds_temp.FieldByName('fn_trn_date')) + QtdBDMY_WO_DATE
          (cds_temp.FieldByName('fn_trn_time')) +

          QtdStr(ip_an) + QtdStr(cds_temp.FieldByName('op_hn')) + QtdStr
          (cds_temp.FieldByName('pb_dep_cd')) +

          QtdStr(cds_temp.FieldByName('pb_dep_cmp_cd')) + QtdStr(S) + QtdStr
          (cds_temp.FieldByName('fn_balanced')) +

          QtdStr(cds_temp.FieldByName('op_vt_no')) + QtdBDMY_WO_TIME
          (cds_temp.FieldByName('op_vt_date')) + QtdStr
          (cds_temp.FieldByName('op_asgn_no')) +

          QtdBDMY_WO_TIME(cds_temp.FieldByName('op_asgn_date')) + QtdStr
          (cds_temp.FieldByName('dr_cd')) + QtdStr
          (cds_temp.FieldByName('dr_cmp_cd')) +

          QtdStr(cds_temp.FieldByName('dr_wrk_type')) + QtdStr
          (cds_temp.FieldByName('df_cd')) +

          QtdStr(cds_temp.FieldByName('df_amt')) +

          QtdStr(cds_temp.FieldByName('pb_modu_cd')) + QtdStr
          (cds_temp.FieldByName('pb_req_type')) + QtdStr
          (cds_temp.FieldByName('pb_req_no')) +

          QtdStr(cds_temp.FieldByName('pb_req_cd')) + QtdStr
          (cds_temp.FieldByName('PB_REQ_QTY')) +

          QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr
          (user.pb_user_cd)+
          QtdStr(cds_temp.FieldByName ('PB_BU_CD')) +
          QtdStr(cds_temp.FieldByName ('fn_cost'), ', ''TRN'')');

        cds_update.DataRequest(cds_update.CommandText);
        // F.Add(cds_update.CommandText);
        cds_temp.Next;
      end;

      cds_update.CommandText :=
        'update opt_assign set op_asgn_fn_sts=''TRN'' where op_hn=''' +
        cds_search.FieldByName('op_hn').AsString + ''' and op_vt_no=' +
        cds_search.FieldByName('op_vt_no').AsString + ' and op_vt_date=' +
        QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'),
        ' and pb_cmp_cd=''') + user.pb_cmp_cd + '''';

      cds_update.DataRequest(cds_update.CommandText);

      // F.SaveToFile('C:\opd_ipd.txt');
      cds_temp.Close;
      cds_fnm_tranfer.Filtered := false;
      // cds_fnm_tranfer.EnableControls;
    end;
    Search_nocommand;
  finally

  end;
{$IFDEF SERIAL}
  at_unlock.Execute;
  // AutoSearch;
  // if cb_serail.Checked then
  // t_main.Enabled := true;
{$ENDIF}



//{$IFDEF SERIAL}
//  if cds_search.FieldByName('Sign').AsString = 'F' then
//  begin
//    MessageDlg('มีผู้ใช้กำลังใช้งานอยู่', mtWarning, [mbOK], 0);
//    exit;
//  end;
//  // if cb_serail.Checked then
//  // t_main.Enabled := false;
//  if (cds_search.FieldByName('Sign').AsString = 'X') then
//    at_receive.Execute;
//  // AutoSearch;
//{$ENDIF}
//  if MessageDlg('ต้องการโอนค่าใช้จ่ายคนไข้นอกไปคนไข้ในหรือไม่', mtWarning,
//    [mbOK, mbCancel], 0) = id_cancel then
//    exit;
//
//  // F := TStringList.Create;
//  // DT := GetDateTimeFromServer(dm_master.socket_conn);
//  DT := dm_master.GetDateTime;
//  with dm_master do
//  begin
//    S :=
//      'select ip_an, show_sts from ipt_visit where ip_cmp_cd=''' +
//      user.pb_cmp_cd + ''' and op_hn=''' + cds_search.FieldByName
//      ('op_hn').AsString + ''' and op_vt_no=' + cds_search.FieldByName
//      ('op_vt_no').AsString + ' and op_vt_date=' + QtdBDMY_WO_TIME
//      (cds_search.FieldByName('op_vt_date'), '');
//    cds_temp.Data := cds_temp.DataRequest(S);
//    if cds_temp.IsEmpty then
//    begin
//      ip_an := '';
//      ShowMessage('ไม่มีเลขที่ AN.');
//      exit;
//    end
//    else
//    begin
//      ip_an := cds_temp.FieldByName('ip_an').AsString;
//    end;
//
//    // check IP_AN with dischage
//    if trim(cds_temp.FieldByName('show_sts').AsString) = 'N' then
//    begin
//      ShowMessage('AN : ' + cds_temp.FieldByName('ip_an')
//          .AsString + ' เก็บเงินไปแล้ว');
//      exit;
//    end;
//
//    { V := SQLProcedure(VarArrayOf(['FINE_IPD',
//      (user.pb_cmp_cd),
//      cds_search.FieldByName('op_hn').AsString,
//      cds_search.FieldByName('op_vt_no').AsInteger,
//      cds_search.FieldByName('op_vt_date').AsString]));
//      ip_an := VarToStr(V[0]); }
//    S :=
//      'select * from fin_opd_ipd_banlanced1 where op_hn=''' +
//      cds_search.FieldByName('op_hn')
//      .AsString + ''' and op_vt_no=' + cds_search.FieldByName('op_vt_no')
//      .AsString + ' and op_vt_date=' + QtdBDMY_WO_TIME
//      (cds_search.FieldByName('op_vt_date'), ' and pb_cmp_cd=''')
//      + user.pb_cmp_cd + ''' and fn_balanced<>0 ';
//    cds_temp.Data := cds_temp.DataRequest(S);
//    cds_fnm_tranfer.Filtered := true;
//    while not cds_temp.Eof do
//    begin
//      cds_fnm_tranfer.Filter := 'fn_cd_source=' + cds_temp.FieldByName('fn_cd')
//        .AsString;
//      if cds_fnm_tranfer.IsEmpty then
//      begin
//        S := cds_temp.FieldByName('fn_cd').AsString;
//      end
//      else
//      begin
//        S := cds_fnm_tranfer.FieldByName('fn_cd_target').AsString;
//      end;
//
//      cds_update.CommandText := 'insert into fnt_ip_keep(' +
//        'pb_cmp_cd, fn_trn_date, fn_trn_time, ' + 'ip_an, op_hn, pb_dep_cd, ' +
//        'pb_dep_cmp_cd, fn_cd, fn_amt, ' +
//        'op_vt_no, op_vt_date, op_asgn_no, '
//        + 'op_asgn_date, dr_cd, dr_cmp_cd, ' +
//        'dr_wrk_type, df_cd, df_amt, ' +
//        'pb_modu_cd, pb_req_type, pb_req_no, '
//        + 'pb_req_cd, PB_REQ_QTY, ' +
//        'pb_user_create, pb_user_last, pb_user_now, pb_bu_cd, fn_cost)values(' +
//
//        QtdStr(user.pb_cmp_cd) + QtdBDMY_WO_TIME
//        (cds_temp.FieldByName('fn_trn_date')) + QtdBDMY_WO_DATE
//        (cds_temp.FieldByName('fn_trn_time')) +
//
//        QtdStr(ip_an) + QtdStr(cds_temp.FieldByName('op_hn')) + QtdStr
//        (cds_temp.FieldByName('pb_dep_cd')) +
//
//        QtdStr(cds_temp.FieldByName('pb_dep_cmp_cd')) + QtdStr(S) + QtdStr
//        (cds_temp.FieldByName('fn_balanced')) +
//
//        QtdStr(cds_temp.FieldByName('op_vt_no')) + QtdBDMY_WO_TIME
//        (cds_temp.FieldByName('op_vt_date')) + QtdStr
//        (cds_temp.FieldByName('op_asgn_no')) +
//
//        QtdBDMY_WO_TIME(cds_temp.FieldByName('op_asgn_date')) + QtdStr
//        (cds_temp.FieldByName('dr_cd')) + QtdStr
//        (cds_temp.FieldByName('dr_cmp_cd')) +
//
//        QtdStr(cds_temp.FieldByName('dr_wrk_type')) + QtdStr
//        (cds_temp.FieldByName('df_cd')) +
//
//        QtdStr(cds_temp.FieldByName('df_amt')) +
//
//        QtdStr(cds_temp.FieldByName('pb_modu_cd')) + QtdStr
//        (cds_temp.FieldByName('pb_req_type')) + QtdStr
//        (cds_temp.FieldByName('pb_req_no')) +
//
//        QtdStr(cds_temp.FieldByName('pb_req_cd')) + QtdStr
//        (cds_temp.FieldByName('PB_REQ_QTY')) +
//
//        QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr
//        (user.pb_user_cd)+
//        QtdStr(cds_temp.FieldByName ('PB_BU_CD')) +
//        QtdStr(cds_temp.FieldByName ('fn_cost'), ')');
//
//      cds_update.DataRequest(cds_update.CommandText);
//      // F.Add(cds_update.CommandText);
//      cds_temp.Next;
//    end;
//
//    cds_update.CommandText :=
//      'update opt_assign set op_asgn_fn_sts=''TRN'' where op_hn=''' +
//      cds_search.FieldByName('op_hn').AsString + ''' and op_vt_no=' +
//      cds_search.FieldByName('op_vt_no').AsString + ' and op_vt_date=' +
//      QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'),
//      ' and pb_cmp_cd=''') + user.pb_cmp_cd + '''';
//
//    cds_update.DataRequest(cds_update.CommandText);
//
//    // F.SaveToFile('C:\opd_ipd.txt');
//    cds_temp.Close;
//    cds_fnm_tranfer.Filtered := false;
//    // cds_fnm_tranfer.EnableControls;
//  end;
//  Search_nocommand;
//{$IFDEF SERIAL}
//  at_unlock.Execute;
//  // AutoSearch;
//  // if cb_serail.Checked then
//  // t_main.Enabled := true;
//{$ENDIF}
end;

procedure TFinOPDFra.Action1Execute(Sender: TObject);
var
  S: string;
begin

  S := 'select * from fin_op_search where pb_cmp_cd=' + QtdStr(user.pb_cmp_cd,
    ' and ');
  // SetPanalTextDef(p_search, 1);

  if cb_byvnpn.Checked then
  begin
    S := S + 'op_vt_date=' + QtdBDMY_WO_TIME(e_bydate.Date, ' and ');

    if trim(e_vt_no.Text) <> '' then
    begin
      S := S + 'op_vt_no=' + QtdStr(strtoint(e_vt_no.Text), ' and ');
    end;

    if trim(e_asgn_no.Text) <> '' then
    begin
      S := S + 'op_asgn_no=' + QtdStr(strtoint(e_asgn_no.Text), ' and ');
    end;

  end
  else
  begin
    if trim(e_hn.Text) <> '' then
    begin
      S := S + 'op_hn = ' + QtdStr(e_hn.Text, ' and ');
      exit;
    end;

    if trim(e_local_hn.Text) <> '' then
    begin
      S := S + 'op_hn_local = ' + QtdStr(e_local_hn.Text, ' and ');
      exit;
    end;

    if trim(e_name.Text) <> '' then
    begin
      S := S + 'op_name like ' + QtdStr(e_name.Text + '%', ' and ');

    end;

    if trim(e_surname.Text) <> '' then
    begin
      S := S + 'op_sname like ' + QtdStr(e_surname.Text + '%', ' and ');
    end;
  end;

  case cb_state.ItemIndex of
    0:
      begin
        S := S + ' op_vt_fn_sts='''' and op_asgn_sts<>''CANCEL'' and ';
      end;
    1:
      begin
        S := S + ' op_asgn_sts<>''CANCEL'' and ';
      end;
  end;

  S := ACQtdStr(S, 5);
  S := S + ' order by op_vt_no, op_asgn_no ';
  cds_search.CommandText := S;
  cds_search.DisableControls;
  try
    Search_nocommand;
    // cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
    // cds_search.Last;
  finally
    cds_search.EnableControls;
  end;
end;

procedure TFinOPDFra.b_extraClick(Sender: TObject);
begin
  // HISExtraExec(XExtra: TExtraExec);
  HISExtraExec;
end;

procedure TFinOPDFra.b_faxclaimClick(Sender: TObject);
var
  S, SS, SS_VAT: string;
  VAT_VALUES: double;
  MISC: TMISC;
  PRT: TPRT;
  file1: string;
begin
  frmPrtTotal := TfrmPrtTotal.Create(self);
  try
    frmPrtTotal.cb_simb.checked := true;
    frmPrtTotal.cb_simb.Enabled := false;
    if frmPrtTotal.ShowModal=id_ok then
    begin
      with dm_master, frmPrtTotal do
      begin
        cds_temp.Close;
        s := 'SELECT F_CHECK_OP_SUM('''+user.pb_cmp_cd+''', '''+cds_search.FieldByName('op_hn').AsString+''', '
        +QtdBDMY_WO_TIME_SQL(cds_search.FieldByName('op_vt_date'))+cds_search.FieldByName('op_vt_no').AsString+', '+
        QtdBDMY_WO_TIME_SQL(cds_search.FieldByName('op_asgn_date'))+cds_search.FieldByName('op_asgn_no').AsString+') '
        +' AS FX FROM DUMMY;';
        cds_temp.Data := cds_temp.DataRequest(S);
        if cds_temp.FieldByName('FX').AsInteger=1 then
        begin
          cds_temp.Close;
          s := 'UPDATE fnt_op_keep set pb_cmp_cd='''+user.pb_cmp_cd+''' WHERE  pb_cmp_cd='''+user.pb_cmp_cd+''' AND op_hn='''+
            cds_search.FieldByName('op_hn').AsString+''' and op_vt_date=' +
            QtdBDMY_WO_TIME_SQL(cds_search.FieldByName('op_vt_date'), ' and op_vt_no=')+
            cds_search.FieldByName('op_vt_no').AsString+' and op_asgn_date='+
            QtdBDMY_WO_TIME_SQL(cds_search.FieldByName('op_asgn_date'), ' and op_asgn_no=')+
            cds_search.FieldByName('op_asgn_no').AsString;
          cds_temp.DataRequest(S);
        end;
        cds_temp.Close;

        if FileExists(path + F_REPORT_PATH + 'FINOPD-TOTAL-ALL-SIMB.rtm') then
        begin
          PRT.AFile := PChar(path + F_REPORT_PATH + 'FINOPD-TOTAL-ALL-SIMB.rtm');
          PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_RECEIVE);
        end
        else
        begin
          MessageDlg('หา Report ' + path + F_REPORT_PATH +
              'FINOPD-TOTAL-ALL-SIMB.rtm ไม่เจอ', mtError, [mbOK], 0);
          exit;
        end;

//        if e_thai.Checked then
//          S := BathStrThai(cds_search.FieldByName('cal_fn_arrear_pay').AsFloat-e_discount.Value)
//        else
//          S := BathStrEng(cds_search.FieldByName('cal_fn_arrear_pay').AsFloat-e_discount.Value);

        if cb_printpreview.Checked then
          PRT.DeviceType := PChar('Screen')
        else
          PRT.DeviceType := PChar('Printer');

        S := '"select * from V_FAXClaimSIBM_HEAD '+
          'WHERE pb_cmp_cd='''+user.pb_cmp_cd+''' AND op_hn='''+
            cds_search.FieldByName('op_hn').AsString+''' and  op_vt_date=' +
            QtdBDMY_WO_TIME_SQL(cds_search.FieldByName('op_vt_date'), ' and op_vt_no=')+
            cds_search.FieldByName('op_vt_no').AsString+' and op_asgn_date='+
            QtdBDMY_WO_TIME_SQL(cds_search.FieldByName('op_asgn_date'), ' and op_asgn_no=')+
            cds_search.FieldByName('op_asgn_no').AsString+'"'+
            ';"SELECT grp, grp_des, bsg, bsg_des, bsg_des_detail, qty, amount/qty  AS amount, amount AS total '+
            'FROM TABLE(F_FN_OP_KEEP_NET_AMOUNT('+
            QtdStr(user.pb_cmp_cd)+QtdStr(cds_search.FieldByName('op_hn'))+ cds_search.FieldByName('op_vt_no').AsString+', '+
            QtdBDMY_WO_TIME_SQL(cds_search.FieldByName('op_vt_date'))+cds_search.FieldByName('op_asgn_no').AsString+', '+
            QtdBDMY_WO_TIME_SQL(cds_search.FieldByName('op_asgn_date'), ')) a";');

          MISC.App := Application;
          MISC.RemoteServer := cds_update.RemoteServer;
          MISC.user := user;
          PRT.command_str1 := PChar(S);
          PRT.Company := PChar('กล้วยน้ำไทย');
          PRT.Address := PChar('');

        PRT.caption := PChar(cds_search.fieldbyname('op_hn')
            .AsString + '_' + cds_search.fieldbyname('op_vt_no').AsString+'_'+cds_search.fieldbyname('op_asgn_no').AsString+'_'+Formatdatetime('yyyy-mm-dd', cds_search.fieldbyname('op_vt_date').AsDateTime));
        dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
      end;
    end;
  finally
    frmPrtTotal.free;
  end;

end;

procedure TFinOPDFra.b_packClick(Sender: TObject);
begin
  UpdateFinanceXlsxFrm := TUpdateFinanceXlsxFrm.Create(self);
  try
    if (UpdateFinanceXlsxFrm.ShowModal=id_ok) then
    begin
      UploadExcelFile(UpdateFinanceXlsxFrm.b_files.Text);
    end;
  finally
    UpdateFinanceXlsxFrm.free;
  end;
end;

procedure TFinOPDFra.UploadExcelFile(filename: string);
var
  Http: TIdHTTP;
  FormData: TIdMultiPartFormDataStream;
  ResponseText: string;
  s: string;
begin
  if Trim(filename) = '' then
  begin
    ShowMessage('กรุณาเลือกไฟล์ Excel');
    Exit;
  end;

  if not FileExists(Trim(filename)) then
  begin
    ShowMessage('ไม่พบไฟล์: ' + filename);
    Exit;
  end;

  Http := TIdHTTP.Create(nil);
  FormData := TIdMultiPartFormDataStream.Create;
  try
    Screen.Cursor := crHourGlass;

    Http.Request.Accept := '*/*';
    Http.ReadTimeout := 600000;
    Http.ConnectTimeout := 600000;

    FormData.AddFile(
      'File',
      Trim(filename),
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
    );

    FormData.AddFormField('companyCode', Trim(user.pb_cmp_cd));
    FormData.AddFormField('pb_user', Trim(user.pb_user_cd));

    ResponseText := Http.Post(
      'http://192.168.200.27:17004/api/FinancXlsx/import',
      FormData
    );
    s := ChangeFileExt(filename, FormatDateTime('_yyyy_mm_dd-hh-mm-ss', now)+'.csv');

    //ExportRefUpdateJsonToCsv(ResponseText, ChangeFileExt(filename, '.csv'));
    ExportRefUpdateJsonToCsv(ResponseText, s);
    ShowMessage('Upload สำเร็จ  ดูรายละเอียด  '+s);
  except
    on E: Exception do
    begin
      //memResult.Lines.Add('ERROR: ' + E.Message);
      ShowMessage('เกิดข้อผิดพลาด: ' + E.Message);
    end;
  end;

  Screen.Cursor := crDefault;
  FormData.Free;
  Http.Free;
end;

//procedure TFinOPDFra.btnExportXlsClick(Sender: TObject);
//begin
//  ExportJsonToXls(memResult.Text);
//end;
function TFinOPDFra.CsvEscape(const S: string): string;
var
  X: string;
begin
  X := StringReplace(S, '"', '""', [rfReplaceAll]);
  Result := '"' + X + '"';
end;

procedure TFinOPDFra.SaveTextUTF8Bom(const FileName, Text: string);
var
  FS: TFileStream;
  Utf8: UTF8String;
  Bom: array[0..2] of Byte;
begin
  FS := TFileStream.Create(FileName, fmCreate);
  try
    Bom[0] := $EF;
    Bom[1] := $BB;
    Bom[2] := $BF;
    FS.WriteBuffer(Bom, 3);

    Utf8 := UTF8Encode(Text);
    if Length(Utf8) > 0 then
      FS.WriteBuffer(Pointer(Utf8)^, Length(Utf8));
  finally
    FS.Free;
  end;
end;

procedure TFinOPDFra.ExportRefUpdateJsonToCsv(const AJsonText, AXlsxFileName: string);
var
  Json: ISuperObject;
  SL: TStringList;
  I: Integer;
  CsvFileName: string;
  Line: string;
  Sep: string;
  PackAmountText: string;
begin
  Json := SO(AJsonText);
  if Json = nil then
    raise Exception.Create('JSON ไม่ถูกต้อง');

  CsvFileName := ChangeFileExt(AXlsxFileName, '.csv');

  // ถ้า Excel เปิดแล้วข้อมูลไม่แยกคอลัมน์ ให้เปลี่ยนเป็น ';'
  Sep := ',';

  SL := TStringList.Create;
  try
    SL.Add(
      'uuid' + Sep +
      'pbCmpCd' + Sep +
      'opHn' + Sep +
      'opHnLocal' + Sep +
      'ptName' + Sep +
      'opVtDate' + Sep +
      'opVtNo' + Sep +
      'opAsgnDate' + Sep +
      'opAsgnNo' + Sep +
      'pack' + Sep +
      'packCode' + Sep +
      //'Amount' + Sep +
      'status'
    );

    if Json.A['ref_update'] <> nil then
    begin
      for I := 0 to Json.A['ref_update'].Length - 1 do
      begin
        //PackAmountText := FloatToStr(Json.A['ref_update'].O[I].D['packAmount']);

        Line :=
          CsvEscape(Json.S['uuid']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['pbCmpCd']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['opHn']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['opHnLocal']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['ptName']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['opVtDate']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['opVtNo']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['opAsgnDate']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['opAsgnNo']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['pack']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['packCode']) + Sep +
          //CsvEscape(PackAmountText) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['status']);

        SL.Add(Line);
      end;
    end;

    SaveTextUTF8Bom(CsvFileName, SL.Text);
  finally
    SL.Free;
  end;
end;

procedure TFinOPDFra.ExportJsonToCsvReadable(const AJsonText, AXlsxFileName: string);
var
  Json: ISuperObject;
  SL: TStringList;
  I: Integer;
  CsvFileName: string;
  Line: string;
  Sep: string;
begin
  Json := SO(AJsonText);
  if Json = nil then
    raise Exception.Create('JSON ไม่ถูกต้อง');

  // ถ้า Excel เครื่องคุณเปิด CSV แล้วข้อมูลรวมอยู่คอลัมน์เดียว
  // ให้เปลี่ยนจาก ',' เป็น ';'
  Sep := ',';

  CsvFileName := ChangeFileExt(CsvEscape(AXlsxFileName), '.csv');

  SL := TStringList.Create;
  try
    SL.Add(
      'fileName' + Sep +
      'total' + Sep +
      'uuid' + Sep +
      'pbCmpCd' + Sep +
      'ptName' + Sep +
      'opVtDate' + Sep +
      'opVtNo' + Sep +
      'opAsgnDate' + Sep +
      'opAsgnNo' + Sep +
      'pack' + Sep +
      'packCode' + Sep +
      'packAmount' + Sep +
      'status'
    );

    if Json.A['ref_update'] <> nil then
    begin
      for I := 0 to Json.A['ref_update'].Length - 1 do
      begin
        Line :=
          CsvEscape(Json.S['fileName']) + Sep +
          IntToStr(Json.I['total']) + Sep +
          CsvEscape(Json.S['uuid']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['pbCmpCd']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['ptName']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['opVtDate']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['opVtNo']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['opAsgnDate']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['opAsgnNo']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['pack']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['packCode']) + Sep +
          FloatToStr(Json.A['ref_update'].O[I].D['packAmount']) + Sep +
          CsvEscape(Json.A['ref_update'].O[I].S['status']);

        SL.Add(Line);
      end;
    end;

    SaveTextUTF8Bom(CsvFileName, SL.Text);
  finally
    SL.Free;
  end;
end;

procedure TFinOPDFra.ExportJsonToCsv(const path: string; const AJsonText: string);
var
  Json: ISuperObject;
  SL: TStringList;
  I: Integer;
  SaveFileName: string;
  Line: string;
begin
  if Trim(AJsonText) = '' then
  begin
    ShowMessage('ไม่มี JSON สำหรับ Export');
    Exit;
  end;

  Json := SO(AJsonText);
  if Json = nil then
  begin
    ShowMessage('JSON ไม่ถูกต้อง');
    Exit;
  end;

  //SaveDialog1.FileName := 'FinancImportResult.csv';
  //SaveDialog1.DefaultExt := 'csv';
  //SaveDialog1.Filter := 'CSV Files (*.csv)|*.csv';

  //if not SaveDialog1.Execute then
    //Exit;

  SaveFileName := path;

  SL := TStringList.Create;
  try
    // header
    SL.Add(
      'fileName,total,uuid,pbCmpCd,ptName,opVtDate,opVtNo,opAsgnDate,opAsgnNo,pack,packCode,packAmount,status'
    );

    if Json.A['ref_update'] <> nil then
    begin
      for I := 0 to Json.A['ref_update'].Length - 1 do
      begin

        Line :=
          CsvEscape(Json.S['fileName']) + ',' +
          IntToStr(Json.I['total']) + ',' +
          CsvEscape(Json.S['uuid']) + ',' +
          CsvEscape(Json.A['ref_update'].O[I].S['pbCmpCd']) + ',' +
          CsvEscape(Json.A['ref_update'].O[I].S['ptName']) + ',' +
          CsvEscape(Json.A['ref_update'].O[I].S['opVtDate']) + ',' +
          CsvEscape(Json.A['ref_update'].O[I].S['opVtNo']) + ',' +
          CsvEscape(Json.A['ref_update'].O[I].S['opAsgnDate']) + ',' +
          CsvEscape(Json.A['ref_update'].O[I].S['opAsgnNo']) + ',' +
          CsvEscape(Json.A['ref_update'].O[I].S['pack']) + ',' +
          CsvEscape(Json.A['ref_update'].O[I].S['packCode']) + ',' +
          FloatToStr(Json.A['ref_update'].O[I].D['packAmount']) + ',' +
          CsvEscape(Json.A['ref_update'].O[I].S['status']);

        SL.Add(Line);
      end;
    end
    else
    begin
      // กรณีไม่มี ref_update เลย ก็ยังสร้างไฟล์พร้อม summary 1 แถว
      Line :=
        CsvEscape(Json.S['fileName']) + ',' +
        IntToStr(Json.I['total']) + ',' +
        CsvEscape(Json.S['uuid']) + ',' +
        '""' + ',' +
        '""' + ',' +
        '""' + ',' +
        '""' + ',' +
        '""' + ',' +
        '""' + ',' +
        '""' + ',' +
        '""' + ',' +
        '0' + ',' +
        '""';

      SL.Add(Line);
    end;

    SL.SaveToFile(SaveFileName);

    ShowMessage('Export CSV เรียบร้อย: ' + SaveFileName);
  finally
    SL.Free;
  end;
end;

procedure TFinOPDFra.ExportJsonToXls_SuperObject(const AJsonText: string);
var
  Json: ISuperObject;
  ExcelApp, Workbook, SheetSummary, SheetDetail: OleVariant;
  I, RowNo: Integer;
  SaveFileName: string;
begin
  if Trim(AJsonText) = '' then
  begin
    ShowMessage('ไม่มี JSON สำหรับ Export');
    Exit;
  end;

  Json := SO(AJsonText);
  if Json = nil then
  begin
    ShowMessage('JSON ไม่ถูกต้อง');
    Exit;
  end;

  SaveDialog1.FileName := 'FinancImportResult.xls';
  SaveDialog1.DefaultExt := 'xls';
  SaveDialog1.Filter := 'Excel 97-2003 Workbook (*.xls)|*.xls';

  if not SaveDialog1.Execute then
    Exit;

  SaveFileName := SaveDialog1.FileName;

  ExcelApp := CreateOleObject('Excel.Application');
  try
    ExcelApp.Visible := False;
    ExcelApp.DisplayAlerts := False;

    Workbook := ExcelApp.Workbooks.Add;

    SheetSummary := Workbook.WorkSheets[1];
    SheetSummary.Name := 'summary';

    SheetSummary.Cells[1, 1] := 'fileName';
    SheetSummary.Cells[1, 2] := Json.S['fileName'];

    SheetSummary.Cells[2, 1] := 'total';
    SheetSummary.Cells[2, 2] := Json.I['total'];

    SheetSummary.Cells[3, 1] := 'uuid';
    SheetSummary.Cells[3, 2] := Json.S['uuid'];

    SheetSummary.Cells[4, 1] := 'exportDate';
    SheetSummary.Cells[4, 2] := FormatDateTime('yyyy-mm-dd hh:nn:ss', Now);

    if Workbook.WorkSheets.Count < 2 then
      Workbook.WorkSheets.Add;

    SheetDetail := Workbook.WorkSheets[2];
    SheetDetail.Name := 'ref_update';

    SheetDetail.Cells[1, 1]  := 'pbCmpCd';
    SheetDetail.Cells[1, 2]  := 'ptName';
    SheetDetail.Cells[1, 3]  := 'opVtDate';
    SheetDetail.Cells[1, 4]  := 'opVtNo';
    SheetDetail.Cells[1, 5]  := 'opAsgnDate';
    SheetDetail.Cells[1, 6]  := 'opAsgnNo';
    SheetDetail.Cells[1, 7]  := 'pack';
    SheetDetail.Cells[1, 8]  := 'packCode';
    SheetDetail.Cells[1, 9]  := 'packAmount';
    SheetDetail.Cells[1, 10] := 'status';
    SheetDetail.Cells[1, 11] := 'uuid';

    RowNo := 2;

    if Json.A['ref_update'] <> nil then
    begin
      for I := 0 to Json.A['ref_update'].Length - 1 do
      begin
        SheetDetail.Cells[RowNo, 1]  := Json.A['ref_update'].O[I].S['pbCmpCd'];
        SheetDetail.Cells[RowNo, 2]  := Json.A['ref_update'].O[I].S['ptName'];
        SheetDetail.Cells[RowNo, 3]  := Json.A['ref_update'].O[I].S['opVtDate'];
        SheetDetail.Cells[RowNo, 4]  := Json.A['ref_update'].O[I].S['opVtNo'];
        SheetDetail.Cells[RowNo, 5]  := Json.A['ref_update'].O[I].S['opAsgnDate'];
        SheetDetail.Cells[RowNo, 6]  := Json.A['ref_update'].O[I].S['opAsgnNo'];
        SheetDetail.Cells[RowNo, 7]  := Json.A['ref_update'].O[I].S['pack'];
        SheetDetail.Cells[RowNo, 8]  := Json.A['ref_update'].O[I].S['packCode'];
        SheetDetail.Cells[RowNo, 9]  := Json.A['ref_update'].O[I].D['packAmount'];
        SheetDetail.Cells[RowNo, 10] := Json.A['ref_update'].O[I].S['status'];
        SheetDetail.Cells[RowNo, 11] := Json.S['uuid'];
        Inc(RowNo);
      end;
    end;

    SheetSummary.Columns.AutoFit;
    SheetDetail.Columns.AutoFit;

    Workbook.SaveAs(SaveFileName, 56); // .xls
    Workbook.Close(False);

    ShowMessage('Export เรียบร้อย: ' + SaveFileName);
  finally
    ExcelApp.Quit;
    ExcelApp := Unassigned;
  end;
end;

procedure TFinOPDFra.b_payClick(Sender: TObject);
var s, str: string;
begin
  if not cds_search.Active then
  begin
    ShowMessage('ต้องคนหารายชื่อผู้ป่วยก่อน');
    exit;
  end;
  try
    s := 'SELECT pb_cmp_cd, fn_doc_no, fn_doc_type FROM FNT_RECEPT_HEAD WHERE pb_cmp_cd='''+User.pb_cmp_cd
      +''' AND op_hn='''+ cds_searchop_hn.AsString+''' AND OP_VT_DATE ='+QtdBDMY_WO_TIME(cds_searchop_vt_date.AsDateTime, '')
      +' AND op_vt_no='+cds_searchop_vt_no.AsString+' AND fn_doc_type=''002'' AND fn_pay_sts='''';';
    cds_temp.Data := cds_temp.DataRequest(S);
    if cds_temp.FieldByName('pb_cmp_cd').AsString='' then
    begin
      ShowMessage('ไม่มีเอกสาร');
      exit;
    end;
    while not cds_temp.Eof do
    begin
      str := ImageOPDURL.UrlReport+'name=FinanceOpd&param=pb_cmp_cd%3D'+
        User.pb_cmp_cd+'%26fn_doc_no%3D'+cds_temp.FieldByName('fn_doc_no').AsString+'%26fn_doc_type%3D'+cds_temp.FieldByName('fn_doc_type').AsString+'&export=PDF';
      OpenWebPage(str);
      cds_temp.Next;
    end;
  finally
    cds_temp.Close;
  end;
end;

procedure TFinOPDFra.b_rigthClick(Sender: TObject);
begin
  frmARBelowHN := TfrmARBelowHN.Create(nil);
  try
    frmARBelowHN.HN_LOCAL := e_local_hn.Text;
    frmARBelowHN.PTNAME := cds_search.FieldByName('ptname').AsString;
    frmARBelowHN.HN := e_hn.Text;
    frmARBelowHN.cxTabSheet7.Visible := false;
    frmARBelowHN.ShowModal;
  finally
//    GetAR;
    frmARBelowHN.free;
  end;
end;

procedure TFinOPDFra.at_messageExecute(Sender: TObject);
begin
  ShowMemoDlg(application, dm_master.socket_conn, 1, (user.pb_user_cd),
    (user.pb_cmp_cd), (user.pb_emp_cmp_cd), (user.pb_emp_Cd),
    (user.pb_emp_cmp_cd), (user.pb_dep_cd), 'USERTYPE0',
    cds_search.FieldByName('OP_HN_LOCAL').AsString);
//{$IFDEF SERIAL}
//  // if cb_serail.Checked then
//  // t_main.Enabled := false;
//{$ENDIF}
//  ShowMemoDlg(application, dm_master.socket_conn, 1, (user.pb_user_cd),
//    (user.pb_cmp_cd), (user.pb_emp_cmp_cd), (user.pb_emp_Cd),
//    (user.pb_emp_cmp_cd), (user.pb_dep_cd), 'USERTYPE0',
//    cds_search.FieldByName('OP_HN_LOCAL').AsString);
//{$IFDEF SERIAL}
//  AutoSearch;
//  // if cb_serail.Checked then
//  // t_main.Enabled := true;
//{$ENDIF}
end;

procedure TFinOPDFra.at_cancelfreeExecute(Sender: TObject);
var
  S: string;
begin
  cds_update.Close;
  cds_update.CommandText :=
    'select op_asgn_fn_sts from opt_assign where pb_cmp_cd=''' +
    user.pb_cmp_cd + ''' and op_hn=''' + cds_searchop_hn.AsString +
    ''' and op_vt_date=' + QtdBDMY_WO_TIME(cds_searchop_vt_date.AsDateTime, '')
    + ' and op_vt_no=' + cds_searchop_vt_no.AsString + ' and op_asgn_date=' +
    QtdBDMY_WO_TIME(cds_searchop_asgn_date.AsDateTime, '')
    + ' and op_asgn_no=' + cds_searchop_asgn_no.AsString;
  cds_update.Open;
  S := cds_update.FieldByName('op_asgn_fn_sts').AsString;
  if S <> 'NOPAYMENT' then
  begin
    ShowMessage('ไม่มี Nopayment');
    exit;
  end;

  if (S = 'CANCEL') or (S = 'TRN') or (S = 'LOCKED') then
  begin
    exit;
  end;
  if S = 'NOPAYMENT' then
  begin
    cds_update.Close;
    cds_update.CommandText :=
      'update opt_assign set op_asgn_fn_sts='''' where pb_cmp_cd=''' +
      user.pb_cmp_cd + ''' and op_hn=''' + cds_searchop_hn.AsString +
      ''' and op_vt_date=' + QtdBDMY_WO_TIME(cds_searchop_vt_date.AsDateTime,
      '') + ' and op_vt_no=' + cds_searchop_vt_no.AsString +
      ' and op_asgn_date=' + QtdBDMY_WO_TIME(cds_searchop_asgn_date.AsDateTime,
      '') + ' and op_asgn_no=' + cds_searchop_asgn_no.AsString;
    cds_update.Execute;
    ShowMessage('บันทึกเรียบร้อยแล้ว');
  end;
  Search_nocommand;
end;

procedure TFinOPDFra.at_change_docExecute(Sender: TObject);
begin
{$IFDEF SERIAL}
  // if cb_serail.Checked then
  // t_main.Enabled := false;
{$ENDIF}
  frmDoc := TfrmDoc.Create(self);
  try
    frmDoc.e_doctor_cd.Text := cds_search.FieldByName('dr_cd').AsString;
    frmDoc.dr_cd := cds_search.FieldByName('dr_cd').AsString;

    if frmDoc.ShowModal = id_ok then
    begin
      if frmDoc.dr_cd <> frmDoc.e_doctor_cd.Text then
      begin
        cds_update.CommandText :=
          'update opt_assign set dr_cd=''' + frmDoc.e_doctor_cd.Text +
          ''', dr_cmp_cd=''' + dm_master.cds_dr.FieldByName('em_cmp_cd')
          .AsString + ''',  pb_user_last=pb_user_now, pb_user_now=''' +
          user.pb_cmp_cd + ''' where op_hn=''' + cds_search.FieldByName
          ('op_hn').AsString + ''' and op_vt_date=' + QtdBDMY_WO_TIME
          (cds_search.FieldByName('op_vt_date').AsDateTime, ' ')
          + ' and op_vt_no=' + cds_search.FieldByName('op_vt_no')
          .AsString + ' and op_asgn_date=' + QtdBDMY_WO_TIME
          (cds_search.FieldByName('op_asgn_date').AsDateTime, ' ')
          + ' and op_asgn_no=' + cds_search.FieldByName('op_asgn_no')
          .AsString + ' and pb_cmp_cd=''' + user.pb_cmp_cd + '''';
        cds_update.DataRequest(cds_update.CommandText);
        Search_nocommand;
      end;
    end;
  finally
    // at_unlock.Execute;
{$IFDEF SERIAL}
    AutoSearch;
    // if cb_serail.Checked then
    // t_main.Enabled := true;
{$ENDIF}
    frmDoc.Free;
  end;
end;

procedure TFinOPDFra.Search_nocommand;
var
  v, a, h: string;
  T: Boolean;
begin
{$IFDEF PARALEL}
  v := cds_search.FieldByName('op_vt_no').AsString;
  a := cds_search.FieldByName('op_asgn_no').AsString;
  h := cds_search.FieldByName('op_hn').AsString;
  cds_search.AfterScroll := nil;
  cds_search.AutoCalcFields := false;
  cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
  T := false;
  if (cds_search.RecordCount > 1) and (cds_search.RecordCount < 3) then
    while not cds_search.Eof do
    begin
      if (cds_search.FieldByName('fn_pay').AsCurrency - (cds_search.FieldByName
            ('fn_disc_amt').AsCurrency + cds_search.FieldByName('fn_paid')
            .AsCurrency) < 0) then
      begin
        // d := (cds_search.FieldByName('fn_disc_amt').AsFloat+cds_search.FieldByName('fn_paid').AsFloat)-cds_search.FieldByName('fn_pay').AsFloat;
        T := true;
      end;
      cds_search.Next;
    end;
  if T then
  begin
    // cds_search.Filter := 'fn_pay>=0 and fn_paid=0';
    // cds_search.Filtered := true;
    cds_search.AutoCalcFields := false;
    cds_search.First;
    while not cds_search.Eof do
    begin
      cds_search.Edit;
      cds_search.FieldByName('fn_paid').AsCurrency := cds_search.FieldByName
        ('fn_pay').AsCurrency - cds_search.FieldByName('fn_disc_amt')
        .AsCurrency;
      cds_search.Post;
      cds_search.Next;
    end;
  end;
  cds_search.Locate('op_vt_no;op_asgn_no;op_hn', VarArrayOf([v, a, h]),
    [loPartialKey]);
  cds_search.AfterScroll := cds_searchAfterScroll;
  cds_searchAfterScroll(cds_search);
  cds_search.AutoCalcFields := true;
{$ENDIF}
end;

procedure TFinOPDFra.at_receiveExecute(Sender: TObject);
var
  calldata: Boolean;
begin
  calldata := ShowPatMove(application,
    TCustomRemoteServer(dm_master.socket_conn),
    OleVariant('RECEIVE'), OleVariant('DEPART'),
    OleVariant(dm_master.siLangDispatcher1.ActiveLanguage),
    OleVariant((user.pb_cmp_cd)), OleVariant((user.pb_emp_cmp_cd)),
    OleVariant((user.pb_emp_Cd)), OleVariant((user.pb_dep_cd)),
    OleVariant(''), OleVariant(''),
    OleVariant(cds_search.FieldByName('op_asgn_no').AsString),
    cds_search.FieldByName('op_asgn_date').AsDateTime);
  if calldata then
    AutoSearch;
end;

procedure TFinOPDFra.at_unlockExecute(Sender: TObject);
var
  calldata: Boolean;
begin
  calldata := ShowPatMove(application,
    TCustomRemoteServer(dm_master.socket_conn),
    OleVariant('UNLOCK'), OleVariant('DEPART'),
    OleVariant(dm_master.siLangDispatcher1.ActiveLanguage),
    OleVariant((user.pb_cmp_cd)), OleVariant((user.pb_emp_cmp_cd)),
    OleVariant((user.pb_emp_Cd)), OleVariant((user.pb_dep_cd)),
    OleVariant(''), OleVariant(''),
    OleVariant(cds_search.FieldByName('op_asgn_no').AsString),
    cds_search.FieldByName('op_asgn_date').AsDateTime);
  if calldata then
    AutoSearch;

end;

procedure TFinOPDFra.atAutoFinanceExecute(Sender: TObject);
var
  PR: TPasswordResult;
  retuser: string;
begin
  {PR := ExecPassword(self, b_cancel, retuser);
  if PR=pwrNotOK then
  begin
    ShowMessage('Access Denied');
    Exit;
  end
  else if PR=pwrNone then
  begin
    Exit;
  end;}
  AutoFinance(self, User.pb_cmp_cd);
end;

procedure TFinOPDFra.at_action_sendExecute(Sender: TObject);
var
  calldata: Boolean;
begin
  if cds_search.FieldByName('ad_sts').AsString <> '' then
  begin
    ShowMessage('คนไข้รายนี้ถูกส่งไปที่ Ward แล้วจะถูกส่งต่อไม่ได้');
    exit;
  end;
  if cds_search.FieldByName('Sign').AsString = 'X' then
  begin
    calldata := ShowPatMove(application,
      TCustomRemoteServer(dm_master.socket_conn), OleVariant('RECEIVE'),
      OleVariant('DEPART'),
      OleVariant(dm_master.siLangDispatcher1.ActiveLanguage),
      OleVariant((user.pb_cmp_cd)), OleVariant((user.pb_emp_cmp_cd)),
      OleVariant((user.pb_emp_Cd)), OleVariant((user.pb_dep_cd)),
      OleVariant(''), OleVariant(''),
      OleVariant(cds_search.FieldByName('op_asgn_no').AsString),
      cds_search.FieldByName('op_asgn_date').AsDateTime);
  end;
  if calldata then
    calldata := ShowPatMove(application,
      TCustomRemoteServer(dm_master.socket_conn), OleVariant('SEND'),
      OleVariant('DEPART'),
      OleVariant(dm_master.siLangDispatcher1.ActiveLanguage),
      OleVariant((user.pb_cmp_cd)), OleVariant((user.pb_emp_cmp_cd)),
      OleVariant((user.pb_emp_Cd)), OleVariant((user.pb_dep_cd)),
      OleVariant(''), OleVariant(''),
      OleVariant(cds_search.FieldByName('op_asgn_no').AsString),
      cds_search.FieldByName('op_asgn_date').AsDateTime);
  if calldata then
    AutoSearch;
end;

procedure TFinOPDFra.t_mainTimer(Sender: TObject);
var
  S: string;
begin
  // MessageWaiting;
  if not cb_serail.Checked then
    exit;
  try
    t_main.Enabled := false;
    AutoSearch;
  finally
    if cb_serail.Checked then
      t_main.Enabled := true;
  end;
end;

procedure TFinOPDFra.AutoSearch;
var
  S, v, a, h: string;
label x;
begin
{$IFDEF SERIAL}
  try
    // if cb_serail.Checked then
    // t_main.Enabled := false;
    FTiming := GetTickCount;
    at_search.Enabled := false;
    at_clear.Enabled := false;
    sts_retry.Brush.Color := clRed;
    // application.ProcessMessages;
    // cds_search.DisableControls;
    if cb_serail.Checked then
    begin
      S := 'select * from fin_op_search_uc where pb_cmp_cd=' + QtdStr   // claim uc
        (user.pb_cmp_cd, ' and pb_now_cd=') + QtdStr(user.pb_dep_cd,
        ' and op_vt_date=') + QtdBDMY_WO_TIME(e_bydate.Date, ' and ');
    end
    else
    begin
      S := 'select * from fin_op_search_uc where pb_cmp_cd=' + QtdStr  // claim uc
        (user.pb_cmp_cd, ' and ');
      if not cb_search_all.Checked then
        S := S + 'pb_now_cd=' + QtdStr(user.pb_dep_cd, ' and ');
      S := S + 'op_vt_date=' + QtdBDMY_WO_TIME(e_bydate.Date, ' and ');
      if cb_byvnpn.Checked then
      begin
        // S := S + 'op_vt_date='+QtdBDMY_WO_TIME(e_bydate.Date, ' and ');
        if trim(e_vt_no.Text) <> '' then
        begin
          S := S + 'op_vt_no=' + QtdStr(strtoint(e_vt_no.Text), ' and ');
        end;

        if trim(e_asgn_no.Text) <> '' then
        begin
          S := S + 'op_asgn_no=' + QtdStr(strtoint(e_asgn_no.Text), ' and ');
        end;

      end
      else
      begin
        // S := S + 'op_vt_date='+QtdBDMY_WO_TIME(e_bydate.Date, ' and ');

        if trim(e_local_hn.Text) <> '' then
        begin
          S := S + 'op_hn_local = ' + QtdStr(e_local_hn.Text, ' and ');
          goto x;
        end;

        if trim(e_hn.Text) <> '' then
        begin
          S := S + 'op_hn = ' + QtdStr(e_hn.Text, ' and ');
          goto x;
        end;

        if trim(e_name.Text) <> '' then
        begin
          S := S + 'op_name like ' + QtdStr(e_name.Text + '%', ' and ');
        end;

        if trim(e_surname.Text) <> '' then
        begin
          S := S + 'op_sname like ' + QtdStr(e_surname.Text + '%', ' and ');
        end;
      end;
    end;
  x :
    case cb_state.ItemIndex of
      0:
        begin
          S := S + ' op_vt_fn_sts='''' and op_asgn_sts<>''CANCEL'' and ';
        end;
      1:
        begin
          S := S +
            ' ((op_vt_fn_sts=''LOCKED'') or (op_vt_fn_sts=''NOPAYMENT'')) and op_asgn_sts<>''CANCEL'' and ';
        end;
      2:
        begin
          S := S + ' op_asgn_sts<>''CANCEL'' and ';
        end;
    end;
    S := ACQtdStr(S, 5);
    S := S + ' order by pb_now_stamp, op_vt_no, op_asgn_no ';
    v := cds_search.FieldByName('op_vt_no').AsString;
    a := cds_search.FieldByName('op_asgn_no').AsString;
    h := cds_search.FieldByName('op_hn').AsString;
    cds_search.AfterScroll := nil;
    cds_search.Data := cds_search.DataRequest(S);
    if trim(v) <> '' then
      cds_search.Locate('op_vt_no;op_asgn_no;op_hn', VarArrayOf([v, a, h]),
        [loPartialKey]);
    cds_search.AfterScroll := cds_searchAfterScroll;
    cds_searchAfterScroll(cds_search);
  finally
    at_search.Enabled := true;
    at_clear.Enabled := true;
    cds_search.EnableControls;
    sts_retry.Brush.Color := clBlue;
    ShowTiming(GetTickCount - FTiming);
    // application.ProcessMessages;
    // if cb_serail.Checked then
    // t_main.Enabled := false;
  end;
{$ENDIF}
end;

procedure TFinOPDFra.PopupMenu1Popup(Sender: TObject);
begin
  if t_main.Tag = 1 then
  begin
    if cb_serail.Checked then
      t_main.Enabled := false;
    t_main.Tag := 2;
  end;
end;

procedure TFinOPDFra.AOnMessage(var Msg: TMsg; var Handled: Boolean);
begin
  // if Msg.hwnd=self.Handle then
  case Msg.message of
    WM_RBUTTONDOWN, WM_LBUTTONDOWN, WM_MBUTTONDOWN:
      begin
        if t_main.Tag = 2 then
        begin
          if cb_serail.Checked then
            t_main.Enabled := true;
          t_main.Tag := 1;
        end;
      end;
  end;
end;

procedure TFinOPDFra.cb_statePropertiesChange(Sender: TObject);
begin
{$IFDEF SERIAL}
  t_mainTimer(nil);
{$ENDIF}
end;

procedure TFinOPDFra.e_bydatePropertiesChange(Sender: TObject);
begin
{$IFDEF SERIAL}
  t_mainTimer(nil);
{$ENDIF}
end;

procedure TFinOPDFra.EnableSTS;
begin
  at_receive.Enabled := true;
  at_unlock.Enabled := true;
  at_action_send.Enabled := true;
end;

procedure TFinOPDFra.cb_serailClick(Sender: TObject);
begin
  if not cb_serail.Visible then
    exit;
  if cb_serail.Checked then
  begin
    cb_search_all.Enabled := false;
    cb_byvnpn.Enabled := false;
    e_vt_no.Enabled := false;
    e_asgn_no.Enabled := false;
    e_local_hn.Enabled := false;
    e_hn.Enabled := false;
    e_name.Enabled := false;
    e_surname.Enabled := false;
    t_main.Enabled := true;
  end
  else
  begin
    cb_search_all.Enabled := true;
    cb_byvnpn.Enabled := true;
    if cb_byvnpn.Checked then
    begin
      e_vt_no.Enabled := true;
      e_asgn_no.Enabled := true;
      e_hn.Enabled := false;
      e_local_hn.Enabled := false;
      e_name.Enabled := false;
      e_surname.Enabled := false;
      e_vt_no.SetFocus;
    end
    else
    begin
      e_vt_no.Enabled := false;
      e_asgn_no.Enabled := false;
      e_hn.Enabled := true;
      e_local_hn.Enabled := true;
      e_name.Enabled := true;
      e_surname.Enabled := true;
      e_local_hn.SetFocus;
    end;
    t_main.Enabled := false;
  end;
  cb_search_allClick(nil);
end;

procedure TFinOPDFra.messagepart;
begin
  if part = '' then
    if trim(cds_search.FieldByName('OP_MEMO').value) <> '' then
    begin
      // if cb_serail.Checked then
      // t_main.Enabled := false;
      part := 'part';

      ShowMemoDlg(application, dm_master.socket_conn, 1, (user.pb_user_cd),
        (user.pb_cmp_cd), (user.pb_emp_cmp_cd), (user.pb_emp_Cd),
        (user.pb_emp_cmp_cd), (user.pb_dep_cd), 'USERTYPE0',
        cds_search.FieldByName('OP_HN_LOCAL').AsString);
      part := '';
      // AutoSearch;
      // if cb_serail.Checked then
      // t_main.Enabled := true;
    end;
end;

function TFinOPDFra.OpenFinance(companyCode: string; visitDate: TDate;
  visitNumber: integer; hospitalnumber: string): TFinances;
var
  finances: TFinances;
begin
  finances := GetFinanceGroup(companyCode, visitDate, visitNumber, hospitalnumber);
  result :=  finances;
end;

procedure TFinOPDFra.g_mainDBTableView1EditKeyDown
  (Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  // messagepart;
end;

procedure TFinOPDFra.g_mainDBTableView1CellClick
  (Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  if AButton = mbleft then
    messagepart;
end;

procedure TFinOPDFra.cb_search_allClick(Sender: TObject);
begin
  if cb_serail.Checked then
  begin
    g_mainDBTableView1.OptionsView.GroupByBox := false;
    g_mainDBTableView1Column5.GroupIndex := -1;
    exit;
  end;

  if cb_search_all.Checked then
  begin
    // g_mainDBTableView1Column5.Visible := true;
    g_mainDBTableView1.OptionsView.GroupByBox := true;
    g_mainDBTableView1Column5.GroupIndex := 0;
  end
  else
  begin
    // g_mainDBTableView1Column5.Visible := false;
    g_mainDBTableView1.OptionsView.GroupByBox := false;
    g_mainDBTableView1Column5.GroupIndex := -1;
  end;
end;

procedure TFinOPDFra.at_payoutExecute(Sender: TObject);
var
  HN, hn_local, name, sname: string;
begin
  HN := '';
  hn_local := '';
  name := '';
  sname := '';
  if cds_search.Active then
  begin
    if not cds_search.IsEmpty then
    begin
      HN := cds_searchop_hn.AsString;
      hn_local := cds_searchop_hn_local.AsString;
      name := cds_searchop_name.AsString;
      sname := cds_searchop_sname.AsString;
    end;
  end;
  ExecDepositPayout(HN, hn_local, name, sname);
end;

procedure TFinOPDFra.b_deposit_extraClick(Sender: TObject);
begin
  if not cds_search.Active then
  begin
    MessageDlg('ต้องเลือกข้อมูลก่อน', mterror, [mbOK], 0);
    exit;
  end;
  if cds_search.IsEmpty then
  begin
    MessageDlg('ต้องเลือกข้อมูลก่อน', mterror, [mbOK], 0);
    exit;
  end;
  //'select * from opt_assign'
  DepositDDExec(user.pb_cmp_cd, cds_searchop_hn_local.AsString,
    cds_searchop_hn.AsString, '', cds_searchptname.AsString, cds_searchop_vt_date.Value,
    cds_searchop_vt_no.Value, cds_searchop_asgn_date.Value, cds_searchop_asgn_no.Value,
    cds_searchfn_pay_cd.Value, cds_searchdr_cmp_cd.Value, cds_searchdr_cd.Value, cds_searchar_code.Value);
end;

procedure TFinOPDFra.cxButton4Click(Sender: TObject);
var
  hn_local, PTNAME: string;
begin
  hn_local := '';
  PTNAME := '';
  if cds_search.Active then
  begin
    if not cds_search.IsEmpty then
    begin
      hn_local := cds_searchop_hn_local.AsString;
      PTNAME := cds_searchptname.AsString;
    end;
  end;
  DepositListExec(hn_local, PTNAME);
end;

procedure TFinOPDFra.cxButton6Click(Sender: TObject);
var
  FinanceModel: TFinanceModel;
begin
  if (not cds_search.Active) then
  begin
    exit;
  end;
  if (cds_search.RecordCount=0) then
  begin
    exit;
  end;
  FinanceModel := TFinanceModel.Create;
  FinanceModel.CompanyCode := user.pb_cmp_cd;
  FinanceModel.HospitalNumber := cds_search.FieldByName('op_hn').AsString;
  FinanceModel.VisitNumber := cds_search.FieldByName('op_vt_no').AsInteger;
  FinanceModel.VisitDate := cds_search.FieldByName('op_vt_date').AsDateTime;
  FinanceModel.AssignNumber := cds_search.FieldByName('op_asgn_no').AsInteger;
  FinanceModel.AssignDate := cds_search.FieldByName('op_asgn_date').AsDateTime;
  try
    ShowFinanceItemListCheck(FinanceModel);
  finally
    FinanceModel.Free;
  end;
end;

procedure TFinOPDFra.b_scanerClick(Sender: TObject);
type
  TShowScan = function(MainApp: TApplication; fdm: TCustomRemoteServer;
    flang, fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, fhn,
    fan, fvt, fasgn: OleVariant; fvtdate, fasgndate: TDate): OleVariant;
    StdCall;
var
  ShowScan: TShowScan;
  LibHandle: THandle;
  dlldata: OleVariant;
begin
  if not cds_search.Active then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mterror, [mbOK], 0);
    exit;
  end;
  if cds_search.IsEmpty then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mterror, [mbOK], 0);
    exit;
  end;
  LibHandle := LoadLibrary(pchar(ExtractFilePath(ParamStr(0))
        + 'bin\DocScan.DLL'));
  try
    if LibHandle = 0 then
      MessageDlg('Unable to Load DocScan.DLL', mterror, [mbOK], 0);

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
        OleVariant(cds_search.FieldByName('OP_HN').value),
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
    FreeLibrary(LibHandle);
  end;
end;

procedure TFinOPDFra.b_updateClick(Sender: TObject);
var
  s: string;
begin
  cds_temp.Close;
  s := 'UPDATE fnt_op_keep set pb_cmp_cd='''+user.pb_cmp_cd+''' WHERE  pb_cmp_cd='''+user.pb_cmp_cd+''' AND op_hn='''+
    cds_search.FieldByName('op_hn').AsString+
    ''' AND OP_VT_DATE ='+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_VT_DATE'), '')+
    ' AND OP_ASGN_DATE ='+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_ASGN_DATE'), '')+
    ' AND op_vt_NO='+cds_search.FieldByName('OP_VT_NO').AsString+' AND op_ASGN_NO='+cds_search.FieldByName('OP_ASGN_NO').AsString;
  cds_temp.DataRequest(S);
  cds_temp.Close;
end;

function TFinOPDFra.check_icd10: Boolean;
begin
  result := true;
  if cds_searchfn_pay_cd.AsString <> '1' then
  begin
    cds_check.Close;
    cds_check.CommandText :=
      'select * from PBT_OPD_ICD10H where pb_cmp_cd=''' + user.pb_cmp_cd +
      ''' and op_hn=''' + cds_searchop_hn.AsString + ''' and op_vt_date=' +
      QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and op_vt_no=')
      + QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_asgn_date=')
      + QtdBDMY_WO_TIME(cds_search.FieldByName('op_asgn_date'),
      ' and op_asgn_no=') + QtdStr(cds_search.FieldByName('op_asgn_no'), ' ');
    cds_check.Open;
    if cds_check.IsEmpty then
    begin
      MessageDlg('ต้องบันทึกโรคก่อน', mterror, [mbOK], 0);
      result := false;
    end;
  end;
end;

procedure TFinOPDFra.b_arClick(Sender: TObject);
var
  S: string;
begin
  if not cds_search.Active then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mterror, [mbOK], 0);
    exit;
  end;
  if cds_search.IsEmpty then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mterror, [mbOK], 0);
    exit;
  end;

  cds_temp.Close;
  S := 'select ar_code from OPT_ASSIGN where pb_cmp_cd=''' + user.pb_cmp_cd +
    ''' and op_hn=''' + cds_search.FieldByName('op_hn')
    .AsString + ''' and op_asgn_no=' + cds_search.FieldByName('op_asgn_no')
    .AsString + ' and op_asgn_date=''' + FormatDateTime('yyyy-mm-dd 00:00:00',
    cds_search.FieldByName('op_asgn_date').AsDateTime) + '''';
  cds_temp.CommandText := S;
  cds_temp.Open;
  ContractFrm := TContractFrm.Create(self);
  try
    ContractFrm.Str := cds_temp.FieldByName('ar_code').AsString;
    ContractFrm.ShowModal;
  finally
    cds_temp.Close;
    ContractFrm.Free;
  end;
end;

procedure TFinOPDFra.b_autodfClick(Sender: TObject);
begin
  DFChargeAuto(dm_master.socket_conn,
               User.pb_user_cd,
               User.pb_cmp_cd,
               User.pb_cmp_cd,
               User.pb_emp_cd,
               User.pb_cmp_cd,
               user.dft_dep_cd,
               '',
               cds_search.FieldByName('op_vt_no').value,
               cds_search.FieldByName('op_asgn_no').value,
               cds_search.FieldByName('op_vt_date').value,
               cds_search.FieldByName('op_asgn_date').value);
end;

procedure TFinOPDFra.b_extraaccountClick(Sender: TObject);
begin
  HISExtraAccExec;
end;

procedure TFinOPDFra.b_doc_essential_extraaccClick(Sender: TObject);
begin
  if CheckFN_CANCEL_STS()<>'T' then
  begin
    showmessage('สิทธิ์ของคุณเข้าไม่ถึง');
    exit;
  end;
  ExecDocumentFAEXTRAAccOPD;
end;

end.
