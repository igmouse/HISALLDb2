library HISRefer;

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
  Windows,
  Forms,
  Classes,
  MConnect,
  SConnect,
  DBClient,
  ReferUnit in 'ReferUnit.pas' {FrmRefer},
  SearchUnit in 'SearchUnit.pas' {frmSeach},
  CommonDll in '..\..\KHS Common\CommonDll.pas',
  CommonDllClient in '..\..\KHS Common\CommonDllClient.pas',
  CommonKHS in '..\..\KHS Common\CommonKHS.pas',
  CommonRegUnit in '..\..\KHS Common\CommonRegUnit.pas',
  ConstantKHSUnit in '..\..\KHS Common\ConstantKHSUnit.pas';

{$R *.res}
var
  DLLApp: TApplication;
  //DLLScr: TScreen;
  //DLLAppHandle: THandle;

{procedure RestoreAppAndScr;
begin
  //Screen := DLLScr;
  Application := DLLApp;
end;}

procedure DllMain(reason: integer);
begin
   case reason of
     DLL_PROCESS_ATTACH:
     begin
       DLLApp := Application;
     end;
     DLL_PROCESS_DETACH:
     begin
       //DLL unloading...
       Application := DLLApp;
     end;
   end;
end; (*DllMain*)

function ShowRefer(App: TApplication; connect: TSocketConnection;
  cds_Hospital, cds_Doc: TClientDataSet; pPath: PChar; U: PUserInfomation; P: PPT): boolean;
begin
  user.pb_cmp_cd := U^.pb_cmp_cd;
  Application := App;
  FrmRefer := TFrmRefer.Create(Application);
  FrmRefer.PX := P;
  ///FrmRefer.
  //FrmRefer.FormStyle := fsMDIChild;
  FrmRefer.cds_hospital.CloneCursor(cds_Hospital, false);
  FrmRefer.cds_dr.CloneCursor(cds_Doc, false);
  FrmRefer.cds_select.RemoteServer := connect;
  FrmRefer.cds_ks.RemoteServer := connect;
  FrmRefer.cds_mater_cause_refer.RemoteServer := connect;
  FrmRefer.cds_datatimeserver.RemoteServer := connect;
  FrmRefer.cds_insert.RemoteServer := connect;
  FrmRefer.cds_genno.RemoteServer := connect;
  FrmRefer.cds_refer.RemoteServer := connect;
  FrmRefer.OnShow := FrmRefer.FormShow;
  try
    FrmRefer.ShowModal;
  finally
    FrmRefer.Free;
  end;
end;

function ShowReferOther(App: TApplication; connect: TSocketConnection; pPath: PChar; U: PUserInfomation; P: PPT): boolean;
begin
  user.pb_cmp_cd := U^.pb_cmp_cd;
  Application := App;
  FrmRefer := TFrmRefer.Create(Application);
  FrmRefer.PX := P;
  //FrmRefer.cds_hospital.CloneCursor(cds_Hospital, true);
  //FrmRefer.cds_dr.CloneCursor(cds_Doc, true);
  FrmRefer.cds_select.RemoteServer := connect;
  FrmRefer.cds_ks.RemoteServer := connect;
  FrmRefer.cds_mater_cause_refer.RemoteServer := connect;
  FrmRefer.cds_datatimeserver.RemoteServer := connect;
  FrmRefer.cds_insert.RemoteServer := connect;
  FrmRefer.cds_genno.RemoteServer := connect;
  FrmRefer.cds_refer.RemoteServer := connect;
  FrmRefer.cds_hospital.RemoteServer := connect;
  FrmRefer.cds_dr.RemoteServer := connect;
  FrmRefer.cds_hospital.ProviderName := 'dsp_cmd';
  FrmRefer.cds_dr.ProviderName := 'dsp_cmd';
  FrmRefer.cds_hospital.CommandText := 'select AREA_OFF_ID, AREA_OFF_NAME from PBM_PP_AREA order by AREA_OFF_ID';
  FrmRefer.cds_hospital.Open;
  FrmRefer.cds_dr.CommandText := 'select em_cd, (em_name||'' ''||em_sname) as em_des, '+
                             'em_cmp_cd, em_cmp_cd from emm_employee where em_type=''D''';
  FrmRefer.cds_dr.Open;
  FrmRefer.ShowModal;
  FrmRefer.Free;
end;

exports
  ShowRefer,
  ShowReferOther;

begin
  DllProc := @DllMain;
  DllProc(DLL_PROCESS_ATTACH);
end.
 