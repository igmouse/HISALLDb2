program PDFViewer;

uses
  Forms,
  TestUnit in 'TestUnit.pas' {Form32},
  fraPDFViwerUnit in 'fraPDFViwerUnit.pas' {fraPDFViewer: TFrame},
  ItemIndexUnit in 'Utils\ItemIndexUnit.pas',
  TypeIdUnit in 'Utils\TypeIdUnit.pas',
  VisitDateUnit in 'Utils\VisitDateUnit.pas',
  WaittingProgressUnit in 'Utils\WaittingProgressUnit.pas' {frmWaitingProgress};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm32, Form32);
  Application.CreateForm(TfrmWaitingProgress, frmWaitingProgress);
  Application.Run;
end.
