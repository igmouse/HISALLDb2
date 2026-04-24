unit VisitDateUnit;

interface

uses classes;

type
  TVisitDate = class
  private
    FVisitDate: TDateTime;
    FMsPdf: TMemoryStream;
    FLastPage: integer;
    FMaxPage: integer;
    procedure SetVisitDate(const Value: TDateTime);
    procedure SetMsPdf(const Value: TMemoryStream);
    procedure SetLastPage(const Value: integer);
    procedure SetMaxPage(const Value: integer);
  published
    property VisitDate: TDateTime read FVisitDate write SetVisitDate;
    property LastPage: integer read FLastPage write SetLastPage;
    property MaxPage: integer read FMaxPage write SetMaxPage;
    property MsPdf: TMemoryStream read FMsPdf write SetMsPdf;
  public
    constructor Create(AVisitDate: TDateTime);
    procedure CreateMsPdf;
    Destructor Destroy; override;
  end;

implementation

{ TVisitDate }

constructor TVisitDate.Create(AVisitDate: TDateTime);
begin
  VisitDate := AVisitDate;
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
    MsPdf.Free;
  inherited;
end;

procedure TVisitDate.SetLastPage(const Value: integer);
begin
  FLastPage := Value;
end;

procedure TVisitDate.SetMaxPage(const Value: integer);
begin
  FMaxPage := Value;
end;

procedure TVisitDate.SetMsPdf(const Value: TMemoryStream);
begin
  FMsPdf := Value;
end;

procedure TVisitDate.SetVisitDate(const Value: TDateTime);
begin
  FVisitDate := Value;
end;

end.
