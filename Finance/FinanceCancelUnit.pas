unit FinanceCancelUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxLabel, Menus, StdCtrls,
  cxButtons;

type
  TFrmFinanceCancel = class(TForm)
    e_note: TcxTextEdit;
    cxLabel1: TcxLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    procedure b_cancelClick(Sender: TObject);
    procedure b_okClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFinanceCancel: TFrmFinanceCancel;

implementation

{$R *.dfm}

procedure TFrmFinanceCancel.b_cancelClick(Sender: TObject);
begin
  ModalResult := IDCANCEL;
end;

procedure TFrmFinanceCancel.b_okClick(Sender: TObject);
begin
  if Length(trim(e_note.Text))>=10 then
  begin
    ModalResult := IDOK;
  end else begin
    MessageDlg('ต้องใช่ข้อมูลมากกว่า 10 ตัวอักษร', mtError, [mbOK], 0);
  end;
end;

end.
