library PDFViewer;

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
  Dialogs,
  Forms,
  dxGDIPlusAPI,
  IndexUnit in 'PDF\IndexUnit.pas',
  ItemIndexUnit in 'PDF\ItemIndexUnit.pas',
  MainUnit in 'PDF\MainUnit.pas' {frmViewPDF},
  MessageUnit in 'PDF\MessageUnit.pas',
  VisitDateUnit in 'PDF\VisitDateUnit.pas',
  WaittingProgressUnit in 'PDF\WaittingProgressUnit.pas' {frmWaitingProgress};

{$R *.res}

procedure PDFViewIni(AHandle: THandle; AConfig: PChar); stdcall;
begin
  if frmViewPDF=nil then
  begin
    Application.Handle := AHandle;
    Path := StrPas(AConfig);
    frmViewPDF := TfrmViewPDF.Create(Application);
    frmViewPDF.Caption := 'PDF Viewer';
    frmViewPDF.Action := nil;
    frmViewPDF.ActiveControl := nil;
  end;
end;

procedure PDFViewExecByVisitDate(ACompanyCode:PChar; AHN: PChar; ATypeId: integer; AVisitDate: TDateTime); stdcall;
var
  HN, CompanyCode: PChar;
begin
  if frmViewPDF=nil then
  begin
    ShowMessage('ต้องเรียก Procedure PDFViewIni ก่อน');
    exit;
  end;
  GetMem(CompanyCode, StrLen(ACompanyCode)*sizeof(PChar));
  GetMem(HN, StrLen(AHN)*sizeof(PChar));
  StrCopy(CompanyCode, ACompanyCode);
  StrCopy(HN, AHN);
  try
    frmViewPDF.aClear.Execute;
    frmViewPDF.CompanyCode := StrPas(CompanyCode);
    frmViewPDF.HN := StrPas(HN);
    frmViewPDF.ActiveStatus := ATypeId;
    frmViewPDF.VisitDate := AVisitDate;
    frmViewPDF.GetLocalHNByHN;
    frmViewPDF.FirstLoadEnableVisitDate := true;
    frmViewPDF.aSearch.Execute;
    frmViewPDF.FirstLoadEnableVisitDate := false;
    frmViewPDF.ShowModal;
  finally
    FreeMem(CompanyCode);
    FreeMem(HN);
  end;
end;

procedure PDFViewExec(ACompanyCode:PChar; AHN: PChar; ATypeId: integer); stdcall;
var
  HN, CompanyCode: PChar;
begin
  if frmViewPDF=nil then
  begin
    ShowMessage('ต้องเรียก Procedure PDFViewIni ก่อน');
    exit;
  end;
  GetMem(CompanyCode, StrLen(ACompanyCode)*sizeof(PChar));
  GetMem(HN, StrLen(AHN)*sizeof(PChar));
  StrCopy(CompanyCode, ACompanyCode);
  StrCopy(HN, AHN);
  try
    {frmViewPDF.aClear.Execute;
    frmViewPDF.CompanyCode := StrPas(CompanyCode);
    frmViewPDF.HN := StrPas(HN);
    frmViewPDF.ActiveStatus := ATypeId;
    frmViewPDF.VisitDate := now;
    frmViewPDF.GetLocalHNByHN;
    frmViewPDF.FirstLoadEnableVisitDate := false;
    frmViewPDF.aSearch.Execute;}
    frmViewPDF.ShowModal;
  finally
    FreeMem(CompanyCode);
    FreeMem(HN);
  end;
end;

procedure PDFViewDestroy; stdcall;
begin
  if frmViewPDF<>nil then
  begin
    FreeAndNil(frmViewPDF);
  end;
end;

exports
  PDFViewExec name 'PDFViewExec',
  PDFViewExecByVisitDate name 'PDFViewExecByVisitDate',
  PDFViewDestroy name 'PDFViewDestroy',
  PDFViewIni name 'PDFViewIni',
  dxInitializeGDIPlus name 'dxInitializeGDIPlus',
  dxFinalizeGDIPlus name 'dxFinalizeGDIPlus';

begin

end.
