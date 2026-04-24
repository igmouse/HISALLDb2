unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBClient, MConnect, SConnect, dbcgrids, StdCtrls, DBCtrls,
  Mask, ExtCtrls, RzPanel, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, cxDBData, dxStatusBar, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxPC, cxContainer, cxTextEdit,
  Menus, cxLookAndFeelPainters, cxButtons;

type
  TfrmSeach = class(TForm)
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    dxStatusBar1: TdxStatusBar;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    e_op_hn_local: TcxTextEdit;
    Label1: TLabel;
    e_name: TcxTextEdit;
    Label2: TLabel;
    e_sname: TcxTextEdit;
    Label3: TLabel;
    e_id_cd: TcxTextEdit;
    b_seach: TcxButton;
    b_clear: TcxButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSeach: TfrmSeach;

implementation

{$R *.dfm}

procedure TfrmSeach.Button1Click(Sender: TObject);
begin
  //DBCtrlGrid1.
end;

end.
