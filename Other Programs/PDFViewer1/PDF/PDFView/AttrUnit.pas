unit AttrUnit;

interface
uses RTTI;
type
  TAttrX = class(TCustomAttribute)
  private
    FSize: integer;
  public
    constructor Create(ASize: Integer=0);
    property Size: integer read FSize;
  end;

implementation

{ TAttr }

constructor TAttrX.Create(ASize: Integer=0);
begin
  FSize := ASize;
end;

end.
