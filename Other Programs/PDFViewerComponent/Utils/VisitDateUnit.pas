unit VisitDateUnit;

interface

uses classes, UtilsUnit, ModelUnit, SysUtils, Variants;

type
  TVisitDate = class
  private
    FVisitDate: TDateTime;
    FMsPdf: TMemoryStream;
    FLastPage: integer;
    FMaxPage: integer;
    FCompanyCode: string;
    FGHN: string;
    FViewItem: integer;
    FURI: string;
    FPageCount: integer;
    FLastCount: integer;
    FMaxCount: integer;
    FDoctorCode: string;
    procedure SetVisitDate(const Value: TDateTime);
    procedure SetMsPdf(const Value: TMemoryStream);
    procedure SetLastPage(const Value: integer);
    procedure SetMaxPage(const Value: integer);
    procedure SetCompanyCode(const Value: string);
    procedure SetGHN(const Value: string);
    procedure SetViewItem(const Value: integer);
    procedure SetURI(const Value: string);
    procedure SetPageCount(const Value: integer);
    procedure SetLastCount(const Value: integer);
    procedure SetMaxCount(const Value: integer);
    procedure SetDoctorCode(const Value: string);
  published
    property VisitDate: TDateTime read FVisitDate write SetVisitDate;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property GHN: string read FGHN write SetGHN;
    property URI: string read FURI write SetURI;
    property DoctorCode: string read FDoctorCode write SetDoctorCode;
    property ViewItem: integer read FViewItem write SetViewItem;
    property LastPage: integer read FLastPage write SetLastPage;
    property LastCount: integer read FLastCount write SetLastCount;
    property MaxCount: integer read FMaxCount write SetMaxCount;
    property MaxPage: integer read FMaxPage write SetMaxPage;
    property PageCount: integer read FPageCount write SetPageCount;
    property MsPdf: TMemoryStream read FMsPdf write SetMsPdf;
  public
    procedure PDFVisitDate;
    constructor Create(AVisitDate: TDateTime; AURI, ACompanyCode, AGHN: string; AViewItem, APageCount: integer); overload;
    constructor Create(AURI, ACompanyCode, AGHN: string; AViewItem, APageCount: integer);overload;
    procedure CreateMsPdf;
    Destructor Destroy; override;
  end;

implementation

{ TVisitDate }

constructor TVisitDate.Create(AVisitDate: TDateTime; AURI, ACompanyCode, AGHN: string; AViewItem, APageCount: integer);
begin
  VisitDate := AVisitDate;
  CompanyCode := ACompanyCode;
  GHN := AGHN;
  URI := AURI;
  ViewItem := AViewItem;
  PageCount := APageCount;
  LastPage := 1;
  PDFVisitDate;
end;

constructor TVisitDate.Create(AURI, ACompanyCode, AGHN: string; AViewItem,
  APageCount: integer);
begin
  CompanyCode := ACompanyCode;
  GHN := AGHN;
  URI := AURI;
  ViewItem := AViewItem;
  PageCount := APageCount;
  LastPage := 1;
end;

procedure TVisitDate.CreateMsPdf;
begin
  if MsPdf=nil then
    MsPdf := TMemoryStream.Create;
end;

destructor TVisitDate.Destroy;
begin
  if MsPdf<>nil then
  begin
    MsPdf.Clear;
    MsPdf.Free;
  end;
  inherited;
end;

procedure TVisitDate.PDFVisitDate;
var
  url: string;
  PDFModel: TPDFModel;
  lMaxCount: TMaxCount;
begin
  if VisitDate=StrToDate('01/01/1900') then
  begin
    try
      url := URI+'GetNewPDFAllByVisitDateRecord?companyCode='+CompanyCode
        + '&hospitalNumber=' + GHN;
      lMaxCount := TUtil.GetServiceToObject<TMaxCount>(url);
      MaxCount := lMaxCount.MaxCount;
      url := URI+'GetPDFPageByClassVisitDateRecord?companyCode='+CompanyCode
            + '&hospitalNumber=' + GHN + '&pages='
            +inttostr(LastPage)+'&counts='+inttostr(PageCount);
      PDFModel := TUtil.GetServiceToObject<TPDFModel>(url);
      CreateMsPdf;
      MsPdf.Clear;
      if pdfModel.PDFBytes='' then
      begin
        MsPdf.Clear;
        exit;
      end;
      MsPdf := TUtil.GetJSONToMemoryStream(PDFModel.PDFBytes);
      MsPdf.Position := 0;
      LastPage := LastPage+1;
    finally

    end;
    exit;
  end;

  if VisitDate=StrToDate('30/12/1899') then
  begin
    try
      url := URI+'GetNewPDFAllByVisitDateRecord?companyCode='+CompanyCode
        + '&hospitalNumber=' + GHN +'&item='+inttostr(ViewItem);
      lMaxCount := TUtil.GetServiceToObject<TMaxCount>(url);
      MaxCount := lMaxCount.MaxCount;
      url := URI+'GetPDFPageByClassVisitDateRecord?companyCode='+CompanyCode
            + '&hospitalNumber=' + GHN +'&item='+inttostr(ViewItem)+ '&pages='
            +inttostr(LastPage)+'&counts='+inttostr(PageCount);
      PDFModel := TUtil.GetServiceToObject<TPDFModel>(url);
      CreateMsPdf;
      MsPdf.Clear;
      if pdfModel.PDFBytes='' then
      begin
        MsPdf.Clear;
        exit;
      end;
      MsPdf := TUtil.GetJSONToMemoryStream(PDFModel.PDFBytes);
      MsPdf.Position := 0;
      LastPage := LastPage+1;
    finally

    end;
    exit;
  end;

  url := URI+'GetNewPDFAllByVisitDateRecord?companyCode='+CompanyCode
        + '&hospitalNumber=' + GHN +'&item='+inttostr(ViewItem)+ '&visitDateTime=' + FormatDateTime
        ('yyyy-mm-dd', VisitDate);
  lMaxCount := TUtil.GetServiceToObject<TMaxCount>(url);
  MaxCount := lMaxCount.MaxCount;
  url := URI+'GetPDFPageByClassVisitDateRecord?companyCode='+CompanyCode
        + '&hospitalNumber=' + GHN +'&item='+inttostr(ViewItem)+ '&visitDateTime=' + FormatDateTime
        ('yyyy-mm-dd', VisitDate)+'&pages='+inttostr(LastPage)+'&counts='+inttostr(PageCount);
  PDFModel := TUtil.GetServiceToObject<TPDFModel>(url);
  CreateMsPdf;
  MsPdf.Clear;
  if pdfModel.PDFBytes='' then
  begin
    MsPdf.Clear;
    exit;
  end;
  MsPdf := TUtil.GetJSONToMemoryStream(PDFModel.PDFBytes);
  MsPdf.Position := 0;
  LastPage := LastPage+1;
end;

procedure TVisitDate.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TVisitDate.SetDoctorCode(const Value: string);
begin
  FDoctorCode := Value;
end;

procedure TVisitDate.SetGHN(const Value: string);
begin
  FGHN := Value;
end;

procedure TVisitDate.SetLastCount(const Value: integer);
begin
  FLastCount := Value;
end;

procedure TVisitDate.SetLastPage(const Value: integer);
begin
  FLastPage := Value;
end;

procedure TVisitDate.SetMaxCount(const Value: integer);
begin
  FMaxCount := Value;
end;

procedure TVisitDate.SetMaxPage(const Value: integer);
begin
  FMaxPage := Value;
end;

procedure TVisitDate.SetMsPdf(const Value: TMemoryStream);
begin
  FMsPdf := Value;
end;

procedure TVisitDate.SetPageCount(const Value: integer);
begin
  FPageCount := Value;
end;

procedure TVisitDate.SetURI(const Value: string);
begin
  FURI := Value;
end;

procedure TVisitDate.SetViewItem(const Value: integer);
begin
  FViewItem := Value;
end;

procedure TVisitDate.SetVisitDate(const Value: TDateTime);
begin
  FVisitDate := Value;
end;

end.
