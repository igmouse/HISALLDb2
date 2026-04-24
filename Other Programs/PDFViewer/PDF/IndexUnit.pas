unit IndexUnit;

interface
uses Generics.Collections, VisitDateUnit, WPViewPDF3;
type
  TItemIndex = class
  private
    FItemIndex: integer;
    FVisitDates: TList<TVisitDate>;
    FPdfView: TWPViewPDF;
    procedure SetItemIndex(const Value: integer);
    procedure SetVisitDates(const Value: TList<TVisitDate>);
  published
    property ItemIndex: integer read FItemIndex write SetItemIndex;
    property VisitDates: TList<TVisitDate> read FVisitDates write SetVisitDates;
    constructor Create(PdfView: TWPViewPDF);
    Destructor Destroy; override;
  end;

implementation

{ TItemIndex }

constructor TItemIndex.Create(PdfView: TWPViewPDF);
begin
  FPdfView := PdfView;
  VisitDates := TList<TVisitDate>.Create;
end;

destructor TItemIndex.Destroy;
begin
  VisitDates.Free;
  inherited;
end;

procedure TItemIndex.SetItemIndex(const Value: integer);
begin
  FItemIndex := Value;
end;

procedure TItemIndex.SetVisitDates(const Value: TList<TVisitDate>);
begin
  FVisitDates := Value;
end;

end.
