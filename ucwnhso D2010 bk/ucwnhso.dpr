program ucwnhso;

uses
  Forms,
  MainUnit in 'MainUnit.pas' {FrmMain},
  UCWSTokenP11 in 'UCWSTokenP11.pas',
  Themes;

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmMain, FrmMain);
  Application.Run;
end.
