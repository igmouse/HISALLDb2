program ChangeAR;

uses
  Forms,
  frmMainUnit in 'frmMainUnit.pas' {frmChangeAR},
  CommonKHS in '..\..\KHS Common\CommonKHS.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfrmChangeAR, frmChangeAR);
  Application.Run;
end.
