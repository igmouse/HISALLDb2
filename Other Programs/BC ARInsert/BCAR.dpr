program BCAR;

uses
  Forms,
  frmBCARUnit in 'frmBCARUnit.pas' {frmBCAR},
  CommonKHS in '..\..\KHS Common\CommonKHS.pas',
  UserLoginUnit in 'UserLoginUnit.pas' {FrmUserLogin},
  CommonDllStaticUnit in '..\..\KHS Common\CommonDllStaticUnit.pas',
  CommonDll in '..\..\KHS Common\CommonDll.pas',
  CommonDllClient in '..\..\KHS Common\CommonDllClient.pas',
  frmReportUnit in 'frmReportUnit.pas' {frmReport},
  ARUnit in 'ARUnit.pas' {frmAR},
  frmARChangeUnit in 'frmARChangeUnit.pas' {frmARChange},
  HisResultUnit in 'HisResultUnit.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'ส่งเข้า AR BC';
  Application.CreateForm(TfrmBCAR, frmBCAR);
  Application.CreateForm(TfrmAR, frmAR);
  //Application.CreateForm(TfrmARChange, frmARChange);
  //Application.CreateForm(TfrmReport, frmReport);
  //Application.CreateForm(TfrmMain, frmMain);
  //Application.CreateForm(TfrmBank, frmBank);
  //Application.CreateForm(TFrmUserLogin, FrmUserLogin);
  //Application.CreateForm(TfrmReport, frmReport);
  Application.Run;
end.
