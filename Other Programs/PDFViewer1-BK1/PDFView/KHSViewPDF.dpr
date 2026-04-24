program KHSViewPDF;

uses
  Forms,
  frmMainViewerUnit in 'frmMainViewerUnit.pas' {frmMainViewPDF};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmMainViewPDF, frmMainViewPDF);
  Application.Run;
end.
