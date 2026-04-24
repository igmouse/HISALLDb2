program Authentication_online;

uses
  Forms,
  MainUnit in 'MainUnit.pas' {FrmMain},
  UCWSTokenP11 in 'UCWSTokenP11.pas',
  Themes,
  unBitmapCropping in 'unBitmapCropping.pas',
  WebUtils in 'WebUtils.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmMain, FrmMain);
  Application.Run;
end.
