program PDFVerwer1;

uses
  Forms,
  TestUnit in 'TestUnit.pas' {Form24},
  PDFViewerCallingUnit in 'PDFViewerCallingUnit.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm24, Form24);
  Application.Run;
end.
