program Refer;

uses
  Forms,
  ReferUnit in 'ReferUnit.pas' {FrmRefer},
  CommonKHS in '..\..\KHS Common\CommonKHS.pas',
  SearchUnit in 'SearchUnit.pas' {frmSeach};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFrmRefer, FrmRefer);
  Application.CreateForm(TfrmSeach, frmSeach);
  Application.Run;
end.
