unit xPopupMenuUnit;

interface
uses Classes, Menus;
type
  TxPopupMenu = class(TPopupMenu)

  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
  end;

implementation

end.
