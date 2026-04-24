library HISExtra;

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
  Classes,
  windows,
  Forms,
  ExtraUnit in 'ExtraUnit.pas' {frmExtra},
  CommonKHS in '..\..\KHS Common\CommonKHS.pas',
  CommonDll in '..\..\KHS Common\CommonDll.pas',
  SearchHNExtraUnit in 'SearchHNExtraUnit.pas' {frmSearchHNExtra},
  CommonDllClient in '..\..\KHS Common\CommonDllClient.pas',
  dmPrintUnit in '..\..\Print Report\dmPrintUnit.pas' {dm_prinserver: TDataModule};
  //dmMasterUnit in '..\..\All Program\dmMasterUnit.pas' {dm_master: TDataModule};

{$R *.res}

var
  DllApplication: TApplication;

exports
  HISExtraExec;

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
