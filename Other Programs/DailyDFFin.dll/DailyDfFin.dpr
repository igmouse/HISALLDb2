library DailyDfFin;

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
  Forms,
  Windows,
  SysUtils,
  Classes,
  fDfFin in 'fDfFin.pas' {frmDfFin},
  FFindDoc in 'FFindDoc.pas' {frmFindDoc},
  fDfFinEdit in 'fDfFinEdit.pas' {frmDfFinEdit},
  CommonRef in '..\KHS Common\CommonRef.pas',
  CommonKHS in '..\KHS Common\CommonKHS.pas';

var
  DllApp : TApplication;

exports
  ShowDfFin, CloseForm;

{$R *.res}

procedure DLLUnloadProc(Reason: Integer); register;
begin
  case Reason of
    DLL_PROCESS_DETACH : Application := DllApp;
    DLL_PROCESS_ATTACH : begin end;
    DLL_THREAD_ATTACH  : begin end;
    DLL_THREAD_DETACH  : Application := DllApp;
  end;
end;

begin
  DllApp  := Application;
  DLLProc := @DLLUnloadProc;
end.
