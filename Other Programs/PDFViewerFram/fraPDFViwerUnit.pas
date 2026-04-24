unit fraPDFViwerUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxPCdxBarPopupMenu, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, Menus, cxContainer, cxEdit, ComCtrls,
  dxCore, cxDateUtils, WPViewPDF3, StdCtrls, ToolWin, Buttons, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxLabel, cxButtons, cxPC, ImgList,
  ActnList, Generics.Collections, ItemIndexUnit, WPDF_ViewCommands, msxml,
  DBXJSON, VisitDateUnit, TypeIdUnit;

type
  TfraPDFViewer = class(TFrame)
    ActionList1: TActionList;
    aAll: TAction;
    aOPDCard: TAction;
    aAssign: TAction;
    aPhar: TAction;
    aXray: TAction;
    aLab: TAction;
    ImageList1: TImageList;
    ilMain: TImageList;
    alHeaderMain: TActionList;
    aFirst: TAction;
    aPrevious: TAction;
    aNext: TAction;
    aLast: TAction;
    aSearch: TAction;
    aPrint: TAction;
    aZoomin: TAction;
    aZoomOut: TAction;
    aRotate: TAction;
    aClear: TAction;
    aLocalSearch: TAction;
    aShowOne: TAction;
    aShowTwo: TAction;
    aShowFour: TAction;
    aShowE: TAction;
    aSearchText: TAction;
    pmSelectDates: TPopupMenu;
    cxPageControl3: TcxPageControl;
    cxTabSheet3: TcxTabSheet;
    cxPageControl5: TcxPageControl;
    cxTabSheet5: TcxTabSheet;
    bFirst: TcxButton;
    bLast: TcxButton;
    bNext: TcxButton;
    bPrev: TcxButton;
    lStatus: TcxLabel;
    deVisitDate: TcxDateEdit;
    cxButton5: TcxButton;
    cxButton10: TcxButton;
    cxPageControl6: TcxPageControl;
    cxTabSheet7: TcxTabSheet;
    SpeedButton1: TSpeedButton;
    grpPageButtons: TToolBar;
    btnFirstPage: TToolButton;
    btnPrevPage: TToolButton;
    PageNumber: TEdit;
    NumPages: TLabel;
    btnNextPage: TToolButton;
    btnLastPage: TToolButton;
    PdfView: TWPViewPDF;
    cxLookAndFeelController1: TcxLookAndFeelController;
    eFindText: TcxTextEdit;
    Button1: TButton;
    //procedure FormCreate(Sender: TObject);
    //procedure FormDestroy(Sender: TObject);
    procedure aSearchExecute(Sender: TObject);
    procedure EventTypeId(Sender: TObject);
    procedure aFirstExecute(Sender: TObject);
    procedure aPreviousExecute(Sender: TObject);
    procedure aNextExecute(Sender: TObject);
    procedure aLastExecute(Sender: TObject);
    procedure aLocalSearchExecute(Sender: TObject);
    procedure aClearExecute(Sender: TObject);
    procedure aZoominExecute(Sender: TObject);
    procedure aZoomOutExecute(Sender: TObject);
    procedure aRotateExecute(Sender: TObject);
    procedure aPrintExecute(Sender: TObject);
    procedure lStatusClick(Sender: TObject);
    procedure PdfViewChangeViewPage(Sender: TObject; const PageNr: Integer);
    procedure PageNumberChange(Sender: TObject);
    procedure btnPrevPageClick(Sender: TObject);
    procedure btnFirstPageClick(Sender: TObject);
    procedure btnNextPageClick(Sender: TObject);
    procedure btnLastPageClick(Sender: TObject);
    procedure aShowOneExecute(Sender: TObject);
    procedure aShowTwoExecute(Sender: TObject);
    procedure aShowFourExecute(Sender: TObject);
    procedure aShowEExecute(Sender: TObject);
    procedure aSearchTextExecute(Sender: TObject);
    procedure PdfViewViewerMessage(Sender: TObject; var ID: Integer;
      Param: Integer);
    procedure Button1Click(Sender: TObject);
  private
{ Private declarations }
    FItemIndexs: TList<TItemIndex>;
    FActiveStatus: integer;
    FProcressingGetHN: boolean;
    FHN: string;
    FLocalHN: string;
    FAN: string;
    FCompanyCode: string;
    FURL: string;
    FFirstLoadEnableVisitDate: boolean;
    FSelectItemIndex: TItemIndex;
    FVisitDate: TDateTime;
    FConfig: string;
    FLastFind: string;
    procedure SetItemIndexs(const Value: TList<TItemIndex>);
    procedure DEButton(b: boolean);
    procedure SetActiveStatus(const Value: integer);
    procedure SetProcressingGetHN(const Value: boolean);
    procedure SetAN(const Value: string);
    procedure SetCompanyCode(const Value: string);
    procedure SetHN(const Value: string);
    procedure SetLocalHN(const Value: string);
    procedure SetURL(const Value: string);
    procedure ActionIndex(index: integer);
    procedure SetFirstLoadEnableVisitDate(const Value: boolean);
    procedure SetSelectItemIndex(const Value: TItemIndex);
    procedure SetVisitDate(const Value: TDateTime);
    procedure SetConfig(const Value: string);
    procedure SetLastFind(const Value: string);
    //procedure FormDestroy(Sender: TObject);

  public
    { Public declarations }
    // Property
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property ItemIndexs: TList<TItemIndex>read FItemIndexs write SetItemIndexs;
    property ActiveStatus: integer read FActiveStatus write SetActiveStatus;
    property ProcressingGetHN: boolean read FProcressingGetHN write SetProcressingGetHN;
    property URL: string read FURL write SetURL;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property LocalHN: string read FLocalHN write SetLocalHN;
    property HN: string read FHN write SetHN;
    property AN: string read FAN write SetAN;
    property FirstLoadEnableVisitDate: boolean read FFirstLoadEnableVisitDate write SetFirstLoadEnableVisitDate;
    property SelectItemIndex: TItemIndex read FSelectItemIndex write SetSelectItemIndex;
    property VisitDate: TDateTime read FVisitDate write SetVisitDate;
    property Config: string read FConfig write SetConfig;
    property LastFind: string read FLastFind write SetLastFind;
    // Procedure and Function
    procedure UpdateStatus;
    function GetInformationByLHN(CompanyCode, LocalHN: string; var OutHN: string): string;
    procedure SelectItem(index: Integer; VisitDate: TDateTime; DateEnable: boolean);
    function SearchItemIndex(index: Integer): Integer;
    function GetLHN(CompanyCode, HN: string): string;
    procedure GetLocalHNByHN;
    procedure GenerateButton;
    //procedure GetTypeId;
    procedure LoadPagePDF(item: TItemIndex);
  end;

var
  Path: string;

function JsonStringToDateTime(DateTimeString: string): TDateTime;

implementation

uses WaittingProgressUnit;

{$R *.dfm}
function JsonStringToDateTime(DateTimeString: string): TDateTime;
var
  S: string;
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
  S := DD + '/' + MM + '/' + YYYY + ' ' + h + ':' + m + ':' + st;
  Result := StrToDateTime(S);
end;

{procedure TfraPDFViewer.GetTypeId;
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
  //ii, jj: integer;
  TypeIds: TList<TTypeId>;
  LProduct : TJSONValue;
  LJPair:TJSONPair;
  LItem     : TJSONValue;
  D1, d2: string;
  TypeId1: TTypeId;
  AutoBotton: TcxButton;
  tag1, Top1: integer;
  bit: TBitmap;
  procedure ParseJson;
  var
    LJsonArr: TJSONArray;
    LJsonObj: TJSONObject;
    i, j: integer;
    TypeId: TTypeId;
    D: TDateTime;
  begin
    LJsonArr := TJSONObject.ParseJSONValue
      (TEncoding.ASCII.GetBytes(req.responseText), 0) as TJSONArray;
    for i := 0 to LJsonArr.Size - 1 do
    begin
      TypeId := TTypeId.Create;
      LJsonObj := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(LJsonArr.Get(i).ToString), 0) as TJSONObject;
      TypeId.ButtonCaption := LJsonObj.Get(2).JsonValue.Value;
      TypeId.ButtonHint := LJsonObj.Get(1).JsonValue.Value;
      TypeId.ButtonId := strtoint(LJsonObj.Get(0).JsonValue.Value);
      TypeIds.Add(TypeId);
    end;
  end;
begin
  req := CoXMLHTTP.Create;
  req.open('GET', URL
          + '/DocumentService/api/Document/GetTypeId?companyCode='+CompanyCode,
          false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  TypeIds := TList<TTypeId>.Create;
  bit := TBitmap.Create;
  try
    ParseJson;
    tag1 := 1;
    Top1 := bAll.Top+bAll.Height;
    ilMain.GetBitmap(9, bit);
    for TypeId1 in TypeIds do
    begin
      AutoBotton := TcxButton.Create(AdvScrollBox1);
      AutoBotton.Parent := AdvScrollBox1;
      AutoBotton.SpeedButtonOptions.GroupIndex := 1;
      AutoBotton.Left := bAll.Left;
      AutoBotton.Width := bAll.Width;
      AutoBotton.Height := bAll.Height;
      AutoBotton.Tag := TypeId1.ButtonId;
      AutoBotton.Top := Top1;
      Top1 := Top1+bAll.Height+3;
      tag1 := tag1+1;
      AutoBotton.ShowHint := true;
      AutoBotton.Glyph := bit;
      AutoBotton.Caption := TypeId1.ButtonCaption;
      AutoBotton.Hint := TypeId1.ButtonHint;
      AutoBotton.OnClick := EventTypeId;
    end;
  finally
    bit.Free;
    TypeIds.Free;
  end;
end;}

procedure TfraPDFViewer.GenerateButton;
begin

end;

function TfraPDFViewer.GetInformationByLHN(CompanyCode, LocalHN: string; var OutHN: string): string;
var
  req: IXMLHttpRequest;
begin
  req := CoXMLHTTP.Create;
  req.open('GET', URL
          + '/DocumentService/api/Document/GetPatientInfomationByLocalHospitalnumber?companyCode='+CompanyCode
          + '&localHospitalNumber=' + LocalHN, false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  result :=  StringReplace(req.responseText, '"', '', [rfReplaceAll]);
  req.open('GET', URL
          + '/DocumentService/api/Document/GetHospitalnumberByLocalHospitalnumber?companyCode='+CompanyCode
          + '&localHospitalNumber=' + LocalHN, false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  OutHN := StringReplace(req.responseText, '"', '', [rfReplaceAll]);
  req := nil;
end;

function TfraPDFViewer.SearchItemIndex(index: Integer): Integer;
var
  V: TItemIndex;
  i: Integer;
begin
  for V in ItemIndexs do
  begin
    if index = V.ItemIndex then
    begin
      Result := ItemIndexs.IndexOf(V);
      exit;
    end;
  end;
  Result := -1;
end;

procedure TfraPDFViewer.SelectItem(index: Integer; VisitDate: TDateTime; DateEnable: boolean);
var
  Item: TItemIndex;
  i: Integer;
begin
  i := SearchItemIndex(index);
  if i = -1 then
  begin
    Item := TItemIndex.Create(PdfView);
    Item.ItemIndex := index;
    ItemIndexs.Add(Item);
    Item.GHN := HN;
    Item.CompanyCode := CompanyCode;
    Item.URL := URL;
    Item.LableStatus := lStatus;
    item.ActionFirst := aFirst;
    item.ActionPrevious := aPrevious;
    item.ActionNext := aNext;
    item.ActionLast := aLast;
    Item.GetOnlyVisitDates(VisitDate, false);
  end
  else
  begin
    if DateEnable then
    begin
      Item := ItemIndexs.Items[i];
      Item.GetPdfView(PdfView);
      Item.LableStatus := lStatus;
      Item.FirstLoadSelect(HN);
    end
    else
    begin
      Item := ItemIndexs.Items[i];
      Item.GetPdfView(PdfView);
      Item.LableStatus := lStatus;
      Item.FirstLoadSelect(HN);
    end;
  end;
  if Item.GetPageCount=0 then
  begin
    aZoomin.Enabled := false;
    aZoomOut.Enabled := false;
    aRotate.Enabled := false;
    aPrint.Enabled := false;
  end
  else
  begin
    aZoomin.Enabled := true;
    aZoomOut.Enabled := true;
    aRotate.Enabled := true;
    aPrint.Enabled := true;
  end;
  pmSelectDates := Item.SelectDates;
  SelectItemIndex := Item;
  UpdateStatus;
end;

procedure TfraPDFViewer.aClearExecute(Sender: TObject);
begin
  ///eLHN.Enabled := true;
  aSearch.Enabled := true;
  aClear.Enabled := false;
  PdfView.Clear;
  ///lptName.Caption :='';
  DEButton(false);
end;

procedure TfraPDFViewer.ActionIndex(index: integer);
begin
  frmWaitingProgress.Show;
  PdfView.OnViewerMessage := nil;
  try
    Application.ProcessMessages;
    if FirstLoadEnableVisitDate then
    begin
      SelectItem(index, VisitDate, true);
    end
    else
    begin
      SelectItem(index, now, false);
    end;
  finally
    frmWaitingProgress.Hide;
    PdfView.OnViewerMessage := PdfViewViewerMessage;
  end;
end;

procedure TfraPDFViewer.aFirstExecute(Sender: TObject);
begin
  SelectItemIndex.First;
  SetSelectItemIndex(SelectItemIndex);
end;

procedure TfraPDFViewer.aLastExecute(Sender: TObject);
begin
  SelectItemIndex.Last;
  SetSelectItemIndex(SelectItemIndex);
end;

procedure TfraPDFViewer.aLocalSearchExecute(Sender: TObject);
var
  item: TMenuItem;
  dtString: string;
  DTs: TList<TDateTime>;
  DT: TDateTime;
  itemindex: integer;
begin
  DTs := TList<TDateTime>.Create;
  for item in pmSelectDates.Items do
  begin
    if item.Tag <> 1 then
    begin
      DT := StrToDateTime(item.Caption);
      DTs.Add(DT);
    end;
  end;
  if DTs.Contains(deVisitDate.Date) then
  begin
    itemindex := DTs.IndexOf(deVisitDate.Date);
    item := pmSelectDates.Items[itemindex+2];
    SelectItemIndex.Selectd(StrToDateTime(item.Caption));
  end
  else
  begin
    ShowMessage('Vitsit not found.');
  end;
end;

procedure TfraPDFViewer.aNextExecute(Sender: TObject);
begin
  SelectItemIndex.Next;
  SetSelectItemIndex(SelectItemIndex);
end;

procedure TfraPDFViewer.aPreviousExecute(Sender: TObject);
begin
  SelectItemIndex.Previous;
  SetSelectItemIndex(SelectItemIndex);
end;

procedure TfraPDFViewer.aPrintExecute(Sender: TObject);
begin
  PdfView.CommandEx(COMPDF_PrintDialog, 0);
end;

procedure TfraPDFViewer.aRotateExecute(Sender: TObject);
begin
  PdfView.CommandStrEx(COMPDF_RotatePage, 'selected', Cardinal(-90));
end;

procedure TfraPDFViewer.aSearchExecute(Sender: TObject);
var
  xHN: string;
  Item: TItemIndex;
  i: integer;
  b: TcxButton;
begin
 //ShowMessage(eLHN.Text);
  {if trim(eLHN.Text)='' then
  begin
    ShowMessage('HN not key');
    exit;
  end;
  for Item in ItemIndexs do
  begin
    Item.VisitDates.Clear;
  end;
  //ShowMessage(CompanyCode+' '+elhn.Text);
  ItemIndexs.Clear;
  lptName.Caption := GetInformationByLHN(CompanyCode, elhn.Text, xHN);
  //ShowMessage(CompanyCode+' '+elhn.Text+' '+xHN);
  HN := xHN;
  eLHN.Enabled := false;
  DEButton(true);
  }
  {if ActiveStatus=-1 then
  begin
    aAll.Execute;
    bAll.Down := true;
  end;}

  {for I := 0 to AdvScrollBox1.ControlCount - 1 do
  begin
    if AdvScrollBox1.Controls[i] is TcxButton then
    begin
      b := TcxButton(AdvScrollBox1.Controls[i]);
      if b.Tag = ActiveStatus-1 then
      begin
        b.Click;
        b.Down := true;
      end;
    end;
  end;}

  {case ActiveStatus of
    1: begin
         //aAll.Execute;
         //bAll.Down := true;
       end;
    2: begin
         //aAssign.Execute;
         //bAssign.Down := true;
       end;
    3: begin
         //aPhar.Execute;
         //bPhar.Down := true;
       end;
    4: begin
         //aXray.Execute;
         //bXray.Down := true;
       end;
    5: begin
         //aLab.Execute;
         //bLab.Down := true;
       end;
  end;}
end;

procedure TfraPDFViewer.aSearchTextExecute(Sender: TObject);
var
  p: Integer;
begin
  Screen.Cursor := crHourGlass;
  p := PdfView.FindText(eFindText.Text, true, LastFind = eFindText.Text, true, true);
  Screen.Cursor := crDefault;
  if p < 0 then
    ShowMessage('Text not found.');
  LastFind := eFindText.Text;
end;

procedure TfraPDFViewer.aShowEExecute(Sender: TObject);
begin
  PdfView.Command(COMPDF_ZoomThumbs);
  UpdateStatus;
end;

procedure TfraPDFViewer.aShowFourExecute(Sender: TObject);
begin
  PdfView.Command(COMPDF_ZoomFullWidth);
  UpdateStatus;
end;

procedure TfraPDFViewer.aShowOneExecute(Sender: TObject);
begin
  PdfView.Command(COMPDF_ZoomFullPage);
  UpdateStatus;
end;

procedure TfraPDFViewer.aShowTwoExecute(Sender: TObject);
begin
  PdfView.Command(COMPDF_ZoomTwoPages);
  UpdateStatus;
end;

procedure TfraPDFViewer.aZoominExecute(Sender: TObject);
begin
  PdfView.Command(COMPDF_ZoomIn);
  UpdateStatus;
end;

procedure TfraPDFViewer.aZoomOutExecute(Sender: TObject);
begin
  PdfView.Command(COMPDF_ZoomOut);
  UpdateStatus;
end;

procedure TfraPDFViewer.btnFirstPageClick(Sender: TObject);
begin
  PdfView.Page := 0;
  UpdateStatus;
end;

procedure TfraPDFViewer.btnLastPageClick(Sender: TObject);
begin
  PdfView.Page := PdfView.PageCount;
  UpdateStatus;
end;

procedure TfraPDFViewer.btnNextPageClick(Sender: TObject);
begin
  PdfView.CommandEx(COMPDF_GotoNext, 0);
  UpdateStatus;
end;

procedure TfraPDFViewer.btnPrevPageClick(Sender: TObject);
begin
  PdfView.CommandEx(COMPDF_GotoPrev, 0);
  UpdateStatus;
end;

procedure TfraPDFViewer.Button1Click(Sender: TObject);
begin
  //PdfView.Plus.SetStampMeta();
end;

constructor TfraPDFViewer.Create(AOwner: TComponent);
begin
  inherited;
  frmWaitingProgress := TfrmWaitingProgress.Create(self);
  ItemIndexs := TList<TItemIndex>.Create;
  PdfView.CommandEx(COMPDF_ShowNavigation, 2);
  PdfView.Command(COMPDF_ZoomFullPage);
  UpdateStatus;
  ActiveStatus := -1;
  DEButton(false);
  ///if ParamCount=0 then
    ///bAll.Down := true;
  ProcressingGetHN := true;
end;

function TfraPDFViewer.GetLHN(CompanyCode, HN: string): string;
var
  req: IXMLHttpRequest;
begin
  req := CoXMLHTTP.Create;
  req.open('GET', URL
          + '/DocumentService/api/Document/GetLocalHospitalnumberByHospitalNumber?companyCode='+CompanyCode
          + '&hospitalNumber=' + HN, false, EmptyParam, EmptyParam);
  req.send('');
  result :=  StringReplace(req.responseText, '"', '', [rfReplaceAll]);
  req := nil;
end;

procedure TfraPDFViewer.GetLocalHNByHN;
begin
  LocalHN := GetLHN(CompanyCode, HN);
  //eLHN.Text := LocalHN;
end;

procedure TfraPDFViewer.lStatusClick(Sender: TObject);
var
  p: TPoint;
begin
  p.X := lStatus.Left;
  p.Y := lStatus.top;
  p := ClientToScreen(p);
  pmSelectDates.Popup(p.X + 100, p.Y + 120);
end;

procedure TfraPDFViewer.PageNumberChange(Sender: TObject);
var
  i: Integer;
begin
  i := StrToIntDef(PageNumber.Text, -1);
  if (i > 0) and (i <> PdfView.Page) then
  begin
    PdfView.CommandEx(COMPDF_GotoPage, i - 1);
    UpdateStatus;
  end;
end;

procedure TfraPDFViewer.PdfViewChangeViewPage(Sender: TObject;
  const PageNr: Integer);
begin
  UpdateStatus;
end;

procedure TfraPDFViewer.LoadPagePDF(item: TItemIndex);
var
  C: Char;
  req: IXMLHttpRequest;
  s: String;
  bp: array of Byte;
  us: TMemoryStream;
  mime: string;
  p: TJSONPair;
  RootValue: TJSONValue;
  ii, jj: integer;
begin
  req := CoXMLHTTP.Create;
  req.open('GET', URL
      +'/DocumentService/api/Document/GetPDFPageByVisitDateRecord?companyCode='+CompanyCode
      + '&hospitalNumber=' + HN +'&item='+inttostr(item.ItemIndex)+ '&visitDateTime=' + FormatDateTime
      ('yyyy-mm-dd', item.SelectVisitDate)+'&pages='+inttostr(item.VisitDate.LastPage)+'&counts=5', false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  if (req.responseText = '""') then
  begin
    exit;
  end;
  us := TMemoryStream.Create;
  RootValue := TJSONObject.ParseJSONValue
    (BytesOf('{"PDF":' + req.responseText + '}'), 0);
  p := TJSONObject(RootValue).Get(0);
  s := item.FIdDecoderMIME.DecodeString(p.JsonValue.Value);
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
  PdfView.AttachStream(us);
  ii := item.FindVisitDate(item.SelectVisitDate);
  //PdfView.Plus.SetSecurityMode(wpNoSecurity);
  //PdfView.Plus.Enable(1);
  //PdfView.command(COMPDF_SaveToFile);
  PdfView.Plus.SetSecurityPFlags(0);
  PdfView.CommandEx(COMPDF_SetSecurityFlags,0);
  PdfView.SecurityOptions := [];
  PdfView.Plus.SaveToStream(item.VisitDates.Items[ii].MsPdf);
  item.VisitDates.Items[ii].LastPage := item.VisitDates.Items[ii].LastPage+1;
end;

procedure TfraPDFViewer.PdfViewViewerMessage(Sender: TObject; var ID: Integer;
  Param: Integer);
begin
  if PdfView.PageCount=0 then
    exit;
  if ID=104 then
    if Param=PdfView.PageCount-1 then
    begin
      if frmWaitingProgress<>nil then
      begin
        frmWaitingProgress.Show;
        Application.ProcessMessages;
      end;
      try
        LoadPagePDF(SelectItemIndex);
      finally
        if frmWaitingProgress<>nil then
        begin
          frmWaitingProgress.Hide;
          Application.ProcessMessages;
        end;
      end;
    end;
end;

procedure TfraPDFViewer.DEButton(b: boolean);
begin
  lStatus.Caption := '--/--/----';
  aFirst.Enabled := b;
  aPrevious.Enabled := b;
  aNext.Enabled := b;
  aLast.Enabled := b;
  aClear.Enabled := b;
  aSearch.Enabled := not b;
  aAll.Enabled := b;
  aAssign.Enabled := b;
  aPhar.Enabled := b;
  aXray.Enabled := b;
  aLab.Enabled := b;
  aZoomin.Enabled := b;
  aZoomOut.Enabled := b;
  aRotate.Enabled := b;
  aPrint.Enabled := b;
  aLocalSearch.Enabled := b;
  aShowOne.Enabled := b;
  aShowTwo.Enabled := b;
  aShowFour.Enabled := b;
  aShowE.Enabled := b;
  deVisitDate.Enabled := b;
end;

destructor TfraPDFViewer.Destroy;
begin
  ItemIndexs.free;
  inherited;
end;

procedure TfraPDFViewer.EventTypeId(Sender: TObject);
begin
  ActionIndex(TComponent(Sender).Tag);
end;

{procedure TfraPDFViewer.FormCreate(Sender: TObject);
//var
  //F: TIniFile;
begin
  //F := TIniFile.Create(Path);
  //try
  //  URL := F.ReadString('ImageOPDURL', 'ImageURL', '');
  //finally
  //  F.Free;
  //end;
  frmWaitingProgress := TfrmWaitingProgress.Create(self);
  ItemIndexs := TList<TItemIndex>.Create;
  PdfView.CommandEx(COMPDF_ShowNavigation, 2);
  PdfView.Command(COMPDF_ZoomFullPage);
  UpdateStatus;
  ActiveStatus := -1;
  DEButton(false);
  ///if ParamCount=0 then
    ///bAll.Down := true;
  ProcressingGetHN := true;
end;}

{procedure TfraPDFViewer.FormDestroy(Sender: TObject);
begin
  ItemIndexs.free;
end;}

procedure TfraPDFViewer.SetActiveStatus(const Value: integer);
begin
  FActiveStatus := Value;
end;

procedure TfraPDFViewer.SetAN(const Value: string);
begin
  FAN := Value;
end;

procedure TfraPDFViewer.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TfraPDFViewer.SetConfig(const Value: string);
begin
  FConfig := Value;
end;

procedure TfraPDFViewer.SetFirstLoadEnableVisitDate(const Value: boolean);
begin
  FFirstLoadEnableVisitDate := Value;
end;

procedure TfraPDFViewer.SetHN(const Value: string);
begin
  if CompanyCode='' then
    exit;
  if URL='' then
    exit;
  FHN := Value;
  ActionIndex(2);
end;

procedure TfraPDFViewer.SetItemIndexs(const Value: TList<TItemIndex>);
begin
  FItemIndexs := Value;
end;

procedure TfraPDFViewer.SetLastFind(const Value: string);
begin
  FLastFind := Value;
end;

procedure TfraPDFViewer.SetLocalHN(const Value: string);
var
  xHN: string;
begin
  {if CompanyCode='' then
    exit;
  if ActiveStatus<>2 then
    exit;
  if FLocalHN = Value then
    exit;           }
  FLocalHN := Value;
  {GetInformationByLHN(CompanyCode, FLocalHN, xHN);
  HN := xHN;}

end;

procedure TfraPDFViewer.SetProcressingGetHN(const Value: boolean);
begin
  FProcressingGetHN := Value;
end;

procedure TfraPDFViewer.SetSelectItemIndex(const Value: TItemIndex);
begin
  if Value.VisitDates.Count = 0 then
  begin
    exit;
  end;
  FSelectItemIndex := Value;
  lStatus.Caption := FormatDateTime('dd/mm/yyyy',
    FSelectItemIndex.SelectVisitDate);

  if FSelectItemIndex.VisitDates.First.VisitDate =
    FSelectItemIndex.SelectVisitDate then
  begin
    aFirst.Enabled := false;
    aPrevious.Enabled := false;
    // aNext.Visible := FSelectItemIndex.VisitDates.Count=0;
    // aLast.Visible := FSelectItemIndex.VisitDates.Count=0;
    aNext.Enabled := FSelectItemIndex.VisitDates.Count <> 1;
    aLast.Enabled := FSelectItemIndex.VisitDates.Count <> 1;
    // Action1.Enabled := FSelectItemIndex.VisitDates.Count<>0;
    // Action2.Enabled := FSelectItemIndex.VisitDates.Count<>0;
    // aZoomin.Enabled := FSelectItemIndex.VisitDates.Count=0;
    // aZoomOut.Enabled := FSelectItemIndex.VisitDates.Count=0;
    exit;
  end;
  if FSelectItemIndex.VisitDates.Last.VisitDate =
    FSelectItemIndex.SelectVisitDate then
  begin
    aNext.Enabled := false;
    aLast.Enabled := false;
    aFirst.Enabled := FSelectItemIndex.VisitDates.Count <> 1;
    aPrevious.Enabled := FSelectItemIndex.VisitDates.Count <> 1;
    exit;
  end;
  aNext.Enabled := True;
  aLast.Enabled := True;
  aFirst.Enabled := True;
  aPrevious.Enabled := True;
  UpdateStatus;
end;

procedure TfraPDFViewer.SetURL(const Value: string);
begin
  FURL := Value;
end;

procedure TfraPDFViewer.SetVisitDate(const Value: TDateTime);
begin
  FVisitDate := Value;
end;

procedure TfraPDFViewer.UpdateStatus;
var
  Page, pcount, n: Integer;
begin
  if PdfView = nil then
    exit;
  pcount := PdfView.PageCount;
  Page := PdfView.Page;
  if pcount <= 0 then
  begin
    NumPages.Caption := '';
    PageNumber.Text := '';
  end
  else
  begin
    NumPages.Caption := inttostr(pcount);
    PageNumber.Text := inttostr(Page);
  end;
  btnNextPage.Enabled := Page < pcount;
  btnPrevPage.Enabled := Page > 1;
  btnLastPage.Enabled := Page < pcount;
  btnFirstPage.Enabled := Page > 1;
end;

end.
