library Detach;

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
  SysUtils,
  Messages,
  Windows,
  Dialogs,
  Classes;

{$R *.res}

procedure DLLUnloadProc(Reason: Integer); register;
begin
  case Reason of
    DLL_PROCESS_ATTACH: begin
                          showmessage('DLL_PROCESS_ATTACH');
                        end;
    DLL_PROCESS_DETACH: begin
                          //Application := DllApplication;
                          showmessage('DLL_PROCESS_DETACH');
                        end;
    DLL_THREAD_ATTACH: begin
                         showmessage('DLL_THREAD_ATTACH');
                       end;
    DLL_THREAD_DETACH: begin
                         showmessage('DLL_THREAD_DETACH');
                         //Application := DllApplication;
                       end;
  end; 
end;

function showmss: integer; stdcall;
begin
  showmessage('showmss');
  result := 1;
end;

exports
  showmss;

begin
  DLLProc := @DLLUnloadProc;
end.
 