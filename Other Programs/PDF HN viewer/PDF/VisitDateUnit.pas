unit VisitDateUnit;

interface

uses classes;

type
  TVisitDate = class
  private
    FVisitDate: TDateTime;
    FMsPdf: TMemoryStream;
    procedure SetVisitDate(const Value: TDateTime);
    procedure SetMsPdf(const Value: TMemoryStream);
  published
    property VisitDate: TDateTime read FVisitDate write SetVisitDate;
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

procedure TVisitDate.SetMsPdf(const Value: TMemoryStream);
begin
  FMsPdf := Value;
end;

procedure TVisitDate.SetVisitDate(const Value: TDateTime);
begin
  FVisitDate := Value;
end;

end.
