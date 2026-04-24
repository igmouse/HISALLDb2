program CreditCard;

uses
  Forms,
  frmCreditCardUnit in 'frmCreditCardUnit.pas' {frmCreditCard},
  CommonKHS in '..\..\KHS Common\CommonKHS.pas',
  UserLoginUnit in 'UserLoginUnit.pas' {FrmUserLogin},
  CommonDllStaticUnit in '..\..\KHS Common\CommonDllStaticUnit.pas',
  CommonDll in '..\..\KHS Common\CommonDll.pas',
  CommonDllClient in '..\..\KHS Common\CommonDllClient.pas',
  frmReportUnit in 'frmReportUnit.pas' {frmReport},
  BankUnit in 'BankUnit.pas' {frmBank};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'ตรวจสอบการขึ้นเงินของเคดิตการ์ค';
  Application.CreateForm(TfrmCreditCard, frmCreditCard);
  //Application.CreateForm(TfrmMain, frmMain);
  //Application.CreateForm(TfrmBank, frmBank);
  //Application.CreateForm(TFrmUserLogin, FrmUserLogin);
  //Application.CreateForm(TfrmReport, frmReport);
  Application.Run;
end.
