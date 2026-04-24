program AppFinanceXCServ;

uses
  MidasMemPatch in 'E:\DC\MemMidas\MidasMemPatch.pas',
  Forms,
  AppFinaceXCServUnit in 'AppFinaceXCServUnit.pas' {AppFinanceXCServFrm},
  AppFinanceXCServ_TLB in 'AppFinanceXCServ_TLB.pas',
  DataUnit in 'DataUnit.pas' {Data: TRemoteDataModule},
  CommonKHS in '..\..\..\KHS Common\CommonKHS.pas',
  //AuthUnit in '..\..\..\Finance OPD\Models\AuthUnit.pas';

{$R *.TLB}

{$R *.res}

{DEFINE  HEAPALLOC}
{$DEFINE MEMMGR}

begin
  Application.Initialize;
  Application.Title := 'Finance Xtreme Core Server(BDE) Fix Patch';
  Application.CreateForm(TAppFinanceXCServFrm, AppFinanceXCServFrm);
  //Application.Title := AppFinanceXCServFrm.Caption;
  Application.Run;
end.
