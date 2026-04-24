unit AssignUnit;

interface

type
  TAssign = class
  private
    FAssignDate: TDate;
    FGHN: string;
    FAssignNo: integer;
    FVisitDate: TDate;
    FVisitNo: integer;
    procedure SeTAssign(const Value: TDate);
    procedure SetAssignNo(const Value: integer);
    procedure SetGHN(const Value: string);
    procedure SetVisitDate(const Value: TDate);
    procedure SetVisitNo(const Value: integer);
  public
    property GHN: string read FGHN write SetGHN;
    property VisitNo: integer read FVisitNo write SetVisitNo;
    property VisitDate: TDate read FVisitDate write SetVisitDate;
    property AssignNo: integer read FAssignNo write SetAssignNo;
    property AssignDate: TDate read FAssignDate write SeTAssign;
  end;

implementation


{ TAssign }

procedure TAssign.SeTAssign(const Value: TDate);
begin
  FAssignDate := Value;
end;

procedure TAssign.SetAssignNo(const Value: integer);
begin
  FAssignNo := Value;
end;

procedure TAssign.SetGHN(const Value: string);
begin
  FGHN := Value;
end;

procedure TAssign.SetVisitDate(const Value: TDate);
begin
  FVisitDate := Value;
end;

procedure TAssign.SetVisitNo(const Value: integer);
begin
  FVisitNo := Value;
end;

end.
