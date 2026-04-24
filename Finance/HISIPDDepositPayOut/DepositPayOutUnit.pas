unit DepositPayOutUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxDBLookupComboBox, cxCurrencyEdit,
  Menus, cxLookAndFeelPainters, siComp, cxLookAndFeels, DBClient, dxmdaset,
  ActnList, cxCheckBox, cxMaskEdit, cxButtonEdit, HisComboBox, StdCtrls,
  cxButtons, cxContainer, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxPC, commonkhs, cxTL, cxInplaceContainer,
  cxTLData, cxDBTL;

type
  TfrmDepositIPDPayout = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    Label1: TLabel;
    Label7: TLabel;
    e_name: TcxTextEdit;
    e_lhn: TcxTextEdit;
    cxPageControl4: TcxPageControl;
    cxTabSheet4: TcxTabSheet;
    al_main: TActionList;
    cxLookAndFeelController1: TcxLookAndFeelController;
    cds_search: TClientDataSet;
    ds_search: TDataSource;
    siLang1: TsiLang;
    b_serach: TcxButton;
    e_rigth: TcxTextEdit;
    Label2: TLabel;
    e_sname: TcxTextEdit;
    Label4: TLabel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    at_search: TAction;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    e_ar: TcxTextEdit;
    Label3: TLabel;
    b_payout: TcxButton;
    cb_rigth: THisButtonEdit;
    cb_ar: THisButtonEdit;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cds_detail: TClientDataSet;
    ds_detail: TDataSource;
    cxPageControl3: TcxPageControl;
    cxTabSheet3: TcxTabSheet;
    Label5: TLabel;
    b_doc: TcxButton;
    cb_preview: TcxCheckBox;
    cb_select_t_e: TcxCheckBox;
    b_cancel_doc: TcxButton;
    b_close: TcxButton;
    cds_update: TClientDataSet;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxCancel: TcxStyle;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure at_searchExecute(Sender: TObject);
    procedure b_payoutClick(Sender: TObject);
    procedure b_docClick(Sender: TObject);
    procedure b_cancel_docClick(Sender: TObject);
    procedure cxGridDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
  private
    { Private declarations }
  public
    gl_op_hn,
    gl_op_hn_local,
    gl_name,
    gl_sname: string;
    { Public declarations }
  end;

var
  frmDepositIPDPayout: TfrmDepositIPDPayout;

function ExecDepositPayout(op_hn, op_hn_local, mname, sname: string): boolean;

implementation

uses dmMasterUnit, PayoutUnit, dmPrintUnit, MainUnit;

{$R *.dfm}

function ExecDepositPayout(op_hn, op_hn_local, mname, sname: string): boolean;
begin
  with frmDepositPayout do
  begin
    frmDepositPayout := TfrmDepositPayout.Create(application);
    try
      e_lhn.Text := op_hn_local;
      e_name.Text := mname;
      e_sname.Text := sname;
      cb_rigth.Text := DefaultHN.FN_PAY_CD;
      //cb_rigth.
      cb_ar.Text := DefaultHN.AR_CD;
      frmDepositPayout.ShowModal;
    finally
      freeandnil(frmDepositPayout);
    end;
  end;
end;

procedure TfrmDepositIPDPayout.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TfrmDepositIPDPayout.at_searchExecute(Sender: TObject);
var
  s, s1, a: string;
begin
  //a := ' and ar_cd='+QtdStr(cb_ar.Text, ' and FN_PAY_CD=')+QtdStr(cb_rigth.Text, ' ');
  if trim(e_lhn.Text)<>'' then
  begin
    s := 'select * from V_FIN_DEPOSITPAYOUT_SEARCH1 where OP_HN_LOCAL='+
      QtdStr(trim(e_lhn.Text), ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');
  end
  else
  if (trim(e_name.Text)<>'') or (trim(e_sname.Text)<>'') then
  begin
    s := 'select * from V_FIN_DEPOSITPAYOUT_SEARCH1 where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ');
    if (trim(e_name.Text)<>'') then
    begin
      s := s + ' and op_name like '+QtdStr(trim(e_name.Text), ' ');
    end;
    if (trim(e_sname.Text)<>'') then
    begin
      s := s+' and op_sname like '+QtdStr(trim(e_sname.Text), ' ');
    end;
  end;

  if (trim(cb_ar.Text)<>'') and (trim(cb_rigth.Text)<>'') then
  begin
    s := s+' and ar_cd='+QtdStr(cb_ar.Text, ' and FN_PAY_CD=')+QtdStr(cb_rigth.Text, ' ');
  end
  else
  if (trim(cb_ar.Text)<>'') then
  begin
    s := s+' and ar_cd='+QtdStr(cb_ar.Text, ''); 
  end
  else
  if (trim(cb_rigth.Text)<>'') then
  begin
    s := s+' and FN_PAY_CD='+QtdStr(cb_rigth.Text, '');
  end;

  s1 := 'select * from V_FIN_DEPOSITPAYOUT_DETAIL2 where PAYOUT_DOC_NO=:FN_DOC_NO AND PB_CMP_CD=:PB_CMP_CD ';
  cds_search.CommandText := s;  
  cds_search.Data := cds_search.DataRequest(VarArrayOf([s, s1]));
  cds_detail.DataSetField :=  TDataSetField(cds_search.Fields[cds_search.FieldCount-1]);
  if not cds_search.IsEmpty then
  begin
    e_lhn.Text := cds_search.FieldByName('op_hn_local').AsString;
    e_name.Text := cds_search.FieldByName('op_name').AsString;
    e_sname.Text := cds_search.FieldByName('op_sname').AsString;
  end
  else
  begin
    MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmDepositIPDPayout.b_payoutClick(Sender: TObject);
begin
  if cds_search.IsEmpty then
  begin
    MessageDlg('ไม่มีเลขที่เอกสาร', mtError, [mbOK], 0);
    exit;
  end;
  if ExecPayout(cds_search.FieldByNAme('fn_doc_no').AsString,
    cds_search.FieldByNAme('fn_doc_type').AsString,
    cds_search.FieldByNAme('op_hn').AsString,
    cds_search.FieldByNAme('op_hn_local').AsString,
    cds_search.FieldByName('ip_an').AsString,
    cds_search.FieldByNAme('ptname').AsString,
    cds_search.FieldByNAme('fn_doc_date').AsDateTime) then
  begin
    at_searchExecute(nil);
  end;       
end;

procedure TfrmDepositIPDPayout.b_docClick(Sender: TObject);
begin
  if cds_detail.IsEmpty then
  begin
    MessageDlg('ไม่มีเลขที่เอกสาร', mtError, [mbOK], 0);
    exit;
  end;
  if trim(cds_search.FieldByName('ip_an').AsString)='' then
    dm_prinserver.PrintDocOPD('006', cds_detail.FieldByName('fn_doc_no').AsString, 'FIN01_PRT', 'fin_opd_payout.rtm', cb_preview.Checked, cb_select_t_e.Checked, MainFrm.bb_option.Down)
  else
    dm_prinserver.PrintDocIPD('006', cds_detail.FieldByName('fn_doc_no').AsString, 'FIN01_PRT', 'fin_ipd_payout.rtm', cb_preview.Checked, cb_select_t_e.Checked, MainFrm.bb_option.Down)
end;

procedure TfrmDepositIPDPayout.b_cancel_docClick(Sender: TObject);
begin
  if cds_detail.IsEmpty then
  begin
    MessageDlg('ไม่มีเลขที่เอกสาร', mtError, [mbOK], 0);
    exit;
  end;
  cds_update.CommandText := 'update fnt_recept_head set fn_pay_sts=''CANCEL'', pb_user_last='+
    QtdStr(cds_detail.FieldByName('pb_user_last'), ', pb_user_now=')+
    QtdStr(user.pb_user_cd, ' ')+'where fn_doc_no='+
    QtdStr(cds_detail.FieldByName('fn_doc_no'), ' and fn_doc_type=')+
    QtdStr('006', ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');
  //cds_update.Execute;
  try  
    cds_update.Execute;
    at_searchExecute(nil);
  Except
  end;

end;

procedure TfrmDepositIPDPayout.cxGridDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    if  (ARecord.Values[cxGridDBTableView1Column2.Index]='CANCEL') then
    begin
      AStyle := cxCancel;
    end;
  end;  

end;

end.
