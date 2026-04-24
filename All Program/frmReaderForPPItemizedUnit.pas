unit frmReaderForPPItemizedUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus, StdCtrls,
  cxButtons, ExtCtrls;

type
  TfrmReaderForPPItemized = class(TForm)
    Panel1: TPanel;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    FPrintCount: integer;
    procedure SetPrintCount(const Value: integer);
  public
    { Public declarations }
    property PrintCount: integer read FPrintCount write SetPrintCount;
  end;

var
  frmReaderForPPItemized: TfrmReaderForPPItemized;

implementation

{$R *.dfm}
{ TfrmReaderForPPItemized }

procedure TfrmReaderForPPItemized.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ord(Key)=$1B then
    ModalResult := ID_CANCEL;
  
  case key of
    '1'..'9': begin
       PrintCount := StrtoInt(Key);
       ModalResult := ID_OK;
    end;
  end;
end;

procedure TfrmReaderForPPItemized.SetPrintCount(const Value: integer);
begin
  if Value = 0 then
  begin
    ShowMessage('จำนวนพิมพ์ต้องมากว่า ศูนย์.');
  end;
  FPrintCount := Value;
end;

end.
