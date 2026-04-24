unit DataTypeIdUnit;

interface

type
TDataTypeId = class
  private
    FTypeId: integer;
    FDescription: string;
    procedure SetDescription(const Value: string);
    procedure SetTypeId(const Value: integer);
  published
public
  property TypeId: integer read FTypeId write SetTypeId;
  property Description: string read FDescription write SetDescription;
end;

implementation

{ TDataTypeId }

procedure TDataTypeId.SetDescription(const Value: string);
begin
  FDescription := Value;
end;

procedure TDataTypeId.SetTypeId(const Value: integer);
begin
  FTypeId := Value;
end;

end.
