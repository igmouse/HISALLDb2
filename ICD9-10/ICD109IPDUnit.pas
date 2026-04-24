unit ICD109IPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, StdCtrls, cxButtons,
  cxMaskEdit, cxButtonEdit, HisComboBox, cxCurrencyEdit, cxContainer,
  cxTextEdit, cxPC, cxDropDownEdit, cxCalendar, cxLookAndFeels, ActnList,
  DBClient, commonkhs, dxmdaset, SearchICD910Unit, cxCalc, siComp, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxPCdxBarPopupMenu, ComCtrls, dxCore, cxDateUtils,
  IdHTTP, IdSSLOpenSSL, DBXJSON, cxNavigator, SimpleHttpApiClient, cxLabel,
  AgeCalculation,
  cxMemo, cxRichEdit; // , dxSkinOffice2010Black, dxSkinOffice2010Blue,
// dxSkinOffice2010Silver;

type
  TDBState = (dbInsert, dbEdit, dbNone);

  TFrmICD109IPD = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label3: TLabel;
    Label8: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label17: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    e_ptname: TcxTextEdit;
    e_doc_des: TcxTextEdit;
    be_doc_cd: THisButtonEdit;
    e_dise_des1: TcxTextEdit;
    e_type_des1: TcxTextEdit;
    ce_type_cd1: TcxCurrencyEdit;
    e_dise_des2: TcxTextEdit;
    e_type_des2: TcxTextEdit;
    ce_type_cd2: TcxCurrencyEdit;
    e_dise_des3: TcxTextEdit;
    e_type_des3: TcxTextEdit;
    ce_type_cd3: TcxCurrencyEdit;
    e_dise_des4: TcxTextEdit;
    e_type_des4: TcxTextEdit;
    ce_type_cd4: TcxCurrencyEdit;
    e_dise_des5: TcxTextEdit;
    e_type_des5: TcxTextEdit;
    ce_type_cd5: TcxCurrencyEdit;
    e_dise_des6: TcxTextEdit;
    e_type_des6: TcxTextEdit;
    ce_type_cd6: TcxCurrencyEdit;
    e_dise_des7: TcxTextEdit;
    e_type_des7: TcxTextEdit;
    ce_type_cd7: TcxCurrencyEdit;
    e_dise_des8: TcxTextEdit;
    e_type_des8: TcxTextEdit;
    ce_type_cd8: TcxCurrencyEdit;
    e_dise_des17: TcxTextEdit;
    e_dise_des18: TcxTextEdit;
    e_or_des1: TcxTextEdit;
    e_or_des2: TcxTextEdit;
    e_or_des3: TcxTextEdit;
    e_doc_des1: TcxTextEdit;
    b_edit: TcxButton;
    e_doc_des2: TcxTextEdit;
    e_doc_des3: TcxTextEdit;
    b_save: TcxButton;
    be_doc_cd1: THisButtonEdit;
    be_doc_cd2: THisButtonEdit;
    be_doc_cd3: THisButtonEdit;
    b_search: TcxButton;
    b_cancel: TcxButton;
    b_del: TcxButton;
    b_clear: TcxButton;
    Label1: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    e_dise_des9: TcxTextEdit;
    e_dise_des10: TcxTextEdit;
    e_type_des10: TcxTextEdit;
    ce_type_cd10: TcxCurrencyEdit;
    e_dise_des11: TcxTextEdit;
    e_type_des11: TcxTextEdit;
    ce_type_cd11: TcxCurrencyEdit;
    e_dise_des12: TcxTextEdit;
    e_type_des12: TcxTextEdit;
    ce_type_cd12: TcxCurrencyEdit;
    e_dise_des13: TcxTextEdit;
    e_type_des13: TcxTextEdit;
    ce_type_cd13: TcxCurrencyEdit;
    e_dise_des14: TcxTextEdit;
    e_type_des14: TcxTextEdit;
    ce_type_cd14: TcxCurrencyEdit;
    e_dise_des15: TcxTextEdit;
    e_type_des15: TcxTextEdit;
    ce_type_cd15: TcxCurrencyEdit;
    e_dise_des16: TcxTextEdit;
    e_type_des16: TcxTextEdit;
    ce_type_cd16: TcxCurrencyEdit;
    de_or_date1: TcxDateEdit;
    de_or_date2: TcxDateEdit;
    de_or_date3: TcxDateEdit;
    Label5: TLabel;
    e_or_des4: TcxTextEdit;
    cxTextEdit18: TcxTextEdit;
    be_doc_cd4: THisButtonEdit;
    de_or_date4: TcxDateEdit;
    Label34: TLabel;
    e_or_des5: TcxTextEdit;
    cxTextEdit20: TcxTextEdit;
    be_doc_cd5: THisButtonEdit;
    de_or_date5: TcxDateEdit;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    e_hn: TcxTextEdit;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    e_dis_sts_des: TcxTextEdit;
    Label2: TLabel;
    e_dis_type_des: TcxTextEdit;
    Label40: TLabel;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    cxGrid1DBTableView1Column8: TcxGridDBColumn;
    cxGrid1DBTableView1Column9: TcxGridDBColumn;
    cxGrid1DBTableView1Column10: TcxGridDBColumn;
    cxGrid1DBTableView1Column11: TcxGridDBColumn;
    cxGrid1DBTableView1Column12: TcxGridDBColumn;
    Label41: TLabel;
    Label42: TLabel;
    e_or_des6: TcxTextEdit;
    cxTextEdit26: TcxTextEdit;
    be_doc_cd6: THisButtonEdit;
    de_or_date6: TcxDateEdit;
    ce_type_cd9: TcxCurrencyEdit;
    e_type_des9: TcxTextEdit;
    e_dis_sts1: TcxTextEdit;
    e_dis_type1: TcxTextEdit;
    acl_main: TActionList;
    at_search: TAction;
    cds_search: TClientDataSet;
    cds_icd10h: TClientDataSet;
    cds_icd10d: TClientDataSet;
    cds_icd9: TClientDataSet;
    cds_search1: TClientDataSet;
    cds_update: TClientDataSet;
    ds_search: TDataSource;
    cds_searchip_an: TStringField;
    cds_searchptname: TStringField;
    cds_searchip_adm_datetime: TStringField;
    cds_searchip_dischr_datetime: TStringField;
    cds_searchpb_dep_des: TStringField;
    cds_searchfn_pay_des: TStringField;
    cds_searchop_birth: TDateTimeField;
    cds_searchop_sex: TStringField;
    cds_searchop_id_no: TStringField;
    cds_searchdr_name: TStringField;
    cds_searchages: TStringField;
    at_clear: TAction;
    e_ip_an: TcxTextEdit;
    at_save: TAction;
    at_cancel: TAction;
    at_del: TAction;
    at_edit: TAction;
    Label39: TLabel;
    e_lhn: TcxTextEdit;
    cds_searchop_hn: TStringField;
    cds_searchop_hn_local: TStringField;
    e_dis_sts: THisButtonEdit;
    md_type: TdxMemData;
    ds_type: TDataSource;
    md_typetype: TStringField;
    md_typetype_des: TStringField;
    md_sts: TdxMemData;
    StringField1: TStringField;
    StringField2: TStringField;
    ds_sts: TDataSource;
    e_dis_type: THisButtonEdit;
    Label43: TLabel;
    e_an: TcxTextEdit;
    be_dise_cd1: TcxButtonEdit;
    be_dise_cd2: TcxButtonEdit;
    be_dise_cd3: TcxButtonEdit;
    be_dise_cd4: TcxButtonEdit;
    be_dise_cd5: TcxButtonEdit;
    be_dise_cd6: TcxButtonEdit;
    be_dise_cd7: TcxButtonEdit;
    be_dise_cd8: TcxButtonEdit;
    be_dise_cd17: TcxButtonEdit;
    be_dise_cd18: TcxButtonEdit;
    be_or_cd1: TcxButtonEdit;
    be_or_cd2: TcxButtonEdit;
    be_or_cd3: TcxButtonEdit;
    be_dise_cd9: TcxButtonEdit;
    be_dise_cd10: TcxButtonEdit;
    be_dise_cd11: TcxButtonEdit;
    be_dise_cd12: TcxButtonEdit;
    be_dise_cd13: TcxButtonEdit;
    be_dise_cd14: TcxButtonEdit;
    be_dise_cd15: TcxButtonEdit;
    be_dise_cd16: TcxButtonEdit;
    be_or_cd4: TcxButtonEdit;
    be_or_cd5: TcxButtonEdit;
    be_or_cd6: TcxButtonEdit;
    Label44: TLabel;
    Label45: TLabel;
    e_drg: TcxTextEdit;
    e_adj_rw: TcxTextEdit;
    siLang1: TsiLang;
    e_mdc: TcxTextEdit;
    Label46: TLabel;
    Label47: TLabel;
    e_rw: TcxTextEdit;
    e_adm_wt: TcxTextEdit;
    Label48: TLabel;
    e_WLoS: TcxTextEdit;
    Label49: TLabel;
    cds_searchlos: TIntegerField;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    e_or_des7: TcxTextEdit;
    e_or_des8: TcxTextEdit;
    e_or_des9: TcxTextEdit;
    cxTextEdit4: TcxTextEdit;
    cxTextEdit5: TcxTextEdit;
    cxTextEdit6: TcxTextEdit;
    be_doc_cd7: THisButtonEdit;
    be_doc_cd8: THisButtonEdit;
    be_doc_cd9: THisButtonEdit;
    de_or_date7: TcxDateEdit;
    de_or_date8: TcxDateEdit;
    de_or_date9: TcxDateEdit;
    e_or_des10: TcxTextEdit;
    cxTextEdit8: TcxTextEdit;
    be_doc_cd10: THisButtonEdit;
    de_or_date10: TcxDateEdit;
    e_or_des11: TcxTextEdit;
    cxTextEdit10: TcxTextEdit;
    be_doc_cd11: THisButtonEdit;
    de_or_date11: TcxDateEdit;
    e_or_des12: TcxTextEdit;
    cxTextEdit12: TcxTextEdit;
    be_doc_cd12: THisButtonEdit;
    de_or_date12: TcxDateEdit;
    be_or_cd7: TcxButtonEdit;
    be_or_cd8: TcxButtonEdit;
    be_or_cd9: TcxButtonEdit;
    be_or_cd10: TcxButtonEdit;
    be_or_cd11: TcxButtonEdit;
    be_or_cd12: TcxButtonEdit;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    e_or_des13: TcxTextEdit;
    cxTextEdit14: TcxTextEdit;
    be_doc_cd13: THisButtonEdit;
    de_or_date13: TcxDateEdit;
    e_or_des14: TcxTextEdit;
    cxTextEdit16: TcxTextEdit;
    be_doc_cd14: THisButtonEdit;
    de_or_date14: TcxDateEdit;
    e_or_des15: TcxTextEdit;
    cxTextEdit19: TcxTextEdit;
    be_doc_cd15: THisButtonEdit;
    de_or_date15: TcxDateEdit;
    e_or_des16: TcxTextEdit;
    cxTextEdit22: TcxTextEdit;
    be_doc_cd16: THisButtonEdit;
    de_or_date16: TcxDateEdit;
    be_or_cd13: TcxButtonEdit;
    be_or_cd14: TcxButtonEdit;
    be_or_cd15: TcxButtonEdit;
    be_or_cd16: TcxButtonEdit;
    de_now: TcxDateEdit;
    Label60: TLabel;
    e_dise_d1: TcxTextEdit;
    e_dise_d2: TcxTextEdit;
    e_dise_d3: TcxTextEdit;
    e_dise_d4: TcxTextEdit;
    e_dise_d5: TcxTextEdit;
    e_dise_d6: TcxTextEdit;
    e_dise_d7: TcxTextEdit;
    e_dise_d8: TcxTextEdit;
    Label61: TLabel;
    e_dise_d9: TcxTextEdit;
    e_dise_d10: TcxTextEdit;
    e_dise_d11: TcxTextEdit;
    e_dise_d12: TcxTextEdit;
    e_dise_d13: TcxTextEdit;
    e_dise_d14: TcxTextEdit;
    e_dise_d15: TcxTextEdit;
    e_dise_d16: TcxTextEdit;
    e_dise_d17: TcxTextEdit;
    e_dise_d18: TcxTextEdit;
    Label62: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    de_toor_date1: TcxDateEdit;
    de_toor_date2: TcxDateEdit;
    de_toor_date3: TcxDateEdit;
    de_toor_date4: TcxDateEdit;
    de_toor_date5: TcxDateEdit;
    de_toor_date6: TcxDateEdit;
    de_toor_date7: TcxDateEdit;
    de_toor_date8: TcxDateEdit;
    de_toor_date9: TcxDateEdit;
    de_toor_date10: TcxDateEdit;
    de_toor_date11: TcxDateEdit;
    de_toor_date12: TcxDateEdit;
    de_toor_date13: TcxDateEdit;
    de_toor_date14: TcxDateEdit;
    de_toor_date15: TcxDateEdit;
    de_toor_date16: TcxDateEdit;
    e_add1: TcxTextEdit;
    e_add2: TcxTextEdit;
    e_add3: TcxTextEdit;
    e_add4: TcxTextEdit;
    e_add5: TcxTextEdit;
    e_add6: TcxTextEdit;
    e_add7: TcxTextEdit;
    cxTextEdit15: TcxTextEdit;
    e_add8: TcxTextEdit;
    e_add9: TcxTextEdit;
    e_add10: TcxTextEdit;
    e_add11: TcxTextEdit;
    e_add12: TcxTextEdit;
    e_add13: TcxTextEdit;
    e_add14: TcxTextEdit;
    e_add15: TcxTextEdit;
    e_add16: TcxTextEdit;
    b_adjustrw: TcxButton;
    at_adj: TAction;
    te_ages: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    te_ageday: TcxTextEdit;
    cxLabel3: TcxLabel;
    te_sex: TcxTextEdit;
    cxLabel5: TcxLabel;
    te_losd: TcxTextEdit;
    cds_adj: TClientDataSet;
    e_result: TcxRichEdit;
    procedure at_searchExecute(Sender: TObject);
    procedure cds_searchCalcFields(DataSet: TDataSet);
    procedure cxGrid1DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure ce_type_cd2Exit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ce_type_cd3Exit(Sender: TObject);
    procedure ce_type_cd4Exit(Sender: TObject);
    procedure ce_type_cd5Exit(Sender: TObject);
    procedure ce_type_cd6Exit(Sender: TObject);
    procedure ce_type_cd7Exit(Sender: TObject);
    procedure ce_type_cd8Exit(Sender: TObject);
    procedure ce_type_cd9Exit(Sender: TObject);
    procedure ce_type_cd10Exit(Sender: TObject);
    procedure ce_type_cd11Exit(Sender: TObject);
    procedure ce_type_cd12Exit(Sender: TObject);
    procedure ce_type_cd13Exit(Sender: TObject);
    procedure ce_type_cd14Exit(Sender: TObject);
    procedure ce_type_cd15Exit(Sender: TObject);
    procedure ce_type_cd16Exit(Sender: TObject);
    procedure ce_type_cd2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure at_clearExecute(Sender: TObject);
    procedure e_dis_sts1Exit(Sender: TObject);
    procedure e_dis_type1Exit(Sender: TObject);
    procedure at_editExecute(Sender: TObject);
    procedure at_cancelExecute(Sender: TObject);
    procedure at_saveExecute(Sender: TObject);
    procedure cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_hnKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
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
    procedure be_dise_cd11PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd12PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd13PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd14PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd15PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd16PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd17PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd18PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd3PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd4PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd5PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd6PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_dise_cd1Exit(Sender: TObject);
    procedure be_dise_cd2Exit(Sender: TObject);
    procedure be_dise_cd3Exit(Sender: TObject);
    procedure be_dise_cd4Exit(Sender: TObject);
    procedure be_dise_cd5Exit(Sender: TObject);
    procedure be_dise_cd6Exit(Sender: TObject);
    procedure be_dise_cd7Exit(Sender: TObject);
    procedure be_dise_cd8Exit(Sender: TObject);
    procedure be_dise_cd9Exit(Sender: TObject);
    procedure be_dise_cd10Exit(Sender: TObject);
    procedure be_dise_cd11Exit(Sender: TObject);
    procedure be_dise_cd12Exit(Sender: TObject);
    procedure be_dise_cd13Exit(Sender: TObject);
    procedure be_dise_cd14Exit(Sender: TObject);
    procedure be_dise_cd15Exit(Sender: TObject);
    procedure be_dise_cd16Exit(Sender: TObject);
    procedure be_dise_cd17Exit(Sender: TObject);
    procedure be_dise_cd18Exit(Sender: TObject);
    procedure be_or_cd1Exit(Sender: TObject);
    procedure be_or_cd3Exit(Sender: TObject);
    procedure be_or_cd4Exit(Sender: TObject);
    procedure be_or_cd5Exit(Sender: TObject);
    procedure be_or_cd6Exit(Sender: TObject);
    procedure be_doc_cd1Exit(Sender: TObject);
    procedure be_doc_cd2Exit(Sender: TObject);
    procedure be_doc_cd3Exit(Sender: TObject);
    procedure be_doc_cd4Exit(Sender: TObject);
    procedure be_doc_cd5Exit(Sender: TObject);
    procedure be_doc_cd6Exit(Sender: TObject);
    procedure be_dise_cd1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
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
    procedure be_dise_cd11KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd12KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd13KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd14KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd15KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd16KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd17KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_dise_cd18KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd3KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd4KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd5KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd6KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_WLoSKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure be_or_cd7KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd8KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd9KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd10KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd11KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd12KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd13KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd14KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd15KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd16KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure be_or_cd7PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd8PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd9PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd10PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd11PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd12PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd13PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd14PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd16PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure be_or_cd15PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure e_adj_rwKeyPress(Sender: TObject; var Key: Char);
    procedure at_adjExecute(Sender: TObject);
    procedure b_adjustrwClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Temp: Ttmp;
    DBState: TDBState;
    procedure Gendb;
    procedure Gen_type(i: Integer);
    procedure AdjDefault;
    function Dist: string;
  end;

var
  FrmICD109IPD: TFrmICD109IPD;
  ICD10_Dise: array [1 .. 18] of TcxButtonEdit;
  ICD10_Dise1: array [1 .. 18] of TcxTextEdit;
  ICD10_type: array [1 .. 18] of TcxCurrencyEdit;
  ICD10_des: array [1 .. 18] of TcxTextEdit;
  ICD10_DD: array [1 .. 18] of TcxTextEdit;
  ICD9_CD: array [1 .. 16] of TcxButtonEdit;
  ICD9_DD: array [1 .. 16] of TcxTextEdit;
  ICD9_DATE: array [1 .. 16] of TcxDateEdit;
  TOICD9_DATE: array [1 .. 16] of TcxDateEdit;
  ICD9_ADD: array [1 .. 16] of TcxTextEdit;
  ICD9_DOC: array [1 .. 16] of THisButtonEdit;

implementation

uses dmMasterUnit;
{$R *.dfm}

procedure TFrmICD109IPD.at_searchExecute(Sender: TObject);
var
  S: string;
begin
  if (trim(e_an.Text) = '') and (trim(e_hn.Text) = '') and
    (trim(e_lhn.Text) = '') then
  begin
    MessageDlg('ต้องระบุ AN หรือ GHN หรือ LHN?', mtWarning, [mbOK], 0);
    Exit;
  end;
  if trim(e_an.Text) <> '' then
  begin
    S :=
      'select g.op_hn_local, a.op_hn, a.ip_an, (d.pb_pfx_des||'' ''||d.op_name||'' ''||d.op_sname) as ptname, '
      +
      '(CHAR(a.ip_adm_date, local)||'' ''||char(a.ip_adm_time, local)) as ip_adm_datetime, ' + '(CHAR(a.ip_dischr_date, local)||'' ''||char(a.ip_dischr_time, local)) as ip_dischr_datetime, ' + 'b.pb_dep_des, '
    // +'int(case when timestampdiff(16, char(a.ip_dischr_date-a.ip_adm_date))=0 then 1 else timestampdiff(16, char(a.ip_dischr_date-a.ip_adm_date)) end) as los, '
      + 'int(case when timestampdiff(16, char(TIMESTAMP(a.ip_dischr_date)-TIMESTAMP(a.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(a.ip_dischr_date)-TIMESTAMP(a.ip_adm_date))) end) as los, ' + 'c.fn_pay_des, d.op_birth, d.op_sex, d.op_id_no, ' + '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname||'' ''||f.em_cd) as dr_name ' + 'from ' + 'ipt_visit a ' + 'left join pbm_depart b on(b.pb_dep_cmp_cd=a.ip_cmp_cd and b.pb_dep_cd=a.ip_adm_to_dep) ' + 'left join fnm_pay c on(c.fn_pay_cd=a.fn_pay_cd) ' + 'left join opm_pt d on(d.op_hn=a.op_hn) ' + 'left join emm_employee f on(f.em_cmp_cd=a.ip_att_dr1_cmp_cd and f.em_cd=a.ip_att_dr1) ' + 'left join opm_pt_local g on(g.op_hn=a.op_hn and g.pb_cmp_cd=a.ip_cmp_cd) ' + 'where a.ip_an=''' + trim(e_an.Text) + ''' and a.ip_cmp_cd=''' + user.pb_cmp_cd + '''';
  end
  else if trim(e_hn.Text) <> '' then
  begin
    S :=
      'select g.op_hn_local, a.op_hn, a.ip_an, (d.pb_pfx_des||'' ''||d.op_name||'' ''||d.op_sname) as ptname, '
      +
      '(CHAR(a.ip_adm_date, local)||'' ''||char(a.ip_adm_time, local)) as ip_adm_datetime, ' + '(CHAR(a.ip_dischr_date, local)||'' ''||char(a.ip_dischr_time, local)) as ip_dischr_datetime, ' + 'b.pb_dep_des, '
    // +'int(case when timestampdiff(16, char(a.ip_dischr_date-a.ip_adm_date))=0 then 1 else timestampdiff(16, char(a.ip_dischr_date-a.ip_adm_date)) end) as los, '
      + 'int(case when timestampdiff(16, char(TIMESTAMP(a.ip_dischr_date)-TIMESTAMP(a.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(a.ip_dischr_date)-TIMESTAMP(a.ip_adm_date))) end) as los, ' + 'c.fn_pay_des, d.op_birth, d.op_sex, d.op_id_no, ' + '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname||'' ''||f.em_cd) as dr_name ' + 'from ipt_visit a ' + 'left join pbm_depart b on(b.pb_dep_cmp_cd=a.ip_cmp_cd and b.pb_dep_cd=a.ip_adm_to_dep) ' + 'left join fnm_pay c on(c.fn_pay_cd=a.fn_pay_cd) ' + 'left join opm_pt d on(d.op_hn=a.op_hn) ' + 'left join emm_employee f on(f.em_cmp_cd=a.ip_att_dr1_cmp_cd and f.em_cd=a.ip_att_dr1) ' + 'left join opm_pt_local g on(g.op_hn=a.op_hn and g.pb_cmp_cd=a.ip_cmp_cd) ' + 'where a.op_hn=''' + trim(e_hn.Text) + ''' and a.ip_cmp_cd=''' + user.pb_cmp_cd + '''';
  end
  else if trim(e_lhn.Text) <> '' then
  begin
    S :=
      'select g.op_hn_local, a.op_hn, a.ip_an, (d.pb_pfx_des||'' ''||d.op_name||'' ''||d.op_sname) as ptname, '
      + '(CHAR(a.ip_adm_date, local)||'' ''||char(a.ip_adm_time, local)) as ip_adm_datetime, ' + '(CHAR(a.ip_dischr_date, local)||'' ''||char(a.ip_dischr_time, local)) as ip_dischr_datetime, ' +
    // 'b.pb_dep_des, (case when (a.ip_dischr_date-a.ip_adm_date)=0 then 1 else (a.ip_dischr_date-a.ip_adm_date) end) as los, '+
      'b.pb_dep_des, int(case when timestampdiff(16, char(a.ip_dischr_date-a.ip_adm_date))=0 then 1 else timestampdiff(16, char(a.ip_dischr_date-a.ip_adm_date)) end) as los, ' + 'c.fn_pay_des, d.op_birth, d.op_sex, d.op_id_no, ' + '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname||'' ''||f.em_cd) as dr_name ' + 'from ' + 'ipt_visit a ' + 'left join pbm_depart b on(b.pb_dep_cmp_cd=a.ip_cmp_cd and b.pb_dep_cd=a.ip_adm_to_dep) ' + 'left join fnm_pay c on(c.fn_pay_cd=a.fn_pay_cd) ' + 'left join opm_pt d on(d.op_hn=a.op_hn) ' + 'left join emm_employee f on(f.em_cmp_cd=a.ip_att_dr1_cmp_cd and f.em_cd=a.ip_att_dr1) ' + 'left join opm_pt_local g on(g.op_hn=a.op_hn and g.pb_cmp_cd=a.ip_cmp_cd) ' + 'where g.op_hn_local=''' + trim(e_lhn.Text) + ''' and a.ip_cmp_cd=''' + user.pb_cmp_cd + '''';
  end;
  cds_search.close;
  cds_search.Data := cds_search.DataRequest(S);

  if not cds_search.IsEmpty then
  begin
    e_hn.Text := cds_search.FieldByName('op_hn').AsString;
    e_lhn.Text := cds_search.FieldByName('op_hn_local').AsString;
  end;
  cxGrid1.SetFocus;
end;

procedure TFrmICD109IPD.cds_searchCalcFields(DataSet: TDataSet);
begin
  cds_searchages.AsString := Ages(cds_searchop_birth.AsDateTime, now);
end;

procedure TFrmICD109IPD.Gendb;
var
  i: Integer;
  los, total_days: Integer;
  an: string;
begin
  SetPanalTextDef(cxTabSheet1, 2);
  SetPanalTextDef(cxTabSheet1, 1);
  for i := 2 to 16 do
  begin
    ICD10_type[i].Text := '2';
    ICD10_des[i].Text := 'โรคร่วม';
  end;

  cds_search1.close;
  an := cds_search.FieldByName('ip_an').AsString;
  cds_search1.CommandText := 'select a.op_hn, a.ip_an, ' +
    '(d.pb_pfx_des||'' ''||d.op_name||'' ''||d.op_sname) as ptname, a.ip_att_dr1, '
    + 'a.ip_dischr_type_cd, a.ip_dischr_sts_cd ' + 'from ' + 'ipt_visit a ' +
    'left join opm_pt d on(d.op_hn=a.op_hn) ' + 'where a.ip_an=' + QtdStr
    (cds_search.FieldByName('ip_an'), ' and a.ip_cmp_cd=''')
    + user.pb_cmp_cd + '''';
  // 'where a.op_hn='''+trim(e_hn.Text)+''' and a.ip_cmp_cd='''+user.pb_cmp+'''';
  cds_search1.Data := cds_search1.DataRequest(cds_search1.CommandText);

  cds_adj.CommandText := 'SELECT CALCULATE_AGE(b.OP_BIRTH) ages,  ' +
    'CALCULATE_LOS(Timestamp( a.IP_ADM_DATE, a. ip_adm_time), Timestamp( a.IP_DISCHR_DATE , a.IP_DISCHR_TIME )) los, '
    + 'CASE when b.OP_SEX =''หญิง'' THEN ''2'' ELSE ''1'' END sex, ' +
    'DAYS(Timestamp( a.IP_DISCHR_DATE , a.IP_DISCHR_TIME ))-DAYS(COALESCE(b.OP_BIRTH, Timestamp( a.IP_DISCHR_DATE , a.IP_DISCHR_TIME )))as total_days '
    + 'FROM IPT_VISIT a ' + 'LEFT JOIN opm_pt b on(a.op_hn=b.op_hn) ' +
    'WHERE a.IP_CMP_CD=''' + user.pb_cmp_cd + ''' AND a.ip_an=''' + an + '''';
  cds_adj.Data := cds_adj.DataRequest(cds_adj.CommandText);
  while not cds_adj.Eof do
  begin
    te_ages.Text := cds_adj.FieldByName('ages').AsString;
    los := cds_adj.FieldByName('los').AsInteger;
    te_losd.Text := cds_adj.FieldByName('los').AsString;
    te_sex.Text := cds_adj.FieldByName('sex').AsString;
    total_days := cds_adj.FieldByName('total_days').AsInteger;
    te_ageday.Text := cds_adj.FieldByName('total_days').AsString;
    if total_days > 30 then
    begin
      te_ageday.Text := '';
    end
    else
    begin
      //te_losd.Text := '';
      te_ages.Text := '';
    end;
    if (trim(te_ages.Text)='0') then
    begin
      te_ages.Text := '';
    end;
    cds_adj.Next;
  end;

  if not cds_search1.IsEmpty then
  begin
    cds_icd10h.CommandText :=
      'select op_hn, ip_an, icd10_dr_cd, icd10_dis_sts, icd10_dis_type, icd10_drg, '
      + 'icd10_adj_rw, icd10_drgt, icd10_adj_rwt, icd10_mdct, icd10_rwt, icd10_adm_wtt, icd10_wlos, pb_now ' + 'from PBT_IPD_ICD10H where ip_an=' + QtdStr(cds_search1.FieldByName('ip_an'), ' and pb_cmp_cd=''') + user.pb_cmp_cd + '''';

    cds_icd10h.Data := cds_icd10h.DataRequest(cds_icd10h.CommandText);
    if not cds_icd10h.IsEmpty then
    begin
      e_ip_an.Text := cds_search.FieldByName('ip_an').AsString;
      e_ptname.Text := cds_search.FieldByName('ptname').AsString;
      be_doc_cd.Text := cds_icd10h.FieldByName('icd10_dr_cd').AsString;
      be_doc_cd.ExitControl;
      e_dis_sts.Text := cds_icd10h.FieldByName('ICD10_DIS_STS').AsString;
      e_dis_type.Text := cds_icd10h.FieldByName('ICD10_DIS_type').AsString;
      e_drg.Text := cds_icd10h.FieldByName('icd10_drgt').AsString;
      e_adj_rw.Text := cds_icd10h.FieldByName('icd10_adj_rwt').AsString;
      e_mdc.Text := cds_icd10h.FieldByName('icd10_mdct').AsString;
      e_rw.Text := cds_icd10h.FieldByName('icd10_rwt').AsString;
      e_adm_wt.Text := cds_icd10h.FieldByName('icd10_adm_wtt').AsString;
      e_WLoS.Text := cds_icd10h.FieldByName('icd10_wlos').AsString;
      de_now.Date := cds_icd10h.FieldByName('pb_now').AsDateTime;
      cds_icd10d.CommandText :=
        'select a.ICD10_DIAG_CD, a.ICD10_TYPE, b.pb_icd10_des, a.ICD10_DIAG_DES '
        + 'from PBT_IPD_ICD10D a left join pbm_icd10 b on(b.pb_icd10_cd=a.ICD10_DIAG_CD) where ip_an=' +
        QtdStr(cds_search1.FieldByName('ip_an'), ' and pb_cmp_cd=''')
        + user.pb_cmp_cd + ''' order by a.ICD10_TYPE, a.ID';
      cds_icd10d.Data := cds_icd10h.DataRequest(cds_icd10d.CommandText);
      i := 2;
      cds_icd10d.Filter := 'icd10_type=1';
      cds_icd10d.Filtered := true;
      ICD10_Dise[1].Text := cds_icd10d.FieldByName('ICD10_DIAG_CD').AsString;
      ICD10_Dise1[1].Text := cds_icd10d.FieldByName('ICD10_DIAG_DES').AsString;
      ICD10_DD[1].Text := cds_icd10d.FieldByName('pb_icd10_des').AsString;

      cds_icd10d.Filter := 'icd10_type<>1 and icd10_type<>5';
      while not cds_icd10d.Eof do
      begin
        ICD10_Dise[i].Text := cds_icd10d.FieldByName('ICD10_DIAG_CD').AsString;
        ICD10_Dise1[i].Text := cds_icd10d.FieldByName('ICD10_DIAG_DES')
          .AsString;
        ICD10_type[i].Text := cds_icd10d.FieldByName('icd10_type').AsString;
        ICD10_DD[i].Text := cds_icd10d.FieldByName('pb_icd10_des').AsString;
        i := i + 1;
        cds_icd10d.Next;
      end;

      cds_icd10d.Filter := 'icd10_type=5';
      i := 17;
      while not cds_icd10d.Eof do
      begin
        ICD10_Dise[i].Text := cds_icd10d.FieldByName('ICD10_DIAG_CD').AsString;
        ICD10_Dise1[i].Text := cds_icd10d.FieldByName('ICD10_DIAG_DES')
          .AsString;
        ICD10_type[i].Text := cds_icd10d.FieldByName('icd10_type').AsString;
        ICD10_DD[i].Text := cds_icd10d.FieldByName('pb_icd10_des').AsString;
        i := i + 1;
        cds_icd10d.Next;
      end;

      cds_icd9.CommandText :=
        'select  a.ICD9_DIAG_CD, a.icd9_dr_cd, a.ICD9_DATE, a.TO_ICD9_DATE, a.PB_ADD, b.pb_icd9_des from PBT_IPD_ICD9 a '
        +
        'left join pbm_icd9 b on(b.pb_icd9_cd=a.ICD9_DIAG_CD)  where ip_an=' + QtdStr(cds_search1.FieldByName('ip_an'), ' and pb_cmp_cd=''') + user.pb_cmp_cd + ''' ORDER BY ID';

      cds_icd9.Data := cds_icd9.DataRequest(cds_icd9.CommandText);
      i := 1;
      while not cds_icd9.Eof do
      begin
        ICD9_CD[i].Text := cds_icd9.FieldByName('ICD9_DIAG_CD').AsString;
        ICD9_DOC[i].Text := cds_icd9.FieldByName('icd9_dr_cd').AsString;
        ICD9_ADD[i].Text := cds_icd9.FieldByName('PB_ADD').AsString;
        if (cds_icd9.FieldByName('ICD9_DATE').AsString <> '') then
        begin
          ICD9_DATE[i].Date := cds_icd9.FieldByName('ICD9_DATE').AsDateTime;
        end
        else
        begin
          ICD9_DATE[i].Text := '';
        end;

        if (cds_icd9.FieldByName('TO_ICD9_DATE').AsString <> '') then
        begin
          TOICD9_DATE[i].Date := cds_icd9.FieldByName('TO_ICD9_DATE')
            .AsDateTime;
        end
        else
        begin
          TOICD9_DATE[i].Text := '';
        end;
        ICD9_DD[i].Text := cds_icd9.FieldByName('pb_icd9_des').AsString;
        ICD9_DOC[i].ExitControl;
        i := i + 1;
        cds_icd9.Next;
      end;
      // cds_adj.CommandText :='SELECT CALCULATE_AGE(b.OP_BIRTH) ages,  '+
      // 'CALCULATE_LOS(Timestamp( a.IP_ADM_DATE, a. ip_adm_time), Timestamp( a.IP_DISCHR_DATE , a.IP_DISCHR_TIME )) los, '+
      // 'CASE when b.OP_SEX =''หญิง'' THEN ''2'' ELSE ''1'' END sex, '+
      // 'DAYS(CURRENT_DATE)-DAYS(COALESCE(b.OP_BIRTH, CURRENT_DATE))as total_days '+
      // 'FROM IPT_VISIT a '+
      // 'LEFT JOIN opm_pt b on(a.op_hn=b.op_hn) '+
      // 'WHERE a.IP_CMP_CD='''+user.pb_cmp_cd+''' AND a.ip_an='''+an+'''';
      // cds_adj.Data := cds_adj.DataRequest(cds_adj.CommandText);
      // while not cds_adj.Eof do
      // begin
      // te_ages.Text := cds_adj.FieldByName('ages').AsString;
      // los := cds_adj.FieldByName('los').AsInteger;
      // te_losd.Text := cds_adj.FieldByName('los').AsString;
      // te_sex.Text := cds_adj.FieldByName('sex').AsString;
      // total_days := cds_adj.FieldByName('total_days').AsInteger;
      // te_ageday.Text := cds_adj.FieldByName('total_days').AsString;
      // if total_days>30 then
      // te_ageday.Text := ''
      // else
      // te_losd.Text := '';
      // cds_adj.Next;
      // end;
      DisableControl(cxTabSheet1, 1);
      DisableControl(cxTabSheet1, 2);
      DisableControl(cxTabSheet1, 3);
      at_save.Enabled := false;
      at_cancel.Enabled := false;
      at_del.Enabled := true;
      at_edit.Enabled := true;
      // DBState :=
    end
    else
    begin
      at_save.Enabled := true;
      at_cancel.Enabled := true;
      at_del.Enabled := false;
      at_edit.Enabled := false;
      EnableControl(cxTabSheet1, 1);
      EnableControl(cxTabSheet1, 2);
      EnableControl(cxTabSheet1, 3);
      e_ip_an.Text := cds_search1.FieldByName('ip_an').AsString;
      e_ptname.Text := cds_search1.FieldByName('ptname').AsString;
      be_doc_cd.Text := cds_search1.FieldByName('ip_att_dr1').AsString;
      be_doc_cd.ExitControl;
      e_dis_sts.Text := cds_search1.FieldByName('ip_dischr_sts_cd').AsString;
      e_dis_type.Text := cds_search1.FieldByName('ip_dischr_type_cd').AsString;
      be_doc_cd.SetFocus;
      DBState := dbInsert;
      de_now.Clear;
    end;
  end;
  e_dis_sts.ExitControl;
  e_dis_type.ExitControl;
  be_doc_cd1.ExitControl;
  be_doc_cd2.ExitControl;
  be_doc_cd3.ExitControl;
  be_doc_cd4.ExitControl;
  be_doc_cd5.ExitControl;
  be_doc_cd6.ExitControl;
  be_doc_cd7.ExitControl;
  be_doc_cd8.ExitControl;
  be_doc_cd9.ExitControl;
  be_doc_cd10.ExitControl;
  be_doc_cd11.ExitControl;
  be_doc_cd12.ExitControl;
  be_doc_cd13.ExitControl;
  be_doc_cd14.ExitControl;
  be_doc_cd15.ExitControl;
  be_doc_cd16.ExitControl;

  // be_doc_cd.ExitControl;
  // e_dis_stsExit(nil);
  // e_dis_typeExit(nil);

end;

// procedure TFrmICD109IPD.cxButton1Click(Sender: TObject);
// var
// ApiClient: THttpApiClient;
// SdxList, ProcList: TStringList;
// Response: TDRGResponse;
// begin
// ApiClient := THttpApiClient.Create;
// SdxList := TStringList.Create;
// ProcList := TStringList.Create;
// try
// // Set up the data
// SdxList.Add('Z370');
// ProcList.Add('7359');
//
// // Make the API call
// Response := ApiClient.CallDRGApi('24', '2', '', '1', '', '2', 'O800', SdxList, ProcList);
//
// // Use the response
// ShowMessage(Format('DRG: %s - %s, RW: %.4f', [Response.DRG, Response.DrgName, Response.RW]));
//
// finally
// ApiClient.Free;
// SdxList.Free;
// ProcList.Free;
// end;
// end;

procedure TFrmICD109IPD.cxGrid1DBTableView1CellDblClick
  (Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  Gendb;
  Gen_type(2);
  Gen_type(3);
  Gen_type(4);
  Gen_type(5);
  Gen_type(6);
  Gen_type(7);
  Gen_type(9);
  Gen_type(10);
  Gen_type(11);
  Gen_type(12);
  Gen_type(13);
  Gen_type(14);
  Gen_type(15);
  Gen_type(16);
end;

procedure TFrmICD109IPD.ce_type_cd2Exit(Sender: TObject);
begin
  Gen_type(2);
end;

procedure TFrmICD109IPD.FormCreate(Sender: TObject);
begin
  DisableControl(cxTabSheet1, 1);
  DisableControl(cxTabSheet1, 2);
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
  ICD10_Dise[11] := be_dise_cd11;
  ICD10_Dise[12] := be_dise_cd12;
  ICD10_Dise[13] := be_dise_cd13;
  ICD10_Dise[14] := be_dise_cd14;
  ICD10_Dise[15] := be_dise_cd15;
  ICD10_Dise[16] := be_dise_cd16;
  ICD10_Dise[17] := be_dise_cd17;
  ICD10_Dise[18] := be_dise_cd18;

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
  ICD10_Dise1[11] := e_dise_d11;
  ICD10_Dise1[12] := e_dise_d12;
  ICD10_Dise1[13] := e_dise_d13;
  ICD10_Dise1[14] := e_dise_d14;
  ICD10_Dise1[15] := e_dise_d15;
  ICD10_Dise1[16] := e_dise_d16;
  ICD10_Dise1[17] := e_dise_d17;
  ICD10_Dise1[18] := e_dise_d18;

  ICD10_type[1] := ce_type_cd1;
  ICD10_type[2] := ce_type_cd2;
  ICD10_type[3] := ce_type_cd3;
  ICD10_type[4] := ce_type_cd4;
  ICD10_type[5] := ce_type_cd5;
  ICD10_type[6] := ce_type_cd6;
  ICD10_type[7] := ce_type_cd7;
  ICD10_type[8] := ce_type_cd8;
  ICD10_type[9] := ce_type_cd9;
  ICD10_type[10] := ce_type_cd10;
  ICD10_type[11] := ce_type_cd11;
  ICD10_type[12] := ce_type_cd12;
  ICD10_type[13] := ce_type_cd13;
  ICD10_type[14] := ce_type_cd14;
  ICD10_type[15] := ce_type_cd15;
  ICD10_type[16] := ce_type_cd16;

  // ICD10_des[1] := ce_type_cd1;
  ICD10_des[2] := e_type_des2;
  ICD10_des[3] := e_type_des3;
  ICD10_des[4] := e_type_des4;
  ICD10_des[5] := e_type_des5;
  ICD10_des[6] := e_type_des6;
  ICD10_des[7] := e_type_des7;
  ICD10_des[8] := e_type_des8;
  ICD10_des[9] := e_type_des9;
  ICD10_des[10] := e_type_des10;
  ICD10_des[11] := e_type_des11;
  ICD10_des[12] := e_type_des12;
  ICD10_des[13] := e_type_des13;
  ICD10_des[14] := e_type_des14;
  ICD10_des[15] := e_type_des15;
  ICD10_des[16] := e_type_des16;
  // ICD10_des[17] := e_type_des17;
  // ICD10_des[18] := e_type_des18;   be_dise_cd17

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
  ICD10_DD[11] := e_dise_des11;
  ICD10_DD[12] := e_dise_des12;
  ICD10_DD[13] := e_dise_des13;
  ICD10_DD[14] := e_dise_des14;
  ICD10_DD[15] := e_dise_des15;
  ICD10_DD[16] := e_dise_des16;
  ICD10_DD[17] := e_dise_des17;
  ICD10_DD[18] := e_dise_des18;

  ICD9_CD[1] := be_or_cd1;
  ICD9_CD[2] := be_or_cd2;
  ICD9_CD[3] := be_or_cd3;
  ICD9_CD[4] := be_or_cd4;
  ICD9_CD[5] := be_or_cd5;
  ICD9_CD[6] := be_or_cd6;
  ICD9_CD[7] := be_or_cd7;
  ICD9_CD[8] := be_or_cd8;
  ICD9_CD[9] := be_or_cd9;
  ICD9_CD[10] := be_or_cd10;
  ICD9_CD[11] := be_or_cd11;
  ICD9_CD[12] := be_or_cd12;
  ICD9_CD[13] := be_or_cd13;
  ICD9_CD[14] := be_or_cd14;
  ICD9_CD[15] := be_or_cd15;
  ICD9_CD[16] := be_or_cd16;

  ICD9_DD[1] := e_or_des1;
  ICD9_DD[2] := e_or_des2;
  ICD9_DD[3] := e_or_des3;
  ICD9_DD[4] := e_or_des4;
  ICD9_DD[5] := e_or_des5;
  ICD9_DD[6] := e_or_des6;
  ICD9_DD[7] := e_or_des7;
  ICD9_DD[8] := e_or_des8;
  ICD9_DD[9] := e_or_des9;
  ICD9_DD[10] := e_or_des10;
  ICD9_DD[11] := e_or_des11;
  ICD9_DD[12] := e_or_des12;
  ICD9_DD[13] := e_or_des13;
  ICD9_DD[14] := e_or_des14;
  ICD9_DD[15] := e_or_des15;
  ICD9_DD[16] := e_or_des16;

  ICD9_DATE[1] := de_or_date1;
  ICD9_DATE[2] := de_or_date2;
  ICD9_DATE[3] := de_or_date3;
  ICD9_DATE[4] := de_or_date4;
  ICD9_DATE[5] := de_or_date5;
  ICD9_DATE[6] := de_or_date6;
  ICD9_DATE[7] := de_or_date7;
  ICD9_DATE[8] := de_or_date8;
  ICD9_DATE[9] := de_or_date9;
  ICD9_DATE[10] := de_or_date10;
  ICD9_DATE[11] := de_or_date11;
  ICD9_DATE[12] := de_or_date12;
  ICD9_DATE[13] := de_or_date13;
  ICD9_DATE[14] := de_or_date14;
  ICD9_DATE[15] := de_or_date15;
  ICD9_DATE[16] := de_or_date16;

  TOICD9_DATE[1] := de_toor_date1;
  TOICD9_DATE[2] := de_toor_date2;
  TOICD9_DATE[3] := de_toor_date3;
  TOICD9_DATE[4] := de_toor_date4;
  TOICD9_DATE[5] := de_toor_date5;
  TOICD9_DATE[6] := de_toor_date6;
  TOICD9_DATE[7] := de_toor_date7;
  TOICD9_DATE[8] := de_toor_date8;
  TOICD9_DATE[9] := de_toor_date9;
  TOICD9_DATE[10] := de_toor_date10;
  TOICD9_DATE[11] := de_toor_date11;
  TOICD9_DATE[12] := de_toor_date12;
  TOICD9_DATE[13] := de_toor_date13;
  TOICD9_DATE[14] := de_toor_date14;
  TOICD9_DATE[15] := de_toor_date15;
  TOICD9_DATE[16] := de_toor_date16;

  ICD9_ADD[1] := e_add1;
  ICD9_ADD[2] := e_add2;
  ICD9_ADD[3] := e_add3;
  ICD9_ADD[4] := e_add4;
  ICD9_ADD[5] := e_add5;
  ICD9_ADD[6] := e_add6;
  ICD9_ADD[7] := e_add7;
  ICD9_ADD[8] := e_add8;
  ICD9_ADD[9] := e_add9;
  ICD9_ADD[10] := e_add10;
  ICD9_ADD[11] := e_add11;
  ICD9_ADD[12] := e_add12;
  ICD9_ADD[13] := e_add13;
  ICD9_ADD[14] := e_add14;
  ICD9_ADD[15] := e_add15;
  ICD9_ADD[16] := e_add16;

  ICD9_DOC[1] := be_doc_cd1;
  ICD9_DOC[2] := be_doc_cd2;
  ICD9_DOC[3] := be_doc_cd3;
  ICD9_DOC[4] := be_doc_cd4;
  ICD9_DOC[5] := be_doc_cd5;
  ICD9_DOC[6] := be_doc_cd6;
  ICD9_DOC[7] := be_doc_cd7;
  ICD9_DOC[8] := be_doc_cd8;
  ICD9_DOC[9] := be_doc_cd9;
  ICD9_DOC[10] := be_doc_cd10;
  ICD9_DOC[11] := be_doc_cd11;
  ICD9_DOC[12] := be_doc_cd12;
  ICD9_DOC[13] := be_doc_cd13;
  ICD9_DOC[14] := be_doc_cd14;
  ICD9_DOC[15] := be_doc_cd15;
  ICD9_DOC[16] := be_doc_cd16;
  DBState := dbNone;
  be_doc_cd.HISProperties.CommandDef := 'em_cmp_cd=''' + user.pb_cmp_cd + '''';
  be_doc_cd1.HISProperties.CommandDef := 'em_cmp_cd=''' + user.pb_cmp_cd + '''';
  be_doc_cd2.HISProperties.CommandDef := 'em_cmp_cd=''' + user.pb_cmp_cd + '''';
  be_doc_cd3.HISProperties.CommandDef := 'em_cmp_cd=''' + user.pb_cmp_cd + '''';
end;

procedure TFrmICD109IPD.ce_type_cd3Exit(Sender: TObject);
begin
  Gen_type(3);
end;

procedure TFrmICD109IPD.ce_type_cd4Exit(Sender: TObject);
begin
  Gen_type(4);
end;

procedure TFrmICD109IPD.ce_type_cd5Exit(Sender: TObject);
begin
  Gen_type(5);
end;

procedure TFrmICD109IPD.ce_type_cd6Exit(Sender: TObject);
begin
  Gen_type(6);
end;

procedure TFrmICD109IPD.ce_type_cd7Exit(Sender: TObject);
var
  i: Integer;
begin
  Gen_type(7);
end;

procedure TFrmICD109IPD.ce_type_cd8Exit(Sender: TObject);
begin
  Gen_type(8);
end;

procedure TFrmICD109IPD.ce_type_cd9Exit(Sender: TObject);
begin
  Gen_type(9);
end;

procedure TFrmICD109IPD.ce_type_cd10Exit(Sender: TObject);
begin
  Gen_type(10);
end;

procedure TFrmICD109IPD.ce_type_cd11Exit(Sender: TObject);
begin
  Gen_type(11);
end;

procedure TFrmICD109IPD.ce_type_cd12Exit(Sender: TObject);
begin
  Gen_type(12);
end;

procedure TFrmICD109IPD.ce_type_cd13Exit(Sender: TObject);
begin
  Gen_type(13);
end;

procedure TFrmICD109IPD.ce_type_cd14Exit(Sender: TObject);
begin
  Gen_type(14);
end;

procedure TFrmICD109IPD.ce_type_cd15Exit(Sender: TObject);
begin
  Gen_type(15);
end;

procedure TFrmICD109IPD.ce_type_cd16Exit(Sender: TObject);
begin
  Gen_type(16);
end;

procedure TFrmICD109IPD.Gen_type(i: Integer);
begin
  if ICD10_type[i].Text = '2' then
  begin
    ICD10_des[i].Text := 'โรคร่วม';
  end
  else if ICD10_type[i].Text = '3' then
  begin
    ICD10_des[i].Text := 'โรคแทรก';
  end
  else if ICD10_type[i].Text = '4' then
  begin
    ICD10_des[i].Text := 'โรคอื่นๆ';
  end
  else
    ICD10_des[i].Text := 'Error';
end;

procedure TFrmICD109IPD.ce_type_cd2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(handle, Key, Shift);
end;

procedure TFrmICD109IPD.at_clearExecute(Sender: TObject);
begin
  cds_search.close;
  SetPanalTextDef(cxTabSheet1, 1);
  SetPanalTextDef(cxTabSheet1, 2);
  SetPanalTextDef(cxTabSheet1, 3);
  e_hn.Text := '';
  e_lhn.Text := '';
  e_an.Text := '';
  e_hn.SetFocus;
end;

procedure TFrmICD109IPD.e_adj_rwKeyPress(Sender: TObject; var Key: Char);
const
  MAXNUMBEROFDIGITS = 8;
var
  S: string;
  val: Double;
  n: Integer;
begin
  if Key <> #8 then { Always let backspace through }
    if Key in ['0' .. '9', '-', DecimalSeparator] then
    begin
      { key is a candidate }
      with Sender as TcxTextEdit do
      begin
        S := Text;
        if SelLength > 0 then { key will replace selection }
          Delete(S, SelStart + 1, SelLength);
        Insert(Key, S, SelStart + 1);
        { S now has string as it would look after key is processed. Check if it is a valid floating point number. }
        try
          val := StrToFloat(S);
          { OK, it computes. Find the decimal point and count the digits after it. }
          n := Pos(DecimalSeparator, S);
          if n > 0 then
            if (Length(S) - n) > MAXNUMBEROFDIGITS then
              { too many digits, reject key }
              Key := #0;
        except
          { nope, reject key }
          Key := #0;
        end;
      end;
    end
    else { key not acceptible }
      Key := #0;

end;

procedure TFrmICD109IPD.e_dis_sts1Exit(Sender: TObject);
begin
  { if e_dis_sts.Text='A' then
    e_dis_sts_des.Text := 'COMPLETE RECOVERY'
    else if e_dis_sts.Text='B' then
    e_dis_sts_des.Text := 'IMPROVED'
    else if e_dis_sts.Text='C' then
    e_dis_sts_des.Text := 'NOT IMPROVED'
    else if e_dis_sts.Text='D' then
    e_dis_sts_des.Text := 'NORMAL DELIVERY'
    else if e_dis_sts.Text='E' then
    e_dis_sts_des.Text := 'UNDELIVERED'
    else if e_dis_sts.Text='F' then
    e_dis_sts_des.Text := 'NORMAL CHILD,DISCHARGE WITH MOTHER'
    else if e_dis_sts.Text='G' then
    e_dis_sts_des.Text := 'NORMAL CHILD, DISCHARGE SEPARATELY'
    else if e_dis_sts.Text='H' then
    e_dis_sts_des.Text := 'DEATH, STILLBIRTH'
    else if e_dis_sts.Text='I' then
    e_dis_sts_des.Text := 'DEATH'; }
end;

procedure TFrmICD109IPD.e_dis_type1Exit(Sender: TObject);
begin
  { if e_dis_type.Text='A' then
    e_dis_type_des.Text := 'WITH APPROVE'
    else if e_dis_type.Text='B' then
    e_dis_type_des.Text := 'AGAINST ADVICE'
    else if e_dis_type.Text='C' then
    e_dis_type_des.Text := 'BY ESCAPE'
    else if e_dis_type.Text='D' then
    e_dis_type_des.Text := 'BY TRANSFER'
    else if e_dis_type.Text='E' then
    e_dis_type_des.Text := 'OTHER (SPECIFY)'
    else if e_dis_type.Text='F' then
    e_dis_type_des.Text := 'DEATH, WITH AUTOPSY'
    else if e_dis_type.Text='G' then
    e_dis_type_des.Text := 'DEATH, NO AUTOPSY'; }
end;

procedure TFrmICD109IPD.at_editExecute(Sender: TObject);
begin
  DBState := dbEdit;
  at_del.Enabled := true;
  at_cancel.Enabled := true;
  at_save.Enabled := true;
  at_edit.Enabled := false;
  at_adj.Enabled := false;
  EnableControl(cxTabSheet1, 1);
  EnableControl(cxTabSheet1, 2);
  // EnableControl(cxTabSheet1, 3);
end;

procedure TFrmICD109IPD.AdjDefault;
begin
  //
  // try
  // cds_temp.Close;
  // //cds_temp.CommandText := '';
  // 'SELECT CALCULATE_AGE(b.OP_BIRTH),  CALCULATE_LOS(Timestamp( a.IP_ADM_DATE, a. ip_adm_time), Timestamp( a.IP_DISCHR_DATE , a.IP_DISCHR_TIME )) los, '+
  // 'CASE when b.OP_SEX =''หญิง'' THEN ''2'' ELSE ''1'' END sex '+
  // 'FROM IPT_VISIT a '+
  // 'LEFT JOIN opm_pt b on(a.op_hn=b.op_hn) '+
  // 'WHERE a.IP_CMP_CD='+user.pb_cmp_cd+' AND a.ip_an='++'; ';
  // cds_temp.Close;
  // finally
  // end;
  // CalculateAge(
  // e_ip_an.Text
end;

procedure TFrmICD109IPD.at_adjExecute(Sender: TObject);
var
  ApiClient: TSimpleHttpApiClient;
  SdxList, ProcList: TStringList;
  Response: TDRGResponse;
  dis, Dise: string;
  i: Integer;
begin
  dis := Dist();
  if dis = 'NULL' then
  begin
    ShowMessage('Dischange Status ไม่ถูกต้อง');
    Exit;
  end;

  ApiClient := TSimpleHttpApiClient.Create;
  SdxList := TStringList.Create;
  ProcList := TStringList.Create;
  try
    // Set up the data
    for i := 2 to 16 do
    begin
      Dise := trim(ICD10_Dise[i].Text);
      if Dise <> '' then
      begin
        SdxList.Add(Dise);
      end;
    end;

    for i := 1 to 16 do
    begin
      Dise := trim(ICD9_CD[i].Text);
      if Dise <> '' then
      begin
        ProcList.Add(Dise);
      end;
    end;

    // Make the API call

    // const Age, Sex, AgeDays, Dist, Adw, Losd, Pdx: string;
    // const Sdx, Proc: TStringList): TDRGResponse;

    Response := ApiClient.CallDRGApi(trim(te_ages.Text), trim(te_sex.Text),
      trim(te_ageday.Text), dis, trim(e_adm_wt.Text), trim(te_losd.Text),
      trim(ICD10_Dise[1].Text), SdxList, ProcList);
    e_mdc.Text := Response.MDC;
    e_drg.Text := Response.DRG;
    e_rw.Text := FloatToStr(Response.RW);
    e_adj_rw.Text := FloatToStr(Response.AdjRW);
    e_WLoS.Text := FloatToStr(Response.WTLOS);
    e_result.Lines.Add('MDC : ' + Response.MDC);
    e_result.Lines.Add('DRG : ' + Response.DRG);
    e_result.Lines.Add('DrgName : ' + Response.DrgName);
    e_result.Lines.Add('RW : ' + FloatToStr(Response.RW));
    e_result.Lines.Add('AdjRW : ' + FloatToStr(Response.AdjRW));
    e_result.Lines.Add('WTLOS : ' + FloatToStr(Response.WTLOS));

    // Display results
    // Memo1.Lines.Add('MDC: ' + Response.MDC);
    // Memo1.Lines.Add('DRG: ' + Response.DRG);
    // Memo1.Lines.Add('Name: ' + Response.DrgName);
    // Memo1.Lines.Add('RW: ' + FloatToStr(Response.RW));
    // Memo1.Lines.Add('Error: ' + IntToStr(Response.Error));

  finally
    ApiClient.Free;
    SdxList.Free;
    ProcList.Free;
  end;
end;

procedure TFrmICD109IPD.at_cancelExecute(Sender: TObject);
begin
  DBState := dbNone;
  Gendb;
  // ac_searchExecute(nil);
  { ac_del.Enabled := false;
    ac_cancel.Enabled := false;
    ac_save.Enabled := false; }

  DisableControl(cxTabSheet1, 1);
  DisableControl(cxTabSheet1, 2);
  // DisableControl(cxTabSheet1, 3);
end;

procedure TFrmICD109IPD.at_saveExecute(Sender: TObject);
var
  i: Integer;
  F: Boolean;
  S: string;
begin
  if trim(be_doc_cd.Text) = '' then
  begin
    MessageDlg('ต้องบันทึกรหัสแพทย์ก่อน', mtWarning, [mbOK], 0);
    be_doc_cd.SetFocus;
    Exit;
  end;

  if (trim(be_dise_cd1.Text) = '') then
  begin
    MessageDlg('ต้องบันทึกโรคหลักก่อน', mtWarning, [mbOK], 0);
    be_dise_cd1.SetFocus;
    Exit;
  end;

  if (trim(e_adj_rw.Text) = '') then
  begin
    MessageDlg('ต้องบันทึก RW ก่อน', mtWarning, [mbOK], 0);
    e_adj_rw.SetFocus;
    Exit;
  end;

  if (trim(e_adj_rw.Text) = '') then
  begin
    MessageDlg('ต้องบันทึก RW ก่อน', mtWarning, [mbOK], 0);
    e_adj_rw.SetFocus;
    Exit;
  end;
  for i := 1 to 16 do
  begin
    if ICD9_CD[i].Text <> '' then
    begin
      if (trim(ICD9_DATE[i].Text) = '') then
      begin
        ICD9_DATE[i].SetFocus;
        MessageDlg('ต้องมีวันที่ทำการ', mtWarning, [mbOK], 0);
        Exit;
      end;
      if (trim(TOICD9_DATE[i].Text) = '') then
      begin
        TOICD9_DATE[i].SetFocus;
        MessageDlg('ต้องมีวันที่ทำการ', mtWarning, [mbOK], 0);
        Exit;
      end;
      if (trim(ICD9_DOC[i].Text) = '') then
      begin
        ICD9_DOC[i].SetFocus;
        MessageDlg('ต้องมีรหัสแพทย์', mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
  end;

  for i := 1 to 16 do
  begin
    if trim(ICD10_Dise[i].Text) <> '' then
      if (ICD10_Dise[i].Text[1] = 'S') or (ICD10_Dise[i].Text[1] = 'T') then
      begin
        if trim(ICD10_Dise[17].Text) = '' then
        begin
          MessageDlg('ต้องระบุสาเหตุการบาดเจ็บภายนอก', mtWarning, [mbOK], 0);
          Exit;
        end;
      end;
  end;

  if be_dise_cd9.Text = '' then
  begin

  end;

  if DBState = dbEdit then
  begin

    S := 'delete from PBT_IPD_ICD9 where pb_cmp_cd=' + QtdStr(user.pb_cmp_cd,
      ' and ip_an=') + QtdStr(e_ip_an.Text, '');
    try
      cds_update.DataRequest(S);
    except
    end;
    S := 'delete from PBT_IPD_ICD10D where pb_cmp_cd=' + QtdStr(user.pb_cmp_cd,
      ' and ip_an=') + QtdStr(e_ip_an.Text, '');
    // cds_update.DataRequest(S);
    try
      cds_update.DataRequest(S);
    except
    end;

    S := 'delete from PBT_IPD_ICD10H where pb_cmp_cd=' + QtdStr(user.pb_cmp_cd,
      ' and ip_an=') + QtdStr(e_ip_an.Text, '');
    // cds_update.DataRequest(S);
    try
      cds_update.DataRequest(S);
    except
    end;

  end;

  S := 'insert into PBT_IPD_ICD10H (' +
    'PB_CMP_CD, OP_HN, IP_AN, ICD10_DIS_STS, ICD10_DIS_TYPE, ' +
    'ICD10_DR_CD, ICD10_DRGT, ICD10_ADJ_RWT, ' +
    'ICD10_MDCT, ICD10_RWT, ICD10_ADM_WTT, ICD10_wlos, ' +
    'PB_USER_CREATE, PB_USER_LAST, ' + 'PB_USER_NOW) values (' + QtdStr
    (user.pb_cmp_cd) + QtdStr(cds_search1.FieldByName('op_hn')) + QtdStr
    (e_ip_an.Text) + QtdStr(e_dis_sts.Text) + QtdStr(e_dis_type.Text) + QtdStr
    (be_doc_cd.Text) + QtdStr(e_drg.Text) + QtdStr(e_adj_rw.Text) + QtdStr
    (e_mdc.Text) + QtdStr(e_rw.Text) + QtdStr(e_adm_wt.Text) + QtdStr
    (e_WLoS.Text) + QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr
    (user.pb_user_cd, ')');
  cds_update.DataRequest(S);

  F := true;
  i := 1;
  while F do
  begin
    if trim(ICD10_Dise[i].Text) <> '' then
    begin
      S := 'insert into PBT_IPD_ICD10D (' + 'PB_CMP_CD, ip_an, ' +
        'ICD10_DIAG_CD, ID, ICD10_TYPE, ICD10_DIAG_DES) values (' + QtdStr
        (user.pb_cmp_cd) + QtdStr(e_ip_an.Text) + QtdStr(ICD10_Dise[i].Text)
        + QtdStr(i) + QtdStr(Round(ICD10_type[i].Value)) + QtdStr
        (ICD10_Dise1[i], ')');
      cds_update.DataRequest(S);
    end
    else
    begin
      F := false;
    end;
    i := i + 1;
    if i = 17 then
      F := false;
  end;

  F := true;
  i := 17;
  while F do
  begin
    if trim(ICD10_Dise[i].Text) <> '' then
    begin
      S := 'insert into PBT_IPD_ICD10D (' + 'PB_CMP_CD, ip_an, ' +
        'ICD10_DIAG_CD, ID, ICD10_TYPE, ICD10_DIAG_DES) values (' + QtdStr
        (user.pb_cmp_cd) + QtdStr(e_ip_an.Text) + QtdStr(ICD10_Dise[i].Text)
        + QtdStr(i) + QtdStr(5) + QtdStr(ICD10_Dise1[i], ')');
      cds_update.DataRequest(S);
    end
    else
    begin
      F := false;
    end;
    i := i + 1;
    if i = 19 then
      F := false;
  end;

  F := true;
  i := 1;
  while F do
  begin
    if trim(ICD9_CD[i].Text) <> '' then
    begin
      S := 'insert into PBT_IPD_ICD9(' + 'PB_CMP_CD, ip_an, ' +
        'ICD9_DIAG_CD, ICD9_DR_CD, ID, ICD9_DATE, TO_ICD9_DATE, PB_ADD) values ('
        + QtdStr(user.pb_cmp_cd) + QtdStr(e_ip_an.Text) + QtdStr
        (trim(ICD9_CD[i].Text)) + QtdStr(ICD9_DOC[i].Text) + QtdStr(i)
        + QtdBDMY_SQL(ICD9_DATE[i].Date) + QtdBDMY_SQL(TOICD9_DATE[i].Date)
        + QtdStr(ICD9_ADD[i].Text, ')');
      cds_update.DataRequest(S);
    end
    else
    begin
      F := false;
    end;

    i := i + 1;
    if i = 17 then
      F := false;
  end;

  DBState := dbNone;

  at_del.Enabled := true;
  at_cancel.Enabled := false;
  at_save.Enabled := false;
  at_edit.Enabled := true;

  DisableControl(cxTabSheet1, 1);
  DisableControl(cxTabSheet1, 2);
  // DisableControl(cxTabSheet1, 3);

end;

procedure TFrmICD109IPD.cxGrid1DBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if not(ssShift in Shift) then
    if not(ssAlt in Shift) then
      if not(ssCtrl in Shift) then
        case Key of
          VK_RETURN:
            begin

              Gendb;
              Gen_type(2);
              Gen_type(3);
              Gen_type(4);
              Gen_type(5);
              Gen_type(6);
              Gen_type(7);
              Gen_type(9);
              Gen_type(10);
              Gen_type(11);
              Gen_type(12);
              Gen_type(13);
              Gen_type(14);
              Gen_type(15);
              Gen_type(16);
            end;
        end;
end;

function TFrmICD109IPD.Dist: string;
begin
  result := 'NULL';
  if e_dis_type.Text = 'A' then
    result := '1';
  if e_dis_type.Text = 'B' then
    result := '2';
  if e_dis_type.Text = 'C' then
    result := '3';
  if e_dis_type.Text = 'D' then
    result := '4';
  if e_dis_type.Text = 'E' then
    result := '9';
  if e_dis_type.Text = 'G' then
    result := '9';
end;

procedure TFrmICD109IPD.e_hnKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not(ssShift in Shift) then
    if not(ssAlt in Shift) then
      if not(ssCtrl in Shift) then
        case Key of
          VK_RETURN:
            begin
              at_searchExecute(nil);
              cxGrid1.SetFocus;
            end;
        end;
end;

procedure TFrmICD109IPD.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TFrmICD109IPD.be_dise_cd1PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd1.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd1.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des1.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd2.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd2.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des2.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd3PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd3.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd3.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des3.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd4PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd4.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd4.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des4.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd5PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd5.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd5.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des5.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd6PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd6.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd6.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des6.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd7PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd7.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd7.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des7.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd8PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd8.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd8.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des8.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd9PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd9.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd9.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des9.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd10PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd10.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd10.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des10.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd11PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd11.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd11.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des11.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd12PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd12.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd12.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des12.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd13PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd13.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd13.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des13.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd14PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd14.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd14.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des14.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd15PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd15.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd15.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des15.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd16PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd16.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd16.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des16.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd17PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd17.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd17.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des17.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd18PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_dise_cd18.Text);
  if Temp.cd <> '' then
  begin
    be_dise_cd18.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_dise_des18.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd1PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd1.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd1.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des1.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd2.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd2.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des2.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd3PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd3.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd3.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des3.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd4PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd4.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd4.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des4.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd5PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd5.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd5.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des5.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd6PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd6.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd6.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des6.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd7KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des7.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des7.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd7PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd7.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd7.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des7.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd8KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des8.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des8.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd8PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd8.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd8.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des8.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd9KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des9.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des9.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd9PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd9.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd9.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des9.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.b_adjustrwClick(Sender: TObject);
var
  ApiClient: TSimpleHttpApiClient;
  SdxList, ProcList: TStringList;
  Response: TDRGResponse;
  dis, Dise: string;
  i: Integer;
begin
  dis := Dist();
  if dis = 'NULL' then
  begin
    ShowMessage('Dischange Status ไม่ถูกต้อง');
    Exit;
  end;

  if trim(ICD10_Dise[1].Text) = '' then
  begin
    ShowMessage('PDx ไม่ถูกต้อง');
    Exit;
  end;

  e_result.Lines.Clear;
  ApiClient := TSimpleHttpApiClient.Create;
  SdxList := TStringList.Create;
  ProcList := TStringList.Create;
  try
    // Set up the data
    for i := 2 to 13 do
    begin
      Dise := trim(ICD10_Dise[i].Text);
      if Dise <> '' then
      begin
        SdxList.Add(Dise);
      end;
    end;

    for i := 1 to 16 do
    begin
      Dise := trim(ICD9_CD[i].Text)+trim(ICD9_ADD[i].Text);

      if Dise <> '' then
      begin
        ProcList.Add(Dise);
      end;
    end;

    // Make the API call

    // const Age, Sex, AgeDays, Dist, Adw, Losd, Pdx: string;
    // const Sdx, Proc: TStringList): TDRGResponse;

    Response := ApiClient.CallDRGApi(trim(te_ages.Text), trim(te_sex.Text),
      trim(te_ageday.Text), dis, trim(e_adm_wt.Text), trim(te_losd.Text),
      trim(ICD10_Dise[1].Text), SdxList, ProcList);
    e_mdc.Text := Response.MDC;
    e_drg.Text := Response.DRG;
    e_rw.Text := FloatToStr(Response.RW);
    e_adj_rw.Text := FloatToStr(Response.AdjRW);
    e_WLoS.Text := FloatToStr(Response.WTLOS);
    e_result.Lines.Add('MDC : ' + Response.MDC);
    e_result.Lines.Add('DRG : ' + Response.DRG);
    e_result.Lines.Add('DrgName : ' + Response.DrgName);
    e_result.Lines.Add('RW : ' + FloatToStr(Response.RW));
    e_result.Lines.Add('AdjRW : ' + FloatToStr(Response.AdjRW));
    e_result.Lines.Add('WTLOS : ' + FloatToStr(Response.WTLOS));

    // Display results
    // Memo1.Lines.Add('MDC: ' + Response.MDC);
    // Memo1.Lines.Add('DRG: ' + Response.DRG);
    // Memo1.Lines.Add('Name: ' + Response.DrgName);
    // Memo1.Lines.Add('RW: ' + FloatToStr(Response.RW));
    // Memo1.Lines.Add('Error: ' + IntToStr(Response.Error));

  finally
    ApiClient.Free;
    SdxList.Free;
    ProcList.Free;
  end;
end;

procedure TFrmICD109IPD.be_dise_cd1Exit(Sender: TObject);
begin
  // if trim(TcxButtonEdit(Sender).Text)='' then
  // Exit;
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des1.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des1.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd2Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des2.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des2.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd3Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des3.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des3.Text := '';

end;

procedure TFrmICD109IPD.be_dise_cd4Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des4.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des4.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd5Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des5.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des5.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd6Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des6.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des6.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd7Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des7.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des7.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd8Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des8.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des8.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd9Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des9.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des9.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd10Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des10.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des10.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd11Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des11.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des11.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd12Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des12.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des12.Text := '';

end;

procedure TFrmICD109IPD.be_dise_cd13Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des13.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des13.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd14Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des14.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des14.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd15Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des15.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des15.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd16Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des16.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des1.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd17Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des17.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des17.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd18Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des18.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des18.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd10KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des10.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des')
      .AsString
  else
    e_or_des10.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd10PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd10.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd10.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des10.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd11KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des11.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des')
      .AsString
  else
    e_or_des11.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd11PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd11.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd11.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des11.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd12KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des12.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des')
      .AsString
  else
    e_or_des12.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd12PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd12.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd12.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des12.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd13KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des13.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des')
      .AsString
  else
    e_or_des13.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd13PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd13.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd13.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des13.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd14KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des14.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des')
      .AsString
  else
    e_or_des14.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd14PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd14.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd14.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des14.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd15KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des15.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des')
      .AsString
  else
    e_or_des15.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd15PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd15.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd15.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des15.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd16KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des16.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des')
      .AsString
  else
    e_or_des16.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd16PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  Temp := SearchICD(be_or_cd16.Text, false);
  if Temp.cd <> '' then
  begin
    be_or_cd16.Text := Temp.cd;
  end;
  if Temp.des <> '' then
  begin
    e_or_des16.Text := Temp.des;
  end;
end;

procedure TFrmICD109IPD.be_or_cd1Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des1.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des1.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd3Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des3.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des3.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd4Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des4.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des4.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd5Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des5.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des5.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd6Exit(Sender: TObject);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des6.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des6.Text := '';
end;

procedure TFrmICD109IPD.be_doc_cd1Exit(Sender: TObject);
begin
  if dm_master.cds_dr.Locate('EM_CD', TcxButtonEdit(Sender).Text, []) then
    e_doc_des1.Text := dm_master.cds_dr.FieldByName('EM_DES').AsString
  else
    e_doc_des1.Text := '';
end;

procedure TFrmICD109IPD.be_doc_cd2Exit(Sender: TObject);
begin
  if dm_master.cds_dr.Locate('EM_CD', TcxButtonEdit(Sender).Text, []) then
    e_doc_des2.Text := dm_master.cds_dr.FieldByName('EM_DES').AsString
  else
    e_doc_des2.Text := '';
end;

procedure TFrmICD109IPD.be_doc_cd3Exit(Sender: TObject);
begin
  if dm_master.cds_dr.Locate('EM_CD', TcxButtonEdit(Sender).Text, []) then
    e_doc_des3.Text := dm_master.cds_dr.FieldByName('EM_DES').AsString
  else
    e_doc_des3.Text := '';
end;

procedure TFrmICD109IPD.be_doc_cd4Exit(Sender: TObject);
begin
  if dm_master.cds_dr.Locate('EM_CD', TcxButtonEdit(Sender).Text, []) then
    cxTextEdit18.Text := dm_master.cds_dr.FieldByName('EM_DES').AsString
  else
    cxTextEdit18.Text := '';
end;

procedure TFrmICD109IPD.be_doc_cd5Exit(Sender: TObject);
begin
  if dm_master.cds_dr.Locate('EM_CD', TcxButtonEdit(Sender).Text, []) then
    cxTextEdit20.Text := dm_master.cds_dr.FieldByName('EM_DES').AsString
  else
    cxTextEdit20.Text := '';
end;

procedure TFrmICD109IPD.be_doc_cd6Exit(Sender: TObject);
begin
  if dm_master.cds_dr.Locate('EM_CD', TcxButtonEdit(Sender).Text, []) then
    cxTextEdit26.Text := dm_master.cds_dr.FieldByName('EM_DES').AsString
  else
    cxTextEdit26.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(handle, Key, Shift);
end;

procedure TFrmICD109IPD.be_dise_cd1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des1.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des1.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des2.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des2.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd3KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des3.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des3.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd4KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des4.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des4.Text := '';

end;

procedure TFrmICD109IPD.be_dise_cd5KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des5.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des5.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd6KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des6.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des6.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd7KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des7.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des7.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd8KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des8.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des8.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd9KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des9.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des9.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd10KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des10.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des10.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd11KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des11.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des11.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd12KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des12.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des12.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd13KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des13.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des13.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd14KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des14.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des14.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd15KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des15.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des15.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd16KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des16.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des16.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd17KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des17.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des17.Text := '';
end;

procedure TFrmICD109IPD.be_dise_cd18KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd10.Locate('pb_icd10_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_dise_des18.Text := dm_master.cds_pbm_icd10.FieldByName('pb_icd10_des')
      .AsString
  else
    e_dise_des18.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des1.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des1.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des2.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des2.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd3KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des3.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des3.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd4KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des4.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des4.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd5KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des5.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des5.Text := '';
end;

procedure TFrmICD109IPD.be_or_cd6KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if dm_master.cds_pbm_icd9.Locate('pb_icd9_cd', TcxButtonEdit(Sender).Text,
    []) then
    e_or_des6.Text := dm_master.cds_pbm_icd9.FieldByName('pb_icd9_des').AsString
  else
    e_or_des6.Text := '';
end;

procedure TFrmICD109IPD.e_WLoSKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not(ssShift in Shift) then
    if not(ssAlt in Shift) then
      if not(ssCtrl in Shift) then
        case Key of
          VK_RETURN:
            begin
              b_save.SetFocus;
            end;
        end;
end;

end.
