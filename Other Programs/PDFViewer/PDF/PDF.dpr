program PDF;

uses
  Forms,
  MainUnit in 'MainUnit.pas' {frmViewPDF},
  PDFPageItemIndexUnit in 'PDFPageItemIndexUnit.pas',
  VisitDateUnit in 'VisitDateUnit.pas',
  ItemIndexUnit in 'ItemIndexUnit.pas',
  DMUnit in 'DMUnit.pas' {DM: TDataModule},
  WaittingProgressUnit in 'WaittingProgressUnit.pas' {frmWaitingProgress},
  MessageUnit in 'MessageUnit.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Patient Viewer';
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TfrmViewPDF, frmViewPDF);
  Application.CreateForm(TfrmWaitingProgress, frmWaitingProgress);
  Application.Run;
end.
