unit frmReceptDatetimeUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, ComCtrls, dxCore, cxDateUtils, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, Menus, StdCtrls, cxButtons;

type
  TFrmReceptDateTime = class(TForm)
    dt_datetime: TcxDateEdit;
    b_ok: TcxButton;
    cxButton2: TcxButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmReceptDateTime: TFrmReceptDateTime;

implementation

{$R *.dfm}

end.
