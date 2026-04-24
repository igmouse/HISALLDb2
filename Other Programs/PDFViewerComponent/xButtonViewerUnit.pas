unit xButtonViewerUnit;

interface

uses Classes, cxButtons, Generics.Collections, cxScrollBox,
  UtilsUnit, msxml, IdCoderMIME, ModelUnit, superobject, TypeIdUnit, Variants,
  xPDFViewerUnit;

type
  TxButtonViewer = class(TcxScrollBox)
  private
    FButtons: TList<TcxButton>;
    FURI: string;
    FCompanyCode: string;
    FPDFViewer: TxPDFViewer;
    FIsVisibleButton: boolean;
    FButtonHeigth: integer;
    FButtonIndentTop: integer;
    FButtonWidth: integer;
    FButtonBetween: integer;
    FButtonIndentLeft: integer;
    FTypeId: integer;
    procedure SetButtons(const Value: TList<TcxButton>);
    procedure GetTypeId;
    // procedure SetURI(const Value: string);
    // procedure SetCompanyCode(const Value: string);
    procedure TypeIdClick(Sender: TObject);
    procedure SetDFViewer(const Value: TxPDFViewer);
    procedure SetIsVisibleButton(const Value: boolean);
    procedure SetButtonBetween(const Value: integer);
    procedure SetButtonHeigth(const Value: integer);
    procedure SetButtonIndentTop(const Value: integer);
    procedure SetButtonWidth(const Value: integer);
    procedure SetButtonIndentLeft(const Value: integer);
    procedure SetTypeId(const Value: integer);
  published
    // property URI: string read FURI write SetURI;
    // property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property Buttons: TList<TcxButton>read FButtons write SetButtons;
    property PDFViewer: TxPDFViewer read FPDFViewer write SetDFViewer;
    property IsVisibleButton: boolean read FIsVisibleButton write
      SetIsVisibleButton;
    property ButtonWidth: integer read FButtonWidth write SetButtonWidth;
    property ButtonHeigth: integer read FButtonHeigth write SetButtonHeigth;
    property ButtonBetween: integer read FButtonBetween write SetButtonBetween;
    property ButtonIndentTop: integer read FButtonIndentTop write SetButtonIndentTop;
    property ButtonIndentLeft: integer read FButtonIndentLeft write SetButtonIndentLeft;
    property TypeId: integer read FTypeId write SetTypeId;
  public
    constructor Create(AOwner: TComponent); override;
    Destructor Destroy; override;
    procedure SetButton;

  end;

  // procedure Register;

implementation

{ procedure Register;
  begin
  RegisterComponents('HISKHS', [TxButtonViewer]);
  end; }

{ TxButtonViewer }

constructor TxButtonViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Buttons := TList<TcxButton>.Create;
  IsVisibleButton := true;
  ButtonIndentLeft := 5;
  ButtonWidth := 80;
  ButtonHeigth := 25;
  ButtonBetween := 3;
  ButtonIndentTop := 3;
end;

procedure TxButtonViewer.GetTypeId;
var
  req: IXMLHttpRequest;
  s: String;
  TypeIds: TList<TTypeId>;
  TypeId1: TTypeId;
  AutoBotton: TcxButton;
  tag1, Top1: integer;
  procedure ParseJson;
  var
    ctx: TSuperRttiContext;
    Obj: ISuperObject;
    i: integer;
    TypeId: TTypeId;
    WTypeIdList: TWTypeIdList;
  begin
    ctx := TSuperRttiContext.Create;
    Obj := SO(req.responseText);
    WTypeIdList := ctx.AsType<TWTypeIdList>(Obj);
    for i := 0 to Length(WTypeIdList) - 1 do
    begin
      TypeId := TTypeId.Create;
      TypeId.ButtonCaption := WTypeIdList[i].Description1;
      TypeId.ButtonHint := WTypeIdList[i].Description;
      TypeId.ButtonId := WTypeIdList[i].OrderNumber;
      TypeIds.Add(TypeId);
    end;
  end;

begin
  req := CoXMLHTTP.Create;
  req.open('GET',
    FPDFViewer.Profile.URI + 'GetTypeId?companyCode=' +
      FPDFViewer.Profile.CompanyCode, false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  TypeIds := TList<TTypeId>.Create;
  // bit := TBitmap.Create;
  try
    ParseJson;
    AutoBotton := TcxButton.Create(Self);
    AutoBotton.Parent := Self;
    AutoBotton.SpeedButtonOptions.GroupIndex := 1;
    AutoBotton.Left := ButtonIndentLeft;
    AutoBotton.Width := ButtonWidth;
    AutoBotton.Height := ButtonHeigth;
    AutoBotton.Tag := 0;
    AutoBotton.Top := ButtonIndentTop;
    Top1 := Top1 + ButtonHeigth + ButtonBetween + ButtonIndentTop;
    // tag1 := 0;
    AutoBotton.ShowHint := true;
    // AutoBotton.Glyph := bit;
    AutoBotton.Caption := 'ALL';
    AutoBotton.Hint := 'OPD and All';
    AutoBotton.OnClick := TypeIdClick;

    for TypeId1 in TypeIds do
    begin
      AutoBotton := TcxButton.Create(Self);
      AutoBotton.Parent := Self;
      AutoBotton.SpeedButtonOptions.GroupIndex := 1;
      AutoBotton.Left := ButtonIndentLeft;
      AutoBotton.Width := ButtonWidth;
      AutoBotton.Height := ButtonHeigth;
      AutoBotton.Tag := TypeId1.ButtonId;
      AutoBotton.Top := Top1;
      Top1 := Top1 + ButtonHeigth + ButtonBetween;
      // tag1 := tag1+1;
      AutoBotton.ShowHint := true;
      // AutoBotton.Glyph := bit;
      AutoBotton.Caption := TypeId1.ButtonCaption;
      AutoBotton.Hint := TypeId1.ButtonHint;
      AutoBotton.OnClick := TypeIdClick;
    end;
  finally
    // bit.Free;
    TypeIds.Free;
  end;
end;

destructor TxButtonViewer.Destroy;
begin
  Buttons.Clear;
  Buttons.Free;
  inherited;
end;

procedure TxButtonViewer.SetButton;
begin
  if not assigned(FPDFViewer) then
    exit;
  GetTypeId;
end;

procedure TxButtonViewer.SetButtonBetween(const Value: integer);
begin
  FButtonBetween := Value;
end;

procedure TxButtonViewer.SetButtonHeigth(const Value: integer);
begin
  FButtonHeigth := Value;
end;

procedure TxButtonViewer.SetButtonIndentLeft(const Value: integer);
begin
  FButtonIndentLeft := Value;
end;

procedure TxButtonViewer.SetButtonIndentTop(const Value: integer);
begin
  FButtonIndentTop := Value;
end;

procedure TxButtonViewer.SetButtons(const Value: TList<TcxButton>);
begin
  FButtons := Value;
end;

procedure TxButtonViewer.SetButtonWidth(const Value: integer);
begin
  FButtonWidth := Value;
end;

{ procedure TxButtonViewer.SetCompanyCode(const Value: string);
  begin
  FCompanyCode := Value;
  end;
}
procedure TxButtonViewer.SetDFViewer(const Value: TxPDFViewer);
begin
  FPDFViewer := Value;
end;

procedure TxButtonViewer.SetIsVisibleButton(const Value: boolean);
begin
  FIsVisibleButton := Value;
end;

procedure TxButtonViewer.SetTypeId(const Value: integer);
begin
  if PDFViewer=nil then
    exit;
  
  FTypeId := Value;
  FPDFViewer.SelectViewItem(FTypeId);
end;

{
  procedure TxButtonViewer.SetURI(const Value: string);
  begin
  FURI := Value;
  end;
}
procedure TxButtonViewer.TypeIdClick(Sender: TObject);
begin
  if IsVisibleButton then
    FPDFViewer.SelectViewItem(TcxButton(Sender).Tag);
end;

end.
