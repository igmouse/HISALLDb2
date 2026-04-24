unit TypeIdUnit;

interface

uses classes;
type
  TTypeId = class
  private
    FButtonHint: string;
    FButtonCaption: string;
    FButtonId: integer;
    procedure SetButtonCaption(const Value: string);
    procedure SetButtonHint(const Value: string);
    procedure SetButtonId(const Value: integer);
  published
    property ButtonCaption: string read FButtonCaption write SetButtonCaption;
    property ButtonHint: string read FButtonHint write SetButtonHint;
    property ButtonId: integer read FButtonId write SetButtonId;
  end;

implementation

{ TTypeId }

procedure TTypeId.SetButtonCaption(const Value: string);
begin
  FButtonCaption := Value;
end;

procedure TTypeId.SetButtonHint(const Value: string);
begin
  FButtonHint := Value;
end;

procedure TTypeId.SetButtonId(const Value: integer);
begin
  FButtonId := Value;
end;

end.
