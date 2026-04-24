unit ItemIndexUnit;

interface

uses Generics.Collections, VisitDateUnit, WPViewPDF3, msxml, Classes, DBXJSON,
  Menus, SysUtils, Variants, IdCoderMIME, cxLabel, WaittingProgressUnit,
  Forms, ActnList, StdCtrls, superobject, cxButtons;

type
  TDateData = record
    DateTime: String;
    StringDateTime: String;
  end;

  TDateDataList = array of TDateData;

  TItemIndex = class
  private
    FItemIndex: integer;
    FVisitDates: TList<TVisitDate>;
    FPdfView: TWPViewPDF;
    FItemText: string;
    FSelectDates: TPopupMenu;
    FGHN: string;
    FSelectVisitDate: TDateTime;
    FLableStatus: TcxLabel;
    FCurrentPage: integer;
    FCompanyCode: string;
    FURL: string;
    FActionPrevious: TAction;
    FActionFirst: TAction;
    FActionNext: TAction;
    FActionLast: TAction;
    FVisitDate: TVisitDate;
    FNextButton: TcxButton;
    FLastButton: TcxButton;
    FMenuSelectDates: TPopupMenu;
    FPreviousButton: TcxButton;
    FFirstButton: TcxButton;
    procedure SetItemIndex(const Value: integer);
    procedure SetVisitDates(const Value: TList<TVisitDate>);
    procedure SetItemText(const Value: string);
    procedure SetSelectDates(const Value: TPopupMenu);
    procedure MenuClearCheck;
    procedure SetGHN(const Value: string);
    procedure SetSelectVisitDate(const Value: TDateTime);
    procedure SetLableStatus(const Value: TcxLabel);
    procedure SetCurrentPage(const Value: integer);
    procedure SetCompanyCode(const Value: string);
    procedure SetURL(const Value: string);
    procedure SetActionFirst(const Value: TAction);
    procedure SetActionLast(const Value: TAction);
    procedure SetActionNext(const Value: TAction);
    procedure SetActionPrevious(const Value: TAction);
    procedure SetVisitDate(const Value: TVisitDate);
    procedure SetFirstButton(const Value: TcxButton);
    procedure SetLastButton(const Value: TcxButton);
    procedure SetMenuSelectDates(const Value: TPopupMenu);
    procedure SetNextButton(const Value: TcxButton);
    procedure SetPreviousButton(const Value: TcxButton);
    procedure SetPdfView(const Value: TWPViewPDF);
    function FindVisitDate(VisitDate: TDateTime): integer;
  published
    //{$M+}
    FIdDecoderMIME: TIdDecoderMIME;
    property ItemIndex: integer read FItemIndex write SetItemIndex;
    property SelectVisitDate: TDateTime read FSelectVisitDate write
      SetSelectVisitDate;
    property ItemText: string read FItemText write SetItemText;
    property SelectDates: TPopupMenu read FSelectDates write SetSelectDates;
    property VisitDates: TList<TVisitDate>read FVisitDates write SetVisitDates;
    property VisitDate: TVisitDate read FVisitDate write SetVisitDate;
    property LableStatus: TcxLabel read FLableStatus write SetLableStatus;
    function GetCurrentPage: integer;
    procedure SelectDateClick(Sender: TObject);
    function LoadAll(AVisitDate: TDateTime): integer;
    function LoadOPD: integer;
    procedure FirstLoadSelect(AGHN: string);
    procedure GetPdfView(PdfView: TWPViewPDF);
    procedure GetOnlyVisitDates(VisitDate: TDateTime; DateEnable: boolean);
    procedure GetOnlyVisitDate(AType: integer);
    procedure Selectd(VisitDate: TDateTime);
    procedure First;
    procedure Previous;
    procedure Next;
    procedure Last;
    property ActionFirst: TAction read FActionFirst write SetActionFirst;
    property ActionPrevious: TAction read FActionPrevious write SetActionPrevious;
    property ActionNext: TAction read FActionNext write SetActionNext;
    property ActionLast: TAction read FActionLast write SetActionLast;
    property CurrentPage: integer read FCurrentPage write SetCurrentPage;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property URL: string read FURL write SetURL;
    property FirstButton: TcxButton read FFirstButton write SetFirstButton;
    property PreviousButton: TcxButton read FPreviousButton write SetPreviousButton;
    property NextButton: TcxButton read FNextButton write SetNextButton;
    property LastButton: TcxButton read FLastButton write SetLastButton;
    property MenuSelectDates: TPopupMenu read FMenuSelectDates write SetMenuSelectDates;
    property PdfView: TWPViewPDF read FPdfView write SetPdfView;
    property GHN: string read FGHN write SetGHN;
    function GetPageCount: integer;
    function LoadItemCountAll(AVisitDate: TDateTime): integer;
    class function JsonStringToDateTime(DateTimeString: string): TDateTime;
  public
    constructor Create; override;//(PdfView: TWPViewPDF);
    Destructor Destroy; override;
  end;

implementation

{ TItemIndex }

function TItemIndex.LoadItemCountAll(AVisitDate: TDateTime): integer;
var
  req: IXMLHttpRequest;
  s: String;
  bp: array of Byte;
  us: TMemoryStream;
  mime: string;
  p: TJSONPair;
  C: Char;
  RootValue: TJSONValue;
begin
  req := CoXMLHTTP.Create;
  req.open('GET', URL
      +'/DocumentService/api/Document/GetPDFAllByVisitDateRecord?companyCode='+CompanyCode
      + '&hospitalNumber=' + GHN +'&item='+inttostr(ItemIndex)+ '&visitDateTime=' + FormatDateTime
      ('yyyy-mm-dd', AVisitDate), false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  if (req.responseText = '""') then
  begin
    result := 0;
    exit;
  end;
  result := strtoint(StringReplace(req.responseText, '"', '', [rfReplaceAll]));
end;

constructor TItemIndex.Create;//(PdfView: TWPViewPDF);
begin
  //FPdfView := PdfView;
  VisitDates := TList<TVisitDate>.Create;
  FIdDecoderMIME := TIdDecoderMIME.Create;
end;

destructor TItemIndex.Destroy;
begin
  VisitDates.Free;
  FIdDecoderMIME.Free;
  if SelectDates <> nil then
  begin
    SelectDates.Free;
  end;
  inherited;
end;

function TItemIndex.FindVisitDate(VisitDate: TDateTime): integer;
var
  V: TVisitDate;
  i: integer;
begin
  for V in VisitDates do
  begin
    if VisitDate = V.VisitDate then
    begin
      result := VisitDates.IndexOf(V);
      exit;
    end;
  end;
  result := -1;
end;

procedure TItemIndex.MenuClearCheck;
var
  m: TMenuItem;
begin
  for m in SelectDates.Items do
  begin
    if m.Tag <> 1 then
    begin
      m.Checked := false;
    end;
  end;
end;

procedure TItemIndex.Next;
var
  i: integer;
begin
  i := FindVisitDate(SelectVisitDate);
  i := i + 1;
  if i > VisitDates.Count then
    exit;
  // LoadAll(VisitDates.Items[i].VisitDate);
  // SelectVisitDate := VisitDates.Items[i].VisitDate;
  Selectd(VisitDates.Items[i].VisitDate);
end;

procedure TItemIndex.Previous;
var
  i: integer;
begin
  i := FindVisitDate(SelectVisitDate);
  i := i - 1;
  if i < 0 then
    exit;
  // LoadAll(VisitDates.Items[i].VisitDate);
  // SelectVisitDate := VisitDates.Items[i].VisitDate;
  Selectd(VisitDates.Items[i].VisitDate);
end;

procedure TItemIndex.Selectd(VisitDate: TDateTime);
var
  item: TMenuItem;
begin
  {if frmWaitingProgress<>nil then
  begin
    frmWaitingProgress.Show;
    Application.ProcessMessages;
  end; }
  try
    for item in SelectDates.Items do
    begin
      if item.Caption = FormatDateTime('dd/mm/yyyy', VisitDate) then
      begin
        SelectDateClick(item);
        exit;
      end;
    end;
  finally
    {if frmWaitingProgress<>nil then
    begin
      frmWaitingProgress.Hide;
      Application.ProcessMessages;
    end;}
  end;
end;

procedure TItemIndex.SelectDateClick(Sender: TObject);
var
  D: TDateTime;
begin
  if frmWaitingProgress<>nil then
  begin
    frmWaitingProgress.Show;
    Application.ProcessMessages;
  end;
  try
    MenuClearCheck;
    TMenuItem(Sender).Checked := true;
    TMenuItem(Sender).Default := true;
    D := StrToDateTime(TMenuItem(Sender).Caption);
    LoadAll(D);
    SelectVisitDate := D;
    LableStatus.Caption := TMenuItem(Sender).Caption;
    if VisitDates.First.VisitDate = SelectVisitDate then
    begin
      ActionFirst.Enabled := false;
      ActionPrevious.Enabled := false;
      ActionNext.Enabled := VisitDates.Count <> 1;
      ActionLast.Enabled := VisitDates.Count <> 1;
      exit;
    end;
    if VisitDates.Last.VisitDate =
      SelectVisitDate then
    begin
      ActionNext.Enabled := false;
      ActionLast.Enabled := false;
      ActionFirst.Enabled := VisitDates.Count <> 1;
      ActionPrevious.Enabled := VisitDates.Count <> 1;
      exit;
    end;
    ActionNext.Enabled := True;
    ActionLast.Enabled := True;
    ActionFirst.Enabled := True;
    ActionPrevious.Enabled := True;
  finally
    if frmWaitingProgress<>nil then
    begin
      frmWaitingProgress.Hide;
      Application.ProcessMessages;
    end;
  end;
  { FVisitDateNumber := LoadAll(D);
    lStatus.Caption := FormatDateTime('dd/mm/yyyy', D);
    if VisitDates.Count = FVisitDateNumber+1 then
    begin
    bFirst.Enabled := true;
    bPrev.Enabled := true;
    bNext.Enabled := false;
    bLast.Enabled := false;
    exit;
    end;
    if FVisitDateNumber=0 then
    begin
    bFirst.Enabled := false;
    bPrev.Enabled := false;
    bNext.Enabled := true;
    bLast.Enabled := true;
    exit;
    end;
    bFirst.Enabled := true;
    bPrev.Enabled := true;
    bNext.Enabled := true;
    bLast.Enabled := true; }
end;

function TItemIndex.GetCurrentPage: integer;
begin
  FPdfView.Page;
end;

procedure TItemIndex.GetOnlyVisitDate(AType: integer);
begin
end;

procedure TItemIndex.GetOnlyVisitDates(VisitDate: TDateTime; DateEnable: boolean);
var
  req: IXMLHttpRequest;
  s: String;
  bp: array of Byte;
  us: TMemoryStream;
  mime: string;
  p: TJSONPair;
  C: Char;
  RootValue: TJSONValue;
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
      for I := 0 to Length(DateDataList) - 1 do
      begin
        VisitDate := TVisitDate.Create(JsonStringToDateTime(DateDataList[i].DateTime));
        VisitDates.Add(VisitDate);
      end;
    finally
      ctx.Free;
    end;

    if VisitDates.Count < 1 then
      exit;
    try
      B := TMenuItem.Create(SelectDates);
      B.Caption := 'Visit Date';
      B.Tag := 1;
      SelectDates.Items.Add(B);
      B := TMenuItem.Create(SelectDates);
      B.Caption := '-';
      B.Tag := 1;
      SelectDates.Items.Add(B);
      for VisitDate in VisitDates do
      begin
        B := TMenuItem.Create(SelectDates);
        B.GroupIndex := 1;
        B.AutoCheck := true;
        B.Caption := FormatDateTime('dd/mm/yyyy', VisitDate.VisitDate);//+inttostr(strtoint(FormatDateTime('yyyy', VisitDate.VisitDate))+543);
        B.OnClick := SelectDateClick;
        SelectDates.Items.Add(B);
      end;
      SelectDates.Items[2].Checked := true;
      SelectDates.Items[2].Default := true;
    finally

    end;
  end;

begin
  if frmWaitingProgress<>nil then
  begin
    frmWaitingProgress.Show;
    Application.ProcessMessages;
  end;
  if SelectDates = nil then
  begin
    SelectDates := TPopupMenu.Create(nil);
    SelectDates.AutoHotkeys := maManual;
  end;
  SelectDates.Items.Clear;
  req := CoXMLHTTP.Create;
  lurl := URL+ '/DocumentService/api/Document/GetDocumentMediaByVisitDate?companyCode='+CompanyCode
       +'&hospitalNumber=' + GHN+'&item='+inttostr(ItemIndex);
  req.open('GET', lurl, false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  if ItemIndex<>1 then
  begin
    if (req.responseText = '""') then
    begin
      VisitDates.Clear;
      FPdfView.Clear;
      LableStatus.Caption := '--/--/----';
      exit;
    end;
    ParseJson;
    if DateEnable then
    begin
      LoadAll(VisitDate);
      SelectVisitDate := VisitDate;
    end
    else
    begin
      if VisitDates.Count>0 then
      begin
        LoadAll(VisitDates.First.VisitDate);
        SelectVisitDate := VisitDates.First.VisitDate;
      end;
    end;
    if frmWaitingProgress<>nil then
    begin
      frmWaitingProgress.Hide;
      Application.ProcessMessages;
    end;
  end
  else
  begin
    LoadOPD;
  end;
end;

function TItemIndex.GetPageCount: integer;
begin
  result := FPdfView.PageCount;
end;

procedure TItemIndex.GetPdfView(PdfView: TWPViewPDF);
begin
  FPdfView := PdfView;
end;

class function TItemIndex.JsonStringToDateTime(DateTimeString: string)
  : TDateTime;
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

procedure TItemIndex.Last;
begin
  // LoadAll(VisitDates.Last.VisitDate);
  // SelectVisitDate := VisitDates.Last.VisitDate;
  Selectd(VisitDates.Last.VisitDate);
end;

function TItemIndex.LoadAll(AVisitDate: TDateTime): integer;
var
  req: IXMLHttpRequest;
  s: String;
  bp: array of Byte;
  us: TMemoryStream;
  mime: string;
  p: TJSONPair;
  RootValue: TJSONValue;
  ii, jj, i: integer;
  B: boolean;
  procedure LoadPDF;
  var
    C: Char;
  begin
    req := CoXMLHTTP.Create;
    req.open('GET', URL
        +'/DocumentService/api/Document/GetPDFPageByVisitDateRecord?companyCode='+CompanyCode
        + '&hospitalNumber=' + GHN +'&item='+inttostr(ItemIndex)+ '&visitDateTime=' + FormatDateTime
        ('yyyy-mm-dd', AVisitDate)+'&pages='+inttostr(VisitDates.Items[i].LastPage)+'&counts=5', false, EmptyParam, EmptyParam);
    req.send(EmptyParam);
    if (req.responseText = '""') then
    begin
      VisitDates.Clear;
      FPdfView.Clear;
      LableStatus.Caption := '--/--/----';
      exit;
    end;
    us := TMemoryStream.Create;
    RootValue := TJSONObject.ParseJSONValue
      (BytesOf('{"PDF":' + req.responseText + '}'), 0);
    p := TJSONObject(RootValue).Get(0);
    s := FIdDecoderMIME.DecodeString(p.JsonValue.Value);
    ii := Length(s);
    jj := ii;
    SetLength(bp, ii);
    ii := 0;
    for C in s do
    begin
      bp[ii] := Byte(C);
      ii := ii + 1;
    end;
    us.Clear;
    us.Position := 0;
    us.Write(bp[0], jj);
    us.Position := 0;
    FPdfView.Clear;
    FPdfView.LoadFromStream(us);
  end;
begin
  i := FindVisitDate(AVisitDate);
  if i=-1 then
  begin
    VisitDates.Clear;
    FPdfView.Clear;
    LableStatus.Caption := '--/--/----';
    result := -1;
    exit;
  end;
  SelectVisitDate := AVisitDate;
  VisitDate := VisitDates.Items[i];
  if VisitDates.Items[i].MsPdf = nil then
  begin
    VisitDates.Items[i].CreateMsPdf;
    VisitDates.Items[i].MaxPage := LoadItemCountAll(AVisitDate);
    VisitDates.Items[i].LastPage := 1;
    LoadPDF;
    if FPdfView.PageCount<>0 then
    begin
      VisitDates.Items[i].LastPage := 2;
      us.Position := 0;
      VisitDates.Items[i].MsPdf := us;
    end;
  end
  else
  begin
    FPdfView.Clear;
    VisitDates.Items[i].MsPdf.Position := 0;
    FPdfView.LoadFromStream(VisitDates.Items[i].MsPdf);
  end;
  result := i;
end;

function TItemIndex.LoadOPD: integer;
var
  req: IXMLHttpRequest;
  s: String;
  bp: array of Byte;
  us: TMemoryStream;
  mime: string;
  p: TJSONPair;
  RootValue: TJSONValue;
  ii, jj, i: integer;
  B: boolean;
  //VisitDate: TVisitDate;
  D: TDateTime;
  procedure LoadPDF;
  var
    C: Char;
  begin
    req := CoXMLHTTP.Create;
    req.open('GET', URL
        +'/DocumentService/api/Document/GetPDFByVisitDateRecordPage?companyCode='+CompanyCode
        + '&hospitalNumber=' + GHN +'&item='+inttostr(ItemIndex)+ '&visitDateTime=' + FormatDateTime
        ('yyyy-mm-dd', now), false, EmptyParam, EmptyParam);
    req.send(EmptyParam);
    if (req.responseText = '""') then
    begin
      VisitDates.Clear;
      FPdfView.Clear;
      LableStatus.Caption := '--/--/----';
      exit;
    end;
    us := TMemoryStream.Create;
    RootValue := TJSONObject.ParseJSONValue
      (BytesOf('{"PDF":' + req.responseText + '}'), 0);
    p := TJSONObject(RootValue).Get(0);
    s := FIdDecoderMIME.DecodeString(p.JsonValue.Value);
    ii := Length(s);
    jj := ii;
    SetLength(bp, ii);
    ii := 0;
    for C in s do
    begin
      bp[ii] := Byte(C);
      ii := ii + 1;
    end;
    us.Clear;
    us.Position := 0;
    us.Write(bp[0], jj);
    us.Position := 0;
    FPdfView.Clear;
    FPdfView.LoadFromStream(us);
  end;

begin
  VisitDates.Clear;
  FPdfView.Clear;
  LableStatus.Caption := '--/--/----';
  D := StrToDate('31/12/1890');
  if VisitDates.Count=0 then
  begin
    VisitDate := TVisitDate.Create(D);
    VisitDates.Add(VisitDate);
  end;
  if VisitDates.Items[0].MsPdf = nil then
  begin
    VisitDates.Items[0].CreateMsPdf;
    VisitDates.Items[0].MaxPage := LoadItemCountAll(D);
    VisitDates.Items[0].LastPage := 1;
    LoadPDF;
    if FPdfView.PageCount>0 then
    begin
      VisitDates.Items[i].LastPage := 2;
      us.Position := 0;
      VisitDates.Items[0].MsPdf := us;
      SelectVisitDate := D;
    end;
  end
  else
  begin
    FPdfView.Clear;
    VisitDates.Items[0].MsPdf.Position := 0;
    FPdfView.LoadFromStream(VisitDates.Items[0].MsPdf);
  end;
  result := i;
end;

procedure TItemIndex.First;
begin
  // LoadAll(VisitDates.First.VisitDate);

  // SelectVisitDate := VisitDates.First.VisitDate;
  Selectd(VisitDates.First.VisitDate);
end;

procedure TItemIndex.FirstLoadSelect(AGHN: string);
begin
  if AGHN <> GHN then
  begin
    VisitDates.Clear;
    GHN := AGHN;
    GetOnlyVisitDates(now, false);
  end
  else
  begin
    LoadAll(SelectVisitDate);
  end;
end;

procedure TItemIndex.SetActionFirst(const Value: TAction);
begin
  FActionFirst := Value;
end;

procedure TItemIndex.SetActionLast(const Value: TAction);
begin
  FActionLast := Value;
end;

procedure TItemIndex.SetActionNext(const Value: TAction);
begin
  FActionNext := Value;
end;

procedure TItemIndex.SetActionPrevious(const Value: TAction);
begin
  FActionPrevious := Value;
end;

procedure TItemIndex.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TItemIndex.SetCurrentPage(const Value: integer);
begin
  FCurrentPage := Value;
  FPdfView.Page := Value;
end;

procedure TItemIndex.SetFirstButton(const Value: TcxButton);
begin
  FFirstButton := Value;
end;

procedure TItemIndex.SetGHN(const Value: string);
begin
  FGHN := Value;
end;

procedure TItemIndex.SetItemIndex(const Value: integer);
begin
  FItemIndex := Value;
end;

procedure TItemIndex.SetItemText(const Value: string);
begin
  FItemText := Value;
end;

procedure TItemIndex.SetLableStatus(const Value: TcxLabel);
begin
  FLableStatus := Value;
end;

procedure TItemIndex.SetLastButton(const Value: TcxButton);
begin
  FLastButton := Value;
end;

procedure TItemIndex.SetMenuSelectDates(const Value: TPopupMenu);
begin
  FMenuSelectDates := Value;
end;

procedure TItemIndex.SetNextButton(const Value: TcxButton);
begin
  FNextButton := Value;
end;

procedure TItemIndex.SetPdfView(const Value: TWPViewPDF);
begin
  FPdfView := Value;
end;

procedure TItemIndex.SetPreviousButton(const Value: TcxButton);
begin
  FPreviousButton := Value;
end;

procedure TItemIndex.SetSelectDates(const Value: TPopupMenu);
begin
  FSelectDates := Value;
end;

procedure TItemIndex.SetSelectVisitDate(const Value: TDateTime);
begin
  FSelectVisitDate := Value;
end;

procedure TItemIndex.SetURL(const Value: string);
begin
  FURL := Value;
end;

procedure TItemIndex.SetVisitDate(const Value: TVisitDate);
begin
  FVisitDate := Value;
end;

procedure TItemIndex.SetVisitDates(const Value: TList<TVisitDate>);
begin
  FVisitDates := Value;
end;

end.

