library PDFHNViewer;

uses
  ComServ,
  SysUtils,
  PDFHNViewer_TLB in 'PDFHNViewer_TLB.pas',
  PDFHNViewerUnit in 'PDFHNViewerUnit.pas' {CoPDFHNViewer: CoClass},
  Unit1 in 'Unit1.pas' {Form1},
  DMUnit in 'PDF\DMUnit.pas' {DM: TDataModule},
  IndexUnit in 'PDF\IndexUnit.pas',
  ItemIndexUnit in 'PDF\ItemIndexUnit.pas',
  MainUnit in 'PDF\MainUnit.pas' {frmViewPDF},
  MessageUnit in 'PDF\MessageUnit.pas',
  PDFPageItemIndexUnit in 'PDF\PDFPageItemIndexUnit.pas',
  VisitDateUnit in 'PDF\VisitDateUnit.pas',
  WaittingProgressUnit in 'PDF\WaittingProgressUnit.pas' {frmWaitingProgress};

exports
  DllGetClassObject,
  DllCanUnloadNow,
  DllRegisterServer,
  DllUnregisterServer;

//{$R *.TLB}

{$R *.RES}

procedure PDFViewExec(CompanyCode, HN: PChar; VisitDate: TDateTime);
begin
  if frmViewPDF = nil then
  begin
    frmViewPDF := TfrmViewPDF.Create(nil);
  end;
  try
    frmViewPDF.HN := StrPas(HN);
    frmViewPDF.CompanyCode := StrPas(CompanyCode);
    frmViewPDF.ShowModal;
  finally

  end;
end;

exports
  PDFViewExec;

begin
end.
