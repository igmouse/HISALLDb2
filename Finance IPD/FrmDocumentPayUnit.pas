unit FrmDocumentPayUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, dxmdaset, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, cxDBData, cxDBLookupComboBox, Menus,
  StdCtrls, cxButtons, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit,
  cxDBEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxTextEdit,
  ActnList, DBClient, dmMasterUnit;

type
  TFrmDocumentPay = class(TForm)
    md_cash: TdxMemData;
    md_cashfn_pay_name: TStringField;
    md_cashfn_pay_cd: TStringField;
    md_cashfn_bank_no: TStringField;
    md_cashfn_paid: TCurrencyField;
    md_cashfn_type: TStringField;
    ds_cash: TDataSource;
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
    g_cash: TcxGrid;
    g_cashDBTableView1: TcxGridDBTableView;
    vt_fn_pay_name: TcxGridDBColumn;
    vt_fn_paid_des: TcxGridDBColumn;
    vt_fn_bank_no: TcxGridDBColumn;
    vt_fn_paying: TcxGridDBColumn;
    g_cashLevel1: TcxGridLevel;
    cb_bank: TcxDBLookupComboBox;
    e_bank_no: TcxDBTextEdit;
    b_add: TcxButton;
    b_del: TcxButton;
    b_edit: TcxButton;
    b_save: TcxButton;
    b_cancel: TcxButton;
    cb_pay_name: TcxDBTextEdit;
    ce_paids: TcxDBCurrencyEdit;
    ds_ar: TDataSource;
    cds_ar: TClientDataSet;
    md_cashstatus: TStringField;
    cds_paiddes: TClientDataSet;
    ds_paiddes: TDataSource;
    b_ok: TcxButton;
    b_cancel1: TcxButton;
    vt_fn_type: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure at_addExecute(Sender: TObject);
    procedure at_editExecute(Sender: TObject);
    procedure at_delExecute(Sender: TObject);
    procedure at_saveExecute(Sender: TObject);
    procedure at_cancelExecute(Sender: TObject);
    procedure cb_bankExit(Sender: TObject);
    procedure b_cancelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmDocumentPay: TFrmDocumentPay;

implementation

{$R *.dfm}

procedure TFrmDocumentPay.at_addExecute(Sender: TObject);
begin
  md_cash.Append;
  cb_bank.Enabled := true;
  e_bank_no.Enabled := true;
  ce_paids.Enabled := true;
  cb_pay_name.Enabled := true;
  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_del.Enabled := false;
  b_save.Enabled := true;
  b_cancel.Enabled := true;
  g_cash.Enabled := false;
  cb_pay_name.SetFocus;
end;

procedure TFrmDocumentPay.at_cancelExecute(Sender: TObject);
begin
  md_cash.cancel;
  cb_bank.Enabled := false;
  e_bank_no.Enabled := false;
  ce_paids.Enabled := false;
  cb_pay_name.Enabled := false;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_del.Enabled := true;
  g_cash.Enabled := false;
  b_save.Enabled := false;
  b_cancel.Enabled := false;
  g_cash.Enabled := true;
end;

procedure TFrmDocumentPay.at_delExecute(Sender: TObject);
begin
  if md_cash.RecordCount > 0 then
    md_cash.Delete;

end;

procedure TFrmDocumentPay.at_editExecute(Sender: TObject);
begin
  md_cash.Edit;
  g_cash.Enabled := false;
  cb_bank.Enabled := true;
  e_bank_no.Enabled := true;
  ce_paids.Enabled := true;
  cb_pay_name.Enabled := true;
  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_del.Enabled := false;
  b_save.Enabled := true;
  b_cancel.Enabled := true;
  cb_pay_name.SetFocus;
end;

procedure TFrmDocumentPay.at_saveExecute(Sender: TObject);
begin
  md_cash.Post;
  cb_bank.Enabled := false;
  e_bank_no.Enabled := false;
  ce_paids.Enabled := false;
  cb_pay_name.Enabled := false;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_del.Enabled := true;
  b_save.Enabled := false;
  b_cancel.Enabled := false;
  g_cash.Enabled := true;
  b_add.Enabled := true;
  b_add.SetFocus;
end;

procedure TFrmDocumentPay.b_cancelClick(Sender: TObject);
begin
  g_cash.Enabled := false;
end;

procedure TFrmDocumentPay.cb_bankExit(Sender: TObject);
begin
  //e_type.Text := cds_paiddes.FieldByName('fn_type').AsString;
end;

procedure TFrmDocumentPay.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  //md_cash.Close;

end;

procedure TFrmDocumentPay.FormCreate(Sender: TObject);
begin
  md_cash.Open;
  cds_paiddes.CloneCursor(dm_master.cds_paydes, false);
      //  md_cash
end;

end.
