unit MainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, DBCGrids, StdCtrls, Grids, DBGrids, DBCtrls, ExtCtrls,
  Mask, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxPC, WPViewPDF3, Menus, cxButtons,
  ImgList, WPDF_ViewCommands, cxContainer, cxEdit, cxLabel, cxTextEdit, msxml,
  DBXJSON, IdBaseComponent, IdCoder, IdCoder3to4, IdCoderMIME, ComCtrls,
  ToolWin, Generics.Collections, dxSkinsForm, clMultiDC,
  clSingleDC, clDownLoader, Buttons, VisitDateUnit, W7Classes, W7Buttons,
  W7Bars, ActnList, ItemIndexUnit, IniFiles,
  dxSkinsdxBarPainter, dxBar, cxMaskEdit, cxDropDownEdit, cxCalendar, MessageUnit,
  AppEvnts, dxGDIPlusAPI, DBClient, MConnect, SConnect;

type
  TfrmViewPDF = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    bAll: TcxButton;
    bOpdCard: TcxButton;
    bAssign: TcxButton;
    bPhar: TcxButton;
    bXray: TcxButton;
    bLab: TcxButton;
    eLHN: TcxTextEdit;
    cxLabel1: TcxLabel;
    TBImageList1: TImageList;
    Panel1: TPanel;
    ImageList1: TImageList;
    Panel4: TPanel;
    Bevel2: TBevel;
    grpPageButtons: TToolBar;
    btnFirstPage: TToolButton;
    btnPrevPage: TToolButton;
    PageNumber: TEdit;
    NumPages: TLabel;
    btnNextPage: TToolButton;
    btnLastPage: TToolButton;
    ToolButton6: TToolButton;
    ToolBar2: TToolBar;
    ToolButton14: TToolButton;
    ToolButton8: TToolButton;
    PercentLabel: TLabel;
    ToolButton10: TToolButton;
    ToolButton9: TToolButton;
    ToolButton11: TToolButton;
    ToolButton12: TToolButton;
    ToolButton13: TToolButton;
    ToolButton15: TToolButton;
    ProgressBar1: TProgressBar;
    dxSkinController1: TdxSkinController;
    PdfView: TWPViewPDF;
    bSearch1: TcxButton;
    pmSelectDates: TPopupMenu;
    alHeaderMain: TActionList;
    aFirst: TAction;
    aPrevious: TAction;
    aNext: TAction;
    aLast: TAction;
    ilMain: TImageList;
    aSearch: TAction;
    cxPageControl4: TcxPageControl;
    cxTabSheet4: TcxTabSheet;
    cxButton1: TcxButton;
    aPrint: TAction;
    cxButton2: TcxButton;
    aZoomin: TAction;
    aZoomOut: TAction;
    aRotate: TAction;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    cxPageControl5: TcxPageControl;
    bFirst: TcxButton;
    bPrev: TcxButton;
    lStatus: TcxLabel;
    bNext: TcxButton;
    bLast: TcxButton;
    cxTabSheet5: TcxTabSheet;
    ActionList1: TActionList;
    aAll: TAction;
    aOPDCard: TAction;
    aClear: TAction;
    aLocalSearch: TAction;
    aAssign: TAction;
    aPhar: TAction;
    aXray: TAction;
    aLab: TAction;
    bClear: TcxButton;
    lptName: TcxLabel;
    deVisitDate: TcxDateEdit;
    cxButton5: TcxButton;
    cds_cmp: TClientDataSet;
    ds_cmp: TDataSource;
    SpeedButton1: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure tbSelectModeClick(Sender: TObject);
    procedure tbScreenshotClick(Sender: TObject);
    procedure tbZoomToolClick(Sender: TObject);
    procedure tbRotateClick(Sender: TObject);
    procedure tbPrintClick(Sender: TObject);
    procedure bSearchClick(Sender: TObject);
    //procedure bOpdCardClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure NextPClick(Sender: TObject);
    procedure tbSearchClick(Sender: TObject);
    procedure ToolButton14Click(Sender: TObject);
    procedure ToolButton8Click(Sender: TObject);
    procedure ToolButton10Click(Sender: TObject);
    procedure ToolButton9Click(Sender: TObject);
    procedure ToolButton11Click(Sender: TObject);
    procedure ToolButton12Click(Sender: TObject);
    procedure ToolButton13Click(Sender: TObject);
    procedure ToolButton15Click(Sender: TObject);
    procedure btnFirstPageClick(Sender: TObject);
    procedure btnPrevPageClick(Sender: TObject);
    procedure btnNextPageClick(Sender: TObject);
    procedure btnLastPageClick(Sender: TObject);
    procedure PdfViewChangeViewPage(Sender: TObject; const PageNr: Integer);
    procedure PdfViewSelRectEvent(Sender: TObject; const PageNr: Integer;
      R: TRect);
    //procedure bSearch1Click(Sender: TObject);
    procedure bFirstClick(Sender: TObject);
    procedure bPrevClick(Sender: TObject);
    procedure bNextClick(Sender: TObject);
    procedure bLastClick(Sender: TObject);
    procedure lStatusClick(Sender: TObject);
    procedure aFirstExecute(Sender: TObject);
    procedure aPreviousExecute(Sender: TObject);
    procedure aNextExecute(Sender: TObject);
    procedure aLastExecute(Sender: TObject);
    procedure aSearchExecute(Sender: TObject);
    procedure aPrintExecute(Sender: TObject);
    procedure aZoominExecute(Sender: TObject);
    procedure aZoomOutExecute(Sender: TObject);
    procedure aRotateExecute(Sender: TObject);
    procedure aAllExecute(Sender: TObject);
    procedure aOPDCardExecute(Sender: TObject);
    procedure aClearExecute(Sender: TObject);
    procedure aPharExecute(Sender: TObject);
    procedure aXrayExecute(Sender: TObject);
    procedure aLabExecute(Sender: TObject);
    procedure PageNumberChange(Sender: TObject);
    procedure dxBarButton1Click(Sender: TObject);
    procedure aLocalSearchExecute(Sender: TObject);
    procedure ApplicationEvents1Message(var Msg: tagMSG; var Handled: Boolean);
    procedure cxButton6Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    FHN: string;
    FLocalHN: string;
    //FAssignDate: TDateTime;
    FAN: string;
    FAssignNo: Integer;
    //FVisitDate: TDateTime;
    //FVisitNo: Integer;
    FCompanyCode: string;
    FURL: string;
    FPage: Integer;
    FPageIndex: Integer;
    FItemIndex: Integer;
    //FPDFPageItemIndexs: TList<TPDFPageItemIndex>;
    //FShowItemIndex: TPDFPageItemIndex;
    FSelectZoomRect: boolean;
    FVisitDates: TList<TVisitDate>;
    FVisitDateNumber: Integer;
    FItemIndexs: TList<TItemIndex>;
    FSelectItemIndex: TItemIndex;
    FPath: string;
    FProcressingGetHN: boolean;
    FActiveStatus: integer;
    FSocketConn: TSocketConnection;
    FVisitDate: TDateTime;
    FFirstLoadEnableVisitDate: boolean;
    procedure SetAN(const Value: string);
    //procedure SetAssignDate(const Value: TDateTime);
    //procedure SetAssignNo(const Value: Integer);
    procedure SetHN(const Value: string);
    procedure SetLocalHN(const Value: string);
    //procedure SetVisitDate(const Value: TDateTime);
    procedure SetVisitNo(const Value: Integer);
    procedure SetCompanyCode(const Value: string);
    procedure SetURL(const Value: string);
    procedure SetPage(const Value: Integer);
    procedure SetPageIndex(const Value: Integer);
    procedure SetItemIndex(const Value: Integer);
    //procedure SetPDFPageItemIndexs(const Value: TList<TPDFPageItemIndex>);
    //procedure SetShowItemIndex(const Value: TPDFPageItemIndex);
    procedure SetVisitDates(const Value: TList<TVisitDate>);
    procedure SelectDateClick(Sender: TObject);
    procedure SetItemIndexs(const Value: TList<TItemIndex>);
    procedure SetSelectItemIndex(const Value: TItemIndex);
    //procedure WMActiveWindow(var msg: TWMActiveWindow); message WM_ACTIVE_WINDOW;
    //procedure WMHNInformation(var msg: TWMHNInformation); message WM_HN_INFORMATION;
    procedure WMText(var msg: TWMGetText); message WM_GETTEXT;
    procedure SetProcressingGetHN(const Value: boolean);
    procedure SetActiveStatus(const Value: integer);
    procedure SetVisitDate(const Value: TDateTime);
    procedure SetFirstLoadEnableVisitDate(const Value: boolean);
  public
    { Public declarations }
    LastFind: string;
    property URL: string read FURL write SetURL;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property LocalHN: string read FLocalHN write SetLocalHN;
    property HN: string read FHN write SetHN;
    property AN: string read FAN write SetAN;
    //property VisitDates: TList<TVisitDate>read FVisitDates write SetVisitDates;
    //property VisitNo: Integer read FVisitNo write SetVisitNo;
    //property VisitDate: TDateTime read FVisitDate write SetVisitDate;
    //property AssignNo: Integer read FAssignNo write SetAssignNo;
    //property AssignDate: TDateTime read FAssignDate write SetAssignDate;
    property Page: Integer read FPage write SetPage;
    property PageIndex: Integer read FPageIndex write SetPageIndex;
    property ItemIndex: Integer read FItemIndex write SetItemIndex;
    property ItemIndexs: TList<TItemIndex>read FItemIndexs write SetItemIndexs;
    property SelectItemIndex: TItemIndex read FSelectItemIndex write
      SetSelectItemIndex;
    //property PDFPageItemIndexs
    //  : TList<TPDFPageItemIndex>read FPDFPageItemIndexs write
    //  SetPDFPageItemIndexs;
    //property ShowItemIndex: TPDFPageItemIndex read FShowItemIndex write
    //  SetShowItemIndex;
   // procedure SelectIndex(index: Integer);
    procedure UpdateStatus;
    //function LoadAll(VisitDate: TDateTime): Integer;
    //function FindVisitDate(VisitDate: TDateTime): Integer;
    procedure ActionPrevious;
    procedure ActionNext;
    procedure ActionFirst;
    procedure ActionLast;
    procedure GetLocalHNByHN;
    function GetLHN(CompanyCode, HN: string): string;
    //function ActionSearch: boolean;
    procedure MenuClearCheck;
    function SearchItemIndex(index: Integer): Integer;
    function GetInformationByLHN(CompanyCode, LocalHN: string; var OutHN: string): string;
    procedure SelectItem(index: Integer; VisitDate: TDateTime; DateEnable: boolean);
    procedure DEButton(b: boolean);
    procedure ActionIndex(index: integer);
    property ProcressingGetHN: boolean read FProcressingGetHN write SetProcressingGetHN;
    property ActiveStatus: integer read FActiveStatus write SetActiveStatus;
    property VisitDate: TDateTime read FVisitDate write SetVisitDate;
    property FirstLoadEnableVisitDate: boolean read FFirstLoadEnableVisitDate write SetFirstLoadEnableVisitDate;
    //procedure SetUpdatePopupMenu(VisitDateTime: TDateTime);
  end;

var
  frmViewPDF: TfrmViewPDF;
  Path: string;

//procedure ViewPDF(CompanyCode: string; HN: string; VisitDate: TDateTime;
  //TypeId: Integer);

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

procedure TfrmViewPDF.aFirstExecute(Sender: TObject);
begin
  SelectItemIndex.First;
  SetSelectItemIndex(SelectItemIndex);
end;

procedure TfrmViewPDF.aLabExecute(Sender: TObject);
begin
  SelectItem(5, now, false);
end;

procedure TfrmViewPDF.aLastExecute(Sender: TObject);
begin
  SelectItemIndex.Last;
  SetSelectItemIndex(SelectItemIndex);
end;

procedure TfrmViewPDF.aLocalSearchExecute(Sender: TObject);
var
  item: TMenuItem;
  dtString: string;
  DTs: TList<TDateTime>;
  DT: TDateTime;
  itemindex: integer;
begin
  DTs := TList<TDateTime>.Create;
  //dtString := FormatDateTime('dd/mm/yyyy', deVisitDate.Date);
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
    //DTs.BinarySearch(
    //if DTs.BinarySearch(deVisitDate.Date, itemindex, TDelegatedComparer<PDoubleEstr>.) then
    //begin
    //  item := pmSelectDates.Items[itemindex+2];
    //  SelectItemIndex.Selectd(StrToDateTime(item.Caption));
    //end;
  end;
end;

procedure TfrmViewPDF.aNextExecute(Sender: TObject);
begin
  SelectItemIndex.Next;
  SetSelectItemIndex(SelectItemIndex);
end;

procedure TfrmViewPDF.aOPDCardExecute(Sender: TObject);
begin
  SelectItem(1, now, false);
end;

procedure TfrmViewPDF.aPharExecute(Sender: TObject);
begin
  //SelectItem(3);
  SelectItem(3, now, false);
end;

procedure TfrmViewPDF.ApplicationEvents1Message(var Msg: tagMSG;
  var Handled: Boolean);
begin
  //if Msg.hwnd=HWND_BROADCAST then
  //begin
  //FindWindow(
  if Msg.message=WM_ACTIVE_WINDOW then
  begin
    ShowMessage('CHANA');
  end;
  //end;
end;

procedure TfrmViewPDF.aPreviousExecute(Sender: TObject);
begin
  // ActionPrevious;
  SelectItemIndex.Previous;
  SetSelectItemIndex(SelectItemIndex);
end;

procedure TfrmViewPDF.aPrintExecute(Sender: TObject);
begin
  PdfView.CommandEx(COMPDF_PrintDialog, 0);
end;

procedure TfrmViewPDF.aRotateExecute(Sender: TObject);
begin
  PdfView.CommandStrEx(COMPDF_RotatePage, 'selected', Cardinal(-90));
end;

procedure TfrmViewPDF.aSearchExecute(Sender: TObject);
var
  xHN: string;
  Item: TItemIndex;
  //search, First, Last, Next, Previous: boolean;
begin
  if trim(eLHN.Text)='' then
  begin
    ShowMessage('HN not key');
    exit;
  end;
  for Item in ItemIndexs do
  begin
    Item.VisitDates.Clear;
  end;
  ItemIndexs.Clear;
  {cds_cmp.Close;
  cds_cmp.RemoteServer := DM.socket_conn;
  {cds_cmp.CommandText :='select (b.pb_pfx_des||'' ''|| b.op_name||''  ''||b.op_sname) as ptname, '
    +'a.op_hn from opm_pt_local a left join opm_pt b on(a.OP_HN=b.op_hn)where pb_cmp_cd='''
    +CompanyCode+''' and op_hn_local='''+trim(eHN.Text)+'''';}
  {cds_cmp.CommandText := 'select * from prt_reg_scancard where pb_cmp_cd='''
    +CompanyCode+''' and op_hn_local='''+trim(eHN.Text)+'''';
  cds_cmp.Open;
  HN := cds_cmp.FieldByName('op_hn').AsString;
  lptName.Caption := cds_cmp.FieldByName('pt_name').AsString+ '  '+cds_cmp.FieldByName('op_addr').AsString;
  cds_cmp.Close;}
  GetInformationByLHN(CompanyCode, elhn.Text, xHN);
  HN := xHN;
  eLHN.Enabled := false;
  DEButton(true);

  if ActiveStatus=-1 then
  begin
    aAll.Execute;
    bAll.Down := true;
  end;

  case ActiveStatus of
    1: begin
         aAll.Execute;
         bAll.Down := true;
       end;
    2: begin
         aAssign.Execute;
         bAssign.Down := true;
       end;
    3: begin
         aPhar.Execute;
         bPhar.Down := true;
       end;
    4: begin
         aXray.Execute;
         bXray.Down := true;
       end;
    5: begin
         aLab.Execute;
         bLab.Down := true;
       end;
  end;  
  //bAll.Down := true;
  {aSearch.Enabled := false;
  aClear.Enabled := true;
  aZoomin.Enabled := false;
  aZoomOut.Enabled := false;
  aRotate.Enabled := false;
  aPrint.Enabled := false;}
  {try
    search := aSearch.Enabled;
    First := aFirst.Enabled;
    Previous := aPrevious.Enabled;
    Next := aNext.Enabled;
    Last := aLast.Enabled;
    aSearch.Enabled := false;
    aFirst.Enabled := false;
    aPrevious.Enabled := false;
    aNext.Enabled := false;
    aLast.Enabled := false;

    if not ActionSearch then
    begin
      aSearch.Enabled := search;
      aFirst.Enabled := First;
      aPrevious.Enabled := Previous;
      aNext.Enabled := Next;
      aLast.Enabled := Last;
    end;
  finally
  end;}
end;

procedure TfrmViewPDF.aXrayExecute(Sender: TObject);
begin
  //SelectItem(4);
  SelectItem(4, now, false);
end;

procedure TfrmViewPDF.aZoominExecute(Sender: TObject);
begin
  PdfView.Command(COMPDF_ZoomIn);
  UpdateStatus;
end;

procedure TfrmViewPDF.aZoomOutExecute(Sender: TObject);
begin
  PdfView.Command(COMPDF_ZoomOut);
  UpdateStatus;
end;

procedure TfrmViewPDF.bFirstClick(Sender: TObject);
begin
  { LoadAll(VisitDates.First.VisitDate);
    lStatus.Caption := FormatDateTime('dd/mm/yyyy', VisitDates.First.VisitDate);
    FVisitDateNumber := 0;
    bFirst.Enabled := false;
    bPrev.Enabled := false;
    //if VisitDates.Count=0 then
    //begin
    bNext.Enabled := true;
    bLast.Enabled := true;
    //end; }
end;

procedure TfrmViewPDF.bLastClick(Sender: TObject);
begin
  { LoadAll(VisitDates.Last.VisitDate);
    bFirst.Enabled := true;
    bPrev.Enabled := true;
    bNext.Enabled := false;
    bLast.Enabled := false;
    FVisitDate := VisitDates.Count; }
end;

procedure TfrmViewPDF.bNextClick(Sender: TObject);
begin
  { if FVisitDateNumber+1 < VisitDates.Count then
    begin
    FVisitDateNumber := FVisitDateNumber + 1;
    LoadAll(VisitDates.Items[FVisitDateNumber].VisitDate);
    lStatus.Caption := FormatDateTime('dd/mm/yyyy', VisitDates.Items[FVisitDateNumber].VisitDate);
    end;
    if FVisitDateNumber+1 = VisitDates.Count then
    begin
    bFirst.Enabled := true;
    bPrev.Enabled := true;
    bNext.Enabled := false;
    bLast.Enabled := false;
    end
    else
    begin
    bFirst.Enabled := true;
    bPrev.Enabled := true;
    bNext.Enabled := true;
    bLast.Enabled := true;
    end;
    }
  { else
    begin
    bFirst.Enabled := true;
    bPrev.Enabled := true;
    if FVisitDateNumber < VisitDates.Count then
    begin
    bNext.Enabled := true;
    bLast.Enabled := true;
    end
    else
    begin
    bNext.Enabled := false;
    bLast.Enabled := false;
    end;
    end; }
end;

{procedure TfrmViewPDF.bOpdCardClick(Sender: TObject);
var
  PDFPageItemIndex, PDFPageItemIndex1: TPDFPageItemIndex;
  MS: TMemoryStream;
begin
  {ItemIndex := TcxButton(Sender).Tag;
  PageIndex := 1;
  Page := 1;
  for PDFPageItemIndex in PDFPageItemIndexs do
  begin
    if PDFPageItemIndex.ItemIndex = ItemIndex then
    begin
      PdfView.Clear;
      if PDFPageItemIndex.MsPdf.Size > 0 then
        PdfView.LoadFromStream(PDFPageItemIndex.MsPdf);
      ShowItemIndex := PDFPageItemIndex;
      exit;
    end
  end;
  PDFPageItemIndex1 := TPDFPageItemIndex.Create(ItemIndex);
  PDFPageItemIndex1.Page := 1;
  PDFPageItemIndex1.GHN := eHN.Text;
  PDFPageItemIndex1.Counts := 5;
  PDFPageItemIndex1.TypeId := ItemIndex;
  PDFPageItemIndex1.CompanyCode := '1';
  PDFPageItemIndexs.Add(PDFPageItemIndex1);
  MS := PDFPageItemIndex1.LoadNext;
  if MS = nil then
  begin
    PdfView.Clear;
    exit;
  end;
  try
    PdfView.Clear;
    PdfView.LoadFromStream(MS);
    PdfView.Plus.SetSecurityMode(wpNoSecurity);
    PdfView.Plus.SaveToStream(PDFPageItemIndex1.MsPdf);
    ShowItemIndex := PDFPageItemIndex1;
  finally
    if MS <> nil then
      MS.Free;
  end;   }
//end;

procedure TfrmViewPDF.bPrevClick(Sender: TObject);
begin
  { FVisitDateNumber := FVisitDateNumber-1;
    LoadAll(VisitDates.Items[FVisitDateNumber].VisitDate);
    lStatus.Caption := FormatDateTime('dd/mm/yyyy', VisitDates.Items[FVisitDateNumber].VisitDate);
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

{procedure TfrmViewPDF.bSearch1Click(Sender: TObject);
var
  req: IXMLHttpRequest;
  S: String;
  bp: array of Byte;
  us: TMemoryStream;
  mime: string;
  p: TJSONPair;
  C: Char;
  RootValue: TJSONValue;
  B: TMenuItem;
  ii, jj: Integer;

  procedure ParseJson;
  var
    LJsonArr: TJSONArray;
    i: Integer;
    VisitDate: TVisitDate;
    D: TDateTime;
  begin
    LJsonArr := TJSONObject.ParseJSONValue
      (TEncoding.ASCII.GetBytes(req.responseText), 0) as TJSONArray;
    for i := 0 to LJsonArr.Size - 1 do
    begin
      D := JsonStringToDateTime(LJsonArr.Get(i).Value);
      VisitDate := TVisitDate.Create(D);
      VisitDates.Add(VisitDate);
    end;
    if VisitDates.Count <= 1 then
      exit;
    try
      B := TMenuItem.Create(pmSelectDates);
      B.Caption := 'Visit Date';
      B.Tag := 1;
      pmSelectDates.Items.Add(B);
      B := TMenuItem.Create(pmSelectDates);
      B.Caption := '-';
      B.Tag := 1;
      pmSelectDates.Items.Add(B);
      for VisitDate in VisitDates do
      begin
        B := TMenuItem.Create(pmSelectDates);
        B.GroupIndex := 1;
        B.AutoCheck := True;
        B.Caption := FormatDateTime('dd/mm/yyyy', VisitDate.VisitDate);
        B.OnClick := SelectDateClick;
        pmSelectDates.Items.Add(B);
      end;
      pmSelectDates.Items[2].Checked := True;
    finally

    end;
  end;

begin
  { VisitDates.Clear;
    pmSelectDates.Items.Clear;
    req := CoXMLHTTP.Create;
    req.open('GET', 'http://172.16.16.80' +
    '/DocumentService/api/Document/GetDocumentMediaByVisitDateAll?companyCode=1'
    +'&hospitalNumber=' + eHN.Text, false, EmptyParam, EmptyParam);
    req.send(EmptyParam);
    if (req.responseText = '""') then
    begin
    exit;
    end;
    ParseJson;
    LoadAll(VisitDates.First.VisitDate);
    lStatus.Caption := FormatDateTime('dd/mm/yyyy', VisitDates.First.VisitDate);
    bFirst.Enabled := false;
    bPrev.Enabled := false;
    if VisitDates.Count=1 then
    begin
    bNext.Enabled := false;
    bLast.Enabled := false;
    end
    else
    begin
    bNext.Enabled := true;
    bLast.Enabled := true;
    end; }
  // SpeedButton1.Caption := FormatDateTime('dd/mm/yyyy', VisitDates.Last.VisitDate);
//end;

procedure TfrmViewPDF.bSearchClick(Sender: TObject);
begin
  {PageIndex := 1;
  Page := 1;
  SelectIndex(ItemIndex);}
end;

procedure TfrmViewPDF.btnFirstPageClick(Sender: TObject);
begin
  PdfView.Page := 0;
  UpdateStatus;
end;

procedure TfrmViewPDF.btnLastPageClick(Sender: TObject);
begin
  PdfView.Page := PdfView.PageCount;
  UpdateStatus;
end;

procedure TfrmViewPDF.btnNextPageClick(Sender: TObject);
begin
  PdfView.CommandEx(COMPDF_GotoNext, 0);
  UpdateStatus;
end;

procedure TfrmViewPDF.btnPrevPageClick(Sender: TObject);
begin
  PdfView.CommandEx(COMPDF_GotoPrev, 0);
  UpdateStatus;
end;

procedure TfrmViewPDF.cxButton6Click(Sender: TObject);
begin
  Hide;
end;

procedure TfrmViewPDF.DEButton(b: boolean);
begin
  CompanyCode := '1';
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
  deVisitDate.Enabled := b;
end;

procedure TfrmViewPDF.dxBarButton1Click(Sender: TObject);
begin

end;

{function TfrmViewPDF.FindVisitDate(VisitDate: TDateTime): Integer;
var
  V: TVisitDate;
  i: Integer;
begin
  for V in VisitDates do
  begin
    if VisitDate = V.VisitDate then
    begin
      Result := VisitDates.IndexOf(V);
      exit;
    end;
  end;
  Result := -1;
end;}

procedure TfrmViewPDF.aAllExecute(Sender: TObject);
begin
  ActionIndex(TComponent(Sender).Tag);
end;

procedure TfrmViewPDF.aClearExecute(Sender: TObject);
begin
  eLHN.Enabled := true;
  aSearch.Enabled := true;
  aClear.Enabled := false;
  PdfView.Clear;
  lptName.Caption := '';
  DEButton(false);
end;

procedure TfrmViewPDF.ActionFirst;
begin
  { FVisitDateNumber := LoadAll(VisitDates.First.VisitDate);
    lStatus.Caption := FormatDateTime('dd/mm/yyyy', VisitDates.First.VisitDate);
    //FVisitDateNumber := 0;
    bFirst.Enabled := false;
    bPrev.Enabled := false;
    bNext.Enabled := true;
    bLast.Enabled := true; }
end;

procedure TfrmViewPDF.ActionIndex(index: integer);
begin
  frmWaitingProgress.Show;
  Application.ProcessMessages;
  if FirstLoadEnableVisitDate then
  begin
    SelectItem(index, VisitDate, true);
  end
  else
  begin
    SelectItem(index, now, false);
  end;
  frmWaitingProgress.Hide;
end;

procedure TfrmViewPDF.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  {if ParamCount>=1 then
  begin
    if UpperCase(ParamStr(1))='-H' then
    begin
      WindowState := wsMinimized;
      self.Hide;
      CanClose := false;
    end;
  end;}
end;

procedure TfrmViewPDF.FormCreate(Sender: TObject);
var
  F: TIniFile;
begin
  frmWaitingProgress := TfrmWaitingProgress.Create(self);
  F := TIniFile.Create(Path);
  try
    FSocketConn := TSocketConnection.Create(self);
    FSocketConn.Host := F.ReadString('SERVER-REG', 'Server', '');
    FSocketConn.ServerName := F.ReadString('SERVER-REG', 'ServerName', '');
    FSocketConn.Port := F.ReadInteger('SERVER-REG', 'Port', 0);
    URL := F.ReadString('ImageOPDURL', 'ImageURL', '');
    FSocketConn.Open;
  finally
    F.Free;
  end;
  cds_cmp.RemoteServer := FSocketConn;
  ItemIndexs := TList<TItemIndex>.Create;
  PdfView.CommandEx(COMPDF_ShowNavigation, 2);
  PdfView.Command(COMPDF_ZoomFullPage);
  UpdateStatus;
  ActiveStatus := -1;
  //PDFPageItemIndexs := TList<TPDFPageItemIndex>.Create;
  //VisitDates := TList<TVisitDate>.Create;
  {CompanyCode := '1';
  lStatus.Caption := '--/--/----';
  aFirst.Enabled := false;
  aPrevious.Enabled := false;
  aNext.Enabled := false;
  aLast.Enabled := false;
  aClear.Enabled := false;
  aSearch.Enabled := true;
  aAll.Enabled := false;
  aAssign.Enabled := false;
  aPhar.Enabled := false;
  aXray.Enabled := false;
  aLab.Enabled := false;
  aZoomin.Enabled := false;
  aZoomOut.Enabled := false;
  aRotate.Enabled := false;
  aPrint.Enabled := false;}
  DEButton(false);
  if ParamCount=0 then
    bAll.Down := true;
  ProcressingGetHN := true;
  {if ParamCount>=1 then
  begin
    if UpperCase(ParamStr(1))='-H' then
    begin
      WindowState := wsMinimized;
      self.Hide;
    end;
  end;}
end;

procedure TfrmViewPDF.FormDestroy(Sender: TObject);
//var
  //Item: TItemIndex;
begin
  {for Item in ItemIndexs do
  begin
    Item.VisitDates.Clear;
  end;            }
  FSocketConn.Close;
  ItemIndexs.Clear;
  ItemIndexs.Free;
  //DM.Free;
  //PDFPageItemIndexs.Clear;
  //VisitDates.Clear;
  //VisitDates.Free;
  //PDFPageItemIndexs.Free;
end;

procedure TfrmViewPDF.FormShow(Sender: TObject);
begin
  //Caption := 'Patient Viewer';
end;

function TfrmViewPDF.GetInformationByLHN(CompanyCode, LocalHN: string; var OutHN: string): string;
begin
  cds_cmp.Close;
  cds_cmp.ProviderName := 'dsp_cmd';
  cds_cmp.CommandText := 'select * from prt_reg_scancard where pb_cmp_cd='''
    +CompanyCode+''' and op_hn_local='''+trim(LocalHN)+'''';
  cds_cmp.Open;
  OutHN := cds_cmp.FieldByName('op_hn').AsString;
  result := cds_cmp.FieldByName('pt_name').AsString+ '  '+cds_cmp.FieldByName('op_addr').AsString;
  cds_cmp.Close;
end;

function TfrmViewPDF.GetLHN(CompanyCode, HN: string): string;
begin
  cds_cmp.Close;
  cds_cmp.ProviderName := 'dsp_cmd';
  cds_cmp.CommandText := 'select op_hn_local from prt_reg_scancard where pb_cmp_cd='''
    +CompanyCode+''' and op_hn='''+trim(HN)+'''';
  cds_cmp.Open;
  result := cds_cmp.FieldByName('op_hn_local').AsString;
  cds_cmp.Close;
end;

procedure TfrmViewPDF.GetLocalHNByHN;
begin
  LocalHN := GetLHN(CompanyCode, HN);
  eLHN.Text := LocalHN;
end;

procedure TfrmViewPDF.ActionLast;
begin
  { FVisitDateNumber := LoadAll(VisitDates.Last.VisitDate);
    lStatus.Caption := FormatDateTime('dd/mm/yyyy', VisitDates.Last.VisitDate);
    bFirst.Enabled := true;
    bPrev.Enabled := true;
    bNext.Enabled := false;
    bLast.Enabled := false; }
end;

{function TfrmViewPDF.LoadAll(VisitDate: TDateTime): Integer;
// http://localhost/DocumentService/api/Document/GetPDFByVisitDateRecordPage?companyCode=1&hospitalNumber=2013000001&visitDateTime=2014-02-03
var
  req: IXMLHttpRequest;
  S: String;
  bp: array of Byte;
  us: TMemoryStream;
  mime: string;
  p: TJSONPair;
  RootValue: TJSONValue;
  ii, jj, i: Integer;
  B: boolean;
  procedure LoadPDF;
  var
    C: Char;
  begin
    req := CoXMLHTTP.Create;
    req.open('GET', 'http://172.16.16.80' +
        '/DocumentService/api/Document/GetPDFByVisitDateRecordPage?companyCode=1'
        + '&hospitalNumber=' + eHN.Text + '&visitDateTime=' + FormatDateTime
        ('yyyy-mm-dd', VisitDate), false, EmptyParam, EmptyParam);
    req.send(EmptyParam);
    if (req.responseText = '""') then
    begin
      exit;
    end;
    us := TMemoryStream.Create;
    RootValue := TJSONObject.ParseJSONValue
      (BytesOf('{"PDF":' + req.responseText + ''), 0);
{    p := TJSONObject(RootValue).Get(0);
    S := IdDecoderMIME1.DecodeString(p.JsonValue.Value);
    ii := Length(S);
    jj := ii;
    SetLength(bp, ii);
    ii := 0;
    for C in S do
    begin
      bp[ii] := Byte(C);
      ii := ii + 1;
    end;
    us.Clear;
    us.Position := 0;
    us.Write(bp[0], jj);
    us.Position := 0;
    PdfView.Clear;
    PdfView.LoadFromStream(us);
  end;

begin
  i := FindVisitDate(VisitDate);
  if VisitDates.Items[i].MsPdf = nil then
  begin
    VisitDates.Items[i].CreateMsPdf;
    LoadPDF;
    us.Position := 0;
    VisitDates.Items[i].MsPdf := us;
  end
  else
  begin
    PdfView.Clear;
    VisitDates.Items[i].MsPdf.Position := 0;
    PdfView.LoadFromStream(VisitDates.Items[i].MsPdf);
  end;
  Result := i;
  { if VisitDates.BinarySearch(VisitDate, ii) then
    begin
    if VisitDates.Items[ii].MsPdf=nil then
    begin
    VisitDates.Items[ii].CreateMsPdf;
    end;
    us.Position := 0;
    VisitDates.Items[ii].MsPdf := us;
    end; }
//end;

procedure TfrmViewPDF.lStatusClick(Sender: TObject);
var
  p: TPoint;
begin
  p.X := lStatus.Left;
  p.Y := lStatus.top;
  p := ClientToScreen(p);
  pmSelectDates.Popup(p.X + 170, p.Y + 130);
end;

procedure TfrmViewPDF.MenuClearCheck;
var
  m: TMenuItem;
begin
  for m in pmSelectDates.Items do
  begin
    if m.Tag <> 1 then
    begin
      m.Checked := false;
    end;
  end;
end;

procedure TfrmViewPDF.ActionNext;
begin
  // SelectItemIndex.VisitDates
  { if FVisitDateNumber+1 < VisitDates.Count then
    begin
    FVisitDateNumber := FVisitDateNumber + 1;
    LoadAll(VisitDates.Items[FVisitDateNumber].VisitDate);
    lStatus.Caption := FormatDateTime('dd/mm/yyyy', VisitDates.Items[FVisitDateNumber].VisitDate);
    end;
    if FVisitDateNumber+1 = VisitDates.Count then
    begin
    bFirst.Enabled := true;
    bPrev.Enabled := true;
    bNext.Enabled := false;
    bLast.Enabled := false;
    end
    else
    begin
    bFirst.Enabled := true;
    bPrev.Enabled := true;
    bNext.Enabled := true;
    bLast.Enabled := true;
    end; }
end;

procedure TfrmViewPDF.NextPClick(Sender: TObject);
var
  MS: TMemoryStream;
begin
  {MS := ShowItemIndex.LoadNext;
  try
    PdfView.AttachStream(MS);
    ShowItemIndex.MsPdf.Clear;
    ShowItemIndex.MsPdf.Position := 0;
    PdfView.Plus.SaveToStream(ShowItemIndex.MsPdf);
  finally

  end;}
end;

procedure TfrmViewPDF.PageNumberChange(Sender: TObject);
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

procedure TfrmViewPDF.PdfViewChangeViewPage(Sender: TObject;
  const PageNr: Integer);
begin
  UpdateStatus;
end;

procedure TfrmViewPDF.PdfViewSelRectEvent(Sender: TObject;
  const PageNr: Integer; R: TRect);
begin
  if FSelectZoomRect then
  begin
    Screen.Cursor := crDefault;
    PdfView.CommandStr(COMPDF_ZOOM, 'RECT');
  end
  else
  end;

  procedure TfrmViewPDF.ActionPrevious;
  begin
    { FVisitDateNumber := FVisitDateNumber-1;
      LoadAll(VisitDates.Items[FVisitDateNumber].VisitDate);
      lStatus.Caption := FormatDateTime('dd/mm/yyyy', VisitDates.Items[FVisitDateNumber].VisitDate);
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

  {function TfrmViewPDF.ActionSearch: boolean;
  var
    req: IXMLHttpRequest;
    S: String;
    bp: array of Byte;
    us: TMemoryStream;
    mime: string;
    p: TJSONPair;
    C: Char;
    RootValue: TJSONValue;
    B: TMenuItem;
    ii, jj: Integer;

    procedure ParseJson;
    var
      LJsonArr: TJSONArray;
      i: Integer;
      VisitDate: TVisitDate;
      D: TDateTime;
    begin
      LJsonArr := TJSONObject.ParseJSONValue
        (TEncoding.ASCII.GetBytes(req.responseText), 0) as TJSONArray;
      for i := 0 to LJsonArr.Size - 1 do
      begin
        D := JsonStringToDateTime(LJsonArr.Get(i).Value);
        VisitDate := TVisitDate.Create(D);
        VisitDates.Add(VisitDate);
      end;
      if VisitDates.Count <= 1 then
        exit;
      for VisitDate in VisitDates do
      begin
        B := TMenuItem.Create(pmSelectDates);
        B.GroupIndex := 1;
        B.AutoCheck := True;
        B.Caption := FormatDateTime('dd/mm/yyyy', VisitDate.VisitDate);
        B.OnClick := SelectDateClick;
        pmSelectDates.Items.Add(B);
      end;
      pmSelectDates.Items[0].Checked := True;
    end;

  begin
    Result := True;
    VisitDates.Clear;
    pmSelectDates.Items.Clear;
    req := CoXMLHTTP.Create;
    req.open('GET', 'http://172.16.16.80' +
        '/DocumentService/api/Document/GetDocumentMediaByVisitDateAll?companyCode=1'
        + '&hospitalNumber=' + eHN.Text, false, EmptyParam, EmptyParam);
    req.send(EmptyParam);
    if (req.responseText = '""') then
    begin
      Result := false;
      exit;
    end;
    ParseJson;
    aFirst.Enabled := false;
    aPrevious.Enabled := false;
    if VisitDates.Count = 1 then
    begin
      aNext.Enabled := false;
      aLast.Enabled := false;
    end
    else
    begin
      aNext.Enabled := True;
      aLast.Enabled := True;
    end;
    LoadAll(VisitDates.First.VisitDate);
    lStatus.Caption := FormatDateTime('dd/mm/yyyy', VisitDates.First.VisitDate);
    // SpeedButton1.Caption := FormatDateTime('dd/mm/yyyy', VisitDates.Last.VisitDate);
  end;}

  procedure TfrmViewPDF.SelectDateClick(Sender: TObject);
  var
    D: TDateTime;
  begin
    { MenuClearCheck;
      TMenuItem(Sender).Checked := true;
      D := StrToDateTime(TMenuItem(Sender).Caption);
      FVisitDateNumber := LoadAll(D);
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

  {procedure TfrmViewPDF.SelectIndex(index: Integer);
  var
    req: IXMLHttpRequest;
    S: String;
    bp: array of Byte;
    us: TMemoryStream;
    mime: string;
    p: TJSONPair;
    C: Char;
    RootValue: TJSONValue;
    ii, jj: Integer;
  begin
    req := CoXMLHTTP.Create;
    req.open('GET', 'http://172.16.16.80' +
        '/DocumentService/api/Document/GetFetchRecordPage?companyCode=1' +
        '&hospitalNumber=' + eHN.Text + '&TypeId=' + inttostr(index)
        + '&page=' + inttostr(Page) + '&counts=5', false, EmptyParam,
      EmptyParam);
    req.send(EmptyParam);
    if (req.responseText = '""') then
    begin
      if (index = 1) then
      begin
        PdfView.Clear;
      end;
      exit;
    end;
    us := TMemoryStream.Create;
    RootValue := TJSONObject.ParseJSONValue
      (BytesOf('{"Chana":' + req.responseText + ''), 0);
    {p := TJSONObject(RootValue).Get(0);
    S := IdDecoderMIME1.DecodeString(p.JsonValue.Value);
    ii := Length(S);
    jj := ii;
    SetLength(bp, ii);
    ii := 0;
    for C in S do
    begin
      bp[ii] := Byte(C);
      ii := ii + 1;
    end;
    us.Clear;
    us.Position := 0;
    us.Write(bp[0], jj);
    us.Position := 0;
    // if PdfView.PageCount = 0 then
    if Page = 1 then
    begin
      PdfView.Clear;
      PdfView.LoadFromStream(us)
    end
    else
      PdfView.AttachStream(us);
    Page := Page + 1;
  end;   }

  procedure TfrmViewPDF.SelectItem(index: Integer; VisitDate: TDateTime; DateEnable: boolean);
  var
    Item: TItemIndex;
    i: Integer;
  begin
    i := SearchItemIndex(index);
    if i = -1 then
    begin
      Item := TItemIndex.Create(PdfView);
      Item.ItemIndex := index;
      // Item.ItemText := 'All';
      ItemIndexs.Add(Item);
      Item.GHN := HN;
      Item.CompanyCode := CompanyCode;
      Item.URL := URL;
      Item.LableStatus := lStatus;
      item.ActionFirst := aFirst;
      item.ActionPrevious := aPrevious;
      item.ActionNext := aNext;
      item.ActionLast := aLast;
      Item.GetOnlyVisitDates(VisitDate, DateEnable);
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
      //Item.CurrentPage := Item.GetCurrentPage;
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

    { if Item.GHN<>eHN.Text then
      begin
      Item.VisitDates.Clear;
      end;
      Item.GHN := eHN.Text;
      //Item.GetOnlyVisitDates;
      pmSelectDates := Item.SelectDates; }
    pmSelectDates := Item.SelectDates;
    SelectItemIndex := Item;
  end;

  function TfrmViewPDF.SearchItemIndex(index: Integer): Integer;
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

  procedure TfrmViewPDF.SetActiveStatus(const Value: integer);
begin
  FActiveStatus := Value;
end;

procedure TfrmViewPDF.SetAN(const Value: string);
  begin
    FAN := Value;
  end;

{  procedure TfrmViewPDF.SetAssignDate(const Value: TDateTime);
  begin
    FAssignDate := Value;
  end;}

{  procedure TfrmViewPDF.SetAssignNo(const Value: Integer);
  begin
    FAssignNo := Value;
  end;}

  procedure TfrmViewPDF.SetCompanyCode(const Value: string);
  begin
    FCompanyCode := Value;
  end;

  procedure TfrmViewPDF.SetFirstLoadEnableVisitDate(const Value: boolean);
begin
  FFirstLoadEnableVisitDate := Value;
end;

procedure TfrmViewPDF.SetHN(const Value: string);
  begin
    FHN := Value;
  end;

  procedure TfrmViewPDF.SetItemIndex(const Value: Integer);
  begin
    FItemIndex := Value;
  end;

  procedure TfrmViewPDF.SetItemIndexs(const Value: TList<TItemIndex>);
  begin
    FItemIndexs := Value;
  end;

  procedure TfrmViewPDF.SetLocalHN(const Value: string);
  begin
    FLocalHN := Value;

  end;

  procedure TfrmViewPDF.SetPage(const Value: Integer);
  begin
    FPage := Value;
  end;

  procedure TfrmViewPDF.SetPageIndex(const Value: Integer);
  begin
    FPageIndex := Value;
  end;

{  procedure TfrmViewPDF.SetPDFPageItemIndexs
    (const Value: TList<TPDFPageItemIndex>);
  begin
    FPDFPageItemIndexs := Value;
  end;}

procedure TfrmViewPDF.SetProcressingGetHN(const Value: boolean);
begin
  FProcressingGetHN := Value;
end;

procedure TfrmViewPDF.SetSelectItemIndex(const Value: TItemIndex);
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
end;

{procedure TfrmViewPDF.SetShowItemIndex(const Value: TPDFPageItemIndex);
begin
  FShowItemIndex := Value;
end;}

procedure TfrmViewPDF.SetURL(const Value: string);
  begin
    FURL := Value;
  end;

  {procedure TfrmViewPDF.SetVisitDate(const Value: TDateTime);
  begin
    FVisitDate := Value;
  end;}

procedure TfrmViewPDF.SetVisitDate(const Value: TDateTime);
begin
  FVisitDate := Value;
end;

procedure TfrmViewPDF.SetVisitDates(const Value: TList<TVisitDate>);
  begin
    FVisitDates := Value;
  end;

  procedure TfrmViewPDF.SetVisitNo(const Value: Integer);
begin

end;

{procedure TfrmViewPDF.SetVisitNo(const Value: Integer);
  begin
    FVisitNo := Value;
  end;}

  procedure TfrmViewPDF.tbPrintClick(Sender: TObject);
  begin
    PdfView.CommandEx(COMPDF_PrintDialog, 0);
  end;

  procedure TfrmViewPDF.tbRotateClick(Sender: TObject);
  begin
    PdfView.CommandStrEx(COMPDF_RotatePage, 'selected', Cardinal(-90));
  end;

  procedure TfrmViewPDF.tbScreenshotClick(Sender: TObject);
  begin
    // FSaveToClip := true;
    PdfView.CommandEx(COMPDF_SelectMode, 2);
  end;

  procedure TfrmViewPDF.tbSearchClick(Sender: TObject);
  var
    p: Integer;
  begin
    { Screen.Cursor := crHourGlass;
      p := PdfView.FindText(FindText.Text, true, LastFind = FindText.Text, true,
      true);
      Screen.Cursor := crDefault;
      if p < 0 then
      ShowMessage('Text not found.');
      LastFind := FindText.Text; }
  end;

  procedure TfrmViewPDF.tbSelectModeClick(Sender: TObject);
  begin
    { if PdfView.CommandEx(COMPDF_SelectMode, 1000) = 1 then
      PdfView.CommandEx(COMPDF_SelectMode, 0)
      else
      PdfView.CommandEx(COMPDF_SelectMode, 1);
      tbSelectMode.Down := PdfView.CommandEx(COMPDF_SelectMode, 1000) = 1; }
  end;

  procedure TfrmViewPDF.tbZoomToolClick(Sender: TObject);
  begin
    FSelectZoomRect := True;
    PdfView.CommandEx(COMPDF_SelectMode, 2);
  end;

  procedure TfrmViewPDF.ToolButton10Click(Sender: TObject);
  begin
    PdfView.Command(COMPDF_ZoomIn);
    UpdateStatus;
  end;

  procedure TfrmViewPDF.ToolButton11Click(Sender: TObject);
  begin
    PdfView.Command(COMPDF_ZoomFullWidth);
    UpdateStatus;
  end;

  procedure TfrmViewPDF.ToolButton12Click(Sender: TObject);
  begin
    PdfView.Command(COMPDF_ZoomFullPage);
    UpdateStatus;
  end;

  procedure TfrmViewPDF.ToolButton13Click(Sender: TObject);
  begin
    PdfView.Command(COMPDF_ZoomTwoPages);
    UpdateStatus;
  end;

  procedure TfrmViewPDF.ToolButton14Click(Sender: TObject);
  begin
    PdfView.CommandEx(COMPDF_ShowNavigation, 2); // 0=off, 1=on, 2=toggle // was: COMPDF_ShowBookmarks, 2);
  end;

  procedure TfrmViewPDF.ToolButton15Click(Sender: TObject);
  begin
    PdfView.Command(COMPDF_ZoomThumbs);
    UpdateStatus;
  end;

  procedure TfrmViewPDF.UpdateStatus;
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

    n := PdfView.Command(49);
    if n < 1 then
      PercentLabel.Caption := '  %'
    else
      PercentLabel.Caption := inttostr(n) + '%'; // COMPDF_ZoomGetCurrent
  end;

{procedure TfrmViewPDF.WMActiveWindow(var msg: TWMActiveWindow);
begin
  if msg.P1=1 then
  begin
    WindowState := wsMaximized;
    FormStyle := fsStayOnTop;
    Show;
  end
  else
  begin
    FormStyle := fsNormal;
    WindowState := wsMinimized;
    Hide;
  end;
end;

procedure TfrmViewPDF.WMHNInformation(var msg: TWMHNInformation);
begin
  if not ProcressingGetHN then
    exit;
  ProcressingGetHN := false;
  try
    ActiveStatus := msg.P2;
    eLHN.Text := inttostr(msg.P1);
    if aSearch.Enabled then
      aSearch.Execute
    else
    begin
      aClear.Execute;
      aSearch.Execute;
    end;
    WindowState := wsMaximized;
    FormStyle := fsStayOnTop;
    Show;
  finally
    ProcressingGetHN := true;
  end;
end;
}
procedure TfrmViewPDF.WMText(var msg: TWMGetText);
begin
  //label1.Caption := msg.Text;
end;

procedure TfrmViewPDF.ToolButton8Click(Sender: TObject);
  begin
    PdfView.Command(COMPDF_ZoomOut);
    UpdateStatus;
  end;

  procedure TfrmViewPDF.ToolButton9Click(Sender: TObject);
  begin
    PdfView.Command(COMPDF_Zoom100);
    UpdateStatus;
  end;

initialization
  dxInitializeGDIPlus;
finalization
  dxFinalizeGDIPlus;

end.
