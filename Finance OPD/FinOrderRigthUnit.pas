unit FinOrderRigthUnit;

interface
uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxDBLookupComboBox, cxContainer,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, Buttons, dxmdaset,
  DBClient, cxNavigator, cxDBNavigator, ExtCtrls, cxSSheet, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxSplitter, cxPC,
  commonkhs, commondllclient, constantkhsunit, cxSSTypes,
  SConnect, MConnect, Grids, DBGrids, ShowCashUnit, siComp, Menus,
  cxLookAndFeelPainters, cxDBEdit, cxLookupEdit, cxDBLookupEdit, cxButtons,
  cxCurrencyEdit, ActnList, CommonDll, CommonDllStaticUnit, dmPrintUnit,
  cxCheckBox, cxSpinEdit, math, cxLookAndFeels, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  ImgList, superobject, DateUtils, clTcpClient, clTcpClientTls, clHttp,
  clHttpRequest, FinanceModelUnit, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdHTTP, AuthUnit;
  
type
  TPay = record
    fn_cd: string;
    fn_des: string;
    pay: double;
    pay1: double;
    orderby: integer;
  end;

  TFinOrderRigthFrm = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cds_rigth: TClientDataSet;
    md_rigth: TdxMemData;
    ds_rigth: TDataSource;
    ds_rigth1: TDataSource;
    ss_spilt_order: TcxSpreadSheetBook;
    ds_ar: TDataSource;
    cds_ar: TClientDataSet;
    pc_fin: TcxPageControl;
    cds_paiddes: TClientDataSet;
    cds_doc_type: TClientDataSet;
    ds_doc_type: TDataSource;
    md_rigthfn_pay_cd: TStringField;
    cds_rigth2: TClientDataSet;
    cds_ar2: TClientDataSet;
    cds_doc_type2: TClientDataSet;
    md_rigthfn_ar_cd: TStringField;
    md_rigthfn_doc_type: TStringField;
    siLang1: TsiLang;
    md_cash: TdxMemData;
    md_cashfn_pay_cd: TStringField;
    md_cashfn_bank_no: TStringField;
    md_cashfn_paid: TCurrencyField;
    ds_cash: TDataSource;
    ds_paiddes: TDataSource;
    cxTabSheet2: TcxTabSheet;
    dxMemData1: TdxMemData;
    StringField1: TStringField;
    StringField2: TStringField;
    CurrencyField1: TCurrencyField;
    Bevel1: TBevel;
    Label2: TLabel;
    Label4: TLabel;
    Bevel2: TBevel;
    g_cash: TcxGrid;
    g_cashDBTableView1: TcxGridDBTableView;
    vt_fn_paid_des: TcxGridDBColumn;
    vt_fn_bank_no: TcxGridDBColumn;
    vt_fn_paying: TcxGridDBColumn;
    g_cashLevel1: TcxGridLevel;
    ce_paid: TcxCurrencyEdit;
    b_print: TcxButton;
    b_exit: TcxButton;
    cb_bank: TcxDBLookupComboBox;
    e_bank_no: TcxDBTextEdit;
    ce_paids: TcxDBCurrencyEdit;
    b_add: TcxButton;
    b_del: TcxButton;
    b_edit: TcxButton;
    b_save: TcxButton;
    b_cancel: TcxButton;
    cds_update: TClientDataSet;
    cds_pay_balanced: TClientDataSet;
    md_rigthfn_amt: TCurrencyField;
    md_rigthfn_discount: TStringField;
    PopupMenu1: TPopupMenu;
    pm_discount_precent: TMenuItem;
    pm_d5: TMenuItem;
    N101: TMenuItem;
    N151: TMenuItem;
    N201: TMenuItem;
    N301: TMenuItem;
    pms_discount: TMenuItem;
    al_main: TActionList;
    at_add: TAction;
    at_edit: TAction;
    at_del: TAction;
    at_cancel: TAction;
    at_save: TAction;
    at_print: TAction;
    at_exit: TAction;
    at_rg_add: TAction;
    at_rg_edit: TAction;
    at_dd: TAction;
    DataSource1: TDataSource;
    md_paid: TdxMemData;
    md_pay: TdxMemData;
    md_paidfn_cd: TStringField;
    md_paidpaid: TCurrencyField;
    md_paiddisc: TCurrencyField;
    md_payassign: TIntegerField;
    md_payfn_cd: TStringField;
    md_paypay: TStringField;
    md_temp: TdxMemData;
    IntegerField1: TIntegerField;
    StringField3: TStringField;
    StringField4: TStringField;
    at_paying: TAction;
    cds_deposit: TClientDataSet;
    Label3: TLabel;
    Label5: TLabel;
    cds_sum: TClientDataSet;
    cb_preview: TcxCheckBox;
    b_add_rigth: TcxButton;
    b_edit_rigth: TcxButton;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    ce_deposit: TcxSpinEdit;
    Label1: TLabel;
    Label6: TLabel;
    vt_fn_type: TcxGridDBColumn;
    md_cashfn_type: TStringField;
    md_cashfn_pay_name: TStringField;
    vt_fn_pay_name: TcxGridDBColumn;
    cb_pay_name: TcxDBTextEdit;
    e_type: TcxDBTextEdit;
    cb_noprint: TcxCheckBox;
    cb_select: TcxCheckBox;
    DataSource2: TDataSource;
    cb_vat: TcxComboBox;
    b_arcondition: TcxButton;
    cds_ar_des: TClientDataSet;
    cds_pay_002: TClientDataSet;
    cds_pay_001: TClientDataSet;
    b_qrcode: TcxButton;
    cds_check: TClientDataSet;
    mobilepaymentTimer: TTimer;
    cxButton3: TcxButton;
    at_print_1: TAction;
    IdHTTP1: TIdHTTP;
    clHttp1: TclHttp;
    clHttpRequest1: TclHttpRequest;
    cb_simb: TcxCheckBox;
    md_rigthfn_doc_no: TStringField;
    cds_temp: TClientDataSet;
    procedure md_rigthBeforePost(DataSet: TDataSet);
    procedure md_rigthBeforeDelete(DataSet: TDataSet);
    procedure ss_spilt_orderEditing(Sender: TcxSSBookSheet; const ACol,
      ARow: Integer; var CanEdit: Boolean);
    procedure g_split_orderExit(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ss_spilt_orderExit(Sender: TObject);
    procedure g_split_orderDBTableView1EditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure ss_spilt_orderKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ss_spilt_orderEnter(Sender: TObject);
    procedure g_split_orderEnter(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure md_cashBeforePost(DataSet: TDataSet);
    procedure at_addExecute(Sender: TObject);
    procedure at_editExecute(Sender: TObject);
    procedure at_delExecute(Sender: TObject);
    procedure at_cancelExecute(Sender: TObject);
    procedure at_saveExecute(Sender: TObject);
    procedure at_printExecute(Sender: TObject);
    procedure at_exitExecute(Sender: TObject);
    procedure at_rg_addExecute(Sender: TObject);
    procedure at_rg_editExecute(Sender: TObject);
    procedure ce_paidsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure ss_spilt_orderCellChange(Sender: TcxSSBookSheet; const ACol,
      ARow: Integer);
    procedure ce_paidPropertiesChange(Sender: TObject);
    procedure at_payingExecute(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cb_bankExit(Sender: TObject);
    procedure cb_vatClick(Sender: TObject);
    procedure b_arconditionClick(Sender: TObject);
    procedure b_qrcodeClick(Sender: TObject);
    procedure mobilepaymentTimerTimer(Sender: TObject);
    procedure at_print_1Execute(Sender: TObject);
  private


    { Private declarations }
  public
    { Public declarations }
    fncd_count: integer;
    cmp_str: string;
    FGroup: boolean;
    FHN: string;
    FVT, FVN: integer;
    Fvt_date: TDateTime;
    Record_count: integer;
    Fcds_search, Fcds_pay: TClientDataSet;
    Cash: TObject;
    ShowCashFrm: TShowCashFrm;
    FN_Assign: TFN_Assign;
    FDiscount: double;
    FPrice: double;
    assign: TStringList;
    deposit_amt, deposit_paid: Double;
    deposit_no : string;
    procedure Paid;
    function AuthX: TAuthA;
    procedure DelPaid(Page: integer);
    function CheckAmount(xCol: integer): string;
    function Save2ServerSplit(group: boolean): boolean;
    function Save2ServerSplit_out: boolean;
    procedure Send(pb_cmp_cd: string; visitDate: TDate; visitNo: integer);
    function GennerateQrcode_Payment: boolean;
  end;

var
  FinOrderRigthFrm: TFinOrderRigthFrm;

  //function FinOerderRigthExec(cds_search, cds_pay: TClientDataSet; HN: string; vt_no, assgn_no: integer; vt_date, asgn_date : TDateTime; Group: boolean): boolean;
//function FinOerderRigthExec(cds_search, cds_pay: TClientDataSet; HN, Assgn_no_cmd: string; Group: boolean; _Assign: TFN_Assign; ptname: string): boolean;
function FinOrderRigthExec(cds_search, cds_pay: TClientDataSet; HN, Assgn_no_cmd: string; Group: boolean; _Assign: TFN_Assign; ptname: string; optimize: boolean): boolean;

function FinOrderRigthExecA1(finances: TFinances; rigthFinances: TRigthFinances; cds_search, cds_pay: TClientDataSet; HN, Assgn_no_cmd: string; Group: boolean; _Assign: TFN_Assign; ptname: string; optimize: boolean): boolean;

function FinOrderRigthXExec(cds_search: TClientDataSet; companyCode: string; HN: string; vtNo: integer; vtDate, asgnDate: TDateTime; asgnNo: integer; Group: boolean; {_Assign: TFN_Assign; ptname: string;} optimize: boolean): boolean;

function FinOrderRigthAIExec({cds_pay: TClientDataSet; }companyCode: string;
  HN: string; vtNo: integer; vtDate, asgnDate: TDateTime; asgnNo: integer;
  Group: boolean; {_Assign: TFN_Assign; ptname: string; }optimize: boolean): boolean;

implementation

uses DMFinOPDUnit, dmMasterUnit, frmRightUnit, OPDDiscountUnit,
  MainUnit, MessageWaitingUnit, dmRegUnit;

{$R *.dfm}
//if FinOerderRigthExec(cds_fnsumkeep, cds_finkeep, cds_search.FieldByName('op_hn').AsString, cmp_str, cb_group_drug.Checked, assign) then
//function FinOerderRigthExec(cds_search, cds_pay: TClientDataSet; HN, Assgn_no_cmd: string; Group: boolean; _Assign: TFN_Assign; ptname: string): boolean;
//var
//  CB: TcxComboBox;
//  D: Double;
//  EditValue: Variant;
//  Err: boolean;
//  ErrText: TCaption;
//  S, asgn, fn_cd: string;
//  i: integer;
//  xfn_cd, xpay_balanced:  TStringList;
//  cds_fn_pay: TClientDataSet;
//  total_balanced, temp_balanced: Currency;
//begin
//  //if FinOrderRigthFrm=nil then
//  {if cds_search.FieldByName('fn_pay').AsFloat=0 then
//  begin
//    MessageDlg('ไม่มีรายการเก็บเงิน', mtWarning, [mbOK], 0);
//    exit;
//  end;}
//  if FinOrderRigthFrm=nil then
//    FinOrderRigthFrm := TFinOrderRigthFrm.Create(Application);
//  //FinOrderRigthFrm
//  //dm_master.GetBCAR;
//  dm_master.GetDBMasterTranfer;
//  with FinOrderRigthFrm do
//  begin
//    try
//      ce_paid.Value := 0;
//      MessageWaiting;
//      if ShowCashFrm=nil then
//        ShowCashFrm := TShowCashFrm.Create(FinOrderRigthFrm);
//      FinOrderRigthFrm.Caption := FinOrderRigthFrm.Caption+' HN : '+HN+' ; ชื่อ : '+ptname;
//      ShowCashFrm.l_name.Caption := 'HN : '+HN+' ; ชื่อ : '+ptname;
//      Fcds_search := cds_search;
//      Fcds_pay    := cds_pay;
//
//      //DataSource2.DataSet := Fcds_search;
//      //DataSource3.DataSet := Fcds_pay;
//      cb_noprint.Checked := true;
//      cb_select.Checked := true;
//      Fcds_search.DisableControls;
//      Fcds_pay.DisableControls;
//
//      FHN := HN;
//      cds_rigth.CloneCursor(dm_master.cds_pay, false);
//      cds_rigth2.CloneCursor(dm_master.cds_pay, false);
//
//      md_rigth.Open;
//      FN_Assign := _Assign;
//
//      //cds_doc_type.CloneCursor(dm_master.cds_fnm_document_type, false);
//      cds_doc_type.close;
//      cds_doc_type.CommandText := 'select * from fnm_document_type where fn_doc_type in (''001'', ''002'', ''003'') ';
//      cds_doc_type.Open;
//
//      cds_doc_type2.CloneCursor(cds_doc_type, false);
//      //cds_doc_type2.CloneCursor(dm_master.cds_fnm_document_type, false);
//
//      cds_ar.CloneCursor(dm_master.cds_ar_code, false);
//      cds_ar2.CloneCursor(dm_master.cds_ar_code, false);
//
//      FGroup := Group;
//      ss_spilt_order.ActivePage := 0;
//      ss_spilt_order.ActiveSheet.ClearAll;
//      if dm_master.siLangDispatcher1.ActiveLanguage=1 then
//        ss_spilt_order.LoadFromFile(Path+'Excels\Spliter.xls')
//      else
//      if dm_master.siLangDispatcher1.ActiveLanguage=2 then
//        ss_spilt_order.LoadFromFile(Path+'Excels\Spliter_eng.xls');
//
//
//      cb_vat.Visible := F_VAT_ENABLE;
//
//
//      ss_spilt_order.ShowGrid := false;
//      ss_spilt_order.ShowHeaders := false;
//      ss_spilt_order.OnEditing := nil;
//
//      cds_paiddes.CloneCursor(dm_master.cds_paydes, false);
//      cds_update.RemoteServer := cds_search.RemoteServer;
//      cds_update.ProviderName := cds_search.ProviderName;
//      cds_ar_des.RemoteServer := cds_search.RemoteServer;
//      cds_ar_des.ProviderName := cds_search.ProviderName;
//      cmp_str := Assgn_no_cmd;
//      md_cash.Open;
//      try
//        cds_fn_pay := TClientDataSet.Create(Application);
//        cds_fn_pay.RemoteServer := cds_search.RemoteServer;
//        cds_fn_pay.ProviderName := cds_search.ProviderName;
//        S := 'select a.fn_pay_cd, b.fn_pay_des, b.fn_pay_cd1 as fn_doc_type ,a.ar_code, (c.firstname||'' ''||c.name1) as ar_name '+
//             'from opt_assign a '+
//             'left join fnm_pay b on (a.fn_pay_cd=b.fn_pay_cd) '+
//             'left join bcar c on(c.code=a.ar_code) ';
//        if fgroup then
//        begin
//          S := S+'where a.op_hn='+QtdStr(hn, ' and a.op_vt_no=')+
//               QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and a.op_vt_date=')+
//               QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' ');
//        end
//        else
//        begin
//          S := S+'where a.op_hn='+QtdStr(hn, ' and a.op_vt_no=')+
//               QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and a.op_asgn_no=')+
//               QtdStr(Fcds_pay.FieldByName('op_asgn_no'), ' and a.op_vt_date=')+
//               QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date').AsDateTime, '');
//        end;
//        S := S+' and (a.OP_ASGN_STS<>''CANCEL'') and a.op_asgn_fn_sts=''''  group by a.fn_pay_cd, a.ar_code, b.fn_pay_cd1, (c.firstname||'' ''||c.name1), b.fn_pay_des';
//        cds_fn_pay.CommandText := S;
//        cds_fn_pay.Open;
//        //cds_fn_pay.Data := cds_fn_pay.DataRequest(cds_fn_pay.CommandText);
//
//        while not cds_fn_pay.Eof do
//        begin
//          md_rigth.Append;
//          md_rigth.FieldByName('fn_pay_cd').AsString := cds_fn_pay.FieldByName('fn_pay_cd').AsString;
//          md_rigth.FieldByName('fn_ar_cd').AsString := cds_fn_pay.FieldByName('ar_code').AsString;
//          md_rigth.FieldByName('fn_doc_type').AsString := cds_fn_pay.FieldByName('fn_doc_type').AsString;
//          md_rigth.Post;
//          cds_fn_pay.Next;
//        end;
//        cds_fn_pay.Close;
//      finally
//        cds_fn_pay.Free;
//      end;
//      cds_search.First;
//      i := 5;
//      Record_count := 0;
//      ss_spilt_order.OnCellChange := nil;
//
//      //fncd_count := 0;
//      ss_spilt_order.BeginUpdate;
//      while not cds_search.Eof do
//      begin
//        ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := cds_search.FieldByName('fn_cd').AsString;
//        ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := cds_search.FieldByName('fn_desthi').AsString;
//        if F_VAT_ENABLE then
//        begin
//          ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
//          ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
//        end
//        else
//        begin
//          ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//          ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//        end;
//        //ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//        ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
//        //ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//        ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
//        inc(i);
//        //inc(Record_count);
//        cds_search.Next;
//      end;
//      ss_spilt_order.EndUpdate;
//      Record_count := i-5;
//      //fncd_count := i;
//
//
//      {i := 5;
//      Record_count := 0;
//      cds_search.First;
//      while not cds_search.Eof do
//      begin
//        ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
//        ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
//        inc(i);
//        inc(Record_count);
//        cds_search.Next;
//      end;
//      }
//      ss_spilt_order.OnEditing := ss_spilt_orderEditing;
//      ss_spilt_order.ActiveCell := Point(fnmop_StartCol, fnmop_StartRow);
//      Paid;
//
//      cds_pay_balanced.RemoteServer := Fcds_search.RemoteServer;
//      cds_pay_balanced.ProviderName := 'dsp_cmd';
//      cds_pay_balanced.CommandText := 'select '+
//                                      'recno, op_hn, op_vt_no, op_vt_date, '+
//                                      'op_asgn_no, op_asgn_date, '+
//                                      'fn_cd, total_pay, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, '+
//                                      'sum(total_balanced) as total_balanced '+
//                                      'from '+
//                                      'fin_pay_balanced where op_hn='''+FHN+''' and op_vt_no='+
//                                      QtdStr(Fcds_pay.fieldbyname('op_vt_no'), ' and op_vt_date=')+
//                                      QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('op_vt_date'), ' ')+cmp_str+
//                                      ' group by '+
//                                      'recno, op_hn, op_vt_no, op_vt_date, '+
//                                      'op_asgn_no, op_asgn_date, '+
//                                      'fn_cd, total_pay, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt ';
//      cds_pay_balanced.Data := cds_pay_balanced.DataRequest(cds_pay_balanced.CommandText);
//
//      cds_pay_balanced.Filter := 'total_balanced<0';
//      cds_pay_balanced.Filtered := true;
//
//      xfn_cd := TStringList.Create;
//      xpay_balanced :=TStringList.Create;
//      try
//        while not cds_pay_balanced.Eof do
//        begin
//          xfn_cd.Add(cds_pay_balanced.fieldbyname('fn_cd').AsString);
//          xpay_balanced.Add(FloatToStr(abs(cds_pay_balanced.fieldbyname('total_balanced').AsFloat)));
//          cds_pay_balanced.Next;
//        end;
//
//        for i:=0 to xfn_cd.Count-1 do
//        begin
//          cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and total_balanced='+(xpay_balanced[i]);
//          if not cds_pay_balanced.IsEmpty then
//          begin
//            cds_pay_balanced.Edit;
//            cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := 0;
//            cds_pay_balanced.Post;
//            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and total_balanced=-'+(xpay_balanced[i]);
//            cds_pay_balanced.Edit;
//            cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := 0;
//            cds_pay_balanced.Post;
//            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and total_balanced='+(xpay_balanced[i]);
//          end
//          else
//          begin
//            total_balanced := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency;
//            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+'''';
//            while (not cds_pay_balanced.Eof) and (total_balanced>0) do
//            begin
//              if cds_pay_balanced.fieldbyname('total_balanced').AsCurrency>total_balanced then
//              begin
//                cds_pay_balanced.Edit;
//                cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency-total_balanced;
//                cds_pay_balanced.Post;
//                total_balanced := 0;
//              end
//              else
//              begin
//                temp_balanced := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency;
//                cds_pay_balanced.Edit;
//                cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := total_balanced-temp_balanced;
//                cds_pay_balanced.Post;
//                total_balanced := total_balanced-temp_balanced;
//              end;
//              cds_pay_balanced.Next;
//            end;
//          end;
//        end;
//
//        cds_pay_balanced.Filter := 'total_balanced=0';
//
//        while not cds_pay_balanced.Eof do
//        begin
//          cds_pay_balanced.Delete;
//        end;
//
//        cds_pay_balanced.Filtered := false;
//
//
//      finally
//        xfn_cd.Free;
//        xpay_balanced.Free;
//      end;
//      Fcds_search.EnableControls;
//      Fcds_pay.EnableControls;
//
//      ss_spilt_order.OnCellChange := ss_spilt_orderCellChange;
//
//      {s :='select a.FN_DEPOSIT_NO, '+
//          'sum(b.FN_DEPOSIT_AMT) as fn_deposit_amt, '+
//          '(select sum(fn_deposit_amt) from fnt_pay_deposit where fn_deposit_no=a.fn_deposit_no and fn_deposit_sts='''') '+
//          'as FN_PAY_DEPOSIT_AMT '+
//          'from fnt_head_deposit a left join fnt_detail_deposit b on(b.fn_deposit_no=a.fn_deposit_no) '+
//          'where a.op_hn='''+HN+''' and a.fn_deposit_sts='''' group by a.FN_DEPOSIT_NO';
//      cds_deposit.Data := cds_deposit.DataRequest(S);
//
//      if not cds_deposit.IsEmpty then
//      begin
//        deposit_amt := cds_deposit.FieldByName('FN_DEPOSIT_AMT').AsFloat-cds_deposit.FieldByName('FN_PAY_DEPOSIT_AMT').AsFloat;
//        deposit_no  := cds_deposit.FieldByName('FN_DEPOSIT_NO').AsString;
//        Label6.Caption :=
//        ce_deposit.Value := deposit_amt;
//      end
//      else
//      begin
//        deposit_amt := 0;
//        deposit_no := '';
//      end;
//      cds_deposit.Close;}
//
//      deposit_amt := 0;
//      //deposit_paid := 0;
//      s := 'select a.fn_deposit_no, '+
//      'sum(b.fn_deposit_amt) as fn_deposit_total_amt, '+
//      '(select (case when sum(fn_deposit_amt) is null then 0.00 else sum(fn_deposit_amt) end) from fnt_pay_deposit '+
//      'where fn_deposit_no=a.fn_deposit_no and fn_deposit_sts='''') as deposit_paid '+
//      'from '+
//      'fnt_head_deposit a '+
//      'left join fnt_detail_deposit b '+
//      'on(a.op_hn=b.op_hn and b.fn_deposit_no=a.fn_deposit_no) '+
//      'where a.op_hn='+QtdStr(FHN, ' and a.fn_deposit_sts='''' ')+
//      'group by a.fn_deposit_no ';
//
//      cds_update.Data := cds_update.DataRequest(s);
//      if not cds_update.IsEmpty then
//      begin
//        deposit_no := cds_update.FieldByName('fn_deposit_no').AsString;
//        //deposit_amt := cds_update.FieldByName('fn_deposit_total_amt').AsFloat;
//        deposit_amt := cds_update.FieldByName('fn_deposit_total_amt').AsFloat-cds_update.FieldByName('deposit_paid').AsFloat;
//        {if deposit_amt-deposit_paid>0 then
//        begin
//          //e_deposit.Text := FormatFloat('#,##0.00', deposit_amt);
//          //e_deposit_paid.Text := FormatFloat('#,##0.00', deposit_paid);
//          //e_deposit_remain.Text := FormatFloat('#,##0.00', deposit_amt-deposit_paid);
//        end;}
//      end
//      else
//      begin
//        deposit_no:='';
//      end;
//      cds_update.Close;
//      Label6.Caption := FormatFloat('#,##0.00', deposit_amt);
//      ce_deposit.Value := deposit_amt;
//      ss_spilt_orderExit(nil);
//
//      //DataSource1.DataSet := cds_paiddes;
//
//      ss_spilt_order.Visible := true;
//      //SetRoundMode(rmDown);
//      MessageWaiting(false);
//      //ss_spilt_orderExit(nil);
//      if ShowModal=ID_OK then
//      begin
//        result := true;
//        Err := true;
//      end;
//    finally
//      //if ShowCashFrm<>nil then
//        //ShowCashFrm.Free;
//      //SetRoundMode(rmNearest);
//      cds_rigth.Close;
//      cds_ar.Close;
//      md_rigth.close;
//      md_cash.Close;
//      assign.Free;
//      //Free;
//    end;
//  end;
//end;

//function FinOrderRigthExec(cds_search, cds_pay: TClientDataSet; HN, Assgn_no_cmd: string; Group: boolean; _Assign: TFN_Assign; ptname: string; optimize: boolean): boolean;
//var
//  CB: TcxComboBox;
//  D: Double;
//  EditValue: Variant;
//  Err: boolean;
//  ErrText: TCaption;
//  S, asgn, fn_cd: string;
//  i, j, Insurance_count: integer;
//  xfn_cd, xpay_balanced:  TStringList;
//  cds_fn_pay: TClientDataSet;
//  total_balanced, temp_balanced: Currency;
//  pays: array of TPay;
//  pays_001: array of TPay;
//  pay_002, sub_pay_002: integer;
//  sub_pay_003: double;
//
//  procedure X003;
//  begin
//    with FinOrderRigthFrm do
//    begin
//      //i := i-1;
//      //j := j-1;
//      repeat
//        ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := pays[j].fn_cd;
//        ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := pays[j].fn_des;
//        if F_VAT_ENABLE then
//        begin
//          ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(pays[j].pay);
//          if ss_spilt_order.ActiveSheet.GetCellObject(8, 3).Text='ใบแจ้งค่าใช้จ่าย' then
//          begin
//            if (pays[j].pay1>0) then
//              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pays[j].pay1);
////            if (pay_002 - trunc(pays[j].pay)<0) then
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pay_002);
////              pays[j].pay := trunc(pays[j].pay)-pay_002;
////            end
////            else
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pays[j].pay);
////              pay_002 := pay_002 - trunc(pays[j].pay);
////              pays[j].pay := 0;
////            end;
//          end;
//          if ss_spilt_order.ActiveSheet.GetCellObject(11, 3).Text='ใบแจ้งค่าใช้จ่าย' then
//          begin
//            if (pays[j].pay1>0) then
//              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pays[j].pay1);
////            if (pay_002 - trunc(pays[j].pay)<0) then
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pay_002);
////              pays[j].pay := trunc(pays[j].pay)-pay_002;
////            end
////            else
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pays[j].pay);
////              pay_002 := pay_002 - trunc(pays[j].pay);
////              pays[j].pay := 0;
////            end;
//          end;
//          if ss_spilt_order.ActiveSheet.GetCellObject(14, 3).Text='ใบแจ้งค่าใช้จ่าย' then
//          begin
//            if (pays[j].pay1>0) then
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
////            if (pay_002 - trunc(pays[j].pay)<0) then
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
////              pays[j].pay := trunc(pays[j].pay)-pay_002;
////            end
////            else
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
////              pay_002 := pay_002 - trunc(pays[j].pay);
////              pays[j].pay := 0;
////            end;
//          end;
//          if ss_spilt_order.ActiveSheet.GetCellObject(17, 3).Text='ใบแจ้งค่าใช้จ่าย' then
//          begin
//            if (pays[j].pay1>0) then
//              ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pays[j].pay1);
////            if (pay_002 - trunc(pays[j].pay)<0) then
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
////              pays[j].pay := trunc(pays[j].pay)-pay_002;
////            end
////            else
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
////              pay_002 := pay_002 - trunc(pays[j].pay);
////              pays[j].pay := 0;
////            end;
//          end;
//          if ss_spilt_order.ActiveSheet.GetCellObject(20, 3).Text='ใบแจ้งค่าใช้จ่าย' then
//          begin
//            if (pays[j].pay1>0) then
//              ss_spilt_order.ActiveSheet.GetCellObject(20, i).Text := FloatToStr(pays[j].pay1);
////            if (pay_002 - trunc(pays[j].pay)<0) then
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
////              pays[j].pay := trunc(pays[j].pay)-pay_002;
////            end
////            else
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
////              pay_002 := pay_002 - trunc(pays[j].pay);
////              pays[j].pay := 0;
////            end;
//          end;
//
//          if ss_spilt_order.ActiveSheet.GetCellObject(23, 3).Text='ใบแจ้งค่าใช้จ่าย' then
//          begin
//            if (pays[j].pay1>0) then
//              ss_spilt_order.ActiveSheet.GetCellObject(23, i).Text := FloatToStr(pays[j].pay1);
////            if (pay_002 - trunc(pays[j].pay)<0) then
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
////              pays[j].pay := trunc(pays[j].pay)-pay_002;
////            end
////            else
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
////              pay_002 := pay_002 - trunc(pays[j].pay);
////              pays[j].pay := 0;
////            end;
//          end;
//        end
//        else
//        begin
//          ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//          ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//        end;
//        //ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
//        //ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
//        inc(i);
//        inc(j);
//      until (J >= cds_search.RecordCount);
//    end;
//  end;
//
//  label l1;
//  label l2;
//  label l3;
//begin
//  //if FinOrderRigthFrm=nil then
//  {if cds_search.FieldByName('fn_pay').AsFloat=0 then
//  begin
//    MessageDlg('ไม่มีรายการเก็บเงิน', mtWarning, [mbOK], 0);
//    exit;
//  end;}
//  if FinOrderRigthFrm=nil then
//    FinOrderRigthFrm := TFinOrderRigthFrm.Create(Application);
//  //FinOrderRigthFrm
//  //dm_master.GetBCAR;
//  dm_master.GetDBMasterTranfer;
//  with FinOrderRigthFrm do
//  begin
//    try
//      ce_paid.Value := 0;
//
////      MessageWaiting;
//
//      if ShowCashFrm=nil then
//        ShowCashFrm := TShowCashFrm.Create(FinOrderRigthFrm);
//
////      FinOrderRigthFrm.Caption := FinOrderRigthFrm.Caption+' HN : '+HN+' ; ชื่อ : '+ptname;
//      FinOrderRigthFrm.Caption := 'เก็บเงิน(การเงินนอก)'+' HN : '+HN+' ; ชื่อ : '+ptname;
//      ShowCashFrm.l_name.Caption := 'HN : '+HN+' ; ชื่อ : '+ptname;
//      Fcds_search := cds_search;
//      Fcds_pay    := cds_pay;
//
//      //DataSource2.DataSet := Fcds_search;
//      //DataSource3.DataSet := Fcds_pay;
//      cb_noprint.Checked := true;
//      cb_select.Checked := true;
//      Fcds_search.DisableControls;
//      Fcds_pay.DisableControls;
//
//      FHN := HN;
//      cds_rigth.CloneCursor(dm_master.cds_pay, false);
//      cds_rigth2.CloneCursor(dm_master.cds_pay, false);
//
//      md_rigth.Open;
//      FN_Assign := _Assign;
//
//      //cds_doc_type.CloneCursor(dm_master.cds_fnm_document_type, false);
//      cds_doc_type.close;
//      cds_doc_type.CommandText := 'select * from fnm_document_type where fn_doc_type in (''001'', ''002'', ''003'') ';
//      cds_doc_type.Open;
//
//      cds_doc_type2.CloneCursor(cds_doc_type, false);
//      //cds_doc_type2.CloneCursor(dm_master.cds_fnm_document_type, false);
//
//      cds_ar.CloneCursor(dm_master.cds_ar_code, false);
//      cds_ar2.CloneCursor(dm_master.cds_ar_code, false);
//
//      FGroup := Group;
//      ss_spilt_order.ActivePage := 0;
//      ss_spilt_order.ActiveSheet.ClearAll;
//      if dm_master.siLangDispatcher1.ActiveLanguage=1 then
//        ss_spilt_order.LoadFromFile(Path+'Excels\Spliter.xls')
//      else
//      if dm_master.siLangDispatcher1.ActiveLanguage=2 then
//        ss_spilt_order.LoadFromFile(Path+'Excels\Spliter_eng.xls');
//
//
//      cb_vat.Visible := F_VAT_ENABLE;
//
//
//      ss_spilt_order.ShowGrid := false;
//      ss_spilt_order.ShowHeaders := false;
//      ss_spilt_order.OnEditing := nil;
//
//      cds_paiddes.CloneCursor(dm_master.cds_paydes, false);
//      cds_update.RemoteServer := cds_search.RemoteServer;
//      cds_update.ProviderName := cds_search.ProviderName;
//
//      cds_check.RemoteServer := cds_search.RemoteServer;
//      cds_check.ProviderName := cds_search.ProviderName;
//
//      cds_ar_des.RemoteServer := cds_search.RemoteServer;
//      cds_ar_des.ProviderName := cds_search.ProviderName;
//      cmp_str := Assgn_no_cmd;
//      md_cash.Open;
//      try
//        cds_fn_pay := TClientDataSet.Create(Application);
//        cds_fn_pay.RemoteServer := cds_search.RemoteServer;
//        cds_fn_pay.ProviderName := cds_search.ProviderName;
//        S := 'select a.fn_pay_cd, b.fn_pay_des, b.fn_pay_cd1 as fn_doc_type, a.ar_code, (c.firstname||'' ''||c.name1) as ar_name '+
//             'from opt_assign a '+
//             'left join fnm_pay b on (a.fn_pay_cd=b.fn_pay_cd) '+
//             'left join bcar c on(c.code=a.ar_code) ';
//        if fgroup then
//        begin
//          S := S+'where a.pb_cmp_cd='+QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and a.op_hn=')+QtdStr(hn, ' and a.op_vt_no=')+
//               QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and a.op_vt_date=')+
//               QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' ');
//        end
//        else
//        begin
//          //S := S+'where a.op_hn='+QtdStr(hn, ' and a.op_vt_no=')+
//          S := S+'where a.pb_cmp_cd='+QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and a.op_hn=')+QtdStr(hn, ' and a.op_vt_no=')+
//               QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and a.op_asgn_no=')+
//               QtdStr(Fcds_pay.FieldByName('op_asgn_no'), ' and a.op_vt_date=')+
//               QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date').AsDateTime, '');
//        end;
//        S := S+' and (a.OP_ASGN_STS<>''CANCEL'') and a.op_asgn_fn_sts=''''  group by a.fn_pay_cd, '+
//              'a.ar_code, b.fn_pay_cd1, (c.firstname||'' ''||c.name1), b.fn_pay_des order by b.fn_pay_cd1 ';
//        cds_fn_pay.CommandText := S;
//        cds_fn_pay.Open;
//        //cds_fn_pay.Data := cds_fn_pay.DataRequest(cds_fn_pay.CommandText);
//        //cds_fn_pay
//
//        while not cds_fn_pay.Eof do
//        begin
//
////          cds_fn_pay.Filter := 'fn_doc_type=''002''';
////          cds_fn_pay.Filtered := true;
////          if (cds_fn_pay.IsEmpty) then
////          begin
////
////          end;
//
//          md_rigth.Append;
//          md_rigth.FieldByName('fn_pay_cd').AsString := cds_fn_pay.FieldByName('fn_pay_cd').AsString;
//          md_rigth.FieldByName('fn_ar_cd').AsString := cds_fn_pay.FieldByName('ar_code').AsString;
//          md_rigth.FieldByName('fn_doc_type').AsString := cds_fn_pay.FieldByName('fn_doc_type').AsString;
//          md_rigth.Post;
//          cds_fn_pay.Next;
//        end;
//        cds_fn_pay.Close;
//      finally
//        cds_fn_pay.Free;
//      end;
//      cds_search.First;
//      i := 5;
//      Record_count := 0;
//      ss_spilt_order.OnCellChange := nil;
//
//      //fncd_count := 0;
//
//      ss_spilt_order.BeginUpdate;
//      cds_pay_001.Close;
//
//      cds_pay_001.CommandText := 'select a.fn_pay_cd,b.fn_cd, c.fn_desthi, sum(b.fn_amt) as fn_amt from OPT_ASSIGN a '+  //ก่อนโชว์ยาเสียเงินใน ปก.
////      cds_pay_001.CommandText := 'select a.fn_pay_cd,b.fn_cd, c.fn_desthi, sum(b.fn_amt) as fn_amt from OPT_ASSIGN a '+
////          'left join FNT_OP_KEEP b on (a.PB_CMP_CD=b.pb_cmp_cd and a.op_hn=b.op_hn and a.op_vt_date=b.op_vt_date and '+
//          'INNER join FNT_OP_KEEP b on (a.PB_CMP_CD=b.pb_cmp_cd and a.op_hn=b.op_hn and a.op_vt_date=b.op_vt_date and '+
//          'a.op_vt_no=b.op_vt_no and a.op_asgn_date=b.op_asgn_date and a.op_asgn_no=b.op_asgn_no) '+
//          'left join FNM_CODE c on (c.fn_cd=b.fn_cd) '+
//          'where a.pb_cmp_cd='
//          +QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and a.op_hn=')
//          +QtdStr(hn, ' and a.op_vt_no=')
//          +QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and a.op_vt_date=')
////          +QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' and b.fn_cd is not null  group by a.fn_pay_cd,b.fn_cd, c.fn_desthi');
//          +QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' and a.FN_PAY_CD=''1'' group by a.fn_pay_cd,b.fn_cd, c.fn_desthi'); //ก่อนโชว์ยาเสียเงินใน ปก.
//      cds_pay_001.Open;
//
////      SetLength(pays_001, cds_pay_001.RecordCount);
////      while not cds_pay_001.Eof do
////      begin
////        pays[j].fn_cd := cds_pay_001.FieldByName('fn_cd').AsString;
////        pays[j].fn_des := cds_pay_001.FieldByName('fn_desthi').AsString;
////        pays[j].pay := cds_pay_001.FieldByName('fn_amt').AsFloat;
////        pays[j].pay1 := cds_pay_001.FieldByName('fn_amt').AsFloat;
////        //spays[j].orderby := cds_pay_001.FieldByName('fn_orderby').AsInteger;
////        inc(j);
////        cds_pay_001.Next;
////      end;
//
//
//
//      // พี่นะ ก่อน ปก > 1
//      cds_pay_002.Close;
//      cds_pay_002.CommandText := 'select fn_amount from OPT_ASSIGN '
//        +'where pb_cmp_cd='+QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and op_hn=')+QtdStr(hn, ' and op_vt_no=')
//        +QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and op_vt_date=')
//        +QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' and fn_amount>0 ');
//      cds_pay_002.Open;
//      cds_pay_002.First;
//      pay_002 := 0;
//      Insurance_count := 0;
//      if (not cds_pay_002.IsEmpty) then
//      begin
//        pay_002 := cds_pay_002.FieldByName('fn_amount').AsInteger;
//        Insurance_count := 1;
//      end;
////      cds_pay_002.Close;
//
//
////      SetLength(pays, cds_pay_001.RecordCount);
//      SetLength(pays, cds_search.RecordCount); //ก่อนโชว์ยาเสียเงินใน ปก.
//      j := 0;
//      while not cds_search.Eof do
//      begin
//        cds_pay_001.Filtered := false;
////        cds_pay_001.Filter := 'fn_cd='''+cds_search.FieldByName('fn_cd').AsString+''' '; //ก่อนโชว์ยาเสียเงินใน ปก.
//        cds_pay_001.Filter := 'fn_pay_cd = '''+cds_search.FieldByName('fn_pay_cd').AsString+''' '; //ก่อนโชว์ยาเสียเงินใน ปก.
//        cds_pay_001.Filtered := true;
//        if (cds_pay_001.IsEmpty) then
//        begin
//          pays[j].fn_cd := cds_search.FieldByName('fn_cd').AsString;
//          pays[j].fn_des := cds_search.FieldByName('fn_desthi').AsString;
//          pays[j].pay := cds_search.FieldByName('total_pay').AsFloat;
//          pays[j].pay1 := cds_search.FieldByName('total_pay').AsFloat;
//          pays[j].orderby := cds_search.FieldByName('fn_orderby').AsInteger;
//          inc(j);
//        end;
//        cds_search.Next;
//      end;
//      cds_search.First;
//
//
//      if pay_002>0 then
//      begin
//        j := 0;
//        Insurance_count := 1;
//        repeat
//          ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := pays[j].fn_cd;
//          ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := pays[j].fn_des;
//          F_VAT_ENABLE := true;
//          if F_VAT_ENABLE then
//          begin
//            ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(pays[j].pay);
//            if ss_spilt_order.ActiveSheet.GetCellObject(8, 3).Text='ใบแจ้งหนี้' then
//            begin
//              if (pay_002 - trunc(pays[j].pay)<0) then
//              begin
//                ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pay_002);
//                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//                X003;
//              end
//              else
//              begin
//                ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pays[j].pay);
//                pay_002 := pay_002 - trunc(pays[j].pay);
//                pays[j].pay1 := 0;
//              end;
//            end;
//
//            if (ss_spilt_order.ActiveSheet.GetCellObject(11, 3).Text='ใบแจ้งหนี้')  and (Insurance_count = 1) then
//            begin
//              if (pay_002 - trunc(pays[j].pay)<0) then
//              begin
//
//                ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pay_002);
//                if cds_pay_002.RecordCount >= 2 then
//                begin
//                  pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//                  {ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
//                  pays[j].pay1 := 0; }
//
//                  cds_pay_002.Next;
//
//                  if pays[j].pay1 < cds_pay_002.FieldByName('fn_amount').AsFloat then
//                  begin
//                    cds_pay_002.Prior;
//                    ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
//                    pays[j].pay1 := 0;
//                    goto l2;
//                  end;
//
//                  pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//
//                  cds_pay_002.Next;
//                  sub_pay_003 := pays[j].pay1-cds_pay_002.FieldByName('fn_amount').AsFloat;
//
//                  if sub_pay_003 <=  pays[j].pay1 then
//                  begin
//                    ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(cds_pay_002.FieldByName('fn_amount').AsFloat);
//                    cds_pay_002.Prior;
//                    pays[j].pay1 := sub_pay_003;
//                    if pays[j].pay1 > 0 then
//                      X003;
////                    if ((StrToInt(ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text)-pay_002) - trunc(pays[j].pay)<0) then
////                    begin
//////                      ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
////                      pays[j].pay1 := sub_pay_003;
////                      X003;
////                    end
//                  end
//                  else
//                  begin
//                    ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
//                    pays[j].pay1 := 0;
//                  end;
//
//                end;
//
////                pay_002 := pay_002 - trunc(pays[j].pay);
////                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//l2:
//                if cds_pay_002.RecordCount > 1 then
//                begin
//                  sub_pay_002 := (pay_002 - trunc(pays[j].pay));
//                  inc(Insurance_count);
//                  cds_pay_002.Next;
//                  pay_002 := (cds_pay_002.FieldByName('fn_amount').asinteger+sub_pay_002);
//                  goto l1
//                end;
//              end;
//
//              if (pay_002 - trunc(pays[j].pay)<0) then
//              begin
//                ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pay_002);
//                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//                X003;
//              end
//              else
//              begin
//                ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pays[j].pay);
//                pay_002 := pay_002 - trunc(pays[j].pay);
//                pays[j].pay1 := 0;
//
//              end;
//            end;
////            l1:
//            if (ss_spilt_order.ActiveSheet.GetCellObject(14, 3).Text='ใบแจ้งหนี้') and (Insurance_count = 2) then
//            begin
//              if (pay_002 - trunc(pays[j].pay)<0) then
//              begin
//
//                ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//                if cds_pay_002.RecordCount >= 2 then
//                begin
//                  pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//
//                  if cds_pay_002.RecordCount > 2 then
//                  begin
//
//
//                    pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//                    {ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
//                    pays[j].pay1 := 0; }
//
//                    cds_pay_002.Next;
//
//                    if pays[j].pay1 < cds_pay_002.FieldByName('fn_amount').AsFloat then
//                    begin
//                      cds_pay_002.Prior;
//                      ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pays[j].pay1);
//                      pays[j].pay1 := 0;
//                      goto l3;
//                    end;
//
//                    pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//                    cds_pay_002.Next;
//
//                    sub_pay_003 := pays[j].pay1-cds_pay_002.FieldByName('fn_amount').AsFloat;
//
//
//                    if sub_pay_003 <=  pays[j].pay1 then
//                    begin
//                      ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(cds_pay_002.FieldByName('fn_amount').AsFloat);
//                      cds_pay_002.Prior;
//                      pays[j].pay1 := sub_pay_003;
//                      if pays[j].pay1 > 0 then
//                        X003;
//  //                    if ((StrToInt(ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text)-pay_002) - trunc(pays[j].pay)<0) then
//  //                    begin
//  ////                      ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//  //                      pays[j].pay1 := sub_pay_003;
//  //                      X003;
//  //                    end
//                    end
//                    else
//                    begin
//                      ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pays[j].pay1);
//                      pays[j].pay1 := 0;
//                    end;
//                  end
//                  else
//                  begin
////                    ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//                    pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//                    X003;
//                    goto l1
//                  end;
//                end;
//
////                pay_002 := pay_002 - trunc(pays[j].pay);
////                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//l3:
//                if cds_pay_002.RecordCount > 1 then
//                begin
//                  sub_pay_002 := (pay_002 - trunc(pays[j].pay));
//                  inc(Insurance_count);
//                  cds_pay_002.Next;
//                  pay_002 := (cds_pay_002.FieldByName('fn_amount').asinteger+sub_pay_002);
//                  goto l1
//                end;
//              end;
//
//              if (pay_002 - trunc(pays[j].pay)<0) then
//              begin
//                ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//                X003;
//              end
//              else
//              begin
//                ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
//                pay_002 := pay_002 - trunc(pays[j].pay);
//                pays[j].pay1 := 0;
//              end;
//            end;
//
////            if (ss_spilt_order.ActiveSheet.GetCellObject(17, 3).Text='ใบแจ้งหนี้') and (Insurance_count = 3) then
////            begin
////              if (pay_002 - trunc(pays[j].pay)<0) then
////              begin
////                ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pay_002);
////                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
////                X003;
////              end
////              else
////              begin
////                ss_spilt_order.ActiveSheet.GetCellObject(21, i).Text := FloatToStr(pays[j].pay);
////                pay_002 := pay_002 - trunc(pays[j].pay);
////                pays[j].pay1 := 0;
////              end;
////
////
////           {   if (pay_002 - trunc(pays[j].pay)<0) then
////              begin
////
////                ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pay_002);
////                if cds_pay_002.RecordCount = 3 then
////                begin
////                  pays[j].pay1 := trunc(pays[j].pay)-pay_002;
////                  ss_spilt_order.ActiveSheet.GetCellObject(20, i).Text := FloatToStr(pays[j].pay1);
////                  pays[j].pay1 := 0;
////                end;
////
//////                pay_002 := pay_002 - trunc(pays[j].pay);
//////                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
////                if cds_pay_002.RecordCount > 1 then
////                begin
////                  sub_pay_002 := (pay_002 - trunc(pays[j].pay));
////                  inc(Insurance_count);
////                  cds_pay_002.Next;
////                  pay_002 := (cds_pay_002.FieldByName('fn_amount').asinteger+sub_pay_002);
//////                  goto l1
////                end;
////              end;  }
////
////              if (pay_002 - trunc(pays[j].pay)<0) then
////              begin
////                ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pay_002);
////                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
////                X003;
////              end
////              else
////              begin
////                ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pays[j].pay);
////                pay_002 := pay_002 - trunc(pays[j].pay);
////                pays[j].pay1 := 0;
////              end;
////
////
////            end;
//
//          end
//          else
//          begin
//            ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//            ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//          end;
//          l1:
//          //ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
//          //ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
//          inc(i);
//          inc(j);
//
//        until ((J >= cds_search.RecordCount) or (pay_002<0));
//        //Dec(i);
//
//
//        //////////////////  เพิ่มทีหลัง  ยาเสียเงินใน ปก.
////        cds_pay_001.Close;
////
//////        cds_pay_001.CommandText := 'select b.fn_cd, c.fn_desthi, sum(b.fn_amt) as fn_amt from OPT_ASSIGN a '+  //ก่อนโชว์ยาเสียเงินใน ปก.
////        cds_pay_001.CommandText := 'select a.fn_pay_cd,b.fn_cd, c.fn_desthi, sum(b.fn_amt) as fn_amt from OPT_ASSIGN a '+
////            'left join FNT_OP_KEEP b on (a.PB_CMP_CD=b.pb_cmp_cd and a.op_hn=b.op_hn and a.op_vt_date=b.op_vt_date and '+
////            'a.op_vt_no=b.op_vt_no and a.op_asgn_date=b.op_asgn_date and a.op_asgn_no=b.op_asgn_no) '+
////            'left join FNM_CODE c on (c.fn_cd=b.fn_cd) '+
////            'where a.pb_cmp_cd='
////            +QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and a.op_hn=')
////            +QtdStr(hn, ' and a.op_vt_no=')
////            +QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and a.op_vt_date=')
//////            +QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' and b.fn_cd is not null  group by a.fn_pay_cd,b.fn_cd, c.fn_desthi');
////            +QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' and a.FN_PAY_CD=''1'' group by b.fn_cd, c.fn_desthi'); //ก่อนโชว์ยาเสียเงินใน ปก.
////        cds_pay_001.Open;
//
//        //////////////////  edn เพิ่มทีหลัง ยาเสียเงินใน ปก.
//
////  begin 2024-06-05
////        cds_pay_001.Filtered := false;
//////        cds_pay_001.Filter := 'fn_cd=''110301'' and fn_pay_cd = ''1'' '; //ก่อนโชว์ยาเสียเงินใน ปก.
////        cds_pay_001.First;
////        if (not cds_pay_001.IsEmpty) then
////        begin
//////          i := cds_search.RecordCount+5;
////          i := cds_search.RecordCount-cds_pay_001.RecordCount+5; //ก่อนโชว์ยากเสียเงินใน ปก.
////          while (not cds_pay_001.Eof) do
////          begin
////            if trim(cds_pay_001.FieldByName('fn_cd').AsString)<>'' then
////            begin
////              ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := cds_pay_001.FieldByName('fn_cd').AsString;
////              ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := cds_pay_001.FieldByName('fn_desthi').AsString;
////              if F_VAT_ENABLE then
////              begin
////                ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(cds_pay_001.FieldByName('fn_amt').AsFloat);
////                ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(cds_pay_001.FieldByName('fn_amt').AsFloat);
////              end
////              else
////              begin
////                ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_pay_001.FieldByName('fn_amt').AsFloat));
////                ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_pay_001.FieldByName('fn_amt').AsFloat));
////              end;
////              inc(i);
////            end;
////            cds_pay_001.Next;
////          end;
////        end;
////        cds_pay_001.Close;
////  end 2024-06-05
//
//      end
//      else
//      begin
//        while (not cds_search.Eof) do
//        begin
//          ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := cds_search.FieldByName('fn_cd').AsString;
//          ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := cds_search.FieldByName('fn_desthi').AsString;
//          if ss_spilt_order.ActiveSheet.GetCellObject(11, 3).Text='ใบแจ้งค่าใช้จ่าย' then
//          begin
//            if F_VAT_ENABLE then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
//              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//            end;
//            ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
//            ss_spilt_order.ActiveSheet.GetCellObject(12, i).Text := '0';
//          end
//          else
//          begin
//            if F_VAT_ENABLE then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
//              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
//            end;
//            ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
//            ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
//          end;
//
//
//          inc(i);
//
//
//
//          cds_search.Next;
//        end;
//
//      end;
//
//      cds_pay_001.Close;
//
//      ss_spilt_order.EndUpdate;
//
//      Record_count := i-5;
//      //fncd_count := i;
//
//
//      {i := 5;
//      Record_count := 0;
//      cds_search.First;
//      while not cds_search.Eof do
//      begin
//        ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
//        ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
//        inc(i);
//        inc(Record_count);
//        cds_search.Next;
//      end;
//      }
//
//      ss_spilt_order.OnEditing := ss_spilt_orderEditing;
//      ss_spilt_order.ActiveCell := Point(fnmop_StartCol, fnmop_StartRow);
//      Paid;
//
//      cds_pay_balanced.RemoteServer := Fcds_search.RemoteServer;
//      cds_pay_balanced.ProviderName := 'dsp_cmd';
//      cds_pay_balanced.CommandText := 'select '+
//                                      'recno, op_hn, op_vt_no, op_vt_date, '+
//                                      'op_asgn_no, op_asgn_date, '+
//                                      'fn_cd, total_pay, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, '+
//                                      'sum(total_balanced) as total_balanced '+
//                                      'from '+
//                                      'fin_pay_balanced where op_hn='''+FHN+''' and op_vt_no='+
//                                      QtdStr(Fcds_pay.fieldbyname('op_vt_no'), ' and op_vt_date=')+
//                                      QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('op_vt_date'), ' ')+cmp_str+
//                                      ' group by '+
//                                      'recno, op_hn, op_vt_no, op_vt_date, '+
//                                      'op_asgn_no, op_asgn_date, '+
//                                      'fn_cd, total_pay, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt ';
//      cds_pay_balanced.Data := cds_pay_balanced.DataRequest(cds_pay_balanced.CommandText);
//
//      cds_pay_balanced.Filter := 'total_balanced<0';
//      cds_pay_balanced.Filtered := true;
//
//      xfn_cd := TStringList.Create;
//      xpay_balanced := TStringList.Create;
//      try
//        while not cds_pay_balanced.Eof do
//        begin
//          xfn_cd.Add(cds_pay_balanced.fieldbyname('fn_cd').AsString);
//          xpay_balanced.Add(FloatToStr(abs(cds_pay_balanced.fieldbyname('total_balanced').AsFloat)));
//          cds_pay_balanced.Next;
//        end;
//
//        for i:=0 to xfn_cd.Count-1 do
//        begin
////          cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and df_amt = 0 and total_balanced='+(xpay_balanced[i]);
//          cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and total_balanced='+(xpay_balanced[i]);
//          if not cds_pay_balanced.IsEmpty then
//          begin
//            cds_pay_balanced.Edit;
//            cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := 0;
//            cds_pay_balanced.Post;
////            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and df_amt = 0 and total_balanced=-'+(xpay_balanced[i]);
//            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+'''and total_balanced=-'+(xpay_balanced[i]);
//            cds_pay_balanced.Edit;
//            cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := 0;
//            cds_pay_balanced.Post;
////            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and df_amt = 0 and total_balanced='+(xpay_balanced[i]);
//            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and total_balanced='+(xpay_balanced[i]);
//          end
//          else
//          begin
//            total_balanced := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency;
//            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+'''';
//            while (not cds_pay_balanced.Eof) and (total_balanced>0) do
//            begin
//              if cds_pay_balanced.fieldbyname('total_balanced').AsCurrency>total_balanced then
//              begin
//                cds_pay_balanced.Edit;
//                cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency-total_balanced;
//                cds_pay_balanced.Post;
//                total_balanced := 0;
//              end
//              else
//              begin
//                temp_balanced := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency;
//                cds_pay_balanced.Edit;
//                cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := total_balanced-temp_balanced;
//                cds_pay_balanced.Post;
//                total_balanced := total_balanced-temp_balanced;
//              end;
//              cds_pay_balanced.Next;
//            end;
//          end;
//        end;
//
//        cds_pay_balanced.Filter := 'total_balanced=0';
//
//        while not cds_pay_balanced.Eof do
//        begin
//          cds_pay_balanced.Delete;
//        end;
//
//        cds_pay_balanced.Filtered := false;
//
//
//      finally
//        xfn_cd.Free;
//        xpay_balanced.Free;
//      end;
//      Fcds_search.EnableControls;
//      Fcds_pay.EnableControls;
//
//      ss_spilt_order.OnCellChange := ss_spilt_orderCellChange;
//
//      {s :='select a.FN_DEPOSIT_NO, '+
//          'sum(b.FN_DEPOSIT_AMT) as fn_deposit_amt, '+
//          '(select sum(fn_deposit_amt) from fnt_pay_deposit where fn_deposit_no=a.fn_deposit_no and fn_deposit_sts='''') '+
//          'as FN_PAY_DEPOSIT_AMT '+
//          'from fnt_head_deposit a left join fnt_detail_deposit b on(b.fn_deposit_no=a.fn_deposit_no) '+
//          'where a.op_hn='''+HN+''' and a.fn_deposit_sts='''' group by a.FN_DEPOSIT_NO';
//      cds_deposit.Data := cds_deposit.DataRequest(S);
//
//      if not cds_deposit.IsEmpty then
//      begin
//        deposit_amt := cds_deposit.FieldByName('FN_DEPOSIT_AMT').AsFloat-cds_deposit.FieldByName('FN_PAY_DEPOSIT_AMT').AsFloat;
//        deposit_no  := cds_deposit.FieldByName('FN_DEPOSIT_NO').AsString;
//        Label6.Caption :=
//        ce_deposit.Value := deposit_amt;
//      end
//      else
//      begin
//        deposit_amt := 0;
//        deposit_no := '';
//      end;
//      cds_deposit.Close;}
//
//      deposit_amt := 0;
//      //deposit_paid := 0;
//      s := 'select a.fn_deposit_no, '+
//      'sum(b.fn_deposit_amt) as fn_deposit_total_amt, '+
//      '(select (case when sum(fn_deposit_amt) is null then 0.00 else sum(fn_deposit_amt) end) from fnt_pay_deposit '+
//      'where fn_deposit_no=a.fn_deposit_no and fn_deposit_sts='''') as deposit_paid '+
//      'from '+
//      'fnt_head_deposit a '+
//      'left join fnt_detail_deposit b '+
//      'on(a.op_hn=b.op_hn and b.fn_deposit_no=a.fn_deposit_no) '+
//      'where a.op_hn='+QtdStr(FHN, ' and a.fn_deposit_sts='''' ')+
//      'group by a.fn_deposit_no ';
//
//      cds_update.Data := cds_update.DataRequest(s);
//      if not cds_update.IsEmpty then
//      begin
//        deposit_no := cds_update.FieldByName('fn_deposit_no').AsString;
//        //deposit_amt := cds_update.FieldByName('fn_deposit_total_amt').AsFloat;
//        deposit_amt := cds_update.FieldByName('fn_deposit_total_amt').AsFloat-cds_update.FieldByName('deposit_paid').AsFloat;
//        {if deposit_amt-deposit_paid>0 then
//        begin
//          //e_deposit.Text := FormatFloat('#,##0.00', deposit_amt);
//          //e_deposit_paid.Text := FormatFloat('#,##0.00', deposit_paid);
//          //e_deposit_remain.Text := FormatFloat('#,##0.00', deposit_amt-deposit_paid);
//        end;}
//      end
//      else
//      begin
//        deposit_no:='';
//      end;
//      cds_update.Close;
//      Label6.Caption := FormatFloat('#,##0.00', deposit_amt);
//      ce_deposit.Value := deposit_amt;
//      //cs_spilt_orderExit(nil);
//
//      //DataSource1.DataSet := cds_paiddes;
//
//      ss_spilt_order.Visible := true;
//      //SetRoundMode(rmDown);
//      MessageWaiting(false);
//      //ss_spilt_orderExit(nil);
//      if ShowModal=ID_OK then
//      begin
//        result := true;
//        Err := true;
//      end;
//    finally
//      //if ShowCashFrm<>nil then
//        //ShowCashFrm.Free;
//      //SetRoundMode(rmNearest);
//      cds_rigth.Close;
//      cds_ar.Close;
//      md_rigth.close;
//      md_cash.Close;
//      assign.Free;
//      //Free;
//    end;
//  end;
//end;

function FinOrderRigthXExec(cds_search: TClientDataSet; companyCode: string; HN: string; vtNo: integer; vtDate, asgnDate: TDateTime; asgnNo: integer; Group: boolean; {_Assign: TFN_Assign; ptname: string; }optimize: boolean): boolean;
var
  CB: TcxComboBox;
  D: Double;
  EditValue: Variant;
  Err: boolean;
  ErrText: TCaption;
  S, asgn, fn_cd: string;
  lhn, ptname: string;
  i, j, Insurance_count: integer;
  xfn_cd, xpay_balanced:  TStringList;
  cds_fn_pay: TClientDataSet;
  total_balanced, temp_balanced: Currency;
  pays: array of TPay;
  pays_001: array of TPay;
  pay_002, sub_pay_002: integer;
  sub_pay_003: double;

  procedure X003;
  begin
    with FinOrderRigthFrm do
    begin
      //i := i-1;
      //j := j-1;
      repeat
        ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := pays[j].fn_cd;
        ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := pays[j].fn_des;
        if F_VAT_ENABLE then
        begin
          ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(pays[j].pay);
          if ss_spilt_order.ActiveSheet.GetCellObject(8, 3).Text='��駤�������' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;
          if ss_spilt_order.ActiveSheet.GetCellObject(11, 3).Text='��駤�������' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;
          if ss_spilt_order.ActiveSheet.GetCellObject(14, 3).Text='��駤�������' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;
          if ss_spilt_order.ActiveSheet.GetCellObject(17, 3).Text='��駤�������' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;
          if ss_spilt_order.ActiveSheet.GetCellObject(20, 3).Text='��駤�������' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(20, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;

          if ss_spilt_order.ActiveSheet.GetCellObject(23, 3).Text='��駤�������' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(23, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;
        end
        else
        begin
          ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
          ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
        end;
        //ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
        //ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
        inc(i);
        inc(j);
      until (J >= cds_search.RecordCount);
    end;
  end;

  label l1;
  label l2;
  label l3;
begin
  //if FinOrderRigthFrm=nil then
  {if cds_search.FieldByName('fn_pay').AsFloat=0 then
  begin
    MessageDlg('�������¡�����Թ', mtWarning, [mbOK], 0);
    exit;
  end;}
  if FinOrderRigthFrm=nil then
    FinOrderRigthFrm := TFinOrderRigthFrm.Create(Application);
  //FinOrderRigthFrm
  //dm_master.GetBCAR;
  dm_master.GetDBMasterTranfer;
  with FinOrderRigthFrm do
  begin
    try
      ce_paid.Value := 0;

//      MessageWaiting;

      if ShowCashFrm=nil then
        ShowCashFrm := TShowCashFrm.Create(FinOrderRigthFrm);

//      FinOrderRigthFrm.Caption := FinOrderRigthFrm.Caption+' HN : '+HN+' ; ���� : '+ptname;
//      cds_xupdate.CommandText := 'SELECT a.op_hn, b.OP_HN_LOCAL, a.op_name||''  ''||a.op_sname AS ptname FROM opm_pt a '+
//                  'LEFT JOIN opm_pt_local b ON (a.op_hn=b.op_hn) '+
//                  'WHERE b.pb_cmp_cd='''+companyCode+''' AND a.op_hn='''+HN+''';';
//      try
//        cds_xupdate.open;
//        lhn := cds_xupdate.fieldbyname('OP_HN_LOCAL').AsString;
//        ptname := cds_xupdate.fieldbyname('ptname').AsString;
//      finally
//        cds_xupdate.Close;
//      end;


      FinOrderRigthFrm.Caption := 'เก็บเงิน(การเงินนอก)'+' HN : '+HN+' ; ชื่อ : '+ptname;
      ShowCashFrm.l_name.Caption := 'HN : '+HN+' ; ชื่อ : '+ptname;
      Fcds_search := cds_search;
      //Fcds_pay    := cds_pay;
      //DataSource3.DataSet := Fcds_search;
      //DataSource4.DataSet := Fcds_pay;

      //DataSource2.DataSet := Fcds_search;
      //DataSource3.DataSet := Fcds_pay;
      cb_noprint.Checked := true;
      cb_select.Checked := true;
      Fcds_search.DisableControls;
      //Fcds_pay.DisableControls;

      FHN := HN;
      cds_rigth.CloneCursor(dm_master.cds_pay, false);
      cds_rigth2.CloneCursor(dm_master.cds_pay, false);

      md_rigth.Open;
      //FN_Assign := _Assign;

      //cds_doc_type.CloneCursor(dm_master.cds_fnm_document_type, false);
      cds_doc_type.close;
      cds_doc_type.CommandText := 'select * from fnm_document_type where fn_doc_type in (''001'', ''002'', ''003'') ';
      cds_doc_type.Open;

      cds_doc_type2.CloneCursor(cds_doc_type, false);
      //cds_doc_type2.CloneCursor(dm_master.cds_fnm_document_type, false);

      cds_ar.CloneCursor(dm_master.cds_ar_code, false);
      cds_ar2.CloneCursor(dm_master.cds_ar_code, false);

      FGroup := Group;
      ss_spilt_order.ActivePage := 0;
      ss_spilt_order.ActiveSheet.ClearAll;
      if dm_master.siLangDispatcher1.ActiveLanguage=1 then
        ss_spilt_order.LoadFromFile(Path+'Excels\Spliter.xls')
      else
      if dm_master.siLangDispatcher1.ActiveLanguage=2 then
        ss_spilt_order.LoadFromFile(Path+'Excels\Spliter_eng.xls');


      cb_vat.Visible := F_VAT_ENABLE;


      ss_spilt_order.ShowGrid := false;
      ss_spilt_order.ShowHeaders := false;
      ss_spilt_order.OnEditing := nil;

      cds_paiddes.CloneCursor(dm_master.cds_paydes, false);
      cds_update.RemoteServer := cds_search.RemoteServer;
      cds_update.ProviderName := cds_search.ProviderName;

      cds_check.RemoteServer := cds_search.RemoteServer;
      cds_check.ProviderName := cds_search.ProviderName;

      cds_ar_des.RemoteServer := cds_search.RemoteServer;
      cds_ar_des.ProviderName := cds_search.ProviderName;
      //cmp_str := Assgn_no_cmd;
      md_cash.Open;
      try
        cds_fn_pay := TClientDataSet.Create(Application);
        cds_fn_pay.RemoteServer := cds_search.RemoteServer;
        cds_fn_pay.ProviderName := cds_search.ProviderName;
        S := 'select a.fn_pay_cd, b.fn_pay_des, b.fn_pay_cd1 as fn_doc_type, a.ar_code, (c.firstname||'' ''||c.name1) as ar_name '+
             'from opt_assign a '+
             'left join fnm_pay b on (a.fn_pay_cd=b.fn_pay_cd) '+
             'left join bcar c on(c.code=a.ar_code) ';
        if fgroup then
        begin
          S := S+'where a.pb_cmp_cd='+QtdStr(companyCode, ' and a.op_hn=')+QtdStr(hn, ' and a.op_vt_no=')+
               QtdStr(vtNo, ' and a.op_vt_date=')+
               QtdBDMY_WO_TIME(vtDate, ' ');
        end
        else
        begin
          //S := S+'where a.op_hn='+QtdStr(hn, ' and a.op_vt_no=')+
          S := S+'where a.pb_cmp_cd='+QtdStr(companyCode, ' and a.op_hn=')+QtdStr(hn, ' and a.op_vt_no=')+
               QtdStr(vtNo, ' and a.op_asgn_no=')+
               QtdStr(asgnNo, ' and a.op_vt_date=')+
               QtdBDMY_WO_TIME(vtDate, '');
        end;
        S := S+' and (a.OP_ASGN_STS<>''CANCEL'') and a.op_asgn_fn_sts=''''  group by a.fn_pay_cd, '+
              'a.ar_code, b.fn_pay_cd1, (c.firstname||'' ''||c.name1), b.fn_pay_des order by b.fn_pay_cd1 ';
        cds_fn_pay.CommandText := S;
        cds_fn_pay.Open;
        //cds_fn_pay.Data := cds_fn_pay.DataRequest(cds_fn_pay.CommandText);
        //cds_fn_pay

        while not cds_fn_pay.Eof do
        begin

//          cds_fn_pay.Filter := 'fn_doc_type=''002''';
//          cds_fn_pay.Filtered := true;
//          if (cds_fn_pay.IsEmpty) then
//          begin
//
//          end;

          md_rigth.Append;
          md_rigth.FieldByName('fn_pay_cd').AsString := cds_fn_pay.FieldByName('fn_pay_cd').AsString;
          md_rigth.FieldByName('fn_ar_cd').AsString := cds_fn_pay.FieldByName('ar_code').AsString;
          md_rigth.FieldByName('fn_doc_type').AsString := cds_fn_pay.FieldByName('fn_doc_type').AsString;
          md_rigth.Post;
          cds_fn_pay.Next;
        end;
        cds_fn_pay.Close;
      finally
        cds_fn_pay.Free;
      end;
      cds_search.First;
      i := 5;
      Record_count := 0;
      ss_spilt_order.OnCellChange := nil;

      //fncd_count := 0;

      ss_spilt_order.BeginUpdate;
      cds_pay_001.Close;

      cds_pay_001.CommandText := 'select a.fn_pay_cd,b.fn_cd, c.fn_desthi, sum(b.fn_amt) as fn_amt from OPT_ASSIGN a '+
//      cds_pay_001.CommandText := 'select a.fn_pay_cd,b.fn_cd, c.fn_desthi, sum(b.fn_amt) as fn_amt from OPT_ASSIGN a '+
//          'left join FNT_OP_KEEP b on (a.PB_CMP_CD=b.pb_cmp_cd and a.op_hn=b.op_hn and a.op_vt_date=b.op_vt_date and '+
          'INNER join FNT_OP_KEEP b on (a.PB_CMP_CD=b.pb_cmp_cd and a.op_hn=b.op_hn and a.op_vt_date=b.op_vt_date and '+
          'a.op_vt_no=b.op_vt_no and a.op_asgn_date=b.op_asgn_date and a.op_asgn_no=b.op_asgn_no) '+
          'left join FNM_CODE c on (c.fn_cd=b.fn_cd) '+
          'where a.pb_cmp_cd='
          +QtdStr(companyCode, ' and a.op_hn=')
          +QtdStr(hn, ' and a.op_vt_no=')
          +QtdStr(vtNo, ' and a.op_vt_date=')
//          +QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' and b.fn_cd is not null  group by a.fn_pay_cd,b.fn_cd, c.fn_desthi');
          +QtdBDMY_WO_TIME(vtDate, ' and a.FN_PAY_CD=''1'' group by a.fn_pay_cd,b.fn_cd, c.fn_desthi');
      cds_pay_001.Open;

//      SetLength(pays_001, cds_pay_001.RecordCount);
//      while not cds_pay_001.Eof do
//      begin
//        pays[j].fn_cd := cds_pay_001.FieldByName('fn_cd').AsString;
//        pays[j].fn_des := cds_pay_001.FieldByName('fn_desthi').AsString;
//        pays[j].pay := cds_pay_001.FieldByName('fn_amt').AsFloat;
//        pays[j].pay1 := cds_pay_001.FieldByName('fn_amt').AsFloat;
//        //spays[j].orderby := cds_pay_001.FieldByName('fn_orderby').AsInteger;
//        inc(j);
//        cds_pay_001.Next;
//      end;



      // ���� ��͹ �� > 1
      cds_pay_002.Close;
      cds_pay_002.CommandText := 'select fn_amount from OPT_ASSIGN '
        +'where pb_cmp_cd='+QtdStr(companyCode, ' and op_hn=')+QtdStr(hn, ' and op_vt_no=')
        +QtdStr(vtNo, ' and op_vt_date=')
        +QtdBDMY_WO_TIME(vtDate, ' and fn_amount>0 ');
      cds_pay_002.Open;
      cds_pay_002.First;
      pay_002 := 0;
      Insurance_count := 0;
      if (not cds_pay_002.IsEmpty) then
      begin
        pay_002 := cds_pay_002.FieldByName('fn_amount').AsInteger;
        Insurance_count := 1;
      end;
//      cds_pay_002.Close;


//      SetLength(pays, cds_pay_001.RecordCount);
      SetLength(pays, cds_search.RecordCount); //��͹����������Թ� ��.
      j := 0;
      while not cds_search.Eof do
      begin
        cds_pay_001.Filtered := false;
//        cds_pay_001.Filter := 'fn_cd='''+cds_search.FieldByName('fn_cd').AsString+''' '; //��͹����������Թ� ��.
        cds_pay_001.Filter := 'fn_pay_cd = '''+cds_search.FieldByName('fn_pay_cd').AsString+''' '; //��͹����������Թ� ��.
        cds_pay_001.Filtered := true;
        if (cds_pay_001.IsEmpty) then
        begin
          pays[j].fn_cd := cds_search.FieldByName('fn_cd').AsString;
          pays[j].fn_des := cds_search.FieldByName('fn_desthi').AsString;
          pays[j].pay := cds_search.FieldByName('total_pay').AsFloat;
          pays[j].pay1 := cds_search.FieldByName('total_pay').AsFloat;
          pays[j].orderby := cds_search.FieldByName('fn_orderby').AsInteger;
          inc(j);
        end;
        cds_search.Next;
      end;
      cds_search.First;


      if pay_002>0 then
      begin
        j := 0;
        Insurance_count := 1;
        repeat
          ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := pays[j].fn_cd;
          ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := pays[j].fn_des;
          F_VAT_ENABLE := true;
          if F_VAT_ENABLE then
          begin
            ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(pays[j].pay);
            if ss_spilt_order.ActiveSheet.GetCellObject(8, 3).Text='���˹��' then
            begin
              if (pay_002 - trunc(pays[j].pay)<0) then
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pay_002);
                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                X003;
              end
              else
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pays[j].pay);
                pay_002 := pay_002 - trunc(pays[j].pay);
                pays[j].pay1 := 0;
              end;
            end;

            if (ss_spilt_order.ActiveSheet.GetCellObject(11, 3).Text='���˹��')  and (Insurance_count = 1) then
            begin
              if (pay_002 - trunc(pays[j].pay)<0) then
              begin

                ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pay_002);
                if cds_pay_002.RecordCount >= 2 then
                begin
                  pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                  {ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
                  pays[j].pay1 := 0; }

                  cds_pay_002.Next;

                  if pays[j].pay1 < cds_pay_002.FieldByName('fn_amount').AsFloat then
                  begin
                    cds_pay_002.Prior;
                    ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
                    pays[j].pay1 := 0;
                    goto l2;
                  end;

                  pays[j].pay1 := trunc(pays[j].pay)-pay_002;

                  cds_pay_002.Next;
                  sub_pay_003 := pays[j].pay1-cds_pay_002.FieldByName('fn_amount').AsFloat;

                  if sub_pay_003 <=  pays[j].pay1 then
                  begin
                    ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(cds_pay_002.FieldByName('fn_amount').AsFloat);
                    cds_pay_002.Prior;
                    pays[j].pay1 := sub_pay_003;
                    if pays[j].pay1 > 0 then
                      X003;
//                    if ((StrToInt(ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text)-pay_002) - trunc(pays[j].pay)<0) then
//                    begin
////                      ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//                      pays[j].pay1 := sub_pay_003;
//                      X003;
//                    end
                  end
                  else
                  begin
                    ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
                    pays[j].pay1 := 0;
                  end;

                end;

//                pay_002 := pay_002 - trunc(pays[j].pay);
//                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
l2:
                if cds_pay_002.RecordCount > 1 then
                begin
                  sub_pay_002 := (pay_002 - trunc(pays[j].pay));
                  inc(Insurance_count);
                  cds_pay_002.Next;
                  pay_002 := (cds_pay_002.FieldByName('fn_amount').asinteger+sub_pay_002);
                  goto l1
                end;
              end;

              if (pay_002 - trunc(pays[j].pay)<0) then
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pay_002);
                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                X003;
              end
              else
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pays[j].pay);
                pay_002 := pay_002 - trunc(pays[j].pay);
                pays[j].pay1 := 0;

              end;
            end;
//            l1:
            if (ss_spilt_order.ActiveSheet.GetCellObject(14, 3).Text='���˹��') and (Insurance_count = 2) then
            begin
              if (pay_002 - trunc(pays[j].pay)<0) then
              begin

                ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
                if cds_pay_002.RecordCount >= 2 then
                begin
                  pays[j].pay1 := trunc(pays[j].pay)-pay_002;

                  if cds_pay_002.RecordCount > 2 then
                  begin


                    pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                    {ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
                    pays[j].pay1 := 0; }

                    cds_pay_002.Next;

                    if pays[j].pay1 < cds_pay_002.FieldByName('fn_amount').AsFloat then
                    begin
                      cds_pay_002.Prior;
                      ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pays[j].pay1);
                      pays[j].pay1 := 0;
                      goto l3;
                    end;

                    pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                    cds_pay_002.Next;

                    sub_pay_003 := pays[j].pay1-cds_pay_002.FieldByName('fn_amount').AsFloat;


                    if sub_pay_003 <=  pays[j].pay1 then
                    begin
                      ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(cds_pay_002.FieldByName('fn_amount').AsFloat);
                      cds_pay_002.Prior;
                      pays[j].pay1 := sub_pay_003;
                      if pays[j].pay1 > 0 then
                        X003;
  //                    if ((StrToInt(ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text)-pay_002) - trunc(pays[j].pay)<0) then
  //                    begin
  ////                      ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
  //                      pays[j].pay1 := sub_pay_003;
  //                      X003;
  //                    end
                    end
                    else
                    begin
                      ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pays[j].pay1);
                      pays[j].pay1 := 0;
                    end;
                  end
                  else
                  begin
//                    ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
                    pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                    X003;
                    goto l1
                  end;
                end;

//                pay_002 := pay_002 - trunc(pays[j].pay);
//                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
l3:
                if cds_pay_002.RecordCount > 1 then
                begin
                  sub_pay_002 := (pay_002 - trunc(pays[j].pay));
                  inc(Insurance_count);
                  cds_pay_002.Next;
                  pay_002 := (cds_pay_002.FieldByName('fn_amount').asinteger+sub_pay_002);
                  goto l1
                end;
              end;

              if (pay_002 - trunc(pays[j].pay)<0) then
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                X003;
              end
              else
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
                pay_002 := pay_002 - trunc(pays[j].pay);
                pays[j].pay1 := 0;
              end;
            end;

//            if (ss_spilt_order.ActiveSheet.GetCellObject(17, 3).Text='���˹��') and (Insurance_count = 3) then
//            begin
//              if (pay_002 - trunc(pays[j].pay)<0) then
//              begin
//                ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pay_002);
//                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//                X003;
//              end
//              else
//              begin
//                ss_spilt_order.ActiveSheet.GetCellObject(21, i).Text := FloatToStr(pays[j].pay);
//                pay_002 := pay_002 - trunc(pays[j].pay);
//                pays[j].pay1 := 0;
//              end;
//
//
//           {   if (pay_002 - trunc(pays[j].pay)<0) then
//              begin
//
//                ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pay_002);
//                if cds_pay_002.RecordCount = 3 then
//                begin
//                  pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//                  ss_spilt_order.ActiveSheet.GetCellObject(20, i).Text := FloatToStr(pays[j].pay1);
//                  pays[j].pay1 := 0;
//                end;
//
////                pay_002 := pay_002 - trunc(pays[j].pay);
////                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//                if cds_pay_002.RecordCount > 1 then
//                begin
//                  sub_pay_002 := (pay_002 - trunc(pays[j].pay));
//                  inc(Insurance_count);
//                  cds_pay_002.Next;
//                  pay_002 := (cds_pay_002.FieldByName('fn_amount').asinteger+sub_pay_002);
////                  goto l1
//                end;
//              end;  }
//
//              if (pay_002 - trunc(pays[j].pay)<0) then
//              begin
//                ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pay_002);
//                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
//                X003;
//              end
//              else
//              begin
//                ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pays[j].pay);
//                pay_002 := pay_002 - trunc(pays[j].pay);
//                pays[j].pay1 := 0;
//              end;
//
//
//            end;

          end
          else
          begin
            ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
            ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
          end;
          l1:
          //ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
          //ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
          inc(i);
          inc(j);

        until ((J >= cds_search.RecordCount) or (pay_002<0));
        //Dec(i);


        //////////////////  ��������ѧ  �������Թ� ��.
//        cds_pay_001.Close;
//
////        cds_pay_001.CommandText := 'select b.fn_cd, c.fn_desthi, sum(b.fn_amt) as fn_amt from OPT_ASSIGN a '+  //��͹����������Թ� ��.
//        cds_pay_001.CommandText := 'select a.fn_pay_cd,b.fn_cd, c.fn_desthi, sum(b.fn_amt) as fn_amt from OPT_ASSIGN a '+
//            'left join FNT_OP_KEEP b on (a.PB_CMP_CD=b.pb_cmp_cd and a.op_hn=b.op_hn and a.op_vt_date=b.op_vt_date and '+
//            'a.op_vt_no=b.op_vt_no and a.op_asgn_date=b.op_asgn_date and a.op_asgn_no=b.op_asgn_no) '+
//            'left join FNM_CODE c on (c.fn_cd=b.fn_cd) '+
//            'where a.pb_cmp_cd='
//            +QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and a.op_hn=')
//            +QtdStr(hn, ' and a.op_vt_no=')
//            +QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and a.op_vt_date=')
////            +QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' and b.fn_cd is not null  group by a.fn_pay_cd,b.fn_cd, c.fn_desthi');
//            +QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' and a.FN_PAY_CD=''1'' group by b.fn_cd, c.fn_desthi'); //��͹����������Թ� ��.
//        cds_pay_001.Open;

        //////////////////  edn ��������ѧ �������Թ� ��.

        cds_pay_001.Filtered := false;
//        cds_pay_001.Filter := 'fn_cd=''110301'' and fn_pay_cd = ''1'' '; //��͹����������Թ� ��.
        cds_pay_001.First;
        if (not cds_pay_001.IsEmpty) then
        begin
//          i := cds_search.RecordCount+5;
          i := cds_search.RecordCount-cds_pay_001.RecordCount+5; //��͹����ҡ�����Թ� ��.
          while (not cds_pay_001.Eof) do
          begin
            if trim(cds_pay_001.FieldByName('fn_cd').AsString)<>'' then
            begin
              ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := cds_pay_001.FieldByName('fn_cd').AsString;
              ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := cds_pay_001.FieldByName('fn_desthi').AsString;
              if F_VAT_ENABLE then
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(cds_pay_001.FieldByName('fn_amt').AsFloat);
                ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(cds_pay_001.FieldByName('fn_amt').AsFloat);
              end
              else
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_pay_001.FieldByName('fn_amt').AsFloat));
                ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_pay_001.FieldByName('fn_amt').AsFloat));
              end;
              inc(i);
            end;
            cds_pay_001.Next;
          end;
        end;
        //cds_pay_001.Close;

      end
      else
      begin
        while (not cds_search.Eof) do
        begin
          ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := cds_search.FieldByName('fn_cd').AsString;
          ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := cds_search.FieldByName('fn_desthi').AsString;
          if ss_spilt_order.ActiveSheet.GetCellObject(11, 3).Text='��駤�������' then
          begin
            if F_VAT_ENABLE then
            begin
              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
            end
            else
            begin
              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
            end;
            ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
            ss_spilt_order.ActiveSheet.GetCellObject(12, i).Text := '0';
          end
          else
          begin
            if F_VAT_ENABLE then
            begin
              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
            end
            else
            begin
              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
            end;
            ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
            ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
          end;


          inc(i);



          cds_search.Next;
        end;

      end;

      cds_pay_001.Close;

      ss_spilt_order.EndUpdate;

      Record_count := i-5;
      //fncd_count := i;


      {i := 5;
      Record_count := 0;
      cds_search.First;
      while not cds_search.Eof do
      begin
        ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
        ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
        inc(i);
        inc(Record_count);
        cds_search.Next;
      end;
      }

      ss_spilt_order.OnEditing := ss_spilt_orderEditing;
      ss_spilt_order.ActiveCell := Point(fnmop_StartCol, fnmop_StartRow);
      Paid;

      cds_pay_balanced.RemoteServer := Fcds_search.RemoteServer;
      cds_pay_balanced.ProviderName := 'dsp_cmd';
      cds_pay_balanced.CommandText := 'select '+
                                      'recno, op_hn, op_vt_no, op_vt_date, '+
                                      'op_asgn_no, op_asgn_date, '+
                                      'fn_cd, total_pay, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, '+
                                      'sum(total_balanced) as total_balanced '+
                                      'from '+
                                      'fin_pay_balanced where op_hn='''+FHN+''' and op_vt_no='+
                                      QtdStr(vtNo, ' and op_vt_date=')+
                                      QtdBDMY_WO_TIME(vtDate, ' ')+cmp_str+
                                      ' group by '+
                                      'recno, op_hn, op_vt_no, op_vt_date, '+
                                      'op_asgn_no, op_asgn_date, '+
                                      'fn_cd, total_pay, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt ';
      cds_pay_balanced.Data := cds_pay_balanced.DataRequest(cds_pay_balanced.CommandText);

      cds_pay_balanced.Filter := 'total_balanced<0';
      cds_pay_balanced.Filtered := true;

      xfn_cd := TStringList.Create;
      xpay_balanced := TStringList.Create;
      try
        while not cds_pay_balanced.Eof do
        begin
          xfn_cd.Add(cds_pay_balanced.fieldbyname('fn_cd').AsString);
          xpay_balanced.Add(FloatToStr(abs(cds_pay_balanced.fieldbyname('total_balanced').AsFloat)));
          cds_pay_balanced.Next;
        end;

        for i:=0 to xfn_cd.Count-1 do
        begin
//          cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and df_amt = 0 and total_balanced='+(xpay_balanced[i]);
          cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and total_balanced='+(xpay_balanced[i]);
          if not cds_pay_balanced.IsEmpty then
          begin
            cds_pay_balanced.Edit;
            cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := 0;
            cds_pay_balanced.Post;
//            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and df_amt = 0 and total_balanced=-'+(xpay_balanced[i]);
            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+'''and total_balanced=-'+(xpay_balanced[i]);
            cds_pay_balanced.Edit;
            cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := 0;
            cds_pay_balanced.Post;
//            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and df_amt = 0 and total_balanced='+(xpay_balanced[i]);
            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and total_balanced='+(xpay_balanced[i]);
          end
          else
          begin
            total_balanced := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency;
            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+'''';
            while (not cds_pay_balanced.Eof) and (total_balanced>0) do
            begin
              if cds_pay_balanced.fieldbyname('total_balanced').AsCurrency>total_balanced then
              begin
                cds_pay_balanced.Edit;
                cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency-total_balanced;
                cds_pay_balanced.Post;
                total_balanced := 0;
              end
              else
              begin
                temp_balanced := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency;
                cds_pay_balanced.Edit;
                cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := total_balanced-temp_balanced;
                cds_pay_balanced.Post;
                total_balanced := total_balanced-temp_balanced;
              end;
              cds_pay_balanced.Next;
            end;
          end;
        end;

        cds_pay_balanced.Filter := 'total_balanced=0';

        while not cds_pay_balanced.Eof do
        begin
          cds_pay_balanced.Delete;
        end;

        cds_pay_balanced.Filtered := false;


      finally
        xfn_cd.Free;
        xpay_balanced.Free;
      end;
      Fcds_search.EnableControls;
      //Fcds_pay.EnableControls;

      ss_spilt_order.OnCellChange := ss_spilt_orderCellChange;

      {s :='select a.FN_DEPOSIT_NO, '+
          'sum(b.FN_DEPOSIT_AMT) as fn_deposit_amt, '+
          '(select sum(fn_deposit_amt) from fnt_pay_deposit where fn_deposit_no=a.fn_deposit_no and fn_deposit_sts='''') '+
          'as FN_PAY_DEPOSIT_AMT '+
          'from fnt_head_deposit a left join fnt_detail_deposit b on(b.fn_deposit_no=a.fn_deposit_no) '+
          'where a.op_hn='''+HN+''' and a.fn_deposit_sts='''' group by a.FN_DEPOSIT_NO';
      cds_deposit.Data := cds_deposit.DataRequest(S);

      if not cds_deposit.IsEmpty then
      begin
        deposit_amt := cds_deposit.FieldByName('FN_DEPOSIT_AMT').AsFloat-cds_deposit.FieldByName('FN_PAY_DEPOSIT_AMT').AsFloat;
        deposit_no  := cds_deposit.FieldByName('FN_DEPOSIT_NO').AsString;
        Label6.Caption :=
        ce_deposit.Value := deposit_amt;
      end
      else
      begin
        deposit_amt := 0;
        deposit_no := '';
      end;
      cds_deposit.Close;}

      deposit_amt := 0;
      //deposit_paid := 0;
      s := 'select a.fn_deposit_no, '+
      'sum(b.fn_deposit_amt) as fn_deposit_total_amt, '+
      '(select (case when sum(fn_deposit_amt) is null then 0.00 else sum(fn_deposit_amt) end) from fnt_pay_deposit '+
      'where fn_deposit_no=a.fn_deposit_no and fn_deposit_sts='''') as deposit_paid '+
      'from '+
      'fnt_head_deposit a '+
      'left join fnt_detail_deposit b '+
      'on(a.op_hn=b.op_hn and b.fn_deposit_no=a.fn_deposit_no) '+
      'where a.op_hn='+QtdStr(FHN, ' and a.fn_deposit_sts='''' ')+
      'group by a.fn_deposit_no ';

      cds_update.Data := cds_update.DataRequest(s);
      if not cds_update.IsEmpty then
      begin
        deposit_no := cds_update.FieldByName('fn_deposit_no').AsString;
        //deposit_amt := cds_update.FieldByName('fn_deposit_total_amt').AsFloat;
        deposit_amt := cds_update.FieldByName('fn_deposit_total_amt').AsFloat-cds_update.FieldByName('deposit_paid').AsFloat;
        {if deposit_amt-deposit_paid>0 then
        begin
          //e_deposit.Text := FormatFloat('#,##0.00', deposit_amt);
          //e_deposit_paid.Text := FormatFloat('#,##0.00', deposit_paid);
          //e_deposit_remain.Text := FormatFloat('#,##0.00', deposit_amt-deposit_paid);
        end;}
      end
      else
      begin
        deposit_no:='';
      end;
      cds_update.Close;
      Label6.Caption := FormatFloat('#,##0.00', deposit_amt);
      ce_deposit.Value := deposit_amt;
      //cs_spilt_orderExit(nil);

      //DataSource1.DataSet := cds_paiddes;

      ss_spilt_order.Visible := true;
      //SetRoundMode(rmDown);
      MessageWaiting(false);
      //ss_spilt_orderExit(nil);
      if ShowModal=ID_OK then
      begin
        result := true;
        Err := true;
      end;
    finally
      //if ShowCashFrm<>nil then
        //ShowCashFrm.Free;
      //SetRoundMode(rmNearest);
      cds_rigth.Close;
      cds_ar.Close;
      md_rigth.close;
      md_cash.Close;
      assign.Free;
      //Free;
    end;
  end;
end;



function FinOrderRigthAIExec({cds_pay: TClientDataSet; }companyCode: string;
  HN: string; vtNo: integer; vtDate, asgnDate: TDateTime; asgnNo: integer;
  Group: boolean; {_Assign: TFN_Assign; ptname: string; }optimize: boolean): boolean;
const
  API_BASE_URL = 'http://localhost:5263/Finance';
  DEBUG_AI     = false;   // <<<< ตั้งเป็น false เมื่อ debug เสร็จแล้ว
var
  URL, Response: string;
  NetClient: TclHttp;
  NetClientRequest: TclHttpRequest;
  ResponseStrings: TStrings;
  cds_search: TClientDataSet;
  JsonRoot: ISuperObject;
  JsonArray: TSuperArray;
  JsonItem: ISuperObject;
  asgnList: TStringList;
  asgnCmd: string;
  i: integer;
  dbg: TStringList;
begin
  Result := false;

  // 1. Build URL
  if not group then
  begin
    URL := Format('%s?companyCode=%s&hn=%s&vtDate=%s&vtNo=%d&asgnDate=%s&asgnNo=%d',
      [API_BASE_URL+'/total-visit-asgn',
       companyCode,
       HN,
       FormatDateTime('yyyy-mm-dd', vtDate),
       vtNo,
       FormatDateTime('yyyy-mm-dd', asgnDate),
       asgnNo]);
  end
  else
  begin
    URL := Format('%s?companyCode=%s&hn=%s&vtDate=%s&vtNo=%d',
      [API_BASE_URL+'/total-visit',
       companyCode,
       HN,
       FormatDateTime('yyyy-mm-dd', vtDate),
       vtNo]);
  end;

  if DEBUG_AI then
    ShowMessage('[DEBUG] URL:'#13#10 + URL);

  // 2. HTTP GET
  Response := '';
  NetClient        := TclHttp.Create(nil);
  NetClientRequest := TclHttpRequest.Create(nil);
  ResponseStrings  := TStringList.Create;
  try
    NetClientRequest.Header.Charset := 'UTF-8';
    try
      NetClient.Get(URL, NetClientRequest, ResponseStrings);
      Response := ResponseStrings.Text;
    except
      on E: Exception do
      begin
        MessageDlg('ไม่สามารถเรียก API net-ophn-visit-assign: ' + E.Message,
          mtError, [mbOK], 0);
        Exit;
      end;
    end;
  finally
    NetClient.Free;
    NetClientRequest.Free;
    ResponseStrings.Free;
  end;

  if DEBUG_AI then
    ShowMessage('[DEBUG] Response (' + IntToStr(Length(Response)) + ' chars):'#13#10
      + Copy(Response, 1, 2000));

  if Trim(Response) = '' then
  begin
    MessageDlg('API ไม่ส่งข้อมูลกลับ (total-visit-asgn)', mtWarning, [mbOK], 0);
    Exit;
  end;

  // 3. Parse JSON -> cds_search in-memory
  //    API total-visit-asgn ส่งกลับ JSON array รูปแบบ:
  //    [ { "fn_cd":"111200", "fn_des":"ค่าบริการ...",
  //        "fn_orderby":10, "amount":110 }, ... ]
  cds_search := TClientDataSet.Create(nil);
  asgnList   := TStringList.Create;
  dbg        := TStringList.Create;
  try
    // ส่งต่อ connection ให้ form ใช้ DataRequest สำหรับ sub-query
    cds_search.RemoteServer := dm_master.socket_conn;
    cds_search.ProviderName := 'dsp_cmd';

    // Field structure ตรงกับ cds_fnsumkeep ที่ FinOrderRigthExec ต้องการ
    with cds_search.FieldDefs do
    begin
      Add('pb_cmp_cd',  ftString,  10,  false);
      Add('op_hn',      ftString,  20,  false);
      Add('op_vt_no',   ftInteger, 0,   false);
      Add('op_vt_date', ftDate,    0,   false);
      Add('fn_cd',      ftString,  20,  false);
      Add('fn_desthi',  ftString,  200, false);
      Add('fn_orderby', ftInteger, 0,   false);
      Add('total_pay',  ftFloat,   0,   false);
      Add('fn_pay_cd',  ftString,  10,  false);
    end;
    cds_search.CreateDataSet;

    // Parse JSON
    JsonRoot  := SO(Response);
    JsonArray := nil;
    if Assigned(JsonRoot) then
    begin
      if JsonRoot.DataType = stArray then
        JsonArray := JsonRoot.AsArray           // root-level array [...]
      else
        JsonArray := JsonRoot.A['data'];        // wrapped { "data": [...] }
    end;

    if DEBUG_AI then
    begin
      dbg.Clear;
      dbg.Add('[DEBUG] JsonRoot assigned : ' + BoolToStr(Assigned(JsonRoot), true));
      if Assigned(JsonRoot) then
        dbg.Add('JsonRoot.DataType       : ' + IntToStr(Ord(JsonRoot.DataType)));
      dbg.Add('JsonArray assigned        : ' + BoolToStr(Assigned(JsonArray), true));
      if Assigned(JsonArray) then
        dbg.Add('JsonArray.Length        : ' + IntToStr(JsonArray.Length));
      ShowMessage(dbg.Text);
    end;

    if Assigned(JsonArray) then
    begin
      for i := 0 to JsonArray.Length - 1 do
      begin
        JsonItem := JsonArray.O[i];
        cds_search.Append;
        cds_search.FieldByName('pb_cmp_cd').AsString    := companyCode;
        cds_search.FieldByName('op_hn').AsString        := HN;
        cds_search.FieldByName('op_vt_no').AsInteger    := vtNo;
        cds_search.FieldByName('op_vt_date').AsDateTime := vtDate;
        cds_search.FieldByName('fn_cd').AsString        := JsonItem.S['fn_cd'];
        cds_search.FieldByName('fn_desthi').AsString    := JsonItem.S['fn_des'];
        cds_search.FieldByName('fn_orderby').AsInteger  := JsonItem.I['fn_orderby'];
        cds_search.FieldByName('total_pay').AsFloat     := JsonItem.D['amount'];
        cds_search.FieldByName('fn_pay_cd').AsString    := '';
        cds_search.Post;
      end;
    end;

    cds_search.First;

    if DEBUG_AI then
    begin
      dbg.Clear;
      dbg.Add('[DEBUG] cds_search RecordCount = ' + IntToStr(cds_search.RecordCount));
      dbg.Add('');
      while not cds_search.Eof do
      begin
        dbg.Add(Format('  pb_cmp_cd=%-4s  fn_pay_cd=%-4s  fn_cd=%-6s  fn_orderby=%d  total_pay=%.2f',
          [cds_search.FieldByName('pb_cmp_cd').AsString,
           cds_search.FieldByName('fn_pay_cd').AsString,
           cds_search.FieldByName('fn_cd').AsString,
           cds_search.FieldByName('fn_orderby').AsInteger,
           cds_search.FieldByName('total_pay').AsFloat]));
        dbg.Add(Format('               fn_desthi=%s',
          [cds_search.FieldByName('fn_desthi').AsString]));
        cds_search.Next;
      end;
      ShowMessage(dbg.Text);
      cds_search.First;
    end;

    // สร้าง Assgn_no_cmd สำหรับ WHERE clause ใน SQL ของ form
    asgnList.Add(IntToStr(asgnNo));
    asgnCmd := GetSQLAndOrString(asgnList);

    if DEBUG_AI then
      ShowMessage('[DEBUG] asgnCmd = ' + asgnCmd);

    // 4. เรียก FinOrderRigthExec พร้อม cds_search ที่ populate จาก API แล้ว
    Result := FinOrderRigthXExec(cds_search, companyCode, HN, vtNo, vtDate, asgnDate, asgnNo, Group, optimize);
//    Result := FinOrderRigthXExec(cds_search, {cds_pay, }HN, {asgnCmd,}
//      Group, {_Assign, ptname, }optimize);
  finally
    cds_search.Free;
    asgnList.Free;
    dbg.Free;
  end;
end;


function FinOrderRigthExecA1(finances: TFinances; rigthFinances: TRigthFinances; cds_search, cds_pay: TClientDataSet; HN, Assgn_no_cmd: string; Group: boolean; _Assign: TFN_Assign; ptname: string; optimize: boolean): boolean;
var
  i: integer;
  S: string;
  cds_fn_pay:  TClientDataSet;
begin
  if FinOrderRigthFrm=nil then
    FinOrderRigthFrm := TFinOrderRigthFrm.Create(Application);
  dm_master.GetDBMasterTranfer;

  with FinOrderRigthFrm do
  begin
    if ShowCashFrm=nil then
        ShowCashFrm := TShowCashFrm.Create(FinOrderRigthFrm);
    FinOrderRigthFrm.Caption := 'เก็บเงิน(การเงินนอก)'+' HN : '+HN+' ; ชื่อ : '+ptname;
    ShowCashFrm.l_name.Caption := 'HN : '+HN+' ; ชื่อ : '+ptname;
    FGroup := Group;
    ss_spilt_order.ActivePage := 0;
    ss_spilt_order.ActiveSheet.ClearAll;
    if dm_master.siLangDispatcher1.ActiveLanguage=1 then
      ss_spilt_order.LoadFromFile(Path+'Excels\Spliter.xls')
    else
    if dm_master.siLangDispatcher1.ActiveLanguage=2 then
      ss_spilt_order.LoadFromFile(Path+'Excels\Spliter_eng.xls');
    ss_spilt_order.ShowGrid := false;
    ss_spilt_order.ShowHeaders := false;
    ss_spilt_order.OnEditing := nil;

    cb_vat.Visible := F_VAT_ENABLE;
    ss_spilt_order.BeginUpdate;
    try
      for I := 0 to Length(finances) - 1 do
      begin
        ss_spilt_order.ActiveSheet.GetCellObject(0, i+5).Text := finances[i].financeCode;
        ss_spilt_order.ActiveSheet.GetCellObject(1, i+5).Text := finances[i].financeDescription;
        ss_spilt_order.ActiveSheet.GetCellObject(2, i+5).Text := FloatToStr(finances[i].pay);
      end;
      try
        cds_fn_pay := TClientDataSet.Create(Application);
        cds_fn_pay.RemoteServer := cds_search.RemoteServer;
        cds_fn_pay.ProviderName := cds_search.ProviderName;
        S := 'select a.fn_pay_cd, b.fn_pay_des, b.fn_pay_cd1 as fn_doc_type, a.ar_code, (c.firstname||'' ''||c.name1) as ar_name '+
             'from opt_assign a '+
             'left join fnm_pay b on (a.fn_pay_cd=b.fn_pay_cd) '+
             'left join bcar c on(c.code=a.ar_code) ';
        if fgroup then
        begin
          S := S+'where a.pb_cmp_cd='+QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and a.op_hn=')+QtdStr(hn, ' and a.op_vt_no=')+
               QtdStr(cds_pay.FieldByName('op_vt_no'), ' and a.op_vt_date=')+
               QtdBDMY_WO_TIME(cds_pay.FieldByName('op_vt_date'), ' ');
        end
        else
        begin
          //S := S+'where a.op_hn='+QtdStr(hn, ' and a.op_vt_no=')+
          S := S+'where a.pb_cmp_cd='+QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and a.op_hn=')+QtdStr(hn, ' and a.op_vt_no=')+
               QtdStr(cds_pay.FieldByName('op_vt_no'), ' and a.op_asgn_no=')+
               QtdStr(cds_pay.FieldByName('op_asgn_no'), ' and a.op_vt_date=')+
               QtdBDMY_WO_TIME(cds_pay.FieldByName('op_vt_date').AsDateTime, '');
        end;
        S := S+' and (a.OP_ASGN_STS<>''CANCEL'') and a.op_asgn_fn_sts=''''  group by a.fn_pay_cd, '+
              'a.ar_code, b.fn_pay_cd1, (c.firstname||'' ''||c.name1), b.fn_pay_des order by b.fn_pay_cd1 ';
        cds_fn_pay.CommandText := S;
        cds_fn_pay.Open;
        //cds_fn_pay.Data := cds_fn_pay.DataRequest(cds_fn_pay.CommandText);
        //cds_fn_pay
        md_rigth.Open;
        while not cds_fn_pay.Eof do
        begin
          md_rigth.Append;
          md_rigth.FieldByName('fn_pay_cd').AsString := cds_fn_pay.FieldByName('fn_pay_cd').AsString;
          md_rigth.FieldByName('fn_ar_cd').AsString := cds_fn_pay.FieldByName('ar_code').AsString;
          md_rigth.FieldByName('fn_doc_type').AsString := cds_fn_pay.FieldByName('fn_doc_type').AsString;
          md_rigth.Post;
          cds_fn_pay.Next;
        end;
        cds_fn_pay.Close;
      finally
        cds_fn_pay.Free;
      end;
    finally
      ss_spilt_order.EndUpdate;
    end;
    
    ss_spilt_order.Visible := true;
    if ShowModal=ID_OK then
    begin
      result := true;
    end;
    md_rigth.Open;
  end;
end;


function FinOrderRigthExec(cds_search, cds_pay: TClientDataSet; HN, Assgn_no_cmd: string; Group: boolean; _Assign: TFN_Assign; ptname: string; optimize: boolean): boolean;
var
  CB: TcxComboBox;
  D: Double;
  EditValue: Variant;
  Err: boolean;
  ErrText: TCaption;
  S, asgn, fn_cd: string;
  i, j, Insurance_count: integer;
  xfn_cd, xpay_balanced:  TStringList;
  cds_fn_pay: TClientDataSet;
  total_balanced, temp_balanced: Currency;
  pays: array of TPay;
  pays_001: array of TPay;
  pay_002, sub_pay_002: integer;
  sub_pay_003: double;

  procedure X003;
  begin
    with FinOrderRigthFrm do
    begin
      //i := i-1;
      //j := j-1;
      repeat
        ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := pays[j].fn_cd;
        ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := pays[j].fn_des;
        if F_VAT_ENABLE then
        begin
          ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(pays[j].pay);
          if ss_spilt_order.ActiveSheet.GetCellObject(8, 3).Text='ใบแจ้งค่าใช้จ่าย' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;
          if ss_spilt_order.ActiveSheet.GetCellObject(11, 3).Text='ใบแจ้งค่าใช้จ่าย' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;
          if ss_spilt_order.ActiveSheet.GetCellObject(14, 3).Text='ใบแจ้งค่าใช้จ่าย' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;
          if ss_spilt_order.ActiveSheet.GetCellObject(17, 3).Text='ใบแจ้งค่าใช้จ่าย' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;
          if ss_spilt_order.ActiveSheet.GetCellObject(20, 3).Text='ใบแจ้งค่าใช้จ่าย' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(20, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;

          if ss_spilt_order.ActiveSheet.GetCellObject(23, 3).Text='ใบแจ้งค่าใช้จ่าย' then
          begin
            if (pays[j].pay1>0) then
              ss_spilt_order.ActiveSheet.GetCellObject(23, i).Text := FloatToStr(pays[j].pay1);
//            if (pay_002 - trunc(pays[j].pay)<0) then
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
//              pays[j].pay := trunc(pays[j].pay)-pay_002;
//            end
//            else
//            begin
//              ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
//              pay_002 := pay_002 - trunc(pays[j].pay);
//              pays[j].pay := 0;
//            end;
          end;
        end
        else
        begin
          ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
          ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
        end;
        //ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
        //ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
        inc(i);
        inc(j);
      until (J >= cds_search.RecordCount);
    end;
  end;

  label l1;
  label l2;
  label l3;
begin
  if FinOrderRigthFrm=nil then
    FinOrderRigthFrm := TFinOrderRigthFrm.Create(Application);
  dm_master.GetDBMasterTranfer;


  //GetFinanceGroup(FinanceData.CompanyCode, FinanceData.


  with FinOrderRigthFrm do
  begin

    try
      cds_temp.Close;
      s := 'SELECT F_CHECK_OP_SUM('''+user.pb_cmp_cd+''', '''+cds_search.FieldByName('op_hn').AsString+''', '
        +QtdBDMY_WO_TIME(cds_search.FieldByName('OP_VT_DATE'), '')+', '+cds_search.FieldByName('OP_VT_NO').AsString+') AS FX FROM DUMMY;';
      cds_temp.Data := cds_temp.DataRequest(S);
      if cds_temp.FieldByName('FX').AsInteger=1 then
      begin
        cds_temp.Close;
        s := 'UPDATE fnt_op_keep set pb_cmp_cd='''+user.pb_cmp_cd+''' WHERE  pb_cmp_cd='''+user.pb_cmp_cd+''' AND op_hn='''+
          cds_search.FieldByName('op_hn').AsString+
          ''' AND OP_VT_DATE ='+QtdBDMY_WO_TIME(cds_search.FieldByName('OP_VT_DATE'), '')+
          ' AND op_vt_NO='+cds_search.FieldByName('OP_VT_NO').AsString;
        cds_temp.DataRequest(S);
      end;
      cds_temp.Close;


      ce_paid.Value := 0;

//      MessageWaiting;

      if ShowCashFrm=nil then
        ShowCashFrm := TShowCashFrm.Create(FinOrderRigthFrm);

//      FinOrderRigthFrm.Caption := FinOrderRigthFrm.Caption+' HN : '+HN+' ; ชื่อ : '+ptname;
      FinOrderRigthFrm.Caption := 'เก็บเงิน(การเงินนอก)'+' HN : '+HN+' ; ชื่อ : '+ptname;
      ShowCashFrm.l_name.Caption := 'HN : '+HN+' ; ชื่อ : '+ptname;
      Fcds_search := cds_search;
      Fcds_pay    := cds_pay;

      cb_noprint.Checked := true;
      cb_select.Checked := true;
      Fcds_search.DisableControls;
      Fcds_pay.DisableControls;

      FHN := HN;
      cds_rigth.CloneCursor(dm_master.cds_pay, false);
      cds_rigth2.CloneCursor(dm_master.cds_pay, false);

      md_rigth.Open;
      FN_Assign := _Assign;

      //cds_doc_type.CloneCursor(dm_master.cds_fnm_document_type, false);
      cds_doc_type.close;
      cds_doc_type.CommandText := 'select * from fnm_document_type where fn_doc_type in (''001'', ''002'', ''003'') ';
      cds_doc_type.Open;

      cds_doc_type2.CloneCursor(cds_doc_type, false);
      //cds_doc_type2.CloneCursor(dm_master.cds_fnm_document_type, false);

      cds_ar.CloneCursor(dm_master.cds_ar_code, false);
      cds_ar2.CloneCursor(dm_master.cds_ar_code, false);

      FGroup := Group;
      ss_spilt_order.ActivePage := 0;
      ss_spilt_order.ActiveSheet.ClearAll;
      if dm_master.siLangDispatcher1.ActiveLanguage=1 then
        ss_spilt_order.LoadFromFile(Path+'Excels\Spliter.xls')
      else
      if dm_master.siLangDispatcher1.ActiveLanguage=2 then
        ss_spilt_order.LoadFromFile(Path+'Excels\Spliter_eng.xls');


      cb_vat.Visible := F_VAT_ENABLE;


      ss_spilt_order.ShowGrid := false;
      ss_spilt_order.ShowHeaders := false;
      ss_spilt_order.OnEditing := nil;

      cds_paiddes.CloneCursor(dm_master.cds_paydes, false);
      cds_update.RemoteServer := cds_search.RemoteServer;
      cds_update.ProviderName := cds_search.ProviderName;

      cds_check.RemoteServer := cds_search.RemoteServer;
      cds_check.ProviderName := cds_search.ProviderName;

      cds_ar_des.RemoteServer := cds_search.RemoteServer;
      cds_ar_des.ProviderName := cds_search.ProviderName;
      cmp_str := Assgn_no_cmd;
      md_cash.Open;
      try
        cds_fn_pay := TClientDataSet.Create(Application);
        cds_fn_pay.RemoteServer := cds_search.RemoteServer;
        cds_fn_pay.ProviderName := cds_search.ProviderName;
        S := 'select a.fn_pay_cd, b.fn_pay_des, b.fn_pay_cd1 as fn_doc_type, a.ar_code, (c.firstname||'' ''||c.name1) as ar_name '+
             'from opt_assign a '+
             'left join fnm_pay b on (a.fn_pay_cd=b.fn_pay_cd) '+
             'left join bcar c on(c.code=a.ar_code) ';
        if fgroup then
        begin
          S := S+'where a.pb_cmp_cd='+QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and a.op_hn=')+QtdStr(hn, ' and a.op_vt_no=')+
               QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and a.op_vt_date=')+
               QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' ');
        end
        else
        begin
          //S := S+'where a.op_hn='+QtdStr(hn, ' and a.op_vt_no=')+
          S := S+'where a.pb_cmp_cd='+QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and a.op_hn=')+QtdStr(hn, ' and a.op_vt_no=')+
               QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and a.op_asgn_no=')+
               QtdStr(Fcds_pay.FieldByName('op_asgn_no'), ' and a.op_vt_date=')+
               QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date').AsDateTime, '');
        end;
        S := S+' and (a.OP_ASGN_STS<>''CANCEL'') and a.op_asgn_fn_sts=''''  group by a.fn_pay_cd, '+
              'a.ar_code, b.fn_pay_cd1, (c.firstname||'' ''||c.name1), b.fn_pay_des order by b.fn_pay_cd1 ';
        cds_fn_pay.CommandText := S;
        cds_fn_pay.Open;
        //cds_fn_pay.Data := cds_fn_pay.DataRequest(cds_fn_pay.CommandText);
        //cds_fn_pay

        while not cds_fn_pay.Eof do
        begin
          md_rigth.Append;
          md_rigth.FieldByName('fn_pay_cd').AsString := cds_fn_pay.FieldByName('fn_pay_cd').AsString;
          md_rigth.FieldByName('fn_ar_cd').AsString := cds_fn_pay.FieldByName('ar_code').AsString;
          md_rigth.FieldByName('fn_doc_type').AsString := cds_fn_pay.FieldByName('fn_doc_type').AsString;
          md_rigth.Post;
          cds_fn_pay.Next;
        end;
        cds_fn_pay.Close;
      finally
        cds_fn_pay.Free;
      end;
      cds_search.First;
      i := 5;
      Record_count := 0;
      ss_spilt_order.OnCellChange := nil;

      //fncd_count := 0;

      ss_spilt_order.BeginUpdate;
      cds_pay_001.Close;

      cds_pay_001.CommandText := 'select a.fn_pay_cd,b.fn_cd, c.fn_desthi, sum(b.fn_amt) as fn_amt from OPT_ASSIGN a '+  //ก่อนโชว์ยาเสียเงินใน ปก.
          'INNER join FNT_OP_KEEP b on (a.PB_CMP_CD=b.pb_cmp_cd and a.op_hn=b.op_hn and a.op_vt_date=b.op_vt_date and '+
          'a.op_vt_no=b.op_vt_no and a.op_asgn_date=b.op_asgn_date and a.op_asgn_no=b.op_asgn_no) '+
          'left join FNM_CODE c on (c.fn_cd=b.fn_cd) '+
          'where a.pb_cmp_cd='
          +QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and a.op_hn=')
          +QtdStr(hn, ' and a.op_vt_no=')
          +QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and a.op_vt_date=')
          +QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' and a.FN_PAY_CD=''1'' group by a.fn_pay_cd,b.fn_cd, c.fn_desthi'); //ก่อนโชว์ยาเสียเงินใน ปก.
      cds_pay_001.Open;

      // พี่นะ ก่อน ปก > 1
      cds_pay_002.Close;
      cds_pay_002.CommandText := 'select fn_amount from OPT_ASSIGN '
        +'where pb_cmp_cd='+QtdStr(cds_search.FieldByName('pb_cmp_cd'), ' and op_hn=')+QtdStr(hn, ' and op_vt_no=')
        +QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and op_vt_date=')
        +QtdBDMY_WO_TIME(Fcds_pay.FieldByName('op_vt_date'), ' and fn_amount>0 ');
      cds_pay_002.Open;
      cds_pay_002.First;
      pay_002 := 0;
      Insurance_count := 0;
      if (not cds_pay_002.IsEmpty) then
      begin
        pay_002 := cds_pay_002.FieldByName('fn_amount').AsInteger;
        Insurance_count := 1;
      end;

      SetLength(pays, cds_search.RecordCount); //ก่อนโชว์ยาเสียเงินใน ปก.
      j := 0;
      while not cds_search.Eof do
      begin
        cds_pay_001.Filtered := false;
        cds_pay_001.Filter := 'fn_pay_cd = '''+cds_search.FieldByName('fn_pay_cd').AsString+''' '; //ก่อนโชว์ยาเสียเงินใน ปก.
        cds_pay_001.Filtered := true;
        if (cds_pay_001.IsEmpty) then
        begin
          pays[j].fn_cd := cds_search.FieldByName('fn_cd').AsString;
          pays[j].fn_des := cds_search.FieldByName('fn_desthi').AsString;
          pays[j].pay := cds_search.FieldByName('total_pay').AsFloat;
          pays[j].pay1 := cds_search.FieldByName('total_pay').AsFloat;
          pays[j].orderby := cds_search.FieldByName('fn_orderby').AsInteger;
          inc(j);
        end;
        cds_search.Next;
      end;
      cds_search.First;


      if pay_002>0 then
      begin
        j := 0;
        Insurance_count := 1;
        repeat
          ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := pays[j].fn_cd;
          ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := pays[j].fn_des;
          F_VAT_ENABLE := true;
          if F_VAT_ENABLE then
          begin
            ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(pays[j].pay);
            if ss_spilt_order.ActiveSheet.GetCellObject(8, 3).Text='ใบแจ้งหนี้' then
            begin
              if (pay_002 - trunc(pays[j].pay)<0) then
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pay_002);
                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                X003;
              end
              else
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(pays[j].pay);
                pay_002 := pay_002 - trunc(pays[j].pay);
                pays[j].pay1 := 0;
              end;
            end;

            if (ss_spilt_order.ActiveSheet.GetCellObject(11, 3).Text='ใบแจ้งหนี้')  and (Insurance_count = 1) then
            begin
              if (pay_002 - trunc(pays[j].pay)<0) then
              begin

                ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pay_002);
                if cds_pay_002.RecordCount >= 2 then
                begin
                  pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                  cds_pay_002.Next;

                  if pays[j].pay1 < cds_pay_002.FieldByName('fn_amount').AsFloat then
                  begin
                    cds_pay_002.Prior;
                    ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
                    pays[j].pay1 := 0;
                    goto l2;
                  end;

                  pays[j].pay1 := trunc(pays[j].pay)-pay_002;

                  cds_pay_002.Next;
                  sub_pay_003 := pays[j].pay1-cds_pay_002.FieldByName('fn_amount').AsFloat;

                  if sub_pay_003 <=  pays[j].pay1 then
                  begin
                    ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(cds_pay_002.FieldByName('fn_amount').AsFloat);
                    cds_pay_002.Prior;
                    pays[j].pay1 := sub_pay_003;
                    if pays[j].pay1 > 0 then
                      X003;
                  end
                  else
                  begin
                    ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
                    pays[j].pay1 := 0;
                  end;

                end;

l2:
                if cds_pay_002.RecordCount > 1 then
                begin
                  sub_pay_002 := (pay_002 - trunc(pays[j].pay));
                  inc(Insurance_count);
                  cds_pay_002.Next;
                  pay_002 := (cds_pay_002.FieldByName('fn_amount').asinteger+sub_pay_002);
                  goto l1
                end;
              end;

              if (pay_002 - trunc(pays[j].pay)<0) then
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pay_002);
                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                X003;
              end
              else
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(pays[j].pay);
                pay_002 := pay_002 - trunc(pays[j].pay);
                pays[j].pay1 := 0;

              end;
            end;
//            l1:
            if (ss_spilt_order.ActiveSheet.GetCellObject(14, 3).Text='ใบแจ้งหนี้') and (Insurance_count = 2) then
            begin
              if (pay_002 - trunc(pays[j].pay)<0) then
              begin

                ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
                if cds_pay_002.RecordCount >= 2 then
                begin
                  pays[j].pay1 := trunc(pays[j].pay)-pay_002;

                  if cds_pay_002.RecordCount > 2 then
                  begin
                    pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                    {ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay1);
                    pays[j].pay1 := 0; }

                    cds_pay_002.Next;

                    if pays[j].pay1 < cds_pay_002.FieldByName('fn_amount').AsFloat then
                    begin
                      cds_pay_002.Prior;
                      ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pays[j].pay1);
                      pays[j].pay1 := 0;
                      goto l3;
                    end;

                    pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                    cds_pay_002.Next;

                    sub_pay_003 := pays[j].pay1-cds_pay_002.FieldByName('fn_amount').AsFloat;


                    if sub_pay_003 <=  pays[j].pay1 then
                    begin
                      ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(cds_pay_002.FieldByName('fn_amount').AsFloat);
                      cds_pay_002.Prior;
                      pays[j].pay1 := sub_pay_003;
                      if pays[j].pay1 > 0 then
                        X003;
                    end
                    else
                    begin
                      ss_spilt_order.ActiveSheet.GetCellObject(17, i).Text := FloatToStr(pays[j].pay1);
                      pays[j].pay1 := 0;
                    end;
                  end
                  else
                  begin
                    pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                    X003;
                    goto l1
                  end;
                end;
l3:
              if cds_pay_002.RecordCount > 1 then
                begin
                  sub_pay_002 := (pay_002 - trunc(pays[j].pay));
                  inc(Insurance_count);
                  cds_pay_002.Next;
                  pay_002 := (cds_pay_002.FieldByName('fn_amount').asinteger+sub_pay_002);
                  goto l1
                end;
              end;

              if (pay_002 - trunc(pays[j].pay)<0) then
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pay_002);
                pays[j].pay1 := trunc(pays[j].pay)-pay_002;
                X003;
              end
              else
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(14, i).Text := FloatToStr(pays[j].pay);
                pay_002 := pay_002 - trunc(pays[j].pay);
                pays[j].pay1 := 0;
              end;
            end;
          end
          else
          begin
            ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
            ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
          end;
          l1:
          inc(i);
          inc(j);
        until ((J >= cds_search.RecordCount) or (pay_002<0));
      end
      else
      begin
        while (not cds_search.Eof) do
        begin
          ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := cds_search.FieldByName('fn_cd').AsString;
          ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := cds_search.FieldByName('fn_desthi').AsString;
          if ss_spilt_order.ActiveSheet.GetCellObject(11, 3).Text='ใบแจ้งค่าใช้จ่าย' then
          begin
            if F_VAT_ENABLE then
            begin
              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
            end
            else
            begin
              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
              ss_spilt_order.ActiveSheet.GetCellObject(11, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
            end;
            ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
            ss_spilt_order.ActiveSheet.GetCellObject(12, i).Text := '0';
          end
          else
          begin
            if F_VAT_ENABLE then
            begin
              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
            end
            else
            begin
              ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
              ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
            end;
            ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
            ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
          end;


          inc(i);



          cds_search.Next;
        end;

      end;

      cds_pay_001.Close;

      ss_spilt_order.EndUpdate;

      Record_count := i-5;
      //fncd_count := i;


      {i := 5;
      Record_count := 0;
      cds_search.First;
      while not cds_search.Eof do
      begin
        ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(cds_search.FieldByName('total_pay').AsFloat);
        ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
        inc(i);
        inc(Record_count);
        cds_search.Next;
      end;
      }

      ss_spilt_order.OnEditing := ss_spilt_orderEditing;
      ss_spilt_order.ActiveCell := Point(fnmop_StartCol, fnmop_StartRow);
      Paid;

      cds_pay_balanced.RemoteServer := Fcds_search.RemoteServer;
      cds_pay_balanced.ProviderName := 'dsp_cmd';
      cds_pay_balanced.CommandText := 'select '+
                                      'recno, op_hn, op_vt_no, op_vt_date, '+
                                      'op_asgn_no, op_asgn_date, '+
                                      'fn_cd, total_pay, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, '+
                                      'sum(total_balanced) as total_balanced '+
                                      'from '+
                                      'fin_pay_balanced where op_hn='''+FHN+''' and op_vt_no='+
                                      QtdStr(Fcds_pay.fieldbyname('op_vt_no'), ' and op_vt_date=')+
                                      QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('op_vt_date'), ' ')+cmp_str+
                                      ' group by '+
                                      'recno, op_hn, op_vt_no, op_vt_date, '+
                                      'op_asgn_no, op_asgn_date, '+
                                      'fn_cd, total_pay, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt ';
      cds_pay_balanced.Data := cds_pay_balanced.DataRequest(cds_pay_balanced.CommandText);

      cds_pay_balanced.Filter := 'total_balanced<0';
      cds_pay_balanced.Filtered := true;

      xfn_cd := TStringList.Create;
      xpay_balanced := TStringList.Create;
      try
        while not cds_pay_balanced.Eof do
        begin
          xfn_cd.Add(cds_pay_balanced.fieldbyname('fn_cd').AsString);
          xpay_balanced.Add(FloatToStr(abs(cds_pay_balanced.fieldbyname('total_balanced').AsFloat)));
          cds_pay_balanced.Next;
        end;

        for i:=0 to xfn_cd.Count-1 do
        begin
//          cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and df_amt = 0 and total_balanced='+(xpay_balanced[i]);
          cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and total_balanced='+(xpay_balanced[i]);
          if not cds_pay_balanced.IsEmpty then
          begin
            cds_pay_balanced.Edit;
            cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := 0;
            cds_pay_balanced.Post;
//            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and df_amt = 0 and total_balanced=-'+(xpay_balanced[i]);
            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+'''and total_balanced=-'+(xpay_balanced[i]);
            cds_pay_balanced.Edit;
            cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := 0;
            cds_pay_balanced.Post;
//            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and df_amt = 0 and total_balanced='+(xpay_balanced[i]);
            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+''' and total_balanced='+(xpay_balanced[i]);
          end
          else
          begin
            total_balanced := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency;
            cds_pay_balanced.Filter := 'fn_cd='''+xfn_cd[i]+'''';
            while (not cds_pay_balanced.Eof) and (total_balanced>0) do
            begin
              if cds_pay_balanced.fieldbyname('total_balanced').AsCurrency>total_balanced then
              begin
                cds_pay_balanced.Edit;
                cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency-total_balanced;
                cds_pay_balanced.Post;
                total_balanced := 0;
              end
              else
              begin
                temp_balanced := cds_pay_balanced.fieldbyname('total_balanced').AsCurrency;
                cds_pay_balanced.Edit;
                cds_pay_balanced.fieldbyname('total_balanced').AsCurrency := total_balanced-temp_balanced;
                cds_pay_balanced.Post;
                total_balanced := total_balanced-temp_balanced;
              end;
              cds_pay_balanced.Next;
            end;
          end;
        end;

        cds_pay_balanced.Filter := 'total_balanced=0';

        while not cds_pay_balanced.Eof do
        begin
          cds_pay_balanced.Delete;
        end;

        cds_pay_balanced.Filtered := false;


      finally
        xfn_cd.Free;
        xpay_balanced.Free;
      end;
      Fcds_search.EnableControls;
      Fcds_pay.EnableControls;

      ss_spilt_order.OnCellChange := ss_spilt_orderCellChange;

      {s :='select a.FN_DEPOSIT_NO, '+
          'sum(b.FN_DEPOSIT_AMT) as fn_deposit_amt, '+
          '(select sum(fn_deposit_amt) from fnt_pay_deposit where fn_deposit_no=a.fn_deposit_no and fn_deposit_sts='''') '+
          'as FN_PAY_DEPOSIT_AMT '+
          'from fnt_head_deposit a left join fnt_detail_deposit b on(b.fn_deposit_no=a.fn_deposit_no) '+
          'where a.op_hn='''+HN+''' and a.fn_deposit_sts='''' group by a.FN_DEPOSIT_NO';
      cds_deposit.Data := cds_deposit.DataRequest(S);

      if not cds_deposit.IsEmpty then
      begin
        deposit_amt := cds_deposit.FieldByName('FN_DEPOSIT_AMT').AsFloat-cds_deposit.FieldByName('FN_PAY_DEPOSIT_AMT').AsFloat;
        deposit_no  := cds_deposit.FieldByName('FN_DEPOSIT_NO').AsString;
        Label6.Caption :=
        ce_deposit.Value := deposit_amt;
      end
      else
      begin
        deposit_amt := 0;
        deposit_no := '';
      end;
      cds_deposit.Close;}

      deposit_amt := 0;
      //deposit_paid := 0;
      s := 'select a.fn_deposit_no, '+
      'sum(b.fn_deposit_amt) as fn_deposit_total_amt, '+
      '(select (case when sum(fn_deposit_amt) is null then 0.00 else sum(fn_deposit_amt) end) from fnt_pay_deposit '+
      'where fn_deposit_no=a.fn_deposit_no and fn_deposit_sts='''') as deposit_paid '+
      'from '+
      'fnt_head_deposit a '+
      'left join fnt_detail_deposit b '+
      'on(a.op_hn=b.op_hn and b.fn_deposit_no=a.fn_deposit_no) '+
      'where a.op_hn='+QtdStr(FHN, ' and a.fn_deposit_sts='''' ')+
      'group by a.fn_deposit_no ';

      cds_update.Data := cds_update.DataRequest(s);
      if not cds_update.IsEmpty then
      begin
        deposit_no := cds_update.FieldByName('fn_deposit_no').AsString;
        //deposit_amt := cds_update.FieldByName('fn_deposit_total_amt').AsFloat;
        deposit_amt := cds_update.FieldByName('fn_deposit_total_amt').AsFloat-cds_update.FieldByName('deposit_paid').AsFloat;
        {if deposit_amt-deposit_paid>0 then
        begin
          //e_deposit.Text := FormatFloat('#,##0.00', deposit_amt);
          //e_deposit_paid.Text := FormatFloat('#,##0.00', deposit_paid);
          //e_deposit_remain.Text := FormatFloat('#,##0.00', deposit_amt-deposit_paid);
        end;}
      end
      else
      begin
        deposit_no:='';
      end;
      cds_update.Close;
      Label6.Caption := FormatFloat('#,##0.00', deposit_amt);
      ce_deposit.Value := deposit_amt;
      //cs_spilt_orderExit(nil);

      //DataSource1.DataSet := cds_paiddes;

      ss_spilt_order.Visible := true;
      //SetRoundMode(rmDown);
      MessageWaiting(false);
      //ss_spilt_orderExit(nil);
      if ShowModal=ID_OK then
      begin
        result := true;
        Err := true;
      end;
    finally
      //if ShowCashFrm<>nil then
        //ShowCashFrm.Free;
      //SetRoundMode(rmNearest);
      cds_rigth.Close;
      cds_ar.Close;
      md_rigth.close;
      md_cash.Close;
      assign.Free;
      //Free;
    end;
  end;
end;

procedure TFinOrderRigthFrm.md_rigthBeforePost(DataSet: TDataSet);
var
  R: TRect;
  P: TPoint;
begin
  ss_spilt_order.OnEditing := nil;

  if DataSet.State=dsInsert then
  begin
    {R.Left := 0;
    R.Top := 0;
    R.Right := 2;
    R.Bottom := 47;}
    R.Left := 0;
    R.Top := 0;
    R.Right := 2;
    R.Bottom := 48;
    ss_spilt_order.ActivePage := 1;
    ss_spilt_order.SelectionRect := R;
    ss_spilt_order.ActiveSheet.Copy(ss_spilt_order.SelectionRect, false);
    ss_spilt_order.ActivePage := 0;

    P := Point(8+(DataSet.RecordCount*3), 0);
    ss_spilt_order.ActiveSheet.Paste(Point(8+(DataSet.RecordCount*3), 0));

    if cds_rigth2.Locate('fn_pay_cd', md_rigth.fieldByName('fn_pay_cd').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(p.x, 1).Text := trim(cds_rigth2.fieldByName('fn_pay_des').AsString);

    {if cds_ar2.Locate('code', md_rigth.fieldByName('fn_ar_cd').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(p.x, 2).Text := trim(cds_ar2.fieldByName('name').AsString);
    }
    if cds_ar2.Locate('ar_cd', md_rigth.fieldByName('fn_ar_cd').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(p.x, 2).Text := trim(cds_ar2.fieldByName('ar_des').AsString);

    if cds_doc_type2.Locate('fn_doc_type', md_rigth.fieldByName('fn_doc_type').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(p.x, 3).Text := trim(cds_doc_type2.fieldByName('fn_doc_des').AsString);

    ss_spilt_order.ActiveCell := point(P.X, 3);
  end;

  if DataSet.State=dsEdit then
  begin
    P := Point(8+((DataSet.RecNo-1)*3), 0);

    if cds_rigth2.Locate('fn_pay_cd', md_rigth.fieldByName('fn_pay_cd').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(p.x, 1).Text := trim(cds_rigth2.fieldByName('fn_pay_des').AsString);

    {if cds_ar2.Locate('code', md_rigth.fieldByName('fn_ar_cd').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(p.x, 2).Text := trim(cds_ar2.fieldByName('name').AsString);
    }

    if cds_ar2.Locate('ar_cd', md_rigth.fieldByName('fn_ar_cd').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(p.x, 2).Text := trim(cds_ar2.fieldByName('ar_des').AsString)
    else
      ss_spilt_order.ActiveSheet.GetCellObject(p.x, 2).Text := '';    

    if cds_doc_type2.Locate('fn_doc_type', md_rigth.fieldByName('fn_doc_type').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(p.x, 3).Text := trim(cds_doc_type2.fieldByName('fn_doc_des').AsString);
      
  end;
  ss_spilt_order.OnEditing := ss_spilt_orderEditing;
end;

procedure TFinOrderRigthFrm.mobilepaymentTimerTimer(Sender: TObject);
var
  s: string;
begin
  s := 'select fn_pay_sts from fnt_moblie_ref where fn_ref = '''+FinanceRef.FinanceReferent+''' ';
  cds_check.Data := cds_check.DataRequest(s);
  if cds_check.FieldByName('fn_pay_sts').AsString = 'Y' then
  begin
    mobilepaymentTimer.Enabled := False;
    b_print.Enabled := True;
    b_qrcode.Enabled := True;
    b_print.Click;
    FinanceData.Fnpaysts := '';
  end;
end;

procedure TFinOrderRigthFrm.md_rigthBeforeDelete(DataSet: TDataSet);
var
  R: TRect;
begin
  R.Left := ((DataSet.RecNo)*3)+5;
  R.Top := 0;
  R.Right := ((DataSet.RecNo)*3)+5+2;
  R.Bottom := 26;
  ss_spilt_order.ActiveSheet.DeleteCells(R, msAllCol);
end;

procedure TFinOrderRigthFrm.ss_spilt_orderEditing(Sender: TcxSSBookSheet;
  const ACol, ARow: Integer; var CanEdit: Boolean);
begin
  if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).Text)<>'' then
    FDiscount := ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).CellValue
  else
    FDiscount := 0;

  if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).Text)<>'' then
    FPrice := ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).CellValue
  else
    FPrice := 0;
    
  if (ACol<=7) or (ARow<=4) then
  begin
    CanEdit := false;
    Sender.ActiveCell := Point(3, 8);
  end;
  if (ARow>=47) then
  begin
    CanEdit := false;
    Sender.ActiveCell := Point(3, 8);
  end;
  if (ACol>=(8+(md_rigth.RecordCount*3))) then
  begin
    CanEdit := false;
    Sender.ActiveCell := Point(3, 8);
  end;
end;

procedure TFinOrderRigthFrm.g_split_orderExit(Sender: TObject);
begin
  if md_rigth.State<>dsBrowse then
  begin
    md_rigth.Post;
  end;
end;

procedure TFinOrderRigthFrm.Paid;
var
  //CashFra: TCashFra;
  TS: TcxTabSheet;
begin
  {TS := TcxTabSheet.Create(pc_fin);
  TS.PageControl := pc_fin;
  TS.Caption := 'เงินสด';
  {TS.Caption := md_rigth.fieldbyname('fn_pay_des').AsString;
  if Trim(md_rigth.fieldbyname('fn_ar_des').AsString)<>'' then
  begin
    TS.Caption := TS.Caption +' - '+md_rigth.fieldbyname('fn_ar_des').AsString;
  end;}
  {CashFra := TCashFra.Create(TS);
  CashFra.AOwer := self;
  CashFra.cds_paid.CloneCursor(cds_paid, true);
  CashFra.md_cash.Open;
  CashFra.Parent := TS;
  Cash := CashFra;}
end;

procedure TFinOrderRigthFrm.DelPaid(Page: integer);
begin
  //pc_fin.ActivePageIndex := Page;
  //pc_fin.ActivePage.Free;
end;

{function TFinOrderRigthFrm.CheckAmount(xCol: integer): string;
var
  i: integer;
  V: Variant;
begin
  result := '';
  with ss_spilt_order.ActiveSheet do
  begin
    for i:=1 to Record_count+5 do
    begin
      V := ss_spilt_order.ActiveSheet.GetCellObject(xCol, FNMOP_StartRow+i-1).CellValue;
      case VarType(V) of
        varCurrency, varDouble:
          begin
            if ss_spilt_order.ActiveSheet.GetCellObject(xCol, FNMOP_StartRow+i-1).CellValue>0 then
              result := result + inttostr(FNMOP_StartRow+i-1)+';';
          end;         
      end;
    end;
  end;
end;}

function TFinOrderRigthFrm.CheckAmount(xCol: integer): string;
var
  i, j: integer;
  V: Variant;
  text: String;
begin
  result := '';
  j := 0;
  with ss_spilt_order.ActiveSheet do
  begin
    //for j := 0 to List.Count - 1 do
    Repeat
      text := ss_spilt_order.ActiveSheet.GetCellObject(0, FNMOP_StartRow+j).Text;
      Inc(j);
    Until trim(text)='';

    //for i:=1 to Record_count+10 do
    for i:=1 to FNMOP_StartRow+j+2 do
    begin
      V := ss_spilt_order.ActiveSheet.GetCellObject(xCol, FNMOP_StartRow+i-1).CellValue;
      case VarType(V) of
        varCurrency, varDouble:
          begin
            if ss_spilt_order.ActiveSheet.GetCellObject(xCol, FNMOP_StartRow+i-1).CellValue>0 then
              result := result + inttostr(FNMOP_StartRow+i-1)+';';
          end;
      end;
    end;
  end;
end;


{function TFinOerderRigthFrm.Save2ServerSplit: boolean;
var
  delta: TClientDataSet;
  InsertDS: TClientDataSet;
  S, yy, SS, fn_cd: string;
  year, count, i, vCol: integer;
  DateNow: TDateTime;
  TS: TStringList;
  fn_amt_total, fn_disc_total, fn_servchr_total: Currency;
  SetDocNo: TStringList;
begin
  InsertDS := TClientDataSet.Create(application);
  DateNow := GetDateTimeFromServer(TSocketConnection(Fcds_search.RemoteServer));
  TS := TStringList.Create;
  TS.Delimiter := ';';
  SetDocNo := TStringList.Create;
  md_rigth.First;
  try
    while not md_rigth.Eof do
    begin
      vCol := FNMOP_StartCol+((md_rigth.RecNo-1)*FNMOP_IntervalCol);
      S := CheckAmount(vCol);
      if S<>'' then
      begin
        InsertDS.RemoteServer := cds_ar.RemoteServer;
        InsertDS.ProviderName := 'dsp_genno';
        ss := widestring(InsertDS.DataRequest('1;INVT'));
        year  := strtoint(copy(ss, 1, 4));
        count := strtoint(copy(ss, 5, length(s)));
        ss := inttostr(year)+Generate(count, 6);
        SetDocNo.Add(ss);
        InsertDS.ProviderName := cds_ar.ProviderName;
        TS.Clear;
        TS.DelimitedText := S;            
        InsertDS.CommandText := 'insert into fnt_recept_head('+
        'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, '+
        'OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, '+
        'FN_PAY_CD, PB_USER_CREATE, PB_USER_NOW)values('+
        QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+ QtdStr(md_rigth.FieldByName('fn_doc_type'))+QtdStr(FHN)+
        QtdStr(Fcds_pay.fieldbyname('OP_VT_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_VT_NO'))+QtdStr(Fcds_pay.fieldbyname('OP_ASGN_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_ASGN_NO'))+'''PAY'','+
        QtdStr(md_rigth.fieldbyname('FN_PAY_CD'))+QtdStr(user.pb_user)+QtdStr(user.pb_user, ')');
        InsertDS.Execute;
        for i:=0 to TS.count-2 do
        begin
          if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).Text)<>'' then
            fn_amt_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).CellValue
          else
            fn_amt_total := 0;

          if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).Text)<>'' then
            fn_disc_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).CellValue
          else
            fn_disc_total := 0;

          if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol+2, strtoint(TS[i])).Text)<>'' then
            fn_servchr_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol+2, strtoint(TS[i])).CellValue
          else
            fn_servchr_total := 0;
            
          fn_cd := ss_spilt_order.ActiveSheet.GetCellObject(0, strtoint(TS[i])).Text;
          
          InsertDS.CommandText := 'insert into fnt_recept_detail('+
          'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
          'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
          'PB_USER_CREATE, PB_USER_NOW)values('+
          QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+ QtdStr(FN_CD)+
          QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
          QtdStr(user.pb_user)+QtdStr(user.pb_cmp, ')');
          InsertDS.Execute;          
        end;        
      end;
      md_rigth.next;
    end;

    vCol := FNMOP_StartCol-3;
    S := CheckAmount(vCol);
    if S<>'' then
    begin
      InsertDS.RemoteServer := cds_ar.RemoteServer;
      InsertDS.ProviderName := 'dsp_genno';
      ss := widestring(InsertDS.DataRequest('1;ARR_PAYMENT'));
      year  := strtoint(copy(ss, 1, 4));
      count := strtoint(copy(ss, 5, length(s)));
      ss := inttostr(year)+Generate(count, 6);
      InsertDS.ProviderName := cds_ar.ProviderName;
      TS.Clear;
      TS.DelimitedText := S;            
      InsertDS.CommandText := 'insert into fnt_arrear_head('+
      'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, '+
      'OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, '+
      'FN_PAY_CD, PB_USER_CREATE, PB_USER_NOW)values('+
      QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+ QtdStr(md_rigth.FieldByName('fn_doc_type'))+QtdStr(FHN)+
      QtdStr(Fcds_pay.fieldbyname('OP_VT_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_VT_NO'))+QtdStr(Fcds_pay.fieldbyname('OP_ASGN_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_ASGN_NO'))+'''PAY'','+
      QtdStr(md_rigth.fieldbyname('FN_PAY_CD'))+QtdStr(user.pb_user)+QtdStr(user.pb_user, ')');
      InsertDS.Execute;
      for i:=0 to TS.count-2 do
      begin
        if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).Text)<>'' then
          fn_amt_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).CellValue
        else
          fn_amt_total := 0;

        if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).Text)<>'' then
          fn_disc_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).CellValue
        else
          fn_disc_total := 0;

        if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol+2, strtoint(TS[i])).Text)<>'' then
          fn_servchr_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol+2, strtoint(TS[i])).CellValue
        else
          fn_servchr_total := 0;
            
        fn_cd := ss_spilt_order.ActiveSheet.GetCellObject(0, strtoint(TS[i])).Text;
          
        InsertDS.CommandText := 'insert into fnt_arrear_detail('+
        'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
        'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
        'PB_USER_CREATE, PB_USER_NOW)values('+
        QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+ QtdStr(FN_CD)+
        QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
        QtdStr(user.pb_user)+QtdStr(user.pb_cmp, ')');
        InsertDS.Execute;

                  
      end;
    end
    else
    begin

    end;

    dm_finopd.OPDDocPrint(SetDocNo);

  finally
    SetDocNo.Free;
    InsertDS.free;
    TS.Free;
  end;
end;
}

{function TFinOrderRigthFrm.Save2ServerSplit: boolean;
var
  delta: TClientDataSet;
  InsertDS: TClientDataSet;
  S, yy, SS, fn_cd: string;
  year, count, i, vCol, thick: integer;
  DateNow: TDateTime;
  TS, STRS, Fx: TStringList;
  disc_amt, total_amt, fn_amt_total, fn_disc_total, fn_servchr_total, fn_total, c_test, fn_arr, check_balanced, fn_disc : Currency;
  SetDocNo, SetDocType: TStringList;
  F: boolean;
  MISC: TMISC;
  PRT: TPRT;
  B, loopup: boolean;
  asign_loop, j: integer;
  fn_ret: double;
  xamt_total, xdisc_total, xcd: TStringList;

label
  X;

  procedure UpdateASSIGN_PENDING(fn_sts: string);
  begin
    STRS.Add('update opt_assign set op_asgn_fn_sts='''+fn_sts+''' where op_hn='+
      QtdStr(FHN, ' and op_vt_no=')+QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and OP_VT_DATE=')+
      QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_VT_DATE'), ' ')+
      cmp_str+' and pb_cmp_cd='+QtdStr(user.pb_cmp, ''));
  end;

  procedure UpdateVISIT_PENDING(fn_sts: string);
  begin
    STRS.Add('update opt_visit set op_vt_fn_sts='''+fn_sts+''' where op_hn='+
      QtdStr(FHN, ' and op_vt_no=')+QtdStr(Fcds_pay.FieldByName('op_vt_no'), ' and OP_VT_DATE=')+
      QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_VT_DATE'), ' and pb_cmp_cd=')+QtdStr(user.pb_cmp, ''));
  end;

  procedure InsertDetail;
  var
    lstr: string;
  begin
    fn_cd := xcd[i];

    lstr := 'insert into fnt_recept_detail('+
    'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
    'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
    'PB_USER_CREATE, PB_USER_NOW)values('+
    QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+ QtdStr(FN_CD)+
    QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
    QtdStr(user.pb_user)+QtdStr(user.pb_cmp, ')');

    STRS.Add(lstr);
    fn_total := StrToCurr(xamt_total[i]);
    fn_disc  := StrToCurr(xdisc_total[i]);
    cds_pay_balanced.Filtered := true;
    cds_pay_balanced.Filter := 'fn_cd='+QtdStr(FN_CD, ' ');
    cds_pay_balanced.First;
  end;

begin
  thick := GetTickCount;
  InsertDS := TClientDataSet.Create(application);
  DateNow := GetDateTimeFromServer(TSocketConnection(Fcds_search.RemoteServer));
  TS := TStringList.Create;
  TS.Delimiter := ';';
  SetDocNo := TStringList.Create;
  SetDocType := TStringList.Create;
  STRS := TStringList.Create;
  md_rigth.First;
  try
    while not md_rigth.Eof do
    begin
      vCol := FNMOP_StartCol+((md_rigth.RecNo-1)*FNMOP_IntervalCol);
      S := CheckAmount(vCol);
      if S<>'' then
      begin
        InsertDS.RemoteServer := Fcds_search.RemoteServer;
        InsertDS.ProviderName := 'dsp_genno';

        if md_rigth.FieldByName('fn_doc_type').AsString='001' then
          ss := widestring(InsertDS.DataRequest(user.pb_cmp+';FN_RECEIVE'))
        else
        if md_rigth.FieldByName('fn_doc_type').AsString='002' then
          ss := widestring(InsertDS.DataRequest(user.pb_cmp+';FN_INVT'))
        else
        if md_rigth.FieldByName('fn_doc_type').AsString='003' then
          ss := widestring(InsertDS.DataRequest(user.pb_cmp+';FN_EXPENSES'))
        else
        if md_rigth.FieldByName('fn_doc_type').AsString='004' then
          ss := widestring(InsertDS.DataRequest(user.pb_cmp+';FN_EXTRA'));

        year  := strtoint(copy(ss, 1, 4));
        count := strtoint(copy(ss, 5, length(ss)));
        ss := inttostr(year)+Generate(count, 6);
        //SetDocNo.Add(' (a.fn_doc_no='''+ss+''' and a.fn_doc_type='''+md_rigth.FieldByName('fn_doc_type').AsString+''')');
        SetDocNo.Add(ss);
        SetDocType.Add(md_rigth.FieldByName('fn_doc_type').AsString);
        //InsertDS.ProviderName := 'dsp_cmd';
        TS.Clear;
        TS.DelimitedText := S;

        //InsertDS.CommandText :=
        STRS.Add('insert into fnt_recept_head('+
        'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, '+
        'OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, '+
        'FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_NOW)values('+
        QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+ QtdStr(md_rigth.FieldByName('fn_doc_type'))+QtdStr(FHN)+
        QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_VT_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_VT_NO'))+QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_ASGN_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_ASGN_NO'))+'''PAY'','+
        QtdStr(md_rigth.fieldbyname('FN_PAY_CD'))+
        QtdStr(md_rigth.fieldbyname('fn_ar_cd'))+
        QtdStr(user.pb_user)+QtdStr(user.pb_user, ')'));
        //InsertDS.Execute;

        xamt_total  := TStringList.Create;
        xdisc_total := TStringList.Create;
        xcd         := TStringList.Create;
        //xamt_total  := TStringList.Create;
        //xdisc_total := TStringList.Create;


        //for i:=0 to TS.count-2 do
        i := 0;
        while i<=TS.Count-2 do
        begin
          if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).Text)<>'' then
            fn_amt_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).CellValue
          else
            fn_amt_total := 0;

          if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).Text)<>'' then
            fn_disc_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).CellValue
          else
            fn_disc_total := 0;

          if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol+2, strtoint(TS[i])).Text)<>'' then
            fn_servchr_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol+2, strtoint(TS[i])).CellValue
          else
            fn_servchr_total := 0;

          STRS.Add('insert into fnt_recept_detail('+
          'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
          'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
          'PB_USER_CREATE, PB_USER_NOW)values('+
          QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+QtdStr(FN_CD)+
          QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
          QtdStr(user.pb_user)+QtdStr(user.pb_cmp, ')'));


          fn_cd := ss_spilt_order.ActiveSheet.GetCellObject(0, strtoint(TS[i])).Text;
          fn_total := fn_amt_total;
          fn_disc  := fn_disc_total;

          xamt_total.Add(FloatToStr(fn_amt_total));
          xdisc_total.Add(FloatToStr(fn_disc_total));
          xcd.Add(fn_cd);
          i := i+1;
        end;

          {if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol+3, strtoint(TS[i])).Text)<>'' then
            fn_servchr_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol+3, strtoint(TS[i])).CellValue
          else
            fn_servchr_total := 0;}

        {i := 0;

        while i<=xamt_total.Count-1 do
        begin
          //fn_cd := xcd[i];

          {STRS.Add('insert into fnt_recept_detail('+
          'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
          'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
          'PB_USER_CREATE, PB_USER_NOW)values('+
          QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+QtdStr(FN_CD)+
          QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
          QtdStr(user.pb_user)+QtdStr(user.pb_cmp, ')'));
           }
          {fn_total := StrToCurr(xamt_total[i]);
          fn_disc  := StrToCurr(xdisc_total[i]);
          cds_pay_balanced.Filtered := true;
          cds_pay_balanced.Filter := 'fn_cd='+QtdStr(FN_CD, ' ');
          cds_pay_balanced.First;}

         { loopup := true;
          InsertDetail;
          while ((not cds_pay_balanced.Eof) and (loopup)) do
          begin
            if (cds_pay_balanced.FieldByName('total_balanced').AsCurrency>0) then
            begin
              if (fn_total+fn_disc)>=cds_pay_balanced.FieldByName('total_balanced').AsCurrency then
              begin
                check_balanced := cds_pay_balanced.FieldByName('total_balanced').AsFloat;

                if fn_disc=0 then
                begin
                  total_amt := check_balanced;
                  disc_amt  := 0;
                end
                else
                begin
                  fn_ret := fn_total/fn_disc;
                  total_amt := round(check_balanced*fn_ret);
                  disc_amt := check_balanced-total_amt;
                  if disc_amt<=0 then
                  begin
                    disc_amt := check_balanced;
                    total_amt := 0;
                  end;
                end;
                s := 'insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('+
                  QtdStr(user.pb_cmp)+
                  QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
                  QtdStr(cds_pay_balanced.FieldByName('fn_cd'))+
                  QtdStr(FHN)+
                  QtdStr(total_amt, 12, 2)+
                  QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_vt_date'))+
                  QtdStr(cds_pay_balanced.FieldByName('op_vt_no'))+
                  QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_asgn_date'))+
                  QtdStr(cds_pay_balanced.FieldByName('op_asgn_no'))+
                  QtdStr(ss)+
                  QtdStr(cds_pay_balanced.FieldByName('dr_cmp_cd'))+
                  QtdStr(cds_pay_balanced.FieldByName('dr_cd'))+
                  QtdStr(cds_pay_balanced.FieldByName('df_cd'))+
                  QtdStr(cds_pay_balanced.FieldByName('dr_wrk_type'))+
                  QtdStr(cds_pay_balanced.FieldByName('df_amt').AsFloat)+
                  QtdStr(md_rigth.FieldByName('fn_doc_type').AsString)+
                  QtdStr(disc_amt, 12, 2, ')');
                  STRS.Add(S);
                cds_pay_balanced.Edit;
                cds_pay_balanced.FieldByName('total_balanced').AsFloat := 0;
                cds_pay_balanced.Post;
                fn_total := fn_total-total_amt;
                fn_disc := fn_disc-disc_amt;
                loopup := true;
              end
              else
              begin
                check_balanced := cds_pay_balanced.FieldByName('total_balanced').AsCurrency;

                s := 'insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('+
                  QtdStr(user.pb_cmp)+
                  QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
                  QtdStr(cds_pay_balanced.FieldByName('fn_cd'))+
                  QtdStr(FHN)+
                  QtdStr(fn_total, 12, 2)+
                  QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_vt_date'))+
                  QtdStr(cds_pay_balanced.FieldByName('op_vt_no'))+
                  QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_asgn_date'))+
                  QtdStr(cds_pay_balanced.FieldByName('op_asgn_no'))+
                  QtdStr(ss)+
                  QtdStr(cds_pay_balanced.FieldByName('dr_cmp_cd'))+
                  QtdStr(cds_pay_balanced.FieldByName('dr_cd'))+
                  QtdStr(cds_pay_balanced.FieldByName('df_cd'))+
                  QtdStr(cds_pay_balanced.FieldByName('dr_wrk_type'))+
                  QtdStr(cds_pay_balanced.FieldByName('df_amt').AsFloat)+
                  QtdStr(md_rigth.FieldByName('fn_doc_type').AsString)+
                  QtdStr(fn_disc, 12, 2, ')');

                STRS.Add(S);
                cds_pay_balanced.Edit;
                cds_pay_balanced.FieldByName('total_balanced').AsFloat := check_balanced-fn_total-fn_disc;
                cds_pay_balanced.Post;
                fn_disc := 0;
                fn_total := 0;
                loopup := false;
                goto X;
                //i := i+1;
                //InsertDetail;
              end;
            end;
            cds_pay_balanced.Next;
          end;
X:
          cds_pay_balanced.Filtered := false;
          i := i+1;
        end;
      end;
      md_rigth.next;
    end;

    fn_arr := ss_spilt_order.ActiveSheet.GetCellObject(5, 47).CellValue;
    {if FGroup then
    begin
      if fn_arr=0 then
      begin
        UpdateVISIT_PENDING('PAY');
        UpdateASSIGN_PENDING('PAY');
      end
      else
      begin
        UpdateVISIT_PENDING('PARTIAL');
        UpdateASSIGN_PENDING('PARTIAL');
      end;
    end
    else
    begin}
     { S := 'select count(*) as assign_no from opt_assign where op_hn='+
           QtdStr(Fcds_search.FieldByName('op_hn'), ' and op_vt_no=')+
           QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
           QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
      cds_update.CommandText := S;
      cds_update.Data := cds_update.DataRequest(cds_update.CommandText);
      {if FN_Assign.asgns_no.Count = cds_update.FieldByName('assign_no').AsInteger then
      begin
        if fn_arr=0 then
        begin
          UpdateVISIT_PENDING('PAY');
          UpdateASSIGN_PENDING('PAY');
        end
        else
        begin
          UpdateVISIT_PENDING('PARTIAL');
          UpdateASSIGN_PENDING('PARTIAL')
        end;
      end
      else
      begin
        UpdateVISIT_PENDING('PARTIAL');
        if fn_arr=0 then
        begin
          UpdateASSIGN_PENDING('PAY');
        end
        else
        begin
          UpdateASSIGN_PENDING('PARTIAL')
        end;
      end;}

    //end;

    {STRS.SaveToFile('c:\opd.txt');
    InsertDS.ProviderName := 'dsp_cmd';
    //exec record
    Fx := TStringList.Create;
    for i := 0 to STRS.count-1 do
    begin
      thick := GetTickCount;
      InsertDS.DataRequest(STRS[i]);
      thick := GetTickCount-thick;
      Fx.Add(STRS[i]);
      Fx.Add(inttostr(thick));
    end;
    //exec record
    Fx.SaveToFile('c:\opd-exe.txt');

    if ShowCashFrm<>nil then
      ShowCashFrm.Hide;

    S := '';
    for i:=0 to SetDocNo.Count-1 do
    begin
      S := S+' (fn_doc_no='''+SetDocNo[i]+''' and fn_doc_type='''+SetDocType[i]+''') or ';
    end;

    S := ' "select a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
    '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as dr_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1) as ar, '+
    'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr '+
    'from fnt_recept_head a '+
    'left join opm_pt b on(b.op_hn=a.op_hn) '+
    'left join opt_visit c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
    'left join opt_assign d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join bcar h on(h.code=d.ar_code) '+
    'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp+''' and '+ACQtdStr(S, 3)+' order by a.fn_doc_no "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, a.fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt+a.fn_servchr_amt-a.fn_disc_amt) as fn_total '+
         'from fnt_recept_detail a '+
         'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';

    MISC.App := Application;
    MISC.RemoteServer := cds_update.RemoteServer;
    MISC.User := user;
    PRT.command_str1 := PChar(S);
    PRT.Company := Pchar('กล้วยน้ำไทย');
    PRT.Address := PChar('');
    PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD.rtm');
    PRT.PRT := PChar('');
    PRT.DeviceType := PChar('srceen');
    dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
  finally
    STRS.Free;
    SetDocType.Free;
    SetDocNo.Free;
    InsertDS.free;
    TS.Free;
    ModalResult := ID_OK;
  end;
end;}

//function TFinOrderRigthFrm.Save2ServerSplit: boolean;
//var
//  delta: TClientDataSet;
//  InsertDS: TClientDataSet;
//  S, yy, SS, fn_cd, D, asgn, assign, ss_vat: string;
//  year, count, i, vCol, thick: integer;
//  DateNow: TDateTime;
//  TS, STRS, assign1, fn_cd1, fx, fx1: TStringList;
//  paid, disc, ratio, amt, disc_amt, total_amt, fn_amt_total, fn_disc_total, fn_servchr_total, fn_total, c_test, fn_arr, check_balanced, fn_disc : Currency;
//  SetDocNo, SetDocType: TStringList;
//  F: boolean;
//  MISC: TMISC;
//  PRT: TPRT;
//  B, loopup: boolean;
//  asign_loop, j: integer;
//  fn_ret: double;
//  xamt_total, xdisc_total, xcd: TStringList;
//  l_deposit_amt, l_deposit_amt_count: Double;
//  V: OleVariant;
//  VAT: double;
//  IVAT: string;
//  assignx: integer;
//  assigndatex: string;
//  VInsert: OleVariant;
//  fin_cd_check_bal: Double;
//  old_fin_cd_check: string;
//  sJson: string;
//  rta, file1: string;
//label
//  z;
//begin
//  md_rigth.DisableControls;
//  VAT := 0;
//  if cb_vat.Visible then
//  begin
//    case cb_vat.ItemIndex of
//      0: begin
//           VAT := 0;
//           IVAT := 'N';
//         end;
//      1: begin
//           VAT := INCLUDE_VAT;
//           IVAT := 'I';
//         end;
//      2: begin
//           VAT := INCLUDE_VAT;
//           IVAT := 'E';
//         end;
//    end;
//  end;
//
//  ss_spilt_order.Visible := false;
//  try
//    thick := GetTickCount;
//    InsertDS := TClientDataSet.Create(application);
//    //DateNow := GetDateTimeFromServer(TSocketConnection(Fcds_search.RemoteServer));
//    DateNow := dm_master.GetDateTime;
//    TS := TStringList.Create;
//    TS.Delimiter := ';';
//    SetDocNo := TStringList.Create;
//    SetDocType := TStringList.Create;
//    STRS := TStringList.Create;
//    md_rigth.First;
//    l_deposit_amt := ce_deposit.Value;
//    try
//      cds_pay_balanced.Filtered := false;
//      while not md_rigth.Eof do
//      begin
//        vCol := FNMOP_StartCol+((md_rigth.RecNo-1)*FNMOP_IntervalCol);
//        S := CheckAmount(vCol);
//        if S<>'' then
//        begin
//          // NEW API KEY
//
//          // End New api key
//          InsertDS.RemoteServer := Fcds_search.RemoteServer;
//          InsertDS.ProviderName := 'dsp_genno';
//
//          if md_rigth.FieldByName('fn_doc_type').AsString='001' then
//          begin
//            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_RECEIVE_CALL, DefaultGEN.GEN_DOC_FN_RECEIVE]));
//          end
//          else
//          if md_rigth.FieldByName('fn_doc_type').AsString='002' then
//          begin
//            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_INVT_CALL, DefaultGEN.GEN_DOC_FN_INVT]));
//          end
//          else
//          if md_rigth.FieldByName('fn_doc_type').AsString='003' then
//          begin
//            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXPENSES_CALL, DefaultGEN.GEN_DOC_FN_EXPENSES]));
//          end
//          else
//          if md_rigth.FieldByName('fn_doc_type').AsString='004' then
//          begin
//            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXTRA_CALL, DefaultGEN.GEN_DOC_FN_EXTRA]));
//          end;
//          {else
//          begin
//            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXPENSES_CALL, DefaultGEN.GEN_DOC_FN_EXPENSES]));
//          end;
//          }
//          ss := trim(VarToStr(V[0]));
//
//
//          md_rigth.Edit;
//          md_rigth.FieldByName('fn_doc_no').AsString := ss;
//          md_rigth.post;
//          {year  := strtoint(copy(ss, 1, 4));
//          count := strtoint(trim(copy(ss, 5, length(ss))));
//          ss := inttostr(year)+Generate(count, 6);}
//
//          SetDocNo.Add(ss);
//          SetDocType.Add(md_rigth.FieldByName('fn_doc_type').AsString);
//          TS.Clear;
//          TS.DelimitedText := S;
//
//          STRS.Add('insert into fnt_recept_head('+
//          'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, '+
//          'OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, '+// PB_DEP_CD, '+
//          //'FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, FN_VAT, FN_VAT_EXTENT)values('+
//          'FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, FN_VAT, FN_VAT_EXTENT)values('+
//          //'FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
//          QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+ QtdStr(md_rigth.FieldByName('fn_doc_type'))+QtdStr(FHN)+
//          QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_VT_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_VT_NO'))+
//          QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_ASGN_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_ASGN_NO'))+'''PAY'','+
//          QtdStr(md_rigth.fieldbyname('FN_PAY_CD'))+
//          QtdStr(md_rigth.fieldbyname('fn_ar_cd'))+
//          QtdStr(user.pb_user_cd)+
//          QtdStr(user.pb_user_cd)+
//          QtdStr(user.pb_user_cd)+
//          QtdStr(VAT)+
//          QtdStr(IVAT, ')'));
//          l_deposit_amt_count := 0;
//
//          for i:=0 to TS.count-2 do
//          begin
//            fn_cd := ss_spilt_order.ActiveSheet.GetCellObject(0, strtoint(TS[i])).Text;
//
//            if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).Text)<>'' then
//              fn_amt_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).CellValue
//            else
//              fn_amt_total := 0;
//
//            if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).Text)<>'' then
//              fn_disc_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).CellValue
//            else
//              fn_disc_total := 0;
//
//            S := 'insert into fnt_recept_detail('+
//            'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
//            'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
//            'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
//            QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+
//            QtdStr(md_rigth.FieldByName('fn_doc_type'))+ QtdStr(FN_CD)+
//            QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
//            QtdStr(user.pb_user_cd)+
//            QtdStr(user.pb_user_cd)+
//            QtdStr(user.pb_user_cd, ')');
//            STRS.Add(S);
//
//            paid := fn_amt_total;
//            disc := fn_disc_total;
//
//            cds_pay_balanced.Filter := 'fn_cd='''+fn_cd+'''';
//            cds_pay_balanced.Filtered := true;
//
//            {if md_rigth.FieldByName('fn_doc_type').AsString='001' then
//              if deposit_amt>0 then
//              begin
//                S := 'insert into fnt_pay_deposit(op_hn, fn_deposit_no, FN_DOC_TYPE, FN_DOC_NO, FN_DEPOSIT_AMT) values ('''+
//                     FHN+''','''+deposit_no+''', '''+md_rigth.FieldByName('fn_doc_type').AsString+''', '''+
//                     ss+''', '+QtdStr(deposit_amt, 12, 2, ')');
//
//                STRS.Add(S);
//                deposit_amt := deposit_amt-paid;
//              end;}
//            if md_rigth.FieldByName('fn_doc_type').AsString='001' then
//              if l_deposit_amt>0 then
//              //if ce_deposit.Value>0 then
//              begin
//                {S := 'insert into fnt_pay_deposit(op_hn, fn_deposit_no, FN_DOC_TYPE, FN_DOC_NO, FN_DEPOSIT_AMT) values ('''+
//                     FHN+''','''+deposit_no+''', '''+md_rigth.FieldByName('fn_doc_type').AsString+''', '''+
//                     ss+''', '+QtdStr(deposit_amt, 12, 2, ')');
//
//                STRS.Add(S);}
//
//                if l_deposit_amt-paid>=0 then
//                begin
//                  l_deposit_amt_count := l_deposit_amt_count+paid;
//                  l_deposit_amt := l_deposit_amt-paid;
//                end
//                else
//                begin
//                  l_deposit_amt_count := l_deposit_amt_count+l_deposit_amt;
//                  l_deposit_amt := 0;
//                end;
//
//                //  l_deposit_amt_count := l_deposit_amt_count+paid;
//
//                //end;
//              end;
//
//            while (not cds_pay_balanced.Eof) and ((paid+disc)>0)do
//            begin
//              if old_fin_cd_check = fn_cd then    //new
//                amt := fin_cd_check_bal           //new
//              else                                //new
//                amt := cds_pay_balanced.FieldByName('total_balanced').AsCurrency;     //ต้องเปลี่ยนยอดรวมตรงนี้ ตอนเกลี่ยเงินมี 2 ใบ
//
//              if (paid+disc)>=amt then
//              begin
//                ratio := amt/(paid+disc);
//                if ratio=1 then
//                begin
//                  total_amt := paid*ratio;
//                end
//                else
//                begin
//                  total_amt := Round(paid*ratio);
//                end;
//                disc_amt  := amt-total_amt;
//
//                S :=  'insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, '+
//                      'fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('+
//                      QtdStr(user.pb_cmp_cd)+
//                      QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
//                      QtdStr(fn_cd)+
//                      QtdStr(FHN)+
//                      QtdStr(total_amt, 12, 2)+
//                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_vt_date'))+
//                      QtdStr(cds_pay_balanced.FieldByName('op_vt_no'))+
//                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_asgn_date'))+
//                      QtdStr(cds_pay_balanced.FieldByName('op_asgn_no'))+
//                      QtdStr(ss)+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_cmp_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('df_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_wrk_type'))+
//                      QtdStr(cds_pay_balanced.FieldByName('df_amt').AsFloat)+
//                      QtdStr(md_rigth.FieldByName('fn_doc_type').AsString)+
//                      QtdStr(disc_amt, 12, 2, ')');
//                STRS.Add(S);
//                paid := paid-total_amt;
//                disc := disc-disc_amt;
//                fin_cd_check_bal := 0;
//                old_fin_cd_check := ''
//              end
//              else
//              begin
//                S :=  'insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, '+
//                      'fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('+
//                      QtdStr(user.pb_cmp_cd)+
//                      QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
//                      //QtdStr(1)+
//                      QtdStr(fn_cd)+
//                      QtdStr(FHN)+
//                      QtdStr(paid, 12, 2)+
//                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_vt_date'))+
//                      QtdStr(cds_pay_balanced.FieldByName('op_vt_no'))+
//                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_asgn_date'))+
//                      QtdStr(cds_pay_balanced.FieldByName('op_asgn_no'))+
//                      QtdStr(ss)+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_cmp_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('df_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_wrk_type'))+
//                      QtdStr(cds_pay_balanced.FieldByName('df_amt').AsFloat)+
//                      QtdStr(md_rigth.FieldByName('fn_doc_type').AsString)+
//                      QtdStr(disc, 12, 2, ')');
//                STRS.Add(S);
//                fin_cd_check_bal := amt-paid;
//                old_fin_cd_check := fn_cd;
//                paid := 0;
//                disc := 0;
//              end;
//
//              cds_pay_balanced.Next;
//            end;
//
//            cds_pay_balanced.Filtered := false;
//
//          end;
//        end;
//        if md_rigth.FieldByName('fn_doc_type').AsString='001' then
//        begin
//          if l_deposit_amt_count>0 then
//          begin
//            S := 'insert into fnt_pay_deposit(op_hn, fn_deposit_no, FN_DOC_TYPE, FN_DOC_NO, FN_DEPOSIT_AMT) values ('''+
//                 FHN+''','''+deposit_no+''', '''+md_rigth.FieldByName('fn_doc_type').AsString+''', '''+
//                 ss+''', '+QtdStr(l_deposit_amt_count, 12, 2, ')');
//
//            STRS.Add(S);
//          end;
//
//          md_cash.First;
//          while not md_cash.Eof do
//          begin
//            S := 'insert into FNT_PAYING('+
//                 'PB_CMP_CD, FN_DOC_NO, FN_DOC_TYPE, fn_paid_cd, '+
//                 'fn_bank_no, FN_PAYING, FN_PAY_NAME, FN_PAY_TYPE) values ('+
//                 QtdStr(user.pb_cmp_cd)+
//                 QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+
//                 QtdStr(md_cash.FieldByName('fn_paid_cd'))+
//                 QtdStr(md_cash.FieldByName('fn_bank_no'))+
//                 QtdStr(md_cash.FieldByName('fn_paying'))+
//                 QtdStr(md_cash.FieldByName('fn_pay_name'))+
//                 QtdStr(md_cash.FieldByName('fn_type'), ')');
//            STRS.Add(S);
//            md_cash.Next;
//          end;
//        end;
//
//        md_rigth.Next;
//      end;
//
//      //InsertDS.ProviderName := 'dsp_cmd';
//      InsertDS.ProviderName := 'dsp_cmd_trans';
//      //InsertDS.SaveToFile('c:\opd.tXt');
//      //STRS.SaveToFile('c:\opd.tXt');
//      //exec record
//
//      // Comment
//      VarClear(VInsert);
//      VInsert := VarArrayCreate([0, STRS.Count-1], varVariant);
//      //VarArrayRedim(VInsert, STRS.Count-1);
//      for i := 0 to STRS.count-1 do
//      begin
//        VInsert[i] := STRS[i];
//        //InsertDS.DataRequest(STRS[i]);
//      end;
//      InsertDS.DataRequest(VInsert);
//      VarClear(VInsert);
//
//      md_rigth.First;
//      while not md_rigth.Eof do
//      begin
//        if (md_rigth.FieldByName('fn_doc_no').AsString<>'') then
//        begin
//          SQLProcedure(VarArrayOf(['P_FIN_OPD_SIMB', user.pb_cmp_cd, md_rigth.FieldByName('fn_doc_no').AsString,
//                md_rigth.FieldByName('fn_doc_type').AsString]));
//        end;
//        md_rigth.Next;
//      end;
//      {for i := 0 to STRS.count-1 do
//      begin
//        InsertDS.DataRequest(STRS[i]);
//      end;}
//
//      //exec record
//
//      S := '';
//      if cb_preview.Checked then
//        PRT.DeviceType := PChar('Screen')
//      else
//        PRT.DeviceType := PChar('Printer');
//
//      if cb_noprint.Checked then
//      begin
//        for i:=0 to SetDocNo.Count-1 do
//        begin
//          if SetDocType[i]='001' then //ใบเสร็จรับเงิน
//          begin
//            if DefaultPRT.PRT_SHOP='Y' then
//            begin
//              if FileExists(path+F_REPORT_PATH+'FINOPD-001-Shop.rtm') then
//              begin
//                PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-001-Shop.rtm');
//                PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
//              end
//              else
//              begin
//                MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-001-Shop.rtm ไม่เจอ', mtError, [mbOK], 0);
//                goto z;
//              end;
//            end
//            else
//            begin
//              if FileExists(path+F_REPORT_PATH+'FINOPD-001.rtm') then
//              begin
//                PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-001.rtm');
//                PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
//              end
//              else
//              begin
//                MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-001.rtm ไม่เจอ', mtError, [mbOK], 0);
//                goto z;
//              end;
//
////              if FileExists(path+F_REPORT_PATH+'FINOPD-001-A.rtm') then
////              begin
////                PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-001-A.rtm');
////                PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
////              end
////              else
////              begin
////                //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-001-A.rtm ไม่เจอ', mtError, [mbOK], 0);
////                //goto z;
////              end;
//
//            end;
//          end;
//
//          if SetDocType[i]='002' then //ใบแจ้งค่าใช้จ่าย
//          begin
////
////          try
////            sJson := '{"companyCode": "'+User.pb_cmp_cd+'","documentType": "'+SetDocType[i]+'","documentNumber": "'+SetDocNo[i]+'","user":"'+User.pb_user_pwd+'"}';
////
//////            sJson := '{ "compCode":"'+User.pb_cmp_cd+'", "userCode":"'+User.pb_user_cd+'", "userPass":"'+User.pb_user_pwd+'" }';
////
////            rta := dm_master.SENT_HISTOBC_API(DefaultVAR.SENT_HISTOBC_API_URL, sJson);
////
////            sJson := Copy(rta, 1, 15);
////
////            if (sJson='{"resultCode":0') then
////            begin
////               sJson := '';
////            end;
////
////          except
////
////          end;
//
//            if FileExists(path+F_REPORT_PATH+'FINOPD-002.rtm') then
//            begin
//              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-002.rtm');
//              //PRT.PRT := PChar('FIN01_PRT');
//              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_INVT);
//            end
//            else
//            begin
//              MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-002.rtm ไม่เจอ', mtError, [mbOK], 0);
//              goto z;
//              //exit;
//            end;
//
////            if FileExists(path+F_REPORT_PATH+'FINOPD-002-A.rtm') then
////            begin
////              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-002-A.rtm');
////              //PRT.PRT := PChar('FIN01_PRT');
////              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_INVT);
////            end
////            else
////            begin
////              //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-002-A.rtm ไม่เจอ', mtError, [mbOK], 0);
////              //goto z;
////              //exit;
////            end;
//
//          end;
//
//          if SetDocType[i]='003' then //ใบแจ้งค่าใช้จ่าย
//          begin
//            if FileExists(path+F_REPORT_PATH+'FINOPD-003.rtm') then
//            begin
//              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-003.rtm');
//              //PRT.PRT := PChar('FIN01_PRT');
//              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
//            end
//            else
//            begin
//              MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-003.rtm ไม่เจอ', mtError, [mbOK], 0);
//              goto z;
//            end;
//
////            if FileExists(path+F_REPORT_PATH+'FINOPD-003-A.rtm') then
////            begin
////              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-003-A.rtm');
////              //PRT.PRT := PChar('FIN01_PRT');
////              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
////            end
////            else
////            begin
////              //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-003-A.rtm ไม่เจอ', mtError, [mbOK], 0);
////              //goto z;
////            end;
//            //exit;
//          end;
//
//          S := ' (a.fn_doc_no='''+SetDocNo[i]+''' and a.fn_doc_type='''+SetDocType[i]+''')    ';
//
//          {ss := 'select sum(a.fn_paid_amt) as fn_paid_amt, '+
//                '(case when b.fn_vat_extent=''N'' then a.fn_paid_amt when b.fn_vat_extent=''I'' then a.fn_paid_amt '+
//                'when b.fn_vat_extent=''E'' then (a.fn_paid_amt+(a.fn_paid_amt*b.fn_vat/100)) end) as fn_paid_vat_amt '+
//                'from fnt_recept_detail a left join fnt_recept_head b on(b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type and b.pb_cmp_cd=a.pb_cmp_cd) '+
//                //'where b.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+
//                //cds_head.FieldByname('fn_doc_no').AsString+''' and b.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' '+
//                'where b.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+S+
//                ' group by b.fn_vat_extent, a.fn_paid_amt, b.fn_vat ';                            }
//          ss := 'select sum(a.fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+
//                FormatFloat('0.00', VAT/100)+')) as fn_paid_vat_amt from fnt_recept_detail a where a.pb_cmp_cd='''+
//                user.pb_cmp_cd+''' and '+ACQtdStr(S, 3);
//          cds_sum.Data := cds_sum.DataRequest(ss);
//
//          if cb_select.Checked then
//          begin
//            SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
//            SS_VAT := BathStrThai(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
//          end
//          else
//          begin
//            SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
//            SS_VAT := BathStrEng(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
//          end;
//          cds_sum.Close;
//
//          if cb_select.Checked then
//          begin
//            {ss := 'select sum(a.fn_paid_amt) as fn_paid_amt from fnt_recept_detail a where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3);
//            cds_sum.Data := cds_sum.DataRequest(ss);
//            SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
//            cds_sum.Close;}
//            S := ' "select char(a.fn_doc_date, local) as fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_type, we.fn_doc_des, '+
//            '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, char(c.op_vt_date, local) as op_vt_date, c.op_vt_time, '+
//            '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1||'' ''||''(''||h.code||'')'') as ar, h.billaddress, '+
//            'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
//            SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, '+
//            '(v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, char(date(a.pb_now), local)||'' ''||char(time(a.pb_now), local) as pb_now, z.pb_dep_des, '''+
//            user.pb_user_des+''' as user_name, '''+SS_VAT+''' as CurStr_vat, a.fn_vat, a.fn_vat_extent, b.op_id_no, h.taxno '+
//            'from fnt_recept_head a '+
//            'left join opm_pt b on(b.op_hn=a.op_hn) '+
//            'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
//            'left join fnm_document_type we on(we.fn_doc_type=a.fn_doc_type) '+
//            'left join opt_visit c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
//            'left join opt_assign d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
//            'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
//            'left join bcar h on(h.code=a.ar_cd) '+
//            'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
//            'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
//            'left join emm_employee g on(g.em_cmp_cd=d.pb_cmp_cd and g.em_cd=d.dr_cd) '+
//            'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
//            'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
//            'left join emm_employee em on(em.em_cmp_cd=u.pb_cmp_cd and em.em_cd=c.pb_user_create) '+
//            'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
//            'where a.ip_an='''' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3)+' order by a.fn_doc_no "';
//
//            if DefaultPRT.PRT_SHOP='Y' then
//            begin
//              S := S+';"select * from v_rpt_detail_shop where pb_cmp_cd=:pb_cmp_cd and fn_doc_no=:fn_doc_no and fn_doc_type=:fn_doc_type "';
//            end else if cb_simb.Checked then
//            begin
//              S := S +
//                ';"select a.fn_doc_no, b.pb_des as fn_cd_des, '''' as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
//                'from FNT_RECEPT_DETAIL_SIMB a '
//                + 'left join PBM_SIMB b on (b.pb_cd=a.pb_cd) where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type AND a.FN_STATUS ='''' order by b.orderby"';
//            end
//            else
//            begin
//              S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, '+
//                   //' (a.fn_paid_amt+a.fn_servchr_amt-a.fn_disc_amt) as fn_total '+
//                   ' (a.fn_paid_amt) as fn_total '+
//                   'from fnt_recept_detail a '+
//                   'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
//                   'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type and a.fn_doc_date=:fn_doc_date  order by double(b.fn_cd) "';
//            end;
//            MISC.App := Application;
//            MISC.RemoteServer := cds_update.RemoteServer;
//            MISC.User := user;
//            PRT.command_str1 := PChar(S);
//            PRT.Company := Pchar('กล้วยน้ำไทย');
//            PRT.Address := PChar('');
//          end
//          else
//          begin
//            {ss := 'select sum(a.fn_paid_amt) as fn_paid_amt from fnt_recept_detail a where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3);
//            cds_sum.Data := cds_sum.DataRequest(ss);
//            SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
//            cds_sum.Close;}
//
//            S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_type, we.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
//            '(f.em_pfx_des_eng||'' ''||f.em_name_eng||'' ''||f.em_sname_eng) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1||'' ''||''(''||h.code||'')'') as ar, h.billaddress, '+
//            'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
//            SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, a.pb_now, z.pb_dep_des,'''+
//            user.pb_user_des+''' as user_name, '''+SS_VAT+''' as CurStr_vat, a.fn_vat, a.fn_vat_extent, b.op_id_no, h.taxno '+
//            'from fnt_recept_head a '+
//            'left join opm_pt b on(b.op_hn=a.op_hn) '+
//            'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
//            'left join fnm_document_type we on(we.fn_doc_type=a.fn_doc_type) '+
//            'left join opt_visit c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
//            'left join opt_assign d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
//            'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
//            'left join bcar h on(h.code=a.ar_cd) '+
//            'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
//            'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
//            'left join emm_employee g on(g.em_cmp_cd=d.pb_cmp_cd and g.em_cd=d.dr_cd) '+
//            'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
//            //'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
//            'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
//            'left join emm_employee em on(em.em_cmp_cd=u.em_cmp_cd and em.em_cd=c.pb_user_create) '+
//            'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
//            'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3)+' order by a.fn_doc_no "';
//
//            if DefaultPRT.PRT_SHOP='Y' then
//            begin
//              S := S+';"select * from v_rpt_detail_shop where pb_cmp_cd=:pb_cmp_cd and fn_doc_no=:fn_doc_no and fn_doc_type=:fn_doc_type "';
//            end else if cb_simb.Checked then
//            begin
//              S := S +
//                ';"select a.fn_doc_no, b.pb_des as fn_cd_des, '''' as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
//                'from FNT_RECEPT_DETAIL_SIMB a '
//                + 'left join PBM_SIMB b on (b.pb_cd=a.pb_cd) where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type AND a.FN_STATUS ='''' order by b.orderby"';
//            end
//            else
//            begin
//              S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, '+
//                   //' (a.fn_paid_amt+a.fn_servchr_amt-a.fn_disc_amt) as fn_total '+
//                   ' (a.fn_paid_amt) as fn_total '+
//                   'from fnt_recept_detail a '+
//                   'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
//                   'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type order by double(b.fn_cd) "';
//            end;
//            MISC.App := Application;
//            MISC.RemoteServer := cds_update.RemoteServer;
//            MISC.User := user;
//            PRT.command_str1 := PChar(S);
//            PRT.Company := Pchar('กล้วยน้ำไทย');
//            PRT.Address := PChar('');
//          end;
//          //frmMessageWaiting.Close;
//          dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
//          file1 := PRT.AFile;
//          file1 := Copy(file1, 0, length(file1)-4);
//          PRT.AFile := PWideChar(file1 + '-A.rtm');
//          if FileExists(PRT.AFile) then
//          begin
//            dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
//          end;
//  Z:
//
//
//        end;
//      end;
//      //frmMessageWaiting.Close;
//    finally
//      if fgroup then
//      begin
//        cds_deposit.CommandText := 'select check_balanced from check_opd_bal_group1 where pb_cmp_cd='+
//          QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
//          QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
//          QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
//        cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);
//        if not cds_deposit.IsEmpty then
//          if (cds_deposit.FieldByName('check_balanced').AsCurrency=0) or
//             (cds_deposit.FieldByName('check_balanced').AsCurrency=1) then
//          begin
//            if MessageDlg('คนไข้ HN '+Fcds_search.FieldByName('op_hn').AsString+' จ่ายเงินหมดแล้วคนต้องการจะปิดคนไข้หรือไม่', mtWarning, [mbOK, mbCancel], 0)=id_ok then
//            begin
//              cds_update.CommandText := 'update opt_assign set op_asgn_fn_sts=''LOCKED'' where pb_cmp_cd='+
//                QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
//                QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
//                QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
//              cds_update.Execute;
//
//              cds_update.CommandText := 'update opt_visit set op_vt_fn_sts=''LOCKED'' where pb_cmp_cd='+
//                QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
//                QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
//                QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
//              cds_update.Execute;
//            end;
//          end;
//      end
//      else
//      begin
//        //try
//          assignx := strtoint(FN_Assign.asgns_no[0]);
//          assigndatex := FN_Assign.asgns_date_sql[0];
//
//          {cds_deposit.CommandText := 'select check_balanced from check_opd_bal_ungroup where pb_cmp_cd='+
//            QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
//            QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
//            QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), ' and op_asgn_no=')+
//            QtdStr(Fcds_search.FieldByName('op_asgn_no'), ' and op_asgn_date=')+
//            QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_asgn_date'), '');}
//
//          cds_deposit.CommandText := 'select check_balanced from check_opd_bal_ungroup1 where pb_cmp_cd='+
//            QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
//            QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
//            QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), ' and op_asgn_no=')+
//            QtdStr(assignx, ' and op_asgn_date=''')+assigndatex+'''';
//          cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);
//          if not cds_deposit.IsEmpty then
//            if (cds_deposit.FieldByName('check_balanced').AsCurrency=0) or
//               (cds_deposit.FieldByName('check_balanced').AsCurrency=1) then
//            begin
//              if MessageDlg('คนไข้ HN '+Fcds_search.FieldByName('op_hn').AsString+' PN: '+inttostr(assignx)+' จ่ายเงินหมดแล้วคนต้องการจะปิดคนไข้หรือไม่', mtWarning, [mbOK, mbCancel], 0)=id_ok then
//              begin
//                cds_update.CommandText := 'update opt_assign set op_asgn_fn_sts=''LOCKED'' where pb_cmp_cd='+
//                  QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
//                  QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
//                  QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), ' and op_asgn_no=')+
//                  QtdStr(assignx, ' and op_asgn_date=')+
//                  QtdBDMY_WO_TIME(StrToDate(FN_Assign.asgns_date[0]), '');
//                cds_update.Execute;
//
//                {cds_deposit.CommandText := 'select check_balanced from check_opd_bal_group1 where pb_cmp_cd='+
//                  QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
//                  QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
//                  QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
//                cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);
//
//
//                cds_update.CommandText := 'update opt_visit set op_vt_fn_sts=''LOCKED'' where pb_cmp_cd='+
//                    QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
//                    QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
//                    QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
//                cds_update.Execute;}
//
//
//                {cds_update.CommandText := 'select distinct op_asgn_fn_sts from opt_assign where pb_cmp_cd='+
//                  QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
//                  QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
//                  QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
//                cds_update.Open;
//                if cds_update.RecordCount=1 then
//                begin
//                  cds_update.Close;
//                  cds_update.CommandText := 'update opt_visit set op_vt_fn_sts=''LOCKED'' where pb_cmp_cd='+
//                    QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
//                    QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
//                    QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
//                  cds_update.Execute;
//                end;}
//                cds_update.Close;
//              end;
//            end;
//          //finally
//          //end;
//      end;
//
//      {MISC.App := Application;
//      MISC.RemoteServer := cds_update.RemoteServer;
//      MISC.User := user;
//      PRT.command_str1 := PChar(S);
//      PRT.Company := Pchar('กล้วยน้ำไทย');
//      PRT.Address := PChar('');
//      PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD.rtm');
//      PRT.PRT := PChar('FIN01_PRT');
//      PRT.DeviceType := PChar('srceen');
//      dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);}
//    //finally
//      STRS.Free;
//      SetDocType.Free;
//      SetDocNo.Free;
//      InsertDS.free;
//      TS.Free;
//    end;
//  finally
//    md_rigth.EnableControls;
//    ss_spilt_order.Visible := true;
//    ModalResult := ID_OK;
//  end;
//end;

function TFinOrderRigthFrm.Save2ServerSplit(group: boolean): boolean;
var
  delta: TClientDataSet;
  InsertDS: TClientDataSet;
  S, yy, SS, fn_cd, D, asgn, assign, ss_vat: string;
  year, count, i, vCol, thick: integer;
  DateNow: TDateTime;
  TS, STRS, assign1, fn_cd1, fx, fx1: TStringList;
  paid, disc, ratio, amt, disc_amt, total_amt, fn_amt_total, fn_disc_total, fn_servchr_total, fn_total, c_test, fn_arr, check_balanced, fn_disc : Currency;
  SetDocNo, SetDocType: TStringList;
  F: boolean;
  MISC: TMISC;
  PRT: TPRT;
  B, loopup: boolean;
  asign_loop, j: integer;
  fn_ret: double;
  xamt_total, xdisc_total, xcd: TStringList;
  l_deposit_amt, l_deposit_amt_count: Double;
  V: OleVariant;
  VAT: double;
  IVAT: string;
  assignx: integer;
  assigndatex: string;
  VInsert: OleVariant;
  fin_cd_check_bal: Double;
  old_fin_cd_check: string;
  sJson: string;
  rta, file1: string;
label
  z;
begin
  md_rigth.DisableControls;
  VAT := 0;
  if cb_vat.Visible then
  begin
    case cb_vat.ItemIndex of
      0: begin
           VAT := 0;
           IVAT := 'N';
         end;
      1: begin
           VAT := INCLUDE_VAT;
           IVAT := 'I';
         end;
      2: begin
           VAT := INCLUDE_VAT;
           IVAT := 'E';
         end;
    end;
  end;

  ss_spilt_order.Visible := false;
  try
    thick := GetTickCount;
    InsertDS := TClientDataSet.Create(application);
    //DateNow := GetDateTimeFromServer(TSocketConnection(Fcds_search.RemoteServer));
    DateNow := dm_master.GetDateTime;
    TS := TStringList.Create;
    TS.Delimiter := ';';
    SetDocNo := TStringList.Create;
    SetDocType := TStringList.Create;
    STRS := TStringList.Create;
    md_rigth.First;
    l_deposit_amt := ce_deposit.Value;
    try
      cds_pay_balanced.Filtered := false;
      while not md_rigth.Eof do
      begin
        vCol := FNMOP_StartCol+((md_rigth.RecNo-1)*FNMOP_IntervalCol);
        S := CheckAmount(vCol);
        if S<>'' then
        begin
            if group then
            begin

            end;
            md_rigth.Edit;
            md_rigth.FieldByName('fn_doc_no').AsString := ss;
            md_rigth.post;
          // NEW API KEY

          // End New api key
//          InsertDS.RemoteServer := Fcds_search.RemoteServer;
//          InsertDS.ProviderName := 'dsp_genno';
//
//          if md_rigth.FieldByName('fn_doc_type').AsString='001' then
//          begin
//            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_RECEIVE_CALL, DefaultGEN.GEN_DOC_FN_RECEIVE]));
//          end
//          else
//          if md_rigth.FieldByName('fn_doc_type').AsString='002' then
//          begin
//            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_INVT_CALL, DefaultGEN.GEN_DOC_FN_INVT]));
//          end
//          else
//          if md_rigth.FieldByName('fn_doc_type').AsString='003' then
//          begin
//            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXPENSES_CALL, DefaultGEN.GEN_DOC_FN_EXPENSES]));
//          end
//          else
//          if md_rigth.FieldByName('fn_doc_type').AsString='004' then
//          begin
//            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXTRA_CALL, DefaultGEN.GEN_DOC_FN_EXTRA]));
//          end;
//          {else
//          begin
//            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXPENSES_CALL, DefaultGEN.GEN_DOC_FN_EXPENSES]));
//          end;
//          }
//          ss := trim(VarToStr(V[0]));
//
//
//          md_rigth.Edit;
//          md_rigth.FieldByName('fn_doc_no').AsString := ss;
//          md_rigth.post;
//          {year  := strtoint(copy(ss, 1, 4));
//          count := strtoint(trim(copy(ss, 5, length(ss))));
//          ss := inttostr(year)+Generate(count, 6);}
//
//          SetDocNo.Add(ss);
//          SetDocType.Add(md_rigth.FieldByName('fn_doc_type').AsString);
//          TS.Clear;
//          TS.DelimitedText := S;
//
//          STRS.Add('insert into fnt_recept_head('+
//          'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, '+
//          'OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, '+// PB_DEP_CD, '+
//          //'FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, FN_VAT, FN_VAT_EXTENT)values('+
//          'FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, FN_VAT, FN_VAT_EXTENT)values('+
//          //'FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
//          QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+ QtdStr(md_rigth.FieldByName('fn_doc_type'))+QtdStr(FHN)+
//          QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_VT_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_VT_NO'))+
//          QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_ASGN_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_ASGN_NO'))+'''PAY'','+
//          QtdStr(md_rigth.fieldbyname('FN_PAY_CD'))+
//          QtdStr(md_rigth.fieldbyname('fn_ar_cd'))+
//          QtdStr(user.pb_user_cd)+
//          QtdStr(user.pb_user_cd)+
//          QtdStr(user.pb_user_cd)+
//          QtdStr(VAT)+
//          QtdStr(IVAT, ')'));
//          l_deposit_amt_count := 0;
//
//          for i:=0 to TS.count-2 do
//          begin
//            fn_cd := ss_spilt_order.ActiveSheet.GetCellObject(0, strtoint(TS[i])).Text;
//
//            if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).Text)<>'' then
//              fn_amt_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).CellValue
//            else
//              fn_amt_total := 0;
//
//            if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).Text)<>'' then
//              fn_disc_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).CellValue
//            else
//              fn_disc_total := 0;
//
//            S := 'insert into fnt_recept_detail('+
//            'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
//            'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
//            'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
//            QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+
//            QtdStr(md_rigth.FieldByName('fn_doc_type'))+ QtdStr(FN_CD)+
//            QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
//            QtdStr(user.pb_user_cd)+
//            QtdStr(user.pb_user_cd)+
//            QtdStr(user.pb_user_cd, ')');
//            STRS.Add(S);
//
//            paid := fn_amt_total;
//            disc := fn_disc_total;
//
//            cds_pay_balanced.Filter := 'fn_cd='''+fn_cd+'''';
//            cds_pay_balanced.Filtered := true;
//
//            {if md_rigth.FieldByName('fn_doc_type').AsString='001' then
//              if deposit_amt>0 then
//              begin
//                S := 'insert into fnt_pay_deposit(op_hn, fn_deposit_no, FN_DOC_TYPE, FN_DOC_NO, FN_DEPOSIT_AMT) values ('''+
//                     FHN+''','''+deposit_no+''', '''+md_rigth.FieldByName('fn_doc_type').AsString+''', '''+
//                     ss+''', '+QtdStr(deposit_amt, 12, 2, ')');
//
//                STRS.Add(S);
//                deposit_amt := deposit_amt-paid;
//              end;}
//            if md_rigth.FieldByName('fn_doc_type').AsString='001' then
//              if l_deposit_amt>0 then
//              //if ce_deposit.Value>0 then
//              begin
//                {S := 'insert into fnt_pay_deposit(op_hn, fn_deposit_no, FN_DOC_TYPE, FN_DOC_NO, FN_DEPOSIT_AMT) values ('''+
//                     FHN+''','''+deposit_no+''', '''+md_rigth.FieldByName('fn_doc_type').AsString+''', '''+
//                     ss+''', '+QtdStr(deposit_amt, 12, 2, ')');
//
//                STRS.Add(S);}
//
//                if l_deposit_amt-paid>=0 then
//                begin
//                  l_deposit_amt_count := l_deposit_amt_count+paid;
//                  l_deposit_amt := l_deposit_amt-paid;
//                end
//                else
//                begin
//                  l_deposit_amt_count := l_deposit_amt_count+l_deposit_amt;
//                  l_deposit_amt := 0;
//                end;
//
//                //  l_deposit_amt_count := l_deposit_amt_count+paid;
//
//                //end;
//              end;
//
//            while (not cds_pay_balanced.Eof) and ((paid+disc)>0)do
//            begin
//              if old_fin_cd_check = fn_cd then    //new
//                amt := fin_cd_check_bal           //new
//              else                                //new
//                amt := cds_pay_balanced.FieldByName('total_balanced').AsCurrency;     //ต้องเปลี่ยนยอดรวมตรงนี้ ตอนเกลี่ยเงินมี 2 ใบ
//
//              if (paid+disc)>=amt then
//              begin
//                ratio := amt/(paid+disc);
//                if ratio=1 then
//                begin
//                  total_amt := paid*ratio;
//                end
//                else
//                begin
//                  total_amt := Round(paid*ratio);
//                end;
//                disc_amt  := amt-total_amt;
//
//                S :=  'insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, '+
//                      'fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('+
//                      QtdStr(user.pb_cmp_cd)+
//                      QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
//                      QtdStr(fn_cd)+
//                      QtdStr(FHN)+
//                      QtdStr(total_amt, 12, 2)+
//                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_vt_date'))+
//                      QtdStr(cds_pay_balanced.FieldByName('op_vt_no'))+
//                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_asgn_date'))+
//                      QtdStr(cds_pay_balanced.FieldByName('op_asgn_no'))+
//                      QtdStr(ss)+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_cmp_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('df_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_wrk_type'))+
//                      QtdStr(cds_pay_balanced.FieldByName('df_amt').AsFloat)+
//                      QtdStr(md_rigth.FieldByName('fn_doc_type').AsString)+
//                      QtdStr(disc_amt, 12, 2, ')');
//                STRS.Add(S);
//                paid := paid-total_amt;
//                disc := disc-disc_amt;
//                fin_cd_check_bal := 0;
//                old_fin_cd_check := ''
//              end
//              else
//              begin
//                S :=  'insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, '+
//                      'fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('+
//                      QtdStr(user.pb_cmp_cd)+
//                      QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
//                      //QtdStr(1)+
//                      QtdStr(fn_cd)+
//                      QtdStr(FHN)+
//                      QtdStr(paid, 12, 2)+
//                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_vt_date'))+
//                      QtdStr(cds_pay_balanced.FieldByName('op_vt_no'))+
//                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_asgn_date'))+
//                      QtdStr(cds_pay_balanced.FieldByName('op_asgn_no'))+
//                      QtdStr(ss)+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_cmp_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('df_cd'))+
//                      QtdStr(cds_pay_balanced.FieldByName('dr_wrk_type'))+
//                      QtdStr(cds_pay_balanced.FieldByName('df_amt').AsFloat)+
//                      QtdStr(md_rigth.FieldByName('fn_doc_type').AsString)+
//                      QtdStr(disc, 12, 2, ')');
//                STRS.Add(S);
//                fin_cd_check_bal := amt-paid;
//                old_fin_cd_check := fn_cd;
//                paid := 0;
//                disc := 0;
//              end;
//
//              cds_pay_balanced.Next;
//            end;
//
//            cds_pay_balanced.Filtered := false;
//
//          end;
        end;
        if md_rigth.FieldByName('fn_doc_type').AsString='001' then
        begin
          if l_deposit_amt_count>0 then
          begin
            S := 'insert into fnt_pay_deposit(op_hn, fn_deposit_no, FN_DOC_TYPE, FN_DOC_NO, FN_DEPOSIT_AMT) values ('''+
                 FHN+''','''+deposit_no+''', '''+md_rigth.FieldByName('fn_doc_type').AsString+''', '''+
                 ss+''', '+QtdStr(l_deposit_amt_count, 12, 2, ')');

            STRS.Add(S);
          end;

          md_cash.First;
          while not md_cash.Eof do
          begin
            S := 'insert into FNT_PAYING('+
                 'PB_CMP_CD, FN_DOC_NO, FN_DOC_TYPE, fn_paid_cd, '+
                 'fn_bank_no, FN_PAYING, FN_PAY_NAME, FN_PAY_TYPE) values ('+
                 QtdStr(user.pb_cmp_cd)+
                 QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+
                 QtdStr(md_cash.FieldByName('fn_paid_cd'))+
                 QtdStr(md_cash.FieldByName('fn_bank_no'))+
                 QtdStr(md_cash.FieldByName('fn_paying'))+
                 QtdStr(md_cash.FieldByName('fn_pay_name'))+
                 QtdStr(md_cash.FieldByName('fn_type'), ')');
            STRS.Add(S);
            md_cash.Next;
          end;
        end;

        md_rigth.Next;
      end;

      //InsertDS.ProviderName := 'dsp_cmd';
      InsertDS.ProviderName := 'dsp_cmd_trans';
      //InsertDS.SaveToFile('c:\opd.tXt');
      //STRS.SaveToFile('c:\opd.tXt');
      //exec record

      // Comment
      VarClear(VInsert);
      VInsert := VarArrayCreate([0, STRS.Count-1], varVariant);
      //VarArrayRedim(VInsert, STRS.Count-1);
      for i := 0 to STRS.count-1 do
      begin
        VInsert[i] := STRS[i];
        //InsertDS.DataRequest(STRS[i]);
      end;
      InsertDS.DataRequest(VInsert);
      VarClear(VInsert);

      md_rigth.First;
      while not md_rigth.Eof do
      begin
        if (md_rigth.FieldByName('fn_doc_no').AsString<>'') then
        begin
          SQLProcedure(VarArrayOf(['P_FIN_OPD_SIMB', user.pb_cmp_cd, md_rigth.FieldByName('fn_doc_no').AsString,
                md_rigth.FieldByName('fn_doc_type').AsString]));
        end;
        md_rigth.Next;
      end;
      {for i := 0 to STRS.count-1 do
      begin
        InsertDS.DataRequest(STRS[i]);
      end;}

      //exec record

      S := '';
      if cb_preview.Checked then
        PRT.DeviceType := PChar('Screen')
      else
        PRT.DeviceType := PChar('Printer');

      if cb_noprint.Checked then
      begin
        for i:=0 to SetDocNo.Count-1 do
        begin
          if SetDocType[i]='001' then //ใบเสร็จรับเงิน
          begin
            if DefaultPRT.PRT_SHOP='Y' then
            begin
              if FileExists(path+F_REPORT_PATH+'FINOPD-001-Shop.rtm') then
              begin
                PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-001-Shop.rtm');
                PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
              end
              else
              begin
                MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-001-Shop.rtm ไม่เจอ', mtError, [mbOK], 0);
                goto z;
              end;
            end
            else
            begin
              if FileExists(path+F_REPORT_PATH+'FINOPD-001.rtm') then
              begin
                PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-001.rtm');
                PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
              end
              else
              begin
                MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-001.rtm ไม่เจอ', mtError, [mbOK], 0);
                goto z;
              end;

//              if FileExists(path+F_REPORT_PATH+'FINOPD-001-A.rtm') then
//              begin
//                PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-001-A.rtm');
//                PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
//              end
//              else
//              begin
//                //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-001-A.rtm ไม่เจอ', mtError, [mbOK], 0);
//                //goto z;
//              end;

            end;
          end;

          if SetDocType[i]='002' then //ใบแจ้งค่าใช้จ่าย
          begin
//
//          try
//            sJson := '{"companyCode": "'+User.pb_cmp_cd+'","documentType": "'+SetDocType[i]+'","documentNumber": "'+SetDocNo[i]+'","user":"'+User.pb_user_pwd+'"}';
//
////            sJson := '{ "compCode":"'+User.pb_cmp_cd+'", "userCode":"'+User.pb_user_cd+'", "userPass":"'+User.pb_user_pwd+'" }';
//
//            rta := dm_master.SENT_HISTOBC_API(DefaultVAR.SENT_HISTOBC_API_URL, sJson);
//
//            sJson := Copy(rta, 1, 15);
//
//            if (sJson='{"resultCode":0') then
//            begin
//               sJson := '';
//            end;
//
//          except
//
//          end;

            if FileExists(path+F_REPORT_PATH+'FINOPD-002.rtm') then
            begin
              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-002.rtm');
              //PRT.PRT := PChar('FIN01_PRT');
              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_INVT);
            end
            else
            begin
              MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-002.rtm ไม่เจอ', mtError, [mbOK], 0);
              goto z;
              //exit;
            end;

//            if FileExists(path+F_REPORT_PATH+'FINOPD-002-A.rtm') then
//            begin
//              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-002-A.rtm');
//              //PRT.PRT := PChar('FIN01_PRT');
//              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_INVT);
//            end
//            else
//            begin
//              //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-002-A.rtm ไม่เจอ', mtError, [mbOK], 0);
//              //goto z;
//              //exit;
//            end;

          end;

          if SetDocType[i]='003' then //ใบแจ้งค่าใช้จ่าย
          begin
            if FileExists(path+F_REPORT_PATH+'FINOPD-003.rtm') then
            begin
              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-003.rtm');
              //PRT.PRT := PChar('FIN01_PRT');
              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
            end
            else
            begin
              MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-003.rtm ไม่เจอ', mtError, [mbOK], 0);
              goto z;
            end;

//            if FileExists(path+F_REPORT_PATH+'FINOPD-003-A.rtm') then
//            begin
//              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-003-A.rtm');
//              //PRT.PRT := PChar('FIN01_PRT');
//              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
//            end
//            else
//            begin
//              //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-003-A.rtm ไม่เจอ', mtError, [mbOK], 0);
//              //goto z;
//            end;
            //exit;
          end;

          S := ' (a.fn_doc_no='''+SetDocNo[i]+''' and a.fn_doc_type='''+SetDocType[i]+''')    ';

          {ss := 'select sum(a.fn_paid_amt) as fn_paid_amt, '+
                '(case when b.fn_vat_extent=''N'' then a.fn_paid_amt when b.fn_vat_extent=''I'' then a.fn_paid_amt '+
                'when b.fn_vat_extent=''E'' then (a.fn_paid_amt+(a.fn_paid_amt*b.fn_vat/100)) end) as fn_paid_vat_amt '+
                'from fnt_recept_detail a left join fnt_recept_head b on(b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type and b.pb_cmp_cd=a.pb_cmp_cd) '+
                //'where b.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+
                //cds_head.FieldByname('fn_doc_no').AsString+''' and b.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' '+
                'where b.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+S+
                ' group by b.fn_vat_extent, a.fn_paid_amt, b.fn_vat ';                            }
          ss := 'select sum(a.fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+
                FormatFloat('0.00', VAT/100)+')) as fn_paid_vat_amt from fnt_recept_detail a where a.pb_cmp_cd='''+
                user.pb_cmp_cd+''' and '+ACQtdStr(S, 3);
          cds_sum.Data := cds_sum.DataRequest(ss);

          if cb_select.Checked then
          begin
            SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
            SS_VAT := BathStrThai(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
          end
          else
          begin
            SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
            SS_VAT := BathStrEng(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
          end;
          cds_sum.Close;

          if cb_select.Checked then
          begin
            {ss := 'select sum(a.fn_paid_amt) as fn_paid_amt from fnt_recept_detail a where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3);
            cds_sum.Data := cds_sum.DataRequest(ss);
            SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
            cds_sum.Close;}
            S := ' "select char(a.fn_doc_date, local) as fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_type, we.fn_doc_des, '+
            '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, char(c.op_vt_date, local) as op_vt_date, c.op_vt_time, '+
            '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1||'' ''||''(''||h.code||'')'') as ar, h.billaddress, '+
            'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
            SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, '+
            '(v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, char(date(a.pb_now), local)||'' ''||char(time(a.pb_now), local) as pb_now, z.pb_dep_des, '''+
            user.pb_user_des+''' as user_name, '''+SS_VAT+''' as CurStr_vat, a.fn_vat, a.fn_vat_extent, b.op_id_no, h.taxno '+
            'from fnt_recept_head a '+
            'left join opm_pt b on(b.op_hn=a.op_hn) '+
            'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
            'left join fnm_document_type we on(we.fn_doc_type=a.fn_doc_type) '+
            'left join opt_visit c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
            'left join opt_assign d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
            'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
            'left join bcar h on(h.code=a.ar_cd) '+
            'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
            'left join emm_employee g on(g.em_cmp_cd=d.pb_cmp_cd and g.em_cd=d.dr_cd) '+
            'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
            'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
            'left join emm_employee em on(em.em_cmp_cd=u.pb_cmp_cd and em.em_cd=c.pb_user_create) '+
            'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.ip_an='''' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3)+' order by a.fn_doc_no "';

            if DefaultPRT.PRT_SHOP='Y' then
            begin
              S := S+';"select * from v_rpt_detail_shop where pb_cmp_cd=:pb_cmp_cd and fn_doc_no=:fn_doc_no and fn_doc_type=:fn_doc_type "';
            end else if cb_simb.Checked then
            begin
              S := S +
                ';"select a.fn_doc_no, b.pb_des as fn_cd_des, '''' as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
                'from FNT_RECEPT_DETAIL_SIMB a '
                + 'left join PBM_SIMB b on (b.pb_cd=a.pb_cd) where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type AND a.FN_STATUS ='''' order by b.orderby"';
            end
            else
            begin
              S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, '+
                   //' (a.fn_paid_amt+a.fn_servchr_amt-a.fn_disc_amt) as fn_total '+
                   ' (a.fn_paid_amt) as fn_total '+
                   'from fnt_recept_detail a '+
                   'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
                   'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type and a.fn_doc_date=:fn_doc_date  order by double(b.fn_cd) "';
            end;
            MISC.App := Application;
            MISC.RemoteServer := cds_update.RemoteServer;
            MISC.User := user;
            PRT.command_str1 := PChar(S);
            PRT.Company := Pchar('กล้วยน้ำไทย');
            PRT.Address := PChar('');
          end
          else
          begin
            {ss := 'select sum(a.fn_paid_amt) as fn_paid_amt from fnt_recept_detail a where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3);
            cds_sum.Data := cds_sum.DataRequest(ss);
            SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
            cds_sum.Close;}

            S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_type, we.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
            '(f.em_pfx_des_eng||'' ''||f.em_name_eng||'' ''||f.em_sname_eng) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1||'' ''||''(''||h.code||'')'') as ar, h.billaddress, '+
            'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
            SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, a.pb_now, z.pb_dep_des,'''+
            user.pb_user_des+''' as user_name, '''+SS_VAT+''' as CurStr_vat, a.fn_vat, a.fn_vat_extent, b.op_id_no, h.taxno '+
            'from fnt_recept_head a '+
            'left join opm_pt b on(b.op_hn=a.op_hn) '+
            'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
            'left join fnm_document_type we on(we.fn_doc_type=a.fn_doc_type) '+
            'left join opt_visit c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
            'left join opt_assign d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
            'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
            'left join bcar h on(h.code=a.ar_cd) '+
            'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
            'left join emm_employee g on(g.em_cmp_cd=d.pb_cmp_cd and g.em_cd=d.dr_cd) '+
            'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
            //'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
            'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
            'left join emm_employee em on(em.em_cmp_cd=u.em_cmp_cd and em.em_cd=c.pb_user_create) '+
            'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3)+' order by a.fn_doc_no "';

            if DefaultPRT.PRT_SHOP='Y' then
            begin
              S := S+';"select * from v_rpt_detail_shop where pb_cmp_cd=:pb_cmp_cd and fn_doc_no=:fn_doc_no and fn_doc_type=:fn_doc_type "';
            end else if cb_simb.Checked then
            begin
              S := S +
                ';"select a.fn_doc_no, b.pb_des as fn_cd_des, '''' as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
                'from FNT_RECEPT_DETAIL_SIMB a '
                + 'left join PBM_SIMB b on (b.pb_cd=a.pb_cd) where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type AND a.FN_STATUS ='''' order by b.orderby"';
            end
            else
            begin
              S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, '+
                   //' (a.fn_paid_amt+a.fn_servchr_amt-a.fn_disc_amt) as fn_total '+
                   ' (a.fn_paid_amt) as fn_total '+
                   'from fnt_recept_detail a '+
                   'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
                   'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type order by double(b.fn_cd) "';
            end;
            MISC.App := Application;
            MISC.RemoteServer := cds_update.RemoteServer;
            MISC.User := user;
            PRT.command_str1 := PChar(S);
            PRT.Company := Pchar('กล้วยน้ำไทย');
            PRT.Address := PChar('');
          end;
          //frmMessageWaiting.Close;
          dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
          file1 := PRT.AFile;
          file1 := Copy(file1, 0, length(file1)-4);
          PRT.AFile := PWideChar(file1 + '-A.rtm');
          if FileExists(PRT.AFile) then
          begin
            dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
          end;
  Z:


        end;
      end;
      //frmMessageWaiting.Close;
    finally
      if fgroup then
      begin
        cds_deposit.CommandText := 'select check_balanced from check_opd_bal_group1 where pb_cmp_cd='+
          QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
          QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
          QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
        cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);
        if not cds_deposit.IsEmpty then
          if (cds_deposit.FieldByName('check_balanced').AsCurrency=0) or
             (cds_deposit.FieldByName('check_balanced').AsCurrency=1) then
          begin
            if MessageDlg('คนไข้ HN '+Fcds_search.FieldByName('op_hn').AsString+' จ่ายเงินหมดแล้วคนต้องการจะปิดคนไข้หรือไม่', mtWarning, [mbOK, mbCancel], 0)=id_ok then
            begin
              cds_update.CommandText := 'update opt_assign set op_asgn_fn_sts=''LOCKED'' where pb_cmp_cd='+
                QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
              cds_update.Execute;

              cds_update.CommandText := 'update opt_visit set op_vt_fn_sts=''LOCKED'' where pb_cmp_cd='+
                QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
              cds_update.Execute;
            end;
          end;
      end
      else
      begin
        //try
          assignx := strtoint(FN_Assign.asgns_no[0]);
          assigndatex := FN_Assign.asgns_date_sql[0];

          {cds_deposit.CommandText := 'select check_balanced from check_opd_bal_ungroup where pb_cmp_cd='+
            QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
            QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
            QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), ' and op_asgn_no=')+
            QtdStr(Fcds_search.FieldByName('op_asgn_no'), ' and op_asgn_date=')+
            QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_asgn_date'), '');}

          cds_deposit.CommandText := 'select check_balanced from check_opd_bal_ungroup1 where pb_cmp_cd='+
            QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
            QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
            QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), ' and op_asgn_no=')+
            QtdStr(assignx, ' and op_asgn_date=''')+assigndatex+'''';
          cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);
          if not cds_deposit.IsEmpty then
            if (cds_deposit.FieldByName('check_balanced').AsCurrency=0) or
               (cds_deposit.FieldByName('check_balanced').AsCurrency=1) then
            begin
              if MessageDlg('คนไข้ HN '+Fcds_search.FieldByName('op_hn').AsString+' PN: '+inttostr(assignx)+' จ่ายเงินหมดแล้วคนต้องการจะปิดคนไข้หรือไม่', mtWarning, [mbOK, mbCancel], 0)=id_ok then
              begin
                cds_update.CommandText := 'update opt_assign set op_asgn_fn_sts=''LOCKED'' where pb_cmp_cd='+
                  QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                  QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                  QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), ' and op_asgn_no=')+
                  QtdStr(assignx, ' and op_asgn_date=')+
                  QtdBDMY_WO_TIME(StrToDate(FN_Assign.asgns_date[0]), '');
                cds_update.Execute;

                {cds_deposit.CommandText := 'select check_balanced from check_opd_bal_group1 where pb_cmp_cd='+
                  QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                  QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                  QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
                cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);


                cds_update.CommandText := 'update opt_visit set op_vt_fn_sts=''LOCKED'' where pb_cmp_cd='+
                    QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                    QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                    QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
                cds_update.Execute;}


                {cds_update.CommandText := 'select distinct op_asgn_fn_sts from opt_assign where pb_cmp_cd='+
                  QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                  QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                  QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
                cds_update.Open;
                if cds_update.RecordCount=1 then
                begin
                  cds_update.Close;
                  cds_update.CommandText := 'update opt_visit set op_vt_fn_sts=''LOCKED'' where pb_cmp_cd='+
                    QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                    QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                    QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
                  cds_update.Execute;
                end;}
                cds_update.Close;
              end;
            end;
          //finally
          //end;
      end;

      {MISC.App := Application;
      MISC.RemoteServer := cds_update.RemoteServer;
      MISC.User := user;
      PRT.command_str1 := PChar(S);
      PRT.Company := Pchar('กล้วยน้ำไทย');
      PRT.Address := PChar('');
      PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD.rtm');
      PRT.PRT := PChar('FIN01_PRT');
      PRT.DeviceType := PChar('srceen');
      dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);}
    //finally
      STRS.Free;
      SetDocType.Free;
      SetDocNo.Free;
      InsertDS.free;
      TS.Free;
    end;
  finally
    md_rigth.EnableControls;
    ss_spilt_order.Visible := true;
    ModalResult := ID_OK;
  end;
end;


function TFinOrderRigthFrm.AuthX: TAuthA;
var
  Json: string;
  sResponse: string;
  JsonToSend: TStringStream;
  visitDate: TDate;
  visitDateStr: string;
  visitNo: string;
  response: TStringList;
  inx: integer;
  ctx: TSuperRttiContext;
  Obj: ISuperObject;
begin
  Json := '{"compCode": "'+User.pb_cmp_cd+'", "userCode": "'+user.pb_user_cd+'", "userPass":"'+user.pb_user_pwd+'"}';
  response := TStringList.Create();
  try
    clHttpRequest1.BuildJSONRequest(json);
    clHttpRequest1.Header.ContentType := 'application/json';
    clHttpRequest1.Header.CharSet :=  'utf-8';
    try
      clHttp1.Post('https://his-api.kluaynamthai.co.th/api/v1/Token', clHttpRequest1, response);
       response[0];

       ctx := TSuperRttiContext.Create;
        Obj := SO(response[0]);
        result := ctx.AsType<TAuthA>(Obj);
      inx := response.IndexOf('AccessToken');
    except
      on E: Exception do
        ShowMessage('Error on request: '#13#10 + e.Message);
    end;
  finally
    response.Free;
    //JsonToSend.Free;
  end;
end;

procedure TFinOrderRigthFrm.Send(pb_cmp_cd: string; visitDate: TDate; visitNo: integer);
var
  Json: string;
  sResponse: string;
  JsonToSend: TStringStream;
  visitDateStr: string;
  response: TStringList;
  auth: TAuthA;
  ss: string;
begin

  auth := AuthX();
  //visitDate := cds_head.FieldByName('op_vt_date').AsDateTime;
  visitDateStr := FormatDateTime('yyyy-mm-dd', visitDate);
  //visitNo := cds_head.FieldByName('op_vt_no').AsString;
  Json := '{"PB_CMP_CD": "'+pb_cmp_cd+'", "op_vt_date": "'+visitDateStr+'", "op_vt_no":'+inttostr(visitNo)+'}';
  response := TStringList.Create();
  try
    clHttpRequest1.BuildJSONRequest(json);
    clHttpRequest1.Header.ContentType := 'application/json';
    clHttpRequest1.Header.CharSet :=  'utf-8';
    clHttpRequest1.Header.Authorization := 'Bearer '+ auth.ResultData[0].AccessToken;
    try
      clHttp1.Post('https://ktb.kluaynamthai.co.th/api/v1/payment', clHttpRequest1, response);
      ss := response[0]
    except
      on E: Exception do
        ShowMessage('Error on request: '#13#10 + e.Message);
    end;
  finally
    response.Free;
  end;

end;


function TFinOrderRigthFrm.Save2ServerSplit_out: boolean;
var
  delta: TClientDataSet;
  InsertDS: TClientDataSet;
  S, yy, SS, fn_cd, D, asgn, assign, ss_vat: string;
  year, count, i, vCol, thick: integer;
  DateNow: TDateTime;
  TS, STRS, assign1, fn_cd1, fx, fx1: TStringList;
  paid, disc, ratio, amt, disc_amt, total_amt, fn_amt_total, fn_disc_total, fn_servchr_total, fn_total, c_test, fn_arr, check_balanced, fn_disc : Currency;
  SetDocNo, SetDocType: TStringList;
  F: boolean;
  MISC: TMISC;
  PRT: TPRT;
  B, loopup: boolean;
  asign_loop, j: integer;
  fn_ret: double;
  xamt_total, xdisc_total, xcd: TStringList;
  l_deposit_amt, l_deposit_amt_count: Double;
  V: OleVariant;
  VAT: double;
  IVAT: string;
  assignx: integer;
  assigndatex: string;
  VInsert: OleVariant;
  fin_cd_check_bal: Double;
  old_fin_cd_check: string;
  sJson: string;
  rta, file1: string;
label
  z;
begin
  md_rigth.DisableControls;
  VAT := 0;
  if cb_vat.Visible then
  begin
    case cb_vat.ItemIndex of
      0: begin
           VAT := 0;
           IVAT := 'N';
         end;
      1: begin
           VAT := INCLUDE_VAT;
           IVAT := 'I';
         end;
      2: begin
           VAT := INCLUDE_VAT;
           IVAT := 'E';
         end;
    end;
  end;

  ss_spilt_order.Visible := false;
  try
    thick := GetTickCount;
    InsertDS := TClientDataSet.Create(application);
    //DateNow := GetDateTimeFromServer(TSocketConnection(Fcds_search.RemoteServer));
    DateNow := dm_master.GetDateTime;
    TS := TStringList.Create;
    TS.Delimiter := ';';
    SetDocNo := TStringList.Create;
    SetDocType := TStringList.Create;
    STRS := TStringList.Create;
    md_rigth.First;
    l_deposit_amt := ce_deposit.Value;
    try
      cds_pay_balanced.Filtered := false;
      while not md_rigth.Eof do
      begin
        vCol := FNMOP_StartCol+((md_rigth.RecNo-1)*FNMOP_IntervalCol);
        S := CheckAmount(vCol);
        if S<>'' then
        begin
          InsertDS.RemoteServer := Fcds_search.RemoteServer;
          InsertDS.ProviderName := 'dsp_genno';

          if md_rigth.FieldByName('fn_doc_type').AsString='001' then
          begin
            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_RECEIVE_CALL, DefaultGEN.GEN_DOC_FN_RECEIVE]));
          end
          else
          if md_rigth.FieldByName('fn_doc_type').AsString='002' then
          begin
            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_INVT_CALL, DefaultGEN.GEN_DOC_FN_INVT]));
          end
          else
          if md_rigth.FieldByName('fn_doc_type').AsString='003' then
          begin
            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXPENSES_CALL, DefaultGEN.GEN_DOC_FN_EXPENSES]));
          end
          else
          if md_rigth.FieldByName('fn_doc_type').AsString='004' then
          begin
            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXTRA_CALL, DefaultGEN.GEN_DOC_FN_EXTRA]));
          end;
          {else
          begin
            V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXPENSES_CALL, DefaultGEN.GEN_DOC_FN_EXPENSES]));
          end;
          }
          ss := trim(VarToStr(V[0]));

          {year  := strtoint(copy(ss, 1, 4));
          count := strtoint(trim(copy(ss, 5, length(ss))));
          ss := inttostr(year)+Generate(count, 6);}

          SetDocNo.Add(ss);
          SetDocType.Add(md_rigth.FieldByName('fn_doc_type').AsString);
          TS.Clear;
          TS.DelimitedText := S;

          STRS.Add('insert into fnt_recept_head('+
          'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, '+
          'OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, '+// PB_DEP_CD, '+
          //'FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, FN_VAT, FN_VAT_EXTENT)values('+
          'FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, FN_VAT, FN_VAT_EXTENT)values('+
          //'FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
          QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+ QtdStr(md_rigth.FieldByName('fn_doc_type'))+QtdStr(FHN)+
          QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_VT_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_VT_NO'))+
          QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_ASGN_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_ASGN_NO'))+''''','+
          QtdStr(md_rigth.fieldbyname('FN_PAY_CD'))+
          QtdStr(md_rigth.fieldbyname('fn_ar_cd'))+
          QtdStr(user.pb_user_cd)+
          QtdStr(user.pb_user_cd)+
          QtdStr(user.pb_user_cd)+
          QtdStr(VAT)+
          QtdStr(IVAT, ')'));
          l_deposit_amt_count := 0;

          if (kntout.KTB='1') then
          begin
            if md_rigth.FieldByName('fn_doc_type').AsString='001' then
            begin
              Send(user.pb_cmp_cd, Fcds_pay.fieldbyname('OP_VT_DATE').AsDateTime, Fcds_pay.fieldbyname('OP_VT_NO').AsInteger);
            end;
          end;
          for i:=0 to TS.count-2 do
          begin
            fn_cd := ss_spilt_order.ActiveSheet.GetCellObject(0, strtoint(TS[i])).Text;

            if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).Text)<>'' then
              fn_amt_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol, strtoint(TS[i])).CellValue
            else
              fn_amt_total := 0;

            if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).Text)<>'' then
              fn_disc_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol+1, strtoint(TS[i])).CellValue
            else
              fn_disc_total := 0;

            S := 'insert into fnt_recept_detail('+
            'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
            'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
            'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
            QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+
            QtdStr(md_rigth.FieldByName('fn_doc_type'))+ QtdStr(FN_CD)+
            QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
            QtdStr(user.pb_user_cd)+
            QtdStr(user.pb_user_cd)+
            QtdStr(user.pb_user_cd, ')');
            STRS.Add(S);

            paid := fn_amt_total;
            disc := fn_disc_total;

            cds_pay_balanced.Filter := 'fn_cd='''+fn_cd+'''';
            cds_pay_balanced.Filtered := true;

            {if md_rigth.FieldByName('fn_doc_type').AsString='001' then
              if deposit_amt>0 then
              begin
                S := 'insert into fnt_pay_deposit(op_hn, fn_deposit_no, FN_DOC_TYPE, FN_DOC_NO, FN_DEPOSIT_AMT) values ('''+
                     FHN+''','''+deposit_no+''', '''+md_rigth.FieldByName('fn_doc_type').AsString+''', '''+
                     ss+''', '+QtdStr(deposit_amt, 12, 2, ')');

                STRS.Add(S);
                deposit_amt := deposit_amt-paid;
              end;}
            if md_rigth.FieldByName('fn_doc_type').AsString='001' then
              if l_deposit_amt>0 then
              //if ce_deposit.Value>0 then
              begin
                {S := 'insert into fnt_pay_deposit(op_hn, fn_deposit_no, FN_DOC_TYPE, FN_DOC_NO, FN_DEPOSIT_AMT) values ('''+
                     FHN+''','''+deposit_no+''', '''+md_rigth.FieldByName('fn_doc_type').AsString+''', '''+
                     ss+''', '+QtdStr(deposit_amt, 12, 2, ')');

                STRS.Add(S);}

                if l_deposit_amt-paid>=0 then
                begin
                  l_deposit_amt_count := l_deposit_amt_count+paid;
                  l_deposit_amt := l_deposit_amt-paid;
                end
                else
                begin
                  l_deposit_amt_count := l_deposit_amt_count+l_deposit_amt;
                  l_deposit_amt := 0;
                end;

                //  l_deposit_amt_count := l_deposit_amt_count+paid;

                //end;
              end;

            while (not cds_pay_balanced.Eof) and ((paid+disc)>0)do
            begin
              if old_fin_cd_check = fn_cd then    //new
                amt := fin_cd_check_bal           //new
              else                                //new
                amt := cds_pay_balanced.FieldByName('total_balanced').AsCurrency;     //ต้องเปลี่ยนยอดรวมตรงนี้ ตอนเกลี่ยเงินมี 2 ใบ

              if (paid+disc)>=amt then
              begin
                ratio := amt/(paid+disc);
                if ratio=1 then
                begin
                  total_amt := paid*ratio;
                end
                else
                begin
                  total_amt := Round(paid*ratio);
                end;
                disc_amt  := amt-total_amt;

                S :=  'insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, '+
                      'fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('+
                      QtdStr(user.pb_cmp_cd)+
                      QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
                      QtdStr(fn_cd)+
                      QtdStr(FHN)+
                      QtdStr(total_amt, 12, 2)+
                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_vt_date'))+
                      QtdStr(cds_pay_balanced.FieldByName('op_vt_no'))+
                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_asgn_date'))+
                      QtdStr(cds_pay_balanced.FieldByName('op_asgn_no'))+
                      QtdStr(ss)+
                      QtdStr(cds_pay_balanced.FieldByName('dr_cmp_cd'))+
                      QtdStr(cds_pay_balanced.FieldByName('dr_cd'))+
                      QtdStr(cds_pay_balanced.FieldByName('df_cd'))+
                      QtdStr(cds_pay_balanced.FieldByName('dr_wrk_type'))+
                      QtdStr(cds_pay_balanced.FieldByName('df_amt').AsFloat)+
                      QtdStr(md_rigth.FieldByName('fn_doc_type').AsString)+
                      QtdStr(disc_amt, 12, 2, ')');
                STRS.Add(S);
                paid := paid-total_amt;
                disc := disc-disc_amt;
                fin_cd_check_bal := 0;
                old_fin_cd_check := ''
              end
              else
              begin
                S :=  'insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, '+
                      'fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('+
                      QtdStr(user.pb_cmp_cd)+
                      QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
                      //QtdStr(1)+
                      QtdStr(fn_cd)+
                      QtdStr(FHN)+
                      QtdStr(paid, 12, 2)+
                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_vt_date'))+
                      QtdStr(cds_pay_balanced.FieldByName('op_vt_no'))+
                      QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_asgn_date'))+
                      QtdStr(cds_pay_balanced.FieldByName('op_asgn_no'))+
                      QtdStr(ss)+
                      QtdStr(cds_pay_balanced.FieldByName('dr_cmp_cd'))+
                      QtdStr(cds_pay_balanced.FieldByName('dr_cd'))+
                      QtdStr(cds_pay_balanced.FieldByName('df_cd'))+
                      QtdStr(cds_pay_balanced.FieldByName('dr_wrk_type'))+
                      QtdStr(cds_pay_balanced.FieldByName('df_amt').AsFloat)+
                      QtdStr(md_rigth.FieldByName('fn_doc_type').AsString)+
                      QtdStr(disc, 12, 2, ')');
                STRS.Add(S);
                fin_cd_check_bal := amt-paid;
                old_fin_cd_check := fn_cd;
                paid := 0;
                disc := 0;
              end;

              cds_pay_balanced.Next;
            end;

            cds_pay_balanced.Filtered := false;

          end;
        end;
        if md_rigth.FieldByName('fn_doc_type').AsString='001' then
        begin
          if l_deposit_amt_count>0 then
          begin
            S := 'insert into fnt_pay_deposit(op_hn, fn_deposit_no, FN_DOC_TYPE, FN_DOC_NO, FN_DEPOSIT_AMT) values ('''+
                 FHN+''','''+deposit_no+''', '''+md_rigth.FieldByName('fn_doc_type').AsString+''', '''+
                 ss+''', '+QtdStr(l_deposit_amt_count, 12, 2, ')');

            STRS.Add(S);
          end;

          md_cash.First;
          while not md_cash.Eof do
          begin
            S := 'insert into FNT_PAYING('+
                 'PB_CMP_CD, FN_DOC_NO, FN_DOC_TYPE, fn_paid_cd, '+
                 'fn_bank_no, FN_PAYING, FN_PAY_NAME, FN_PAY_TYPE) values ('+
                 QtdStr(user.pb_cmp_cd)+
                 QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+
                 QtdStr(md_cash.FieldByName('fn_paid_cd'))+
                 QtdStr(md_cash.FieldByName('fn_bank_no'))+
                 QtdStr(md_cash.FieldByName('fn_paying'))+
                 QtdStr(md_cash.FieldByName('fn_pay_name'))+
                 QtdStr(md_cash.FieldByName('fn_type'), ')');
            STRS.Add(S);
            md_cash.Next;
          end;
        end;

        md_rigth.Next;
      end;

      //InsertDS.ProviderName := 'dsp_cmd';
      InsertDS.ProviderName := 'dsp_cmd_trans';
      //InsertDS.SaveToFile('c:\opd.tXt');
      //STRS.SaveToFile('c:\opd.tXt');
      //exec record

      // Comment
      VarClear(VInsert);
      VInsert := VarArrayCreate([0, STRS.Count-1], varVariant);
      //VarArrayRedim(VInsert, STRS.Count-1);
      for i := 0 to STRS.count-1 do
      begin
        VInsert[i] := STRS[i];
        //InsertDS.DataRequest(STRS[i]);
      end;
      InsertDS.DataRequest(VInsert);
      VarClear(VInsert);


      {for i := 0 to STRS.count-1 do
      begin
        InsertDS.DataRequest(STRS[i]);
      end;}

      //exec record

      S := '';
      if cb_preview.Checked then
        PRT.DeviceType := PChar('Screen')
      else
        PRT.DeviceType := PChar('Printer');

      if cb_noprint.Checked then
      begin
        for i:=0 to SetDocNo.Count-1 do
        begin
          if SetDocType[i]='001' then //ใบเสร็จรับเงิน
          begin
            if DefaultPRT.PRT_SHOP='Y' then
            begin
              if FileExists(path+F_REPORT_PATH+'FINOPD-001-Shop.rtm') then
              begin
                PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-001-Shop.rtm');
                PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
              end
              else
              begin
                MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-001-Shop.rtm ไม่เจอ', mtError, [mbOK], 0);
                goto z;
              end;
            end
            else
            begin
              if FileExists(path+F_REPORT_PATH+'FINOPD-001.rtm') then
              begin
                PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-001.rtm');
                PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
              end
              else
              begin
                MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-001.rtm ไม่เจอ', mtError, [mbOK], 0);
                goto z;
              end;

//              if FileExists(path+F_REPORT_PATH+'FINOPD-001-A.rtm') then
//              begin
//                PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-001-A.rtm');
//                PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_RECEIVE);
//              end
//              else
//              begin
//                //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-001-A.rtm ไม่เจอ', mtError, [mbOK], 0);
//                //goto z;
//              end;

            end;
          end;

          if SetDocType[i]='002' then //ใบแจ้งค่าใช้จ่าย
          begin
//
//          try
//            sJson := '{"companyCode": "'+User.pb_cmp_cd+'","documentType": "'+SetDocType[i]+'","documentNumber": "'+SetDocNo[i]+'","user":"'+User.pb_user_pwd+'"}';
//
////            sJson := '{ "compCode":"'+User.pb_cmp_cd+'", "userCode":"'+User.pb_user_cd+'", "userPass":"'+User.pb_user_pwd+'" }';
//
//            rta := dm_master.SENT_HISTOBC_API(DefaultVAR.SENT_HISTOBC_API_URL, sJson);
//
//            sJson := Copy(rta, 1, 15);
//
//            if (sJson='{"resultCode":0') then
//            begin
//               sJson := '';
//            end;
//
//          except
//
//          end;

            if FileExists(path+F_REPORT_PATH+'FINOPD-002.rtm') then
            begin
              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-002.rtm');
              //PRT.PRT := PChar('FIN01_PRT');
              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_INVT);
            end
            else
            begin
              MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-002.rtm ไม่เจอ', mtError, [mbOK], 0);
              goto z;
              //exit;
            end;

//            if FileExists(path+F_REPORT_PATH+'FINOPD-002-A.rtm') then
//            begin
//              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-002-A.rtm');
//              //PRT.PRT := PChar('FIN01_PRT');
//              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_INVT);
//            end
//            else
//            begin
//              //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-002-A.rtm ไม่เจอ', mtError, [mbOK], 0);
//              //goto z;
//              //exit;
//            end;

          end;

          if SetDocType[i]='003' then //ใบแจ้งค่าใช้จ่าย
          begin
            if FileExists(path+F_REPORT_PATH+'FINOPD-003.rtm') then
            begin
              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-003.rtm');
              //PRT.PRT := PChar('FIN01_PRT');
              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
            end
            else
            begin
              MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-003.rtm ไม่เจอ', mtError, [mbOK], 0);
              goto z;
            end;

//            if FileExists(path+F_REPORT_PATH+'FINOPD-003-A.rtm') then
//            begin
//              PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD-003-A.rtm');
//              //PRT.PRT := PChar('FIN01_PRT');
//              PRT.PRT := PChar(DefaultPRT.PRT_OPD_FN_EXPENSES);
//            end
//            else
//            begin
//              //MessageDlg('หา Report '+path+F_REPORT_PATH+'FINOPD-003-A.rtm ไม่เจอ', mtError, [mbOK], 0);
//              //goto z;
//            end;
            //exit;
          end;

          S := ' (a.fn_doc_no='''+SetDocNo[i]+''' and a.fn_doc_type='''+SetDocType[i]+''')    ';

          {ss := 'select sum(a.fn_paid_amt) as fn_paid_amt, '+
                '(case when b.fn_vat_extent=''N'' then a.fn_paid_amt when b.fn_vat_extent=''I'' then a.fn_paid_amt '+
                'when b.fn_vat_extent=''E'' then (a.fn_paid_amt+(a.fn_paid_amt*b.fn_vat/100)) end) as fn_paid_vat_amt '+
                'from fnt_recept_detail a left join fnt_recept_head b on(b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type and b.pb_cmp_cd=a.pb_cmp_cd) '+
                //'where b.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+
                //cds_head.FieldByname('fn_doc_no').AsString+''' and b.fn_doc_type='''+cds_head.FieldByname('fn_doc_type').AsString+''' '+
                'where b.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+S+
                ' group by b.fn_vat_extent, a.fn_paid_amt, b.fn_vat ';                            }
          ss := 'select sum(a.fn_paid_amt) as fn_paid_amt, (sum(fn_paid_amt)+(sum(fn_paid_amt)*'+
                FormatFloat('0.00', VAT/100)+')) as fn_paid_vat_amt from fnt_recept_detail a where a.pb_cmp_cd='''+
                user.pb_cmp_cd+''' and '+ACQtdStr(S, 3);
          cds_sum.Data := cds_sum.DataRequest(ss);

          if cb_select.Checked then
          begin
            SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
            SS_VAT := BathStrThai(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
          end
          else
          begin
            SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
            SS_VAT := BathStrEng(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
          end;
          cds_sum.Close;

          if cb_select.Checked then
          begin
            {ss := 'select sum(a.fn_paid_amt) as fn_paid_amt from fnt_recept_detail a where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3);
            cds_sum.Data := cds_sum.DataRequest(ss);
            SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
            cds_sum.Close;}
            S := ' "select char(a.fn_doc_date, local) as fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_type, we.fn_doc_des, '+
            '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, char(c.op_vt_date, local) as op_vt_date, c.op_vt_time, '+
            '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1||'' ''||''(''||h.code||'')'') as ar, h.billaddress, '+
            'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
            SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, '+
            '(v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, char(date(a.pb_now), local)||'' ''||char(time(a.pb_now), local) as pb_now, z.pb_dep_des, '''+
            user.pb_user_des+''' as user_name, '''+SS_VAT+''' as CurStr_vat, a.fn_vat, a.fn_vat_extent, b.op_id_no, h.taxno '+
            'from fnt_recept_head a '+
            'left join opm_pt b on(b.op_hn=a.op_hn) '+
            'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
            'left join fnm_document_type we on(we.fn_doc_type=a.fn_doc_type) '+
            'left join opt_visit c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
            'left join opt_assign d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
            'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
            'left join bcar h on(h.code=a.ar_cd) '+
            'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
            'left join emm_employee g on(g.em_cmp_cd=d.pb_cmp_cd and g.em_cd=d.dr_cd) '+
            'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
            'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
            'left join emm_employee em on(em.em_cmp_cd=u.pb_cmp_cd and em.em_cd=c.pb_user_create) '+
            'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.ip_an='''' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3)+' order by a.fn_doc_no "';

            if DefaultPRT.PRT_SHOP='Y' then
            begin
              S := S+';"select * from v_rpt_detail_shop where pb_cmp_cd=:pb_cmp_cd and fn_doc_no=:fn_doc_no and fn_doc_type=:fn_doc_type "';
            end
            else
            begin
              S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, '+
                   //' (a.fn_paid_amt+a.fn_servchr_amt-a.fn_disc_amt) as fn_total '+
                   ' (a.fn_paid_amt) as fn_total '+
                   'from fnt_recept_detail a '+
                   'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
                   'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type and a.fn_doc_date=:fn_doc_date  order by double(b.fn_cd) "';
            end;
            MISC.App := Application;
            MISC.RemoteServer := cds_update.RemoteServer;
            MISC.User := user;
            PRT.command_str1 := PChar(S);
            PRT.Company := Pchar('กล้วยน้ำไทย');
            PRT.Address := PChar('');
          end
          else
          begin
            {ss := 'select sum(a.fn_paid_amt) as fn_paid_amt from fnt_recept_detail a where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3);
            cds_sum.Data := cds_sum.DataRequest(ss);
            SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
            cds_sum.Close;}

            S := ' "select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.fn_doc_no, a.fn_doc_type, we.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
            '(f.em_pfx_des_eng||'' ''||f.em_name_eng||'' ''||f.em_sname_eng) as now_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1||'' ''||''(''||h.code||'')'') as ar, h.billaddress, '+
            'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+
            SS+''' as CurStr, (g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as DR_DES, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.fn_pay_sts, a.pb_now, z.pb_dep_des,'''+
            user.pb_user_des+''' as user_name, '''+SS_VAT+''' as CurStr_vat, a.fn_vat, a.fn_vat_extent, b.op_id_no, h.taxno '+
            'from fnt_recept_head a '+
            'left join opm_pt b on(b.op_hn=a.op_hn) '+
            'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '+
            'left join fnm_document_type we on(we.fn_doc_type=a.fn_doc_type) '+
            'left join opt_visit c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
            'left join opt_assign d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
            'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
            'left join bcar h on(h.code=a.ar_cd) '+
            'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
            'left join emm_employee g on(g.em_cmp_cd=d.pb_cmp_cd and g.em_cd=d.dr_cd) '+
            'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '+
            //'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '+
            'left join emm_employee v on(v.em_cmp_cd=u.em_cmp_cd and v.em_cd=u.em_cd) '+
            'left join emm_employee em on(em.em_cmp_cd=u.em_cmp_cd and em.em_cd=c.pb_user_create) '+
            'left join pbm_depart z on(z.pb_dep_cd=d.pb_dep_cd and z.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+ACQtdStr(S, 3)+' order by a.fn_doc_no "';

            if DefaultPRT.PRT_SHOP='Y' then
            begin
              S := S+';"select * from v_rpt_detail_shop where pb_cmp_cd=:pb_cmp_cd and fn_doc_no=:fn_doc_no and fn_doc_type=:fn_doc_type "';
            end
            else
            begin
              S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, '+
                   //' (a.fn_paid_amt+a.fn_servchr_amt-a.fn_disc_amt) as fn_total '+
                   ' (a.fn_paid_amt) as fn_total '+
                   'from fnt_recept_detail a '+
                   'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
                   'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type order by double(b.fn_cd) "';
            end;
            MISC.App := Application;
            MISC.RemoteServer := cds_update.RemoteServer;
            MISC.User := user;
            PRT.command_str1 := PChar(S);
            PRT.Company := Pchar('กล้วยน้ำไทย');
            PRT.Address := PChar('');
          end;
          //frmMessageWaiting.Close;
          dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
          file1 := PRT.AFile;
          file1 := Copy(file1, 0, length(file1)-4);
          PRT.AFile := PWideChar(file1 + '-A.rtm');
          if FileExists(PRT.AFile) then
          begin
            dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
          end;
  Z:


        end;
      end;
      //frmMessageWaiting.Close;
    finally
      if fgroup then
      begin
        cds_deposit.CommandText := 'select check_balanced from check_opd_bal_group1 where pb_cmp_cd='+
          QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
          QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
          QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
        cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);
        if not cds_deposit.IsEmpty then
          if (cds_deposit.FieldByName('check_balanced').AsCurrency=0) or
             (cds_deposit.FieldByName('check_balanced').AsCurrency=1) then
          begin
            if MessageDlg('คนไข้ HN '+Fcds_search.FieldByName('op_hn').AsString+' จ่ายเงินหมดแล้วคนต้องการจะปิดคนไข้หรือไม่', mtWarning, [mbOK, mbCancel], 0)=id_ok then
            begin
              cds_update.CommandText := 'update opt_assign set op_asgn_fn_sts=''LOCKED'' where pb_cmp_cd='+
                QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
              cds_update.Execute;

              cds_update.CommandText := 'update opt_visit set op_vt_fn_sts=''LOCKED'' where pb_cmp_cd='+
                QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
              cds_update.Execute;
            end;
          end;
      end
      else
      begin
        //try
          assignx := strtoint(FN_Assign.asgns_no[0]);
          assigndatex := FN_Assign.asgns_date_sql[0];

          {cds_deposit.CommandText := 'select check_balanced from check_opd_bal_ungroup where pb_cmp_cd='+
            QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
            QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
            QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), ' and op_asgn_no=')+
            QtdStr(Fcds_search.FieldByName('op_asgn_no'), ' and op_asgn_date=')+
            QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_asgn_date'), '');}

          cds_deposit.CommandText := 'select check_balanced from check_opd_bal_ungroup1 where pb_cmp_cd='+
            QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
            QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
            QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), ' and op_asgn_no=')+
            QtdStr(assignx, ' and op_asgn_date=''')+assigndatex+'''';
          cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);
          if not cds_deposit.IsEmpty then
            if (cds_deposit.FieldByName('check_balanced').AsCurrency=0) or
               (cds_deposit.FieldByName('check_balanced').AsCurrency=1) then
            begin
              if MessageDlg('คนไข้ HN '+Fcds_search.FieldByName('op_hn').AsString+' PN: '+inttostr(assignx)+' จ่ายเงินหมดแล้วคนต้องการจะปิดคนไข้หรือไม่', mtWarning, [mbOK, mbCancel], 0)=id_ok then
              begin
                cds_update.CommandText := 'update opt_assign set op_asgn_fn_sts=''LOCKED'' where pb_cmp_cd='+
                  QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                  QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                  QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), ' and op_asgn_no=')+
                  QtdStr(assignx, ' and op_asgn_date=')+
                  QtdBDMY_WO_TIME(StrToDate(FN_Assign.asgns_date[0]), '');
                cds_update.Execute;

                {cds_deposit.CommandText := 'select check_balanced from check_opd_bal_group1 where pb_cmp_cd='+
                  QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                  QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                  QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
                cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);


                cds_update.CommandText := 'update opt_visit set op_vt_fn_sts=''LOCKED'' where pb_cmp_cd='+
                    QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                    QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                    QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
                cds_update.Execute;}


                {cds_update.CommandText := 'select distinct op_asgn_fn_sts from opt_assign where pb_cmp_cd='+
                  QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                  QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                  QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
                cds_update.Open;
                if cds_update.RecordCount=1 then
                begin
                  cds_update.Close;
                  cds_update.CommandText := 'update opt_visit set op_vt_fn_sts=''LOCKED'' where pb_cmp_cd='+
                    QtdStr(user.pb_cmp_cd, ' and op_vt_no= ')+
                    QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
                    QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
                  cds_update.Execute;
                end;}
                cds_update.Close;
              end;
            end;
          //finally
          //end;
      end;

      {MISC.App := Application;
      MISC.RemoteServer := cds_update.RemoteServer;
      MISC.User := user;
      PRT.command_str1 := PChar(S);
      PRT.Company := Pchar('กล้วยน้ำไทย');
      PRT.Address := PChar('');
      PRT.AFile := PChar(path+F_REPORT_PATH+'FINOPD.rtm');
      PRT.PRT := PChar('FIN01_PRT');
      PRT.DeviceType := PChar('srceen');
      dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);}
    //finally
      STRS.Free;
      SetDocType.Free;
      SetDocNo.Free;
      InsertDS.free;
      TS.Free;
    end;
  finally
    md_rigth.EnableControls;
    ss_spilt_order.Visible := true;
    ModalResult := ID_OK;
  end;
end;

procedure TFinOrderRigthFrm.BitBtn1Click(Sender: TObject);
begin
   //cxComboBox1.Text := CheckAmount(FNMOP_StartCol);
end;

procedure TFinOrderRigthFrm.Button1Click(Sender: TObject);
begin
  Save2ServerSplit;
end;

procedure TFinOrderRigthFrm.ss_spilt_orderExit(Sender: TObject);
var
  B: TBookmark;
  i, j, vCol: integer;
  Amount: Currency;
  S: string;
  C, Total: Currency;
  CX: integer;
  vat: double;
label X;

begin
  CX := 1;
  md_rigth.First;
  while not md_rigth.Eof do
  begin
    //if md_rigth.FieldByName('fn_pay_cd').AsString='1' then
    if md_rigth.FieldByName('fn_doc_type').AsString='001' then
    begin
      goto X;
    end;
    CX := CX+1;
    md_rigth.Next;
  end;
  exit;
X:
  md_cash.First;
  C := 0;
  if md_cash.State<>dsBrowse then
    md_cash.Post;
  B := md_cash.GetBookmark;
  md_cash.DisableControls;
  while not md_cash.Eof do
  begin
    C := C + md_cash.FieldByName('fn_paying').AsCurrency;
    md_cash.Next;
  end;
  md_cash.GotoBookmark(B);
  md_cash.EnableControls;

  CX := 8+(CX-1)*3;
  Total := ss_spilt_order.ActiveSheet.GetCellObject(CX, 47).CellValue;
  vat := 0;
  if cb_vat.ItemIndex>=1 then
    vat := INCLUDE_VAT;
  ce_paid.Value := (total-C)+((total-C)*vat/100);
end;

procedure TFinOrderRigthFrm.g_split_orderDBTableView1EditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       sendmessage(handle, WM_NEXTDLGCTL, 0, 0);
                     end;
        end;
end;

procedure TFinOrderRigthFrm.ss_spilt_orderKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  P: TPoint;
  i: integer;
  PAY, Disc: Double;
begin
  {if not (ssShift in Shift) then
    if (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       //sendmessage(handle, WM_NEXTDLGCTL, 0, 0);
                       TCashFra(Cash).ce_paid.SetFocus;
                     end;
        end;}
  if (not (ssDouble	 in Shift)) and
     (not (ssRight	 in Shift)) and
     (not (ssLeft in Shift))    and
     (not (ssMiddle in Shift))  and
     (not (ssLeft in Shift))    and
     (not (ssShift in Shift))   and
     (not (ssAlt in Shift))     then
  begin
    if (ssCtrl in Shift) then
      case key of
        vk_F4:begin
                P := ss_spilt_order.ActiveCell;
                if ss_spilt_order.ActiveSheet.GetCellObject(P.X-1,P.Y).Text='' then
                  exit;
                if (P.Y>=5) and (P.Y<=46) then
                begin
                  i := P.X-9;
                  if i<0 then
                    exit;
                  if (i=0) or (odd(i)) then
                  begin
                    PAY := 0;
                    DISC := 0;
                    for i:=0 to Record_count-1 do
                    begin
                      if ss_spilt_order.ActiveSheet.GetCellObject(P.X-1, i+5).Text <> '' then
                        PAY := PAY+ss_spilt_order.ActiveSheet.GetCellObject(P.X-1, i+5).CellValue;
                      if ss_spilt_order.ActiveSheet.GetCellObject(P.X, i+5).Text<>'' then
                        DISC := DISC+ss_spilt_order.ActiveSheet.GetCellObject(P.X, i+5).CellValue;
                    end;
                    FrmOPDDiscount.cxCurrencyEdit1.Value := PAY+DISC;
                    FrmOPDDiscount.Caption := 'ส่วนลดทั้งหมด %';
                    if FrmOPDDiscount.ShowModal=id_ok then
                    begin
                      for i:=0 to Record_count-1 do
                      begin
                        PAY := ss_spilt_order.ActiveSheet.GetCellObject(P.X, i+5).CellValue+ss_spilt_order.ActiveSheet.GetCellObject(P.X-1, i+5).CellValue;
                        DISC := round(PAY*StrToInt(FrmOPDDiscount.ce_percent.Text)) div 100;
                        ss_spilt_order.ActiveSheet.GetCellObject(P.X, i+5).Text := FloatToStr(Round(DISC));
                        ss_spilt_order.ActiveSheet.GetCellObject(P.X-1, i+5).text := FloatToStr(Round(PAY-DISC));
                      end;
                    end;
                  end;
                end;
              end;
      end;        
  end;  

  if (not (ssDouble	 in Shift)) and
     (not (ssRight	 in Shift)) and
     (not (ssLeft in Shift))    and
     (not (ssMiddle in Shift))  and
     (not (ssLeft in Shift))    and
     (not (ssShift in Shift))   and
     (not (ssAlt in Shift))     and
     (not (ssCtrl in Shift)) then
  begin
    case key of
      vk_F4:begin
              P := ss_spilt_order.ActiveCell;
              if ss_spilt_order.ActiveSheet.GetCellObject(P.X-1,P.Y).Text='' then
                exit;
              if (P.Y>=5) and (P.Y<=46) then
              begin
                i := P.X-9;
                if i<0 then
                  exit;
                if (i=0) or (odd(i)) then
                begin
                  if ss_spilt_order.ActiveSheet.GetCellObject(P.X-1,P.Y).Text <> '' then
                    PAY := ss_spilt_order.ActiveSheet.GetCellObject(P.X-1,P.Y).CellValue
                  else
                    PAY := 0;

                  if ss_spilt_order.ActiveSheet.GetCellObject(P.X,P.Y).Text<>'' then
                    DISC := ss_spilt_order.ActiveSheet.GetCellObject(P.X,P.Y).CellValue
                  else
                    DISC := 0;

                  FrmOPDDiscount.cxCurrencyEdit1.Value := PAY+DISC;

                  if FrmOPDDiscount.ShowModal=id_ok then
                  begin
                    ss_spilt_order.ActiveSheet.GetCellObject(P.X,P.Y).Text := FloatToStr(round(FrmOPDDiscount.cxCurrencyEdit1.Value*StrToInt(FrmOPDDiscount.ce_percent.Text)/100));
                    ss_spilt_order.ActiveSheet.GetCellObject(P.X-1,P.Y).text   := FloatToStr(round(FrmOPDDiscount.cxCurrencyEdit1.Value-ss_spilt_order.ActiveSheet.GetCellObject(P.X,P.Y).CellValue));
                  end;
                end;
              end;
            end;
    end;        
  end;
end;

procedure TFinOrderRigthFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  //if ShowCashFrm<> nil then
    //ShowCashFrm.Free;
  //FrmOPDDiscount.free;
  b_print.Enabled := True;
  b_qrcode.Enabled := True;
  FinanceData.Fnpaysts := '';
  mobilepaymentTimer.Enabled := False;
end;

procedure TFinOrderRigthFrm.ss_spilt_orderEnter(Sender: TObject);
begin
  if ShowCashFrm<>nil then
    ShowCashFrm.Hide;
end;

procedure TFinOrderRigthFrm.g_split_orderEnter(Sender: TObject);
begin
  if ShowCashFrm<>nil then
    ShowCashFrm.Hide;
end;

procedure TFinOrderRigthFrm.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
  try
    ss_spilt_order.SetFocus;
  finally

  end;
end;

procedure TFinOrderRigthFrm.md_cashBeforePost(DataSet: TDataSet);
begin
  {if (DataSet.State=dsEdit) or (DataSet.State=dsInsert) then
  begin
    if trim(DataSet.FieldByName('fn_paid_cd').AsString)='CAS' then
    begin
      ce_paying.Value := DataSet.FieldByName('fn_paying').AsCurrency;
    end;
  end;
  }
end;

procedure TFinOrderRigthFrm.at_addExecute(Sender: TObject);
begin
  md_cash.Append;
  cb_pay_name.Enabled := true;
  cb_bank.Enabled := true;
  e_bank_no.Enabled := true;
  ce_paids.Enabled := true;
  ce_paids.Value := 0;
  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_del.Enabled := false;
  b_save.Enabled := true;
  b_cancel.Enabled := true;
  cb_pay_name.SetFocus;
end;

procedure TFinOrderRigthFrm.at_editExecute(Sender: TObject);
begin
  md_cash.Edit;
  cb_pay_name.Enabled := true;
  cb_bank.Enabled := true;
  e_bank_no.Enabled := true;
  ce_paids.Enabled := true;

  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_del.Enabled := false;
  b_save.Enabled := true;
  b_cancel.Enabled := true;
  cb_pay_name.SetFocus;
end;

procedure TFinOrderRigthFrm.at_delExecute(Sender: TObject);
begin
  if md_cash.RecordCount>0 then
    md_cash.Delete;

end;

procedure TFinOrderRigthFrm.at_cancelExecute(Sender: TObject);
begin
  md_cash.cancel;
  cb_pay_name.Enabled := false;
  cb_bank.Enabled := false;
  e_bank_no.Enabled := false;
  ce_paids.Enabled := false;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_del.Enabled := true;
  b_save.Enabled := false;
  b_cancel.Enabled := false;

end;

procedure TFinOrderRigthFrm.at_saveExecute(Sender: TObject);
begin
  if ce_paids.Value<=0 then
  begin
    MessageDlg('จำนวนเงินต้องมีค่ามากกว่า ศุนย์', mtError, [mbOK], 0);
    Exit;
  end;
  if trim(cb_bank.Text)='' then
  begin
    MessageDlg('ประเภทการชำระต้องมี', mtError, [mbOK], 0);
    Exit;
  end;
  md_cash.Post;
  cb_pay_name.Enabled := false;
  cb_bank.Enabled := false;
  e_bank_no.Enabled := false;
  ce_paids.Enabled := false;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_del.Enabled := true;
  b_save.Enabled := false;
  b_cancel.Enabled := false;
  ss_spilt_orderExit(nil);
end;

procedure TFinOrderRigthFrm.at_printExecute(Sender: TObject);
var
  C, Total: Currency;
  B: TBookmark;
  CX: integer;
  S: string;
  VAT, IncludeVat: double;
label X;
begin
  md_cash.First;
  while not md_cash.eof do
  begin
    if (md_cash.FieldByName('fn_paying').AsCurrency<=0) then
    begin
      MessageDlg('จำนวนเงินต้องมีค่ามากกว่า ศุนย์', mtError, [mbOK], 0);
      Exit;
    end;
    if (trim(md_cash.FieldByName('fn_paid_cd').AsString)='') then
    begin
      MessageDlg('ประเภทการชำระต้องมี', mtError, [mbOK], 0);
      Exit;
    end;
    md_cash.Next;
  end;
  md_cash.First;
  at_print.Enabled := false;
  try
    CX := 1;
    md_rigth.First;
    while not md_rigth.Eof do
    begin
      if md_rigth.FieldByName('fn_doc_type').AsString='001' then
      begin
        goto X;
      end;
      CX := CX+1;
      md_rigth.Next;
    end;
    Save2ServerSplit;
    exit;
  X:
    md_cash.First;
    C := 0;
    B := md_cash.GetBookmark;
    md_cash.DisableControls;
    while not md_cash.Eof do
    begin
      C := C + md_cash.FieldByName('fn_paying').AsCurrency;
      md_cash.Next;
    end;
    md_cash.GotoBookmark(B);
    md_cash.EnableControls;

    CX := 8+(CX-1)*3;
    Total := ss_spilt_order.ActiveSheet.GetCellObject(CX, 47).CellValue;
    VAT := 0;
    //Total := Total+ss_spilt_order.ActiveSheet.GetCellObject(CX+1, 47).CellValue;
    if cb_vat.Visible then
      //if cb_vat.Checked then
      if cb_vat.ItemIndex>=1 then
        VAT := INCLUDE_VAT;
    case cb_vat.ItemIndex of
      0 : begin
            IncludeVat := (Total)+(Total*VAT/100);
            ShowCashFrm.total := IncludeVat;//Total;
            ShowCashFrm.credit := {Total}IncludeVat-C-deposit_amt;
            ShowCashFrm.RzLEDDisplay3.Caption := FormatCurr('#,##0.00', deposit_amt);
            ShowCashFrm.led_play1.Caption := FormatCurr('#,##0.00', Total);
            ShowCashFrm.led_play5.Caption := FormatCurr('#,##0.00', IncludeVat);
            ShowCashFrm.led_play3.Caption := FormatCurr('#,##0.00', C);
            ShowCashFrm.RzLEDDisplay2.Caption := FormatCurr('#,##0.00', IncludeVat-C-deposit_amt);
          end;
      1 : begin
            IncludeVat := (Total);
            ShowCashFrm.total := IncludeVat-(Total*VAT/100);//Total;
            ShowCashFrm.credit := {Total}IncludeVat-C-deposit_amt;
            ShowCashFrm.RzLEDDisplay3.Caption := FormatCurr('#,##0.00', deposit_amt);
            ShowCashFrm.led_play1.Caption := FormatCurr('#,##0.00', Total-(Total*VAT/100));
            ShowCashFrm.led_play5.Caption := FormatCurr('#,##0.00', IncludeVat);
            ShowCashFrm.led_play3.Caption := FormatCurr('#,##0.00', C);
            ShowCashFrm.RzLEDDisplay2.Caption := FormatCurr('#,##0.00', IncludeVat-C-deposit_amt);
          end;
      2 : begin
            IncludeVat := (Total)+(Total*VAT/100);
            ShowCashFrm.total := IncludeVat;//Total;
            ShowCashFrm.credit := {Total}IncludeVat-C-deposit_amt;
            ShowCashFrm.RzLEDDisplay3.Caption := FormatCurr('#,##0.00', deposit_amt);
            ShowCashFrm.led_play1.Caption := FormatCurr('#,##0.00', Total);
            ShowCashFrm.led_play5.Caption := FormatCurr('#,##0.00', IncludeVat);
            ShowCashFrm.led_play3.Caption := FormatCurr('#,##0.00', C);
            ShowCashFrm.RzLEDDisplay2.Caption := FormatCurr('#,##0.00', IncludeVat-C-deposit_amt);
          end;
    end;

    ShowCashFrm.Left := Screen.Width-ShowCashFrm.Width;
    ShowCashFrm.Top  := 0;
    ShowCashFrm.ce_paid.Value := 0;

    if FinanceData.Fnpaysts = 'W' then
      ShowCashFrm.RzLEDDisplay1.Caption := FinanceData.FinancePay
    else
      ShowCashFrm.RzLEDDisplay1.Caption := '0.00';

    ShowCashFrm.Timer1.Enabled := true;
    ShowCashFrm.led_play4.Caption := '0.00';
    if ShowCashFrm.ShowModal=id_ok then
    begin
      ShowCashFrm.Timer1.Enabled := false;
      MessageWaiting;
      //frmMessageWaiting.Show;
      //frmMessageWaiting.Refresh;
      Save2ServerSplit;
    end;
  finally
    at_print.Enabled := true;
    ShowCashFrm.Timer1.Enabled := false;
    //frmMessageWaiting.hide;
    MessageWaiting(false);
  end;
end;

procedure TFinOrderRigthFrm.at_exitExecute(Sender: TObject);
begin
  close;
end;

procedure TFinOrderRigthFrm.at_rg_addExecute(Sender: TObject);
var
  frmRight: TfrmRight;
begin
  //
  frmRight := TfrmRight.Create(Application);
  try
    //frmRight.g_split_orderDBTableView1.DataController.DataSource := ds_cash;
    frmRight.md_rigth := md_rigth;
    frmRight.at_add.Execute;
    //md_rigth.Append;
    frmRight.ShowModal;
  finally
    frmRight.Free;
  end;
  ss_spilt_orderExit(nil);
end;

procedure TFinOrderRigthFrm.at_rg_editExecute(Sender: TObject);
var
  frmRight: TfrmRight;

begin
  //
  frmRight := TfrmRight.Create(Application);
  try
    //frmRight.g_split_orderDBTableView1.DataController.DataSource := ds_cash;
    frmRight.md_rigth := md_rigth;
    frmRight.at_edit.Execute;
    //md_rigth.Edit;
    frmRight.cb_ar.ExitControl;
    frmRight.cb_rigth.ExitControl;
    frmRight.ShowModal;
  finally
    frmRight.Free;
  end;
  ss_spilt_orderExit(nil);
end;

procedure TFinOrderRigthFrm.ce_paidsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssCtrl in Shift) then
    if not (ssAlt in Shift) then
      if not (ssShift in Shift) then
      begin
        case Key of
          VK_RETURN: at_save.Execute;
        end;
      end;
end;

procedure TFinOrderRigthFrm.FormCreate(Sender: TObject);
begin
  FrmOPDDiscount := TFrmOPDDiscount.Create(self);
end;

procedure TFinOrderRigthFrm.ss_spilt_orderCellChange(
  Sender: TcxSSBookSheet; const ACol, ARow: Integer);
var
  i: integer;
  total: Double;
  Price, Discount: Double;
begin
  if ACol=0 then
    exit;

  if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).text)='' then
    exit;

  if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).text)='' then
    exit;

  if (ARow>=5) and (ARow<=46) then
  begin
    i := ACol-9;

    if i<0 then
      exit;

    if (i=0) or (odd(i)) then
    begin
      if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).Text)<>'' then
        Price := ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).CellValue
      else
        Price := 0;

      if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).Text)<>'' then
        Discount := ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).CellValue
      else
        Discount := 0;
        
      total := FDiscount+Price;

      if ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).CellValue=0 then
      begin
        ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).text := FloatToStr(ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).CellValue+FDiscount);
        exit;
      end;
      ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).text
            := FloatToStr(total-ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).CellValue);

      if ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).CellValue<0 then
      begin
        showmessage('ค่าส่วนลดจะติดลบไม่ได้');
        ss_spilt_order.OnEditing := nil;
        ss_spilt_order.OnCellChange := nil;
        ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).Text := FloatToStr(FPrice);
        ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).Text := FloatToStr(FDiscount);
        ss_spilt_order.OnEditing := ss_spilt_orderEditing;
        ss_spilt_order.OnCellChange := ss_spilt_orderCellChange;           
      end;

      {if FDiscount>0 then
      begin
        if ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).CellValue=0 then
        begin
          ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).text
            := FloatToStr(ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).CellValue+FDiscount);
          exit;
        end;
        ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).text
              := FloatToStr(total-ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).CellValue);
      end
      else
      if FDiscount=0 then
      begin
        ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).text := FloatToStr(ss_spilt_order.ActiveSheet.GetCellObject(ACol-1, ARow).CellValue-
                     ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).CellValue);
      end;}
    end;
  end;
end;

procedure TFinOrderRigthFrm.ce_paidPropertiesChange(Sender: TObject);
begin
  //if not ShowCashFrm.Showing then
  //ShowCashFrm.ShowModal;
end;

procedure TFinOrderRigthFrm.at_payingExecute(Sender: TObject);
begin
  ce_paid.SetFocus;
end;

procedure TFinOrderRigthFrm.cxButton1Click(Sender: TObject);
var
  Key: Word;
begin
  Key := vk_F4;
  ss_spilt_orderKeyDown(nil, Key, []);  
end;

procedure TFinOrderRigthFrm.cxButton2Click(Sender: TObject);
var
  Key: Word;
begin
  Key := vk_F4;
  ss_spilt_orderKeyDown(nil, Key, [ssCtrl]);
end;

function TFinOrderRigthFrm.GennerateQrcode_Payment: boolean;
var
  sJson: string;

  Response, token, URL: string;

  JsonObj: ISuperObject;
  stext, s: string;
  label l1;
begin
  s := 'select * from fnt_moblie_ref '
    +'where pb_cmp_cd = '''+FinanceData.CompanyCode+''' and op_hn = '''+FinanceData.HospitalNumber+''' '
    +'and op_vt_date = '''+FinanceData.VisitDate+''' and op_vt_no = '+FinanceData.VisitNumber+' '
    +'and op_asgn_date = '''+FinanceData.AssignDate+''' and op_asgn_no = '+FinanceData.AssignNumber+' and fn_pay_sts <> ''Y'' ';
  cds_check.Data := cds_check.DataRequest(s);
  if not cds_check.IsEmpty then
  begin
    FinanceRef.FinanceReferent := cds_check.FieldByName('fn_ref').AsString;
    goto l1;
  end;

//1. login finance
  sJson := '{ "compCode":"'+User.pb_cmp_cd+'", "userCode":"'+User.pb_user_cd+'", "userPass":"'+User.pb_user_pwd+'" }';

  FinanceRef.Token_FinanceRef := ParseJsonFinanceLogin(GetFinanceLogin(Url_Finance_Login, sJson));


//2. GetFinanceData
  if FinanceRef.Token_FinanceRef <> '' then
  begin
    // Build the URL
    URL := BuildURL_GetFinanceRef(Url_Finance_GetFinanceRef, FinanceData);

    // Use the GetFinanceData function
    Response := GetFinanceData(URL, FinanceRef.Token_FinanceRef);

    ParseFinanceRef(Response);

  end;

l1:
//3. GetLogin for sent notify
  if FinanceRef.FinanceReferent <> '' then
  begin
    Response := GetLogin(Url_GetLogin, Patient_login.Luser, Patient_login.Lpass);

    ParseJson(Response);

  end;

//4. post api PostsendNotificationMessage sent to patient qrcode keep payment
  if LoginResultJson.Login_key <> '' then
  begin
    JsonObj := SO;
//    JsonObj.S['LOGINKEY'] := 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJMT0dJTl9LRVkiOiIyMDA0MDMwMzE0IiwiUEJfQ09OU0VOVF9EQVRFIjpudWxsLCJBUFBfVkVSU0lPTiI6bnVsbH0.PtI3HqkbxPReQIlwb-7tf_U3AynE7C-UcZz5sd2C6UI';
//    JsonObj.S['GHN'] := '2004030314';
//    JsonObj.S['TO'] :=  '2004030314';

    JsonObj.S['LOGINKEY'] := LoginResultJson.Login_key;
    JsonObj.S['GHN'] := FinanceData.HospitalNumber;//'2004030314';
    JsonObj.S['TO'] := FinanceData.HospitalNumber;//'2004030314';

    JsonObj.S['MSG_TYPE'] := 'OPD_PAYMENT_TYPE';
    JsonObj.S['MSG_TITLE'] := 'จำนวนเงินที่ต้องชำระ: '+FinanceRef.FinancePay+' บาท';//'Test send NotificationMessage';
    JsonObj.S['MSG_BODY_TEXT'] := FinanceRef.FinanceReferent;//'Test01010102';
    JsonObj.S['MSG_BODY_ACTION_TYPE'] := '';
    JsonObj.S['ISBROADCAST'] := '';
    JsonObj.S['EXPIRE_DATE'] := FormatDateTime('yyyy-mm-dd',(IncDay(dm_master.GetDateTime, 1)));//'2016-10-15';
    JsonObj.S['PB_CMP_CD'] := FinanceData.CompanyCode;//'1';
    JsonObj.S['OP_VT_DATE'] := FinanceData.VisitDate;//'2016-11-21';
    JsonObj.S['OP_VT_NO'] := FinanceData.VisitNumber;//'391';
    JsonObj.S['OP_ASGN_DATE'] := FinanceData.AssignDate;//'2016-11-21';
    JsonObj.S['OP_ASGN_NO'] := FinanceData.AssignNumber;//'391';

    if ParseResultPostsendNotificationMessage(PostNotification(Url_PostsendNotificationMessage, 'Context', JsonObj.AsJSon)) = '0' then
      result := true
    else
      result := false;
  end;

end;

procedure TFinOrderRigthFrm.b_qrcodeClick(Sender: TObject);
var
  s: string;
begin
  s := 'select pb_user, pb_user_pwd from scm_user where pb_user = '''+FinanceData.HospitalNumber+''' ';
  cds_check.Data := cds_check.DataRequest(s);

  if cds_check.IsEmpty then
  begin
    ShowMessage('ผู้ป่วยยังไม่ได้สมัคร Application KNT Health ไม่สามารถจ่ายผ่าน QRcode ได้');
    exit;
  end;

  Patient_login.Luser := cds_check.FieldByName('pb_user').AsString;
  Patient_login.Lpass := cds_check.FieldByName('pb_user_pwd').AsString;

  if ce_paid.Text = '0.00' then
  begin
    ShowMessage('ไม่มียอดเรียกเก็บ');
    exit;
  end;

  if FinanceData.AssignNumber = '' then
  begin
    ShowMessage('ไม่มีใบยาเงินสดไม่สามารถทำรายการได้');
    exit;
  end;

  FinanceData.FinancePay := ce_paid.Text;


  try
    if GennerateQrcode_Payment = true then
    begin
      b_print.Enabled := False;
      b_qrcode.Enabled := false;
      FinanceData.Fnpaysts := 'W';
      mobilepaymentTimer.Enabled := True;
      ShowMessage('ส่ง Qrcode เก็บเงินให้ลูกค้าแล้ว')
    end
    else
    begin
      FinanceData.Fnpaysts := '';
      ShowMessage('ส่ง Qrcode ไม่สำเร็จ');
    end;
  except

  end;
end;

procedure TFinOrderRigthFrm.cb_bankExit(Sender: TObject);
begin
  cds_paiddes.Locate('fn_paid_cd', md_cash.FieldByName('fn_paid_cd').AsString, []);
  md_cash.FieldByName('fn_type').AsString := cds_paiddes.FieldByName('fn_type').AsString;
end;

procedure TFinOrderRigthFrm.cb_vatClick(Sender: TObject);
begin
  ss_spilt_orderExit(nil);
end;

procedure TFinOrderRigthFrm.b_arconditionClick(Sender: TObject);
var
  s, fn_ar_cd: string;
  start, rec, ItemValue, ItemValue1: integer;
  v1, v2: integer;
  end_record: boolean;
  P: Pointer;

  function AR_Point(end_point: integer): string;
  var
    c: integer;
  begin
    md_rigth.First;
    for c:=1 to end_point-1 do
    begin
      md_rigth.Next;
    end;
    
    result := md_rigth.FieldByName('fn_ar_cd').AsString;
  end;

  procedure AR_Discount(A, B: integer);
  begin
    while end_record do
    begin
      if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(A, rec).CellValue)='' then
      begin
        v1 := 0;
      end
      else
      begin
        v1 := round(ss_spilt_order.ActiveSheet.GetCellObject(A, rec).CellValue);
      end;

      if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(B, rec).CellValue)='' then
      begin
        v2 := 0;
      end
      else
      begin
        v2 := round(ss_spilt_order.ActiveSheet.GetCellObject(B, rec).CellValue);
      end;

      cds_ar_des.Filter := 'fn_code='+QtdStr(VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(0, rec).CellValue), '');
      cds_ar_des.Filtered := true;
      if cds_ar_des.RecordCount=1 then
      begin
        ItemValue := v1+v2;
        ItemValue1 := round((ItemValue*cds_ar_des.FieldByName('ar_discount').AsInteger)/100);
        ss_spilt_order.ActiveSheet.GetCellObject(A, rec).Text := Inttostr(ItemValue-ItemValue1);
        ss_spilt_order.ActiveSheet.GetCellObject(B, rec).Text := Inttostr(ItemValue1);
      end;

      inc(rec);
      if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(0, rec).CellValue)='' then
      begin
        end_record := false;
      end;
    end;
  end;
begin
  p := md_rigth.GetBookmark;
  try
    if (ss_spilt_order.ActiveCell.X>=8) and (ss_spilt_order.ActiveCell.X<=10) then
    begin
      start := 1;
      fn_ar_cd := AR_Point(1);
    end
    else
    if (ss_spilt_order.ActiveCell.X>=11) and (ss_spilt_order.ActiveCell.X<=13) then
    begin
      start := 2;
      fn_ar_cd := AR_Point(2);
    end
    else
    if (ss_spilt_order.ActiveCell.X>=14) and (ss_spilt_order.ActiveCell.X<=16) then
    begin
      start := 3;
      fn_ar_cd := AR_Point(3);
    end
    else
    if (ss_spilt_order.ActiveCell.X>=17) and (ss_spilt_order.ActiveCell.X<=19) then
    begin
      start := 4;
      fn_ar_cd := AR_Point(4);
    end
    else
    if (ss_spilt_order.ActiveCell.X>=20) and (ss_spilt_order.ActiveCell.X<=22) then
    begin
      start := 5;
      fn_ar_cd := AR_Point(5);
    end;

    if fn_ar_cd='' then
    begin
      MessageDlg('ไม่มีรหัสบริษัท', mtError, [mbOK], 0);
      exit;
    end;

    cds_ar_des.Close;
    cds_ar_des.CommandText := 'select name1 from bcar where code='+QtdStr(fn_ar_cd, ' ');
    cds_ar_des.Open;
    //cds_ar_des.Data := cds_ar_des.DataRequest(cds_ar_des.CommandText);

    if MessageDlg('คุณต้องการทำส่วนของลด '+cds_ar_des.FieldByName('name1').AsString+' หรือใหม่?', mtInformation, [mbNo, mbOK], 0)=mrNo then
      exit;
    ss_spilt_order.OnEditing := nil;
    ss_spilt_order.OnCellChange := nil;  
    with dm_master do
    begin
      cds_ar_des.Close;
      cds_ar_des.CommandText := 'select * from AR_INVOICE_CONDITION where ar_type=''O'' and ar_code='+QtdStr(fn_ar_cd, ' ');
      //cds_ar_des.Data := cds_ar_des.DataRequest(cds_ar_des.CommandText);
      cds_ar_des.Open;
      end_record := true;
      rec := 5;
      case start of
        1 : begin
              AR_Discount(8, 9);
              {while end_record do
              begin
                if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(8, rec).CellValue)='' then
                begin
                  v1 := 0;
                end
                else
                begin
                  v1 := round(ss_spilt_order.ActiveSheet.GetCellObject(8, rec).CellValue);
                end;

                if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(9, rec).CellValue)='' then
                begin
                  v2 := 0;
                end
                else
                begin
                  v2 := round(ss_spilt_order.ActiveSheet.GetCellObject(9, rec).CellValue);
                end;
                
                cds_ar_des.Filter := 'fn_code='+QtdStr(VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(0, rec).CellValue), '');
                cds_ar_des.Filtered := true;
                if cds_ar_des.RecordCount=1 then
                begin
                  ItemValue := v1+v2;
                  ItemValue1 := round((ItemValue*cds_ar_des.FieldByName('ar_discount').AsInteger)/100);
                  ss_spilt_order.ActiveSheet.GetCellObject(8, rec).Text := Inttostr(ItemValue-ItemValue1);
                  ss_spilt_order.ActiveSheet.GetCellObject(9, rec).Text := Inttostr(ItemValue1);
                end;
                
                inc(rec);
                if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(0, rec).CellValue)='' then
                begin
                  end_record := false;
                end;
              end;  }
            end;
        2 : begin
              AR_Discount(11, 12);
              {while end_record do
              begin
                if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(11, rec).CellValue)='' then
                begin
                  v1 := 0;
                end
                else
                begin
                  v1 := round(ss_spilt_order.ActiveSheet.GetCellObject(11, rec).CellValue);
                end;

                if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(12, rec).CellValue)='' then
                begin
                  v2 := 0;
                end
                else
                begin
                  v2 := round(ss_spilt_order.ActiveSheet.GetCellObject(12, rec).CellValue);
                end;

                cds_ar_des.Filter := 'fn_code='+QtdStr(VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(0, rec).CellValue), '');
                cds_ar_des.Filtered := true;
                if cds_ar_des.RecordCount=1 then
                begin
                  ItemValue := v1+v2;
                  ItemValue1 := round((ItemValue*cds_ar_des.FieldByName('ar_discount').AsInteger)/100);
                  ss_spilt_order.ActiveSheet.GetCellObject(11, rec).Text := Inttostr(ItemValue-ItemValue1);
                  ss_spilt_order.ActiveSheet.GetCellObject(12, rec).Text := Inttostr(ItemValue1);
                end;

                inc(rec);
                if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(0, rec).CellValue)='' then
                begin
                  end_record := false;
                end;
              end;}
            end;
        3 : begin
              AR_Discount(14, 15);
            end;
        4 : begin
              AR_Discount(17, 18);
            end;
        5 : begin
              AR_Discount(20, 21);
            end;

      end;
    end;
  finally
    cds_ar_des.Filtered := false;
    cds_ar_des.Filter := '';
    cds_ar_des.Close;
    md_rigth.GotoBookmark(P);
    ss_spilt_order.OnEditing := ss_spilt_orderEditing;
    ss_spilt_order.OnCellChange := ss_spilt_orderCellChange;
  end;
end;

procedure TFinOrderRigthFrm.at_print_1Execute(Sender: TObject);
var
  C, Total: Currency;
  B: TBookmark;
  CX: integer;
  S: string;
  VAT, IncludeVat: double;
label X;
begin
  at_print.Enabled := false;
  try
    CX := 1;
    md_rigth.First;
    while not md_rigth.Eof do
    begin
      if md_rigth.FieldByName('fn_doc_type').AsString='001' then
      begin
        goto X;
      end;
      CX := CX+1;
      md_rigth.Next;
    end;
    Save2ServerSplit_out;
    exit;
  X:
    md_cash.First;
    C := 0;
    B := md_cash.GetBookmark;
    md_cash.DisableControls;
    while not md_cash.Eof do
    begin
      C := C + md_cash.FieldByName('fn_paying').AsCurrency;
      md_cash.Next;
    end;
    md_cash.GotoBookmark(B);
    md_cash.EnableControls;

    CX := 8+(CX-1)*3;
    Total := ss_spilt_order.ActiveSheet.GetCellObject(CX, 47).CellValue;
    VAT := 0;
    //Total := Total+ss_spilt_order.ActiveSheet.GetCellObject(CX+1, 47).CellValue;
    if cb_vat.Visible then
      //if cb_vat.Checked then
      if cb_vat.ItemIndex>=1 then
        VAT := INCLUDE_VAT;
    case cb_vat.ItemIndex of
      0 : begin
            IncludeVat := (Total)+(Total*VAT/100);
            ShowCashFrm.total := IncludeVat;//Total;
            ShowCashFrm.credit := {Total}IncludeVat-C-deposit_amt;
            ShowCashFrm.RzLEDDisplay3.Caption := FormatCurr('#,##0.00', deposit_amt);
            ShowCashFrm.led_play1.Caption := FormatCurr('#,##0.00', Total);
            ShowCashFrm.led_play5.Caption := FormatCurr('#,##0.00', IncludeVat);
            ShowCashFrm.led_play3.Caption := FormatCurr('#,##0.00', C);
            ShowCashFrm.RzLEDDisplay2.Caption := FormatCurr('#,##0.00', IncludeVat-C-deposit_amt);
          end;
      1 : begin
            IncludeVat := (Total);
            ShowCashFrm.total := IncludeVat-(Total*VAT/100);//Total;
            ShowCashFrm.credit := {Total}IncludeVat-C-deposit_amt;
            ShowCashFrm.RzLEDDisplay3.Caption := FormatCurr('#,##0.00', deposit_amt);
            ShowCashFrm.led_play1.Caption := FormatCurr('#,##0.00', Total-(Total*VAT/100));
            ShowCashFrm.led_play5.Caption := FormatCurr('#,##0.00', IncludeVat);
            ShowCashFrm.led_play3.Caption := FormatCurr('#,##0.00', C);
            ShowCashFrm.RzLEDDisplay2.Caption := FormatCurr('#,##0.00', IncludeVat-C-deposit_amt);
          end;
      2 : begin
            IncludeVat := (Total)+(Total*VAT/100);
            ShowCashFrm.total := IncludeVat;//Total;
            ShowCashFrm.credit := {Total}IncludeVat-C-deposit_amt;
            ShowCashFrm.RzLEDDisplay3.Caption := FormatCurr('#,##0.00', deposit_amt);
            ShowCashFrm.led_play1.Caption := FormatCurr('#,##0.00', Total);
            ShowCashFrm.led_play5.Caption := FormatCurr('#,##0.00', IncludeVat);
            ShowCashFrm.led_play3.Caption := FormatCurr('#,##0.00', C);
            ShowCashFrm.RzLEDDisplay2.Caption := FormatCurr('#,##0.00', IncludeVat-C-deposit_amt);
          end;
    end;

    ShowCashFrm.Left := Screen.Width-ShowCashFrm.Width;
    ShowCashFrm.Top  := 0;
    ShowCashFrm.ce_paid.Value := 0;

    if FinanceData.Fnpaysts = 'W' then
      ShowCashFrm.RzLEDDisplay1.Caption := FinanceData.FinancePay
    else
      ShowCashFrm.RzLEDDisplay1.Caption := '0.00';

    ShowCashFrm.Timer1.Enabled := true;
    ShowCashFrm.led_play4.Caption := '0.00';
    if ShowCashFrm.ShowModal=id_ok then
    begin
      ShowCashFrm.Timer1.Enabled := false;
      MessageWaiting;
      //frmMessageWaiting.Show;
      //frmMessageWaiting.Refresh;
      //Save2ServerSplit;
      Save2ServerSplit_out;
    end;
  finally
    at_print.Enabled := true;
    ShowCashFrm.Timer1.Enabled := false;
    //frmMessageWaiting.hide;
    MessageWaiting(false);
  end;
end;


end.
