unit ViewItemUnit;

interface

uses VisitDateUnit, Generics.Collections, Menus, SysUtils,
  Classes, WaittingProgressUnit, Forms, UtilsUnit, ModelUnit;

type
  TViewItem = class
  private
    FVisitDates: TList<TVisitDate>;
    FVisitMenu: TPopupMenu;
    // FIndex: integer;
    FURI, FGHN, FCompanyCode: string;
    FItemIndex: integer;
    FSelectedVisitDate: TVisitDate;
    FPageCount: integer;
    FOnPDFPoint: TPDFNotifyEvent;
    FSelectedDate: TDateTime;
    FSelectedPage: integer;
    procedure GetVisitDates;
    procedure SetVisitDate(const Value: TList<TVisitDate>);
    procedure SetVisitMenu(const Value: TPopupMenu);
    procedure SetItemIndex(const Value: integer);
    procedure CreatePopup;
    procedure SelectDateClick(Sender: TObject);
    function SelectPopupDate(Date: TDateTime): TVisitDate;
    procedure MenuClearCheck;
    procedure SetSelectedVisitDate(const Value: TVisitDate);
    function FindVisitDate(VisitDate: TDateTime): integer;
    procedure SetURI(const Value: string);
    procedure SetCompanyCode(const Value: string);
    procedure SetGHN(const Value: string);
    procedure SetPageCount(const Value: integer);
    procedure Clear;
    procedure SetSelectedDate(const Value: TDateTime);
    procedure SetSelectedPage(const Value: integer);
  protected
    function CheckStatusButton: TStatusButton;
  public
    procedure SelectDateSec(Date: TDateTime);
    function SelectDate(Date: TDateTime): TVisitDate;
    procedure FirstSelect;
    procedure First;
    procedure Prev;
    procedure Next;
    procedure Last;
    property ItemIndex: integer read FItemIndex write SetItemIndex;
    property URI: string read FURI write SetURI;
    property GHN: string read FGHN write SetGHN;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property PageCount: integer read FPageCount write SetPageCount;
    constructor Create(AViewIndex: integer; AURI, ACompanyCode, AGHN: string;
      APageCount: integer);
    destructor Destroy; override;
    property VisitDates: TList<TVisitDate>read FVisitDates write SetVisitDate;
    property SelectedVisitDate: TVisitDate read FSelectedVisitDate write
      SetSelectedVisitDate;
    property SelectedDate: TDateTime read FSelectedDate write SetSelectedDate;
    property SelectedPage: integer read FSelectedPage write SetSelectedPage;
    property VisitMenu: TPopupMenu read FVisitMenu write SetVisitMenu;
    property OnPDFPoint: TPDFNotifyEvent read FOnPDFPoint write FOnPDFPoint;
  end;

implementation

{ TViewItem }

procedure TViewItem.Clear;
begin
  SelectedVisitDate := nil;
  VisitDates.Clear;
end;

constructor TViewItem.Create(AViewIndex: integer;
  AURI, ACompanyCode, AGHN: string; APageCount: integer);
begin
  ItemIndex := AViewIndex;
  URI := AURI;
  GHN := AGHN;
  CompanyCode := ACompanyCode;
  PageCount := APageCount;
  VisitDates := TList<TVisitDate>.Create;
  GetVisitDates;
end;

procedure TViewItem.First;
var
  SelectMenuItem: TMenuItem;
  StatusButton: TStatusButton;
begin
  if VisitDates = nil then
    exit;
  if VisitDates.Count = -1 then
    exit;
  SelectMenuItem := VisitMenu.Items[2];
  SelectDate(VisitDates[0].VisitDate);
  MenuClearCheck;
  SelectMenuItem.Checked := True;
  SelectMenuItem.Default := True;
  if Assigned(FOnPDFPoint) then
  begin
    FOnPDFPoint(SelectedVisitDate.MsPdf, SelectedVisitDate.VisitDate, false,
      false, True, True, SelectedVisitDate.MaxCount);
  end;
end;

procedure TViewItem.Next;
var
  i: integer;
  d: TDateTime;
  StatusButton: TStatusButton;
  SelectMenuItem: TMenuItem;
  function Find: integer;
  var
    i: integer;
  begin
    result := 0;
    for i := 0 to VisitMenu.Items.Count - 1 do
    begin
      if FormatDateTime('dd/mm/yyyy', SelectedVisitDate.VisitDate)
        = VisitMenu.Items[i].Caption then
      begin
        result := i;
        exit;
      end;
    end;
  end;
begin
  if VisitDates.Count = -1 then
    exit;
  i := Find;
  SelectMenuItem := VisitMenu.Items[i + 1];
  d := StrToDate(SelectMenuItem.Caption);
  SelectDate(d);
  MenuClearCheck;
  SelectMenuItem.Checked := True;
  SelectMenuItem.Default := True;
  if Assigned(FOnPDFPoint) then
  begin
    StatusButton := CheckStatusButton;
    FOnPDFPoint(SelectedVisitDate.MsPdf, SelectedVisitDate.VisitDate,
      StatusButton.First, StatusButton.Prov, StatusButton.Next,
      StatusButton.Last, SelectedVisitDate.MaxCount);
  end;
end;

procedure TViewItem.Prev;
var
  i: integer;
  d: TDateTime;
  StatusButton: TStatusButton;
  SelectMenuItem: TMenuItem;
  function Find: integer;
  var
    i: integer;
  begin
    result := 0;
    for i := 0 to VisitMenu.Items.Count - 1 do
    begin
      if FormatDateTime('dd/mm/yyyy', SelectedVisitDate.VisitDate)
        = VisitMenu.Items[i].Caption then
      begin
        result := i;
        exit;
      end;
    end;
  end;
begin
  if VisitDates.Count = -1 then
    exit;
  i := Find;
  SelectMenuItem := VisitMenu.Items[i - 1];
  d := StrToDate(SelectMenuItem.Caption);
  SelectedVisitDate.VisitDate := d;
  SelectDate(d);
  MenuClearCheck;
  SelectMenuItem.Checked := True;
  SelectMenuItem.Default := True;
  if i=3 then
  begin
    FOnPDFPoint(SelectedVisitDate.MsPdf, SelectedVisitDate.VisitDate,
      false, false, true, true, SelectedVisitDate.MaxCount);
    exit;
  end;
  if Assigned(FOnPDFPoint) then
  begin
    StatusButton := CheckStatusButton;
    FOnPDFPoint(SelectedVisitDate.MsPdf, SelectedVisitDate.VisitDate,
      StatusButton.First, StatusButton.Prov, StatusButton.Next,
      StatusButton.Last, SelectedVisitDate.MaxCount);
  end;
end;

procedure TViewItem.Last;
var
  SelectMenuItem: TMenuItem;
  d: TDateTime;
begin
  if VisitDates.Count = -1 then
    exit;
  SelectMenuItem := VisitMenu.Items[VisitMenu.Items.Count - 1];
  d := StrToDateTime(SelectMenuItem.Caption);
  SelectDate(d);
  MenuClearCheck;
  SelectMenuItem.Checked := True;
  SelectMenuItem.Default := True;
  if Assigned(FOnPDFPoint) then
  begin
    FOnPDFPoint(SelectedVisitDate.MsPdf, SelectedVisitDate.VisitDate, True,
      True, false, false, SelectedVisitDate.MaxCount);
  end;
end;

procedure TViewItem.FirstSelect;
var
  StatusButton: TStatusButton;
begin
  if VisitDates.Count > 0 then
  begin
    if frmWaitingProgress <> nil then
    begin
      frmWaitingProgress.Show;
      Application.ProcessMessages;
    end;
    try
      SelectDate(VisitDates[0].VisitDate);
      if Assigned(FOnPDFPoint) then
      begin
        StatusButton := CheckStatusButton;
        FOnPDFPoint(SelectedVisitDate.MsPdf, SelectedVisitDate.VisitDate, StatusButton.First,
          StatusButton.Prov, StatusButton.Next, StatusButton.Last, SelectedVisitDate.MaxCount);
      end;
    finally
      if frmWaitingProgress <> nil then
      begin
        frmWaitingProgress.Hide;
        Application.ProcessMessages;
      end;
    end;
  end;
end;

procedure TViewItem.GetVisitDates;
var
  B: TMenuItem;
  WTypeId: TWTypeId;
  VisitDateData: TVisitDateData;
  // VisitDate: TVisitDate;
  VisitDateDataList: TVisitDateDataList;
  d: TDateTime;
  url: string;
begin
  if frmWaitingProgress <> nil then
  begin
    frmWaitingProgress.Show;
    Application.ProcessMessages;
  end;
  if VisitMenu = nil then
  begin
    VisitMenu := TPopupMenu.Create(nil);
    VisitMenu.AutoHotkeys := maManual;
  end;

  VisitMenu.Items.Clear;
  try
    if ItemIndex<>0 then
    begin
      url := FURI + 'GetTypeId?companyCode=' +
        FCompanyCode + '&viewItem=' + inttostr(ItemIndex);
      WTypeId := TUtil.GetServiceToObject<TWTypeId>(url);
      try
        if WTypeId.Status <> 'T' then
        begin
          url := FURI +
            'GetNewDocumentMediaByVisitDate?companyCode='
            + FCompanyCode + '&hospitalNumber=' + FGHN + '&item=' + inttostr(ItemIndex);
          VisitDateDataList := TUtil.GetServiceToObject<TVisitDateDataList>(url);
          if Length(VisitDateDataList) < 1 then
          begin
            SelectedVisitDate := TVisitDate.Create(URI, CompanyCode, GHN,
                ItemIndex, PageCount);
            VisitDates.Add(SelectedVisitDate);
            exit;
          end;

          if VisitDateDataList[0].DateTime<>'' then
            try
              B := TMenuItem.Create(VisitMenu);
              B.Caption := 'Visit Date';
              B.Tag := 1;
              VisitMenu.Items.Add(B);
              B := TMenuItem.Create(VisitMenu);
              B.Caption := '-';
              B.Tag := 1;
              VisitMenu.Items.Add(B);
              for VisitDateData in VisitDateDataList do
              begin
                B := TMenuItem.Create(VisitMenu);
                B.GroupIndex := 1;
                B.AutoCheck := True;
                B.OnClick := SelectDateClick;
                d := TUtil.JsonStringToDateTime(VisitDateData.DateTime);
                B.Caption := FormatDateTime('dd/mm/yyyy', d);
                VisitMenu.Items.Add(B);
              end;
              VisitMenu.Items[2].Checked := True;
              VisitMenu.Items[2].Default := True;
              d := StrToDate(VisitMenu.Items[2].Caption);
              SelectedVisitDate := TVisitDate.Create(d, URI, CompanyCode, GHN,
                ItemIndex, PageCount);
              VisitDates.Add(SelectedVisitDate);
            finally

            end;
        end
        else
        begin
          d := StrToDate('30/12/1899');
          SelectedVisitDate := TVisitDate.Create(d, URI, CompanyCode, GHN,
                ItemIndex, PageCount);
          VisitDates.Add(SelectedVisitDate);
        end;
      finally

      end;
    end
    else
    begin
      d := StrToDate('01/01/1900');
      SelectedVisitDate := TVisitDate.Create(d, URI, CompanyCode, GHN,
                ItemIndex, PageCount);
      VisitDates.Add(SelectedVisitDate);
    end;
  finally
    if frmWaitingProgress <> nil then
    begin
      frmWaitingProgress.Hide;
      Application.ProcessMessages;
    end;
  end;
end;

procedure TViewItem.CreatePopup;
begin

end;

destructor TViewItem.Destroy;
begin
  if VisitMenu <> nil then
  begin
    VisitMenu.Items.Clear;
    VisitMenu.Free;
  end;
  if VisitDates <> nil then
  begin
    VisitDates.Clear;
    VisitDates.Free;
  end;
  // if Assigned(FOnPDFPoint) then
  FOnPDFPoint := nil;
  inherited;
end;

procedure TViewItem.SetVisitDate(const Value: TList<TVisitDate>);
begin
  FVisitDates := Value;
end;

procedure TViewItem.SetVisitMenu(const Value: TPopupMenu);
begin
  FVisitMenu := Value;
end;

procedure TViewItem.MenuClearCheck;
var
  m: TMenuItem;
begin
  for m in VisitMenu.Items do
  begin
    if m.Tag <> 1 then
    begin
      m.Checked := false;
    end;
  end;
end;

function TViewItem.FindVisitDate(VisitDate: TDateTime): integer;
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

function TViewItem.SelectDate(Date: TDateTime): TVisitDate;
var
  index: integer;
begin
  index := FindVisitDate(Date);
  if index = -1 then
  begin
    SelectedVisitDate := TVisitDate.Create(Date, FURI, FCompanyCode, FGHN,
      ItemIndex, 5);
    VisitDates.Add(SelectedVisitDate);
  end
  else
  begin
    SelectedVisitDate := VisitDates[index];
    SelectedDate := SelectedVisitDate.VisitDate;
  end;
  //SelectedVisitDate.VisitDate := Date;
end;

procedure TViewItem.SelectDateSec(Date: TDateTime);
var
  index: integer;
  StatusButton: TStatusButton;
begin
  index := FindVisitDate(Date);
  if index = -1 then
  begin
    SelectedVisitDate := TVisitDate.Create(Date, FURI, FCompanyCode, FGHN,
      ItemIndex, 5);
    VisitDates.Add(SelectedVisitDate);
  end
  else
  begin
    SelectedVisitDate := VisitDates[index];
    if Assigned(FOnPDFPoint) then
    begin
      StatusButton := CheckStatusButton;
      FOnPDFPoint(SelectedVisitDate.MsPdf, SelectedVisitDate.VisitDate,
        StatusButton.First, StatusButton.Prov, StatusButton.Next,
        StatusButton.Last, SelectedVisitDate.MaxCount);
    end;
  end;
  //SelectedVisitDate.VisitDate := Date;
end;

function TViewItem.CheckStatusButton: TStatusButton;
var
  fx: TFX;
  function FindFirst: integer;
  var
    i: integer;
  begin
    result := 0;
    for i := 0 to VisitMenu.Items.Count - 1 do
    begin
      if FormatDateTime('dd/mm/yyyy', SelectedVisitDate.VisitDate)
        = VisitMenu.Items[i].Caption then
      begin
        result := i;
        exit;
      end;
    end;
  end;

  function FindIntervole: TFX;
  var
    i: integer;
  begin
    i := FindFirst;
    if i = 2 then
    begin
      result := fxFirst;
    end
    else if i = VisitMenu.Items.Count - 1 then
    begin
      result := fxLast;
    end
    else
    begin
      result := fxIntervole;
    end;
  end;

begin
  if (VisitMenu.Items.Count = 3) or
     (VisitMenu.Items.Count = 2) then
  begin
    result.First := false;
    result.Prov := false;
    result.Next := false;
    result.Last := false;
  end
  else
  begin
    fx := FindIntervole;
    case fx of
      fxFirst:
        begin
          result.First := false;
          result.Prov := false;
          result.Next := True;
          result.Last := True;
        end;
      fxIntervole:
        begin
          result.First := True;
          result.Prov := True;
          result.Next := True;
          result.Last := True;
        end;
      fxLast:
        begin
          result.First := True;
          result.Prov := True;
          result.Next := false;
          result.Last := false;
        end;
    end;
  end;
end;

procedure TViewItem.SelectDateClick(Sender: TObject);
var
  SelectMenu: TMenuItem;
  d: TDateTime;
  StatusButton: TStatusButton;
begin
  if frmWaitingProgress <> nil then
  begin
    frmWaitingProgress.Show;
    Application.ProcessMessages;
  end;
  SelectMenu := TMenuItem(Sender);
  try
    MenuClearCheck;
    SelectMenu.Checked := True;
    SelectMenu.Default := True;
    d := StrToDateTime(TMenuItem(Sender).Caption);
    SelectedDate := d;
    SelectDate(d);
    if Assigned(FOnPDFPoint) then
    begin
      StatusButton := CheckStatusButton;
      FOnPDFPoint(SelectedVisitDate.MsPdf, SelectedVisitDate.VisitDate,
        StatusButton.First, StatusButton.Prov, StatusButton.Next,
        StatusButton.Last, SelectedVisitDate.MaxCount);
    end;
  finally
    if frmWaitingProgress <> nil then
    begin
      frmWaitingProgress.Hide;
      Application.ProcessMessages;
    end;
  end;
end;

function TViewItem.SelectPopupDate(Date: TDateTime): TVisitDate;
begin

end;

procedure TViewItem.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TViewItem.SetGHN(const Value: string);
begin
  FGHN := Value;
end;

procedure TViewItem.SetItemIndex(const Value: integer);
begin
  FItemIndex := Value;
end;

procedure TViewItem.SetPageCount(const Value: integer);
begin
  FPageCount := Value;
end;

procedure TViewItem.SetSelectedDate(const Value: TDateTime);
begin
  FSelectedDate := Value;
end;

procedure TViewItem.SetSelectedPage(const Value: integer);
begin
  FSelectedPage := Value;
end;

procedure TViewItem.SetSelectedVisitDate(const Value: TVisitDate);
begin
  FSelectedVisitDate := Value;
end;

procedure TViewItem.SetURI(const Value: string);
begin
  FURI := Value;
end;

end.
