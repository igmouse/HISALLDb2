unit TestUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, fraPDFViwerUnit, ExtCtrls, StdCtrls;

type
  TForm32 = class(TForm)
    fraPDFViewer1: TfraPDFViewer;
    Panel1: TPanel;
    Edit1: TEdit;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form32: TForm32;

implementation

{$R *.dfm}

procedure TForm32.Button1Click(Sender: TObject);
begin
  fraPDFViewer1.URL := 'http://172.16.18.106';
  fraPDFViewer1.CompanyCode := '1';
  fraPDFViewer1.FirstLoadEnableVisitDate := true;
  fraPDFViewer1.HN := Edit1.Text;
end;

end.
