program TriggerReg;

uses
  Forms,
  RequestCardUnit in 'RequestCardUnit.pas' {frmRequest},
  OptionUnit in 'OptionUnit.pas' {frmConfig},
  CommonKHS in '..\..\KHS Common\CommonKHS.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'ขอบัตร';
  Application.CreateForm(TfrmRequest, frmRequest);
  //Application.CreateForm(TfrmConfig, frmConfig);
  Application.Run;
end.
