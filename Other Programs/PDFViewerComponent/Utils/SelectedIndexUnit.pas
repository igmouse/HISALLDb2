unit SelectedIndexUnit;

interface
type
  TSelectedIndex = class
  private
    FSelectIndex: integer;
    FSelectVisit: integer;
    procedure SetSelectIndex(const Value: integer);
    procedure SetSelectVisit(const Value: integer);
  public
    property SelectIndex: integer read FSelectIndex write SetSelectIndex;
    property SelectVisit: integer read FSelectVisit write SetSelectVisit;
  end;

implementation

{ TSelectedIndex }

procedure TSelectedIndex.SetSelectIndex(const Value: integer);
begin
  FSelectIndex := Value;
end;

procedure TSelectedIndex.SetSelectVisit(const Value: integer);
begin
  FSelectVisit := Value;
end;

end.
