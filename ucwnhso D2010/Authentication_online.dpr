program Authentication_online;

uses
  Forms,
  midaslib,
  MainUnit in 'MainUnit.pas' {FrmMain},
  UCWSTokenP11 in 'UCWSTokenP11.pas',
  Themes,
  UTTesseract in 'UTTesseract.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmMain, FrmMain);
  Application.Run;
end.
