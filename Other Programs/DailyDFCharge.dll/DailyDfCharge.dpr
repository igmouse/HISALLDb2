library DailyDfCharge;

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
  Windows,
  Forms,
  SysUtils,
  Classes,
  fDFCharge in 'fDFCharge.pas' {frmDFCharge},
  Data in 'Data.pas' {DMDFFIN: TDataModule},
  CommonKHS in '..\KHS Common\CommonKHS.pas';

var
  DllApp : TApplication;
  
exports
  ShowDFCharge;

{$R *.res}

procedure DllMain(Reason: Integer); //register;
begin
  {case Reason of
    DLL_PROCESS_DETACH: begin end;
    DLL_PROCESS_ATTACH: begin end;
    DLL_THREAD_ATTACH: begin end;
    DLL_THREAD_DETACH: begin Application := DllApp; end;
  end;}
  case reason of
     DLL_PROCESS_ATTACH:
     begin
       DLLApp := Application;
     end;
     DLL_PROCESS_DETACH:
     begin
       Application := DLLApp;
     end;
   end;
end;

begin
  {DllApp  := Application;
  DLLProc := @DLLUnloadProc;}
  DllProc := @DllMain;
  DllProc(DLL_PROCESS_ATTACH);
end.
