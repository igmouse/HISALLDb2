unit BCARUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxGraphics,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxButtonEdit, HisComboBox, StdCtrls, Menus,
  cxLookAndFeelPainters, cxButtons, cxCurrencyEdit, CommonKHS;

type
  TfrmBCAR = class(TForm)
    e_bank_no: TcxTextEdit;
    e_name: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    be_accounttype_cd: THisButtonEdit;
    Label4: TLabel;
    be_branch_cd: THisButtonEdit;
    e_accounttype: TcxTextEdit;
    e_branch: TcxTextEdit;
    Label5: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    ce_total: TcxCurrencyEdit;
    Label6: TLabel;
    Label7: TLabel;
    be_bank_cd: THisButtonEdit;
    e_bank: TcxTextEdit;
    Label8: TLabel;
    Label9: TLabel;
    ce_disc: TcxCurrencyEdit;
    procedure b_okClick(Sender: TObject);
    procedure e_bank_noKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmBCAR: TfrmBCAR;

implementation

uses frmBCARUnit;

{$R *.dfm}

procedure TfrmBCAR.b_okClick(Sender: TObject);
begin
  {if trim(e_bank_no.Text)='' then
  begin
    MessageDlg('ต้องใส่เลขที่บัญชี', mtError, [mbOK], 0);
    e_bank_no.SetFocus;
    exit;
  end;

  if trim(be_bank_cd.Text)='' then
  begin
    MessageDlg('ต้องใส่ธนาคาร', mtError, [mbOK], 0);
    be_bank_cd.SetFocus;
    exit;
  end;

  if trim(be_branch_cd.Text)='' then
  begin
    MessageDlg('ต้องใส่สาขา', mtError, [mbOK], 0);
    be_branch_cd.SetFocus;
    exit;
  end;

  if trim(be_accounttype_cd.Text)='' then
  begin
    MessageDlg('ต้องใส่ประเภทบัชี', mtError, [mbOK], 0);
    be_accounttype_cd.SetFocus;
    exit;
  end;}
  ModalResult := id_ok;
end;

procedure TfrmBCAR.e_bank_noKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(Handle, Key, Shift);
end;

end.
