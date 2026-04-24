program BCAR;

uses
  Forms,
  ARUnit in 'ARUnit.pas' {frmAR},
  frmARChangeUnit in 'frmARChangeUnit.pas' {frmARChange},
  frmBCARu in 'frmBCARu.pas' {frmBCAR},
  frmReportUnit in 'frmReportUnit.pas' {frmReport},
  UserLoginUnit in 'UserLoginUnit.pas' {FrmUserLogin},
  CommonKHS in '..\..\KHS Common\CommonKHS.pas',
  CommonDll in '..\..\KHS Common\CommonDll.pas',
  CommonDllClient in '..\..\KHS Common\CommonDllClient.pas',
  CommonDllStaticUnit in '..\..\KHS Common\CommonDllStaticUnit.pas',
  CommonRegUnit in '..\..\KHS Common\CommonRegUnit.pas',
  ConstantKHSUnit in '..\..\KHS Common\ConstantKHSUnit.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'ส่งเข้า AR BC';
  Application.CreateForm(TfrmBCAR, frmBCAR);
  Application.CreateForm(TfrmAR, frmAR);
  {Application.CreateForm(TfrmAR, frmAR);
  Application.CreateForm(TfrmARChange, frmARChange);
  Application.CreateForm(TfrmBCAR, frmBCAR);
  Application.CreateForm(TfrmReport, frmReport);
  Application.CreateForm(TFrmUserLogin, FrmUserLogin);}
  Application.Run;
end.
