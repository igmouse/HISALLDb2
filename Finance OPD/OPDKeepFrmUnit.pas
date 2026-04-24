{$DEFINE debug}
unit OPDKeepFrmUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, Buttons, StdCtrls, ExtCtrls, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxLookAndFeelPainters, cxButtons, cxMaskEdit,
  cxButtonEdit, cxGroupBox, cxRadioGroup, cxGraphics, cxDropDownEdit,
  cxCurrencyEdit, cxSplitter, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  DBClient, MConnect, SConnect, Commonkhs, ActnList, cxPC, cxDBEdit,
  cxCheckBox, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppClass, ppReport,
  ppBands, ppCache, cxSSheet, Grids, DBGrids, siComp, RzBorder, Commondll,
  CommonDllClient, cxDBLookupComboBox, HisComboBox, Mask, DBCtrls, RzBckgnd,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  cxNavigator;

type
  TFinOPDSTS = (fnoSave, fnoEdit, fnoAdd, fnoNone);
  TFNOPDKeepFrm = class(TForm)
    ds_finkeep: TDataSource;
    ac_finkeep: TActionList;
    at_add: TAction;
    at_edit: TAction;
    at_del: TAction;
    at_save: TAction;
    at_cancel: TAction;
    cds_search: TClientDataSet;
    at_saveall: TAction;
    cds_fnsumkeep: TClientDataSet;
    ds_fnsumkeep: TDataSource;
    pc_fincontrol: TcxPageControl;
    ts_pay: TcxTabSheet;
    ts_paid: TcxTabSheet;
    cxPageControl2: TcxPageControl;
    p_nevigator: TcxTabSheet;
    Shape7: TShape;
    Shape6: TShape;
    Shape5: TShape;
    Shape4: TShape;
    Shape3: TShape;
    Shape2: TShape;
    Shape1: TShape;
    Label5: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    Label19: TLabel;
    Label14: TLabel;
    Label21: TLabel;
    Label26: TLabel;
    e_fn_des: TcxTextEdit;
    b_add: TcxButton;
    b_save: TcxButton;
    e_discount_type: TcxComboBox;
    e_discount: TcxCurrencyEdit;
    e_charge: TcxCurrencyEdit;
    e_charge_type: TcxComboBox;
    e_amt: TcxCurrencyEdit;
    e_amt_total: TcxCurrencyEdit;
    e_refferent: TcxCurrencyEdit;
    b_cancel: TcxButton;
    g_main: TcxGrid;
    g_mainDBTableView1: TcxGridDBTableView;
    tv_recno: TcxGridDBColumn;
    tv_fn_cd: TcxGridDBColumn;
    tv_fn_desthi: TcxGridDBColumn;
    tv_fn_trn_date: TcxGridDBColumn;
    tv_fn_amt_pay: TcxGridDBColumn;
    tv_fn_disc_amt_pay: TcxGridDBColumn;
    tv_fn_servchr_amt_pay: TcxGridDBColumn;
    tv_fn_balanced: TcxGridDBColumn;
    tv_pb_dep_des: TcxGridDBColumn;
    tv_op_asgn_no: TcxGridDBColumn;
    tv_op_vt_no: TcxGridDBColumn;
    tv_dr_des: TcxGridDBColumn;
    tv_df_des: TcxGridDBColumn;
    g_mainLevel1: TcxGridLevel;
    p_total: TPanel;
    Bevel2: TBevel;
    cxSplitter1: TcxSplitter;
    cxPageControl3: TcxPageControl;
    p_general: TcxTabSheet;
    Label15: TLabel;
    Label16: TLabel;
    Label22: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label13: TLabel;
    e_hn: TcxTextEdit;
    e_name: TcxTextEdit;
    e_local_hn: TcxTextEdit;
    e_vt_no: TcxTextEdit;
    cxSplitter2: TcxSplitter;
    Panel1: TPanel;
    Bevel1: TBevel;
    Bevel4: TBevel;
    Bevel7: TBevel;
    Bevel8: TBevel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    cxCurrencyEdit1: TcxCurrencyEdit;
    cxCurrencyEdit2: TcxCurrencyEdit;
    cxCurrencyEdit3: TcxCurrencyEdit;
    cxCurrencyEdit4: TcxCurrencyEdit;
    cxCurrencyEdit5: TcxCurrencyEdit;
    cxCurrencyEdit6: TcxCurrencyEdit;
    cxCurrencyEdit7: TcxCurrencyEdit;
    b_group: TcxButton;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    Label38: TLabel;
    cxCurrencyEdit8: TcxCurrencyEdit;
    Label39: TLabel;
    cxCurrencyEdit9: TcxCurrencyEdit;
    at_report: TAction;
    cxButton2: TcxButton;
    Panel2: TPanel;
    g_sumkeep: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    tv_fn_cd1: TcxGridDBColumn;
    tv_fn_desthi1: TcxGridDBColumn;
    tv_fn_disc_total1: TcxGridDBColumn;
    tv_fn_servchr_total1: TcxGridDBColumn;
    tv_total_pay1: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxSplitter3: TcxSplitter;
    cds_fnmpaydes: TClientDataSet;
    cds_fnmDocType: TClientDataSet;
    b_split_order: TcxButton;
    at_split_order: TAction;
    e_asgn_no: TcxComboBox;
    e_asgn_date: TcxComboBox;
    e_pay: TcxComboBox;
    g_mainDBTableView1Column1: TcxGridDBColumn;
    g_mainDBTableView1Column2: TcxGridDBColumn;
    b_exit: TcxButton;
    cds_arrear: TClientDataSet;
    cds_paid: TClientDataSet;
    Label44: TLabel;
    cb_asgn_sts: TcxComboBox;
    e_vt_date: TcxTextEdit;
    Memo1: TMemo;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label40: TLabel;
    tv_fn_paid: TcxGridDBColumn;
    cds_paids: TClientDataSet;
    siLang1: TsiLang;
    Bevel3: TBevel;
    Label3: TLabel;
    cds_fnsumkeepOP_HN: TStringField;
    cds_fnsumkeepOP_VT_NO: TIntegerField;
    cds_fnsumkeepOP_VT_DATE: TDateField;
    cds_fnsumkeepFN_CD: TStringField;
    cds_fnsumkeepFN_DESTHI: TStringField;
    cds_fnsumkeepTOTAL_PAY: TFloatField;
    cds_update: TClientDataSet;
    at_content: TAction;
    cxButton1: TcxButton;
    cds_finkeep: TClientDataSet;
    cds_finkeepop_hn: TStringField;
    cds_finkeepfn_cd: TStringField;
    cds_finkeepfn_desthi: TStringField;
    cds_finkeepfn_amt: TCurrencyField;
    cds_finkeepfn_disc_amt: TCurrencyField;
    cds_finkeepfn_servchr_amt: TCurrencyField;
    cds_finkeeppb_dep_des: TStringField;
    cds_finkeeppb_dep_cd: TStringField;
    cds_finkeepop_asgn_no: TIntegerField;
    cds_finkeepop_vt_no: TIntegerField;
    cds_finkeepdr_cd: TStringField;
    cds_finkeepdr_des: TStringField;
    cds_finkeepdf_cd: TStringField;
    cds_finkeepdf_des: TStringField;
    cds_finkeepfn_paid: TCurrencyField;
    cds_finkeepdr_cmp_cd: TStringField;
    cds_finkeepdr_wrk_type: TStringField;
    cds_finkeepdf_amt: TFloatField;
    cds_finkeepop_vt_date: TDateField;
    cds_finkeepop_asgn_date: TDateField;
    cds_finkeepfn_trn_date: TDateField;
    cds_finkeeppb_now: TDateTimeField;
    cds_finkeepfn_refer_doc_no: TStringField;
    cds_finkeepfn_balanced: TCurrencyField;
    cds_fn_code: TClientDataSet;
    cds_expgrp1: TClientDataSet;
    cds_depart: TClientDataSet;
    cds_dr: TClientDataSet;
    ds_fn_code: TDataSource;
    DataSource2: TDataSource;
    DataSource3: TDataSource;
    DataSource4: TDataSource;
    hbe_code: THisButtonEdit;
    ledp_pay: TRzLEDDisplay;
    RzSeparator1: TRzSeparator;
    cds_finkeepfn_trn_time: TTimeField;
    Label4: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    e_total: TcxTextEdit;
    e_total_charge: TcxTextEdit;
    e_total_discount: TcxTextEdit;
    e_total_paid: TcxTextEdit;
    e_total_amt: TcxTextEdit;
    Bevel5: TBevel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    e_deposit: TcxCurrencyEdit;
    e_deposit_paid: TcxCurrencyEdit;
    e_deposit_remain: TcxCurrencyEdit;
    b_add50: TcxButton;
    cxButton3: TcxButton;
    at_tranfer: TAction;
    cds_common: TClientDataSet;
    cds_temp: TClientDataSet;
    Label17: TLabel;
    cds_finkeeprecno: TFloatField;
    cds_fnsumkeepPB_CMP_CD: TStringField;
    cds_fnsumkeepFN_ORDERBY: TIntegerField;
    cds_fnsumkeepFN_PAY_CD: TStringField;
    procedure at_addExecute(Sender: TObject);
    procedure at_saveExecute(Sender: TObject);
    procedure e_amtExit(Sender: TObject);
    procedure at_cancelExecute(Sender: TObject);
    procedure cds_finkeepCalcFields(DataSet: TDataSet);
    procedure cds_finkeepAfterPost(DataSet: TDataSet);
    procedure cds_finkeepAfterScroll(DataSet: TDataSet);
    procedure at_saveallExecute(Sender: TObject);
    procedure at_reportExecute(Sender: TObject);
    procedure cb_asgn_stsPropertiesChange(Sender: TObject);
    procedure cb_asgn_stsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure at_split_orderExecute(Sender: TObject);
    procedure e_amtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems0GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems2GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems4GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure b_add50Click(Sender: TObject);
    procedure at_contentExecute(Sender: TObject);
    procedure at_tranferExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private

    { Private declarations }
    FOptimize: boolean;
    procedure OnFormShowXF(Sender: TObject);
  public
    { Public declarations }

    //FCanfocus: boolean;
    cmp_str: string;
    FinOPD_STS: TFinOPDSTS;
    FDS: TClientDataSet;
    FGroup, FPartial: boolean;
    //KeepSQL: string;
    vt_date: TDateTime;
    Fasgn_list: TStringList;
    FN_Assign: TFN_Assign;
    FSum: boolean;
    FReturn: boolean;
    charge_amt, Disc_amt: double;
    total, charge, discount, paid: Double;
    deposit_no: string;
    deposit_amt, deposit_paid: Double;
    FContent, FOPDTOIPD: TAction;
    procedure InternalCal;
    procedure AddDel;
    procedure AddDel1;
    //procedure GroupSum(asgn_no_grp: string);
    function Save2Server(ds: TClientDataSet): boolean;
    function Save2ServerRecept: boolean;
    //function Save2ServerSplit(CallBackSheet: TcxSpreadSheetBook): boolen;
    procedure UpdateStatus;
    //procedure GetAddCondition;
    //procedure GetBalanced(asgn_no_grp: string);
    //procedure e_codePropertiesChange(Sender: TObject);
  end;

function FNOPDKeepExec(DS: TClientDataSet; group: boolean; Partial: boolean; asgn: TFN_Assign; Content, OPDTOIPD: TAction): boolean;

var
  FNOPDKeepFrm: TFNOPDKeepFrm;

implementation

uses DMFinOPDUnit, FinOrderRigthUnit, dmMasterUnit, FinOPDUnit, FinCheckMainUnit,
  MessageWaitingUnit;

{$R *.dfm}

function FNOPDKeepExec(DS: TClientDataSet; group: boolean; Partial: boolean; asgn: TFN_Assign; Content, OPDTOIPD: TAction): boolean;
var
  //FNOPDKeepFrm: TFNOPDKeepFrm;
  cds_asgn : TClientDataSet;
  i: integer;
  s: string;
begin
  Result := false;
  if FNOPDKeepFrm=nil then
  begin
    FNOPDKeepFrm := TFNOPDKeepFrm.Create(Application);
    //FNOPDKeepFrm.ShowModal;
  end;  
  with FNOPDKeepFrm do
  begin
    //FNOPDKeepFrm.
    at_add.Enabled := true;
    at_cancel.Enabled := false;
    at_save.Enabled := false;
    at_saveall.Enabled := true;
    at_split_order.Enabled := false;

    //at_content.Enabled := true;
    FContent := Content;
    FOPDTOIPD := OPDTOIPD;
    FReturn := false;
    total := 0;
    charge := 0;
    discount := 0;
    paid := 0;
    Caption := Application.Title;
    try
      if group then
      begin
        Caption := Caption+'- รวมใบยา - '+inttostr(asgn.asgns_no.Count)+' ใบยา';
      end
      else
      begin
        Caption := Caption+'- แยกใบยา - 1 ใบยา';
      end;

      FGroup := group;
      FPartial := Partial;
      cds_finkeep.RemoteServer := ds.RemoteServer;
      cds_finkeep.ProviderName := ds.ProviderName;
      cds_search.RemoteServer := ds.RemoteServer;
      cds_search.ProviderName := ds.ProviderName;
      cds_fnsumkeep.RemoteServer := ds.RemoteServer;
      cds_fnsumkeep.ProviderName := ds.ProviderName;
      cds_fnmpaydes.RemoteServer := ds.RemoteServer;
      cds_fnmpaydes.ProviderName := ds.ProviderName;
      cds_fnmDocType.RemoteServer := ds.RemoteServer;
      cds_fnmDocType.ProviderName := ds.ProviderName;
      cds_paids.RemoteServer := ds.RemoteServer;
      cds_paids.ProviderName := ds.ProviderName;
      cds_update.RemoteServer := ds.RemoteServer;
      cds_update.ProviderName := ds.ProviderName;
      FDS := ds;
      FSum := false;
      Fasgn_list := TStringList.Create;
      e_hn.Text := ds.FieldByName('op_hn').AsString;
      e_name.Text := ds.FieldByName('ptname').AsString;
      e_local_hn.Text := ds.FieldByName('op_hn_local').AsString;
      e_pay.Text := ds.FieldByName('fn_pay_cd').AsString;
      e_vt_no.Text := ds.FieldByName('op_vt_no').AsString;
      vt_date := ds.FieldByName('op_vt_date').AsDateTime;
      e_vt_date.Text := formatdatetime('dd/mm/yyyy', vt_date);
      e_asgn_no.Properties.Items := asgn.asgns_no;
      e_asgn_date.Properties.Items := asgn.asgns_date;
      e_pay.Properties.Items := asgn.asgns_rigth;
      cb_asgn_sts.Properties.Items := asgn.asgns_no;
      cb_asgn_sts.ItemIndex := 0;
      Fasgn_list := asgn.asgns_no;
      cmp_str := GetSQLAndOrString(asgn.asgns_no);
      FN_Assign := asgn;
      cds_finkeep.AfterScroll := nil;
      GetBalanced(cds_finkeep, cmp_str, e_hn.Text, FDS.FieldByName('op_vt_no').AsInteger, FDS.FieldByName('op_vt_date').AsDateTime);
      cds_finkeep.AfterScroll := cds_finkeepAfterScroll;
      {for i:=1 to cds_finkeep.FieldCount-1 do
      begin
        cds_finkeep.Fields[i].Required := false;
      end;}
      at_cancel.Execute;
      deposit_amt := 0;
      deposit_paid := 0;
      s := 'select a.fn_deposit_no, '+
      'sum(b.fn_deposit_amt) as fn_deposit_total_amt, '+
      '(select (case when sum(fn_deposit_amt) is null then 0.00 else sum(fn_deposit_amt) end) from fnt_pay_deposit '+
      'where fn_deposit_no=a.fn_deposit_no and fn_deposit_sts='''') as deposit_paid '+
      'from '+
      'fnt_head_deposit a '+
      'left join fnt_detail_deposit b '+
      'on(a.op_hn=b.op_hn and b.fn_deposit_no=a.fn_deposit_no) '+
      'where a.op_hn='+QtdStr(e_hn.Text, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' and a.fn_deposit_sts='''' ')+
      'group by a.fn_deposit_no ';

      cds_update.Data := cds_update.DataRequest(s);
      if not cds_update.IsEmpty then
      begin
        deposit_no := cds_update.FieldByName('fn_deposit_no').AsString;
        deposit_amt := cds_update.FieldByName('fn_deposit_total_amt').AsFloat;
        deposit_paid := cds_update.FieldByName('deposit_paid').AsFloat;
        if deposit_amt-deposit_paid>0 then
        begin
          e_deposit.Text := FormatFloat('#,##0.00', deposit_amt);
          e_deposit_paid.Text := FormatFloat('#,##0.00', deposit_paid);
          e_deposit_remain.Text := FormatFloat('#,##0.00', deposit_amt-deposit_paid);
        end;
      end
      else
      begin
        deposit_no:='';
      end;
      cds_update.Close;
      
      //InternalCal;
      pc_fincontrol.ActivePageIndex := 0;
      at_saveall.Enabled := true;
      b_group.Enabled := true;
      at_split_order.Enabled := false;

      //b_add.Focused;
      //try
      //  b_add.SetFocus;
      //finally
      //end;  
      if FNOPDKeepFrm.ShowModal=id_ok then
      begin
        Result := true;
      end
      else
      if FSum then
      begin
        Result := true;
      end
      else
        Result := FReturn;
      FNOPDKeepFrm.OnShow := OnFormShowXF;
      //FNOPDKeepFrm.FCanfocus := true;

    finally
      cds_finkeep.Close;
      cds_fnmpaydes.Close;
      cds_fnmDocType.Close;
      //FNOPDKeepFrm.Free;
    end;
  end;
end;

{procedure TFNOPDKeepFrm.GetBalanced(asgn_no_grp: string);
var
  KeepSQL: string;
begin
  KeepSQL := 'select * from fin_balanced where op_hn='+QtdStr(e_hn.Text, ' and op_vt_no=')+
             QtdStr(strtoint(e_vt_no.Text), ' and op_vt_date=')+QtdBDMY_WO_TIME(vt_date, ' ')+asgn_no_grp+
             ' order by op_vt_no, op_asgn_no';

  cds_finkeep.AfterScroll := nil;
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
end;
}

procedure TFNOPDKeepFrm.at_addExecute(Sender: TObject);
begin
  FinOPD_STS := fnoAdd;
  at_add.Enabled := false;
  at_edit.Enabled := false;
  at_del.Enabled := false;
  at_save.Enabled := true;
  at_cancel.Enabled := true;
  e_fn_des.Text := '';
  hbe_code.Text := '';  
  e_refferent.Value := strtoint(e_vt_no.Text);
  e_amt.Value := 0;
  e_discount.Value :=0;
  e_discount_type.ItemIndex := 0;
  e_charge.Value := 0;
  e_charge_type.ItemIndex := 0;
  e_amt_total.Value := 0;
  EnableControl(p_nevigator, 1);
  hbe_code.SetFocus;
end;

procedure TFNOPDKeepFrm.at_saveExecute(Sender: TObject);
var
  i: integer;
  DT: TDatetime;
begin
  if trim(hbe_code.Text)='' then
  begin
    exit;
  end;

  if e_amt.Value=0 then
  begin
    showmessage('ไม่สามารถบันทึกได้เพราะจำนวนเงินเท่ากับศูนย์');
    e_amt.SetFocus;
    exit;
  end;

  //DT := GetDateTimeFromServer(TSocketConnection(FDS.RemoteServer));
  DT := dm_master.GetDateTime;
  case FinOPD_STS of
    fnoAdd: begin
              cds_finkeep.Insert;
              cds_finkeep.FieldByName('fn_cd').AsString := hbe_code.Text;
              cds_finkeep.FieldByName('recno').AsInteger := 0;
              cds_finkeep.FieldByName('op_hn').AsString := e_hn.Text;

              cds_finkeep.FieldByName('fn_balanced').AsCurrency := e_amt.Value-Disc_amt+charge_amt;
              cds_finkeep.FieldByName('fn_trn_date').AsDateTime := DT;
              cds_finkeep.FieldByName('fn_trn_time').AsDateTime := DT;
              cds_finkeep.FieldByName('fn_desthi').AsString := e_fn_des.Text;
              cds_finkeep.FieldByName('fn_amt_pay').AsCurrency := e_amt.Value;
              cds_finkeep.FieldByName('fn_disc_amt_pay').AsCurrency := Disc_amt;
              cds_finkeep.FieldByName('fn_servchr_amt_pay').AsCurrency := charge_amt;
              //cds_finkeep.FieldByName('fn_disc_amt').AsCurrency := e_discount.Value;
              //cds_finkeep.FieldByName('fn_disc_type').AsString := e_discount_type.Text;
              //cds_finkeep.FieldByName('fn_servchr_amt').AsCurrency := e_charge.Value;
              //cds_finkeep.FieldByName('fn_servchr_type').AsString := e_charge_type.Text;
              cds_finkeep.FieldByName('pb_dep_des').AsString := user.pb_dep_des;
              cds_finkeep.FieldByName('pb_dep_cd').AsString := user.pb_dep_cd;
              cds_finkeep.FieldByName('op_asgn_no').AsString := cb_asgn_sts.Text;
              cds_finkeep.FieldByName('op_vt_no').AsString := e_vt_no.Text;
              cds_finkeep.FieldByName('op_asgn_date').AsDateTime :=  StrToDate(e_asgn_date.Text);
              cds_finkeep.FieldByName('op_vt_date').AsDateTime := StrToDate(e_vt_date.Text);
              //cds_finkeep.FieldByName('fn_trn_date').AsDateTime := DT;//GetDateTimeFromServer(TSocketConnection(FDS.RemoteServer));
              cds_finkeep.FieldByName('pb_now').AsDateTime := DT;//GetDateTimeFromServer(TSocketConnection(FDS.RemoteServer));

              {for i := 0 to cds_finkeep.FieldCount-1 do
              begin
                if cds_finkeep.Fields[i].Value = Null then
                begin
                  if (cds_finkeep.Fields[i].DataType=ftDateTime) or
                     (cds_finkeep.Fields[i].DataType=ftTimeStamp) then
                    cds_finkeep.Fields[i].AsInteger := 0;
                end;
              end;
              }
              cds_finkeep.Post;
            end;
  end;
  FinOPD_STS := fnoNone;
  DisableControl(p_nevigator, 1);
  at_add.Enabled := true;
  at_edit.Enabled := true;
  at_del.Enabled := true;
  at_save.Enabled := false;
  at_cancel.Enabled := false;
  b_add.SetFocus;
end;

procedure TFNOPDKeepFrm.e_amtExit(Sender: TObject);
//var
  //value1, value2: double;
begin
  charge_amt := 0;
  Disc_amt := 0;
  if e_charge_type.Text='%' then
  begin
    //value1 := ((e_amt.Value*e_charge.Value)/100);
    charge_amt := ((e_amt.Value*e_charge.Value)/100);
  end
  else
  begin
    charge_amt := e_charge.Value;
  end;

  if e_discount_type.Text='%' then
  begin
    Disc_amt := ((e_amt.Value*e_discount.Value)/100);
  end
  else
  begin
    Disc_amt := e_discount.Value;
  end;
  e_amt_total.Value := e_amt.Value+charge_amt-Disc_amt;
end;

procedure TFNOPDKeepFrm.at_cancelExecute(Sender: TObject);
begin
  FinOPD_STS := fnoNone;
  DisableControl(p_nevigator, 1);
  hbe_code.Text := '';
  e_refferent.Text := '';
  e_amt.Value := 0;
  e_discount.Value :=0;
  e_discount_type.ItemIndex := 0;
  e_charge.Value := 0;
  e_charge_type.ItemIndex := 0;
  e_amt_total.Value := 0;
  at_add.Enabled := true;
  at_edit.Enabled := true;
  at_del.Enabled := true;
  at_save.Enabled := false;
  at_cancel.Enabled := false;
end;

procedure TFNOPDKeepFrm.cds_finkeepCalcFields(DataSet: TDataSet);
var
  //value1, value2, value3: Currency;
  disc, charge, value3: double;
begin
  {disc := 0;
  charge := 0;
  value3 := 0;
  {if DataSet.FieldByName('fn_servchr_type').AsString='%' then
  begin
    value1 := ((DataSet.FieldByName('fn_amt').AsCurrency*DataSet.FieldByName('fn_servchr_amt').AsCurrency)/100);
  end
  else
  begin
    value1 := DataSet.FieldByName('fn_servchr_amt').AsCurrency;
  end;                                                       }
  //charge := DataSet.FieldByName('fn_servchr_amt').AsCurrency;

  {if DataSet.FieldByName('fn_disc_type').AsString='%' then
  begin
    value2 := ((DataSet.FieldByName('fn_amt').AsCurrency*DataSet.FieldByName('fn_disc_amt').AsCurrency)/100);
  end
  else
  begin
    value2 := DataSet.FieldByName('fn_disc_amt').AsCurrency;
  end;}
  //disc := DataSet.FieldByName('fn_disc_amt').AsCurrency;

  //if not DataSet.FieldByName('fn_paid').IsNull then
  //begin
  //  value3 := DataSet.FieldByName('fn_paid').AsCurrency;
  //end;

  //DataSet.FieldByName('cal_fn_disc_amt').AsCurrency := value2;
  //DataSet.FieldByName('cal_fn_servchr_amt').AsCurrency := value1;
  //DataSet.FieldByName('cal_fn_disc_total').AsCurrency := DataSet.FieldByName('fn_amt').AsCurrency+charge-disc-value3;
end;

procedure TFNOPDKeepFrm.InternalCal;
var
  amt, disc_amt, servchr_amt, paid: double;
  b: TBookmark;
begin
  if cds_finkeep.Active then
  begin
    try
      cds_finkeep.DisableControls;
      b := cds_finkeep.GetBookmark;
      cds_finkeep.First;
      amt := 0; disc_amt := 0; servchr_amt := 0; paid := 0;
      while not cds_finkeep.Eof do
      begin
        disc_amt := cds_finkeep.FieldByName('fn_disc_amt_pay').AsFloat+disc_amt;
        servchr_amt := cds_finkeep.FieldByName('fn_servchr_amt_pay').AsFloat+servchr_amt;
        amt := cds_finkeep.FieldByName('fn_amt_pay').AsFloat+amt;
        paid := cds_finkeep.FieldByName('fn_paid').AsFloat+paid;
        cds_finkeep.next;
      end;
    finally
      cds_finkeep.GotoBookmark(b);
      cds_finkeep.EnableControls;
    end;
    {e_total.Value := amt;
    e_total_charge.Value := servchr_amt;
    e_total_discount.Value := disc_amt;
    e_total_pay.Value := paid;}
    //ledp_pay.Caption := FormatCurr('#,##0.00', amt+servchr_amt-disc_amt-paid);
  end;
end;

procedure TFNOPDKeepFrm.cds_finkeepAfterPost(DataSet: TDataSet);
begin
  InternalCal;
end;

procedure TFNOPDKeepFrm.cds_finkeepAfterScroll(DataSet: TDataSet);
begin
  if cds_finkeep.IsEmpty then
    exit;
  {e_vt_no.Text := cds_finkeep.fieldbyname('fn_vt_no').AsString;
  e_asgn_no.Text := cds_finkeep.fieldbyname('fn_asgn_no').AsString;
  e_refferent.Value := cds_finkeep.fieldbyname('fn_vt_no').AsFloat;
  e_code.Text := cds_finkeep.fieldbyname('fn_cd').AsString;
  e_fn_des.Text := cds_finkeep.fieldbyname('fn_desthi').AsString;

  e_amt.Value := cds_finkeep.fieldbyname('fn_amt').AsFloat;
  e_charge.Value := cds_finkeep.fieldbyname('fn_servchr_amt').AsFloat;
  e_discount.Value := cds_finkeep.fieldbyname('fn_disc_amt').AsFloat;
  e_amt_total.Value := cds_finkeep.fieldbyname('cal_fn_disc_total').AsFloat;
  e_charge_type.ItemIndex := e_charge_type.Properties.Items.IndexOfName(cds_finkeep.fieldbyname('fn_servchr_type').AsString);
  e_discount_type.ItemIndex := e_discount_type.Properties.Items.IndexOfName(cds_finkeep.fieldbyname('fn_servchr_type').AsString);}
end;

procedure TFNOPDKeepFrm.at_saveallExecute(Sender: TObject);
var
  d: Double;
begin
  // Retired summery
  //g_mainDBTableView1.DataController.Summary.FooterSummaryTexts[0];
  //dm_master.cds_procedure.Locate('dd')
  //StrPas user.pb_cmp
  {d := dm_master.cds_procedure.DataRequest(VarArrayOf(['OUTPUT',
    'DB2ADMIN.FN_BALANCE_OPD', StrPas(user.pb_cmp), FDS.FieldByName('op_hn').AsString,
    FDS.FieldByName('op_vt_no').AsInteger, FDS.FieldByName('op_vt_date').AsDateTime,
    FDS.FieldByName('op_asgn_no').AsInteger, FDS.FieldByName('op_asgn_date').AsDateTime]));
  }
  //dm_master.cds_procedure.DataRequest(VarArrayOf(['NOOUTPUT',
  //  'DB2ADMIN.FN_BALANCE_OPD_FULL', StrPas(user.pb_cmp), FDS.FieldByName('op_hn').AsString,
  //  FDS.FieldByName('op_vt_no').AsInteger, FDS.FieldByName('op_vt_date').AsDateTime,
  //  FDS.FieldByName('op_asgn_no').AsInteger, FDS.FieldByName('op_asgn_date').AsDateTime]));
  //Label17.Caption := FloatToStr(d);
  //frmMessageWaiting.show;
  //frmMessageWaiting.Refresh;
  MessageWaiting;
  cds_fnsumkeep.DisableControls;
  try
    FSum := true;
    at_add.Enabled := false;
    Save2Server(cds_finkeep);
    GroupSum(FDS, cds_fnsumkeep, cds_paids, cmp_str);
  finally
    b_group.Enabled := false;
    at_split_order.Enabled := true;
    b_split_order.SetFocus;
    cds_fnsumkeep.EnableControls;
    at_tranfer.Enabled := false;
    //frmMessageWaiting.hide;
    MessageWaiting(false);
  end;
end;

function TFNOPDKeepFrm.Save2Server(ds: TClientDataSet): boolean;
var
  delta: TClientDataSet;
  InsertDS: TClientDataSet;
  S: string;
  DateNow: TDateTime;
begin
  delta := TClientDataSet.Create(self);
  InsertDS := TClientDataSet.Create(self);
  if ds.State<>dsBrowse then
    ds.Post;
  if ds.ChangeCount<=0 then
    exit;  
  delta.Data := ds.Delta;
  delta.First;
  InsertDS.RemoteServer := ds.RemoteServer;
  InsertDS.ProviderName := ds.ProviderName;
  //DateNow := GetDateTimeFromServer(TSocketConnection(ds.RemoteServer));
  DateNow := dm_master.getdatetime;
  try
    while not delta.Eof do
    begin
      case delta.UpdateStatus of
        usInserted: begin
                      DefaultPRT.BUSINESSUNIT := Get_BU_From_Dep_Opd(FDS.FieldByName('OP_HN').AsString, user.pb_cmp_cd, fds.FieldByName('OP_ASGN_NO').AsInteger,
                                                   fds.FieldByName('OP_ASGN_DATE').AsDateTime, dm_master.socket_conn);
                      S := 'insert into fnt_op_keep('+
                           'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
                           'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
                           'FN_CD, FN_AMT, '+//FN_DISC_PERC, '+
                           {'FN_DISC_TYPE,}' FN_DISC_AMT, '+
                           //'FN_SERVCHR_PERC, '+
                           'FN_SERVCHR_AMT, '+//FN_SERVCHR_TYPE, '+
                           'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW,PB_BU_CD) values ('+
                           QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdBDMY_WO_DATE(DateNow)+QtdBDMY_WO_TIME(FDS.FieldByName('op_vt_date'))+QtdStr(FDS.FieldByName('OP_VT_NO'))+
                           QtdBDMY_WO_TIME(fds.FieldByName('OP_ASGN_DATE'))+QtdStr(fds.FieldByName('OP_ASGN_NO'))+QtdStr(FDS.FieldByName('OP_HN'))+QtdStr(user.dft_dep_cd)+QtdStr(user.pb_cmp_cd)+
                           QtdStr(delta.FieldByName('fn_cd'))+QtdStr(delta.FieldByName('fn_amt_pay'))+
                           {QtdStr(delta.FieldByName('FN_DISC_TYPE'))+}QtdStr(delta.FieldByName('FN_DISC_AMT_PAY'))+
                           //QtdStr(DS.FieldByName('FN_SERVCHR_PERC'))+
                           QtdStr(delta.FieldByName('FN_SERVCHR_AMT_PAY'))+{QtdStr(delta.FieldByName('FN_SERVCHR_TYPE'))+}
                           QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+ QtdStr(DefaultPRT.BUSINESSUNIT, ')');
                      InsertDS.CommandText := S;
                      InsertDS.Execute;
                    end;
        {usInserted: begin
                      S := 'insert into fnt_op_keep('+
                           'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
                           'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
                           'FN_CD, FN_AMT, '+//FN_DISC_PERC, '+
                           'FN_DISC_TYPE, FN_DISC_AMT, '+
                           //'FN_SERVCHR_PERC, '+
                           'FN_SERVCHR_AMT, FN_SERVCHR_TYPE, '+
                           'PB_USER_CREATE, PB_USER_NOW) values ('+
                           QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdBDMY_WO_DATE(DateNow)+QtdBDMY_WO_TIME(FDS.FieldByName('op_vt_date'))+QtdStr(FDS.FieldByName('OP_VT_NO'))+
                           QtdBDMY_WO_TIME(fds.FieldByName('OP_ASGN_DATE'))+QtdStr(fds.FieldByName('OP_ASGN_NO'))+QtdStr(FDS.FieldByName('OP_HN'))+QtdStr(user.pb_cmp)+QtdStr(user.pb_cmp)+
                           QtdStr(delta.FieldByName('fn_cd'))+QtdStr(delta.FieldByName('fn_amt'))+
                           QtdStr(delta.FieldByName('FN_DISC_TYPE'))+QtdStr(delta.FieldByName('FN_DISC_AMT'))+
                           //QtdStr(DS.FieldByName('FN_SERVCHR_PERC'))+
                           QtdStr(delta.FieldByName('FN_SERVCHR_AMT'))+QtdStr(delta.FieldByName('FN_SERVCHR_TYPE'))+
                           QtdStr(user.pb_user)+QtdStr(user.pb_user, ')');
                      InsertDS.CommandText := S;
                      InsertDS.Execute;
                    end;}
      end;
      delta.Next;
    end;
  finally
    FreeAndNull(delta);
    FreeAndNull(InsertDS);
  end;
  GetBalanced(cds_finkeep, cmp_str, e_hn.Text, FDS.FieldByName('op_vt_no').AsInteger, FDS.FieldByName('op_vt_date').AsDateTime);
  //GetBalanced(cmp_str);
  //cds_finkeep.Close;
  //cds_finkeep.Open;
end;

{procedure TFNOPDKeepFrm.GroupSum(asgn_no_grp: string);
var
  S: string;
  i: integer;
  d: Double;
begin
  S := 'select * from fin_total where op_hn='+QtdStr(e_hn.Text, ' and op_vt_no=')+
      QtdStr(strtoint(e_vt_no.Text), ' and op_vt_date=')+QtdBDMY_WO_TIME(vt_date, ' ')+asgn_no_grp;

  cds_fnsumkeep.Filtered := false;
  cds_fnsumkeep.CommandText := S;
  cds_fnsumkeep.Data := cds_fnsumkeep.DataRequest(cds_fnsumkeep.CommandText);

  S := 'select * from fin_balance where op_hn='+
      QtdStr(e_hn.Text, ' and op_vt_no=')+
      QtdStr(strtoint(e_vt_no.Text), ' and op_vt_date=')+
      QtdBDMY_WO_TIME(vt_date, ' ')+asgn_no_grp;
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

end;}

function TFNOPDKeepFrm.Save2ServerRecept: boolean;
var
  delta: TClientDataSet;
  InsertDS: TClientDataSet;
  S, yy: string;
  year, count: integer;
  DateNow: TDateTime;
begin
  //UpdateStatus;
  InsertDS := TClientDataSet.Create(self);
  try
    //DateNow := GetDateTimeFromServer(TSocketConnection(fds.RemoteServer));
    DateNow := dm_master.GetDateTime;

    InsertDS.RemoteServer := fds.RemoteServer;
    InsertDS.ProviderName := 'dsp_genno';
    s := widestring(InsertDS.DataRequest('1;INVT'));
    s := trim(s);
    year  := strtoint(copy(s, 1, 4));
    count := strtoint(copy(s, 5, length(s)));
    s := inttostr(year)+Generate(count, 6);

    //cds_fnmpaydes.Locate('fn_paid_des', cb_fnmpaydes.Text, [loPartialKey]);
    //cds_fnmdoctype.Locate('fn_doc_des', cb_fnmdoctype.Text, [loPartialKey]);

    InsertDS.Close;
    InsertDS.ProviderName := fds.ProviderName;
    InsertDS.CommandText := 'insert into fnt_recept_head('+
      'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, '+
      'OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, '+
      'FN_PAY_CD, PB_USER_CREATE, PB_USER_NOW)values('+
      QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdStr(s)+ QtdStr(cds_fnmdoctype.FieldByName('fn_doc_type'))+QtdStr(fds.fieldbyname('op_hn'))+
      QtdStr(fds.fieldbyname('OP_VT_DATE'))+QtdStr(fds.fieldbyname('OP_VT_NO'))+QtdStr(fds.fieldbyname('OP_ASGN_DATE'))+QtdStr(fds.fieldbyname('OP_ASGN_NO'))+'''PAY'','+
      QtdStr(fds.fieldbyname('FN_PAY_CD'))+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
    InsertDS.Execute;
    cds_fnsumkeep.DisableControls;
    try
      cds_fnsumkeep.First;
      while not cds_fnsumkeep.Eof do
      begin
        InsertDS.CommandText := 'insert into fnt_recept_detail('+
        'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
        'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
        'PB_USER_CREATE, PB_USER_NOW)values('+
        QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdStr(s)+QtdStr(cds_fnmdoctype.FieldByName('fn_doc_type'))+ QtdStr(cds_fnsumkeep.fieldbyname('FN_CD'))+
        QtdStr(cds_fnsumkeep.fieldbyname('fn_amt_total'))+QtdStr(cds_fnsumkeep.fieldbyname('fn_disc_total'))+QtdStr(cds_fnsumkeep.fieldbyname('fn_servchr_total'))+
        QtdStr(user.pb_user_cd)+QtdStr(user.pb_cmp_cd, ')');
        InsertDS.Execute;
        cds_fnsumkeep.Next;
      end;
      {
      InsertDS.CommandText := 'insert into fnt_recept_head('+
      'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, '+
      'OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, '+
      'FN_PAY_CD, PB_USER_CREATE, PB_USER_NOW)values('+
      QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(s)+ '''1'', '+ QtdStr(fds.fieldbyname('op_hn'))+
      QtdStr(fds.fieldbyname('OP_VT_DATE'))+QtdStr(fds.fieldbyname('OP_VT_NO'))+QtdStr(fds.fieldbyname('OP_ASGN_DATE'))+QtdStr(fds.fieldbyname('OP_ASGN_NO'))+'''PAY'','+
      QtdStr(fds.fieldbyname('FN_PAY_CD'))+QtdStr(user.pb_user)+QtdStr(user.pb_user, ')');
      InsertDS.Execute;
      }

    finally
      cds_fnsumkeep.EnableControls;
    end;
    //if cb_preview.Checked then
      //dm_finopd.OPDDocPrint(s);
    Result := true;  
  finally
    InsertDS.Free;
  end;
end;

procedure TFNOPDKeepFrm.at_reportExecute(Sender: TObject);
begin
  if Save2ServerRecept then
  begin
    ModalResult := mrOk;
  end;
end;

procedure TFNOPDKeepFrm.UpdateStatus;
var
  cds_update: TClientDataSet;
begin
  cds_update := TClientDataSet.Create(self);
  cds_update.RemoteServer := FDS.RemoteServer;
  cds_update.ProviderName := FDS.ProviderName;
  try
    if FGroup then
    begin
      cds_update.CommandText := 'update opt_assign set op_asgn_sts=''PAY'' where op_hn='+QtdStr(e_hn.Text, ' and op_vt_no=')+
                    QtdStr(strtoint(e_vt_no.Text), ' and op_vt_date=')+QtdBDMY_WO_TIME(vt_date, '');
      cds_update.Execute;
    end
    else
    begin
      cds_update.CommandText := 'update opt_assign set op_asgn_sts=''PAY'' where op_hn='+QtdStr(e_hn.Text, ' and op_vt_no=')+
      QtdStr(strtoint(e_vt_no.Text), ' and op_asgn_no=')+QtdStr(strtoint(e_asgn_no.Text), ' and op_vt_date=')+QtdBDMY_WO_TIME(vt_date, '');
      cds_update.Execute;
    end;
  finally
    cds_update.free;
  end;
end;

{function TFNOPDKeepFrm.Save2ServerSplit(CallBackSheet: TcxSpreadSheetBook): boolen;
var
  delta: TClientDataSet;
  InsertDS: TClientDataSet;
  S, yy: string;
  year, count: integer;
  DateNow: TDateTime;
begin
  UpdateStatus;
  InsertDS := TClientDataSet.Create(application);
  try
    DateNow := GetDateTimeFromServer(TSocketConnection(fds.RemoteServer));

    InsertDS.RemoteServer := fds.RemoteServer;
    InsertDS.ProviderName := 'dsp_genno';    
    s := widestring(InsertDS.DataRequest('1;INVT'));
    year  := strtoint(copy(s, 1, 4));
    count := strtoint(copy(s, 5, length(s)));
    s := inttostr(year)+Generate(count, 6);

    cds_fnmpaydes.Locate('fn_paid_des', cb_fnmpaydes.Text, [loPartialKey]);
    cds_fnmdoctype.Locate('fn_doc_des', cb_fnmdoctype.Text, [loPartialKey]);

    InsertDS.Close;
    InsertDS.ProviderName := fds.ProviderName;
    InsertDS.CommandText := 'insert into fnt_recept_head('+
      'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, '+
      'OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, '+
      'FN_PAY_CD, PB_USER_CREATE, PB_USER_NOW)values('+
      QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(s)+ QtdStr(cds_fnmdoctype.FieldByName('fn_doc_type'))+QtdStr(fds.fieldbyname('op_hn'))+
      QtdStr(fds.fieldbyname('OP_VT_DATE'))+QtdStr(fds.fieldbyname('OP_VT_NO'))+QtdStr(fds.fieldbyname('OP_ASGN_DATE'))+QtdStr(fds.fieldbyname('OP_ASGN_NO'))+'''PAY'','+
      QtdStr(fds.fieldbyname('FN_PAY_CD'))+QtdStr(user.pb_user)+QtdStr(user.pb_user, ')');
    InsertDS.Execute;
    cds_fnsumkeep.DisableControls;

    

    {try
      cds_fnsumkeep.First;
      while not cds_fnsumkeep.Eof do
      begin
        InsertDS.CommandText := 'insert into fnt_recept_detail('+
        'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
        'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
        'PB_USER_CREATE, PB_USER_NOW)values('+
        QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(s)+QtdStr(cds_fnmdoctype.FieldByName('fn_doc_type'))+ QtdStr(cds_fnsumkeep.fieldbyname('FN_CD'))+
        QtdStr(cds_fnsumkeep.fieldbyname('fn_amt_total'))+QtdStr(cds_fnsumkeep.fieldbyname('fn_disc_total'))+QtdStr(cds_fnsumkeep.fieldbyname('fn_servchr_total'))+
        QtdStr(user.pb_user)+QtdStr(user.pb_cmp, ')');
        InsertDS.Execute;
        cds_fnsumkeep.Next;
      end;
    finally
      cds_fnsumkeep.EnableControls;
    end;}
    {if cb_preview.Checked then
      dm_finopd.OPDDocPrint(s);
    Result := true;
  finally
    InsertDS.Free;
  end;
end;  }

procedure TFNOPDKeepFrm.AddDel;
begin
  //cds_finkeep.First;
  cds_finkeep.DisableControls;
  {
  if cds_arrear.Active then
  begin
    cds_arrear.First;
    while not cds_arrear.Eof do
    begin
      //if cds_finkeep.Locate('fn_cd', cds_arrear.fieldbyname('fn_cd').AsString, [loCaseInsensitive]) then
      cds_finkeep.Filtered := false;
      cds_finkeep.First;
      cds_finkeep.Filter := 'fn_cd='''+cds_arrear.fieldbyname('fn_cd').AsString+'''';
      cds_finkeep.Filtered := true;
      if not cds_finkeep.IsEmpty then
      begin
        cds_finkeep.Edit;
        cds_finkeep.FieldByName('fn_amt').AsCurrency := cds_finkeep.FieldByName('fn_amt').AsCurrency+
            cds_arrear.FieldByName('fn_paid_amt').AsCurrency;

        cds_finkeep.FieldByName('fn_disc_amt').AsCurrency := cds_finkeep.FieldByName('fn_disc_amt').AsCurrency+
            cds_arrear.FieldByName('fn_disc_amt').AsCurrency;
        cds_finkeep.FieldByName('fn_servchr_amt').AsCurrency := cds_finkeep.FieldByName('fn_servchr_amt').AsCurrency+
            cds_arrear.FieldByName('fn_servchr_amt').AsCurrency;
        cds_finkeep.post;
      end;
      //cds_finkeep.Filtered := false;

      cds_arrear.Next;
    end;
  end;
  }
  //cds_finkeep.Filter := 'FN_CD=''110104''';
  //cds_finkeep.Filtered := true;

  if cds_paid.Active then
  begin
    cds_paid.First;
    while not cds_paid.Eof do
    begin
      //if cds_finkeep.Locate('fn_cd', cds_paid.fieldbyname('fn_cd').AsString, [loCaseInsensitive]) then
      cds_finkeep.Filtered := false;
      cds_finkeep.First;
      cds_finkeep.Filter := 'FN_CD='''+cds_paid.fieldbyname('fn_cd').AsString+'''';
      cds_finkeep.Filtered := true;
      if cds_finkeep.RecNo > 0 then
      begin
        cds_finkeep.Edit;
        cds_finkeep.FieldByName('fn_amt').AsCurrency := cds_finkeep.FieldByName('fn_amt').AsCurrency-
            cds_paid.FieldByName('fn_paid_amt').AsCurrency;
        cds_finkeep.FieldByName('fn_disc_amt').AsCurrency := cds_finkeep.FieldByName('fn_disc_amt').AsCurrency-
            cds_paid.FieldByName('fn_disc_amt').AsCurrency;
        cds_finkeep.FieldByName('fn_servchr_amt').AsCurrency := cds_finkeep.FieldByName('fn_servchr_amt').AsCurrency-
            cds_paid.FieldByName('fn_servchr_amt').AsCurrency;
        cds_finkeep.Post;
      end;
      //cds_finkeep.Filtered := false;
      cds_paid.Next;
    end;
  end;
  
  cds_finkeep.Filtered := false;
  cds_finkeep.First;
  cds_finkeep.EnableControls;

end;

procedure TFNOPDKeepFrm.AddDel1;
begin
  cds_fnsumkeep.DisableControls;

  {S := 'select a.fn_cd, b.fn_desthi, sum(a.fn_amt) as fn_amt_total, '+
       'sum(case when a.fn_disc_type=''%'' then (a.fn_amt*a.fn_disc_amt/100) else (a.fn_disc_amt) end) as fn_disc_total, '+
       'sum(case when a.fn_servchr_type=''%'' then (a.fn_amt*a.fn_servchr_amt/100) else (a.fn_servchr_amt) end) as fn_servchr_total, '+
       '(sum(a.fn_amt)-sum(case when a.fn_disc_type=''%'' then (a.fn_amt*a.fn_disc_amt/100) else (a.fn_disc_amt) end)+sum(case when a.fn_servchr_type=''%'' then (a.fn_amt*a.fn_servchr_amt/100) else (a.fn_servchr_amt) end)) as total_pay, '+
       'sum(fn_pay_amt) as fn_pay_amt_total, sum(fn_paid_amt) as fn_paid_total '+
       'from fnt_op_keep a '+
       'left join fnm_code b on(b.fn_cd=a.fn_cd) ';
  }
  if cds_paid.Active then
  begin
    cds_paid.First;
    while not cds_paid.Eof do
    begin
      //if cds_finkeep.Locate('fn_cd', cds_paid.fieldbyname('fn_cd').AsString, [loCaseInsensitive]) then
      cds_fnsumkeep.Filtered := false;
      cds_fnsumkeep.First;
      cds_fnsumkeep.Filter := 'FN_CD='''+cds_paid.fieldbyname('fn_cd').AsString+'''';
      cds_fnsumkeep.Filtered := true;
      if cds_fnsumkeep.RecNo > 0 then
      begin
        cds_fnsumkeep.Edit;
        cds_fnsumkeep.FieldByName('fn_amt_total').AsCurrency := cds_fnsumkeep.FieldByName('fn_amt_total').AsCurrency-
            cds_paid.FieldByName('fn_paid_amt').AsCurrency;
        cds_fnsumkeep.FieldByName('fn_disc_total').AsCurrency := cds_fnsumkeep.FieldByName('fn_disc_total').AsCurrency-
            cds_paid.FieldByName('fn_disc_amt').AsCurrency;
        cds_fnsumkeep.FieldByName('fn_servchr_total').AsCurrency := cds_fnsumkeep.FieldByName('fn_servchr_total').AsCurrency-
            cds_paid.FieldByName('fn_servchr_amt').AsCurrency;
        cds_fnsumkeep.Post;
      end;
      //cds_finkeep.Filtered := false;
      cds_paid.Next;
    end;
    cds_fnsumkeep.Filter := 'fn_amt_total>0';
    cds_fnsumkeep.Filtered := true;
  end;

  //cds_fnsumkeep.Filtered := false;
  cds_fnsumkeep.First;
  cds_fnsumkeep.EnableControls;
end;

procedure TFNOPDKeepFrm.cb_asgn_stsPropertiesChange(Sender: TObject);
begin
  e_asgn_date.ItemIndex := cb_asgn_sts.ItemIndex;
  e_asgn_no.ItemIndex := cb_asgn_sts.ItemIndex;
  e_pay.ItemIndex := cb_asgn_sts.ItemIndex;
end;

procedure TFNOPDKeepFrm.cb_asgn_stsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       cb_asgn_sts.SetFocus;
                     end;
        end;
end;

procedure TFNOPDKeepFrm.at_split_orderExecute(Sender: TObject);
begin
  {if FinOerderRigthExec(cds_fnsumkeep, cds_finkeep, e_hn.Text, cmp_str, Fgroup, FN_Assign, e_name.Text) then
  begin
    ModalResult := id_ok;
  end;}

  if FinOrderRigthExec(cds_fnsumkeep, cds_finkeep, e_hn.Text, cmp_str, Fgroup, FN_Assign, e_name.Text, FOptimize) then
  begin
    ModalResult := id_ok;
  end;
end;

procedure TFNOPDKeepFrm.e_amtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       b_save.SetFocus;
                       at_save.Execute;
                       b_add.SetFocus;
                     end;
        end;

end;

procedure TFNOPDKeepFrm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  A: Word;
begin
  if cds_finkeep.ChangeCount>0 then
  begin
    A := MessageDlg('คุณต้องการบันทึกหรือไม่', mtWarning, [mbNo,mbOK,mbCancel], 0);
    case A of
      id_ok: begin
               Save2Server(cds_finkeep);
               CanClose := true;
               FReturn := true;
             end;  
      id_cancel: begin
                   CanClose := false;
                 end;
      else begin
             CanClose := true;
             FReturn := false;
           end;                   
    end;  
  end;
end;

procedure TFNOPDKeepFrm.g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems0GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
begin
  e_total_amt.Text := AText;
  ledp_pay.Caption := AText;
end;

procedure TFNOPDKeepFrm.g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems2GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
begin
  e_total_charge.text := AText;
end;

procedure TFNOPDKeepFrm.g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
begin
  e_total_discount.text := AText;
end;

procedure TFNOPDKeepFrm.g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems4GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
begin
  e_total.text := AText;
end;

procedure TFNOPDKeepFrm.g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
begin
  e_total_paid.Text := AText;
end;

procedure TFNOPDKeepFrm.b_add50Click(Sender: TObject);
begin
  FinOPD_STS := fnoAdd;
  //hbe_code.Text := DefaultNurse.Nurse_cd;
  hbe_code.Text := '111200';
  e_amt.Value := 50;
  at_saveExecute(nil);
end;

procedure TFNOPDKeepFrm.at_contentExecute(Sender: TObject);
begin
  FContent.Execute;
end;

procedure TFNOPDKeepFrm.at_tranferExecute(Sender: TObject);
begin
  if FOPDTOIPD.Enabled then
  begin
    at_saveall.Execute;
    FOPDTOIPD.Execute;
    ModalResult := ID_CANCEL;
  end;  
end;

procedure TFNOPDKeepFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  cds_fnsumkeep.Close;
end;

procedure TFNOPDKeepFrm.OnFormShowXF(Sender: TObject);
begin
  b_add.SetFocus;
end;

end.
