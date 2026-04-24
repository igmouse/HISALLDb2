unit ProgressBarUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxProgressBar, ExtCtrls, cxPC,
  StdCtrls, cxLabel, AdvWiiProgressBar, cxTextEdit, cxMemo;

type
  TfrmProgressBar = class(TForm)
    Panel1: TPanel;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    pb_progress: TcxProgressBar;
    Label1: TLabel;
    l_loading: TLabel;
    mm_list: TcxMemo;
    AdvWiiProgressBar1: TAdvWiiProgressBar;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProgressBar: TfrmProgressBar;

implementation

{$R *.dfm}

end.
