unit frmTimeFinanceUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, ComCtrls, dxCore, cxDateUtils, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxLabel, Menus, StdCtrls, cxButtons;

type
  TFrmTimeFinance = class(TForm)
    cxLabel1: TcxLabel;
    de_start: TcxDateEdit;
    cxLabel2: TcxLabel;
    de_stop: TcxDateEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmTimeFinance: TFrmTimeFinance;

implementation

{$R *.dfm}

procedure TFrmTimeFinance.FormCreate(Sender: TObject);
begin
  de_start.Date := now;
  de_stop.Date := now;
end;

end.
