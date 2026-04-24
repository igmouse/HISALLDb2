unit frmDocumentCancelUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, ComCtrls, dxCore, cxDateUtils, cxLabel, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, Menus, StdCtrls, cxButtons;

type
  TFrmDocumentCancel = class(TForm)
    d_start: TcxDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    d_end: TcxDateEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmDocumentCancel: TFrmDocumentCancel;

implementation

{$R *.dfm}

procedure TFrmDocumentCancel.FormCreate(Sender: TObject);
begin
  d_start.Date := now;
  d_end.Date := now;
end;

end.
