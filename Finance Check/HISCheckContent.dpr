library HISCheckContent;

{ Important note about DLL memory management: ShareMem must be the
  first unit in your library's USES clause AND your project's (select
  Project-View Source) USES clause if your DLL exports any procedures or
  functions that pass strings as parameters or function results. This
  applies to all strings passed to and from your DLL--even those that
  are nested in records and classes. ShareMem is the interface unit to
  the BORLNDMM.DLL shared memory manager, which must be deployed along
  with your DLL. To avoid using BORLNDMM.DLL, pass string information
  using PChar or ShortString parameters. }

uses
  forms,
  windows,
  SysUtils,
  Classes,
  FinCheckMainUnit in 'Forms\FinCheckMainUnit.pas' {FrmFinCheckMain},
  CheckDMUnit in 'DM\CheckDMUnit.pas' {dm_check: TDataModule},
  CommonDll in '..\KHS Common\CommonDll.pas',
  CommonKHS in '..\KHS Common\CommonKHS.pas';

{$R *.res}

var
  DllApplication: TApplication;

exports
  CheckContentExec;
  //GetICD910Exec;

procedure DLLUnloadProc(Reason: Integer); register;
begin
  case Reason of
    DLL_PROCESS_DETACH: begin
                          Application := DllApplication;
                        end;
    DLL_PROCESS_ATTACH: begin end;
    DLL_THREAD_ATTACH: begin end;
    DLL_THREAD_DETACH: begin
                         Application := DllApplication;
                       end;
  end;
end;

begin
  DllApplication := Application;
  DLLProc := @DLLUnloadProc;
end.
