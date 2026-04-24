library HisReqOPD;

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
  Windows,
  Messages,
  SysUtils,
  Classes,
  ReqCardUnit in 'ReqCardUnit.pas' {ReqCardFrm},
  CommonRegUnit in '..\..\KHS Common\CommonRegUnit.pas',
  CommonKHS in '..\..\KHS Common\CommonKHS.pas',
  CommonDll in '..\..\KHS Common\CommonDll.pas',
  ReturnCardUnit in 'ReturnCardUnit.pas' {ReturnCardFrm},
  ChangeOPDCard in 'ChangeOPDCard.pas' {ChangeOPDCardFrm};

{$R *.res}

{procedure DLLUnloadProc(Reason: Integer); register;
begin
  if Reason = DLL_PROCESS_DETACH then  Application:=DllApplication;
end;}

exports
  ReqCardExec,
  ReturnCardExec,
  ChangeOPDCardExec;

var
  DllApplication: TApplication;  

procedure DLLUnloadProc(Reason: Integer); register;
begin
  case Reason of
    DLL_PROCESS_DETACH: Application := DllApplication;
    DLL_PROCESS_ATTACH: begin end;
    DLL_THREAD_ATTACH: begin end;
    DLL_THREAD_DETACH: Application := DllApplication;
  end;
end;  

begin
  DllApplication := Application;
  DLLProc := @DLLUnloadProc;
end.
