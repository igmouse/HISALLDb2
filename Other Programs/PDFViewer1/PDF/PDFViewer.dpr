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
  Forms,
  Dialogs,
  dxCore,
  frmPDFViewerUnit in 'PDFView\frmPDFViewerUnit.pas' {frmPDFViewer},
  IndexUnit in 'IndexUnit.pas',
  ItemIndexUnit in 'ItemIndexUnit.pas',
  VisitDateUnit in 'VisitDateUnit.pas',
  WaittingProgressUnit in 'WaittingProgressUnit.pas' {frmWaitingProgress},
  TypeIdUnit in 'TypeIdUnit.pas',
  frmAuthorizationUnit in 'PDFView\frmAuthorizationUnit.pas' {frmAuthorization},
  AuthorizationUserUnit in 'PDFView\AuthorizationUserUnit.pas',
  UtilsXUnit in 'PDFView\UtilsXUnit.pas',
  AttrUnit in 'PDFView\AttrUnit.pas',
  PrintReqUnit in 'PrintReqUnit.pas' {frmSaveAs};

{$R *.res}
var
  frmPDFViewer: TfrmPDFViewer;

{procedure PDFViewExec(AHandle: THandle; ACompanyCode: PChar ; AHN: PChar; ATypeId: integer); stdcall;
var
  HN, CompanyCode: PChar;
begin
  Application.Handle := AHandle;
  frmPDFViewer := TfrmPDFViewer.Create(Application);
  GetMem(CompanyCode, StrLen(ACompanyCode)*sizeof(PChar));
  GetMem(HN, StrLen(AHN)*sizeof(PChar));
  StrCopy(CompanyCode, ACompanyCode);
  StrCopy(HN, AHN);
  try
    frmPDFViewer.ShowModal;
  finally
    FreeMem(CompanyCode);
    FreeMem(HN);
    frmPDFViewer.Free;
  end;
end;}

procedure PDFViewIni(AHandle: THandle; AURL: PChar); stdcall;
begin
  if frmPDFViewer=nil then
  begin
    //ShowMessage(StrPas(AURL));
    frmPDFViewer := TfrmPDFViewer.Create(nil);
    frmPDFViewer.URL := StrPas(AURL);
    frmPDFViewer.Caption := 'PDF Viewer';
    frmPDFViewer.CompanyCode := '1';
    frmPDFViewer.GetTypeId;
  end;
end;

procedure PDFViewURL(AURL: PChar); stdcall;
begin
  if frmPDFViewer<>nil then
  begin
    //ShowMessage(StrPas(AURL));
    //frmPDFViewer := TfrmPDFViewer.Create(nil);
    frmPDFViewer.URL := StrPas(AURL);
    //frmPDFViewer.Caption := 'PDF Viewer';
    //frmPDFViewer.CompanyCode := '1';
    frmPDFViewer.ClearButton;
    frmPDFViewer.GetTypeId;
  end;
end;

procedure PDFViewExecByVisitDate(ACompanyCode:PChar; AHN: PChar; ATypeId: integer; AVisitDate: TDateTime); stdcall;
var
  HN, CompanyCode: PChar;
begin
  if frmPDFViewer=nil then
  begin
    ShowMessage('ต้องเรียก Procedure PDFViewIni ก่อน');
    exit;
  end;
  //GetMem(CompanyCode, StrLen(ACompanyCode)*sizeof(PChar));
  //GetMem(HN, StrLen(AHN)*sizeof(PChar));
  //StrCopy(CompanyCode, ACompanyCode);
  //StrCopy(HN, AHN);
  try
    frmPDFViewer.aClear.Execute;
    frmPDFViewer.CompanyCode := StrPas(CompanyCode);
    //frmPDFViewer.CompanyCode := StrPas(CompanyCode);
    frmPDFViewer.HN := StrPas(HN);
    frmPDFViewer.ActiveStatus := ATypeId;
    frmPDFViewer.VisitDate := AVisitDate;
    frmPDFViewer.GetLocalHNByHN;
    frmPDFViewer.FirstLoadEnableVisitDate := true;
    frmPDFViewer.aSearch.Execute;
    frmPDFViewer.FirstLoadEnableVisitDate := false;
    frmPDFViewer.ShowModal;
  finally
    //FreeMem(CompanyCode);
    //FreeMem(HN);
  end;
end;

procedure PDFViewLoadExecSkin(ACompanyCode:PChar; ASkin: PChar); stdcall;
var
  HN, CompanyCode: PChar;
begin
  //ShowMessage(StrPas(ACompanyCode)+' '+StrPas(AHN)+' '+inttostr(ATypeId));

  if frmPDFViewer=nil then
  begin
    ShowMessage('ต้องเรียก Procedure PDFViewIni ก่อน');
    exit;
  end;
  //GetMem(CompanyCode, StrLen(ACompanyCode)*sizeof(PChar));
  //GetMem(HN, StrLen(AHN)*sizeof(PChar));
  //StrCopy(CompanyCode, ACompanyCode);
  //StrCopy(HN, AHN);
  try
    //AHN
    frmPDFViewer.aClear.Execute;
    //ShowMessage('1');
    frmPDFViewer.CompanyCode := StrPas(ACompanyCode);
    //ShowMessage('2');
    //frmPDFViewer.HN := StrPas(AHN);
    frmPDFViewer.cxLookAndFeelController1.SkinName := StrPas(ASkin);
    //ShowMessage('3');
    frmPDFViewer.ActiveStatus := 1;
    //ShowMessage('4');
    frmPDFViewer.VisitDate := now;
    //ShowMessage('5');
    //frmPDFViewer.GetLocalHNByHN;
    //ShowMessage('6');
    //frmPDFViewer.FirstLoadEnableVisitDate := false;
    //ShowMessage('7');
    //frmPDFViewer.aSearch.Execute;
    //ShowMessage('8');
    frmPDFViewer.ShowModal;
  finally
    //FreeMem(CompanyCode);
    //FreeMem(HN);
  end;
end;

procedure PDFViewExecByVisitDateSkin(ACompanyCode:PChar; AHN: PChar; ATypeId: integer; AVisitDate: TDateTime; Skin: PChar); stdcall;
var
  HN, CompanyCode: PChar;
begin
  if frmPDFViewer=nil then
  begin
    ShowMessage('ต้องเรียก Procedure PDFViewIni ก่อน');
    exit;
  end;
  //GetMem(CompanyCode, StrLen(ACompanyCode)*sizeof(PChar));
  //GetMem(HN, StrLen(AHN)*sizeof(PChar));
  //StrCopy(CompanyCode, ACompanyCode);
  //StrCopy(HN, AHN);
  try
    frmPDFViewer.aClear.Execute;
    frmPDFViewer.CompanyCode := StrPas(CompanyCode);
    frmPDFViewer.cxLookAndFeelController1.SkinName := StrPas(Skin);
    frmPDFViewer.HN := StrPas(HN);
    frmPDFViewer.ActiveStatus := ATypeId;
    frmPDFViewer.VisitDate := AVisitDate;
    frmPDFViewer.GetLocalHNByHN;
    frmPDFViewer.FirstLoadEnableVisitDate := true;
    frmPDFViewer.aSearch.Execute;
    frmPDFViewer.FirstLoadEnableVisitDate := false;
    frmPDFViewer.ShowModal;
  finally
    //FreeMem(CompanyCode);
    //FreeMem(HN);
  end;
end;


procedure PDFViewExec(ACompanyCode:PChar; AHN: PChar; ATypeId: integer); stdcall;
var
  HN, CompanyCode: PChar;
begin
  //ShowMessage(StrPas(ACompanyCode)+' '+StrPas(AHN)+' '+inttostr(ATypeId));

  if frmPDFViewer=nil then
  begin
    ShowMessage('ต้องเรียก Procedure PDFViewIni ก่อน');
    exit;
  end;
  //GetMem(CompanyCode, StrLen(ACompanyCode)*sizeof(PChar));
  //GetMem(HN, StrLen(AHN)*sizeof(PChar));
  //StrCopy(CompanyCode, ACompanyCode);
  //StrCopy(HN, AHN);
  try
    //AHN
    frmPDFViewer.aClear.Execute;
    //ShowMessage('1');
    frmPDFViewer.CompanyCode := StrPas(ACompanyCode);
    //ShowMessage('2');
    frmPDFViewer.HN := StrPas(AHN);
    //ShowMessage('3');
    frmPDFViewer.ActiveStatus := ATypeId;
    //ShowMessage('4');
    frmPDFViewer.VisitDate := now;
    //ShowMessage('5');
    frmPDFViewer.GetLocalHNByHN;
    //ShowMessage('6');
    frmPDFViewer.FirstLoadEnableVisitDate := false;
    //ShowMessage('7');
    frmPDFViewer.aSearch.Execute;
    //ShowMessage('8');
    frmPDFViewer.ShowModal;
  finally
    //FreeMem(CompanyCode);
    //FreeMem(HN);
  end;
end;

procedure PDFViewExecSkin(ACompanyCode:PChar; AHN: PChar; ATypeId: integer; ASkin: PChar; Canprint: PChar); stdcall;
var
  HN, CompanyCode: PChar;
begin
  //ShowMessage(StrPas(ACompanyCode)+' '+StrPas(AHN)+' '+inttostr(ATypeId));

  if frmPDFViewer=nil then
  begin
    ShowMessage('ต้องเรียก Procedure PDFViewIni ก่อน');
    exit;
  end;
  //GetMem(CompanyCode, StrLen(ACompanyCode)*sizeof(PChar));
  //GetMem(HN, StrLen(AHN)*sizeof(PChar));
  //StrCopy(CompanyCode, ACompanyCode);
  //StrCopy(HN, AHN);
  try
    //AHN
    frmPDFViewer.aClear.Execute;
    //ShowMessage('1');
    frmPDFViewer.CompanyCode := StrPas(ACompanyCode);
    //ShowMessage('2');
    frmPDFViewer.HN := StrPas(AHN);
    frmPDFViewer.cxLookAndFeelController1.SkinName := StrPas(ASkin);
    frmPDFViewer.Canprint := StrPas(Canprint);
    //ShowMessage('3');
    frmPDFViewer.ActiveStatus := ATypeId;
    //ShowMessage('4');
    frmPDFViewer.VisitDate := now;
    //ShowMessage('5');
    frmPDFViewer.GetLocalHNByHN;
    //ShowMessage('6');
    frmPDFViewer.FirstLoadEnableVisitDate := false;
    //ShowMessage('7');
    frmPDFViewer.aSearch.Execute;
    //ShowMessage('8');
    frmPDFViewer.ShowModal;
  finally
    //FreeMem(CompanyCode);
    //FreeMem(HN);
  end;
end;

procedure PDFViewExec1(AHandle: THandle; AURL: PChar; ACompanyCode:PChar; AHN: PChar; ATypeId: integer); stdcall;
var
  PDF: TfrmPDFViewer;
begin
  PDF := TfrmPDFViewer.Create(nil);
  PDF.CompanyCode := StrPas(ACompanyCode);
  PDF.HN := StrPas(AHN);
  PDF.URL := StrPas(AURL);
  PDF.ActiveStatus := ATypeId;
  PDF.VisitDate := now;
  PDF.GetLocalHNByHN;
  PDF.FirstLoadEnableVisitDate := false;
  PDF.aSearch.Execute;
  try
    PDF.ShowModal;
  finally
    FreeAndNil(PDF);
  end;
end;

procedure PDFViewDestroy; stdcall;
begin

  if frmPDFViewer<>nil then
  begin
    //frmPDFViewer.Hide;
    FreeAndNil(frmPDFViewer);
    //dxFinalizeGDIPlus;
  end;
end;

exports
  PDFViewExec name 'PDFViewExec',
  PDFViewExecSkin name 'PDFViewExecSkin',
  PDFViewExecByVisitDate name 'PDFViewExecByVisitDate',
  PDFViewDestroy name 'PDFViewDestroy',
  PDFViewLoadExecSkin name 'PDFViewLoadExecSkin',
  PDFViewIni name 'PDFViewIni',
  PDFViewExec1 name 'PDFViewExec1',
  dxInitialize name 'dxInitializeGDIPlus',
  dxFinalize name 'dxFinalizeGDIPlus',
  PDFViewURL name 'PDFViewURL';
begin
end.
