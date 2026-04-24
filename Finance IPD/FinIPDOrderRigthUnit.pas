unit FinIPDOrderRigthUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxDBLookupComboBox, cxContainer,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, Buttons, dxmdaset,
  DBClient, cxNavigator, cxDBNavigator, ExtCtrls, cxSSheet, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxSplitter, cxPC, commonkhs,
  commondllclient, constantkhsunit, cxSSTypes,
  SConnect, MConnect, Grids, DBGrids, ShowCashUnit, siComp, Menus,
  cxLookAndFeelPainters, cxDBEdit, cxLookupEdit, cxDBLookupEdit, cxButtons,
  cxCurrencyEdit, ActnList, CommonDll, CommonDllStaticUnit, dmPrintUnit,
  cxCheckBox, cxSpinEdit, cxLookAndFeels, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkSide,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinDarkRoom, dxSkinFoggy, dxSkinSeven, dxSkinSharp,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxPCdxBarPopupMenu, clTcpClient, clTcpClientTls, clHttp, clHttpRequest;

type
  TFinIPDOrderRigthFrm = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cds_rigth: TClientDataSet;
    md_rigth: TdxMemData;
    ds_rigth: TDataSource;
    ds_rigth1: TDataSource;
    ss_spilt_order: TcxSpreadSheetBook;
    Shape1: TShape;
    ds_ar: TDataSource;
    cds_ar: TClientDataSet;
    pc_fin: TcxPageControl;
    cxSplitter2: TcxSplitter;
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
    Label3: TLabel;
    Label4: TLabel;
    Bevel2: TBevel;
    g_cash: TcxGrid;
    g_cashDBTableView1: TcxGridDBTableView;
    vt_fn_paid_des: TcxGridDBColumn;
    vt_fn_bank_no: TcxGridDBColumn;
    vt_fn_paying: TcxGridDBColumn;
    g_cashLevel1: TcxGridLevel;
    ce_paying: TcxCurrencyEdit;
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
    cds_pay_balanced: TClientDataSet;
    md_rigthfn_amt: TCurrencyField;
    md_rigthfn_discount: TStringField;
    Label6: TLabel;
    b_add_rigth: TcxButton;
    cxButton1: TcxButton;
    b_edit_rigth: TcxButton;
    cb_preview: TcxCheckBox;
    cds_sum: TClientDataSet;
    cxButton2: TcxButton;
    Label1: TLabel;
    Label7: TLabel;
    ce_deposit: TcxSpinEdit;
    e_type: TcxDBTextEdit;
    cb_pay_name: TcxDBTextEdit;
    vt_fn_pay_name: TcxGridDBColumn;
    vt_fn_type: TcxGridDBColumn;
    md_cashfn_pay_name: TStringField;
    md_cashfn_type: TStringField;
    cb_noprint: TcxCheckBox;
    cb_select: TcxCheckBox;
    cds_cut: TClientDataSet;
    cds_cut1: TClientDataSet;
    cds_ar_des: TClientDataSet;
    b_arcondition: TcxButton;
    cb_simb: TcxCheckBox;
    cds_temp: TClientDataSet;
    md_rigthfn_doc_no: TStringField;
    procedure md_rigthBeforePost(DataSet: TDataSet);
    procedure md_rigthBeforeDelete(DataSet: TDataSet);
    procedure ss_spilt_orderEditing(Sender: TcxSSBookSheet;
      const ACol, ARow: Integer; var CanEdit: Boolean);
    procedure g_split_orderExit(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ss_spilt_orderExit(Sender: TObject);
    procedure g_split_orderDBTableView1EditKeyDown
      (Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure ss_spilt_orderKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ss_spilt_orderEnter(Sender: TObject);
    procedure g_split_orderEnter(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure md_cashBeforePost(DataSet: TDataSet);
    procedure b_exitClick(Sender: TObject);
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
    procedure ss_spilt_orderCellChange(Sender: TcxSSBookSheet;
      const ACol, ARow: Integer);
    procedure FormCreate(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure b_refClick(Sender: TObject);
    procedure b_arconditionClick(Sender: TObject);
  private
    { Private declarations }
    FSale: string;
  public
    { Public declarations }
    // cmp_str: string;

    FGroup: Boolean;
    FAN: string;
    FHN: string;
    FVT, FVN: Integer;
    Fvt_date: TDateTime;
    Record_count: Integer;
    Fcds_search, Fcds_pay: TClientDataSet;
    Cash: TObject;
    ShowCashFrm: TShowCashFrm;
    FN_Assign: TFN_Assign;
    FDiscount, FPrice: double;
    deposit_amt: double;
    deposit_no: string;
    procedure Paid;
    procedure DelPaid(Page: Integer);
    function CheckAmount(xCol: Integer): string;
    function Save2ServerSplit: Boolean;
  end;

var
  FinIPDOrderRigthFrm: TFinIPDOrderRigthFrm;
  // function FinOerderRigthExec(cds_search, cds_pay: TClientDataSet; HN: string; vt_no, assgn_no: integer; vt_date, asgn_date : TDateTime; Group: boolean): boolean;
function FinIPDOrderRigthExec(cds_search, cds_pay: TClientDataSet;
  HN, AN, PT: string; Deposit_remain: double): Boolean;

// cds_fnsumkeep, cds_finkeep
implementation

uses CashUnit, DMFinOPDUnit, dmMasterUnit, frmIPDRightUnit, OPDDiscountUnit,
  MainUnit, MessageWaitingunit, frmSaleUnit;
{$R *.dfm}

function FinIPDOrderRigthExec(cds_search, cds_pay: TClientDataSet;
  HN, AN, PT: string; Deposit_remain: double): Boolean;
var
  CB: TcxComboBox;
  D: double;
  EditValue: Variant;
  Err: Boolean;
  ErrText: TCaption;
  S: string;
  i: Integer;
  cds_fn_pay: TClientDataSet;
begin
  if FinIPDOrderRigthFrm = nil then
    FinIPDOrderRigthFrm := TFinIPDOrderRigthFrm.Create(Application);
  // dm_master.GetBCAR;
  dm_master.GetDBMasterTranfer;
  with FinIPDOrderRigthFrm do
  begin
    try
      cds_temp.Close;
      s := 'SELECT F_CHECK_IP_SUM('''+user.pb_cmp_cd+''', '''+cds_search.FieldByName('ip_an').AsString+''') AS FX FROM DUMMY;';
      cds_temp.Data := cds_temp.DataRequest(S);
      if cds_temp.FieldByName('FX').AsInteger=1 then
      begin
        cds_temp.Close;
        s := 'UPDATE fnt_ip_keep set pb_cmp_cd='''+user.pb_cmp_cd+''' WHERE  pb_cmp_cd='''+user.pb_cmp_cd+''' AND ip_an='''+
          cds_search.FieldByName('ip_an').AsString+'''';
        cds_temp.DataRequest(S);
      end;
      cds_temp.Close;

      ce_paying.Value := 0;
      ce_paid.Value := 0;
      if ShowCashFrm = nil then
        ShowCashFrm := TShowCashFrm.Create(FinIPDOrderRigthFrm);

      ShowCashFrm.l_name.Caption := 'AN : ' + AN + '; ชื่อ : ' + PT;

      Fcds_search := cds_search;
      Fcds_pay := cds_pay;
      // DataSource2.DataSet := Fcds_search;
      // DataSource3.DataSet := Fcds_pay;
      cb_noprint.Checked := true;
      cb_select.Checked := true;
      Fcds_search.DisableControls;
      Fcds_pay.DisableControls;
      FAN := AN;
      FHN := HN;
      cds_rigth.CloneCursor(dm_master.cds_pay, false);
      cds_rigth2.CloneCursor(dm_master.cds_pay, false);
      ce_deposit.Properties.MaxValue := Deposit_remain;
      Label7.Caption := FormatFloat('#,##0.00', Deposit_remain);
      ce_deposit.Value := Deposit_remain;
      md_rigth.Open;
      cds_doc_type.CloneCursor(dm_master.cds_fnm_document_type, false);
      cds_doc_type2.CloneCursor(dm_master.cds_fnm_document_type, false);

      cds_ar.CloneCursor(dm_master.cds_ar_code, false);
      cds_ar2.CloneCursor(dm_master.cds_ar_code, false);
      ss_spilt_order.ActiveSheet.ClearAll;
      if dm_master.siLangDispatcher1.ActiveLanguage = 1 then
        ss_spilt_order.LoadFromFile(Path + 'Excels\Spliter.xls')
      else if dm_master.siLangDispatcher1.ActiveLanguage = 2 then
        ss_spilt_order.LoadFromFile(Path + 'Excels\Spliter_eng.xls');
      ss_spilt_order.ShowGrid := false;
      ss_spilt_order.ShowHeaders := false;
      ss_spilt_order.OnEditing := nil;

      cds_paiddes.CloneCursor(dm_master.cds_paydes, false);
      cds_update.RemoteServer := cds_search.RemoteServer;
      cds_update.ProviderName := cds_search.ProviderName;
      cds_ar_des.RemoteServer := cds_search.RemoteServer;
      cds_ar_des.ProviderName := cds_search.ProviderName;

      { cds_cut.close;
        cds_cut.CommandText := 'select * from fnm_deposit_cut where pb_cmp_cd='''+user.pb_cmp_cd+'''';
        cds_cut.Open; }

      S :=
        'select fn_deposit_no from fnt_head_deposit where op_hn=''' +
        FHN + ''' and ip_an=''' + FAN +
        ''' and pb_cmp_cd=''' + user.pb_cmp_cd + ''' and fn_deposit_sts=''''';
      cds_update.Data := cds_update.DataRequest(S);
      if not cds_update.IsEmpty then
      begin
        deposit_no := cds_update.FieldByName('fn_deposit_no').AsString;
      end
      else
      begin
        deposit_no := '';
      end;
      cds_update.Close;

      md_cash.Open;
      try
        if cds_fn_pay = nil then
          cds_fn_pay := TClientDataSet.Create(FinIPDOrderRigthFrm);
        cds_fn_pay.RemoteServer := cds_search.RemoteServer;
        cds_fn_pay.ProviderName := cds_search.ProviderName;

        S :=
          'select a.fn_pay_cd, b.fn_pay_des, b.fn_pay_cd1 as fn_doc_type , ' + 'a.ar_code, (c.firstname||'' ''||c.name1) as ar_name ' + 'from ipt_visit a ' + 'left join fnm_pay b on (a.fn_pay_cd=b.fn_pay_cd) ' + 'left join bcar c on(c.code=a.ar_code) ' + 'where a.ip_an = ''' + FAN + ''' and a.ip_cmp_cd=''' + user.pb_cmp_cd + '''';

        cds_fn_pay.CommandText := S;
        cds_fn_pay.Data := cds_fn_pay.DataRequest(cds_fn_pay.CommandText);

        while not cds_fn_pay.Eof do
        begin
          md_rigth.Append;
          md_rigth.FieldByName('fn_pay_cd').AsString := cds_fn_pay.FieldByName
            ('fn_pay_cd').AsString;
          md_rigth.FieldByName('fn_ar_cd').AsString := cds_fn_pay.FieldByName
            ('ar_code').AsString;
          md_rigth.FieldByName('fn_doc_type').AsString := cds_fn_pay.FieldByName
            ('fn_doc_type').AsString;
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
      ss_spilt_order.BeginUpdate;
      while not cds_search.Eof do
      begin
        ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text :=
          cds_search.FieldByName('fn_cd').AsString;
        ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text :=
          cds_search.FieldByName('fn_desthi').AsString;
        ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr
          (cds_search.FieldByName('total_pay').AsFloat);
        // FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
        ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
        ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr
          (cds_search.FieldByName('total_pay').AsFloat);
        // FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
        ss_spilt_order.ActiveSheet.GetCellObject(9, i).Text := '0';
        inc(i);
        // inc(Record_count);
        cds_search.Next;
      end;
      ss_spilt_order.EndUpdate;
      Record_count := i - 5;
      { cds_search.First;
        i := 5;
        Record_count := 0;
        while not cds_search.Eof do
        begin
        ss_spilt_order.ActiveSheet.GetCellObject(0, i).Text := cds_search.FieldByName('fn_cd').AsString;
        ss_spilt_order.ActiveSheet.GetCellObject(1, i).Text := cds_search.FieldByName('fn_desthi').AsString;
        ss_spilt_order.ActiveSheet.GetCellObject(2, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
        ss_spilt_order.ActiveSheet.GetCellObject(3, i).Text := '0';
        inc(i);
        inc(Record_count);
        cds_search.Next;
        end;

        i := 5;
        Record_count := 0;

        cds_search.First;
        while not cds_search.Eof do
        begin
        ss_spilt_order.ActiveSheet.GetCellObject(8, i).Text := FloatToStr(round(cds_search.FieldByName('total_pay').AsFloat));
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
      cds_pay_balanced.CommandText :=
        'select * from fin_ipd_pay_balanced2 where pb_cmp_cd='''+user.pb_cmp_cd+''' and ip_an=' + QtdStr(FAN,
        ' order by fn_cd');
      cds_pay_balanced.Data := cds_pay_balanced.DataRequest(cds_pay_balanced.CommandText);

      Fcds_search.EnableControls;
      Fcds_pay.EnableControls;

      if ShowModal = ID_OK then
      begin
        // s := 'select * from fin_ip_search where ip_cmp_cd ='+QtdStr(User.pb_cmp_cd, ' and IP_AN=''')+FAN+'''';
        // fin_ip_search_rpt1
        S := 'select * from fin_ip_search_rpt1 where ip_cmp_cd =' + QtdStr
          (user.pb_cmp_cd, ' and IP_AN=''') + FAN + '''';
        cds_update.Data := cds_update.DataRequest(S);

        if cds_update.FieldByName('show_sts').AsString = 'Y' then
          if cds_update.FieldByName('ip_dischr_sts_cd').AsString <> '' then
            if (cds_update.FieldByName('fn_pay')
                .AsFloat + cds_update.FieldByName('fn_disc_amt')
                .AsFloat - cds_update.FieldByName('FN_PAID_AMT').AsFloat)
              = 0 then
            begin
              if MessageDlg('คนไข้ AN ' + FAN +
                  ' จ่ายเงินหมดแล้ว ต้องการจะปิดคนไข้นี้หรือไม่', mtWarning,
                [mbOK, mbcancel], 0) = ID_OK then
              begin
                cds_update.Close;
                S := 'update ipt_visit set show_sts=''N'' where ip_an=' + QtdStr
                  (FAN, '') + ' and ip_cmp_cd=''' + user.pb_cmp_cd + '''';
                cds_update.CommandText := S;
                cds_update.DataRequest(cds_update.CommandText);

                cds_update.Close;
                S := 'insert into ipt_finance '
                  +'(ip_cmp_cd, ip_an, fn_close_date, '
                  +'fn_close_time, fn_des, pb_user_create) values '
                  +'('''+user.pb_cmp_cd+''', '''+FAN+''', '''+FormatDateTime('YYYY-MM-DD 00:00:00', dm_master.GetDateTime)+''', '
                  +''''+FormatDateTime('HH:MM:SS', dm_master.GetDateTime)+''', '''', '''+User.pb_user_cd+''') ';
                cds_update.CommandText := S;
                cds_update.DataRequest(cds_update.CommandText);
              end;
            end;
        cds_update.Close;
        result := true;
        Err := true;
      end;
    finally
      // if ShowCashFrm<>nil then
      // ShowCashFrm.Free;
      cds_rigth.Close;
      cds_ar.Close;
      md_rigth.Close;
      md_cash.Close;
      // Free;
    end;
  end;
end;

procedure TFinIPDOrderRigthFrm.md_rigthBeforePost(DataSet: TDataSet);
var
  R: TRect;
  P: TPoint;
begin
  ss_spilt_order.OnEditing := nil;
  if DataSet.State = dsInsert then
  begin
    { R.Left := 0;
      R.Top := 0;
      R.Right := 2;
      R.Bottom := 47; }
    R.Left := 0;
    R.Top := 0;
    R.Right := 2;
    R.Bottom := 48;
    ss_spilt_order.ActivePage := 1;
    ss_spilt_order.SelectionRect := R;
    ss_spilt_order.ActiveSheet.Copy(ss_spilt_order.SelectionRect, false);
    ss_spilt_order.ActivePage := 0;
    P := Point(8 + (DataSet.RecordCount * 3), 0);
    ss_spilt_order.ActiveSheet.Paste(Point(8 + (DataSet.RecordCount * 3), 0));

    if cds_rigth2.Locate('fn_pay_cd',
      md_rigth.FieldByName('fn_pay_cd').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(P.x, 1).Text := trim
        (cds_rigth2.FieldByName('fn_pay_des').AsString);

    { if cds_ar2.Locate('code', md_rigth.fieldByName('fn_ar_cd').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(p.x, 2).Text := trim(cds_ar2.fieldByName('name').AsString);
      }
    if cds_ar2.Locate('ar_cd', md_rigth.FieldByName('fn_ar_cd').AsString, [])
      then
      ss_spilt_order.ActiveSheet.GetCellObject(P.x, 2).Text := trim
        (cds_ar2.FieldByName('ar_des').AsString);

    if cds_doc_type2.Locate('fn_doc_type',
      md_rigth.FieldByName('fn_doc_type').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(P.x, 3).Text := trim
        (cds_doc_type2.FieldByName('fn_doc_des').AsString);

    ss_spilt_order.ActiveCell := Point(P.x, 3);
  end;
  if DataSet.State = dsEdit then
  begin
    P := Point(8 + ((DataSet.RecNo - 1) * 3), 0);

    if cds_rigth2.Locate('fn_pay_cd',
      md_rigth.FieldByName('fn_pay_cd').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(P.x, 1).Text := trim
        (cds_rigth2.FieldByName('fn_pay_des').AsString);

    { if cds_ar2.Locate('code', md_rigth.fieldByName('fn_ar_cd').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(p.x, 2).Text := trim(cds_ar2.fieldByName('name').AsString);
      }

    if cds_ar2.Locate('ar_cd', md_rigth.FieldByName('fn_ar_cd').AsString, [])
      then
      ss_spilt_order.ActiveSheet.GetCellObject(P.x, 2).Text := trim
        (cds_ar2.FieldByName('ar_des').AsString);

    if cds_doc_type2.Locate('fn_doc_type',
      md_rigth.FieldByName('fn_doc_type').AsString, []) then
      ss_spilt_order.ActiveSheet.GetCellObject(P.x, 3).Text := trim
        (cds_doc_type2.FieldByName('fn_doc_des').AsString);

  end;
  ss_spilt_order.OnEditing := ss_spilt_orderEditing;
end;

procedure TFinIPDOrderRigthFrm.md_rigthBeforeDelete(DataSet: TDataSet);
var
  R: TRect;
begin
  R.Left := ((DataSet.RecNo) * 3) + 5;
  R.Top := 0;
  R.Right := ((DataSet.RecNo) * 3) + 5 + 2;
  R.Bottom := 26;
  ss_spilt_order.ActiveSheet.DeleteCells(R, msAllCol);
end;

procedure TFinIPDOrderRigthFrm.ss_spilt_orderEditing(Sender: TcxSSBookSheet;
  const ACol, ARow: Integer; var CanEdit: Boolean);
begin
  if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).Text) <> '' then
    FDiscount := ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).CellValue
  else
    FDiscount := 0;

  if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol - 1, ARow).Text)
    <> '' then
    FPrice := ss_spilt_order.ActiveSheet.GetCellObject(ACol - 1, ARow).CellValue
  else
    FPrice := 0;

  if (ACol <= 7) or (ARow <= 4) then
  begin
    CanEdit := false;
    Sender.ActiveCell := Point(3, 8);
  end;
  if (ARow >= 47) then
  begin
    CanEdit := false;
    Sender.ActiveCell := Point(3, 8);
  end;
  if (ACol >= (8 + (md_rigth.RecordCount * 3))) then
  begin
    CanEdit := false;
    Sender.ActiveCell := Point(3, 8);
  end;
end;

procedure TFinIPDOrderRigthFrm.g_split_orderExit(Sender: TObject);
begin
  if md_rigth.State <> dsBrowse then
  begin
    md_rigth.Post;
  end;
end;

procedure TFinIPDOrderRigthFrm.Paid;
var
  CashFra: TCashFra;
  TS: TcxTabSheet;
begin
  { TS := TcxTabSheet.Create(pc_fin);
    TS.PageControl := pc_fin;
    TS.Caption := 'เงินสด';
    {TS.Caption := md_rigth.fieldbyname('fn_pay_des').AsString;
    if Trim(md_rigth.fieldbyname('fn_ar_des').AsString)<>'' then
    begin
    TS.Caption := TS.Caption +' - '+md_rigth.fieldbyname('fn_ar_des').AsString;
    end; }
  { CashFra := TCashFra.Create(TS);
    CashFra.AOwer := self;
    CashFra.cds_paid.CloneCursor(cds_paid, true);
    CashFra.md_cash.Open;
    CashFra.Parent := TS;
    Cash := CashFra; }
end;

procedure TFinIPDOrderRigthFrm.DelPaid(Page: Integer);
begin
  // pc_fin.ActivePageIndex := Page;
  // pc_fin.ActivePage.Free;
end;

function TFinIPDOrderRigthFrm.CheckAmount(xCol: Integer): string;
var
  i: Integer;
  V: Variant;
begin
  result := '';
  with ss_spilt_order.ActiveSheet do
  begin
    for i := 1 to Record_count do
    begin
      V := ss_spilt_order.ActiveSheet.GetCellObject(xCol,
        fnmop_StartRow + i - 1).CellValue;
      case VarType(V) of
        varCurrency, varDouble:
          begin
            if ss_spilt_order.ActiveSheet.GetCellObject(xCol,
              fnmop_StartRow + i - 1).CellValue > 0 then
              result := result + inttostr(fnmop_StartRow + i - 1) + ';';
          end;
      end;
    end;
  end;
end;

{ function TFinOerderRigthFrm.Save2ServerSplit: boolean;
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

{ function TFinIPDOrderRigthFrm.Save2ServerSplit: boolean;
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
  B: boolean;
  fn_ret: double;
  asign_loop, j: integer;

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
  cds_pay_balanced.Filtered := true;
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

  SetDocNo.Add(ss);
  SetDocType.Add(md_rigth.FieldByName('fn_doc_type').AsString);

  TS.Clear;
  TS.DelimitedText := S;

  STRS.Add('insert into fnt_recept_head('+
  'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, '+
  'OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, '+
  'IP_AN, FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_NOW)values('+
  QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+ QtdStr(md_rigth.FieldByName('fn_doc_type'))+QtdStr(FHN)+
  QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_VT_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_VT_NO'))+QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_ASGN_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_ASGN_NO'))+'''PAY'','''+
  FAN+''', '+
  QtdStr(md_rigth.fieldbyname('FN_PAY_CD'))+
  QtdStr(md_rigth.fieldbyname('fn_ar_cd'))+
  QtdStr(user.pb_user)+QtdStr(user.pb_user, ')'));
  //InsertDS.Execute;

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

  STRS.Add('insert into fnt_recept_detail('+
  'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
  'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
  'PB_USER_CREATE, PB_USER_NOW)values('+
  QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+ QtdStr(FN_CD)+
  QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
  QtdStr(user.pb_user)+QtdStr(user.pb_cmp, ')'));

  //fn_total := fn_amt_total+fn_disc_total-fn_servchr_total;
  fn_total := fn_amt_total;
  fn_disc  := fn_disc_total;
  //if fn_total<0 then
  //ShowMessage(FormatCurr('#,##0.00', fn_total));
  //cds_pay_balanced.Filtered := true;
  cds_pay_balanced.Filter := 'fn_cd='+QtdStr(FN_CD, '');
  cds_pay_balanced.First;
  ShowMessage(FormatCurr('#,##0.00', fn_total));
  while ((not cds_pay_balanced.Eof) and (fn_total+fn_disc<>0)) do
  begin
  //if (cds_pay_balanced.FieldByName('total_balanced').AsCurrency>0) then
  //begin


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

  s := 'insert into fnt_recept_detail_ipd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, ip_an, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('+
  QtdStr(user.pb_cmp)+
  QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
  QtdStr(cds_pay_balanced.FieldByName('fn_cd'))+
  QtdStr(FHN)+
  QtdStr(FAN)+
  //QtdStr(cds_pay_balanced.FieldByName('total_balanced'))+
  QtdStr(total_amt)+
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
  QtdStr( md_rigth.FieldByName('fn_doc_type').AsString)+
  //QtdStr(fn_disc, 12, 12, ')');
  QtdStr(disc_amt, 12, 12, ')');
  STRS.Add(S);
  fn_disc := 0;
  cds_pay_balanced.Edit;
  cds_pay_balanced.FieldByName('total_balanced').AsFloat := 0;
  cds_pay_balanced.Post;
  fn_total := fn_total-check_balanced;
  end
  else
  if fn_total<cds_pay_balanced.FieldByName('total_balanced').AsCurrency then
  begin
  STRS.Add('insert into fnt_recept_detail_ipd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, ip_an, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type) values ('+
  QtdStr(user.pb_cmp)+
  QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
  QtdStr(cds_pay_balanced.FieldByName('fn_cd'))+
  QtdStr(FHN)+
  QtdStr(FAN)+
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
  QtdStr(fn_disc, 12, 12, ')'));
  fn_total := 0;
  fn_disc := 0;
  end;
  //end;
  cds_pay_balanced.Next;
  end;
  //cds_pay_balanced.Filtered := false;
  end;
  end;
  md_rigth.next;
  end;
  cds_pay_balanced.Filtered := false;

  fn_arr := ss_spilt_order.ActiveSheet.GetCellObject(5, 47).CellValue;
  S := 'select count(*) as assign_no from opt_assign where op_hn='+
  QtdStr(Fcds_search.FieldByName('op_hn'), ' and op_vt_no=')+
  QtdStr(Fcds_search.FieldByName('op_vt_no'), ' and op_vt_date=')+
  QtdBDMY_WO_TIME(Fcds_search.FieldByName('op_vt_date'), '');
  cds_update.CommandText := S;
  cds_update.Data := cds_update.DataRequest(cds_update.CommandText);

  STRS.SaveToFile('c:\ipd.txt');
  InsertDS.ProviderName := 'dsp_cmd';
  Fx := TStringList.Create;
  for i := 0 to STRS.count-1 do
  begin
  thick := GetTickCount;
  try
  InsertDS.DataRequest(STRS[i]);
  except
  ShowMessage(inttostr(i));
  end;
  thick := GetTickCount-thick;
  Fx.Add(STRS[i]);
  Fx.Add(inttostr(thick));
  end;
  Fx.SaveToFile('c:\ipd-exe.txt');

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

  S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_servchr_amt-a.fn_disc_amt) as fn_paid_amt '+
  'from fnt_recept_detail a '+
  'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
  'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';

  MISC.App := Application;
  MISC.RemoteServer := cds_update.RemoteServer;
  MISC.User := user;
  PRT.command_str1 := PChar(S);
  PRT.Company := PChar('กล้วยน้ำไทย');
  PRT.Address := PChar('');
  PRT.AFile := PChar(path+'Reports\FINOPD.rtm');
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
  end; }

{ function TFinIPDOrderRigthFrm.Save2ServerSplit: boolean;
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

  {procedure UpdateASSIGN_PENDING(fn_sts: string);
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
  }
{ procedure InsertDetail;
  var
  lstr: string;
  begin
  fn_cd := xcd[i];

  {lstr := 'insert into fnt_recept_detail('+
  'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
  'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
  'PB_USER_CREATE, PB_USER_NOW)values('+
  QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+ QtdStr(FN_CD)+
  QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
  QtdStr(user.pb_user)+QtdStr(user.pb_cmp, ')');

  STRS.Add(lstr); }
{ fn_total := StrToCurr(xamt_total[i]);
  fn_disc  := StrToCurr(xdisc_total[i]);
  //cds_pay_balanced.Filtered := true;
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

  S := 'insert into fnt_recept_detail('+
  'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
  'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
  'PB_USER_CREATE, PB_USER_NOW)values('+
  QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+ QtdStr(FN_CD)+
  QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
  QtdStr(user.pb_user)+QtdStr(user.pb_cmp, ')');

  STRS.Add(S);

  fn_cd := ss_spilt_order.ActiveSheet.GetCellObject(0, strtoint(TS[i])).Text;
  xamt_total.Add(FloatToStr(fn_amt_total));
  xdisc_total.Add(FloatToStr(fn_disc_total));
  xcd.Add(fn_cd);
  i := i+1;
  end;

  //ListBox1.Items.AddStrings(xamt_total);
  //ListBox2.Items.AddStrings(xdisc_total);

  {if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol+3, strtoint(TS[i])).Text)<>'' then
  fn_servchr_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol+3, strtoint(TS[i])).CellValue
  else
  fn_servchr_total := 0; }

{ i := 0;
  cds_pay_balanced.Filtered := true;
  while i<=xamt_total.Count-1 do
  begin
  {fn_cd := xcd[i];

  STRS.Add('insert into fnt_recept_detail('+
  'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
  'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
  'PB_USER_CREATE, PB_USER_NOW)values('+
  QtdStr(user.pb_cmp)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+QtdStr(md_rigth.FieldByName('fn_doc_type'))+ QtdStr(FN_CD)+
  QtdStr(fn_amt_total)+QtdStr(fn_disc_total)+QtdStr(fn_servchr_total)+
  QtdStr(user.pb_user)+QtdStr(user.pb_cmp, ')'));

  fn_total := StrToCurr(xamt_total[i]);
  fn_disc  := StrToCurr(xdisc_total[i]);
  cds_pay_balanced.Filtered := true;
  cds_pay_balanced.Filter := 'fn_cd='+QtdStr(FN_CD, ' ');
  cds_pay_balanced.First;
  }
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
  {if (fn_total-total_amt)<0 then
  begin
  total_amt := fn_total;
  end
  if (fn_disc-disc_amt)<0 then
  begin
  disc_amt := fn_disc;
  end; }
{ end;
  s := 'insert into fnt_recept_detail_ipd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, ip_an, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('+
  QtdStr(user.pb_cmp)+
  QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
  QtdStr(cds_pay_balanced.FieldByName('fn_cd'))+
  QtdStr(FHN)+
  QtdStr(FAN)+
  QtdStr(total_amt)+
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
  QtdStr( md_rigth.FieldByName('fn_doc_type').AsString)+
  QtdStr(disc_amt, 12, 12, ')');
  STRS.Add(S);
  cds_pay_balanced.Edit;
  cds_pay_balanced.FieldByName('total_balanced').AsFloat := 0;
  cds_pay_balanced.Post;
  //if fn_total-total_amt<0 then
  fn_total := fn_total-total_amt;

  fn_disc := fn_disc-disc_amt;
  loopup := true;
  end
  else
  begin
  check_balanced := cds_pay_balanced.FieldByName('total_balanced').AsCurrency;

  STRS.Add('insert into fnt_recept_detail_ipd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, ip_an, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type) values ('+
  QtdStr(user.pb_cmp)+
  QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger)+
  QtdStr(cds_pay_balanced.FieldByName('fn_cd'))+
  QtdStr(FHN)+
  QtdStr(FAN)+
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
  QtdStr(fn_disc, 12, 12, ')'));

  STRS.Add(S);
  cds_pay_balanced.Edit;
  cds_pay_balanced.FieldByName('total_balanced').AsFloat := check_balanced-fn_total-fn_disc;
  cds_pay_balanced.Post;
  fn_disc := 0;
  fn_total := 0;
  goto X;
  //i := i+1;
  //InsertDetail;
  //loopup := false;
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
  begin }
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
  end; }

// end;

{ STRS.SaveToFile('c:\opd.txt');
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
  PRT.AFile := PChar(path+'Reports\FINOPD.rtm');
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
  end; }

function TFinIPDOrderRigthFrm.Save2ServerSplit: Boolean;
var
  delta: TClientDataSet;
  InsertDS: TClientDataSet;
  S, yy, SS, fn_cd, D, asgn, assign: string;
  year, count, i, vCol, thick: Integer;
  DateNow: TDateTime;
  TS, STRS, assign1, fn_cd1, fx, fx1: TStringList;
  Paid, disc, ratio, amt, disc_amt, total_amt, fn_amt_total, fn_disc_total,
    fn_servchr_total, fn_total, c_test, fn_arr, check_balanced,
    fn_disc: Currency;
  SetDocNo, SetDocType, ErrStr: TStringList;
  F: Boolean;
  MISC: TMISC;
  PRT: TPRT;
  B, loopup: Boolean;
  asign_loop, j: Integer;
  fn_ret: double;
  xamt_total, xdisc_total, xcd: TStringList;
  l_deposit_amt, l_deposit_amt_count: double;
  V: OleVariant;
  VInsert: OleVariant;
  sJson: string;
  rta, file1: string;
label z;
begin
  ss_spilt_order.BeginUpdate;
  thick := GetTickCount;
  InsertDS := TClientDataSet.Create(self);
  // DateNow := GetDateTimeFromServer(TSocketConnection(Fcds_search.RemoteServer));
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
      vCol := fnmop_StartCol + ((md_rigth.RecNo - 1) * FNMOP_IntervalCol);
      S := CheckAmount(vCol);
      if S <> '' then
      begin
        InsertDS.RemoteServer := Fcds_search.RemoteServer;
        { InsertDS.ProviderName := 'dsp_genno';

          if md_rigth.FieldByName('fn_doc_type').AsString='001' then
          ss := widestring(InsertDS.DataRequest(user.pb_cmp_cd+';FN_RECEIVE'))
          else
          if md_rigth.FieldByName('fn_doc_type').AsString='002' then
          ss := widestring(InsertDS.DataRequest(user.pb_cmp_cd+';FN_INVT'))
          else
          if md_rigth.FieldByName('fn_doc_type').AsString='003' then
          ss := widestring(InsertDS.DataRequest(user.pb_cmp_cd+';FN_EXPENSES'))
          else
          if md_rigth.FieldByName('fn_doc_type').AsString='004' then
          ss := widestring(InsertDS.DataRequest(user.pb_cmp_cd+';FN_EXTRA'));
          ss := trim(ss);
          year  := strtoint(copy(ss, 1, 4));
          count := strtoint(trim(copy(ss, 5, length(ss))));
          ss := inttostr(year)+Generate(count, 6);
          }
        InsertDS.ProviderName := 'dsp_genno';

        if md_rigth.FieldByName('fn_doc_type').AsString = '001' then
        begin
          // ss := widestring(InsertDS.DataRequest(user.pb_cmp_cd+';FN_RECEIVE'));
          V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL',
              user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_RECEIVE_CALL,
              DefaultGEN.GEN_DOC_FN_RECEIVE]));
          // result := Trim(VarToStr(V[0]));
        end
        else if md_rigth.FieldByName('fn_doc_type').AsString = '002' then
        begin
          /// ss := widestring(InsertDS.DataRequest(user.pb_cmp_cd+';FN_INVT'));
          V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL',
              user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_INVT_CALL,
              DefaultGEN.GEN_DOC_FN_INVT]));
        end
        else if md_rigth.FieldByName('fn_doc_type').AsString = '003' then
        begin
          // ss := widestring(InsertDS.DataRequest(user.pb_cmp_cd+';FN_EXPENSES'));
          V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL',
              user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXPENSES_CALL,
              DefaultGEN.GEN_DOC_FN_EXPENSES]));
        end
        else if md_rigth.FieldByName('fn_doc_type').AsString = '004' then
        begin
          // ss := widestring(InsertDS.DataRequest(user.pb_cmp_cd+';FN_EXTRA'));
          V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL',
              user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXTRA_CALL,
              DefaultGEN.GEN_DOC_FN_EXTRA]));
        end;
        // ss := trim(ss);
        SS := trim(VarToStr(V[0]));

        md_rigth.Edit;
        md_rigth.FieldByName('fn_doc_no').AsString := ss;
        md_rigth.post;

        SetDocNo.Add(SS);
        SetDocType.Add(md_rigth.FieldByName('fn_doc_type').AsString);
        TS.Clear;
        TS.DelimitedText := S;

        STRS.Add('insert into fnt_recept_head(' +
            'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, IP_AN, ' +
          // 'OP_VT_DATE, OP_VT_NO,
          // 'OP_ASGN_DATE, OP_ASGN_NO,
            'FN_PAID_STS, ' +
            'FN_PAY_CD, AR_CD, op_sale, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('
            + QtdStr(user.pb_cmp_cd) + QtdBDMY_WO_TIME(DateNow) + QtdStr(SS)
            + QtdStr(md_rigth.FieldByName('fn_doc_type')) + QtdStr(FHN)
            + QtdStr(FAN) +
          // QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_VT_DATE'))+QtdStr(Fcds_pay.fieldbyname('OP_VT_NO'))+
          // QtdBDMY_WO_TIME(Fcds_pay.fieldbyname('OP_ASGN_DATE'))+
          // QtdStr(Fcds_pay.fieldbyname('OP_ASGN_NO'))+
            '''PAY'',' + QtdStr(md_rigth.FieldByName('FN_PAY_CD')) + QtdStr
            (md_rigth.FieldByName('fn_ar_cd')) + QtdStr(FSale) + QtdStr
            (user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr
            (user.pb_user_cd, ')'));
        l_deposit_amt_count := 0;

        for i := 0 to TS.count - 2 do
        begin
          fn_cd := ss_spilt_order.ActiveSheet.GetCellObject(0, strtoint(TS[i]))
            .Text;

          if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol,
              strtoint(TS[i])).Text) <> '' then
            fn_amt_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol,
              strtoint(TS[i])).CellValue
          else
            fn_amt_total := 0;

          if trim(ss_spilt_order.ActiveSheet.GetCellObject(vCol + 1,
              strtoint(TS[i])).Text) <> '' then
            fn_disc_total := ss_spilt_order.ActiveSheet.GetCellObject(vCol + 1,
              strtoint(TS[i])).CellValue
          else
            fn_disc_total := 0;

          S := 'insert into fnt_recept_detail(' +
            'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, ' +
            'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, ' +
            'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values(' + QtdStr
            (user.pb_cmp_cd) + QtdBDMY_WO_TIME(DateNow) + QtdStr(SS) + QtdStr
            (md_rigth.FieldByName('fn_doc_type')) + QtdStr(fn_cd) + QtdStr
            (fn_amt_total) + QtdStr(fn_disc_total) + QtdStr(fn_servchr_total)
            + QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr
            (user.pb_user_cd, ')');
          STRS.Add(S);

          Paid := fn_amt_total;
          disc := fn_disc_total;

          cds_pay_balanced.Filter := 'fn_cd=''' + fn_cd + '''';
          cds_pay_balanced.Filtered := true;

          if md_rigth.FieldByName('fn_doc_type').AsString = '001' then
            if l_deposit_amt > 0 then
            // if ce_deposit.Value>0 then
            begin
              { S := 'insert into fnt_pay_deposit(op_hn, fn_deposit_no, FN_DOC_TYPE, FN_DOC_NO, FN_DEPOSIT_AMT) values ('''+
                FHN+''','''+deposit_no+''', '''+md_rigth.FieldByName('fn_doc_type').AsString+''', '''+
                ss+''', '+QtdStr(deposit_amt, 12, 2, ')');

                STRS.Add(S); }

              if l_deposit_amt - Paid >= 0 then
              begin
                l_deposit_amt_count := l_deposit_amt_count + Paid;
                l_deposit_amt := l_deposit_amt - Paid;
              end
              else
              begin
                l_deposit_amt_count := l_deposit_amt_count + l_deposit_amt;
                l_deposit_amt := 0;
              end;

              // l_deposit_amt_count := l_deposit_amt_count+paid;

              // end;
            end;

          while (not cds_pay_balanced.Eof) and ((Paid + disc) > 0) do
          begin
            amt := cds_pay_balanced.FieldByName('total_balanced').AsCurrency;
            if (Paid + disc) >= amt then
            begin
              ratio := amt / (Paid + disc);
              if ratio = 1 then
              begin
                total_amt := Paid * ratio;
              end
              else
              begin
                total_amt := Round(Paid * ratio);
              end;
              disc_amt := amt - total_amt;
              if not((total_amt = 0) and (disc_amt = 0)) then
              begin
                S :=
                  'insert into fnt_recept_detail_ipd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, ip_an, fn_pay, '
                  + 'fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values (' + QtdStr(user.pb_cmp_cd) + QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger) +
                // cds_pay_balanced.FieldByName('recno').AsString+ ','+
                  QtdStr(fn_cd) + QtdStr(FHN) + QtdStr(FAN) + QtdStr(total_amt,
                  12, 2) +
                // QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_vt_date'))+
                // QtdStr(cds_pay_balanced.FieldByName('op_vt_no'))+
                // QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_asgn_date'))+
                // QtdStr(cds_pay_balanced.FieldByName('op_asgn_no'))+
                  QtdStr(SS) + QtdStr(cds_pay_balanced.FieldByName('dr_cmp_cd')
                  ) + QtdStr(cds_pay_balanced.FieldByName('dr_cd')) + QtdStr
                  (cds_pay_balanced.FieldByName('df_cd')) + QtdStr
                  (cds_pay_balanced.FieldByName('dr_wrk_type')) + QtdStr
                  (cds_pay_balanced.FieldByName('df_amt').AsFloat) + QtdStr
                  (md_rigth.FieldByName('fn_doc_type').AsString) + QtdStr
                  (disc_amt, 12, 2, ')');
                STRS.Add(S);
              end;
              Paid := Paid - total_amt;
              disc := disc - disc_amt;
            end
            else
            begin
              if not((Paid = 0) and (disc = 0)) then
              begin
                S :=
                  'insert into fnt_recept_detail_ipd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, ip_an, fn_pay, '
                  + 'fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values (' + QtdStr(user.pb_cmp_cd) + QtdStr(cds_pay_balanced.FieldByName('recno').AsInteger) +
                // QtdStr(1)+
                  QtdStr(fn_cd) + QtdStr(FHN) + QtdStr(FAN) + QtdStr(Paid, 12,
                  2) +
                // QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_vt_date'))+
                // QtdStr(cds_pay_balanced.FieldByName('op_vt_no'))+
                // QtdBDMY_WO_TIME(cds_pay_balanced.FieldByName('op_asgn_date'))+
                // QtdStr(cds_pay_balanced.FieldByName('op_asgn_no'))+
                  QtdStr(SS) + QtdStr(cds_pay_balanced.FieldByName('dr_cmp_cd')
                  ) + QtdStr(cds_pay_balanced.FieldByName('dr_cd')) + QtdStr
                  (cds_pay_balanced.FieldByName('df_cd')) + QtdStr
                  (cds_pay_balanced.FieldByName('dr_wrk_type')) + QtdStr
                  (cds_pay_balanced.FieldByName('df_amt').AsFloat) + QtdStr
                  (md_rigth.FieldByName('fn_doc_type').AsString) + QtdStr
                  (disc, 12, 2, ')');
                STRS.Add(S);
              end;
              Paid := 0;
              disc := 0;
            end;
            cds_pay_balanced.Next;
          end;
          cds_pay_balanced.Filtered := false;
        end;
      end;

      if md_rigth.FieldByName('fn_doc_type').AsString = '001' then
      begin
        if l_deposit_amt_count > 0 then
        begin
          S :=
            'insert into fnt_pay_deposit(op_hn, fn_deposit_no, FN_DOC_TYPE, FN_DOC_NO, FN_DEPOSIT_AMT, ip_an, pb_cmp_cd) values (''' + FHN + ''',''' + deposit_no + ''', ''' + md_rigth.FieldByName('fn_doc_type').AsString + ''', ''' + SS + ''', ' + QtdStr(l_deposit_amt_count, 12, 2) + QtdStr(FAN) + QtdStr(user.pb_cmp_cd, ')');
          STRS.Add(S);
        end;
        md_cash.First;
        while not md_cash.Eof do
        begin
          S := 'insert into FNT_PAYING(pb_cmp_cd, ' +
            'FN_DOC_NO, FN_DOC_TYPE, fn_paid_cd, ' +
            'fn_bank_no, FN_PAYING, FN_PAY_NAME, FN_PAY_TYPE) values (' + QtdStr
            (user.pb_cmp_cd) + QtdStr(SS) + QtdStr
            (md_rigth.FieldByName('fn_doc_type')) + QtdStr
            (md_cash.FieldByName('fn_paid_cd')) + QtdStr
            (md_cash.FieldByName('fn_bank_no')) + QtdStr
            (md_cash.FieldByName('fn_paying')) + QtdStr
            (md_cash.FieldByName('fn_pay_name')) + QtdStr
            (md_cash.FieldByName('fn_type'), ')');
          STRS.Add(S);
          md_cash.Next;
        end;
      end;
      md_rigth.Next;
    end;

    // InsertDS.ProviderName := 'dsp_cmd';
    InsertDS.ProviderName := 'dsp_cmd_trans';
    // exec record

    VarClear(VInsert);
    VInsert := VarArrayCreate([0, STRS.count - 1], varVariant);
    for i := 0 to STRS.count - 1 do
    begin
      VInsert[i] := STRS[i];
    end;
    InsertDS.DataRequest(VInsert);
    VarClear(VInsert);
    md_rigth.First;
    while not md_rigth.Eof do
    begin
      if (md_rigth.FieldByName('fn_doc_no').AsString<>'') then
      begin
        SQLProcedure(VarArrayOf(['P_FIN_IPD_SIMB', user.pb_cmp_cd, md_rigth.FieldByName('fn_doc_no').AsString,
              md_rigth.FieldByName('fn_doc_type').AsString]));

      end;
      md_rigth.Next;
    end;

    // STRS.SaveToFile('C:\IPD.txt');
    // ErrStr := TstringList.Create;
    { for i := 0 to STRS.count-1 do
      begin
      try
      InsertDS.DataRequest(STRS[i]);
      except

      end;
      end; }
    // ErrStr.Free;
    // exec record

    S := '';
    if cb_preview.Checked then
    begin
      PRT.DeviceType := PChar('Screen');
    end
    else
    begin
      PRT.DeviceType := PChar('Printer');
    end;

    if cb_noprint.Checked then
    begin
      for i := 0 to SetDocNo.count - 1 do
      begin
        if SetDocType[i] = '001' then // ใบเสร็จรับเงิน
        begin
          if FileExists(Path + F_REPORT_PATH + 'FINIPD-001.rtm') then
          begin
            PRT.AFile := PChar(Path + F_REPORT_PATH + 'FINIPD-001.rtm');
            // PRT.PRT := PChar('FIN01_PRT');
            PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_RECEIVE);
          end
          else
          begin
            MessageDlg('หา Report ' + Path + F_REPORT_PATH +
                'FINIPD-001.rtm ไม่เจอ', mtError, [mbOK], 0);
            goto z;
            // exit;
          end;

//          if FileExists(Path + F_REPORT_PATH + 'FINIPD-001-A.rtm') then
//          begin
//            PRT.AFile := PChar(Path + F_REPORT_PATH + 'FINIPD-001-A.rtm');
//            // PRT.PRT := PChar('FIN01_PRT');
//            PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_RECEIVE);
//          end
//          else
//          begin
//            //MessageDlg('หา Report ' + Path + F_REPORT_PATH +
//            //    'FINIPD-001.rtm ไม่เจอ', mtError, [mbOK], 0);
//            //goto z;
//            // exit;
//          end;
        end;

        if SetDocType[i] = '002' then // ใบแจ้งหนี้
        begin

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

          if FileExists(Path + F_REPORT_PATH + 'FINIPD-002.rtm') then
          begin
            PRT.AFile := PChar(Path + F_REPORT_PATH + 'FINIPD-002.rtm');
            // PRT.PRT := PChar('FIN01_PRT');
            PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_INVT);
          end
          else
          begin
            MessageDlg('หา Report ' + Path + F_REPORT_PATH +
                'FINIPD-003.rtm ไม่เจอ', mtError, [mbOK], 0);
            goto z;
          end;

//          if FileExists(Path + F_REPORT_PATH + 'FINIPD-002-A.rtm') then
//          begin
//            PRT.AFile := PChar(Path + F_REPORT_PATH + 'FINIPD-002-A.rtm');
//            // PRT.PRT := PChar('FIN01_PRT');
//            PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_INVT);
//          end
//          else
//          begin
////            MessageDlg('หา Report ' + Path + F_REPORT_PATH +
////                'FINIPD-003.rtm ไม่เจอ', mtError, [mbOK], 0);
////            goto z;
//          end;
        end;

        if SetDocType[i] = '003' then // ใบแจ้งค่าใช้จ่าย
        begin
          if FileExists(Path + F_REPORT_PATH + 'FINIPD-003.rtm') then
          begin
            PRT.AFile := PChar(Path + F_REPORT_PATH + 'FINIPD-003.rtm');
            PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_EXPENSES);
            // PRT.PRT := PChar('FIN01_PRT');
          end
          else
          begin
            MessageDlg('หา Report ' + Path + F_REPORT_PATH +
                'FINIPD-003.rtm ไม่เจอ', mtError, [mbOK], 0);
            goto z;
          end;

//          if FileExists(Path + F_REPORT_PATH + 'FINIPD-003-A.rtm') then
//          begin
//            PRT.AFile := PChar(Path + F_REPORT_PATH + 'FINIPD-003-A.rtm');
//            PRT.PRT := PChar(DefaultPRT.PRT_IPD_FN_EXPENSES);
//            // PRT.PRT := PChar('FIN01_PRT');
//          end
//          else
//          begin
////            MessageDlg('หา Report ' + Path + F_REPORT_PATH +
////                'FINIPD-003.rtm ไม่เจอ', mtError, [mbOK], 0);
////            goto z;
//          end;
        end;

        S := ' (a.fn_doc_no=''' + SetDocNo[i] + ''' and a.fn_doc_type=''' +
          SetDocType[i] + ''')    ';

        if cb_select.Checked then
        begin
          SS :=
            'select sum(a.fn_paid_amt) as fn_paid_amt from fnt_recept_detail a where a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and ' + ACQtdStr(S, 3);
          cds_sum.Data := cds_sum.DataRequest(SS);
          SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
          cds_sum.Close;

          S :=
            '"select char(a.fn_doc_date, local) as fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, char(d.ip_adm_date, local) as ip_adm_date, d.ip_adm_time, '
            +
            'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '
            +
            '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name1||'' ''||h.code) '
            + 'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, ''' + SS + ''' as CurStr, ''' + user.pb_user_des +
            ''' as user_name, '
            + '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||d.ip_att_dr1||'']'') as DR_DES, '
            + 'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, '
            + 'h.billaddress, ' + 'char(d.ip_dischr_date, local) as ip_dischr_date, d.ip_dischr_time, ' +
             'char(date(a.pb_now), local)||'' ''||char(time(a.pb_now), local) as pb_now, x.PB_DEP_DES, d.IP_ADM_TO_RM, '
//             + '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date, '
             +'(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date, '
            // + 'd.ip_misc_memo, b.op_id_no, h.taxno, a.op_sale, GetUser(a.pb_cmp_cd, a.op_sale) as sale, GetUser(a.pb_cmp_cd, w.ip_care_user) as care_user '
             + 'd.ip_misc_memo, b.op_id_no, h.taxno, a.op_sale, GetUser(a.pb_cmp_cd, a.op_sale) as sale '
             + 'from fnt_recept_head a ' + 'left join opm_pt b on(b.op_hn=a.op_hn) '
             + 'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '
             + 'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) '
             + 'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) '
             + 'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '
             + 'left join bcar h on(h.code=a.ar_cd) '
             + 'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '
             + 'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '
             + 'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) '
             + 'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '
             + 'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '
             + 'left join pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD and x.PB_DEP_CMP_CD=a.pb_cmp_cd) '
             //+ 'left join IPM_CARE_USER w on (w.pb_cmp_cd=a.pb_cmp_cd and w.ip_an=a.ip_an) '
             + 'where a.ip_an<>'''' and a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and ' + ACQtdStr(S, 3) + ' order by a.fn_doc_no "';
          if cb_simb.Checked then
          begin
            S := S +
            ';"select a.fn_doc_no, b.pb_des as fn_cd_des, '''' as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
            'from FNT_RECEPT_DETAIL_SIMB a '
            + 'left join PBM_SIMB b on (b.pb_cd=a.pb_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type AND a.FN_STATUS ='''' order by b.orderby"';
          end
          else
          begin
            S := S +
            ';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
            'from fnt_recept_detail a '
            + 'left join fnm_code b on (b.fn_cd=a.fn_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type and a.fn_doc_date=:fn_doc_date order by double(b.fn_cd)"';
          end;

          MISC.App := Application;
          MISC.RemoteServer := cds_update.RemoteServer;
          MISC.user := user;
          PRT.command_str1 := PChar(S);
          PRT.Company := PChar('กล้วยน้ำไทย');
          PRT.Address := PChar('');
        end
        else
        begin
          SS :=
            'select sum(a.fn_paid_amt) as fn_paid_amt from fnt_recept_detail a where a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and ' + ACQtdStr(S, 3);
          cds_sum.Data := cds_sum.DataRequest(SS);
          SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
          cds_sum.Close;

          S :=
            '"select a.fn_doc_date, a.pb_cmp_cd, a.op_hn, l.op_hn_local, a.ip_an, a.fn_doc_no, d.ip_adm_date, d.ip_adm_time, '
            +
            'a.fn_doc_type, x.fn_doc_des, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, '
            +
            '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as now_name, (h.firstname||'' ''||h.name2||'' ''||h.code) '
            + 'as ar, k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, ''' + SS + ''' as CurStr, ''' + user.pb_user_des_e +
            ''' as user_name, '
            + '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_name||'' [''||g.em_cd||'']'') as DR_DES, '
            + 'a.fn_pay_sts, (v.pb_pfx_des||'' ''||v.em_name||'' ''||v.em_sname) as fn_user, a.pb_now, h.billaddress, '
            + 'd.ip_dischr_date, d.ip_dischr_time, a.pb_now, x.PB_DEP_DES, d.IP_ADM_TO_RM, '
//            + '(case when (d.ip_dischr_date-d.ip_adm_date)=0 then 1 else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date)) end) as hos_date, '
            + '(case when timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date)))=0 then 1 else timestampdiff(16, char(TIMESTAMP(d.ip_dischr_date)-TIMESTAMP(d.ip_adm_date))) end) as hos_date, '
            //+ 'd.ip_misc_memo, b.op_id_no, h.taxno, a.op_sale, GetUser(a.pb_cmp_cd, a.op_sale) as sale, GetUser(a.pb_cmp_cd, w.ip_care_user) as care_user '
            + 'd.ip_misc_memo, b.op_id_no, h.taxno, a.op_sale, GetUser(a.pb_cmp_cd, a.op_sale) as sale '
            + 'from fnt_recept_head a ' + 'left join opm_pt b on(b.op_hn=a.op_hn) '
            + 'left join opm_pt_local l on(l.op_hn=a.op_hn and l.pb_cmp_cd=a.pb_cmp_cd) '
            + 'left join fnm_document_type x on(x.fn_doc_type=a.fn_doc_type) '
            + 'left join ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn and d.ip_an=a.ip_an) '
            + 'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '
            + 'left join bcar h on(h.code=a.ar_cd) ' + 'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '
            + 'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '
            + 'left join emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd and g.em_cd=d.ip_att_dr1) '
            + 'left join scm_user_detail u on(u.pb_user=a.pb_user_now and u.pb_cmp_cd=a.pb_cmp_cd) '
            + 'left join emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd and v.em_cd=u.em_cd) '
            + 'left join pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD and x.PB_DEP_CMP_CD=a.pb_cmp_cd) '
            //+ 'left join IPM_CARE_USER w on (w.pb_cmp_cd=a.pb_cmp_cd and w.ip_an=a.ip_an) '
            + 'where a.pb_cmp_cd=''' + user.pb_cmp_cd + ''' and ' + ACQtdStr(S, 3) + ' order by a.fn_doc_no "';
          if cb_simb.Checked then
          begin
            S := S +
            ';"select a.fn_doc_no, b.pb_des as fn_cd_des, '''' as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, '''' as fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total ' +
            'from FNT_RECEPT_DETAIL_SIMB a '
            + 'left join PBM_SIMB b on (b.pb_cd=a.pb_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type AND a.FN_STATUS ='''' order by b.orderby"';
          end
          else
          begin
          S := S +
            ';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_servchr_amt, a.fn_disc_amt, (a.fn_paid_amt) as fn_total '
            +
            'from fnt_recept_detail a ' + 'left join fnm_code b on (b.fn_cd=a.fn_cd) ' + 'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type order by double(b.fn_cd) "';
          end;
          MISC.App := Application;
          MISC.RemoteServer := cds_update.RemoteServer;
          MISC.user := user;
          PRT.command_str1 := PChar(S);
          PRT.Company := PChar('กล้วยน้ำไทย');
          PRT.Address := PChar('');
        end;
        dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
        file1 := PRT.AFile;
        file1 := Copy(file1, 0, length(file1)-4);
        PRT.AFile := PWideChar(file1 + '-A.rtm');
        if FileExists(PRT.AFile) then
        begin
          dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down, cb_preview.Checked);
        end;
      z :

      end;
    end;
  finally
    STRS.Free;
    SetDocType.Free;
    SetDocNo.Free;
    InsertDS.Free;
    TS.Free;
    ModalResult := ID_OK;
    ss_spilt_order.EndUpdate;
  end;
end;

procedure TFinIPDOrderRigthFrm.BitBtn1Click(Sender: TObject);
begin
  // cxComboBox1.Text := CheckAmount(FNMOP_StartCol);
end;

procedure TFinIPDOrderRigthFrm.Button1Click(Sender: TObject);
begin
  Save2ServerSplit;
end;

procedure TFinIPDOrderRigthFrm.ss_spilt_orderExit(Sender: TObject);
var
  B: TBookmark;
  i, j, vCol: Integer;
  Amount: Currency;
  S: string;
  C, Total: Currency;
  CX: Integer;
label x;

begin
  CX := 1;
  md_rigth.First;
  while not md_rigth.Eof do
  begin
    // if md_rigth.FieldByName('fn_pay_cd').AsString='1' then
    if md_rigth.FieldByName('fn_doc_type').AsString = '001' then
    begin
      goto x;
    end;
    CX := CX + 1;
    md_rigth.Next;
  end;
  exit;
x :
  md_cash.First;
  C := 0;
  if md_cash.State <> dsBrowse then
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

  CX := 8 + (CX - 1) * 3;
  Total := ss_spilt_order.ActiveSheet.GetCellObject(CX, 47).CellValue;
  ce_paid.Value := Total - C;

end;
{ var
  B: TBookmark;
  i, j, vCol: integer;
  //SaveAmount: TStringList;
  Amount: Currency;
  S: string;
  begin
  B := md_rigth.GetBookmark;
  md_rigth.DisableControls;
  try
  while not md_rigth.Eof do
  begin
  if trim(md_rigth.FieldByName('fn_pay_cd').AsString)='1' then
  begin
  vCol := FNMOP_StartCol+((md_rigth.RecNo-1)*FNMOP_IntervalCol);
  S := CheckAmount(vCol);
  Amount := 0;
  if S<>'' then
  begin
  Amount := ss_spilt_order.ActiveSheet.GetCellObject(vCol, 48).CellValue;
  end;
  end;
  md_rigth.Next;
  end;
  finally
  md_rigth.EnableControls;
  md_rigth.GotoBookmark(B);
  end;
  end;
}

procedure TFinIPDOrderRigthFrm.g_split_orderDBTableView1EditKeyDown
  (Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if not(ssShift in Shift) then
    if (ssAlt in Shift) then
      if not(ssCtrl in Shift) then
        case Key of
          VK_RETURN:
            begin
              sendmessage(handle, WM_NEXTDLGCTL, 0, 0);
            end;
        end;
end;

procedure TFinIPDOrderRigthFrm.ss_spilt_orderKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  P: TPoint;
  i: Integer;
  PAY, disc: double;
begin
  { if not (ssShift in Shift) then
    if (ssAlt in Shift)  then
    if not (ssCtrl in Shift)    then
    case key of
    VK_RETURN: begin
    //sendmessage(handle, WM_NEXTDLGCTL, 0, 0);
    TCashFra(Cash).ce_paid.SetFocus;
    end;
    end; }
  if (not(ssDouble in Shift)) and (not(ssRight in Shift)) and
    (not(ssLeft in Shift)) and (not(ssMiddle in Shift)) and
    (not(ssLeft in Shift)) and (not(ssShift in Shift)) and
    (not(ssAlt in Shift)) then
  begin
    if (ssCtrl in Shift) then
      case Key of
        vk_F4:
          begin
            P := ss_spilt_order.ActiveCell;
            if ss_spilt_order.ActiveSheet.GetCellObject(P.x - 1, P.Y)
              .Text = '' then
              exit;
            if (P.Y >= 5) and (P.Y <= 46) then
            begin
              i := P.x - 9;
              if i < 0 then
                exit;
              if (i = 0) or (odd(i)) then
              begin
                PAY := 0;
                disc := 0;
                for i := 0 to Record_count - 1 do
                begin
                  if ss_spilt_order.ActiveSheet.GetCellObject(P.x - 1, i + 5)
                    .Text <> '' then
                    PAY := PAY + ss_spilt_order.ActiveSheet.GetCellObject
                      (P.x - 1, i + 5).CellValue;

                  if ss_spilt_order.ActiveSheet.GetCellObject(P.x, i + 5)
                    .Text <> '' then
                    disc := disc + ss_spilt_order.ActiveSheet.GetCellObject
                      (P.x, i + 5).CellValue;

                end;
                FrmOPDDiscount.cxCurrencyEdit1.Value := PAY + disc;
                FrmOPDDiscount.Caption := 'ส่วนลดทั้งหมด %';
                if FrmOPDDiscount.ShowModal = ID_OK then
                begin
                  for i := 0 to Record_count - 1 do
                  begin
                    PAY := ss_spilt_order.ActiveSheet.GetCellObject(P.x, i + 5)
                      .CellValue + ss_spilt_order.ActiveSheet.GetCellObject
                      (P.x - 1, i + 5).CellValue;
                    // ss_spilt_order.ActiveSheet.GetCellObject(P.X-1, i+5).Text := FloatToStr(PAY);
                    // ss_spilt_order.ActiveSheet.GetCellObject(P.X, i+5).Text := '0';

                    disc := PAY * strtoint(FrmOPDDiscount.ce_percent.Text)
                      / 100;
                    ss_spilt_order.ActiveSheet.GetCellObject(P.x, i + 5)
                      .Text := FloatToStr(Round(disc));
                    ss_spilt_order.ActiveSheet.GetCellObject(P.x - 1, i + 5)
                      .Text := FloatToStr(Round(PAY - disc));
                  end;
                end;
              end;
            end;
          end;
      end;
  end;

  if (not(ssDouble in Shift)) and (not(ssRight in Shift)) and
    (not(ssLeft in Shift)) and (not(ssMiddle in Shift)) and
    (not(ssLeft in Shift)) and (not(ssShift in Shift)) and
    (not(ssAlt in Shift)) and (not(ssCtrl in Shift)) then
  begin
    case Key of
      vk_F4:
        begin
          P := ss_spilt_order.ActiveCell;
          if ss_spilt_order.ActiveSheet.GetCellObject(P.x - 1, P.Y)
            .Text = '' then
            exit;
          if (P.Y >= 5) and (P.Y <= 46) then
          begin
            i := P.x - 9;
            if i < 0 then
              exit;
            if (i = 0) or (odd(i)) then
            begin
              if ss_spilt_order.ActiveSheet.GetCellObject(P.x - 1, P.Y)
                .Text <> '' then
                PAY := ss_spilt_order.ActiveSheet.GetCellObject(P.x - 1, P.Y)
                  .CellValue
              else
                PAY := 0;

              if ss_spilt_order.ActiveSheet.GetCellObject(P.x, P.Y)
                .Text <> '' then
                disc := ss_spilt_order.ActiveSheet.GetCellObject(P.x, P.Y)
                  .CellValue
              else
                disc := 0;

              FrmOPDDiscount.cxCurrencyEdit1.Value := PAY + disc;

              if FrmOPDDiscount.ShowModal = ID_OK then
              begin
                ss_spilt_order.ActiveSheet.GetCellObject(P.x, P.Y)
                  .Text := FloatToStr
                  (Round(FrmOPDDiscount.cxCurrencyEdit1.Value * strtoint
                      (FrmOPDDiscount.ce_percent.Text) / 100));
                ss_spilt_order.ActiveSheet.GetCellObject(P.x - 1, P.Y)
                  .Text := FloatToStr
                  (Round(FrmOPDDiscount.cxCurrencyEdit1.Value -
                      ss_spilt_order.ActiveSheet.GetCellObject(P.x,
                      P.Y).CellValue));
              end;
            end;
          end;
        end;
    end;
  end;

end;

{ var
  P: TPoint;
  i: integer;
  begin
  if not (ssShift in Shift) then
  if (ssAlt in Shift)  then
  if not (ssCtrl in Shift)    then
  case key of
  VK_RETURN: begin
  //sendmessage(handle, WM_NEXTDLGCTL, 0, 0);
  TCashFra(Cash).ce_paid.SetFocus;
  end;
  end;
  if not (ssShift in Shift) then
  if not (ssAlt in Shift)  then
  if not (ssCtrl in Shift) then
  begin
  if (key=vk_F4) then
  begin
  P := ss_spilt_order.ActiveCell;
  if ss_spilt_order.ActiveSheet.GetCellObject(P.X,P.Y-1).Text='' then
  exit;
  if (P.Y>=5) and (P.Y<=46) then
  begin
  i := P.X-9;
  if i<0 then
  exit;
  if (i=0) or (odd(i)) then
  begin
  FrmOPDDiscount.cxCurrencyEdit1.Value := ss_spilt_order.ActiveSheet.GetCellObject(P.X-1,P.Y).CellValue+ss_spilt_order.ActiveSheet.GetCellObject(P.X,P.Y).CellValue;
  if FrmOPDDiscount.ShowModal=id_ok then
  begin
  ss_spilt_order.ActiveSheet.GetCellObject(P.X,P.Y).Text := FloatToStr(FrmOPDDiscount.cxCurrencyEdit1.Value*StrToInt(FrmOPDDiscount.ce_percent.Text)/100);
  ss_spilt_order.ActiveSheet.GetCellObject(P.X-1,P.Y).text   := FloatToStr(FrmOPDDiscount.cxCurrencyEdit1.Value-ss_spilt_order.ActiveSheet.GetCellObject(P.X,P.Y).CellValue);
  end;
  end;
  end;
  end;
  end;

  end;
}
procedure TFinIPDOrderRigthFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  // if ShowCashFrm<> nil then
  // ShowCashFrm.Free;
  // FrmOPDDiscount.Free;
end;

procedure TFinIPDOrderRigthFrm.ss_spilt_orderEnter(Sender: TObject);
begin
  if ShowCashFrm <> nil then
    ShowCashFrm.Hide;
end;

procedure TFinIPDOrderRigthFrm.g_split_orderEnter(Sender: TObject);
begin
  if ShowCashFrm <> nil then
    ShowCashFrm.Hide;
end;

procedure TFinIPDOrderRigthFrm.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
  ss_spilt_order.SetFocus;
end;

procedure TFinIPDOrderRigthFrm.md_cashBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsEdit) or (DataSet.State = dsInsert) then
  begin
    if trim(DataSet.FieldByName('fn_paid_cd').AsString) = 'CAS' then
    begin
      ce_paying.Value := DataSet.FieldByName('fn_paying').AsCurrency;
    end;
  end;

end;

procedure TFinIPDOrderRigthFrm.b_exitClick(Sender: TObject);
begin
  Close;
end;

procedure TFinIPDOrderRigthFrm.at_addExecute(Sender: TObject);
begin
  md_cash.Append;
  cb_bank.Enabled := true;
  e_bank_no.Enabled := true;
  ce_paids.Enabled := true;

  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_del.Enabled := false;
  b_save.Enabled := true;
  b_cancel.Enabled := true;
  cb_bank.SetFocus;
end;

procedure TFinIPDOrderRigthFrm.at_editExecute(Sender: TObject);
begin
  md_cash.Edit;

  cb_bank.Enabled := true;
  e_bank_no.Enabled := true;
  ce_paids.Enabled := true;

  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_del.Enabled := false;
  b_save.Enabled := true;
  b_cancel.Enabled := true;
  cb_bank.SetFocus;
end;

procedure TFinIPDOrderRigthFrm.at_delExecute(Sender: TObject);
begin
  if md_cash.RecordCount > 0 then
    md_cash.Delete;

end;

procedure TFinIPDOrderRigthFrm.at_cancelExecute(Sender: TObject);
begin
  md_cash.cancel;
  cb_bank.Enabled := false;
  e_bank_no.Enabled := false;
  ce_paids.Enabled := false;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_del.Enabled := true;
  b_save.Enabled := false;
  b_cancel.Enabled := false;

end;

procedure TFinIPDOrderRigthFrm.at_saveExecute(Sender: TObject);
begin
  if ce_paids.Value<=0 then
  begin
    MessageDlg('จำนวนเงินต้องมีค่ามากกว่า ศุนย์', mtError, [mbOK], 0);
    Exit;
  end;
  md_cash.Post;
  cb_bank.Enabled := false;
  e_bank_no.Enabled := false;
  ce_paids.Enabled := false;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_del.Enabled := true;
  b_save.Enabled := false;
  b_cancel.Enabled := false;

end;

procedure TFinIPDOrderRigthFrm.at_printExecute(Sender: TObject);
var
  C, Total: Currency;
  B: TBookmark;
  CX, i: Integer;
  S, s1: string;

label x;
begin
  md_cash.First;
  while not md_cash.eof do
  begin
    if (md_cash.FieldByName('fn_paying').AsCurrency<=0) then
    begin
      MessageDlg('จำนวนเงินต้องมีค่ามากกว่า ศุนย์', mtError, [mbOK], 0);
      Exit;
    end;
    md_cash.Next;
  end;
  md_cash.First;
  FSale := '';
  if DefaultHN.Sale = 'Y' then
  begin
    frmSale := TfrmSale.Create(self);
    try
      if frmSale.ShowModal = id_cancel then
        exit;
      FSale := frmSale.e_doctor_cd.Text;
    finally
      frmSale.Free;
    end;
  end;

  deposit_amt := ce_deposit.Value;
  CX := 1;
  md_rigth.First;
  while not md_rigth.Eof do
  begin
    if md_rigth.FieldByName('fn_doc_type').AsString = '001' then
    begin
      goto x;
    end;
    CX := CX + 1;
    md_rigth.Next;
  end;
  Save2ServerSplit;
  exit;
x :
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

  CX := 8 + (CX - 1) * 3;
  Total := ss_spilt_order.ActiveSheet.GetCellObject(CX, 47).CellValue;

  // Total := Total+ss_spilt_order.ActiveSheet.GetCellObject(CX+1, 47).CellValue;

  // KNT2

  { try
    s1 := ' 1=1 ';
    cds_cut.DisableControls;
    cds_cut.First;
    for i := 0 to cds_cut.RecordCount-2 do
    begin
    s1 := s1+' and fn_cd=''' + cds_cut.FieldByName('fn_cd').AsString+''' ';
    cds_cut.next;
    end;
    s1 := s1+' and fn_cd=''' + cds_cut.FieldByName('fn_cd').AsString+''' ';
    finally
    cds_cut.EnableControls;
    end; }
  // KNT2
  // cds_cut1.CommandText := 'select sum() from fnt_ip_keep where '+s1;

  ShowCashFrm.Total := Total;
  ShowCashFrm.credit := Total - C - deposit_amt;
  ShowCashFrm.RzLEDDisplay3.Caption := FormatCurr('#,##0.00', deposit_amt);
  ShowCashFrm.led_play1.Caption := FormatCurr('#,##0.00', Total);
  ShowCashFrm.led_play3.Caption := FormatCurr('#,##0.00', C);
  ShowCashFrm.RzLEDDisplay2.Caption := FormatCurr('#,##0.00',
    Total - C - deposit_amt);
  ShowCashFrm.Left := Screen.Width - ShowCashFrm.Width;
  ShowCashFrm.Top := 0;
  ShowCashFrm.ce_paid.Value := 0;
  ShowCashFrm.RzLEDDisplay1.Caption := '0.00';
  ShowCashFrm.Timer1.Enabled := true;
  ShowCashFrm.led_play4.Caption := '0.00';
  // ShowCashFrm.l_name.Caption :=
  if ShowCashFrm.ShowModal = ID_OK then
  begin
    ShowCashFrm.Timer1.Enabled := false;
    try
      // frmMessageWaiting.Show;
      MessageWaiting;
      Save2ServerSplit;
    finally
      // frmMessageWaiting.Hide;
      MessageWaiting(false);
    end;
  end;
  ShowCashFrm.Timer1.Enabled := false;
end;

procedure TFinIPDOrderRigthFrm.at_exitExecute(Sender: TObject);
begin
  Close;
end;

procedure TFinIPDOrderRigthFrm.at_rg_addExecute(Sender: TObject);
var
  frmIPDRight: TfrmIPDRight;
begin
  //
  frmIPDRight := TfrmIPDRight.Create(self);
  try
    // frmRight.g_split_orderDBTableView1.DataController.DataSource := ds_cash;
    frmIPDRight.md_rigth := md_rigth;
    frmIPDRight.at_add.Execute;
    // md_rigth.Append;
    frmIPDRight.ShowModal;
  finally
    frmIPDRight.Free;
  end;
end;

procedure TFinIPDOrderRigthFrm.at_rg_editExecute(Sender: TObject);
var
  frmIPDRight: TfrmIPDRight;

begin
  //
  frmIPDRight := TfrmIPDRight.Create(self);
  try
    // frmRight.g_split_orderDBTableView1.DataController.DataSource := ds_cash;
    frmIPDRight.md_rigth := md_rigth;
    frmIPDRight.at_edit.Execute;
    // md_rigth.Edit;
    frmIPDRight.ShowModal;
  finally
    frmIPDRight.Free;
  end;
end;

procedure TFinIPDOrderRigthFrm.ce_paidsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not(ssCtrl in Shift) then
    if not(ssAlt in Shift) then
      if not(ssShift in Shift) then
      begin
        case Key of
          VK_RETURN:
            at_save.Execute;
        end;
      end;
end;

procedure TFinIPDOrderRigthFrm.ss_spilt_orderCellChange(Sender: TcxSSBookSheet;
  const ACol, ARow: Integer);
var
  i: Integer;
  Total: double;
  Price, Discount: double;
begin
  if ACol = 0 then
    exit;
  if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).Text) = '' then
    exit;
  if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol - 1, ARow).Text)
    = '' then
    exit;

  if (ARow >= 5) and (ARow <= 46) then
  begin
    i := ACol - 9;
    if i < 0 then
      exit;
    if (i = 0) or (odd(i)) then
    begin
      if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol - 1, ARow).Text)
        <> '' then
        Price := ss_spilt_order.ActiveSheet.GetCellObject(ACol - 1, ARow)
          .CellValue
      else
        Price := 0;

      if trim(ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).Text)
        <> '' then
        Discount := ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow)
          .CellValue
      else
        Discount := 0;

      Total := FDiscount + Price;

      if ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).CellValue = 0 then
      begin
        ss_spilt_order.ActiveSheet.GetCellObject(ACol - 1, ARow)
          .Text := FloatToStr(ss_spilt_order.ActiveSheet.GetCellObject
            (ACol - 1, ARow).CellValue + FDiscount);
        exit;
      end;
      ss_spilt_order.ActiveSheet.GetCellObject(ACol - 1, ARow).Text :=
        FloatToStr(Total - ss_spilt_order.ActiveSheet.GetCellObject(ACol,
          ARow).CellValue);

      if ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).CellValue < 0 then
      begin
        showmessage('ค่าส่วนลดจะติดลบไม่ได้');
        ss_spilt_order.OnEditing := nil;
        ss_spilt_order.OnCellChange := nil;
        ss_spilt_order.ActiveSheet.GetCellObject(ACol - 1, ARow)
          .Text := FloatToStr(FPrice);
        ss_spilt_order.ActiveSheet.GetCellObject(ACol, ARow).Text := FloatToStr
          (FDiscount);
        ss_spilt_order.OnEditing := ss_spilt_orderEditing;
        ss_spilt_order.OnCellChange := ss_spilt_orderCellChange;
      end;

      { if FDiscount>0 then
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
        end; }
    end;
  end;
end;

procedure TFinIPDOrderRigthFrm.FormCreate(Sender: TObject);
begin
  FrmOPDDiscount := TFrmOPDDiscount.Create(self);
end;

procedure TFinIPDOrderRigthFrm.cxButton1Click(Sender: TObject);
var
  Key: Word;
begin
  Key := vk_F4;
  ss_spilt_orderKeyDown(nil, Key, []);
end;

procedure TFinIPDOrderRigthFrm.cxButton2Click(Sender: TObject);
var
  Key: Word;
begin
  Key := vk_F4;
  ss_spilt_orderKeyDown(nil, Key, [ssCtrl]);
end;

procedure TFinIPDOrderRigthFrm.b_refClick(Sender: TObject);
begin
  //

end;

procedure TFinIPDOrderRigthFrm.b_arconditionClick(Sender: TObject);
var
  S, fn_ar_cd: string;
  start, rec, ItemValue, ItemValue1: Integer;
  v1, v2: Integer;
  end_record: Boolean;
  P: Pointer;

  function AR_Point(end_point: Integer): string;
  var
    C: Integer;
  begin
    md_rigth.First;
    for C := 1 to end_point - 1 do
    begin
      md_rigth.Next;
    end;

    result := md_rigth.FieldByName('fn_ar_cd').AsString;
  end;

  procedure AR_Discount(A, B: Integer);
  begin
    while end_record do
    begin
      if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(A, rec).CellValue)
        = '' then
      begin
        v1 := 0;
      end
      else
      begin
        v1 := Round(ss_spilt_order.ActiveSheet.GetCellObject(A, rec).CellValue);
      end;

      if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(B, rec).CellValue)
        = '' then
      begin
        v2 := 0;
      end
      else
      begin
        v2 := Round(ss_spilt_order.ActiveSheet.GetCellObject(B, rec).CellValue);
      end;

      cds_ar_des.Filter := 'fn_code=' + QtdStr
        (VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(0, rec).CellValue),
        '');
      cds_ar_des.Filtered := true;
      if cds_ar_des.RecordCount = 1 then
      begin
        ItemValue := v1 + v2;
        ItemValue1 := Round((ItemValue * cds_ar_des.FieldByName('ar_discount')
              .AsInteger) / 100);
        ss_spilt_order.ActiveSheet.GetCellObject(A, rec).Text := inttostr
          (ItemValue - ItemValue1);
        ss_spilt_order.ActiveSheet.GetCellObject(B, rec).Text := inttostr
          (ItemValue1);
      end;

      inc(rec);
      if VarToStr(ss_spilt_order.ActiveSheet.GetCellObject(0, rec).CellValue)
        = '' then
      begin
        end_record := false;
      end;
    end;
  end;

begin
  P := md_rigth.GetBookmark;
  try
    if (ss_spilt_order.ActiveCell.x >= 8) and
      (ss_spilt_order.ActiveCell.x <= 10) then
    begin
      start := 1;
      fn_ar_cd := AR_Point(1);
    end
    else if (ss_spilt_order.ActiveCell.x >= 11) and
      (ss_spilt_order.ActiveCell.x <= 13) then
    begin
      start := 2;
      fn_ar_cd := AR_Point(2);
    end
    else if (ss_spilt_order.ActiveCell.x >= 14) and
      (ss_spilt_order.ActiveCell.x <= 16) then
    begin
      start := 3;
      fn_ar_cd := AR_Point(3);
    end
    else if (ss_spilt_order.ActiveCell.x >= 17) and
      (ss_spilt_order.ActiveCell.x <= 19) then
    begin
      start := 4;
      fn_ar_cd := AR_Point(4);
    end
    else if (ss_spilt_order.ActiveCell.x >= 20) and
      (ss_spilt_order.ActiveCell.x <= 22) then
    begin
      start := 5;
      fn_ar_cd := AR_Point(5);
    end;

    if fn_ar_cd = '' then
    begin
      MessageDlg('ไม่มีรหัสบริษัท', mtError, [mbOK], 0);
      exit;
    end;

    cds_ar_des.Close;
    cds_ar_des.CommandText := 'select name1 from bcar where code=' + QtdStr
      (fn_ar_cd, ' ');
    cds_ar_des.Open;
    // cds_ar_des.Data := cds_ar_des.DataRequest(cds_ar_des.CommandText);

    if MessageDlg('คุณต้องการทำส่วนของลด ' + cds_ar_des.FieldByName('name1')
        .AsString + ' หรือใหม่?', mtInformation, [mbNo, mbOK], 0) = mrNo then
      exit;
    ss_spilt_order.OnEditing := nil;
    ss_spilt_order.OnCellChange := nil;
    with dm_master do
    begin
      cds_ar_des.Close;
      cds_ar_des.CommandText :=
        'select * from AR_INVOICE_CONDITION where ar_type=''I'' and ar_code=' +
        QtdStr(fn_ar_cd, ' ');
      // cds_ar_des.Data := cds_ar_des.DataRequest(cds_ar_des.CommandText);
      cds_ar_des.Open;
      end_record := true;
      rec := 5;
      case start of
        1:
          begin
            AR_Discount(8, 9);
          end;
        2:
          begin
            AR_Discount(11, 12);
          end;
        3:
          begin
            AR_Discount(14, 15);
          end;
        4:
          begin
            AR_Discount(17, 18);
          end;
        5:
          begin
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

end.
