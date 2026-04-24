program AppRegistrationXCServ;

uses
  MidasMemPatch in 'E:\DC\MemMidas\MidasMemPatch.pas',
  Forms,
  AppRegistrationXCServUnit in 'AppRegistrationXCServUnit.pas' {AppRegistrationXCServFrm},
  CommonKHS in '..\..\..\KHS Common\CommonKHS.pas',
  AppRegistrationXCServ_TLB in 'AppRegistrationXCServ_TLB.pas',
  DataUnit in 'DataUnit.pas' {Data: TRemoteDataModule};

{$R *.TLB}

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Registration Xtreme Core Server(BDE) Fix Patch';
  Application.CreateForm(TAppRegistrationXCServFrm, AppRegistrationXCServFrm);
  Application.Run;
end.
