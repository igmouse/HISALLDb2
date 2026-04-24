unit PDFHNViewerUnit;
{$WARN SYMBOL_PLATFORM OFF}

interface

uses
  ComObj, ActiveX, PDFHNViewer_TLB, StdVcl, MainUnit, Classes, Messages,
  Dialogs, DMUnit, SysUtils;

type
  TCoPDFHNViewer = class(TAutoObject, ICoPDFHNViewer)
  protected
    procedure Exec(CompanyCode, HN: PChar; VisitDate: TDateTime); safecall;

  end;

implementation

uses ComServ;

procedure TCoPDFHNViewer.Exec(CompanyCode, HN: PChar; VisitDate: TDateTime);
begin
  if frmViewPDF = nil then
  begin
    // DM := TDM.Create(nil);
    frmViewPDF := TfrmViewPDF.Create(nil);
    // Application.CreateForm(TDM, DM);
    // Application.CreateForm(TfrmViewPDF, frmViewPDF);
    ShowMessage('CHANA');
  end;
  frmViewPDF.HN := StrPas(HN);
  frmViewPDF.CompanyCode := StrPas(CompanyCode);
  //frmViewPDF.GetLocalHNByHN;
  frmViewPDF.ShowModal;
end;

initialization

TAutoObjectFactory.Create(ComServer, TCoPDFHNViewer, Class_CoPDFHNViewer,
  ciMultiInstance, tmApartment);

end.
