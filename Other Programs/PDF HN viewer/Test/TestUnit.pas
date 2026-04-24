unit TestUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, PDFHNViewer_TLB;

type
  TForm24 = class(TForm)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form24: TForm24;


procedure PDFViewExec(CompanyCode, HN: PChar; VisitDate: TDateTime); external 'PDFHNViewer.dll' name 'PDFViewExec';

implementation

{$R *.dfm}

procedure TForm24.Button1Click(Sender: TObject);
//var
  //PDFHNViewer: CoCoPDFHNViewer;
begin
  //PDFHNViewer.Create.Exec(PChar('1'), PChar('2013000001'), Now);
  PDFViewExec(Pchar('1'), PChar('2013000001'), Now);
end;

end.
