unit ICD109OPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxLookAndFeels, cxPC, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit, cxButtonEdit,
  HisComboBox, Menus, cxLookAndFeelPainters, cxButtons, DBClient, ActnList,
  commonkhs, cxListBox, cxDBLookupComboBox, CommonRegUnit, DateUtils,
  cxSpinEdit, SearchICD910Unit, siComp, cxGroupBox, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxLabel, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxPCdxBarPopupMenu, ComCtrls, dxCore, cxDateUtils,
  cxNavigator, cxSplitter, WPViewPDF3, ModelUnit, xPDFViewerUnit, ExtCtrls,
  WPDF_ViewCommands, frmOPDCardScanPictureUnit, DllPDFViewerUnit, clTcpClient,
  clTcpClientTls, clHttp, IdIOHandler, IdIOHandlerSocket, IdIOHandlerStack,
  IdSSL, IdSSLOpenSSL, IdBaseComponent, IdComponent, IdTCPConnection,
  IdTCPClient, IdHTTP, SuperObject, midaslib;

type
  TDBState = (dbInsert, dbEdit, dbNone);
  TFrmICD109OPD = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    de_date: TcxDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    e_hn: TcxTextEdit;
    Label3: TLabel;
    e_ptname: TcxTextEdit;
    Label8: TLabel;
    ce_asgn: TcxCurrencyEdit;
    ce_vn: TcxCurrencyEdit;
    Label5: TLabel;
    e_doc_des: TcxTextEdit;
    Label7: TLabel;
    Label9: TLabel;
    e_dise_des1: TcxTextEdit;
    Label10: TLabel;
    Label11: TLabel;
    ce_type_des1: TcxTextEdit;
    Label12: TLabel;
    ce_type_cd1: TcxCurrencyEdit;
    e_dise_des2: TcxTextEdit;
    ce_type_des2: TcxTextEdit;
    ce_type_cd2: TcxCurrencyEdit;
    e_dise_des3: TcxTextEdit;
    ce_type_des3: TcxTextEdit;
    ce_type_cd3: TcxCurrencyEdit;
    e_dise_des4: TcxTextEdit;
    ce_type_des4: TcxTextEdit;
    ce_type_cd4: TcxCurrencyEdit;
    e_dise_des5: TcxTextEdit;
    ce_type_des5: TcxTextEdit;
    ce_type_cd5: TcxCurrencyEdit;
    e_dise_des6: TcxTextEdit;
    ce_type_des6: TcxTextEdit;
    ce_type_cd6: TcxCurrencyEdit;
    e_dise_des7: TcxTextEdit;
    ce_type_des7: TcxTextEdit;
    ce_type_cd7: TcxCurrencyEdit;
    e_dise_des8: TcxTextEdit;
    ce_type_des8: TcxTextEdit;
    ce_type_cd8: TcxCurrencyEdit;
    e_dise_des9: TcxTextEdit;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    e_dise_des10: TcxTextEdit;
    Label17: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    e_or_des1: TcxTextEdit;
    e_or_des2: TcxTextEdit;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    e_or_des3: TcxTextEdit;
    Label27: TLabel;
    e_doc_des1: TcxTextEdit;
    Label28: TLabel;
    b_edit: TcxButton;
    e_doc_des2: TcxTextEdit;
    e_doc_des3: TcxTextEdit;
    b_save: TcxButton;
    cds_icd10h: TClientDataSet;
    cds_icd10d: TClientDataSet;
    cds_icd9: TClientDataSet;
    b_search: TcxButton;
    b_cancel: TcxButton;
    b_del: TcxButton;
    al_list: TActionList;
    ac_search: TAction;
    ac_edit: TAction;
    ac_save: TAction;
    ac_cancel: TAction;
    ac_del: TAction;
    cds_search: TClientDataSet;
    cds_update: TClientDataSet;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    ds_search: TDataSource;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cds_search1: TClientDataSet;
    b_clear: TcxButton;
    ac_clear: TAction;
    Label4: TLabel;
    e_lhn: TcxTextEdit;
    b_recept: TcxButton;
    ac_recept: TAction;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    Label6: TLabel;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    cxGrid1DBTableView1Column8: TcxGridDBColumn;
    se_between: TcxSpinEdit;
    Label29: TLabel;
    de_todate: TcxDateEdit;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    be_dise_cd1: TcxButtonEdit;
    be_dise_cd2: TcxButtonEdit;
    be_dise_cd3: TcxButtonEdit;
    be_dise_cd4: TcxButtonEdit;
    be_dise_cd5: TcxButtonEdit;
    be_dise_cd6: TcxButtonEdit;
    be_dise_cd7: TcxButtonEdit;
    be_dise_cd8: TcxButtonEdit;
    be_dise_cd9: TcxButtonEdit;
    be_dise_cd10: TcxButtonEdit;
    be_or_cd1: TcxButtonEdit;
    be_or_cd2: TcxButtonEdit;
    be_or_cd3: TcxButtonEdit;
    be_doc_cd: THisButtonEdit;
    be_doc_cd1: THisButtonEdit;
    be_doc_cd2: THisButtonEdit;
    be_doc_cd3: THisButtonEdit;
    siLang1: TsiLang;
    cxGroupBox1: TcxGroupBox;
    e_chronic_disease_des1: TcxTextEdit;
    e_chronic_disease_cd1: TcxButtonEdit;
    Label30: TLabel;
    Label31: TLabel;
    de_chronic_disease1: TcxDateEdit;
    e_chronic_disease_des2: TcxTextEdit;
    e_chronic_disease_cd2: TcxButtonEdit;
    de_chronic_disease2: TcxDateEdit;
    e_chronic_disease_des3: TcxTextEdit;
    e_chronic_disease_cd3: TcxButtonEdit;
    de_chronic_disease3: TcxDateEdit;
    e_chronic_disease_des4: TcxTextEdit;
    e_chronic_disease_cd4: TcxButtonEdit;
    de_chronic_disease4: TcxDateEdit;
    e_chronic_disease_des5: TcxTextEdit;
    e_chronic_disease_cd5: TcxButtonEdit;
    de_chronic_disease5: TcxDateEdit;
    e_chronic_disease_des6: TcxTextEdit;
    e_chronic_disease_cd6: TcxButtonEdit;
    de_chronic_disease6: TcxDateEdit;
    e_note1: TcxTextEdit;
    e_note2: TcxTextEdit;
    e_note3: TcxTextEdit;
    e_note4: TcxTextEdit;
    e_note5: TcxTextEdit;
    e_note6: TcxTextEdit;
    ce_servpric: TcxCurrencyEdit;
    cxLabel1: TcxLabel;
    de_now: TcxDateEdit;
    Label60: TLabel;
    cds_cronic: TClientDataSet;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    spMain: TcxSplitter;
    Panel5: TPanel;
    Panel35: TPanel;
    bFirst: TcxButton;
    bPrev: TcxButton;
    lStatus: TcxLabel;
    bNext: TcxButton;
    bLast: TcxButton;
    cxButton15: TcxButton;
    deVisitDate: TcxDateEdit;
    WPViewPDF1: TWPViewPDF;
    Panel1: TPanel;
    cxLabel4: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel5: TcxLabel;
    xPDFViewer1: TxPDFViewer;
    bPrint: TcxButton;
    cxButton1: TcxButton;
    at_scan: TAction;
    bOpdScan: TcxButton;
    atOpdScan: TAction;
    e_dise_d1: TcxTextEdit;
    e_dise_d2: TcxTextEdit;
    e_dise_d3: TcxTextEdit;
    e_dise_d4: TcxTextEdit;
    e_dise_d5: TcxTextEdit;
    e_dise_d6: TcxTextEdit;
    e_dise_d7: TcxTextEdit;
    e_dise_d8: TcxTextEdit;
    e_dise_d9: TcxTextEdit;
    e_dise_d10: TcxTextEdit;
    l_user: TcxLabel;
    Label32: TLabel;
    cxButton2: TcxButton;
    at_generate: TAction;
    cxButton3: TcxButton;
    at_autogen_pdf: TAction;
    op_procedure1: TcxTextEdit;
    op_procedure2: TcxTextEdit;
    op_procedure3: TcxTextEdit;
    clHttp1: TclHttp;
    IdHTTP1: TIdHTTP;
    b_fill: TcxButton;
    cds_icd10Chornic: TClientDataSet;
    b_rigth_side: TcxButton;
    b_fillx: TcxButton;
    procedure ac_searchExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ac_saveExecute(Sender: TObject);
    procedure ac_editExecute(Sender: TObject);
    procedure ac_cancelExecute(Sender: TObject);
    procedure ce_type_cd2Exit(Sender: TObject);
    procedure ce_type_cd3Exit(Sender: TObject);
    procedure ce_type_cd4Exit(Sender: TObject);
    procedure ce_type_cd6Exit(Sender: TObject);
    procedure ce_type_cd2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure e_hnKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ce_assignKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxGrid1DBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure ac_clearExecute(Sender: TObject);
    procedure ce_type_cd7Exit(Sender: TObject);
    procedure ce_type_cd8Exit(Sender: TObject);
    procedure ce_type_cd5Exit(Sender: TObject);
    procedure cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ac_receptExecute(Sender: TObject);
    procedure se_betweenPropertiesChange(Sender: TObject);
    procedure cxGrid1DBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure be_dise_cd1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd3PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd4PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd5PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd6PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd7PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd8PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd9PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd10PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_doc_cd2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_doc_cd3PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd3PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd1Exit(Sender: TObject);
    procedure be_dise_cd2Exit(Sender: TObject);
    procedure be_dise_cd4Exit(Sender: TObject);
    procedure be_dise_cd5Exit(Sender: TObject);
    procedure be_dise_cd6Exit(Sender: TObject);
    procedure be_dise_cd7Exit(Sender: TObject);
    procedure be_dise_cd8Exit(Sender: TObject);
    procedure be_dise_cd9Exit(Sender: TObject);
    procedure be_dise_cd10Exit(Sender: TObject);
    procedure be_or_cd1Exit(Sender: TObject);
    procedure be_or_cd2Exit(Sender: TObject);
    procedure be_or_cd3Exit(Sender: TObject);
    procedure be_dise_cd1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd3KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd4KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd5KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd6KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd7KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd8KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd9KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd10KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd3KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_chronic_disease_cdPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure e_chronic_disease_cd1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_chronic_disease_cd2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_chronic_disease_cd3KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_chronic_disease_cd4KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_chronic_disease_cd2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure e_chronic_disease_cd3PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure e_chronic_disease_cd4PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure e_chronic_disease_cd5PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure e_chronic_disease_cd6PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure bPrintClick(Sender: TObject);
    procedure at_scanExecute(Sender: TObject);
    procedure atOpdScanExecute(Sender: TObject);
    procedure at_generateExecute(Sender: TObject);
    procedure at_autogen_pdfExecute(Sender: TObject);
    procedure b_fillClick(Sender: TObject);
    procedure b_rigth_sideClick(Sender: TObject);
    procedure b_fillxClick(Sender: TObject);
  private
    { Private declarations }
    procedure GenerateReport;
    function PostExample(companyId, visitNo, visitDate, assignDate, assignNo, ghn, doctorId, userId: string): string;
    function PostEmr(companyId, visitNo, visitDate, assignDate, assignNo, ghn,
      doctorId, userId: string): string;
    function ICD10_Dise_index: integer;
    procedure Icd10des(icd10code: String; i: integer);
    procedure geticd10cdAuto;
    procedure GetChornic;
    procedure Fill;
  public
    { Public declarations }
    DBState: TDBState;
    ServerDateTime: TDateTime;
    Temp: Ttmp;
    procedure Gendb;
    procedure SetEMR;
    procedure Print;
  end;

var
  FrmICD109OPD: TFrmICD109OPD;
  ICD10_Dise: array[1..10] of TcxButtonEdit;
  ICD10_Dise1: array[1..10] of TcxTextEdit;
  ICD10_type: array[1..10] of TcxCurrencyEdit;
  ICD10_des: array[1..8] of TcxTextEdit;
  ICD10_DD: array[1..10] of TcxTextEdit;
  ICD9_CD: array[1..3] of TcxButtonEdit;
  ICD9_DOC: array[1..3] of THISButtonEdit;
  ICD9_DD: array[1..3] of TcxTextEdit;
  ICD10_disc_old: array[1..6] of TcxButtonEdit;
  ICD10_disc_old_date: array[1..6] of TcxDateEdit;
  ICD10_Dise_Chornic: array[1..8] of string;
  gv_date: TDateTime;
//  MY_OP_DX: array[1..5] of string;
  MY_OP_DX: array[1..8] of string;

procedure GenareateReportToServerFinal(AURI: PWideChar; ARemote: TCustomRemoteServer;
    ACmp: PWideChar; AGHN: PWideChar; AVTDate:TDateTime; AASDate: TDateTime;
    AVTNo: integer; AASNo: integer; ADesign: PWidechar; ATypeId:integer;
    AUserCode: PWideChar; ASummary: boolean; APeview: boolean); stdcall; external 'Bin\DoctorDxGenReport.dll' name 'GenareateReportToServerFinal';

//AURI: PWideChar; ARemote: TCustomRemoteServer;
//  ACmp: PWideChar; AGHN: PWideChar; AVTDate:TDateTime; AASDate: TDateTime;
//  AVTNo: integer; AASNo: integer; ADesign: PWidechar; ATypeId:integer; AUserCode: PWideChar; ASummary: boolean


procedure GenReportFinal(ARemote: TCustomRemoteServer; ACmp: PWideChar;
    AVTDate:TDateTime; AASDate: TDateTime; AVTNo: integer; AASNo: integer;
    ADesign: PWidechar; ASummary: boolean);  stdcall; external 'Bin\DoctorDxGenReport.dll' name 'GenReportFinal';

implementation

{$R *.dfm}

uses dmMasterUnit, MainUnit;


procedure TFrmICD109OPD.ac_searchExecute(Sender: TObject);
var
  i: integer;
begin
  if trim(e_hn.Text)<>'' then
  begin
    cds_search.Close;
    //cds_search.CommandText := 'select sum(), f.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, '+
    cds_search.CommandText := 'select f.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, '+
      '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, '+
      'a.op_asgn_no, a.dr_cd, (c.pb_pfx_des||'' ''||c.em_name||'' ''||c.em_sname) as dr_name, '+
      'd.fn_pay_des, '+
      'a.fn_pay_cd, timestampdiff(256, char((current timestamp)-(b.op_birth))) as ages, '+
      //'(select sum(FN_AMT) as Amt from '+
      //'pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and op_vt_date=a.op_vt_date and '+
      //'op_vt_no=a.op_vt_no and op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no) as AMT '+
      'case when (select sum(FN_AMT) '+ 
      'from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and '+
      'op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and '+
      'op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no) is null then ''ไม่มีค่าใช้จ่าย'' when '+
      '(select sum(FN_AMT) '+ 
      'from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and '+
      'op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and '+
      'op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no)=0 '+
      'then ''ไม่มีค่าใช้จ่าย'' else ''มีค่าใช้จ่าย'' end as PriceAble '+
      'from opt_assign a '+
      'left join opm_pt b on (a.op_hn=b.op_hn) '+
      'left join emm_employee c on(c.em_cd=a.dr_cd and c.em_cmp_cd=a.pb_cmp_cd) '+
      'left join fnm_pay d on(d.fn_pay_cd=a.fn_pay_cd) '+
      'left join opm_pt_local f on(f.op_hn=a.op_hn and f.pb_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_vt_date between ')+
      QtdBDMY_WO_TIME(de_date.Date, ' and ')+QtdBDMY_WO_TIME(de_todate.Date, '  and a.op_hn=')+
      QtdStr(e_hn.Text, ' and a.pb_cmp_cd=''')+user.pb_cmp_cd+''' order by a.op_asgn_no';
    cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
  end
  else if trim(e_lhn.Text)<>'' then
  begin
    cds_search.Close;
    {cds_search.CommandText := 'select f.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, '+
      '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, '+
      'a.op_asgn_no, a.dr_cd, (c.pb_pfx_des||'' ''||c.em_name||'' ''||c.em_sname) as dr_name, '+
      'd.fn_pay_des, '+
      'a.fn_pay_cd '+
      'from opt_assign a '+
      'left join opm_pt b on (a.op_hn=b.op_hn) '+
      'left join emm_employee c on(c.em_cd=a.dr_cd and c.em_cmp_cd=a.pb_cmp_cd) '+
      'left join fnm_pay d on(d.fn_pay_cd=a.fn_pay_cd) '+
      'left join opm_pt_local f on(f.op_hn=a.op_hn and f.pb_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='+QtdStr(user.pb_cmp, ' and a.op_vt_date=')+
      QtdBDMY_WO_TIME(de_date.Date, ' and f.op_hn_local=')+
      QtdStr(e_lhn.Text, ' and a.pb_cmp_cd=''')+user.pb_cmp+''' order by a.op_asgn_no';
    cds_search.Data := cds_search.DataRequest(cds_search.CommandText);}


    cds_search.CommandText := 'select f.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, '+
      '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, '+
      'a.op_asgn_no, a.dr_cd, (c.pb_pfx_des||'' ''||c.em_name||'' ''||c.em_sname) as dr_name, '+
      'd.fn_pay_des, '+
      'a.fn_pay_cd, timestampdiff(256, char((current timestamp)-(b.op_birth))) as ages, '+
      //'(select sum(FN_AMT) as Amt from '+
      //'pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and op_vt_date=a.op_vt_date and '+
      //'op_vt_no=a.op_vt_no and op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no) as AMT '+
      'case when (select sum(FN_AMT) '+ 
      'from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and '+
      'op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and '+
      'op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no) is null then ''ไม่มีค่าใช้จ่าย'' when '+
      '(select sum(FN_AMT) '+ 
      'from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and '+
      'op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and '+
      'op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no)=0 '+
      'then ''ไม่มีค่าใช้จ่าย'' else ''มีค่าใช้จ่าย'' end as PriceAble '+
      'from opt_assign a '+
      'left join opm_pt b on (a.op_hn=b.op_hn) '+
      'left join emm_employee c on(c.em_cd=a.dr_cd and c.em_cmp_cd=a.pb_cmp_cd) '+
      'left join fnm_pay d on(d.fn_pay_cd=a.fn_pay_cd) '+
      'left join opm_pt_local f on(f.op_hn=a.op_hn and f.pb_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_vt_date between ')+
      QtdBDMY_WO_TIME(de_date.Date, ' and ')+QtdBDMY_WO_TIME(de_todate.Date, '  and f.op_hn_local=')+
      QtdStr(e_lhn.Text, ' and a.pb_cmp_cd=''')+user.pb_cmp_cd+''' order by a.op_asgn_no';
    cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
  end;

  if not cds_search.IsEmpty then
  begin
    e_hn.Text := cds_search.FieldByName('op_hn').AsString;
    e_lhn.Text := cds_search.FieldByName('op_hn_local').AsString;
  end;
end;

 {   i2 := 1;
    For i:= 0 to strPhonelist.count -1 do
    begin
      //set our temp string as the listitem
      strTemp:=strPhoneList[i];
      while pos(':',strTemp) > 0 do
      begin
        strTest := copy(Trim(strTemp),1,pos(':', strTemp) -1);
        if strTest <> '' then
        begin
          MY_OP_DX[i2] := strTest;
          Inc(i2);
        end;
        delete(strTemp,1,pos(':',strTemp));
      end;
      MY_OP_DX[i2] := strTemp;
    end;}

procedure TFrmICD109OPD.atOpdScanExecute(Sender: TObject);
begin
  if not cds_search.Active then
    exit;
  if cds_search.FieldByName('op_hn').AsString<>'' then
    PDFViewExecuteSkin(user.pb_cmp_cd, cds_search.FieldByName('op_hn').AsString, 0, DefaultSkin.Skin, '1');
end;

procedure TFrmICD109OPD.at_autogen_pdfExecute(Sender: TObject);
var
  str: string;
  //Design: string;
  b: TBytes;
begin
  if not cds_search.Active then
    exit;
  //Design := 'N';
  b := cds_search.GetBookmark;
  cds_search.DisableControls;
  cds_search.First;
  try
    while not cds_search.Eof do
    begin
      Application.ProcessMessages;
      GenerateReport;
      cds_search.Next;
      Application.ProcessMessages;
    end;
  finally
    cds_search.Bookmark := b;
    cds_search.EnableControls;
  end;
  ShowMessage('เรียบร้อย');
end;

procedure TFrmICD109OPD.at_generateExecute(Sender: TObject);
var
  str: string;
  Design: string;
begin
  if not cds_search.Active then
    exit;
  Design := 'N';
  if MainFrm.bb_option.Down then
    Design := 'Y';
  GenerateReport;
  str := 'HN '+cds_search.FieldByName('op_hn_local').Value+#13#10+
         'Visit Date '+FormatDateTime('dd/mm/yyyy', cds_search.FieldByName('OP_VT_DATE').Value)+#13#10+
         'Visit Number '+inttostr(cds_search.FieldByName('OP_VT_NO').AsInteger)+#13#10+
         'Assign Date '+FormatDateTime('dd/mm/yyyy', cds_search.FieldByName('OP_ASGN_DATE').Value)+#13#10+
         'Assign Number '+inttostr(cds_search.FieldByName('OP_ASGN_NO').AsInteger);
  ShowMessage(str);
end;

procedure TFrmICD109OPD.at_scanExecute(Sender: TObject);
begin
  //
  OPDCardScanPictureExecEx;
end;

{procedure TFrmICD109OPD.ac_searchExecute(Sender: TObject);
var
  i: integer;
begin

  SetPanalTextDef(cxTabSheet1, 2);
  SetPanalTextDef(cxTabSheet1, 1);

  for i:=2 to 8 do
  begin
    ICD10_type[i].Text := '2';
    ICD10_des[i].Text := 'โรคร่วม';
  end;

  cds_search.Close;
  cds_search.CommandText := 'select a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, '+
    '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, '+
    'a.op_asgn_no, a.dr_cd, a.fn_pay_cd from opt_assign a '+
    'left join opm_pt b on (a.op_hn=b.op_hn) '+
    'where a.op_vt_date='+
    QtdBDMY_WO_TIME(de_date.Date, ' and a.op_hn=')+
    QtdStr(e_hn.Text, ' and a.pb_cmp_cd=''')+user.pb_cmp+'''';
  cds_search.Data := cds_search.DataRequest(cds_search.CommandText);

  ce_assign.Clear;
  if not cds_search.IsEmpty then
  begin
    try
      while not cds_search.Eof do
      begin
        ce_assign.Properties.Items.Add(cds_search.FieldByName('op_asgn_no').AsString);
        cds_search.Next;
      end;
    finally
      ce_assign.ItemIndex := 0;
    end;
    cds_icd10h.CommandText := 'select op_hn, op_vt_date, op_vt_no, op_asgn_date, '+
      'op_asgn_no, icd10_dr_cd from PBT_OPD_ICD10H where op_vt_no='+
      QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
      QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and op_asgn_date=')+
      QtdBDMY_WO_TIME(cds_search.FieldByName('op_asgn_date'), ' and op_asgn_no=')+
      QtdStr(cds_search.FieldByName('op_asgn_no'), ' and pb_cmp_cd=''')+
      user.pb_cmp+'''';

    cds_icd10h.Data := cds_icd10h.DataRequest(cds_icd10h.CommandText);
    if not cds_icd10h.IsEmpty then
    begin
      ce_asgn.Value := cds_search.FieldByName('op_asgn_no').AsInteger;
      ce_vn.Value := cds_search.FieldByName('op_vt_no').AsInteger;
      e_ptname.Text := cds_search.FieldByName('ptname').AsString;
      be_doc_cd.Text := cds_icd10h.FieldByName('icd10_dr_cd').AsString;

      cds_icd10d.CommandText := 'select op_hn, op_vt_date, op_vt_no, op_asgn_date, '+
        'op_asgn_no, ICD10_DIAG_CD, icd10_type from PBT_OPD_ICD10D where op_vt_no='+
        QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
        QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and op_asgn_date=')+
        QtdBDMY_WO_TIME(cds_search.FieldByName('op_asgn_date'), ' and op_asgn_no=')+
        QtdStr(cds_search.FieldByName('op_asgn_no'), ' and pb_cmp_cd=''')+
        user.pb_cmp+'''';
      cds_icd10d.Data := cds_icd10h.DataRequest(cds_icd10d.CommandText);
      i := 2;
      cds_icd10d.Filter := 'icd10_type=1';
      cds_icd10d.Filtered := true;
      ICD10_Dise[1].Text := cds_icd10d.FieldByName('ICD10_DIAG_CD').AsString;
      cds_icd10d.Filter := 'icd10_type<>1 and icd10_type<>6';
      while not cds_icd10d.Eof do
      begin
        ICD10_Dise[i].Text := cds_icd10d.FieldByName('ICD10_DIAG_CD').AsString;
        ICD10_type[i].Text := cds_icd10d.FieldByName('icd10_type').AsString;
        i := i+1;
        cds_icd10d.Next;
      end;
      cds_icd10d.Filter := 'icd10_type=6';
      i := 9;
      while not cds_icd10d.Eof do
      begin
        ICD10_Dise[i].Text := cds_icd10d.FieldByName('ICD10_DIAG_CD').AsString;
        //ICD10_type[i].Text := cds_icd10d.FieldByName('icd10_type').AsString;
        i := i+1;
        cds_icd10d.Next;
      end;

      cds_icd9.CommandText := 'select op_hn, op_vt_date, op_vt_no, op_asgn_date, '+
        'op_asgn_no, ICD9_DIAG_CD, icd9_dr_cd from PBT_OPD_ICD9 where op_vt_no='+
        QtdStr(cds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
        QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and op_asgn_date=')+
        QtdBDMY_WO_TIME(cds_search.FieldByName('op_asgn_date'), ' and op_asgn_no=')+
        QtdStr(cds_search.FieldByName('op_asgn_no'), ' and pb_cmp_cd=''')+
        user.pb_cmp+'''';

      cds_icd9.Data := cds_icd9.DataRequest(cds_icd9.CommandText);
      i := 1;
      while not cds_icd9.Eof do
      begin
        ICD9_CD[i].Text := cds_icd9.FieldByName('ICD9_DIAG_CD').AsString;
        ICD9_DOC[i].Text := cds_icd9.FieldByName('icd9_dr_cd').AsString;
        i := i+1;
        cds_icd9.Next;
      end;
      DisableControl(cxTabSheet1, 1);
      DisableControl(cxTabSheet1, 2);
      DisableControl(cxTabSheet1, 3);
      ac_save.Enabled := false;
      ac_cancel.Enabled := false;
      ac_del.Enabled := true;
      ac_edit.Enabled := true;
      //DBState :=
    end
    else
    begin
      ac_save.Enabled := true;
      ac_cancel.Enabled := false;
      ac_del.Enabled := false;
      ac_edit.Enabled := false;
      EnableControl(cxTabSheet1, 1);
      EnableControl(cxTabSheet1, 2);
      EnableControl(cxTabSheet1, 3);
      ce_asgn.Value := cds_search.FieldByName('op_asgn_no').AsInteger;
      ce_vn.Value := cds_search.FieldByName('op_vt_no').AsInteger;
      e_ptname.Text := cds_search.FieldByName('ptname').AsString;
      be_doc_cd.Text := cds_search.FieldByName('dr_cd').AsString;
      be_doc_cd.SetFocus;
      DBState := dbInsert;
    end;
  end;
end;
}

procedure TFrmICD109OPD.FormCreate(Sender: TObject);
begin

  DisableControl(cxTabSheet1, 1);
  DisableControl(cxTabSheet1, 2);
  DisableControl(cxGroupBox1, 1);
  ICD10_Dise[1] := be_dise_cd1;
  ICD10_Dise[2] := be_dise_cd2;
  ICD10_Dise[3] := be_dise_cd3;
  ICD10_Dise[4] := be_dise_cd4;
  ICD10_Dise[5] := be_dise_cd5;
  ICD10_Dise[6] := be_dise_cd6;
  ICD10_Dise[7] := be_dise_cd7;
  ICD10_Dise[8] := be_dise_cd8;
  ICD10_Dise[9] := be_dise_cd9;
  ICD10_Dise[10] := be_dise_cd10;

  ICD10_Dise1[1] := e_dise_d1;
  ICD10_Dise1[2] := e_dise_d2;
  ICD10_Dise1[3] := e_dise_d3;
  ICD10_Dise1[4] := e_dise_d4;
  ICD10_Dise1[5] := e_dise_d5;
  ICD10_Dise1[6] := e_dise_d6;
  ICD10_Dise1[7] := e_dise_d7;
  ICD10_Dise1[8] := e_dise_d8;
  ICD10_Dise1[9] := e_dise_d9;
  ICD10_Dise1[10] := e_dise_d10;

  ICD10_DD[1] := e_dise_des1;
  ICD10_DD[2] := e_dise_des2;
  ICD10_DD[3] := e_dise_des3;
  ICD10_DD[4] := e_dise_des4;
  ICD10_DD[5] := e_dise_des5;
  ICD10_DD[6] := e_dise_des6;
  ICD10_DD[7] := e_dise_des7;
  ICD10_DD[8] := e_dise_des8;
  ICD10_DD[9] := e_dise_des9;
  ICD10_DD[10] := e_dise_des10;

  ICD10_type[1] := ce_type_cd1;
  ICD10_type[2] := ce_type_cd2;
  ICD10_type[3] := ce_type_cd3;
  ICD10_type[4] := ce_type_cd4;
  ICD10_type[5] := ce_type_cd5;
  ICD10_type[6] := ce_type_cd6;
  ICD10_type[7] := ce_type_cd7;
  ICD10_type[8] := ce_type_cd8;

  ICD10_des[1] := ce_type_des1;
  ICD10_des[2] := ce_type_des2;
  ICD10_des[3] := ce_type_des3;
  ICD10_des[4] := ce_type_des4;
  ICD10_des[5] := ce_type_des5;
  ICD10_des[6] := ce_type_des6;
  ICD10_des[7] := ce_type_des7;
  ICD10_des[8] := ce_type_des8;

  ICD9_CD[1] := be_or_cd1;
  ICD9_CD[2] := be_or_cd2;
  ICD9_CD[3] := be_or_cd3;

  ICD9_DD[1] := e_or_des1;
  ICD9_DD[2] := e_or_des2;
  ICD9_DD[3] := e_or_des3;

  ICD9_DOC[1] := be_doc_cd1;
  ICD9_DOC[2] := be_doc_cd2;
  ICD9_DOC[3] := be_doc_cd3;

  ICD10_disc_old[1] := e_chronic_disease_cd1;
  ICD10_disc_old[2] := e_chronic_disease_cd2;
  ICD10_disc_old[3] := e_chronic_disease_cd3;
  ICD10_disc_old[4] := e_chronic_disease_cd4;
  ICD10_disc_old[5] := e_chronic_disease_cd5;
  ICD10_disc_old[6] := e_chronic_disease_cd6;

  ICD10_disc_old_date[1] := de_chronic_disease1;
  ICD10_disc_old_date[2] := de_chronic_disease2;
  ICD10_disc_old_date[3] := de_chronic_disease3;
  ICD10_disc_old_date[4] := de_chronic_disease4;
  ICD10_disc_old_date[5] := de_chronic_disease5;
  ICD10_disc_old_date[6] := de_chronic_disease6;

  DBState := dbNone;
  //ServerDateTime := GetDateTimeFromServer(dm_master.socket_conn);
  ServerDateTime := dm_master.GetDateTime;
  de_todate.date := ServerDateTime;
  de_date.Date := IncDay(de_todate.date, -se_between.value);
  be_doc_cd.HISProperties.CommandDef := 'em_cmp_cd='''+user.pb_cmp_cd+'''';
  be_doc_cd1.HISProperties.CommandDef := 'em_cmp_cd='''+user.pb_cmp_cd+'''';
  be_doc_cd2.HISProperties.CommandDef := 'em_cmp_cd='''+user.pb_cmp_cd+'''';
  be_doc_cd3.HISProperties.CommandDef := 'em_cmp_cd='''+user.pb_cmp_cd+'''';
  //de_date.Date := GetDateTimeFromServer(dm_master.socket_conn);
  //ServerDateTime := de_date.Date;
  cds_icd10Chornic.CommandText := 'SELECT pb_icd10_cd FROM PBT_OPD_ICD10D_GROUP';
  cds_icd10Chornic.Open;
end;

procedure TFrmICD109OPD.GetChornic;
var
  i, j, ix, iz : integer;

begin
// เพื่ม 29-08-2565
  for i:=1 to 8 do
  begin
    ICD10_Dise_Chornic[i] := '';
  end;

  ix := 1;
  for i:=1 to 8 do
  begin
    if trim(ICD10_Dise[i].Text)<>'' then
    begin
      cds_icd10Chornic.Filtered := false;
      cds_icd10Chornic.Filter := 'pb_icd10_cd='''+ Trim(ICD10_Dise[i].Text)+'''';
      cds_icd10Chornic.Filtered := true;
      if (cds_icd10Chornic.FieldByName('pb_icd10_cd').AsString<>'') then
      begin
        ICD10_Dise_Chornic[ix] := cds_icd10Chornic.FieldByName('pb_icd10_cd').AsString;
        //ICD10_disc_old[iz].Text := cds_icd10Chornic.FieldByName('pb_icd10_cd').AsString;
        //inc(iz);
        inc(ix);
      end;
    end;
  end;

  for I := 1 to 6 do
  begin
    for j := 1 to 8 do
    begin
      if trim(ICD10_disc_old[i].Text)=ICD10_Dise_Chornic[j] then
      begin
        ICD10_Dise_Chornic[j] := '';
      end;
    end;
  end;

  iz := 1;
  for I := 1 to 6 do
  begin
    if trim(ICD10_disc_old[i].Text)<>'' then
    begin
      inc(iz)
    end;
  end;

  for I := iz to 6 do
  begin
    for j := 1 to 6 do
    begin
      if ICD10_Dise_Chornic[j]<>'' then
      begin
        ICD10_disc_old[i].Text := ICD10_Dise_Chornic[j];
        ICD10_disc_old_date[i].Date := gv_date;
        ICD10_Dise_Chornic[j] := '';
      end;
    end;
  end;

end;

procedure TFrmICD109OPD.b_rigth_sideClick(Sender: TObject);
begin
  GetChornic;
end;

procedure TFrmICD109OPD.ac_saveExecute(Sender: TObject);
var
  i: integer;
  F: boolean;
  S, D1, D2, D3, D4, D5, D6: string;
  OrderID: integer;
  ix: integer;
begin

  {if (trim(e_chronic_disease_cd1.Text)='') and
    (trim(de_chronic_disease1.Text)<>'') then
  begin
    e_chronic_disease_cd1.SetFocus;
    MessageDlg('ต้องระบุโรคเรื้อ', mtError, [mbOK], 0);
    exit;
  end;
  }

  GetChornic;
  b_fillClick(nil);

  if (trim(be_dise_cd1.Text)='') then
  begin
    MessageDlg('ต้องบันทึกโรคหลักก่อน', mtError, [mbOK], 0);
    exit;
  end;

  if (be_dise_cd1.Text<>'') and (e_dise_des1.Text='') then
  begin
    be_dise_cd1.SetFocus;
    MessageDlg('ไม่มีรหัส', mtError, [mbOK], 0);
    exit;
  end;
  if (be_dise_cd2.Text<>'') and (e_dise_des2.Text='') then
  begin
    be_dise_cd2.SetFocus;
    MessageDlg('ไม่มีรหัส', mtError, [mbOK], 0);
    exit;
  end;
  if (be_dise_cd3.Text<>'') and (e_dise_des3.Text='') then
  begin
    be_dise_cd3.SetFocus;
    MessageDlg('ไม่มีรหัส', mtError, [mbOK], 0);
    exit;
  end;
  if (be_dise_cd4.Text<>'') and (e_dise_des4.Text='') then
  begin
    be_dise_cd4.SetFocus;
    MessageDlg('ไม่มีรหัส', mtError, [mbOK], 0);
    exit;
  end;
  if (be_dise_cd5.Text<>'') and (e_dise_des5.Text='') then
  begin
    be_dise_cd5.SetFocus;
    MessageDlg('ไม่มีรหัส', mtError, [mbOK], 0);
    exit;
  end;
  if (be_dise_cd6.Text<>'') and (e_dise_des6.Text='') then
  begin
    be_dise_cd6.SetFocus;
    MessageDlg('ไม่มีรหัส', mtError, [mbOK], 0);
    exit;
  end;

  if (be_dise_cd7.Text<>'') and (e_dise_des7.Text='') then
  begin
    be_dise_cd7.SetFocus;
    MessageDlg('ไม่มีรหัส', mtError, [mbOK], 0);
    exit;
  end;

  if (be_dise_cd8.Text<>'') and (e_dise_des8.Text='') then
  begin
    be_dise_cd8.SetFocus;
    MessageDlg('ไม่มีรหัส', mtError, [mbOK], 0);
    exit;
  end;

  if (be_dise_cd9.Text<>'') and (e_dise_des9.Text='') then
  begin
    be_dise_cd9.SetFocus;
    MessageDlg('ไม่มีรหัส', mtError, [mbOK], 0);
    exit;
  end;

  if (be_dise_cd10.Text<>'') and (e_dise_des10.Text='') then
  begin
    be_dise_cd10.SetFocus;
    MessageDlg('ไม่มีรหัส', mtError, [mbOK], 0);
    exit;
  end;

  if (trim(e_chronic_disease_cd1.Text)<>'') and
    (trim(de_chronic_disease1.Text)='') then
  begin
    de_chronic_disease1.SetFocus;
    MessageDlg('ต้องระบุวันที่โรคเรื้อ', mtError, [mbOK], 0);
    exit;
  end;

  if (trim(e_chronic_disease_cd2.Text)<>'') and
    (trim(de_chronic_disease2.Text)='') then
  begin
    de_chronic_disease2.SetFocus;
    MessageDlg('ต้องระบุวันที่โรคเรื้อ', mtError, [mbOK], 0);
    exit;
  end;

  if (trim(e_chronic_disease_cd3.Text)<>'') and
    (trim(de_chronic_disease3.Text)='') then
  begin
    de_chronic_disease3.SetFocus;
    MessageDlg('ต้องระบุวันที่โรคเรื้อ', mtError, [mbOK], 0);
    exit;
  end;

  if (trim(e_chronic_disease_cd4.Text)<>'') and
    (trim(de_chronic_disease4.Text)='') then
  begin
    de_chronic_disease4.SetFocus;
    MessageDlg('ต้องระบุวันที่โรคเรื้อ', mtError, [mbOK], 0);
    exit;
  end;

  if (trim(e_chronic_disease_cd5.Text)<>'') and
    (trim(de_chronic_disease5.Text)='') then
  begin
    de_chronic_disease5.SetFocus;
    MessageDlg('ต้องระบุวันที่โรคเรื้อ', mtError, [mbOK], 0);
    exit;
  end;

  if (trim(e_chronic_disease_cd6.Text)<>'') and
    (trim(de_chronic_disease6.Text)='') then
  begin
    de_chronic_disease6.SetFocus;
    MessageDlg('ต้องระบุวันที่โรคเรื้อ', mtError, [mbOK], 0);
    exit;
  end;

  if trim(be_doc_cd.Text)='' then
  begin
    MessageDlg('ต้องบันทึกรหัสแพทย์ก่อน', mtWarning, [mbOK], 0);
    be_doc_cd.SetFocus;
    exit;
  end;

  for i:=1 to 8 do
  begin
    if trim(ICD10_Dise[i].Text)<>'' then
      if (ICD10_Dise[i].Text[1]='S') or (ICD10_Dise[i].Text[1]='T') then
      begin
        if trim(ICD10_Dise[9].Text)='' then
        begin
          MessageDlg('ต้องระบุสาเหตุการบาดเจ็บภายนอก', mtWarning, [mbOK], 0);
          exit;
        end;
      end;
  end;

//  // เพื่ม 29-08-2565
//  for i:=1 to 8 do
//  begin
//    ICD10_Dise_Chornic[i] := '';
//  end;
//  ix := 1;
//  for i:=1 to 8 do
//  begin
//    if trim(ICD10_Dise[i].Text)<>'' then
//    begin
//      cds_icd10Chornic.Filtered := false;
//      cds_icd10Chornic.Filter := 'pb_icd10_cd='''+ Trim(ICD10_Dise[i].Text)+'''';
//      cds_icd10Chornic.Filtered := true;
//      if (cds_icd10Chornic.FieldByName('pb_icd10_cd').AsString<>'') then
//      begin
//        ICD10_Dise_Chornic[ix] := cds_icd10Chornic.FieldByName('pb_icd10_cd').AsString;
//        inc(ix);
//      end;
//    end;
//  end;
//
//
//  i := 1;
//  while ((trim(ICD10_disc_old[i].Text) <> '') and (i=5)) do
//  begin
//    inc(i)
//  end;

  for i:=1 to 8 do
  begin
    if trim(ICD10_Dise[i].Text)<>'' then
      if trim(ICD10_des[i].Text)='' then
      begin
        MessageDlg('รหัสไม่มีในระบบ', mtWarning, [mbOK], 0);
        exit;
      end;
  end;

  if be_dise_cd9.Text='' then
  begin

  end;

  if DBState = dbEdit then
  begin
    S := 'delete from PBT_OPD_ICD10D where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and OP_HN=')+QtdStr(e_hn.Text, ' and op_vt_date=')+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and op_vt_no=')+
       QtdStr(round(ce_vn.Value), ' and OP_ASGN_DATE=')+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_ASGN_DATE'), ' and OP_ASGN_NO=')+QtdStr(cds_search.FieldByName('OP_ASGN_NO'), '');
    try
      cds_update.DataRequest(S);
    except
    end;
    S := 'delete from PBT_OPD_ICD9 where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and OP_HN=')+QtdStr(e_hn.Text, ' and op_vt_date=')+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and op_vt_no=')+
       QtdStr(round(ce_vn.Value), ' and OP_ASGN_DATE=')+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_ASGN_DATE'), ' and OP_ASGN_NO=')+QtdStr(cds_search.FieldByName('OP_ASGN_NO'), '');
    try
      cds_update.DataRequest(S);
    except
    end;

    S := 'delete from PBT_OPD_ICD10H where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and OP_HN=')+QtdStr(e_hn.Text, ' and op_vt_date=')+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and op_vt_no=')+
       QtdStr(round(ce_vn.Value), ' and OP_ASGN_DATE=')+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_ASGN_DATE'), ' and OP_ASGN_NO=')+QtdStr(cds_search.FieldByName('OP_ASGN_NO'), '');
    try
      cds_update.DataRequest(S);
    except
    end;
   // PB_CMP_CD='+QtdStr(user.pb_user)+' and OP_HN='+
     // QtdStr(e_hn.Text)+' and OP_VT_NO='+QtdStr('')

  end;

  if trim(e_chronic_disease_cd1.Text)='' then
  begin
    S := 'insert into PBT_OPD_ICD10H ('+
       'PB_CMP_CD, OP_HN, OP_VT_DATE, '+
       'OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, '+
       'ICD10_DR_CD, PB_USER_CREATE, PB_USER_LAST, '+
       'PB_USER_NOW, OP_ICD9_SERVPRIC) values ('+
       QtdStr(user.pb_cmp_cd)+QtdStr(e_hn.Text)+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'))+
       QtdStr(ce_vn.Value)+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_ASGN_DATE'))+QtdStr(cds_search.FieldByName('OP_ASGN_NO'))+
       QtdStr(be_doc_cd.Text)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+
       QtdStr(user.pb_user_cd)+QtdStr(ce_servpric.Value, 12, 2, ')');
    cds_update.DataRequest(S);
  end
  else
  begin

    D1 := 'null';
    D2 := 'null';
    D3 := 'null';
    D4 := 'null';
    D5 := 'null';
    D6 := 'null';

    if e_chronic_disease_cd1.Text<>'' then
    begin    
      D1 := FormatDateTime('yyyy-mm-dd 00:00:00', de_chronic_disease1.Date);
      D1 := ''''+D1+'''';
    end;

    if e_chronic_disease_cd2.Text<>'' then
    begin
      D2 := FormatDateTime('yyyy-mm-dd 00:00:00', de_chronic_disease2.Date);
      D2 := ''''+D2+'''';
    end;

    if e_chronic_disease_cd3.Text<>'' then
    begin
      D3 := FormatDateTime('yyyy-mm-dd 00:00:00', de_chronic_disease3.Date);
      D3 := ''''+D3+'''';
    end;

    if e_chronic_disease_cd4.Text<>'' then
    begin
      D4 := FormatDateTime('yyyy-mm-dd 00:00:00', de_chronic_disease4.Date);
      D4 := ''''+D4+'''';
    end;

    if e_chronic_disease_cd5.Text<>'' then
    begin
      D5 := FormatDateTime('yyyy-mm-dd 00:00:00', de_chronic_disease5.Date);
      D5 := ''''+D5+'''';
    end;

    if e_chronic_disease_cd6.Text<>'' then
    begin
      D6 := FormatDateTime('yyyy-mm-dd 00:00:00', de_chronic_disease6.Date);
      D6 := ''''+D6+'''';
    end;

    S := 'insert into PBT_OPD_ICD10H ('+
         'PB_CMP_CD, OP_HN, OP_VT_DATE, '+
         'OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, '+
         'ICD10_DR_CD, PB_USER_CREATE, PB_USER_LAST, '+
         'PB_USER_NOW, PB_CHRONIC_DISEASE, PB_DISEASE_DATE, PB_NOTE, '+
         'PB_CHRONIC_DISEASE1, PB_DISEASE_DATE1, PB_NOTE1, '+
         'PB_CHRONIC_DISEASE2, PB_DISEASE_DATE2, PB_NOTE2, '+
         'PB_CHRONIC_DISEASE3, PB_DISEASE_DATE3, PB_NOTE3, '+
         'PB_CHRONIC_DISEASE4, PB_DISEASE_DATE4, PB_NOTE4, '+
         'PB_CHRONIC_DISEASE5, PB_DISEASE_DATE5, PB_NOTE5, '+
         'OP_ICD9_SERVPRIC '+
         ') values ('+
         QtdStr(user.pb_cmp_cd)+QtdStr(e_hn.Text)+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'))+
         QtdStr(ce_vn.Value)+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_ASGN_DATE'))+QtdStr(cds_search.FieldByName('OP_ASGN_NO'))+
         QtdStr(be_doc_cd.Text)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+
         QtdStr(user.pb_user_cd)+
         QtdStr(e_chronic_disease_cd1.Text)+D1+', '+QtdStr(e_note1.Text)+
         QtdStr(e_chronic_disease_cd2.Text)+D2+', '+QtdStr(e_note2.Text)+
         QtdStr(e_chronic_disease_cd3.Text)+D3+', '+QtdStr(e_note3.Text)+
         QtdStr(e_chronic_disease_cd4.Text)+D4+', '+QtdStr(e_note4.Text)+
         QtdStr(e_chronic_disease_cd5.Text)+D5+', '+QtdStr(e_note5.Text)+
         QtdStr(e_chronic_disease_cd6.Text)+D6+', '+QtdStr(e_note6.Text)+
         QtdStr(ce_servpric.Value, 12, 2, ')');
    cds_update.DataRequest(S);
  end;

  F := true;     
  i := 1;
  orderid := 1;
  while F do
  begin
    if trim(ICD10_Dise[i].Text)<>'' then
    begin
      S := 'insert into PBT_OPD_ICD10D ('+
           'PB_CMP_CD, OP_HN, OP_VT_DATE, '+
           'OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, '+
           'ICD10_DIAG_CD, ICD10_TYPE, ICD10_DIAG_DES, ID) values ('+
           QtdStr(user.pb_cmp_cd)+QtdStr(e_hn.Text)+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'))+
           QtdStr(ce_vn.Value)+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_ASGN_DATE'))+QtdStr(cds_search.FieldByName('OP_ASGN_NO'))+
           QtdStr(ICD10_Dise[i].Text)+QtdStr(Round(ICD10_type[i].Value))+QtdStr(ICD10_Dise1[i].Text)+QtdStr(OrderID, ')');
      cds_update.DataRequest(S);
      inc(orderid);
    end
    else
    begin
      F := false;
    end;
    i := i+1;
    if i=9 then
      F := false;
  end;

  F := true;
  i := 9;
  while F do
  begin
    if trim(ICD10_Dise[i].Text)<>'' then
    begin
      S := 'insert into PBT_OPD_ICD10D ('+
           'PB_CMP_CD, OP_HN, OP_VT_DATE, '+
           'OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, '+
           'ICD10_DIAG_CD, ICD10_TYPE, ICD10_DIAG_DES, ID) values ('+
           QtdStr(user.pb_cmp_cd)+QtdStr(e_hn.Text)+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'))+
           QtdStr(ce_vn.Value)+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_ASGN_DATE'))+QtdStr(cds_search.FieldByName('OP_ASGN_NO'))+
           QtdStr(ICD10_Dise[i].Text)+QtdStr(4)+QtdStr(ICD10_Dise1[i].Text)+QtdStr(OrderID, ')');
      cds_update.DataRequest(S);
      inc(orderid);
    end
    else
    begin
      F := false;
    end;
    i := i+1;
    if i=11 then
      F := false;
  end;

  F := true;     
  i := 1;
  while F do
  begin
    if trim(ICD9_CD[i].Text)<>'' then
    begin
      S := 'insert into PBT_OPD_ICD9('+
           'PB_CMP_CD, OP_HN, OP_VT_DATE, '+
           'OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, '+
           'ICD9_DIAG_CD, ICD9_DR_CD) values ('+
           QtdStr(user.pb_cmp_cd)+QtdStr(e_hn.Text)+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'))+
           QtdStr(ce_vn.Value)+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_ASGN_DATE'))+QtdStr(cds_search.FieldByName('OP_ASGN_NO'))+
           QtdStr(ICD9_CD[i].Text)+QtdStr(ICD9_DOC[i].text, ')');
      cds_update.DataRequest(S);
    end
    else
    begin
      F := false;
    end;

    i := i+1;
    if i=4 then
      F := false;
  end;

  DBState := dbNone;

  try
    s := 'update opt_assign set '
      +'op_dx = '''+e_dise_d1.text+''', '
      +'op_dx2 = '''+e_dise_d2.text+''', '
      +'op_dx3 = '''+e_dise_d3.text+''', '
      +'op_dx4 = '''+e_dise_d4.text+''', '
      +'op_dx5 = '''+e_dise_d5.text+''' '
      +'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and OP_HN=')+QtdStr(e_hn.Text, ' and op_vt_date=')+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and op_vt_no=')+
         QtdStr(round(ce_vn.Value), ' and OP_ASGN_DATE=')+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_ASGN_DATE'), ' and OP_ASGN_NO=')+QtdStr(cds_search.FieldByName('OP_ASGN_NO'), '');
    cds_update.DataRequest(s);

    s := 'update opt_assign_extend set '
      +'op_dx6 = '''+e_dise_d6.text+''', '
      +'op_dx7 = '''+e_dise_d7.text+''', '
      +'op_dx8 = '''+e_dise_d8.text+''' '
      +'where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and OP_HN=')+QtdStr(e_hn.Text, ' and op_vt_date=')+QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and op_vt_no=')+
         QtdStr(round(ce_vn.Value), ' and OP_ASGN_DATE=')+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_ASGN_DATE'), ' and OP_ASGN_NO=')+QtdStr(cds_search.FieldByName('OP_ASGN_NO'), '');
    cds_update.DataRequest(s);
  except

  end;


//  ส่งเข้า emr
  if PostEmr(User.pb_cmp_cd, FormatFloat('0',ce_vn.Value),
    FormatDateTime('yyyy-mm-dd',cds_search.FieldByName('op_vt_date').AsDateTime),
      FormatDateTime('yyyy-mm-dd',cds_search.FieldByName('OP_ASGN_DATE').AsDateTime),
        cds_search.FieldByName('OP_ASGN_NO').AsString,
          e_hn.Text, be_doc_cd.Text, user.pb_user_cd) = 'false' then
//  begin
    ShowMessage('hn นี้ต้องใช้ระบบ scan เอกสารแบบเดิม')
//  end
  else
    ShowMessage('Gennerate EMR อัตโนมัติ เรียบร้อยแล้ว');

  ac_del.Enabled := true;
  ac_cancel.Enabled := false;
  ac_save.Enabled := false;
  ac_edit.Enabled := true;
  b_fill.Enabled := false;
  b_fillx.Enabled := false;
  b_rigth_side.Enabled := false;
  l_user.Caption := user.pb_user_cd;

  DisableControl(cxTabSheet1, 1);
  DisableControl(cxTabSheet1, 2);
  DisableControl(cxGroupBox1, 1);
  //DisableControl(cxTabSheet1, 3);
  if ImageOPDURL.Enable then
  begin
//    GenerateReport;
    //if True then
    //Print;
  end;
end;

//function TFrmICD109OPD.PostExample(companyId, visitNo, visitDate, assignDate, assignNo, ghn, doctorId, userId:string): string;
function TFrmICD109OPD.PostEmr(companyId, visitNo, visitDate, assignDate, assignNo, ghn, doctorId, userId:string): string;
var
  Response: String;
  HTTPClient: TidHTTP;
  wMsg: string;
  xjson: iSuperObject;
  xdata: string;
begin
  HTTPClient := TIdHTTP.Create;
//  wMsg := 'http://192.168.30.30/kntopdservicetest/api/opd/PostGenerateVisitSlip?companyId='+companyId+'&visitDate='+visitDate+'&visitNo='+visitNo+'&assignDate='+assignDate+'&assignNo='+assignNo+'&ghn='+ghn+'&doctorId='+doctorId+'&userId='+userId+'';
  wMsg := 'http://192.168.30.99:10271/api/visitslip/PostGenerateVisitSlip?companyId='+companyId+'&visitDate='+visitDate+'&visitNo='+visitNo+'&assignDate='+assignDate+'&assignNo='+assignNo+'&ghn='+ghn+'&doctorId='+doctorId+'&userId='+userId+'';
  try
    Result := HTTPClient.Get(wMsg);
  finally
    HTTPClient.Free;
  end;

  xjson := SO(Result); // shorthand
        // or equal:  JSON := TSuperObject.ParseString('{"data":{"results":[{"Branch":"ACCT590003"}]}}');

  xdata := xjson.S['Result.ResultData'];

  Result := xdata;

//  if xjson.S['Result'] = 'false' then
//    ShowMessage(xjson.S['ResultReason']);
end;

function TFrmICD109OPD.PostExample(companyId, visitNo, visitDate, assignDate, assignNo, ghn, doctorId, userId:string): string;
var S: TStringList;
   M: TStream;
   lHTTP: TIdHTTP;
   xValue: string;
begin
 S := TStringList.Create;
 M := TMemoryStream.Create;
 lHTTP := TIdHTTP.Create;
 IdHTTP1.HandleRedirects := true;

 try
//   S.Add('companyId= '+companyId+'');
//   S.Add('visitDate= '+visitDate+'');
//   S.Add('visitNo= '+visitNo+'');
//   S.Add('assignDate= '+assignDate+'');
//   S.Add('assignNo= '+assignNo+'');
//   S.Add('ghn= '+ghn+'');
//   S.Add('doctorId= '+doctorId+'');
//   S.Add('userId= '+userId+'');

   xValue := '?companyId='+companyId+'&visitDate='+visitDate+'&visitNo='+visitNo+'&assignDate='+assignDate+'&assignNo='+assignNo+'&ghn='+ghn+'&doctorId='+doctorId+'&userId='+userId+'';
   S.Values['PostGenerateVisitSlip'] := xValue;

   lHTTP.Post('http://192.168.30.99:10273/api/opd/PostGenerateVisitSlip', S, M);

   result := (Format('Response Code: %d', [lHTTP.ResponseCode]));
   result := result+' '+(Format('Response Text: %s', [lHTTP.ResponseText]));

   M.Position := 0;
   S.LoadFromStream(M);
   //Memo1.Lines.AddStrings(S);
 finally
   S.Free;
   M.Free;
   lHTTP.Free;
 end;
end;

//function TFrmICD109OPD.PostExample(companyId, visitNo, visitDate, assignDate, assignNo, ghn, doctorId, userId:string): string;
//var S: TStringList;
//   M: TStream;
//begin
// S := TStringList.Create;
// M := TMemoryStream.Create;
// try
//   S.Values['companyId'] := companyId;
//   S.Values['visitDate'] := visitDate;
//   S.Values['visitNo'] := visitNo;
//   S.Values['assignDate'] := assignDate;
//   S.Values['assignNo'] := assignNo;
//   S.Values['ghn'] := ghn;
//   S.Values['doctorId'] := doctorId;
//   S.Values['userId'] := userId;
//
////   IdHTTP1.IOHandler := IdSSLIOHandlerSocketOpenSSL1;
////   IdHTTP1.Request.ContentType := 'application/x-www-form-urlencoded';
////   IdHTTP1.Post('https://kntopdservice.kluaynamthai.co.th/api/opd/PostGenerateVisitSlip?companyId='+companyId+
////     '&visitDate='+visitDate+'&visitNo='+visitNo+'&assignDate='+assignDate+'&assignNo='+assignNo+'&ghn='+ghn+
////     '&doctorId='+doctorId+'&userId='+userId+'', S, M);
//
//   IdHTTP1.IOHandler := IdSSLIOHandlerSocketOpenSSL1;
////   IdSSLIOHandlerSocketOpenSSL1(HTTPS.IOHandler).SSLOptions.Method := sslvSSLv3;
//   IdHTTP1.Request.ContentType := 'application/x-www-form-urlencoded';
//   IdHTTP1.Post('http://192.168.30.99:10273/api/opd/PostGenerateVisitSlip?', S, M);
//   result := (Format('Response Code: %d', [IdHTTP1.ResponseCode]));
//   result := result+' '+(Format('Response Text: %s', [IdHTTP1.ResponseText]));
//
//   M.Position := 0;
//   S.LoadFromStream(M);
//   //Memo1.Lines.AddStrings(S);
// finally
//   S.Free;
//   M.Free;
// end;
//end;

procedure TFrmICD109OPD.Print;
var
  Design: string;
begin
  Design := 'N';
  if MainFrm.bb_option.Down then
    Design := 'Y';
  GenReportFinal(dm_master.socket_conn,
            PWideChar(user.pb_cmp_cd),
            cds_search.FieldByName('OP_VT_DATE').Value,
            cds_search.FieldByName('OP_ASGN_DATE').Value,
            cds_search.FieldByName('OP_VT_NO').Value,
            cds_search.FieldByName('OP_ASGN_NO').Value,
            PWideChar(Design),
            false);
end;

procedure TFrmICD109OPD.GenerateReport;
var
  Design: string;
begin
  Design := 'N';
  if MainFrm.bb_option.Down then
    Design := 'Y';
  GenareateReportToServerFinal(PWideChar(ImageOPDURL.ImageURI),
                            dm_master.socket_conn,
                            PWideChar(user.pb_cmp_cd),
                            PWideChar(cds_search.FieldByName('OP_HN').asString),
                            cds_search.FieldByName('OP_VT_DATE').Value,
                            cds_search.FieldByName('OP_ASGN_DATE').Value,
                            cds_search.FieldByName('OP_VT_NO').Value,
                            cds_search.FieldByName('OP_ASGN_NO').Value,
                            PWideChar(Design),
                            8{Type Id},
                            PWideChar(user.pb_user_cd),
                            false, DefaultHN.GeneratorPreview);
end;



procedure TFrmICD109OPD.geticd10cdAuto;
var
  x1, x2: integer;
begin
  if (be_dise_cd1.Text = '') and (e_dise_d1.Text <> '') then
  begin
    if pos('[', e_dise_d1.Text) > 0 then
    begin
      x1 := pos('[', e_dise_d1.Text)+1;
      x2 := pos(']', e_dise_d1.Text)-x1;
      be_dise_cd1.Text :=  copy(e_dise_d1.Text, x1, x2);

      if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', be_dise_cd1.Text, []) then
        e_dise_des1.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
      else
        e_dise_des1.Text := '';
    end;
  end;

  if (be_dise_cd2.Text = '') and (e_dise_d2.Text <> '') then
  begin
    if pos('[', e_dise_d2.Text) > 0 then
    begin
      x1 := pos('[', e_dise_d2.Text)+1;
      x2 := pos(']', e_dise_d2.Text)-x1;
      be_dise_cd2.Text :=  copy(e_dise_d2.Text, x1, x2);

      if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', be_dise_cd2.Text, []) then
        e_dise_des2.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
      else
        e_dise_des2.Text := '';
    end;
  end;

  if (be_dise_cd3.Text = '') and (e_dise_d3.Text <> '') then
  begin
    if pos('[', e_dise_d3.Text) > 0 then
    begin
      x1 := pos('[', e_dise_d3.Text)+1;
      x2 := pos(']', e_dise_d3.Text)-x1;
      be_dise_cd3.Text :=  copy(e_dise_d3.Text, x1, x2);

      if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', be_dise_cd3.Text, []) then
        e_dise_des3.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
      else
        e_dise_des3.Text := '';
    end;
  end;

  if (be_dise_cd4.Text = '') and (e_dise_d4.Text <> '') then
  begin
    if pos('[', e_dise_d4.Text) > 0 then
    begin
      x1 := pos('[', e_dise_d4.Text)+1;
      x2 := pos(']', e_dise_d4.Text)-x1;
      be_dise_cd4.Text :=  copy(e_dise_d4.Text, x1, x2);

      if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', be_dise_cd4.Text, []) then
        e_dise_des4.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
      else
        e_dise_des4.Text := '';
    end;
  end;

  if (be_dise_cd5.Text = '') and (e_dise_d5.Text <> '') then
  begin
    if pos('[', e_dise_d5.Text) > 0 then
    begin
      x1 := pos('[', e_dise_d5.Text)+1;
      x2 := pos(']', e_dise_d5.Text)-x1;
      be_dise_cd5.Text :=  copy(e_dise_d5.Text, x1, x2);

      if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', be_dise_cd5.Text, []) then
        e_dise_des5.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
      else
        e_dise_des5.Text := '';
    end;
  end;

  if (be_dise_cd6.Text = '') and (e_dise_d6.Text <> '') then
  begin
    if pos('[', e_dise_d6.Text) > 0 then
    begin
      x1 := pos('[', e_dise_d6.Text)+1;
      x2 := pos(']', e_dise_d6.Text)-x1;
      be_dise_cd6.Text :=  copy(e_dise_d6.Text, x1, x2);

      if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', be_dise_cd6.Text, []) then
        e_dise_des6.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
      else
        e_dise_des6.Text := '';
    end;
  end;

  if (be_dise_cd7.Text = '') and (e_dise_d7.Text <> '') then
  begin
    if pos('[', e_dise_d7.Text) > 0 then
    begin
      x1 := pos('[', e_dise_d7.Text)+1;
      x2 := pos(']', e_dise_d7.Text)-x1;
      be_dise_cd7.Text :=  copy(e_dise_d7.Text, x1, x2);

      if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', be_dise_cd7.Text, []) then
        e_dise_des7.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
      else
        e_dise_des7.Text := '';
    end;
  end;

  if (be_dise_cd8.Text = '') and (e_dise_d8.Text <> '') then
  begin
    if pos('[', e_dise_d8.Text) > 0 then
    begin
      x1 := pos('[', e_dise_d8.Text)+1;
      x2 := pos(']', e_dise_d8.Text)-x1;
      be_dise_cd8.Text :=  copy(e_dise_d8.Text, x1, x2);

      if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', be_dise_cd8.Text, []) then
        e_dise_des8.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
      else
        e_dise_des8.Text := '';
    end;
  end;
end;

procedure TFrmICD109OPD.ac_editExecute(Sender: TObject);
begin
  DBState := dbEdit;
  ac_del.Enabled := true;
  ac_cancel.Enabled := true;
  ac_save.Enabled := true;
  ac_edit.Enabled := false;
  b_fill.Enabled := true;
  b_fillx.Enabled := true;
  b_rigth_side.Enabled := true;
  EnableControl(cxTabSheet1, 1);
  EnableControl(cxTabSheet1, 2);
  EnableControl(cxGroupBox1, 1);
  //EnableControl(cxTabSheet1, 3);
  geticd10cdAuto;




end;

procedure TFrmICD109OPD.ac_cancelExecute(Sender: TObject);
begin
  DBState := dbNone;
  Gendb;
  //ac_searchExecute(nil);
  ac_edit.Enabled := true;
  ac_del.Enabled := false;
  ac_cancel.Enabled := false;
  ac_save.Enabled := false;
  b_fill.Enabled := false;
  b_fillx.Enabled := false;
  b_rigth_side.Enabled := false;
  DisableControl(cxTabSheet1, 1);
  DisableControl(cxTabSheet1, 2);
  DisableControl(cxGroupBox1, 1);
  //DisableControl(cxTabSheet1, 3);

end;

procedure TFrmICD109OPD.ce_type_cd2Exit(Sender: TObject);
begin
  if ICD10_type[2].Text='2' then
  begin
    ICD10_des[2].Text := 'โรคร่วม';
  end
  else
  if ICD10_type[2].Text='3' then
  begin
    ICD10_des[2].Text := 'โรคแทรก';
  end
  else
  begin
    ICD10_type[2].Text := '2';
    ICD10_des[2].Text := 'โรคร่วม';
  end;
end;

procedure TFrmICD109OPD.ce_type_cd3Exit(Sender: TObject);
begin
  if ICD10_type[3].Text='2' then
  begin
    ICD10_des[3].Text := 'โรคร่วม';
  end
  else
  if ICD10_type[3].Text='3' then
  begin
    ICD10_des[3].Text := 'โรคแทรก';
  end
  else
  begin
    ICD10_type[3].Text := '2';
    ICD10_des[3].Text := 'โรคร่วม';
  end;
end;

procedure TFrmICD109OPD.ce_type_cd4Exit(Sender: TObject);
begin
  if ICD10_type[4].Text='2' then
  begin
    ICD10_des[4].Text := 'โรคร่วม';
  end
  else
  if ICD10_type[4].Text='3' then
  begin
    ICD10_des[4].Text := 'โรคแทรก';
  end
  else
  begin
    ICD10_type[4].Text := '2';
    ICD10_des[4].Text := 'โรคร่วม';
  end;
end;

procedure TFrmICD109OPD.ce_type_cd6Exit(Sender: TObject);
begin
  if ICD10_type[6].Text='2' then
  begin
    ICD10_des[6].Text := 'โรคร่วม';
  end
  else
  if ICD10_type[6].Text='3' then
  begin
    ICD10_des[6].Text := 'โรคแทรก';
  end
  else
  begin
    ICD10_type[6].Text := '2';
    ICD10_des[6].Text := 'โรคร่วม';
  end;
end;

procedure TFrmICD109OPD.ce_type_cd2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(handle, Key, Shift);
end;

procedure TFrmICD109OPD.Fill;
var i, j: integer;
    c: Word;
    list, list1, list2 : TStringList;
begin
  try
    list := TStringList.Create;
    list.Duplicates := dupError;
    list1 := TStringList.Create;
    list1.Duplicates := dupError;
    list2 := TStringList.Create;
    list2.Duplicates := dupIgnore;
    i := 1;
    while (trim(ICD10_Dise[i].Text)<>'') do
    begin
      list.Add(ICD10_Dise[i].Text);
      i := i+1;
    end;

    i := 1;
    while (trim(ICD10_disc_old[i].Text)<>'') do
    begin
      list1.Add(ICD10_disc_old[i].Text);
      i := i+1;
    end;

    for I := 0 to list1.Count - 1 do
    begin
      for j := 0 to list.Count - 1 do
      begin
        if list1[i]=list[j] then
        begin
          list1[i] := ':'+list1[i];
          if ansipos(':', list[j])=0 then
          begin
            list[j] := ':'+list[j];
          end;
        end;
      end;
    end;

//    for I := 0 to list1.Count - 1 do
//    begin
//      for j := 0 to list.Count - 1 do
//      begin
//        if list1[i]<>list[j] then
//        begin
//          try
//            if (list2.IndexOf(list1[i])=-1) then
//              list2.Add(list1[i]);
//          except
//
//          end;
//        end
//        else if list1[i]=list[j] then
//        begin
//          list1[i] := ':'+list1[i];
//          list1[j] := ':'+list1[j];
//        end;
//      end;
//    end;


    for j := 0 to list1.Count - 1 do
    begin
      if i>8 then
        exit;
      if ansipos(':', list1[j])=0 then
      begin
        i := ICD10_Dise_index;
        ICD10_Dise[i].Text := list1[j];
        Icd10des(ICD10_Dise[i].Text, i);
      end;
    end;

  finally
    list.Free;
    list1.Free;
    list2.Free;
  end;

//  if (trim(e_chronic_disease_cd1.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd1.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;
//  if (trim(e_chronic_disease_cd2.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd2.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;
//  if (trim(e_chronic_disease_cd3.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd3.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;
//  if (trim(e_chronic_disease_cd4.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd4.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;
//  if (trim(e_chronic_disease_cd5.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd5.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;
//  if (trim(e_chronic_disease_cd6.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd6.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;

end;

procedure TFrmICD109OPD.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  cds_icd10Chornic.Close;
  Action := cafree;
end;

procedure TFrmICD109OPD.e_hnKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       ac_searchExecute(nil);
                       cxGrid1.SetFocus;
                     end;
        end;
end;

procedure TFrmICD109OPD.ce_assignKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       ac_searchExecute(nil);
                     end;
        end;
end;

procedure TFrmICD109OPD.Gendb;
var
  i, i2: integer;
  op_dx_Pos: Integer;
  st: TStringlist;
  strTest,strTemp:String;

procedure GetChronic;
begin
  cds_cronic.Close;
  cds_cronic.CommandText := 'select * from PBT_OPD_ICD10H where pb_chronic_disease<>'''' '+
    'and op_hn='+QtdStr(cds_search1.FieldByName('op_hn'), ' order by op_asgn_date desc FETCH FIRST 1 ROW ONLY');
  cds_cronic.Open;
  if (cds_cronic.FieldByName('PB_CHRONIC_DISEASE').IsNull) or
     (trim(cds_cronic.FieldByName('PB_CHRONIC_DISEASE').AsString)='') then
  begin
    e_chronic_disease_cd1.Text := '';
    de_chronic_disease1.Text := '';
    e_chronic_disease_des1.Text := '';
    e_note1.Text := '';
  end
  else
  begin
    e_chronic_disease_cd1.Text := cds_cronic.FieldByName('PB_CHRONIC_DISEASE').AsString;
    if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd1.Text, []) then
      e_chronic_disease_des1.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
    else
      e_chronic_disease_des1.Text := '';
    de_chronic_disease1.date := cds_cronic.FieldByName('PB_DISEASE_DATE').AsDateTime;
    e_note1.Text := cds_cronic.FieldByName('PB_NOTE').AsString;
  end;

  if (cds_cronic.FieldByName('PB_CHRONIC_DISEASE1').IsNull) or
     (trim(cds_cronic.FieldByName('PB_CHRONIC_DISEASE1').AsString)='') then
  begin
    e_chronic_disease_cd2.Text := '';
    de_chronic_disease2.Text := '';
    e_chronic_disease_des2.Text := '';
  end
  else
  begin
    e_chronic_disease_cd2.Text := cds_cronic.FieldByName('PB_CHRONIC_DISEASE1').AsString;
    if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd2.Text, []) then
      e_chronic_disease_des2.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
    else
      e_chronic_disease_des2.Text := '';
    de_chronic_disease2.date := cds_cronic.FieldByName('PB_DISEASE_DATE1').AsDateTime;
    e_note2.Text := cds_cronic.FieldByName('PB_NOTE1').AsString;
  end;

  if (cds_cronic.FieldByName('PB_CHRONIC_DISEASE2').IsNull) or
     (trim(cds_cronic.FieldByName('PB_CHRONIC_DISEASE2').AsString)='') then
  begin
    e_chronic_disease_cd3.Text := '';
    de_chronic_disease3.Text := '';
    e_chronic_disease_des3.Text := '';
  end
  else
  begin
    e_chronic_disease_cd3.Text := cds_cronic.FieldByName('PB_CHRONIC_DISEASE2').AsString;
    if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd3.Text, []) then
      e_chronic_disease_des3.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
    else
      e_chronic_disease_des3.Text := '';
    de_chronic_disease3.date := cds_cronic.FieldByName('PB_DISEASE_DATE2').AsDateTime;
    e_note3.Text := cds_cronic.FieldByName('PB_NOTE2').AsString;
  end;

  if (cds_cronic.FieldByName('PB_CHRONIC_DISEASE3').IsNull) or
     (trim(cds_cronic.FieldByName('PB_CHRONIC_DISEASE3').AsString)='') then
  begin
    e_chronic_disease_cd4.Text := '';
    de_chronic_disease4.Text := '';
    e_chronic_disease_des4.Text := '';
  end
  else
  begin
    e_chronic_disease_cd4.Text := cds_cronic.FieldByName('PB_CHRONIC_DISEASE3').AsString;
    if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd4.Text, []) then
      e_chronic_disease_des4.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
    else
      e_chronic_disease_des4.Text := '';
    de_chronic_disease4.date := cds_cronic.FieldByName('PB_DISEASE_DATE3').AsDateTime;
    e_note4.Text := cds_cronic.FieldByName('PB_NOTE3').AsString;
  end;

  if (cds_cronic.FieldByName('PB_CHRONIC_DISEASE4').IsNull) or
     (trim(cds_cronic.FieldByName('PB_CHRONIC_DISEASE4').AsString)='') then
  begin
    e_chronic_disease_cd5.Text := '';
    de_chronic_disease5.Text := '';
    e_chronic_disease_des5.Text := '';
  end
  else
  begin
    e_chronic_disease_cd5.Text := cds_cronic.FieldByName('PB_CHRONIC_DISEASE4').AsString;
    if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd5.Text, []) then
      e_chronic_disease_des5.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
    else
      e_chronic_disease_des5.Text := '';
    de_chronic_disease5.date := cds_cronic.FieldByName('PB_DISEASE_DATE4').AsDateTime;
    e_note5.Text := cds_cronic.FieldByName('PB_NOTE4').AsString;
  end;

  if (cds_cronic.FieldByName('PB_CHRONIC_DISEASE5').IsNull) or
     (trim(cds_cronic.FieldByName('PB_CHRONIC_DISEASE5').AsString)='') then
  begin
    e_chronic_disease_cd6.Text := '';
    de_chronic_disease6.Text := '';
    e_chronic_disease_des6.Text := '';
  end
  else
  begin
    e_chronic_disease_cd6.Text := cds_cronic.FieldByName('PB_CHRONIC_DISEASE5').AsString;
    if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd6.Text, []) then
      e_chronic_disease_des6.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
    else
      e_chronic_disease_des4.Text := '';
    de_chronic_disease6.date := cds_cronic.FieldByName('PB_DISEASE_DATE5').AsDateTime;
    e_note6.Text := cds_cronic.FieldByName('PB_NOTE5').AsString;
  end;
  cds_cronic.Close;
end;

begin
  SetPanalTextDef(cxTabSheet1, 2);
  SetPanalTextDef(cxTabSheet1, 1);
  for i:=2 to 8 do
  begin
    ICD10_type[i].Text := '2';
    ICD10_des[i].Text := 'โรคร่วม';
  end;

  //ICD10_disc_old_date[1].Properties.
  ICD10_disc_old_date[1].Text := '';
  ICD10_disc_old_date[2].Text := '';
  ICD10_disc_old_date[3].Text := '';
  ICD10_disc_old_date[4].Text := '';
  ICD10_disc_old_date[5].Text := '';
  ICD10_disc_old_date[6].Text := '';

  ICD10_disc_old[1].Text := '';
  ICD10_disc_old[2].Text := '';
  ICD10_disc_old[3].Text := '';
  ICD10_disc_old[4].Text := '';
  ICD10_disc_old[5].Text := '';
  ICD10_disc_old[6].Text := '';

  cds_search1.Close;
  cds_search1.CommandText := 'select a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no, '+
    '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, '+

    'CAST(a.OP_DX AS VARCHAR(100))||'':''||a.OP_DX2||'':''||a.OP_DX3||'':''||a.OP_DX4||'':''||a.OP_DX5||'':''||ext.OP_DX6||'':''||ext.OP_DX7||'':''||ext.OP_DX8 as op_dx_all, '+

    'ext.op_procedure1,ext.op_procedure2,ext.op_procedure3, '+

    'a.dr_cd from opt_assign a '+
    'left join opm_pt b on (a.op_hn=b.op_hn) '+
    'left join opt_assign_extend ext on a.pb_cmp_cd = ext.pb_cmp_cd '+
    'and a.op_vt_date = ext.op_vt_date and a.op_vt_no = ext.op_vt_no '+
    'and a.op_asgn_date = ext.op_asgn_date and a.op_asgn_no = ext.op_asgn_no '+
    'where a.op_hn='+
    QtdStr(cds_search.FieldByName('op_hn'), ' and a.op_vt_no=')+
    QtdStr(cds_search.FieldByName('op_vt_no'), ' and a.op_vt_date=')+
    QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and a.op_asgn_date=')+
    QtdBDMY_WO_TIME(cds_search.FieldByName('op_asgn_date'), ' and a.op_asgn_no=')+
    QtdStr(cds_search.FieldByName('op_asgn_no'), ' and a.pb_cmp_cd=''')+
    user.pb_cmp_cd+'''';
  gv_date := cds_search.FieldByName('op_vt_date').AsDateTime;
  cds_search1.Data := cds_search1.DataRequest(cds_search1.CommandText);

  if not cds_search1.IsEmpty then
  begin
    cds_icd10h.CommandText := 'select op_hn, op_vt_date, op_vt_no, op_asgn_date, '+
      'op_asgn_no, icd10_dr_cd, PB_CHRONIC_DISEASE, PB_DISEASE_DATE, PB_NOTE, '+
      'PB_CHRONIC_DISEASE1, PB_DISEASE_DATE1, PB_NOTE1, '+
      'PB_CHRONIC_DISEASE2, PB_DISEASE_DATE2, PB_NOTE2, '+
      'PB_CHRONIC_DISEASE3, PB_DISEASE_DATE3, PB_NOTE3, '+
      'PB_CHRONIC_DISEASE4, PB_DISEASE_DATE4, PB_NOTE4, '+
      'PB_CHRONIC_DISEASE5, PB_DISEASE_DATE5, PB_NOTE5, '+
      'OP_ICD9_SERVPRIC, PB_NOW, pb_user_create '+
      'from PBT_OPD_ICD10H where op_hn='+
      QtdStr(cds_search1.FieldByName('op_hn'), ' and op_vt_no=')+
      QtdStr(cds_search1.FieldByName('op_vt_no'), ' and op_vt_date=')+
      QtdBDMY_WO_TIME(cds_search1.FieldByName('op_vt_date'), ' and op_asgn_date=')+
      QtdBDMY_WO_TIME(cds_search1.FieldByName('op_asgn_date'), ' and op_asgn_no=')+
      QtdStr(cds_search1.FieldByName('op_asgn_no'), ' and pb_cmp_cd=''')+
      user.pb_cmp_cd+'''';
    cds_icd10h.Data := cds_icd10h.DataRequest(cds_icd10h.CommandText);

    if not cds_icd10h.IsEmpty then
    begin
      ce_asgn.Value := cds_search1.FieldByName('op_asgn_no').AsInteger;
      ce_vn.Value := cds_search1.FieldByName('op_vt_no').AsInteger;
      e_ptname.Text := cds_search.FieldByName('ptname').AsString;
      be_doc_cd.Text := cds_icd10h.FieldByName('icd10_dr_cd').AsString;
      be_doc_cd.ExitControl;
      l_user.Caption := cds_icd10h.FieldByName('pb_user_create').AsString;
      ce_servpric.Value := cds_icd10h.FieldByName('OP_ICD9_SERVPRIC').AsFloat;
      de_now.date := cds_icd10h.FieldByName('PB_NOW').AsDateTime;
      if (cds_icd10h.FieldByName('PB_CHRONIC_DISEASE').IsNull) or
         (trim(cds_icd10h.FieldByName('PB_CHRONIC_DISEASE').AsString)='') then
      begin
        GetChronic;
      end
      else
      begin
        if (cds_icd10h.FieldByName('PB_CHRONIC_DISEASE').IsNull) or
           (trim(cds_icd10h.FieldByName('PB_CHRONIC_DISEASE').AsString)='') then
        begin
          e_chronic_disease_cd1.Text := '';
          de_chronic_disease1.Text := '';
          e_chronic_disease_des1.Text := '';
          e_note1.Text := '';
        end
        else
        begin
          e_chronic_disease_cd1.Text := cds_icd10h.FieldByName('PB_CHRONIC_DISEASE').AsString;
          if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd1.Text, []) then
            e_chronic_disease_des1.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
          else
            e_chronic_disease_des1.Text := '';
          de_chronic_disease1.date := cds_icd10h.FieldByName('PB_DISEASE_DATE').AsDateTime;
          e_note1.Text := cds_icd10h.FieldByName('PB_NOTE').AsString;
        end;

        if (cds_icd10h.FieldByName('PB_CHRONIC_DISEASE1').IsNull) or
           (trim(cds_icd10h.FieldByName('PB_CHRONIC_DISEASE1').AsString)='') then
        begin
          e_chronic_disease_cd2.Text := '';
          de_chronic_disease2.Text := '';
          e_chronic_disease_des2.Text := '';
        end
        else
        begin
          e_chronic_disease_cd2.Text := cds_icd10h.FieldByName('PB_CHRONIC_DISEASE1').AsString;
          if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd2.Text, []) then
            e_chronic_disease_des2.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
          else
            e_chronic_disease_des2.Text := '';
          de_chronic_disease2.date := cds_icd10h.FieldByName('PB_DISEASE_DATE1').AsDateTime;
          e_note2.Text := cds_icd10h.FieldByName('PB_NOTE1').AsString;
        end;

        if (cds_icd10h.FieldByName('PB_CHRONIC_DISEASE2').IsNull) or
           (trim(cds_icd10h.FieldByName('PB_CHRONIC_DISEASE2').AsString)='') then
        begin
          e_chronic_disease_cd3.Text := '';
          de_chronic_disease3.Text := '';
          e_chronic_disease_des3.Text := '';
        end
        else
        begin
          e_chronic_disease_cd3.Text := cds_icd10h.FieldByName('PB_CHRONIC_DISEASE2').AsString;
          if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd3.Text, []) then
            e_chronic_disease_des3.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
          else
            e_chronic_disease_des3.Text := '';
          de_chronic_disease3.date := cds_icd10h.FieldByName('PB_DISEASE_DATE2').AsDateTime;
          e_note3.Text := cds_icd10h.FieldByName('PB_NOTE2').AsString;
        end;

        if (cds_icd10h.FieldByName('PB_CHRONIC_DISEASE3').IsNull) or
           (trim(cds_icd10h.FieldByName('PB_CHRONIC_DISEASE3').AsString)='') then
        begin
          e_chronic_disease_cd4.Text := '';
          de_chronic_disease4.Text := '';
          e_chronic_disease_des4.Text := '';
        end
        else
        begin
          e_chronic_disease_cd4.Text := cds_icd10h.FieldByName('PB_CHRONIC_DISEASE3').AsString;
          if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd4.Text, []) then
            e_chronic_disease_des4.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
          else
            e_chronic_disease_des4.Text := '';
          de_chronic_disease4.date := cds_icd10h.FieldByName('PB_DISEASE_DATE3').AsDateTime;
          e_note4.Text := cds_icd10h.FieldByName('PB_NOTE3').AsString;
        end;

        if (cds_icd10h.FieldByName('PB_CHRONIC_DISEASE4').IsNull) or
           (trim(cds_icd10h.FieldByName('PB_CHRONIC_DISEASE4').AsString)='') then
        begin
          e_chronic_disease_cd5.Text := '';
          de_chronic_disease5.Text := '';
          e_chronic_disease_des5.Text := '';
        end
        else
        begin
          e_chronic_disease_cd5.Text := cds_icd10h.FieldByName('PB_CHRONIC_DISEASE4').AsString;
          if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd5.Text, []) then
            e_chronic_disease_des5.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
          else
            e_chronic_disease_des5.Text := '';
          de_chronic_disease5.date := cds_icd10h.FieldByName('PB_DISEASE_DATE4').AsDateTime;
          e_note5.Text := cds_icd10h.FieldByName('PB_NOTE4').AsString;
        end;

        if (cds_icd10h.FieldByName('PB_CHRONIC_DISEASE5').IsNull) or
           (trim(cds_icd10h.FieldByName('PB_CHRONIC_DISEASE5').AsString)='') then
        begin
          e_chronic_disease_cd6.Text := '';
          de_chronic_disease6.Text := '';
          e_chronic_disease_des6.Text := '';
        end
        else
        begin
          e_chronic_disease_cd6.Text := cds_icd10h.FieldByName('PB_CHRONIC_DISEASE5').AsString;
          if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', e_chronic_disease_cd6.Text, []) then
            e_chronic_disease_des6.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
          else
            e_chronic_disease_des4.Text := '';
          de_chronic_disease6.date := cds_icd10h.FieldByName('PB_DISEASE_DATE5').AsDateTime;
          e_note6.Text := cds_icd10h.FieldByName('PB_NOTE5').AsString;
        end;
      end;

      cds_icd10d.CommandText := 'select a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, '+
        'a.op_asgn_no, a.ICD10_DIAG_CD, a.icd10_type, b.pb_icd10_des, a.ICD10_DIAG_DES from PBT_OPD_ICD10D a left join '+
        'pbm_icd10 b on (b.pb_icd10_cd=a.ICD10_DIAG_CD) where a.op_hn='+
        QtdStr(cds_search1.FieldByName('op_hn'), ' and a.op_vt_no=')+
        QtdStr(cds_search1.FieldByName('op_vt_no'), ' and a.op_vt_date=')+
        QtdBDMY_WO_TIME(cds_search1.FieldByName('op_vt_date'), ' and a.op_asgn_date=')+
        QtdBDMY_WO_TIME(cds_search1.FieldByName('op_asgn_date'), ' and a.op_asgn_no=')+
        QtdStr(cds_search1.FieldByName('op_asgn_no'), ' and a.pb_cmp_cd=''')+
        user.pb_cmp_cd+''' order by Id ';
      cds_icd10d.Data := cds_icd10h.DataRequest(cds_icd10d.CommandText);
      i := 2;
      cds_icd10d.Filter := 'icd10_type=1';
      cds_icd10d.Filtered := true;
      ICD10_Dise[1].Text := cds_icd10d.FieldByName('ICD10_DIAG_CD').AsString;
      ICD10_Dise1[1].Text := cds_icd10d.FieldByName('ICD10_DIAG_DES').AsString;
      ICD10_DD[1].Text := cds_icd10d.FieldByName('pb_icd10_des').AsString;
      cds_icd10d.Filter := 'icd10_type<>1 and icd10_type<>4';
      while not cds_icd10d.Eof do
      begin
        ICD10_Dise[i].Text := cds_icd10d.FieldByName('ICD10_DIAG_CD').AsString;
        ICD10_Dise1[i].Text := cds_icd10d.FieldByName('ICD10_DIAG_DES').AsString;
        ICD10_type[i].Text := cds_icd10d.FieldByName('icd10_type').AsString;
        ICD10_DD[i].Text := cds_icd10d.FieldByName('pb_icd10_des').AsString;
        i := i+1;
        cds_icd10d.Next;
      end;
      cds_icd10d.Filter := 'icd10_type=4';
      i := 9;
      while not cds_icd10d.Eof do
      begin
        ICD10_Dise[i].Text := cds_icd10d.FieldByName('ICD10_DIAG_CD').AsString;
        ICD10_Dise1[i].Text := cds_icd10d.FieldByName('ICD10_DIAG_DES').AsString;
        ICD10_DD[i].Text := cds_icd10d.FieldByName('pb_icd10_des').AsString;
        //ICD10_type[i].Text := cds_icd10d.FieldByName('icd10_type').AsString;
        i := i+1;
        cds_icd10d.Next;
      end;

      cds_icd9.CommandText := 'select a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, '+
        'a.op_asgn_no, a.ICD9_DIAG_CD, a.icd9_dr_cd, b.pb_icd9_des from PBT_OPD_ICD9 a left join PBm_ICD9 b on '+
        '(b.pb_icd9_cd=a.ICD9_DIAG_CD) where a.op_hn='+
        QtdStr(cds_search1.FieldByName('op_hn'), ' and a.op_vt_no=')+
        QtdStr(cds_search1.FieldByName('op_vt_no'), ' and a.op_vt_date=')+
        QtdBDMY_WO_TIME(cds_search1.FieldByName('op_vt_date'), ' and a.op_asgn_date=')+
        QtdBDMY_WO_TIME(cds_search1.FieldByName('op_asgn_date'), ' and a.op_asgn_no=')+
        QtdStr(cds_search1.FieldByName('op_asgn_no'), ' and a.pb_cmp_cd=''')+
        user.pb_cmp_cd+'''';

      cds_icd9.Data := cds_icd9.DataRequest(cds_icd9.CommandText);
      i := 1;
      while not cds_icd9.Eof do
      begin
        ICD9_CD[i].Text := cds_icd9.FieldByName('ICD9_DIAG_CD').AsString;
        ICD9_DOC[i].Text := cds_icd9.FieldByName('icd9_dr_cd').AsString;
        ICD9_DOC[i].ExitControl;
        ICD9_DD[i].Text := cds_icd9.FieldByName('pb_icd9_des').AsString;
        i := i+1;
        cds_icd9.Next;
      end;
      DisableControl(cxTabSheet1, 1);
      DisableControl(cxTabSheet1, 2);
      DisableControl(cxTabSheet1, 3);
      ac_save.Enabled := false;
      ac_cancel.Enabled := false;
      ac_del.Enabled := true;
      ac_edit.Enabled := true;
      b_fill.Enabled := false;
      b_fillx.Enabled := false;
      b_rigth_side.Enabled := false;
      //DBState :=
    end
    else
    begin
      ac_save.Enabled := true;
      ac_cancel.Enabled := true;
      ac_del.Enabled := false;
      ac_edit.Enabled := false;
      b_fill.Enabled := true;
      b_fillx.Enabled := true;
      b_rigth_side.Enabled := true;
      EnableControl(cxTabSheet1, 1);
      EnableControl(cxTabSheet1, 2);
      EnableControl(cxTabSheet1, 3);
      EnableControl(cxGroupBox1, 1);
      l_user.Caption := '';

      MY_OP_DX[1] := '';
      MY_OP_DX[2] := '';
      MY_OP_DX[3] := '';
      MY_OP_DX[4] := '';
      MY_OP_DX[5] := '';
      MY_OP_DX[6] := '';
      MY_OP_DX[7] := '';
      MY_OP_DX[8] := '';

      if trim(cds_search1.FieldByName('op_dx_all').AsString) <> '' then
      begin
        try
        st := TStringlist.Create;
        st.Add(cds_search1.FieldByName('op_dx_all').AsString);
        //Loop through all list items...
        i2 := 1;
        For i:= 0 to st.count -1 do
        begin
          //set our temp string as the listitem
          strTemp := st[i];
          while pos(':',strTemp) > 0 do
          begin
            strTest := copy(strTemp,1,pos(':', strTemp) -1);
            if strTest <> '' then
            begin
              MY_OP_DX[i2] := strTest;
              Inc(i2);
            end;
            delete(strTemp,1,pos(':',strTemp));
          end;
          MY_OP_DX[i2] := strTemp;
        end;
        finally
          st.Free;
        end;
      end;

      e_dise_d1.Text := MY_OP_DX[1];
      e_dise_d2.Text := MY_OP_DX[2];
      e_dise_d3.Text := MY_OP_DX[3];
      e_dise_d4.Text := MY_OP_DX[4];
      e_dise_d5.Text := MY_OP_DX[5];
      e_dise_d6.Text := MY_OP_DX[6];
      e_dise_d7.Text := MY_OP_DX[7];
      e_dise_d8.Text := MY_OP_DX[8];

      op_procedure1.Text := cds_search1.FieldByName('op_procedure1').AsString;
      op_procedure2.Text := cds_search1.FieldByName('op_procedure2').AsString;
      op_procedure3.Text := cds_search1.FieldByName('op_procedure3').AsString;


      ce_asgn.Value := cds_search1.FieldByName('op_asgn_no').AsInteger;
      ce_vn.Value := cds_search1.FieldByName('op_vt_no').AsInteger;
      e_ptname.Text := cds_search1.FieldByName('ptname').AsString;
      be_doc_cd.Text := cds_search1.FieldByName('dr_cd').AsString;
      be_doc_cd.ExitControl;
      be_doc_cd.SetFocus;
      DBState := dbInsert;
      de_now.Clear;
      GetChronic;
    end;
  end;
end;



procedure TFrmICD109OPD.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  Gendb;
  ce_type_cd2Exit(nil);
  ce_type_cd3Exit(nil);
  ce_type_cd4Exit(nil);
  ce_type_cd5Exit(nil);
  ce_type_cd6Exit(nil);
  ce_type_cd7Exit(nil);
  ce_type_cd8Exit(nil);

  geticd10cdAuto;

  if ImageOPDURL.Enable then
    SetEMR;
end;

procedure TFrmICD109OPD.SetEMR;
begin
  xPDFViewer1.ButtonViewer.FirstButton := bFirst;
  xPDFViewer1.ButtonViewer.LastButton := bLast;
  xPDFViewer1.ButtonViewer.NextButton := bNext;
  xPDFViewer1.ButtonViewer.PreviousButton := bPrev;
  xPDFViewer1.PdfView := WPViewPDF1;
  xPDFViewer1.Status.SelectDateTime := lStatus;
  xPDFViewer1.Status.MaxPageCount := cxLabel2;
  //URI := AURI;
  //CompanyCode := ACompanyCode;
  //GHN := AGHN;
  //UserCode := AUserCode;
  //VisitDate := AVisitDate;
  //VisitNo := AVisitNo;
  //AssignDate := AAssignDate;
  //AssignNo := AAssignNo;
  xPDFViewer1.Profile.URI := ImageOPDURL.ImageURI;
  xPDFViewer1.Profile.CompanyCode := User.pb_cmp_cd;
  xPDFViewer1.Profile.GHN := cds_search.FieldByName('op_hn').AsString;
  //WPViewPDF1.CommandEx(COMPDF_ShowNavigation, 2);
  WPViewPDF1.Command(COMPDF_ZoomFullPage);
  xPDFViewer1.Clear;
  xPDFViewer1.SelectViewItem(12);
end;

procedure TFrmICD109OPD.ac_clearExecute(Sender: TObject);
begin
  cds_search.Close;
  SetPanalTextDef(cxTabSheet1, 1);
  SetPanalTextDef(cxTabSheet1, 2);
  SetPanalTextDef(cxTabSheet1, 3);
  SetPanalTextDef(cxGroupBox1, 1);
  e_hn.Text := '';
  e_lhn.Text := '';
  e_lhn.SetFocus;
end;

procedure TFrmICD109OPD.ce_type_cd7Exit(Sender: TObject);
begin
  if ICD10_type[7].Text='2' then
  begin
    ICD10_des[7].Text := 'โรคร่วม';
  end
  else
  if ICD10_type[7].Text='3' then
  begin
    ICD10_des[7].Text := 'โรคแทรก';
  end
  else
  begin
    ICD10_type[7].Text := '2';
    ICD10_des[7].Text := 'โรคร่วม';
  end;
end;

procedure TFrmICD109OPD.ce_type_cd8Exit(Sender: TObject);
begin
  if ICD10_type[8].Text='2' then
  begin
    ICD10_des[8].Text := 'โรคร่วม';
  end
  else
  if ICD10_type[8].Text='3' then
  begin
    ICD10_des[8].Text := 'โรคแทรก';
  end
  else
  begin
    ICD10_type[8].Text := '2';
    ICD10_des[8].Text := 'โรคร่วม';
  end;
end;

procedure TFrmICD109OPD.ce_type_cd5Exit(Sender: TObject);
begin
  if ICD10_type[5].Text='2' then
  begin
    ICD10_des[5].Text := 'โรคร่วม';
  end
  else
  if ICD10_type[5].Text='3' then
  begin
    ICD10_des[5].Text := 'โรคแทรก';
  end
  else
  begin
    ICD10_type[5].Text := '2';
    ICD10_des[5].Text := 'โรคร่วม';
  end;
end;

procedure TFrmICD109OPD.cxGrid1DBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                        Gendb;
                        ce_type_cd2Exit(nil);
                        ce_type_cd3Exit(nil);
                        ce_type_cd4Exit(nil);
                        ce_type_cd5Exit(nil);
                        ce_type_cd6Exit(nil);
                        ce_type_cd7Exit(nil);
                        ce_type_cd8Exit(nil);
                        SetEMR;
                     end;
        end;

end;

procedure TFrmICD109OPD.ac_receptExecute(Sender: TObject);
begin
  cds_update.CommandText := 'update opm_pt_local set op_card_sts=''NORMAL'', op_dep_cd='+
                            QtdStr(user.pb_dep_cd, ' ')+
                            'where op_hn='+
                            QtdStr(cds_search.FieldByName('op_hn').AsString, ' and op_hn_local=')+
                            QtdStr(cds_search.FieldByName('op_hn_local').AsString, ' and pb_cmp_cd=')+
                            QtdStr(user.pb_cmp_cd, '');
  cds_update.DataRequest(cds_update.CommandText);
  //cds_update.Execute;

  cds_update.CommandText := 'update opt_visit set op_vt_sts=''RECEIVE'' '+
                            'where op_hn='+
                            QtdStr(cds_search.FieldByName('op_hn').AsString, ' and op_vt_date=')+
                            QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date'), ' and op_vt_no=')+
                            QtdStr(cds_search.FieldByName('op_vt_no').AsInteger, ' and pb_cmp_cd=')+
                            QtdStr(user.pb_cmp_cd, '');
  cds_update.DataRequest(cds_update.CommandText);
  //cds_update.Execute;

  //cds_old_search_refresh;
  MessageDlg('คืนบัตรเรียบร้อยแล้ว', mtWarning, [mbOK], 0);
end;

procedure TFrmICD109OPD.se_betweenPropertiesChange(Sender: TObject);
begin
  de_date.Date := IncDay(de_todate.date, -se_between.value);
end;

procedure TFrmICD109OPD.cxGrid1DBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    if (ARecord.Values[cxGrid1DBTableView1Column8.Index]='มีค่าใช้จ่าย') then
    begin
      AStyle := cxStyle1;

    end;
  end;
end;

procedure TFrmICD109OPD.be_dise_cd1PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd1.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd1.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des1.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_dise_cd2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd2.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd2.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des2.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_dise_cd3PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd3.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd3.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des3.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_dise_cd4PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd4.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd4.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des4.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_dise_cd5PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd5.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd5.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des5.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_dise_cd6PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd6.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd6.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des6.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_dise_cd7PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd7.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd7.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des7.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_dise_cd8PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd8.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd8.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des8.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_dise_cd9PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd9.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd9.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des9.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_dise_cd10PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd10.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd10.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des10.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_doc_cd2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd1.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd1.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des1.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_doc_cd3PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd1.Text);
  if Temp.cd<>'' then
  begin
    be_dise_cd1.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_dise_des1.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_or_cd1PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd1.Text, false);
  if Temp.cd<>'' then
  begin
    be_or_cd1.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_or_des1.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_or_cd2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd2.Text, false);
  if Temp.cd<>'' then
  begin
    be_or_cd2.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_or_des2.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.be_or_cd3PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd3.Text, false);
  if Temp.cd<>'' then
  begin
    be_or_cd3.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_or_des3.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.bPrintClick(Sender: TObject);
begin
  print;
end;

procedure TFrmICD109OPD.Icd10des(icd10code: String; i: integer);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', icd10code, []) then
    ICD10_DD[i].Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    ICD10_DD[i].Text := ''
end;

function TFrmICD109OPD.ICD10_Dise_index: integer;
var i : integer;
begin
  i := 1;
  while (trim(ICD10_Dise[i].Text)<>'') and (i<=8) do
  begin
    i := i+1;
  end;
  result := i;
end;

procedure TFrmICD109OPD.b_fillClick(Sender: TObject);
var i, j: integer;
    c: Word;
    list, list1, list2 : TStringList;
begin
  try
    list := TStringList.Create;
    list.Duplicates := dupError;
    list1 := TStringList.Create;
    list1.Duplicates := dupError;
    list2 := TStringList.Create;
    list2.Duplicates := dupIgnore;
    i := 1;
    while (trim(ICD10_Dise[i].Text)<>'') do
    begin
      list.Add(ICD10_Dise[i].Text);
      i := i+1;
    end;

    i := 1;
    while (trim(ICD10_disc_old[i].Text)<>'') do
    begin
      list1.Add(ICD10_disc_old[i].Text);
      i := i+1;
    end;

    for I := 0 to list1.Count - 1 do
    begin
      for j := 0 to list.Count - 1 do
      begin
        if list1[i]=list[j] then
        begin
          list1[i] := ':'+list1[i];
          if ansipos(':', list[j])=0 then
          begin
            list[j] := ':'+list[j];
          end;
        end;
      end;
    end;

//    for I := 0 to list1.Count - 1 do
//    begin
//      for j := 0 to list.Count - 1 do
//      begin
//        if list1[i]<>list[j] then
//        begin
//          try
//            if (list2.IndexOf(list1[i])=-1) then
//              list2.Add(list1[i]);
//          except
//
//          end;
//        end
//        else if list1[i]=list[j] then
//        begin
//          list1[i] := ':'+list1[i];
//          list1[j] := ':'+list1[j];
//        end;
//      end;
//    end;


    for j := 0 to list1.Count - 1 do
    begin
      if i>8 then
        exit;
      if ansipos(':', list1[j])=0 then
      begin
        i := ICD10_Dise_index;
        ICD10_Dise[i].Text := list1[j];
        Icd10des(ICD10_Dise[i].Text, i);
      end;
    end;

  finally
    list.Free;
    list1.Free;
    list2.Free;
  end;

//  if (trim(e_chronic_disease_cd1.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd1.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;
//  if (trim(e_chronic_disease_cd2.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd2.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;
//  if (trim(e_chronic_disease_cd3.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd3.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;
//  if (trim(e_chronic_disease_cd4.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd4.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;
//  if (trim(e_chronic_disease_cd5.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd5.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;
//  if (trim(e_chronic_disease_cd6.Text)<>'') then
//  begin
//    i := ICD10_Dise_index;
//    ICD10_Dise[i].Text := e_chronic_disease_cd6.Text;
//    Icd10des(ICD10_Dise[i].Text, i);
//  end;

end;

procedure TFrmICD109OPD.b_fillxClick(Sender: TObject);
begin
  GetChornic;
  Fill;
end;

procedure TFrmICD109OPD.be_dise_cd1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(Handle, Key, Shift);
end;

procedure TFrmICD109OPD.be_dise_cd1Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des1.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des1.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd2Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des2.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des2.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd4Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des4.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des4.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd5Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des5.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des5.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd6Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des6.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des6.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd7Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des7.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des7.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd8Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des8.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des8.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd9Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des9.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des9.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd10Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des10.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des10.Text := '';
end;

procedure TFrmICD109OPD.be_or_cd1Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text, []) then
    e_or_des1.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des1.Text := '';
end;

procedure TFrmICD109OPD.be_or_cd2Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text, []) then
    e_or_des2.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des2.Text := '';
end;

procedure TFrmICD109OPD.be_or_cd3Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text, []) then
    e_or_des3.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des3.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des1.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des1.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des2.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des2.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd3KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des3.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des3.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd4KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des4.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des4.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd5KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des5.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des5.Text := '';
end;

procedure TFrmICD109OPD.be_dise_cd6KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des6.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des6.Text := '';

end;

procedure TFrmICD109OPD.be_dise_cd7KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des7.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des7.Text := '';

end;

procedure TFrmICD109OPD.be_dise_cd8KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des8.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des8.Text := '';

end;

procedure TFrmICD109OPD.be_dise_cd9KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des9.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des9.Text := '';

end;

procedure TFrmICD109OPD.be_dise_cd10KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_dise_des10.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_dise_des10.Text := '';

end;

procedure TFrmICD109OPD.be_or_cd1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text, []) then
    e_or_des1.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des1.Text := '';

end;

procedure TFrmICD109OPD.be_or_cd2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text, []) then
    e_or_des2.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des2.Text := '';

end;

procedure TFrmICD109OPD.be_or_cd3KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text, []) then
    e_or_des3.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des3.Text := '';

end;

procedure TFrmICD109OPD.e_chronic_disease_cdPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  Temp := SearchICD(TcxButtonEdit(Sender).Text);
  if Temp.cd<>'' then
  begin
    TcxButtonEdit(Sender).Text := temp.cd;
    //e_chronic_disease_cd1.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_chronic_disease_des1.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.e_chronic_disease_cd1KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_chronic_disease_des1.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_chronic_disease_des1.Text := '';
end;

procedure TFrmICD109OPD.e_chronic_disease_cd2KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_chronic_disease_des2.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_chronic_disease_des2.Text := '';
end;

procedure TFrmICD109OPD.e_chronic_disease_cd3KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_chronic_disease_des3.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_chronic_disease_des3.Text := '';
end;

procedure TFrmICD109OPD.e_chronic_disease_cd4KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text, []) then
    e_chronic_disease_des4.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des').AsString
  else
    e_chronic_disease_des4.Text := '';
end;

procedure TFrmICD109OPD.e_chronic_disease_cd2PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  Temp := SearchICD(TcxButtonEdit(Sender).Text);
  if Temp.cd<>'' then
  begin
    TcxButtonEdit(Sender).Text := temp.cd;
    //e_chronic_disease_cd1.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_chronic_disease_des2.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.e_chronic_disease_cd3PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  Temp := SearchICD(TcxButtonEdit(Sender).Text);
  if Temp.cd<>'' then
  begin
    TcxButtonEdit(Sender).Text := temp.cd;
    //e_chronic_disease_cd1.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_chronic_disease_des3.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.e_chronic_disease_cd4PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  Temp := SearchICD(TcxButtonEdit(Sender).Text);
  if Temp.cd<>'' then
  begin
    TcxButtonEdit(Sender).Text := temp.cd;
    //e_chronic_disease_cd1.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_chronic_disease_des4.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.e_chronic_disease_cd5PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  Temp := SearchICD(TcxButtonEdit(Sender).Text);
  if Temp.cd<>'' then
  begin
    TcxButtonEdit(Sender).Text := temp.cd;
    //e_chronic_disease_cd1.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_chronic_disease_des5.Text := temp.des;
  end;
end;

procedure TFrmICD109OPD.e_chronic_disease_cd6PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  Temp := SearchICD(TcxButtonEdit(Sender).Text);
  if Temp.cd<>'' then
  begin
    TcxButtonEdit(Sender).Text := temp.cd;
    //e_chronic_disease_cd1.text := temp.cd;
  end;
  if Temp.des<>'' then
  begin
    e_chronic_disease_des6.Text := temp.des;
  end;
end;

end.
