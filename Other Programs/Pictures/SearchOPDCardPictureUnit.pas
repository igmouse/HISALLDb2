unit SearchOPDCardPictureUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxPC, EnImgScr,
  dxSkinsdxStatusBarPainter, dxStatusBar, cxContainer, cxEdit, cxTextEdit,
  InformationAssignUnit, Character,
  ExtCtrls, Menus, cxButtons, msxml, superobject, EnJpgGr, IdBaseComponent,
  IdCoder, IdCoder3to4, IdCoderMIME, DBXJSON, ComCtrls,
  jsonparser, EnDiGrph, EnPngGr, EnTransf, EnTifGr, dxSkinsForm,
  cxPropertiesStore, cxLabel, Buttons, cxMaskEdit, cxSpinEdit, cxProgressBar,
  ImgList, RzBorder, cxDropDownEdit;

type
  // PForm = ^TForm; 
  TFrmSearchOPDCardPicture = class(TForm)
    lbThumnail: TListBox;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    isbShow: TImageScrollBox;
    sbStatus: TdxStatusBar;
    Panel1: TPanel;
    Panel2: TPanel;
    spZoom100: TSpeedButton;
    spZoom200: TSpeedButton;
    spZoom300: TSpeedButton;
    spZoom400: TSpeedButton;
    seZoom: TcxSpinEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    sbStatusContainer1: TdxStatusBarContainerControl;
    SpeedButton1: TSpeedButton;
    ProgressBar: TcxProgressBar;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    bNext: TSpeedButton;
    SpeedButton2: TSpeedButton;
    ImageList1: TImageList;
    cxImageList1: TcxImageList;
    sbStatusContainer0: TdxStatusBarContainerControl;
    SpeedButton6: TSpeedButton;
    lStatus: TRzLEDDisplay;
    cbTypeId: TcxComboBox;
    procedure lbThumnailDrawItem(Control: TWinControl; Index: Integer;
      Rect: TRect; State: TOwnerDrawState);
    procedure lbThumnailMeasureItem(Control: TWinControl; Index: Integer;
      var Height: Integer);
    procedure Button1Click(Sender: TObject);
    procedure lbThumnailClick(Sender: TObject);
    procedure bNextClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure spZoom100Click(Sender: TObject);
    procedure seZoomPropertiesChange(Sender: TObject);
    procedure isbShowImageClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure isbShowZoomChange(const Sender: TImageScrollBox;
      const Zoom: Single);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
  private
    FOPDCardPictureServer: string;
    FHN: string;
    FTitle: string;
    FPages: Integer;
    FCompanyCode: string;
    FCounts: Integer;

    FDecoderMIME: TIdDecoderMIME;
    FRootValue: TJSONValue;
    FPageAndPages: string;
    FUndoGraphic: TDibGraphic;
    FTypeId: Integer;
    procedure SetHN(const Value: string);
    procedure SetOPDCardPictureServer(const Value: string);
    procedure SetPages(const Value: Integer);
    procedure SetTitle(const Value: string);
    procedure SetCompanyCode(const Value: string);
    procedure SetCounts(const Value: Integer);
    procedure SetRootValue(const Value: TJSONValue);
    procedure SetPageAndPages(const Value: string);
    procedure SetTypeId(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    class function XStripNonJson(s: string): string;
    procedure GetBigImage(id: integer);
    procedure GetOPDCardThumbnailViewer;
    procedure ThumbnailShow;
    procedure Rotate(r: integer);
    procedure OnProgress(const Sender : TObject; const PercentProgress : Byte);
    function RecordCountByHN(CompanyCode, HN: string): Integer;
    function ImageBigsize(id: Integer): TDibGraphic;
    property OPDCardPictureServer: string read FOPDCardPictureServer write
      SetOPDCardPictureServer;
    property RootValue: TJSONValue read FRootValue write SetRootValue;
    property Title: string read FTitle write SetTitle;
    property HN: string read FHN write SetHN;
    property Pages: Integer read FPages write SetPages;
    property TypeId: Integer read FTypeId write SetTypeId;
    property Counts: Integer read FCounts write SetCounts;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property PageAndPages: string read FPageAndPages write SetPageAndPages;
  end;

procedure ShowSearchOPDCardPicture(OPDCardPictureServer, TypeId, DefaultTypeId, Title, CompanyCode,
  HN: PAnsiChar; Counts: Integer); export;

implementation

{$R *.dfm}

procedure ShowSearchOPDCardPicture(OPDCardPictureServer, TypeId, DefaultTypeId, Title, CompanyCode,
  HN: PAnsiChar; Counts: Integer);
var
  FrmSearchOPDCardPicture: TFrmSearchOPDCardPicture;
  S: String;
  P1: TJsonString;
  RootValue: TJSONValue;
  aCount, i, j: integer;
  p: TJSONPair;
  ss: TJSONObject;
begin
  FrmSearchOPDCardPicture := TFrmSearchOPDCardPicture.Create(nil);
  try
    S := FrmSearchOPDCardPicture.XStripNonJson(string(StrPas(TypeId)));
    //S := string(StrPas(TypeId));
    //RootValue := TJSONObject.ParseJSONValue(BytesOf(s), 0);
    RootValue := TJSONObject.ParseJSONValue(BytesOf(s), 0);
    try
      aCount := TJSONObject(RootValue).Size;
      FrmSearchOPDCardPicture.cbTypeId.Properties.BeginUpdate;
      for i := 0 to aCount - 1 do
      begin
        p := TJSONObject(RootValue).Get(i);
        FrmSearchOPDCardPicture.cbTypeId.Properties.Items.AddObject(p.JsonValue.Value, p.JsonString);
      end;
    finally
      FrmSearchOPDCardPicture.cbTypeId.Properties.EndUpdate();
    end;
    FrmSearchOPDCardPicture.Title := string(StrPas(Title));
    FrmSearchOPDCardPicture.Pages := 1;
    FrmSearchOPDCardPicture.HN := string(StrPas(HN));
    FrmSearchOPDCardPicture.CompanyCode := string(StrPas(CompanyCode));
    FrmSearchOPDCardPicture.Counts := Counts;
    FrmSearchOPDCardPicture.OPDCardPictureServer := string
      (StrPas(OPDCardPictureServer)); ;
    FrmSearchOPDCardPicture.GetOPDCardThumbnailViewer;
    FrmSearchOPDCardPicture.ShowModal;
  finally
    FrmSearchOPDCardPicture.Free;
  end;
end;

{ TFrmSearchOPDCardPicture }


procedure TFrmSearchOPDCardPicture.OnProgress(const Sender : TObject; const PercentProgress : Byte);
begin
  if (PercentProgress < 100) then
  begin
    ProgressBar.Position := PercentProgress;
    if SpeedButton1.Enabled then
    begin
      SpeedButton1.Enabled := false;
      SpeedButton3.Enabled := false;
      SpeedButton4.Enabled := false;
    end;
    Application.ProcessMessages;
  end
  else
  begin
    ProgressBar.Position := 0;
    SpeedButton1.Enabled := true;
    SpeedButton3.Enabled := true;
    SpeedButton4.Enabled := true;
  end;
end;

class function TFrmSearchOPDCardPicture.XStripNonJson(s: string): string;
var ch: char; inString: boolean;
begin
  Result := '';
  inString := false;
  for ch in s do
  begin
    if ch = '"' then
      inString := not inString;
    if TCharacter.IsWhiteSpace(ch) and not inString then
      continue;
    Result := Result + ch;
  end;
end;

procedure TFrmSearchOPDCardPicture.Button1Click(Sender: TObject);
begin
  GetOPDCardThumbnailViewer;
end;

procedure TFrmSearchOPDCardPicture.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  Info : TInformationAssign;
  i: integer;
begin
  for I := 0 to lbThumnail.Count - 1 do
  begin
    Info := TInformationAssign(lbThumnail.Items.Objects[i]);
    if Info.Thumbnail<>nil then
      Info.Thumbnail.Free;
    if Info.PictureShow<>nil then
      Info.PictureShow.Free;
    Info.Free;
  end;
  lbThumnail.Clear;
  FUndoGraphic.Free;
end;

procedure TFrmSearchOPDCardPicture.FormCreate(Sender: TObject);
begin
  FDecoderMIME := TIdDecoderMIME.Create(self);
  isbShow.Centered := true;
  FUndoGraphic := TDibGraphic.Create;
  //dxSkinController1.SkinName := 'MoneyTwins';
end;

procedure TFrmSearchOPDCardPicture.FormShow(Sender: TObject);
begin
  if lbThumnail.Items.Count=0 then
    exit;
  lbThumnail.ItemIndex := 0;
  GetBigImage(TInformationAssign(lbThumnail.Items.Objects[lbThumnail.ItemIndex]).id);
  isbShow.ZoomMode := TZoomMode.zmFitToPage;
end;

procedure TFrmSearchOPDCardPicture.ThumbnailShow;
var
  i, j, ii, jj, aCount: Integer;
  s: string;
  p: TJSONPair;
  ss: TJSONObject;
  Info: TInformationAssign;
  C: Char;
  bp: array of Byte;
  us: TMemoryStream;
begin
  lbThumnail.Items.BeginUpdate;
  if (RootValue <> nil) then
  begin
    us := TMemoryStream.Create;
    try
      aCount := TJSONObject(RootValue).Size;
      for i := 0 to aCount - 1 do
      begin
        p := TJSONObject(RootValue).Get(i);
        ss := TJSONObject.ParseJSONValue(BytesOf(p.ToString), 0) as TJSONObject;
        Info := TInformationAssign.Create;
        for j := 0 to ss.Size - 1 do
        begin
          p := ss.Get(j);
          if LowerCase(p.JsonString.Value) = 'id' then
            Info.id := strtoint(p.JsonValue.Value);
          if LowerCase(p.JsonString.Value) = 'visitdate' then
            if trim(p.JsonValue.Value)<>'' then
              Info.VisitDate := JsonStringToDateTime(p.JsonValue.Value);
          if LowerCase(p.JsonString.Value) = 'assigndate' then
            if trim(p.JsonValue.Value)<>'' then
              Info.AssignDate := JsonStringToDateTime(p.JsonValue.Value);
          if LowerCase(p.JsonString.Value) = 'assignno' then
            if trim(p.JsonValue.Value)<>'' then
              Info.AssignNo := strtoint(p.JsonValue.Value);
          if LowerCase(p.JsonString.Value) = 'visitno' then
            if trim(p.JsonValue.Value)<>'' then
              Info.VisitNo := strtoint(p.JsonValue.Value);
          if LowerCase(p.JsonString.Value) = 'mimetype' then
            Info.MimeType := p.JsonValue.Value;
          if LowerCase(p.JsonString.Value) = 'data' then
          begin
            s := FDecoderMIME.DecodeString(p.JsonValue.Value);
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
            Info.Thumbnail.LoadFromStream(us);
          end;
        end;
        lbThumnail.Items.AddObject(inttostr(Info.Thumbnail.Height + 60), Info);
      end;
    finally
      us.Free;
    end;
  end;
  lbThumnail.Items.EndUpdate;
end;

function TFrmSearchOPDCardPicture.ImageBigsize(id: Integer): TDibGraphic;
var
  Info: TInformationAssign;
  req: IXMLHttpRequest;
  s: String;
  bp: array of Byte;
  us: TMemoryStream;
  i, j: Integer;
  Tif: TTiffGraphic;
  Jpg: TJpegGraphic;
  Png: TPngGraphic;
  mime: string;
  p: TJSONPair;
  C: Char;
begin
  Info := TInformationAssign(lbThumnail.Items.Objects[lbThumnail.ItemIndex]);
  //Info := TInformationAssign(lbThumnail.Items.Objects[id]);
  if Info.PictureShow <> nil then
  begin
    result := Info.PictureShow;
    exit;
  end;
  us := TMemoryStream.Create;
  req := CoXMLHTTP.Create;
  result := nil;
  try
    req.open('GET', OPDCardPictureServer +
        '/DocumentService/api/Document/GetMediaById?companyCode=' +
        CompanyCode + '&id=' + inttostr(id), false, EmptyParam,
      EmptyParam);
    req.send(EmptyParam);
    RootValue := TJSONObject.ParseJSONValue(BytesOf(req.responseText), 0);
    p := TJSONObject(RootValue).Get(5);
    mime := p.JsonValue.Value;
    p := TJSONObject(RootValue).Get(6);
    s := FDecoderMIME.DecodeString(p.JsonValue.Value);
    i := Length(s);
    j := i;
    SetLength(bp, i);
    i := 0;
    for C in s do
    begin
      bp[i] := Byte(C);
      i := i + 1;
    end;
    us.Clear;
    us.Position := 0;
    us.Write(bp[0], j);
    us.Position := 0;
    if mime = 'image/tiff' then
    begin
      Tif := TTiffGraphic.Create;
      Tif.LoadFromStream(us);
      Info.PictureShow := Tif;
      result := Tif;
    end
    else if mime = 'image/jpeg' then
    begin
      Jpg := TJpegGraphic.Create;
      Jpg.LoadFromStream(us);
      Info.PictureShow := Jpg;
      result := Jpg;
    end
    else if mime = 'image/png' then
    begin
      Png := TPngGraphic.Create;
      Png.LoadFromStream(us);
      Info.PictureShow := Png;
      result := Png;
    end
    finally
      us.Free;
    end;
  end;

procedure TFrmSearchOPDCardPicture.isbShowImageClick(Sender: TObject);
begin
  if not seZoom.Focused then
    seZoom.SetFocus;
end;

procedure TFrmSearchOPDCardPicture.isbShowZoomChange(
  const Sender: TImageScrollBox; const Zoom: Single);
begin
  seZoom.Value := int(Zoom);
end;

procedure TFrmSearchOPDCardPicture.bNextClick(Sender: TObject);
begin
  Pages := Pages + 1;
  GetOPDCardThumbnailViewer;
end;

procedure TFrmSearchOPDCardPicture.GetBigImage(id: integer);
var
  dib: TDibGraphic;
begin
  dib := ImageBigsize(id);
  isbShow.Graphic := dib;
end;

procedure TFrmSearchOPDCardPicture.GetOPDCardThumbnailViewer;
  var
    req: IXMLHttpRequest;
    S: string;
  begin
    try
      req := CoXMLHTTP.Create;
      req.open('GET', OPDCardPictureServer +
          '/DocumentService/api/Document/GetThumbnailByFetchRecordPage?companyCode='
          + CompanyCode + '&hospitalNumber=' + HN + '&TypeId=1&page=' + inttostr(Pages)
          + '&counts=' + inttostr(Counts), false, EmptyParam, EmptyParam);
      req.send(EmptyParam);
      s := XStripNonJson(req.responseText);
      RootValue := TJSONObject.ParseJSONValue(BytesOf(s), 0);
      ThumbnailShow;
      PageAndPages :=  FormatFloat('#,##0',
        lbThumnail.Items.Count) + '/' + FormatFloat('#,##0',
        RecordCountByHN(CompanyCode, HN));
    finally

    end;
  end;

  procedure TFrmSearchOPDCardPicture.lbThumnailClick(Sender: TObject);
  begin
    GetBigImage(TInformationAssign(lbThumnail.Items.Objects[lbThumnail.ItemIndex]).id);
  end;

  procedure TFrmSearchOPDCardPicture.lbThumnailDrawItem(Control: TWinControl;
    Index: Integer; Rect: TRect; State: TOwnerDrawState);
  var
    XCanvas: TCanvas;
    XControl: TListBox;
    Info: TInformationAssign;
    R, ImageRect, TXTRect: TRect;
    h: Integer;
    TextFormat: TTextFormat;
    s: string;
  begin
    XControl := TListBox(Control);
    XCanvas := TListBox(Control).Canvas;
    Info := TInformationAssign(XControl.Items.Objects[Index]);
    R := Rect;
    if (odFocused in State) or (odSelected in State) then
    begin
      XCanvas.Brush.Color := clWebOrange; // clSkyBlue; 
    end
    else
    begin
      XCanvas.Brush.Color := clGradientInactiveCaption;
    end;
    XCanvas.FillRect(R);
    if ((Rect.Right - Rect.Left) >= Info.Thumbnail.Width) and
      ((Rect.Bottom - Rect.Top) >= Info.Thumbnail.Height) then
    begin
      Windows.InflateRect(R, -2, -2);
      if odFocused in State then
        XCanvas.Pen.Color := clHotLight
      else
        XCanvas.Pen.Color := clHighlight;
      XCanvas.Pen.Width := 2;
      XCanvas.RoundRect(R, 0, 15);
      ImageRect := Classes.Rect(0, 0, Info.Thumbnail.Width,
        Info.Thumbnail.Height);
      Windows.OffsetRect(ImageRect,
        ((Rect.Right - Rect.Left) - Info.Thumbnail.Width) div 2,
        Rect.Top + 10);
      R := ImageRect;
      XCanvas.Pen.Width := 2;
      Windows.InflateRect(R, 1, 1);
      XCanvas.Pen.Color := clWebLightYellow;
      XCanvas.Rectangle(R);
      if odFocused in State then
        XCanvas.Pen.Color := clHotLight
      else
        XCanvas.Pen.Color := clHighlight;

      XCanvas.StretchDraw(ImageRect, Info.Thumbnail);
      h := XCanvas.TextHeight('A');
      XCanvas.MoveTo(5, ImageRect.Bottom + 5);
      XCanvas.LineTo(Rect.Right - 7, ImageRect.Bottom + 5);
      TXTRect := Classes.Rect(5, ImageRect.Bottom + 7, Rect.Right - 7,
        ImageRect.Bottom + 7 + (h * 2));

      Windows.OffsetRect(TXTRect, 0, 5);
      XCanvas.Font.Color := clBlack;
      XCanvas.Font.Style := [fsBold];
      if Info.VisitNo>0 then
      begin
        TextFormat := [TTextFormats.tfCenter, TTextFormats.tfVerticalCenter,
          TTextFormats.tfWordBreak];
        s := 'Visit No. ' + FormatFloat('#,##0', Info.VisitNo)
          + ' - ' + FormatDateTime('dd/mm/yyyy', Info.VisitDate);
        XCanvas.TextRect(TXTRect, s, TextFormat);

        Windows.OffsetRect(TXTRect, 0, round(h * 1.2));
        s := 'Assign No. ' + FormatFloat('#,##0', Info.AssignNo)
          + ' - ' + FormatDateTime('dd/mm/yyyy', Info.AssignDate);
        XCanvas.TextRect(TXTRect, s, TextFormat);
      end;

      { if Info.ButtonSelect1=nil then
        begin
        Info.ButtonSelect1 := TSpeedButton.Create(Control);
        Info.ButtonSelect1.Parent := Control;
        end;
        if Info.ButtonSelect2=nil then
        begin
        Info.ButtonSelect2 := TSpeedButton.Create(Control);
        Info.ButtonSelect2.Parent := Control;
        end;
        Info.ButtonSelect1.BoundsRect := TXTRect;
        Info.ButtonSelect2.BoundsRect := TXTRect; }
      // Info.ButtonSelect2.Refresh; 
      // Info.ButtonSelect1.Refresh; 

      { if odFocused in State then
        XCanvas.Pen.Color := clHotLight
        else
        XCanvas.Pen.Color := clHighlight; }

      { Windows.GetCursorPos(P);
        Windows.ScreenToClient(Control.Handle, P);
        if Windows.PtInRect(TXTRect, P) then
        begin
        XCanvas.Brush.Color := clWebDarkSalmon;
        end
        else
        begin
        XCanvas.Brush.Color := clSkyBlue;
        end;

        XCanvas.Ellipse(TXTRect); }
      // Windows.PtInRect() 
      { B := TSpeedButton.Create(Control);
        B.Parent := Control;
        B.Top := TXTRect.Top;
        B.Left := TXTRect.Left; }
      // B.Show; 

      // XCanvas.TextOut(10, R.Bottom + 10, 'Visit No. '+FormatFloat('#,##0', Info.VisitNo) +'  Visit Date '+ FormatDateTime('dd/mm/yyyy', Info.VisitDate)); 
      // XCanvas.TextRect(; 
      // XCanvas.TextOut(10, R.Bottom + (H*2) + 5, 'Assign No. '+FormatFloat('#,##0', Info.AssignNo) +'  Assign Date '+ FormatDateTime('dd/mm/yyyy', Info.AssignDate)); 
      // Windows.OffsetRect(R, ((Rect.Right-R.Left)-Info.Thumbnail.Width) div 2, ((Rect.Bottom-R.Top)-Info.Thumbnail.Height) div 2); 

      // InflateRect(R, Info.Thumbnail.Width-(Rect.Right-R.Left), Info.Thumbnail.Height-(Rect.Bottom-R.Top)); 
    end
    else
    begin
      if ((Rect.Right - Rect.Left) < Info.Thumbnail.Width) then
      begin

      end;
    end;
  end;

  procedure TFrmSearchOPDCardPicture.lbThumnailMeasureItem
    (Control: TWinControl; Index: Integer; var Height: Integer);
  var
    XControl: TListBox;
  begin
    XControl := TListBox(Control);
    Height := strtoint(XControl.Items[Index]);
  end;

  function TFrmSearchOPDCardPicture.RecordCountByHN(CompanyCode, HN: string)
    : Integer;
  var
    req: IXMLHttpRequest;
  begin
    try
      req := CoXMLHTTP.Create;
      req.open('GET', OPDCardPictureServer +
          '/DocumentService/api/Document/GetThumbnailReturnCount?companyCode='
          + CompanyCode + '&hospitalNumber=' + HN+'&typeId=1', false, EmptyParam,
        EmptyParam);
      req.send(EmptyParam);
      result := strtoint(req.responseText);
    finally

    end;
  end;

procedure TFrmSearchOPDCardPicture.Rotate(r: integer);
var
  Transform : TRotateTransform;
begin
  FUndoGraphic.Assign(isbShow.Graphic);
  Transform := TRotateTransform.Create;
  try
    Transform.OnProgress      := Self.OnProgress;
    Transform.Angle           := r;
    Transform.ApplyOnDest(FUndoGraphic, isbShow.Graphic);
  finally
    Transform.Free;
  end;
  isbShow.Redraw(True);
end;

procedure TFrmSearchOPDCardPicture.SetCompanyCode(const Value: string);
  begin
    FCompanyCode := Value;
  end;

  procedure TFrmSearchOPDCardPicture.SetCounts(const Value: Integer);
  begin
    FCounts := Value;
  end;

  procedure TFrmSearchOPDCardPicture.SetHN(const Value: string);
  begin
    FHN := Value;
  end;

  procedure TFrmSearchOPDCardPicture.SetOPDCardPictureServer
    (const Value: string);
  begin
    FOPDCardPictureServer := Value;
  end;

procedure TFrmSearchOPDCardPicture.SetPageAndPages(const Value: string);
begin
  FPageAndPages := Value;
  lStatus.Caption := FPageAndPages;
end;

procedure TFrmSearchOPDCardPicture.SetPages(const Value: Integer);
  begin
    FPages := Value;
  end;

procedure TFrmSearchOPDCardPicture.SetRootValue(const Value: TJSONValue);
begin
  FRootValue := Value;
end;

procedure TFrmSearchOPDCardPicture.SetTitle(const Value: string);
  begin
    FTitle := Value;
    Caption := FTitle;
  end;

procedure TFrmSearchOPDCardPicture.SetTypeId(const Value: Integer);
begin
  FTypeId := Value;
end;

procedure TFrmSearchOPDCardPicture.seZoomPropertiesChange(Sender: TObject);
begin
  try
    isbShow.ZoomPercent :=  TcxSpinEdit(Sender).Value;
    if (isbShow.ZoomPercent>=0) and (isbShow.ZoomPercent<=100) then
    begin
      spZoom100.OnClick := nil;
      spZoom100.Down := true;
      spZoom100.OnClick := spZoom100Click;
    end;
    if (isbShow.ZoomPercent>100) and (isbShow.ZoomPercent<=200) then
    begin
      spZoom200.OnClick := nil;
      spZoom200.Down := true;
      spZoom200.OnClick := spZoom100Click;
    end;
    if (isbShow.ZoomPercent>200) and (isbShow.ZoomPercent<=300) then
    begin
      spZoom300.OnClick := nil;
      spZoom300.Down := true;
      spZoom300.OnClick := spZoom100Click;
    end;
    if (isbShow.ZoomPercent>300) and (isbShow.ZoomPercent<=400) then
    begin
      spZoom400.OnClick := nil;
      spZoom400.Down := true;
      spZoom400.OnClick := spZoom100Click;
    end;
  except

  end;
end;

procedure TFrmSearchOPDCardPicture.SpeedButton1Click(Sender: TObject);
begin
  Rotate(TComponent(Sender).Tag);
end;

procedure TFrmSearchOPDCardPicture.SpeedButton2Click(Sender: TObject);
begin
  isbShow.ZoomMode := TZoomMode.zmFitToPage;
end;

procedure TFrmSearchOPDCardPicture.SpeedButton5Click(Sender: TObject);
begin
  isbShow.ZoomMode := TZoomMode.zmFullPage;
end;

procedure TFrmSearchOPDCardPicture.SpeedButton6Click(Sender: TObject);
begin
  isbShow.ZoomMode := TZoomMode.zmOriginalSize;
end;

procedure TFrmSearchOPDCardPicture.spZoom100Click(Sender: TObject);
begin
  isbShow.ZoomPercent := TComponent(Sender).Tag;
  seZoom.Value := isbShow.ZoomPercent;
end;

end.
