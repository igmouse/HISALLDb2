program AppFinanceSDXCServ;

uses
  Forms,
  AppFinanceSDXCServUnit in 'AppFinanceSDXCServUnit.pas' {AppFinanceSDXCServFrm},
  AppFinanceSDXCServ_TLB in 'AppFinanceSDXCServ_TLB.pas',
  DataUnit in 'DataUnit.pas' {Data: TRemoteDataModule} {Data: CoClass},
  CommonKHS in '..\..\..\KHS Common\CommonKHS.pas';

{$R *.TLB}

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Finance SQL Direct Xtreme Core Server';
  Application.CreateForm(TAppFinanceSDXCServFrm, AppFinanceSDXCServFrm);
  Application.Run;
end.
