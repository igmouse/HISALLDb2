unit PayoutUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, StdCtrls, cxButtons, cxContainer,
  cxEdit, cxTextEdit, cxPC, cxControls, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, DB, cxDBData, cxCurrencyEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, ActnList, cxMaskEdit,
  cxDropDownEdit, cxCalendar, commonkhs, DBClient, CommonDll, cxCheckBox,
  siComp, cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  ComCtrls, dxCore, cxDateUtils, cxNavigator;

type
  TfrmPayout = class(TForm)
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    Label1: TLabel;
    Label7: TLabel;
    e_ptname: TcxTextEdit;
    e_lhn: TcxTextEdit;
    e_doc_no: TcxTextEdit;
    Label2: TLabel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    Label3: TLabel;
    b_payout: TcxButton;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    b_doc: TcxButton;
    at_list: TActionList;
    at_payout_doc_no: TAction;
    at_doc_no: TAction;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    de_doc_date: TcxDateEdit;
    cds_payout: TClientDataSet;
    ds_payout: TDataSource;
    cds_payoutPB_CMP_CD: TStringField;
    cds_payoutFN_DOC_DATE: TDateField;
    cds_payoutFN_DOC_NO: TStringField;
    cds_payoutFN_DOC_TYPE: TStringField;
    cds_payoutFN_CD: TStringField;
    cds_payoutFN_DES: TStringField;
    cds_payoutFN_PAY_AMT: TFloatField;
    cds_payoutFN_PAID_AMT: TFloatField;
    cds_payoutfn_payout_amt: TFloatField;
    cds_payoutfn_payout: TFloatField;
    b_retireall: TcxButton;
    at_retireall: TAction;
    l_doc_no: TLabel;
    InsertDS: TClientDataSet;
    cds_head: TClientDataSet;
    cds_insert: TClientDataSet;
    Label4: TLabel;
    cb_preview: TcxCheckBox;
    cb_select_t_e: TcxCheckBox;
    e_an: TcxTextEdit;
    Label5: TLabel;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    cds_payoutfn_disc: TFloatField;
    siLang1: TsiLang;
    procedure FormShow(Sender: TObject);
    procedure cds_payoutCalcFields(DataSet: TDataSet);
    procedure at_payout_doc_noExecute(Sender: TObject);
    procedure at_retireallExecute(Sender: TObject);
    procedure at_doc_noExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    c_hn,
    c_doc_type : string; // c= class
    c_vat: double;
    c_vat_extent: string;
    procedure GetDB;
  end;

var
  frmPayout: TfrmPayout;

// p= procedure f=function
function ExecPayout(p_doc_no, p_doc_type, p_hn, p_hn_local, p_ip_an, p_ptname: string; p_doc_date: TDateTime): boolean;

implementation

uses dmMasterUnit, dmPrintUnit, MainUnit, ShowCashPayoutUnit;

{$R *.dfm}

function ExecPayout(p_doc_no, p_doc_type, p_hn, p_hn_local, p_ip_an, p_ptname: string; p_doc_date: TDateTime): boolean;
begin
  result := false;
  with frmPayout do
  begin
    frmPayout := TfrmPayout.Create(application);
    try
      e_doc_no.Text := p_doc_no;
      de_doc_date.Date := p_doc_date;
      e_lhn.Text := p_hn_local;
      e_ptname.Text := p_ptname;
      c_hn := p_hn;
      c_doc_type := p_doc_type;
      e_an.Text := p_ip_an;
      l_doc_no.Caption := '';
      GetDB;
      frmPayout.ShowModal;
      result := at_doc_no.Enabled;
    finally
      freeandnil(frmPayout);
    end;
  end;
end;

procedure TfrmPayout.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TfrmPayout.GetDB;
var
  s: String;
begin
  s := 'select * from fnt_recept_head where pb_cmp_cd='+
    QtdStr(User.pb_cmp_cd, ' and fn_doc_type=')+
    QtdStr(c_doc_type, ' and fn_doc_no=')+
    QtdStr(e_doc_no.Text, '');
  cds_head.Data := cds_head.DataRequest(s);

  c_vat := cds_head.fieldByName('fn_vat').AsFloat;
  c_vat_extent := cds_head.fieldByName('fn_vat_extent').AsString;
  s := 'select * from V_FIN_PAYOUT1 where PB_CMP_CD='+
    QtdStr(user.pb_cmp_cd, ' and fn_doc_type=')+
    QtdStr(c_doc_type, ' and fn_doc_no=')+
    qtdstr(e_doc_no.Text, '');
  cds_payout.Data := cds_payout.DataRequest(s);
end;

procedure TfrmPayout.cds_payoutCalcFields(DataSet: TDataSet);
begin
  //DataSet.FieldByName('FN_PAY_AMTNET').AsFloat := DataSet.FieldByName('FN_PAY_AMT').AsFloat+(DataSet.FieldByName('FN_PAY_AMT').AsFloat*c_vat/100);
  //DataSet.FieldByName('FN_PAID_AMTNET').AsFloat := DataSet.FieldByName('FN_PAID_AMT').AsFloat+(DataSet.FieldByName('FN_PAY_AMT').AsFloat*c_vat/100);
  DataSet.FieldByName('fn_payout_amt').AsFloat :=
    DataSet.FieldByName('FN_PAY_AMT').AsFloat-DataSet.FieldByName('FN_PAID_AMT').AsFloat;
end;

procedure TfrmPayout.at_payout_doc_noExecute(Sender: TObject);
var
  V: OleVariant;
  ss: string;
  DateNow: TDatetime;
  SQL: string;
  b: TBookmark;
  vc, d: Double;
  function check:boolean;
  begin
    result := false;
    b := cds_payout.GetBookmark;
    cds_payout.First;
    cds_payout.DisableControls;
    try
      while not cds_payout.Eof do
      begin
        if cds_payout.FieldByName('fn_payout').AsFloat>0 then
        begin
          result := true;
          exit;
        end;
        cds_payout.Next;
      end;
    finally
      cds_payout.GotoBookmark(b);
      cds_payout.EnableControls;
    end;
  end;  
begin
  //========  =========\\
  if not check then
  begin
    MessageDlg('ในรายการเป็นศูนย์หมด', mtError, [mbOK], 0);
    exit;
  end;  
  if MessageDlg('คุณต้องการออกเอกสารใหม่หรือใม่', mtInformation, [mbOK,mbCancel], 0)=mrcancel then
    exit;

  frmPayoutPaid := TfrmPayoutPaid.Create(Application);
  try
    b := cds_payout.GetBookmark;
    cds_payout.DisableControls;
    vc := 0;
    d := 0;
    cds_payout.First;
    while not cds_payout.Eof do
    begin
      vc := vc+cds_payout.FieldByName('fn_payout').AsFloat;
      d := d+cds_payout.FieldByName('fn_disc').AsFloat;
      cds_payout.Next;
    end;
  finally
    cds_payout.GotoBookmark(b);
    cds_payout.EnableControls;
  end;
  
  {frmPayoutPaid.RzLEDDisplay1.Caption := FormatCurr('#,##0.00', vc);
  frmPayoutPaid.RzLEDDisplay2.Caption := FormatCurr('#,##0.00', d);
  frmPayoutPaid.RzLEDDisplay3.Caption := FormatCurr('#,##0.00', vc-d);
  frmPayoutPaid.RzLEDDisplay4.Caption := FormatCurr('#,##0.00', (vc-d)*c_vat/100);
  frmPayoutPaid.RzLEDDisplay5.Caption := FormatCurr('#,##0.00', (vc-d)+(vc-d)*c_vat/100);}

  {if frmPayoutPaid.ShowModal=mrCancel then
    exit;}

  //DateNow := GetDateTimeFromServer(dm_master.socket_conn);
  DateNow := dm_master.GetDateTime;
  //GetDateTimeFromServer(dm_master.socket_conn);
  V := InsertDS.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_PAYOUT_CALL, DefaultGEN.GEN_DOC_FN_PAYOUT]));
  ss := trim(VarToStr(V[0]));

  SQL := 'insert into fnt_recept_head('+
         'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, IP_AN, '+
         'OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, '+
         'FN_PAY_CD, AR_CD, PAYOUT_DOC_NO, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, PAYOUT_DOC_TYPE, FN_VAT, FN_VAT_EXTENT)values('+
         QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+ QtdStr('006')+
         QtdStr(cds_head.fieldbyname('op_hn'))+
         QtdStr(cds_head.fieldbyname('ip_an'))+
         QtdBDMY_WO_TIME(cds_head.fieldbyname('OP_VT_DATE'))+QtdStr(cds_head.fieldbyname('OP_VT_NO'))+
         QtdBDMY_WO_TIME(cds_head.fieldbyname('OP_ASGN_DATE'))+QtdStr(cds_head.fieldbyname('OP_ASGN_NO'))+
         '''PAYOUT'','+
         QtdStr(cds_head.fieldbyname('FN_PAY_CD'))+
         QtdStr(cds_head.fieldbyname('ar_cd'))+
         QtdStr(cds_head.fieldbyname('fn_doc_no'))+
         QtdStr(user.pb_user_cd)+
         QtdStr(user.pb_user_cd)+
         QtdStr(user.pb_user_cd)+
         QtdStr(c_doc_type)+
         dQtdStr(c_vat)+
         QtdStr(c_vat_extent, ')');
  cds_insert.CommandText := SQL;
  cds_insert.Execute;
  try
    b := cds_payout.GetBookmark; 
    cds_payout.DisableControls;
    cds_payout.First;
    while not cds_payout.Eof do
    begin
      if cds_payout.FieldByName('fn_payout').AsFloat>0 then
      begin
        SQL := 'insert into fnt_recept_detail('+
               'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, '+
               'FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
               'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
               QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DateNow)+QtdStr(ss)+
               QtdStr('006')+ QtdStr(cds_payout.FieldByName('FN_CD'))+
               QtdStr(cds_payout.FieldByName('fn_payout'))+QtdStr(cds_payout.FieldByName('fn_disc'))+QtdStr(0)+
               QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
        cds_insert.CommandText := SQL;
        cds_insert.Execute;
      end;       
      cds_payout.Next;
    end;
  finally
    cds_payout.GotoBookmark(b);
    cds_payout.EnableControls;
    label4.Visible := true;
    l_doc_no.Caption := ss;
    l_doc_no.Visible := true;
    at_payout_doc_no.Enabled := false;
    at_doc_no.Enabled := true;
    frmPayoutPaid.free;
  end;
end;

procedure TfrmPayout.at_retireallExecute(Sender: TObject);
var
  b: TBookmark;
begin
  b := cds_payout.GetBookmark;  
  try
    cds_payout.DisableControls;
    cds_payout.First;
    while not cds_payout.Eof do
    begin
      cds_payout.Edit;
      cds_payout.FieldByName('fn_payout').AsFloat := cds_payout.FieldByName('fn_payout_amt').AsFloat;
      cds_payout.post;
      cds_payout.Next;
    end;
  finally
    cds_payout.GotoBookmark(b);
    cds_payout.EnableControls;
  end;  
end;

procedure TfrmPayout.at_doc_noExecute(Sender: TObject);
begin
  if trim(e_an.Text)='' then
    dm_prinserver.PrintDocOPD('006', l_doc_no.Caption, 'FIN01_PRT', 'fin_opd_payout.rtm', cb_preview.Checked, cb_select_t_e.Checked, MainFrm.bb_option.Down)
  else
    dm_prinserver.PrintDocIPD('006', l_doc_no.Caption, 'FIN01_PRT', 'fin_ipd_payout.rtm', cb_preview.Checked, cb_select_t_e.Checked, MainFrm.bb_option.Down)
end;

end.
