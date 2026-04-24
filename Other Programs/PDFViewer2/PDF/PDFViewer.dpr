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
  PDFViewerUnit in '..\PDFViewer\PDFViewerUnit.pas' {frmPDFViewer};

{$R *.res}

var
  frmPDFViewer: TfrmPDFViewer;

procedure PDFViewIni(AHandle: THandle; AURL: PChar); stdcall;
begin
  if frmPDFViewer=nil then
  begin
    //ShowMessage(StrPas(AURL));
    frmPDFViewer := TfrmPDFViewer.Create(nil);
    frmPDFViewer.URI := StrPas(AURL);
    frmPDFViewer.Caption := 'PDF Viewer';
    frmPDFViewer.CompanyCode := '1';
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
  try
    frmPDFViewer.PdfView.Clear;
    frmPDFViewer.CompanyCode := StrPas(CompanyCode);
    frmPDFViewer.pdfViewer.Profile.GHN := StrPas(AHN);
    frmPDFViewer.pdfViewer.
    frmPDFViewer.ButtonViewer.TypeId := ATypeId;

    frmPDFViewer.ShowModal;
  finally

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



begin
end.
