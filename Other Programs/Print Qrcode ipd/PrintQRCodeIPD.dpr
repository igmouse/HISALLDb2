library PrintQRCodeIPD;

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
  midaslib,
  CommonDll in '..\..\KHS Common\CommonDll.pas',
  CommonDllClient in '..\..\KHS Common\CommonDllClient.pas',
  CommonKHS in '..\..\KHS Common\CommonKHS.pas',
  CommonRegUnit in '..\..\KHS Common\CommonRegUnit.pas',
  ConstantKHSUnit in '..\..\KHS Common\ConstantKHSUnit.pas',
  PrintQRCodeIPDUnit in 'PrintQRCodeIPDUnit.pas' {FPrintQRCodeIPD},
  frmARBelowHNUnit in '..\..\Registeration\Forms\frmARBelowHNUnit.pas' {frmARBelowHN};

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

function ShowPrintQrCodeIPD(connect: TSocketConnection; pPath, pType, pb_cmp_cd, pAN: olevariant): olevariant; stdcall;
begin

//  Application := App;
  FPrintQRCodeIPD := TFPrintQRCodeIPD.Create(Application);
//  FrmRefer.PX := P;
  ///FrmRefer.
  //FrmRefer.FormStyle := fsMDIChild;
//  FPrintQRCodeIPD.cds_searchhn.CloneCursor(cds_searchhn, false);
  FPrintQRCodeIPD.cds_searchhn.RemoteServer := connect;
  FPrintQRCodeIPD.xPathReport := pPath;
  user.pb_cmp_cd := pb_cmp_cd;
  FPrintQRCodeIPD.e_an.Text := pAN;
  FPrintQRCodeIPD.xType := pType;
  FPrintQRCodeIPD.OnShow := FPrintQRCodeIPD.FormShow;
  try
    FPrintQRCodeIPD.ShowModal;
  finally
    FPrintQRCodeIPD.Free;
  end;
end;

exports
  ShowPrintQrCodeIPD;

begin
  DllProc := @DllMain;
  DllProc(DLL_PROCESS_ATTACH);
end.
