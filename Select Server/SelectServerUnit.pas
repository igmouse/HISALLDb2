unit SelectServerUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Menus, cxButtons, cxControls, cxContainer, cxEdit,
  dxSkinsCore, cxLabel, cxRadioGroup;

type
  TfrmSelectServer = class(TForm)
    rbServer1: TcxRadioButton;
    rbServer2: TcxRadioButton;
    rbServer3: TcxRadioButton;
    rbServer4: TcxRadioButton;
    bOk: TcxButton;
    bClose: TcxButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSelectServer: TfrmSelectServer;

implementation

{$R *.dfm}

end.
