program PDFViewwe;

uses
  Forms,
  TestUnit in 'TestUnit.pas' {Form32},
  fraPDFViwerUnit in 'fraPDFViwerUnit.pas' {Frame33: TFrame};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm32, Form32);
  Application.Run;
end.
