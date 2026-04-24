unit IPDKeepFrmUnit;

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
  ppBands, ppCache, cxSSheet, Grids, DBGrids, RzBorder, siComp, HisComboBox,
  CommonDll, CommonDllClient, cxLookAndFeels, dxSkinsCore, dxSkinBlack,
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
  cxNavigator;

type
  TFinIPDSTS = (fnoSave, fnoEdit, fnoAdd, fnoNone);
  TFNIPDKeepFrm = class(TForm)
    cds_finkeep: TClientDataSet;
    ds_finkeep: TDataSource;
    cds_finkeepfn_cd: TStringField;
    cds_finkeepfn_desthi: TStringField;
    cds_finkeeppb_now: TDateTimeField;
    cds_finkeepfn_amt: TCurrencyField;
    cds_finkeepfn_disc_amt: TCurrencyField;
    cds_finkeeppb_dep_des: TStringField;
    cds_finkeeppb_dep_cd: TStringField;
    cds_finkeepdr_cd: TStringField;
    cds_finkeepdr_des: TStringField;
    cds_finkeepdf_cd: TStringField;
    cds_finkeepdf_des: TStringField;
    ac_finkeep: TActionList;
    at_add: TAction;
    at_edit: TAction;
    at_del: TAction;
    at_save: TAction;
    at_cancel: TAction;
    cds_search: TClientDataSet;
    cds_finkeepfn_servchr_amt: TCurrencyField;
    at_saveall: TAction;
    cds_fnsumkeep: TClientDataSet;
    ds_fnsumkeep: TDataSource;
    cds_fnsumkeepfn_cd: TStringField;
    cds_fnsumkeepfn_desthi: TStringField;
    cds_fnsumkeeptotal_pay: TCurrencyField;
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
    b_del: TcxButton;
    b_edit: TcxButton;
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
    tv_pb_now: TcxGridDBColumn;
    tv_fn_amt: TcxGridDBColumn;
    tv_fn_disc_amt: TcxGridDBColumn;
    tv_fn_disc_type: TcxGridDBColumn;
    tv_fn_servchr_amt: TcxGridDBColumn;
    tv_fn_servchr_type: TcxGridDBColumn;
    tv_fn_belanced: TcxGridDBColumn;
    tv_pb_dep_des: TcxGridDBColumn;
    tv_op_asgn_no: TcxGridDBColumn;
    tv_op_vt_no: TcxGridDBColumn;
    tv_dr_des: TcxGridDBColumn;
    tv_df_des: TcxGridDBColumn;
    g_mainLevel1: TcxGridLevel;
    p_total: TPanel;
    Bevel5: TBevel;
    Bevel3: TBevel;
    Bevel2: TBevel;
    Label4: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label10: TLabel;
    e_deposit: TcxCurrencyEdit;
    e_deposit_paid: TcxCurrencyEdit;
    e_deposit_remain: TcxCurrencyEdit;
    cxSplitter1: TcxSplitter;
    cxPageControl3: TcxPageControl;
    p_general: TcxTabSheet;
    Label15: TLabel;
    Label16: TLabel;
    Label22: TLabel;
    Label13: TLabel;
    e_hn: TcxTextEdit;
    e_name: TcxTextEdit;
    e_local_hn: TcxTextEdit;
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
    tv_fn_amt_total1: TcxGridDBColumn;
    tv_fn_disc_total1: TcxGridDBColumn;
    tv_fn_servchr_total1: TcxGridDBColumn;
    tv_total_pay1: TcxGridDBColumn;
    tv_fn_pay_amt_total1: TcxGridDBColumn;
    tv_fn_paid_total1: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxSplitter3: TcxSplitter;
    cds_fnmpaydes: TClientDataSet;
    cds_fnmDocType: TClientDataSet;
    b_split_order: TcxButton;
    at_split_order: TAction;
    g_mainDBTableView1Column1: TcxGridDBColumn;
    g_mainDBTableView1Column2: TcxGridDBColumn;
    b_exit: TcxButton;
    cds_arrear: TClientDataSet;
    cds_paid: TClientDataSet;
    Memo1: TMemo;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label40: TLabel;
    cds_finkeepfn_paid: TCurrencyField;
    tv_fn_paid: TcxGridDBColumn;
    cds_paids: TClientDataSet;
    e_an: TcxTextEdit;
    Label41: TLabel;
    cds_finkeepip_an: TStringField;
    DataSource1: TDataSource;
    ledp_pay: TRzLEDDisplay;
    siLang1: TsiLang;
    cds_fnsumkeepip_an: TStringField;
    cds_fnsumkeepop_hn: TStringField;
    cds_finkeepop_hn: TStringField;
    cds_finkeepfn_balanced: TCurrencyField;
    hbe_code: THisButtonEdit;
    cxButton1: TcxButton;
    at_content: TAction;
    e_rigth: TcxTextEdit;
    cds_finkeepfn_trn_date: TDateField;
    Label1: TLabel;
    Label2: TLabel;
    e_total: TcxTextEdit;
    e_total_charge: TcxTextEdit;
    e_total_discount: TcxTextEdit;
    e_total_paid: TcxTextEdit;
    e_total_amt: TcxTextEdit;
    cds_finkeepfn_trn_time: TTimeField;
    cds_finkeeprecno: TFloatField;
    procedure at_addExecute(Sender: TObject);
    procedure at_editExecute(Sender: TObject);
    procedure at_saveExecute(Sender: TObject);
    procedure e_amtExit(Sender: TObject);
    procedure at_cancelExecute(Sender: TObject);
    procedure cds_finkeepAfterPost(DataSet: TDataSet);
    procedure cds_finkeepAfterScroll(DataSet: TDataSet);
    procedure at_saveallExecute(Sender: TObject);
    procedure at_reportExecute(Sender: TObject);
    procedure e_amtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure at_contentExecute(Sender: TObject);
    procedure at_split_orderExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems0GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems2GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems4GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems6GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure OnFormShowXF(Sender: TObject);
  public
    { Public declarations }
    charge_amt, Disc_amt: double;
    cmp_str: string;
    FinIPD_STS: TFinIPDSTS;
    FDS: TClientDataSet;
    FGroup, FPartial: boolean;
    //KeepSQL: string;
    FReturn: boolean;
    FSum: boolean;
    fvt_no, fasg_no: integer;
    fvt_date, fasg_date: TDateTime;
    Fasgn_list: TStringList;
    procedure InternalCal;
    procedure AddDel;
    procedure AddDel1;
    procedure GroupSum;
    function Save2Server(ds: TClientDataSet): boolean;
    function Save2ServerRecept: boolean;
    //function Save2ServerSplit(CallBackSheet: TcxSpreadSheetBook): boolen;
    procedure UpdateStatus;
    //procedure GetAddCondition;
    //procedure e_codePropertiesChange(Sender: TObject);
  end;

function FNIPDKeepExec(DS: TClientDataSet; vt_no, asg_no:integer; vt_date, asg_date: TDateTime): boolean;

var
  FNKeepFrm: TFNIPDKeepFrm;

implementation

uses DMFinIPDUnit, FinIPDOrderRigthUnit, dmMasterUnit;

{$R *.dfm}

function FNIPDKeepExec(DS: TClientDataSet; vt_no, asg_no: integer; vt_date, asg_date: TDateTime): boolean;
var
  //FNKeepFrm: TFNIPDKeepFrm;
  cds_asgn : TClientDataSet;
  i: integer;
begin
  Result := false;
  if FNKeepFrm=nil then
    FNKeepFrm := TFNIPDKeepFrm.Create(Application);
  with FNKeepFrm do
  begin
    FReturn := false;
    try
      fvt_no := vt_no;
      fasg_no := asg_no;
      fvt_date := vt_date;
      fasg_date := asg_date;
      //FGroup := group;
      //FPartial := Partial;
      //at_saveall.Enabled := true;
      //at_split_order.Enabled := false;
      cds_fnsumkeep.Close;
      at_add.Enabled := true;
      at_cancel.Enabled := false;
      at_save.Enabled := false;
      at_saveall.Enabled := true;
      at_split_order.Enabled := false;
      at_content.Enabled := true;
      //b_add.SetFocus;

      cds_finkeep.Close;
      cds_search.Close;
      cds_fnsumkeep.close;
      cds_paids.close;
      cds_fnmpaydes.Close;

      cds_finkeep.AfterScroll := nil;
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
      FDS := ds;
      FSum := false;
      e_deposit.Value := ds.FieldByName('FN_DEPOSIT_AMT').AsCurrency;
      e_deposit_paid.Value := ds.FieldByName('FN_PAID_DEPOSIT').AsCurrency;
      e_deposit_remain.Value := ds.FieldByName('cal_fn_deposit_remain').AsCurrency;
      e_hn.Text := ds.FieldByName('op_hn').AsString;
      e_an.Text := ds.FieldByName('ip_an').AsString;
      e_name.Text := ds.FieldByName('ptname').AsString;
      e_local_hn.Text := ds.FieldByName('op_hn_local').AsString;
      FSum := true;
      e_rigth.Text :=  ds.FieldByName('fn_pay_des').AsString;
      
      GetBalanced(cds_finkeep, e_an.Text, user.pb_cmp_cd);
      
      cds_finkeep.AfterScroll := cds_finkeepAfterScroll;
      at_cancel.Execute;
      InternalCal;
      pc_fincontrol.ActivePageIndex := 0;
      cds_fnmpaydes.CloneCursor(dm_master.cds_fnm_paydes, true);
      //cds_fnmpaydes.CommandText := 'select * from fnm_paydes order by fn_paid_cd';
      //cds_fnmpaydes.Open;
      at_saveall.Enabled := true;
      b_group.Enabled := true;
      at_split_order.Enabled := false;
      //b_add.Focused;
      //try
      //  b_add.SetFocus;
      //finally
      //end;


      DefaultPRT.BUSINESSUNIT := Get_BU_From_Dep_Ipd(ds.FieldByName('OP_HN').AsString, ds.FieldByName('ip_an').AsString,
                                                        user.pb_cmp_cd, fasg_no, fasg_date, dm_master.socket_conn);
      if ShowModal=id_ok then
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
      FNKeepFrm.OnShow := OnFormShowXF;
    finally
      //Fasgn_list.Free;
      cds_fnmpaydes.Close;
      cds_fnmDocType.Close;
      //FNKeepFrm.Free;
    end;
  end;
end;

{procedure TFNIPDKeepFrm.GetAddCondition;
var
  KeepSQL: string;
begin

  KeepSQL := 'select '+
             'a.ip_an, '+
             '(select (case when sum(fn_pay) is null then 0.00 else sum(fn_pay) end) from fnt_recept_detail_ipd where ref_rec_no=a.recno and fn_sts='''') as fn_paid, '+
             'b.fn_cd, b.fn_desthi, c.fn_expgrp1_des, a.fn_trn_date, a.recno, '+
             'c.fn_expgrp1_cd, c.fn_expgrp1_des, a.pb_now, a.fn_amt, '+
             'a.fn_disc_amt, a.fn_disc_type, a.pb_dep_cd, d.pb_dep_des, a.op_asgn_no, a.op_asgn_date, a.op_vt_date, '+
             'a.op_vt_no, a.dr_cd, (f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as dr_des, e.df_cd, e.df_des, '+
             'd.pb_dep_cd, d.pb_dep_des, a.fn_servchr_amt, a.fn_servchr_type, '+
             'from fnt_ip_keep a '+
             'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
             'left join fnm_expend_grp1 c on(c.fn_expgrp1_cd=b.fn_expgrp1_cd) '+
             'left join pbm_depart d on(d.pb_dep_cd=a.pb_dep_cd and d.pb_dep_cmp_cd='+QtdStr(user.pb_cmp, ') ')+
             'left join emm_employee f on(f.em_cd=a.dr_cd and f.em_cmp_cd='+QtdStr(user.pb_cmp, ' and f.em_type=''D'') ')+
             'left join dfm_code e on(e.df_cd=a.df_cd) ';
  KeepSQL := KeepSQL+'where a.pb_cmp_cd='''+
             FDS.FieldByName('pb_cmp_cd').AsString+
             ''' and a.ip_an='''+e_an.Text+''' '+
             'order by a.ip_an';
  cds_finkeep.AfterScroll := nil;
  cds_finkeep.CommandText := KeepSQL;
  cds_finkeep.Data := cds_finkeep.DataRequest(cds_finkeep.CommandText);
  cds_finkeep.First;
end;}

procedure TFNIPDKeepFrm.at_addExecute(Sender: TObject);
begin
  FinIPD_STS := fnoAdd;
  at_add.Enabled := false;
  at_edit.Enabled := false;
  at_del.Enabled := false;
  at_save.Enabled := true;
  at_cancel.Enabled := true;
  e_fn_des.Text := '';
  hbe_code.Text := '';
  e_amt.Value := 0;
  e_discount.Value :=0;
  e_discount_type.ItemIndex := 0;
  e_charge.Value := 0;
  e_charge_type.ItemIndex := 0;
  e_amt_total.Value := 0;
  EnableControl(p_nevigator, 1);
  hbe_code.SetFocus;
end;

procedure TFNIPDKeepFrm.at_editExecute(Sender: TObject);
begin
  FinIPD_STS := fnoEdit;
  at_add.Enabled := false;
  at_edit.Enabled := false;
  at_del.Enabled := false;
  at_save.Enabled := true;
  at_cancel.Enabled := true;
  EnableControl(p_nevigator, 1);
  hbe_code.SetFocus;
end;

procedure TFNIPDKeepFrm.at_saveExecute(Sender: TObject);
var
  DT: TDateTime;
begin
  if e_amt.Value=0 then
  begin
    showmessage('ไม่สามารถบันทึกได้เพราะจำนวนเงินเท่ากับศูนย์');
    e_amt.SetFocus;
    exit;
  end;
  DT := dm_master.GetDateTime;
  case FinIPD_STS of
    fnoAdd: begin
              cds_finkeep.Insert;
              cds_finkeep.FieldByName('ip_an').AsString := e_an.Text;
              cds_finkeep.FieldByName('fn_cd').AsString := hbe_code.Text;
              cds_finkeep.FieldByName('recno').AsString := '0';
              cds_finkeep.FieldByName('op_hn').AsString := e_hn.Text;
              cds_finkeep.FieldByName('fn_balanced').AsCurrency := e_amt.Value-Disc_amt+charge_amt;
              cds_finkeep.FieldByName('fn_desthi').AsString := e_fn_des.Text;
              cds_finkeep.FieldByName('fn_amt_pay').AsCurrency := e_amt.Value;
              cds_finkeep.FieldByName('fn_disc_amt_pay').AsCurrency := Disc_amt;
              cds_finkeep.FieldByName('fn_servchr_amt_pay').AsCurrency := charge_amt;
              cds_finkeep.FieldByName('pb_dep_des').AsString := user.pb_dep_des;
              cds_finkeep.FieldByName('pb_dep_cd').AsString := user.dft_dep_cd;
              cds_finkeep.FieldByName('fn_paid').AsCurrency := 0;

              //cds_finkeep.FieldByName('op_asgn_no').AsInteger := FDS.FieldByName('op_asgn_no').AsInteger; //cb_asgn_sts.Text;
              //cds_finkeep.FieldByName('op_vt_no').AsInteger := FDS.FieldByName('op_vt_no').AsInteger;//e_vt_no.Text;
              //cds_finkeep.FieldByName('op_asgn_date').AsDateTime := FDS.FieldByName('op_asgn_date').AsDateTime; //StrToDate(e_asgn_date.Text);
              //cds_finkeep.FieldByName('op_vt_date').AsDateTime := FDS.FieldByName('op_vt_date').AsDateTime;//StrToDate(e_vt_date.Text);

              cds_finkeep.FieldByName('fn_trn_date').AsDateTime := DT;
              cds_finkeep.FieldByName('fn_trn_time').AsCurrency := DT;
              //cds_finkeep.FieldByName('fn_trn_date').AsDateTime := DT;
              //cds_finkeep.FieldByName('fn_trn_date').AsDateTime := GetDateTimeFromServer(TSocketConnection(FDS.RemoteServer));
              cds_finkeep.Post;
            end;
  end;
  FinIPD_STS := fnoNone;
  DisableControl(p_nevigator, 1);
  at_add.Enabled := true;
  at_edit.Enabled := true;
  at_del.Enabled := true;
  at_save.Enabled := false;
  at_cancel.Enabled := false;
  b_add.SetFocus;
end;

procedure TFNIPDKeepFrm.e_amtExit(Sender: TObject);
{var
  value1, value2: double;}
begin
  {value1 := 0;
  value2 := 0;
  if e_charge_type.Text='%' then
  begin
    value1 := ((e_amt.Value*e_charge.Value)/100);
  end
  else
  begin
    value1 := e_charge.Value;
  end;

  if e_discount_type.Text='%' then
  begin
    value2 := ((e_amt.Value*e_discount.Value)/100);
  end
  else
  begin
    value2 := e_discount.Value;
  end;
  e_amt_total.Value := e_amt.Value+value1-value2;}
  charge_amt := 0;
  Disc_amt := 0;
  if e_charge_type.Text='%' then
  begin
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

procedure TFNIPDKeepFrm.at_cancelExecute(Sender: TObject);
begin
  FinIPD_STS := fnoNone;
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

{procedure TFNIPDKeepFrm.cds_finkeepCalcFields(DataSet: TDataSet);
var
  value1, value2, value3: Currency;
begin
  value1 := 0;
  value2 := 0;
  if DataSet.FieldByName('fn_servchr_type').AsString='%' then
  begin
    value1 := ((DataSet.FieldByName('fn_amt').AsCurrency*DataSet.FieldByName('fn_servchr_amt').AsCurrency)/100);
  end
  else
  begin
    value1 := DataSet.FieldByName('fn_servchr_amt').AsCurrency;
  end;

  if DataSet.FieldByName('fn_disc_type').AsString='%' then
  begin
    value2 := ((DataSet.FieldByName('fn_amt').AsCurrency*DataSet.FieldByName('fn_disc_amt').AsCurrency)/100);
  end
  else
  begin
    value2 := DataSet.FieldByName('fn_disc_amt').AsCurrency;
  end;
  value3 := 0;
  if not DataSet.FieldByName('fn_paid').IsNull then
  begin
    value3 := DataSet.FieldByName('fn_paid').AsCurrency;
  end;

  DataSet.FieldByName('cal_fn_disc_amt').AsCurrency := value2;
  DataSet.FieldByName('cal_fn_servchr_amt').AsCurrency := value1;
  DataSet.FieldByName('cal_fn_disc_total').AsCurrency := DataSet.FieldByName('fn_amt').AsCurrency+value1-value2-value3;
end;
}

procedure TFNIPDKeepFrm.InternalCal;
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
      amt := 0; disc_amt := 0; servchr_amt := 0;
      paid := 0;
      while not cds_finkeep.Eof do
      begin
        disc_amt := cds_finkeep.FieldByName('fn_disc_amt_pay').AsFloat+disc_amt;
        servchr_amt := cds_finkeep.FieldByName('fn_servchr_amt_pay').AsFloat+servchr_amt;
        amt := cds_finkeep.FieldByName('fn_amt_pay').AsFloat+amt;
        paid := paid+cds_finkeep.FieldByName('fn_paid').AsFloat;
        cds_finkeep.next;
      end;
    finally
      cds_finkeep.GotoBookmark(b);
      cds_finkeep.EnableControls;
    end;
  end;
end;

procedure TFNIPDKeepFrm.cds_finkeepAfterPost(DataSet: TDataSet);
begin
  InternalCal;
end;

procedure TFNIPDKeepFrm.cds_finkeepAfterScroll(DataSet: TDataSet);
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

procedure TFNIPDKeepFrm.at_saveallExecute(Sender: TObject);
begin
  cds_fnsumkeep.DisableControls;
  try
    FSum := true;
    at_add.Enabled := false;
    Save2Server(cds_finkeep);
    GroupSumIPD(FDS, cds_fnsumkeep, cds_paids, e_an.Text);
  finally
    b_group.Enabled := false;
    at_split_order.Enabled := true;
    cds_fnsumkeep.EnableControls;
  end;  
end;

function TFNIPDKeepFrm.Save2Server(ds: TClientDataSet): boolean;
var
  delta: TClientDataSet;
  InsertDS: TClientDataSet;
  S: string;
  DateNow: TDateTime;
begin
  delta := TClientDataSet.Create(Application);
  InsertDS := TClientDataSet.Create(Application);
  if ds.State<>dsBrowse then
    ds.Post;
  if ds.ChangeCount<=0 then
    exit;
  delta.Data := ds.Delta;
  delta.First;
  InsertDS.RemoteServer := ds.RemoteServer;
  InsertDS.ProviderName := ds.ProviderName;
  //DateNow := GetDateTimeFromServer(TSocketConnection(ds.RemoteServer));
  DateNow := dm_master.GetDateTime;
  try
    while not delta.Eof do
    begin
      case delta.UpdateStatus of
        usInserted: begin
//                      DefaultPRT.BUSINESSUNIT := Get_BU_From_Dep_Ipd(FDS.FieldByName('OP_HN').AsString, delta.FieldByName('IP_AN').AsString,
//                                                    user.pb_cmp_cd, fasg_no, fasg_date, dm_master.socket_conn);
                      S := 'insert into fnt_ip_keep('+
                           'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
                           'OP_ASGN_DATE, OP_ASGN_NO, '+
                           'OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
                           'FN_CD, FN_AMT, '+//FN_DISC_PERC, '+
                           //'FN_DISC_TYPE,
                           ' FN_DISC_AMT, IP_AN, '+
                           //'FN_SERVCHR_PERC, '+
                           'FN_SERVCHR_AMT, '+//FN_SERVCHR_TYPE, '+
                           'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW,PB_BU_CD) values ('+
                           QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdBDMY_WO_DATE(DateNow)+
                           QtdBDMY_WO_TIME(fvt_date)+QtdStr(fvt_no)+QtdBDMY_WO_TIME(fasg_date)+QtdStr(fasg_no)+
                           //QtdBDMY_WO_TIME(FDS.FieldByName('op_vt_date'))+QtdStr(FDS.FieldByName('OP_VT_NO'))+
                           //QtdBDMY_WO_TIME(fds.FieldByName('OP_ASGN_DATE'))+QtdStr(fds.FieldByName('OP_ASGN_NO'))+
                           QtdStr(FDS.FieldByName('OP_HN'))+QtdStr(user.dft_dep_cd)+QtdStr(user.pb_cmp_cd)+
                           QtdStr(delta.FieldByName('fn_cd'))+QtdStr(delta.FieldByName('fn_amt_pay'))+
                           //QtdStr(delta.FieldByName('FN_DISC_TYPE_pay'))+
                           QtdStr(delta.FieldByName('FN_DISC_AMT_pay'))+QtdStr(delta.FieldByName('IP_AN'))+
                           //QtdStr(DS.FieldByName('FN_SERVCHR_PERC'))+
                           QtdStr(delta.FieldByName('FN_SERVCHR_AMT_PAY'))+
                           //+QtdStr(delta.FieldByName('FN_SERVCHR_TYPE'))+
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
    delta.Free;
    InsertDS.Free;
  end;
  GetBalanced(cds_finkeep, e_an.Text, user.pb_cmp_cd);
  //GetAddCondition;
  //cds_finkeep.Close;
  //cds_finkeep.Open;
end;

procedure TFNIPDKeepFrm.GroupSum;
var
  S: string;
  i: integer;
  d: Double;
begin
  S := 'select a.ip_an, a.fn_cd, b.fn_desthi, sum(a.fn_amt) as fn_amt_total, '+
       'sum(case when a.fn_disc_type=''%'' then (a.fn_amt*a.fn_disc_amt/100) else (a.fn_disc_amt) end) as fn_disc_total, '+
       'sum(case when a.fn_servchr_type=''%'' then (a.fn_amt*a.fn_servchr_amt/100) else (a.fn_servchr_amt) end) as fn_servchr_total, '+
       '(sum(a.fn_amt)-sum(case when a.fn_disc_type=''%'' then (a.fn_amt*a.fn_disc_amt/100) else (a.fn_disc_amt) end)+sum(case when a.fn_servchr_type=''%'' then (a.fn_amt*a.fn_servchr_amt/100) else (a.fn_servchr_amt) end)) as total_pay, '+
       'sum(fn_pay_amt) as fn_pay_amt_total, sum(fn_paid_amt) as fn_paid_total  '+
       'from fnt_ip_keep a '+
       'left join fnm_code b on(b.fn_cd=a.fn_cd) ';
       //'left join fnt_recept_head on()'+
  {if fgroup then
  begin
    S := S+'where a.op_hn='+QtdStr(e_hn.Text, ' and a.op_vt_no=')+QtdStr(strtoint(e_vt_no.Text), ' and a.op_vt_date=')+
         QtdBDMY_WO_TIME(vt_date, '');
  end
  else
  begin
    S := S+'where a.op_hn='+QtdStr(e_hn.Text, ' and a.op_vt_no=')+
      QtdStr(strtoint(e_vt_no.Text), ' and a.op_asgn_no=')+QtdStr(strtoint(e_asgn_no.Text), ' and a.op_vt_date=')+QtdBDMY_WO_TIME(vt_date, '');
  end;}

  S := S+'where a.op_hn='+QtdStr(e_hn.Text, ' and a.ip_an=')+QtdStr(e_an.Text, ' ');

  S := S+' group by a.ip_an, a.fn_cd, b.fn_desthi order by a.fn_cd';

  cds_fnsumkeep.Close;
  cds_fnsumkeep.CommandText := S;
  cds_fnsumkeep.Open;

                                                                           //a.fn_sts<>''CANCEL'' and
  S := 'select sum(a.fn_pay) as fn_pay, a.fn_cd from fnt_recept_detail_ipd a where a.op_hn='+
       QtdStr(e_hn.Text, ' and a.ip_an=')+
       QtdStr(e_an.Text, ' and a.fn_sts is null group by a.fn_cd ');

  //S := 'select sum(a.fn_pay) as fn_pay, a.fn_cd from fnt_op_keep_d a where a.op_hn='+QtdStr(e_hn.Text, ' and a.op_vt_no=')+
  //    QtdStr(strtoint(e_vt_no.Text), ' and a.op_vt_date=')+QtdBDMY_WO_TIME(vt_date, ' and fn_sts is null ')+cmp_str+' group by a.fn_cd';

  cds_paids.Close;
  cds_paids.CommandText := s;
  cds_paids.Open;

  cds_paids.Filtered := true;
  while not cds_fnsumkeep.Eof do
  begin
    cds_paids.Filter := 'fn_cd='+QtdStr(cds_fnsumkeep.FieldByName('fn_cd'), '');
    if not cds_paids.IsEmpty then
    begin
      cds_fnsumkeep.Edit;
      cds_fnsumkeep.FieldByName('fn_amt_total').AsCurrency := cds_fnsumkeep.FieldByName('fn_amt_total').AsCurrency-cds_paids.FieldByName('fn_pay').AsCurrency;
      cds_fnsumkeep.FieldByName('total_pay').AsCurrency := cds_fnsumkeep.FieldByName('total_pay').AsCurrency-cds_paids.FieldByName('fn_pay').AsCurrency;
      cds_fnsumkeep.Post;
    end;  
    cds_fnsumkeep.Next;
  end;
  cds_paids.Filtered := false;
  //cds_paids.Close;

  cds_fnsumkeep.Filter := 'total_pay>0';
  cds_fnsumkeep.Filtered := true;

  //cds_fnsumkeep.Data := cds_fnsumkeep.DataRequest(S);
  
  cds_fnsumkeep.First;
  S := '';
  while not cds_fnsumkeep.Eof do
  begin
    for i:=0 to Fasgn_list.Count-1 do
    begin
      cds_finkeep.Filtered := false;
      cds_finkeep.Filter := 'fn_cd='+cds_fnsumkeep.FieldByName('fn_cd').AsString+' and op_asgn_no='+Fasgn_list[i];
      cds_finkeep.Filtered := true;
      cds_finkeep.First;
      d := 0;
      while not cds_finkeep.Eof do
      begin
        d := d+cds_finkeep.FieldByName('cal_fn_disc_total').AsFloat;
        cds_finkeep.Next;
      end;
      if d<>0 then
        Memo1.Lines.Add(cds_fnsumkeep.FieldByName('fn_cd').AsString+'  '+Fasgn_list[i]+'  '+Format('%f', [d]));
    end;
    cds_fnsumkeep.Next;
  end;
  cds_finkeep.Filtered := false;
  //AddDel1;
  //cxGridDBTableView1.ClearItems;
  //cxGridDBTableView1.DataController.CreateAllItems;
end;

function TFNIPDKeepFrm.Save2ServerRecept: boolean;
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
      //dm_finIPD.IPDDocPrint(s);
    Result := true;  
  finally
    InsertDS.Free;
  end;
end;

procedure TFNIPDKeepFrm.at_reportExecute(Sender: TObject);
begin
  if Save2ServerRecept then
  begin
    ModalResult := mrOk;
  end;
end;

procedure TFNIPDKeepFrm.UpdateStatus;
var
  cds_update: TClientDataSet;
begin
  cds_update := TClientDataSet.Create(application);
  cds_update.RemoteServer := FDS.RemoteServer;
  cds_update.ProviderName := FDS.ProviderName;
  try
    cds_update.CommandText := 'update opt_assign set op_asgn_sts=''PAY'' where op_hn='+QtdStr(FDS.FieldByName('op_hn'), ' and op_vt_no=')+
               QtdStr(FDS.FieldByName('op_vt_no'), ' and op_vt_date=')+QtdBDMY_WO_TIME(FDS.FieldByName('op_vt_date'), '');
    cds_update.Execute;
  finally
    cds_update.free;
  end;
end;

{function TFNKeepFrm.Save2ServerSplit(CallBackSheet: TcxSpreadSheetBook): boolen;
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
      dm_finIPD.IPDDocPrint(s);
    Result := true;  
  finally
    InsertDS.Free;
  end;
end;  }

procedure TFNIPDKeepFrm.AddDel;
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

procedure TFNIPDKeepFrm.AddDel1;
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

procedure TFNIPDKeepFrm.e_amtKeyDown(Sender: TObject; var Key: Word;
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

procedure TFNIPDKeepFrm.at_contentExecute(Sender: TObject);
var
  LH: THandle;
  CheckContent: TCheckContent;
  //CheckContentExec: TCheckContentExec;
begin
  {LH := LoadLibrary(PCHAR(path+'bin\HISCheckContent.dll'));
  try
    if LH = 0 then
    begin
      messagedlg('Unable to Load HISCheckContent.dll',mterror,[mbok],0);
      exit;
    end;
    CheckContent.MISC.App := Application;
    CheckContent.MISC.User := User;
    CheckContent.MISC.LangDispatcher := dm_master.siLangDispatcher1;
    CheckContent.MISC.RemoteServer := dm_master.socket_conn;
    CheckContent.General.HN := PChar(e_hn.Text);
    CheckContent.General.AN := PChar(e_an.Text);
    CheckContent.General.LocalHN := PChar(e_local_hn.Text);
    CheckContent.General.PTNAME := PChar(e_name.Text);
    CheckContent.Assign := PChar(cmp_str);
    CheckContent.vt_date := vt_date;
    CheckContent.vt_no := vt_no;
    @CheckContentExec := GetProcAddress(LH, 'CheckContentExec');
    CheckContentExec(CheckContent);
  finally
    FreeLibrary(LH);
  end;}
end;

procedure TFNIPDKeepFrm.at_split_orderExecute(Sender: TObject);
begin
  //FinOerderRigthExec(cds_fnsumkeep, e_hn.Text, strtoint(e_vt_no.Text), strtoint(e_asgn_no.Text), vt_date, Fgroup);
  
  cds_finkeep.First;
  if FinIPDOrderRigthExec(cds_fnsumkeep, cds_finkeep, e_hn.Text, e_an.Text, e_name.Text,e_deposit_remain.Value) then
  begin
    ModalResult := id_ok;
  end;
end;

procedure TFNIPDKeepFrm.FormCloseQuery(Sender: TObject;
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


procedure TFNIPDKeepFrm.g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems0GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
begin
  e_total.text := AText;
end;

procedure TFNIPDKeepFrm.g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
begin
  e_total_discount.text := AText;
end;

procedure TFNIPDKeepFrm.g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems2GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
begin
  e_total_charge.text := AText;
end;

procedure TFNIPDKeepFrm.g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
begin
  e_total.text := AText;
end;

procedure TFNIPDKeepFrm.g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems4GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
begin
  e_total_paid.text := AText;
end;

procedure TFNIPDKeepFrm.g_mainDBTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems6GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
begin
  e_total_amt.text := AText;
  ledp_pay.Caption := AText;
end;

procedure TFNIPDKeepFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  cds_fnsumkeep.Close;
end;

procedure TFNIPDKeepFrm.OnFormShowXF(Sender: TObject);
begin
  b_add.SetFocus;
end;

end.
