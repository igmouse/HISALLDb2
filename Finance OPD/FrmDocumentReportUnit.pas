unit FrmDocumentReportUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxRadioGroup, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, ComCtrls, dxCore, cxDateUtils,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxLabel, Menus, cxButtons;

type
  TFrmDocumentReport = class(TForm)
    rb_opd: TcxRadioButton;
    rb_ipd: TcxRadioButton;
    d_date: TcxDateEdit;
    cxLabel1: TcxLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmDocumentReport: TFrmDocumentReport;

implementation

{$R *.dfm}

procedure TFrmDocumentReport.FormCreate(Sender: TObject);
begin
  d_date.Date := now;
end;

end.
