unit frmMainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxControls, cxCurrencyEdit, cxMaskEdit, cxButtonEdit,
  HisComboBox, cxContainer, cxEdit, cxTextEdit, StdCtrls;

type
  TfrmMain = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    e_bank_no: TcxTextEdit;
    e_name: TcxTextEdit;
    be_accounttype_cd: THisButtonEdit;
    be_branch_cd: THisButtonEdit;
    e_accounttype: TcxTextEdit;
    e_branch: TcxTextEdit;
    ce_total: TcxCurrencyEdit;
    be_bank_cd: THisButtonEdit;
    e_bank: TcxTextEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

end.
