unit OPDCardPictureParameterUnit;

interface
type
  TOPDCardPictureParameter = class
  private
    FTile: string;
    FOPDCardPictureServer: string;
    procedure SetTitle(const Value: string);
    procedure SetOPDCardPictureServer(const Value: string);
  public
    property Title: string read FTile write SetTitle;
    property OPDCardPictureServer: string read FOPDCardPictureServer write SetOPDCardPictureServer;
  end;

implementation

{ TOPDCardPictureParameter }

procedure TOPDCardPictureParameter.SetOPDCardPictureServer(const Value: string);
begin
  FOPDCardPictureServer := Value;
end;

procedure TOPDCardPictureParameter.SetTitle(const Value: string);
begin
  FTile := Value;
end;

end.
