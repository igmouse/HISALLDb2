unit BarCodeUnit;

interface

type
  TScanBarcode = class(TObject)
  private
    FBarCodeType: string;
    FBarCode: string;
    procedure SetBarCode(const Value: string);
    procedure SetBarCodeType(const Value: string);
  public
    constructor Create(ABarCodeType, ABarCode : string);
    property BarCodeType: string read FBarCodeType write SetBarCodeType;
    property BarCode: string read FBarCode write SetBarCode;
  end;

implementation

{ TBarCode }

{constructor TBarCode.Create(ABarCodeType, ABarCode: string); override;
begin
  //inherited Create;
  BarCodeType := ABarCodeType;
  BarCode := ABarCode;
end;

procedure TBarCode.SetBarCode(const Value: string);
begin
  if FBarCode<>Value then
  begin
    FBarCode := Value;
  end;
end;

procedure TBarCode.SetBarCodeType(const Value: string);
begin
  if FBarCodeType<>Value then
  begin
    FBarCodeType := Value;
  end;
end;
}
{ TBarCode }

constructor TScanBarcode.Create(ABarCodeType, ABarCode: string);
begin
  //inherited;
  BarCodeType := ABarCodeType;
  BarCode := ABarCode;
end;

procedure TScanBarcode.SetBarCode(const Value: string);
begin
  if FBarCode<>Value then
  begin
    FBarCode := Value;
  end;
end;

procedure TScanBarcode.SetBarCodeType(const Value: string);
begin
  if FBarCodeType<>Value then
  begin
    FBarCodeType := Value;
  end;
end;

end.
