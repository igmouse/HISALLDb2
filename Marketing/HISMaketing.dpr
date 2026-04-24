library HISMaketing;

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
  Dialogs,
  CheckUpUnit in 'CheckUp\Frames\CheckUpUnit.pas' {FraCheckUp: TFrame},
  MasterMarketingUnit in '..\All Program\MasterMarketingUnit.pas' {MarketingFrm},
  CommonKHS in '..\KHS Common\CommonKHS.pas',
  CommonDll in '..\KHS Common\CommonDll.pas',
  CommonDllClient in '..\KHS Common\CommonDllClient.pas',
  MasterARUnit in 'MasterAR\Frames\MasterARUnit.pas' {FraMarterAR: TFrame},
  DMMarketingUnit in 'DM\DMMarketingUnit.pas' {dm_marketing: TDataModule},
  MasterUnit in 'Masters\MasterUnit.pas' {fraMaster: TFrame},
  MasterTypeUnit in 'MasterType\MasterTypeUnit.pas' {fraMasterType: TFrame};

{$R *.res}

var
  DllApplication: TApplication;

exports
  MarketingExec;

procedure DLLUnloadProc(Reason: Integer); register;
begin
  case Reason of
    DLL_PROCESS_ATTACH: begin end;
    DLL_PROCESS_DETACH: begin
                          if Assigned(DllApplication) then
                          begin
                            Application := DllApplication;
                          end;  
                          //ShowMessage('DLL_PROCESS_DETACH');
                        end;
    DLL_THREAD_ATTACH: begin end;
    DLL_THREAD_DETACH: begin
                         //Application := DllApplication;
                       end;
  end; 
end;

begin
  if not Assigned(DllApplication) then
  begin
    DllApplication := Application;
    
  end;  
  DLLProc := @DLLUnloadProc; 
end.
