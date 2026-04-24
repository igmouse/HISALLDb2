unit ItemIndexUnit;

interface

uses VisitDateUnit, Generics.Collections, Menus, msxml, superobject, SysUtils,
  Classes, WaittingProgressUnit, Forms, Variants;

type
  TDateData = record
    DateTime: String;
    StringDateTime: String;
  end;

  TDateDataList = array of TDateData;

  TViewItem = class
  private
    FAssignDates: TList<TVisitDate>;
    FAssignMenu: TPopupMenu;
    //FIndex: integer;
    FURI, FGHN, FCompanyCode: string;
    FItemIndex: integer;
    procedure SetAssignDates(const Value: TList<TVisitDate>);
    procedure SetAssignMenu(const Value: TPopupMenu);
    procedure CreatePopup;
    procedure GetAssignDates;
    procedure SetItemIndex(const Value: integer);
  public
    property ItemIndex: integer read FItemIndex write SetItemIndex;
    constructor Create(AIndex: integer; AURI, ACompanyCode, AGHN: string);
    destructor Destroy; override;
    property AssignDates: TList<TVisitDate>read FAssignDates write SetAssignDates;
    property AssignMenu: TPopupMenu read FAssignMenu write SetAssignMenu;
    class function JsonStringToDateTime(DateTimeString: string): TDateTime;
  end;

implementation

{ TViewItem }

constructor TViewItem.Create(AIndex: integer; AURI, ACompanyCode, AGHN: string);
begin
  ItemIndex := Aindex;
  FURI := AURI;
  FGHN := AGHN;
  FCompanyCode := ACompanyCode;
  AssignDates := TList<TVisitDate>.Create;
  AssignMenu := TPopupMenu.Create(nil);
end;

procedure TViewItem.GetAssignDates;
var
  req: IXMLHttpRequest;
  s: String;
  bp: array of Byte;
  us: TMemoryStream;
  mime: string;
  C: Char;
  B: TMenuItem;
  ii, jj: integer;
  lurl: string;
  procedure ParseJson;
  var
    i: integer;
    VisitDate: TVisitDate;
    DateDataList: TDateDataList;
    ctx: TSuperRttiContext;
    Obj: ISuperObject;
  begin
    ctx := TSuperRttiContext.Create;
    Obj := SO(req.responseText);
    try
      DateDataList := ctx.AsType<TDateDataList>(Obj);
      for i := 0 to Length(DateDataList) - 1 do
      begin
        VisitDate := TVisitDate.Create
          (JsonStringToDateTime(DateDataList[i].DateTime));
        AssignDates.Add(VisitDate);
      end;
    finally
      ctx.Free;
    end;

    if AssignDates.Count < 1 then
      exit;
    try
      B := TMenuItem.Create(AssignMenu);
      B.Caption := 'Visit Date';
      B.Tag := 1;
      AssignMenu.Items.Add(B);
      B := TMenuItem.Create(AssignMenu);
      B.Caption := '-';
      B.Tag := 1;
      AssignMenu.Items.Add(B);
      for VisitDate in AssignDates do
      begin
        B := TMenuItem.Create(AssignMenu);
        B.GroupIndex := 1;
        B.AutoCheck := true;
        B.Caption := FormatDateTime('dd/mm/yyyy', VisitDate.VisitDate);
        AssignMenu.Items.Add(B);
      end;
      AssignMenu.Items[2].Checked := true;
      AssignMenu.Items[2].Default := true;
    finally

    end;
  end;
begin
  if frmWaitingProgress <> nil then
  begin
    frmWaitingProgress.Show;
    Application.ProcessMessages;
  end;
  if AssignMenu = nil then
  begin
    AssignMenu := TPopupMenu.Create(nil);
    AssignMenu.AutoHotkeys := maManual;
  end;
  AssignMenu.Items.Clear;
  req := CoXMLHTTP.Create;
  lurl := FURI +
    '/DocumentService/api/Document/GetDocumentMediaByVisitDate?companyCode=' +
    FCompanyCode + '&hospitalNumber=' + FGHN + '&item=' + inttostr(ItemIndex);
  req.open('GET', lurl, false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  if ItemIndex <> 1 then
  begin
    if (req.responseText = '""') then
    begin
      AssignDates.Clear;
      exit;
    end;
    ParseJson;
  end;
end;

class function TViewItem.JsonStringToDateTime(DateTimeString: string): TDateTime;
var
  s: string;
  DD, MM, YYYY: string;
  h, m, st: string;
begin
  DD := Copy(DateTimeString, 9, 2);
  MM := Copy(DateTimeString, 6, 2);
  YYYY := Copy(DateTimeString, 1, 4);
  if trim(YYYY) <> '' then
    if (strtoint(YYYY) - 543) > 2000 then
    begin
      YYYY := inttostr(strtoint(YYYY) - 543);
    end;
  h := Copy(DateTimeString, 12, 2);
  m := Copy(DateTimeString, 15, 2);
  st := Copy(DateTimeString, 18, 2);
  s := DD + '/' + MM + '/' + YYYY + ' ' + h + ':' + m + ':' + st;
  result := StrToDateTime(s);
end;

procedure TViewItem.CreatePopup;
begin

end;

destructor TViewItem.Destroy;
begin
  AssignMenu.Items.Clear;
  AssignDates.Clear;
  AssignDates.Free;
  AssignMenu.Free;
  inherited;
end;

procedure TViewItem.SetAssignDates(const Value: TList<TVisitDate>);
begin
  FAssignDates := Value;
end;

procedure TViewItem.SetAssignMenu(const Value: TPopupMenu);
begin
  FAssignMenu := Value;
end;

procedure TViewItem.SetItemIndex(const Value: integer);
begin
  FItemIndex := Value;
end;

end.
