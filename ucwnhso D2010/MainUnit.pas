unit MainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms, Dialogs, ExtCtrls, StdCtrls,
  InvokeRegistry, Rio, SOAPHTTPClient, Mask, { dxGDIPlusClasses, }
  ComCtrls, sSkinManager, sPanel, sGroupBox, sLabel, sEdit, sStatusBar,
  sButton, {frxClass,} MD_PCSC, MD_PCSCDef, MD_Tools, JPEG, sCheckBox,
  sSkinProvider, OleCtrls, SHDocVw, DB, DBClient, sPageControl, MSHTML, XMLIntf, Printers,
  frxClass, ppPrnabl, ppClass, ppCtrls, ppBands, ppCache, ppDesignLayer,
  ppParameter, ppComm, ppRelatv, ppProd, ppReport, acPNG, activex, MConnect,
  SConnect, UTTesseract;

type
  TWBPosition = (wbPosBottom, wbPosTop, wbPosRight);

type
  SmartCardResultRecord = record
    CID: string;
  end;

type
  TFrmMain = class(TForm)
    sPageControl1: TsPageControl;
    sTabSheet1: TsTabSheet;
    sTabSheet2: TsTabSheet;
    sPanel2: TsPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label20: TLabel;
    BtSearch: TButton;
    BtClear: TButton;
    BtPrint: TButton;
    TxtPid: TEdit;
    TxtSearchCID: TMaskEdit;
    TxtToken: TEdit;
    sStatusBar1: TsStatusBar;
    GroupBox1: TsGroupBox;
    Label3: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    TxtTitle: TEdit;
    TxtFirstname: TEdit;
    TxtLastname: TEdit;
    TxtSex: TEdit;
    TxtBirthdate: TEdit;
    TxtNation: TEdit;
    TxtMoo: TEdit;
    TxtAmphur: TEdit;
    TxtProvince: TEdit;
    TxtTumbon: TEdit;
    TxtCID: TEdit;
    GroupBox2: TsGroupBox;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    Label17: TLabel;
    Label19: TLabel;
    Label21: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Image1: TImage;
    TxtCardid: TEdit;
    Txtstartdate: TEdit;
    Txtmaininsclcode: TEdit;
    Txtmaininsclname: TEdit;
    Txtsubinscl: TEdit;
    Txtsubinsclname: TEdit;
    TxtHMain: TEdit;
    TxtHName: TEdit;
    TxtHSub: TEdit;
    TxtHSubname: TEdit;
    TxtExpdate: TEdit;
    TxtPurchaseprovince: TEdit;
    TxtPurchaseprovince_name: TEdit;
    TxtMastercup_id: TEdit;
    TxtHmain_op: TEdit;
    TxtHmain_op_name: TEdit;
    TxtPaid_model: TEdit;
    TxtCount_select: TEdit;
    ImageProgressBar: TProgressBar;
    sCheckBox1: TsCheckBox;
    ReaderListBox: TListBox;
    LogMemo: TMemo;
    ReadButton: TButton;
    DisconnectButton: TButton;
    ConnectSharedButton: TButton;
    HTTPRIO1: THTTPRIO;
    frxReport1: TfrxReport;
    sSkinManager1: TsSkinManager;
    sSkinProvider1: TsSkinProvider;
    CDS: TClientDataSet;
    Panel1: TPanel;
    Label22: TLabel;
    b_getdata: TButton;
    b_checkdata: TButton;
    Edit1: TEdit;
    b_load: TButton;
    Panel2: TPanel;
    WebBrowser1: TWebBrowser;
    Button1: TButton;
    Image2: TImage;
    Button2: TButton;
    Button3: TButton;
    TxtSTATUS: TEdit;
    ppReport1: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape2: TppShape;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppIDno: TppLabel;
    ppName: TppLabel;
    ppSex: TppLabel;
    ppBirth: TppLabel;
    ppSts: TppLabel;
    ppPrtNow: TppLabel;
    ppLabel2: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    pp1: TppLabel;
    pp2: TppLabel;
    pp3: TppLabel;
    pp4: TppLabel;
    pp5: TppLabel;
    pp6: TppLabel;
    pp7: TppLabel;
    pp8: TppLabel;
    pp9: TppLabel;
    pp10: TppLabel;
    pp11: TppLabel;
    ppLabel14: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppLine4: TppLine;
    ppLine5: TppLine;
    ppLine6: TppLine;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppLine10: TppLine;
    ppLine11: TppLine;
    ppLine12: TppLine;
    ppLine13: TppLine;
    ppLine14: TppLine;
    ppLine15: TppLine;
    ppImage1: TppImage;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppDesignLayers1: TppDesignLayers;
    ppDesignLayer1: TppDesignLayer;
    ppParameterList1: TppParameterList;
    b_step2: TButton;
    b_step3: TButton;
    Button4: TButton;
    Timer1: TTimer;
    Timer2: TTimer;
    ProgressBar1: TProgressBar;
    UniQ1: TClientDataSet;
    SKC: TSocketConnection;
    Button5: TButton;
    img1: TImage;
    TextMemo: TMemo;
    procedure BtSearchClick(Sender: TObject);
    procedure BtClearClick(Sender: TObject);
    procedure TxtSearchCIDKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BtPrintClick(Sender: TObject);
    procedure frxReport1GetValue(const VarName: string; var Value: Variant);
    procedure ReaderListBoxDrawItem(Control: TWinControl; Index: Integer;
      Rect: TRect; State: TOwnerDrawState);
    procedure ReaderListBoxClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure DisconnectButtonClick(Sender: TObject);
    procedure ConnectSharedButtonClick(Sender: TObject);
    procedure ReadButtonClick(Sender: TObject);
    procedure WebBrowser1DocumentComplete(ASender: TObject;
      const pDisp: IDispatch; var URL: OleVariant);
    procedure WebBrowser1NavigateComplete2(ASender: TObject;
      const pDisp: IDispatch; var URL: OleVariant);
    procedure b_loadClick(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure b_checkdataClick(Sender: TObject);
    procedure sPageControl1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure b_getdataClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure b_step2Click(Sender: TObject);
    procedure b_step3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure WebBrowser1ProgressChange(ASender: TObject; Progress,
      ProgressMax: Integer);
    procedure Button5Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Edit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    FPCSC: TPCSC;
    Initialized: boolean;
    TokenPid: string;
    procedure UpdateButtons;
    procedure UpdatePCSCReaderList;
    procedure CardStateChanged(Sender: TObject; ReaderName: string);
    procedure ProcessEvents(Sender: TObject; var Done: boolean);

    procedure ReaderFound(Sender: TObject; ReaderName: string);
    procedure ReaderRemoved(Sender: TObject; ReaderName: string);
    procedure CardInserted(Sender: TObject; ReaderName: string; ATR: TBytes);
    procedure CardRemoved(Sender: TObject; ReaderName: string);
    procedure CardError(Sender: TObject; ReaderName: string);

    procedure AddLogMemo(Msg: string);
    function ErrorToString(ErrorCode: DWORD): string;
    procedure ClickStep(username, password: string);
    procedure Checkdata;
    function GetInnersByClass(const Doc: IDispatch; const classname: string;
      var Lst: TStringList): Integer;
    procedure PrintImage(Image: TImage; ZoomPercent: Integer);
    procedure DrawImage(Canvas: TCanvas; DestRect: TRect; ABitmap: TBitmap);
    procedure GetToken(FTokenFile: string);
    procedure GetInputByName(name, value: string);
    procedure FindText(Text: String);
    procedure GetTokenFromDB;
    procedure SKCOpenSql(sComand: string; Clid: TClientDataSet);

  private
    FCancelled : boolean;
    FTesseract : TTesseract;

    procedure TesseractCancel( sender : TObject );
    procedure TesseractProgress( sender: TObject );
    procedure TesseractTerminate( sender : TObject; text : string );
    procedure TesseractError( sender : TObject; errorCode : cardinal );
    procedure Recaptcha(Sender: TObject);
    procedure Recaptchawithfile(FileName: string);
    procedure CallSetFieldValue(newValue:string);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMain: TFrmMain;

  SmartCardResult: SmartCardResultRecord;
  TCID: string;

  step: Integer;

  CurDispatch: IDispatch;
  GetSSOdata: boolean = False;
  Document: IHTMLDocument2;
  Chkstep3: boolean = False;
  Fromcaption: string;

//  xStep1: boolean = False;
//  xStep2: boolean = False;
//  xStep3: boolean = False;

implementation

{$R *.dfm}

uses UCWSTokenP11, defs, ConvertHex;

function GetImgElementById(const Doc: IDispatch; const id : string): IHTMLImgElement;
var
  Document: IHTMLDocument2;     // IHTMLDocument2 interface of Doc
  Body: IHTMLElement2;          // document body element
  Tags: IHTMLElementCollection; // all tags in document body
  Tag: IHTMLElement;            // a tag in document body
  I: Integer;                   // loops thru tags in document body
begin

  Result :=nil ;
  // Check for valid document: require IHTMLDocument2 interface to it
  if not Supports(Doc, IHTMLDocument2, Document) then
    raise Exception.Create('Invalid HTML document');
  // Check for valid body element: require IHTMLElement2 interface to it
  if not Supports(Document.body, IHTMLElement2, Body) then
    raise Exception.Create('Can''t find <body> element');
  // Get all tags in body element ('*' => any tag name)
  Tags := Body.getElementsByTagName('img');
  // Scan through all tags in body
  for I := 0 to Pred(Tags.length) do
  begin
    // Get reference to a tag
    Tag := Tags.item(I, EmptyParam) as IHTMLElement;
    // Check tag's id and return it if id matches
    if AnsiSameText(Tag.id, id) then
    begin
      Result := Tag as IHTMLImgElement ;
      Break;
    end;
  end;
end;

function TFrmMain.GetInnersByClass(const Doc: IDispatch;
  const classname: string; var Lst: TStringList): Integer;
var
  // Document: IHTMLDocument2;     // IHTMLDocument2 interface of Doc
  Body: IHTMLElement2; // document body element
  Tags: IHTMLElementCollection; // all tags in document body
  Tag: IHTMLElement; // a tag in document body
  I: Integer; // loops thru tags in document body
begin
  Lst.Clear;
  Result := 0;
  // Check for valid document: require IHTMLDocument2 interface to it
  if not Supports(Doc, IHTMLDocument2, Document) then
    raise Exception.Create('Invalid HTML document');
  // Check for valid body element: require IHTMLElement2 interface to it
  if not Supports(Document.Body, IHTMLElement2, Body) then
    raise Exception.Create('Can''t find <body> element');
  // Get all tags in body element ('*' => any tag name)
  Tags := Body.getElementsByTagName('*');
  // Scan through all tags in body
  for I := 0 to Pred(Tags.length) do
  begin
    // Get reference to a tag
    Tag := Tags.item(I, EmptyParam) as IHTMLElement;
    // Check tag's id and return it if id matches
    if AnsiSameText(Tag.classname, classname) then
    begin
      Lst.Add(Tag.innerHTML);
      Inc(Result);
    end;
  end;
end;

function WB_ScrollTo(WB: TWebBrowser; Position: TWBPosition): boolean;
var
  ParentW: OleVariant;
begin
  Result := WB.Document <> nil;
  if Result then
  begin
    ParentW := WB.OleObject.Document.ParentWindow;
    case Position of
      wbPosBottom:
        ParentW.ScrollTo(0, ParentW.Screen.Height);
      wbPosTop:
        ParentW.ScrollTo(0, 0);
      wbPosRight:
        ParentW.ScrollTo(ParentW.Screen.Width, 0);
    end;
  end;
end;

function convertsttodate(s: string): string;
const
  // NumT:array[0..9]of string=('๐','๑','๒','๓','๔','๕','๖','๗','๘','๙');
  MonT: array [1 .. 12] of string = ('มกราคม', 'กุมภาพันธ์', 'มีนาคม',
    'เมษายน', 'พฤษภาคม', 'มิถุนายน', 'กรกฎาคม', 'สิงหาคม', 'กันยายน',
    'ตุลาคม', 'พฤศจิกายน', 'ธันวาคม');
var
  y11, m11, d11: Integer;
begin
  if s <> '' then
  begin
    d11 := StrToInt(Copy(s, 7, 2));
    m11 := StrToInt(Copy(s, 5, 2));
    y11 := StrToInt(Copy(s, 1, 4)); // dd/mm/yyyy
    // s := FormatDateTime('dd/mm/yyyy', StrToDate(s)); //mm/dd/yyyy
    Result := IntToStr(d11) + ' ' + MonT[m11] + ' ' + IntToStr(y11);
  end
  else
    Result := '';
end;

function convertsttodateKS(s: string): string;
const
  // NumT:array[0..9]of string=('๐','๑','๒','๓','๔','๕','๖','๗','๘','๙');
  MonT: array [1 .. 12] of string = ('มกราคม', 'กุมภาพันธ์', 'มีนาคม',
    'เมษายน', 'พฤษภาคม', 'มิถุนายน', 'กรกฎาคม', 'สิงหาคม', 'กันยายน',
    'ตุลาคม', 'พฤศจิกายน', 'ธันวาคม');
var
  y11, m11, d11: Integer;
begin
  if s <> '' then
  begin
    d11 := StrToInt(Copy(s, 7, 2));
    m11 := StrToInt(Copy(s, 5, 2));
    y11 := StrToInt(Copy(s, 1, 4)); // dd/mm/yyyy
    // s := FormatDateTime('dd/mm/yyyy', StrToDate(s)); //mm/dd/yyyy
    Result := IntToStr(d11) + ' ' + MonT[m11] + ' ' + IntToStr(y11+543);
  end
  else
    Result := '';
end;

procedure TFrmMain.DrawImage(Canvas: TCanvas; DestRect: TRect; ABitmap: TBitmap);
var
  Header, Bits: Pointer;
  HeaderSize: DWORD;
  BitsSize: DWORD;
begin
  GetDIBSizes(ABitmap.Handle, HeaderSize, BitsSize);
  Header := AllocMem(HeaderSize);
  Bits := AllocMem(BitsSize);
  try
    GetDIB(ABitmap.Handle, ABitmap.Palette, Header^, Bits^);
    StretchDIBits(Canvas.Handle, DestRect.Left, DestRect.Top,
      DestRect.Right, DestRect.Bottom,
      0, 0, ABitmap.Width, ABitmap.Height, Bits, TBitmapInfo(Header^),
      DIB_RGB_COLORS, SRCCOPY);
  finally
    FreeMem(Header, HeaderSize);
    FreeMem(Bits, BitsSize);
  end;
end;

procedure TFrmMain.PrintImage(Image: TImage; ZoomPercent: Integer);
  // if ZoomPercent=100, Image will be printed across the whole page
var
  relHeight, relWidth: integer;
begin
  Screen.Cursor := crHourglass;
  Printer.BeginDoc;
  with Image.Picture.Bitmap do
  begin
    if ((Width / Height) = (Printer.PageWidth / Printer.PageHeight)) then
    begin
      // Stretch Bitmap to width of PrinterPage
      relWidth := Printer.PageWidth;
      relHeight := MulDiv(Height, Printer.PageWidth, Width);
    end
    else
    begin
      // Stretch Bitmap to height of PrinterPage
      relWidth  := MulDiv(Width, Printer.PageHeight, Height);
      relHeight := Printer.PageHeight;
    end;
    relWidth := Round(relWidth * ZoomPercent / 100);
    relHeight := Round(relHeight * ZoomPercent / 100);
    DrawImage(Printer.Canvas, Rect(0, 0, relWidth, relHeight), Image.Picture.Bitmap);
  end;
  Printer.EndDoc;
  Screen.cursor := crDefault;
end;

procedure TFrmMain.BtPrintClick(Sender: TObject);
var
  tHmain, tHSub, tHmain_op: string;
  _Pic: TfrxPictureView;
begin
  {with frxReport1 do
  begin
    Variables['cid'] := QuotedStr(TxtSearchCID.Text);
    Variables['fname'] := QuotedStr(TxtFirstname.Text);
    Variables['lname'] := QuotedStr(TxtLastname.Text);
    Variables['birthdate'] := QuotedStr(TxtBirthdate.Text);
    Variables['sex'] := QuotedStr(TxtSex.Text);
    Variables['nation'] := QuotedStr(TxtNation.Text);
    Variables['startdate'] := QuotedStr(Txtstartdate.Text);
    Variables['expdate'] := QuotedStr(TxtExpdate.Text);
    Variables['maininscl_name'] := QuotedStr(Txtmaininsclname.Text);
    Variables['subinscl_name'] := QuotedStr(Txtsubinsclname.Text);
    if TxtHMain.Text <> '' then
      tHmain := '(' + TxtHMain.Text + ')';
    Variables['hmain'] := QuotedStr(tHmain);
    Variables['hmain_name'] := QuotedStr(TxtHName.Text);
    if TxtHSub.Text <> '' then
      tHSub := '(' + TxtHSub.Text + ')';
    Variables['hsub'] := QuotedStr(tHSub);
    Variables['hsub_name'] := QuotedStr(TxtHSubname.Text);
    Variables['purchaseprovince_name'] := QuotedStr
      (TxtPurchaseprovince_name.Text);
    Variables['cardid'] := QuotedStr(TxtCardid.Text);
    if TxtHmain_op.Text <> '' then
      tHmain_op := '(' + TxtHmain_op.Text + ')';
    Variables['hmain_op'] := QuotedStr(tHmain_op);
    Variables['hmain_op_name'] := QuotedStr(TxtHmain_op_name.Text);
    Variables['count_select'] := QuotedStr(TxtCount_select.Text);
    Variables['paid_model'] := QuotedStr(TxtPaid_model.Text);

    Variables['ws_date_request'] := QuotedStr(sStatusBar1.Panels[0].Text);
    Variables['wsid'] := QuotedStr(sStatusBar1.Panels[1].Text);
    Variables['wsid_batch'] := QuotedStr(sStatusBar1.Panels[2].Text);
    Variables['ws_status'] := QuotedStr(sStatusBar1.Panels[3].Text);
  end;

  _Pic := TfrxPictureView(frxReport1.FindComponent('repPic'));
  // มีหรือไม่ก็ได้ as TfrxPictureView;
  _Pic.Picture.Assign(nil);
  if (_Pic <> nil) then
  begin
    _Pic.Picture := Image1.Picture;
  end;
  frxReport1.PrintOptions.ShowDialog := False;
  frxReport1.PrepareReport;
  frxReport1.Print;
  // frxReport1.ShowReport;

  _Pic.Picture.Assign(nil);

  BtClear.Click;  }
end;

procedure TFrmMain.BtSearchClick(Sender: TObject);
var
  nhsoD: nhsoDataSetC1;
  SearchCID, SexName: String;
begin
  // try
  // FormCreate(Sender);
  //GetToken('c:\NHSOAuthen\nhso_token.txt');
  GetTokenFromDB;

  SearchCID := '';
  SearchCID := StringReplace(TxtSearchCID.Text, '-', '', [rfReplaceAll]);

  try
    nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID(TokenPid,
      TxtToken.Text, SearchCID);
  Except
    raise Exception.Create(
      'Internet อาจมีปัญหา ไม่สามารถตรวจสอบได้ในขณะนี้ กรุณาลองใหม่');
  end;
  // ShowMessage(nhsoD.ws_status);
  if (nhsoD.ws_status = 'NHSO-00003') then
  begin
    ShowMessage('ไม่มีสิทธิเข้าใช้งาน' + #13 +
        'กรุณา Login ใหม่ด้วยโปรแกรมของ สปสช. ');
    exit;
  end
  else
  begin
    if nhsoD.fname = '' then
    begin
      ShowMessage('ไม่พบข้อมูลตามรหัส 13 หลัก');
      BtClearClick(Sender);
    end
    else
    begin
      // nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID('3340100606981','a6n2zb66ef5225',TxtSearchCID.Text);
      // General Info
      // ShowMessage(nhsoD.count_select.ToString);
      // ShowMessage(nhsoD.paid_model);
      TxtCID.Text := nhsoD.person_id;
      TxtTitle.Text := nhsoD.title_name;
      TxtFirstname.Text := nhsoD.fname;
      TxtLastname.Text := nhsoD.lname;

      try
        TxtBirthdate.Text := trim(Copy(convertsttodate(nhsoD.birthdate), 3,
            length(convertsttodate(nhsoD.birthdate))));
      except

      end;

      TxtSTATUS.Text := nhsoD.status_desc;
      // copy(s[0],1,length(s[0])-3)
      TxtNation.Text := nhsoD.nation;
      if nhsoD.sex = '1' then
        SexName := 'ชาย';
      if nhsoD.sex = '2' then
        SexName := 'หญิง';
      TxtSex.Text := SexName;
      TxtMoo.Text := nhsoD.primary_moo;
      TxtTumbon.Text := nhsoD.primary_tumbon_name;
      TxtAmphur.Text := nhsoD.primary_amphur_name;
      TxtProvince.Text := nhsoD.primary_province_name;

      // Inscl Info
      TxtCardid.Text := nhsoD.cardid;

      try
        Txtstartdate.Text := nhsoD.startdate;
      if nhsoD.expdate = 'NoExp' then
        TxtExpdate.Text := '-'
      else
        TxtExpdate.Text := convertsttodate(nhsoD.expdate);
      // TxtExpdate.Text := nhsoD.expdate;//convertsttodate(nhsoD.expdate);
      except
        TxtExpdate.Text := '-';
      end;

      try
        Txtstartdate.Text := convertsttodate(nhsoD.startdate);
      except

      end;

      Txtmaininsclcode.Text := nhsoD.maininscl;
      Txtmaininsclname.Text := nhsoD.maininscl_name;
      Txtsubinscl.Text := nhsoD.subinscl;
      Txtsubinsclname.Text := nhsoD.subinscl_name;
      TxtHMain.Text := nhsoD.hmain;
      TxtHName.Text := nhsoD.hmain_name;
      TxtHSub.Text := nhsoD.hsub;
      TxtHSubname.Text := nhsoD.hsub_name;
      TxtMastercup_id.Text := nhsoD.mastercup_id;
      TxtPurchaseprovince.Text := nhsoD.purchaseprovince;
      TxtPurchaseprovince_name.Text := nhsoD.purchaseprovince_name;
      TxtHmain_op.Text := nhsoD.hmain_op;
      TxtHmain_op_name.Text := nhsoD.hmain_op_name;
      TxtCount_select.Text := IntToStr(nhsoD.count_select);
      TxtPaid_model.Text := nhsoD.paid_model;

      sStatusBar1.Panels[0].Text := nhsoD.ws_date_request.NativeToXS;
      sStatusBar1.Panels[1].Text := nhsoD.wsid;
      sStatusBar1.Panels[2].Text := nhsoD.wsid_batch;
      sStatusBar1.Panels[3].Text := nhsoD.ws_status; // nhsoD.maininscl_main;
      sStatusBar1.Panels[4].Text := nhsoD.ws_status_desc;
      // BtPrint.SetFocus;
      // BtPrint.Click;
    end;
  end;
  // except
  // ShowMessage('Token Expired');
  // end;
end;

procedure TFrmMain.Button1Click(Sender: TObject);
var
  vaIn, vaOut: OleVariant;
begin
  WebBrowser1.ControlInterface.ExecWB(OLECMDID_PRINTPREVIEW,
    OLECMDEXECOPT_DONTPROMPTUSER, vaIn, vaOut);
end;

procedure TFrmMain.Button2Click(Sender: TObject);
function WindowSnap(windowHandle: HWND; bmp: TBitmap): boolean;
var
  r: TRect;
  user32DLLHandle: THandle;
  printWindowAPI:
  function(sourceHandle: HWND; destinationHandle: HDC; nFlags: UINT): BOOL; stdcall;
  begin
  result := False;
  user32DLLHandle := GetModuleHandle(user32) ;
    if user32DLLHandle <> 0 then
    begin     @
      printWindowAPI := GetProcAddress(user32DLLHandle, 'PrintWindow') ;
      if @printWindowAPI <> nil then
      begin
        GetWindowRect(windowHandle, r) ;
        bmp.Width := r.Right - r.Left;
        bmp.Height := r.Bottom - r.Top;
        bmp.Canvas.Lock;
        try
          result := printWindowAPI(windowHandle, bmp.Canvas.Handle, 0) ;
        finally
          bmp.Canvas.Unlock;
        end;
      end;
    end;
  end;
begin
 WindowSnap(Self.Handle, Image2.Picture.Bitmap) ;
 Image2.Refresh;

   // Print image at 40% zoom:
  PrintImage(Image2, 40);

end;

procedure TFrmMain.Button3Click(Sender: TObject);
begin
  if trim(TxtSearchCID.Text) = '' then
    exit;

  ppIDno.caption := TxtCID.Text;
  ppSex.Caption := 'เพศ '+TxtSex.Text;
  ppName.Caption := 'ชื่อ '+TxtFirstname.Text+' นามสกุล '+TxtLastname.Text;
  ppBirth.Caption := 'เกิด '+TxtBirthdate.Text;
  ppPrtNow.Caption := 'ข้อมูล ณ. วันที่  '+convertsttodateKS(FormatDateTime('yyyymmdd',now))+' เวลา '+FormatDateTime('hh:mm',now);
  ppSts.Caption := 'สถานะบุคล '+TxtSTATUS.Text;
  pp1.Caption := TxtPurchaseprovince_name.Text;
  pp2.Caption := Txtmaininsclname.Text;
  pp3.Caption := Txtsubinsclname.Text;
  pp4.Caption := TxtCardid.Text;
  pp5.Caption := Txtstartdate.Text;
  pp6.Caption := '';
  pp7.Caption := TxtHSubname.Text+'('+TxtHSub.Text+')';
  pp8.Caption := TxtHName.Text+'('+TxtHMain.Text+')';
  pp9.Caption := TxtPaid_model.Text;
  pp10.Caption := TxtCount_select.Text;
  pp11.Caption := TxtHmain_op_name.Text+'('+TxtHmain_op.Text+')';

  ppReport1.DeviceType := 'Screen';
  ppReport1.PrintToDevices;
  ppReport1.Print;
end;

procedure TFrmMain.Button4Click(Sender: TObject);
begin
  FindText('เลขบัตรประชาชน');
end;

procedure TFrmMain.Button5Click(Sender: TObject);
begin
  GetTokenFromDB;
//  GetToken('c:\NHSOAuthen\nhso_token.txt');
end;

procedure TFrmMain.b_step2Click(Sender: TObject);
var
  Documento: OleVariant;
  Elementos: OleVariant;
  I: Integer;
  HTMLDocument3: IHTMLDocument3;
  C: IHTMLElementCollection;
  ix: IHTMLElement;
begin
  GetInputByName('login', '221001501');
  GetInputByName('password', 'emergency');


  HTMLDocument3 := WebBrowser1.Document as IHTMLDocument3;

  C := HTMLDocument3.getElementsByTagName('*');
  for i := 0 to c.length-1 do
  begin
    ix := c.item(i, EmptyParam) as IHTMLElement;
    if ((ix.tagName='BUTTON') and (ix.className='btn btn-primary')) then
    begin
      ix.click;
//
//      b_step3Click(Sender);
    end;
  end;

end;

procedure TFrmMain.b_step3Click(Sender: TObject);
begin
//   WebBrowser1.Navigate('https://www.sso.go.th/esv/hospital/hospital01SelectHospital.do');
   WebBrowser1.Navigate('https://esvh.sso.go.th/esvh/hospital/hospital01SelectHospital.do');

end;

procedure TFrmMain.Checkdata;
var
  Documento: OleVariant;
  Elementos: OleVariant;
  I: Integer;
begin
  if (step < 3) then
    exit;

  GetSSOdata := False;

  Documento := WebBrowser1.Document as IHTMLDocument2;
  for I := 0 to Documento.Body.all.length - 1 do
  begin
    Elementos := Documento.Body.all.item(I);
    if (Elementos.id = 'ssoNo') then
    begin
      WebBrowser1.OleObject.Document.getElementByID('ssoNo').Value := Edit1.Text;
      WebBrowser1.OleObject.Document.getElementByID('searchButton').Click;
    end;
  end;

  GetSSOdata := true;
end;

procedure TFrmMain.b_checkdataClick(Sender: TObject);
begin
  if length(trim(Edit1.Text)) <> 13 then
    raise Exception.Create('เลขที่บัตร ปปช.ต้องมี 13 หลัก');

  Checkdata;

end;

procedure TFrmMain.b_getdataClick(Sender: TObject);
var
  I, j: Integer;
  ovTable: OleVariant;
  s: string;
  ss: string;
  Lst: TStringList;
  LDocument: IXMLDocument;
  LNodeElement, LNode: IXMLNode;
  LAttrValue: string;
label l1;
begin
  try
    Lst := TStringList.Create;
    Lst.Text := trim(Document.Body.innertext);
//    ShowMessage(IntToStr(pos(trim('ไม่พบข้อมูลของ'), Lst.Text)));
//    ShowMessage(copy(lst.Text,pos(trim('บัตรหมดอายุ'), lst.Text)+11,1));
    if (pos(trim('ไม่พบข้อมูลของ'), Lst.Text) > 0)
      or(copy(lst.Text,pos(trim('บัตรหมดอายุ'), lst.Text)+11,1) = '-') then
    begin
      if (MessageDlg('ไม่พบข้อมูลต้องการตรวจสอบสิทธิ สปสช. ต่อหรือไม่', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        sPageControl1.ActivePageIndex := 1;
        sPageControl1Change(Sender);
      end;
    end

    { if pos(trim('จนสิ้นสุดความเป็นผู้ประกันตน'), lst.Text) > 0 then
      SSO_Expdate := 0
      else
      if copy(lst.Text,pos(trim('บัตรหมดอายุ'), lst.Text)+11,1) <> '-' then
      begin
      sDate_exp := copy(lst.Text,pos(trim('บัตรหมดอายุ   '), lst.Text)+11,10);
      Ddate_exp := StrToInt(Copy(sDate_exp,1,2));
      Mdate_exp := StrToInt(Copy(sDate_exp,4,2));
      Ydate_exp := StrToInt(Copy(sDate_exp,7,4));
      SS := FormatDateTime('dd/mm/yyyy', StrToDate(IntToStr(Ddate_exp)+'/'+IntToStr(Mdate_exp)+'/'+IntToStr(Ydate_exp-543))); //mm/dd/yyyy

      SSO_Expdate := StrToDate(SS);
      end
      else
      HospCd := ''; }

    finally
      Lst.Free;
    end;

  end;

procedure TFrmMain.b_loadClick(Sender: TObject);
begin
//   WebBrowser1.Navigate('https://www.sso.go.th/esv/hospital/login.do');
   WebBrowser1.Navigate('https://esvh.sso.go.th/esvh/hospital/login.do');

//    'http://www.sso.go.th/hospital/login.jsp?isHospital=true');

//   xStep1 := true;
//  b_step2Click(Sender);
end;

procedure TFrmMain.ConnectSharedButtonClick(Sender: TObject);
var
  PCSCResult: DWORD;
  PCSCReader: TPCSCReader;
begin
  try
    if ReaderListBox.ItemIndex < 0 then
      exit;
    // ReaderListBox.Selected[0] := True;
    PCSCReader := FPCSC.GetPCSCReader
      (ReaderListBox.Items[ReaderListBox.ItemIndex]);
    if PCSCReader = nil then
      exit;

    PCSCResult := PCSCReader.Connect(SCARD_SHARE_SHARED);
    if PCSCResult = SCARD_S_SUCCESS then
      AddLogMemo('SCardConnect (shared) succeeded.')
    else
      AddLogMemo
        (Format
          ('SCardConnect (shared) failed with error code %s (%s)',
          [IntToHex(PCSCResult, 8), ErrorToString(PCSCResult)]));
  finally
    UpdateButtons;
  end;

end;

procedure TFrmMain.DisconnectButtonClick(Sender: TObject);
var
  PCSCResult: DWORD;
  PCSCReader: TPCSCReader;
begin
  try
    if ReaderListBox.ItemIndex < 0 then
      exit;
    PCSCReader := FPCSC.GetPCSCReader
      (ReaderListBox.Items[ReaderListBox.ItemIndex]);
    if PCSCReader = nil then
      exit;

    PCSCResult := PCSCReader.Disconnect();
    if PCSCResult = SCARD_S_SUCCESS then
      AddLogMemo('SCardDisconnect succeeded.')
    else
      AddLogMemo(Format('SCardDisconnect failed with error code %s (%s)',
          [IntToHex(PCSCResult, 8), ErrorToString(PCSCResult)]));
  finally
    UpdateButtons;
  end;

end;

procedure TFrmMain.CardError(Sender: TObject; ReaderName: string);
begin
  AddLogMemo('Card error in ' + ReaderName);
  BtClear.Click;
end;

procedure TFrmMain.CardInserted(Sender: TObject; ReaderName: string;
  ATR: TBytes);
var
  PCSCReader: TPCSCReader;
begin
  AddLogMemo('Card inserted in ' + ReaderName);
  PCSCReader := TPCSCReader(FPCSC.GetPCSCReader(ReaderName));
  if PCSCReader <> nil then
  begin
    if length(ATR) > 0 then
      AddLogMemo('ATR = ' + BufferToHexString(ATR));
    ReaderListBox.Selected[0] := True;
    UpdateButtons;
    ConnectSharedButton.Click;
    ReadButton.Click;

    if sPageControl1.ActivePageIndex = 1 then
      BtSearch.Click;
    // BtPrint.Click;
  end;

end;

procedure TFrmMain.CardRemoved(Sender: TObject; ReaderName: string);
begin
  AddLogMemo('Card removed from ' + ReaderName);
  if sPageControl1.ActivePageIndex = 1 then
    BtClear.Click
  else
  begin
    Edit1.Text := '';
    Edit1.SetFocus;
  end;
end;

procedure TFrmMain.CardStateChanged(Sender: TObject; ReaderName: string);
var
  CardState: TCardState;
  PCSCReader: TPCSCReader;
  sState: string;
begin
  PCSCReader := TPCSC(Sender).GetPCSCReader(ReaderName);
  if PCSCReader = nil then
    exit;

  CardState := PCSCReader.CardState;
  ReaderName := PCSCReader.ReaderName;
  case CardState of
    csExclusive:
      sState := 'exclusive';
    csShared:
      sState := 'shared';
    csAvailable:
      sState := 'available';
    csBadCard:
      sState := 'bad card';
    csNoCard:
      sState := 'no card';
  else
    sState := 'unknown';
  end;
  AddLogMemo('Card State changed in ' + ReaderName + ' to ' + sState);
  ReaderListBox.Repaint;

end;

procedure TFrmMain.ClickStep(username, password: string);
var
  Documento: OleVariant;
  Elementos: OleVariant;
  I: Integer;
begin
  Documento := WebBrowser1.Document as IHTMLDocument2;
  for I := 0 to Documento.Body.all.length - 1 do
  begin
    Elementos := Documento.Body.all.item(I);
//    if (Elementos.id = 'userName') then
    if (Elementos.id = 'userName') then
    begin
      WebBrowser1.OleObject.Document.getElementByID('userName')
//      WebBrowser1.OleObject.Document.getElementByID('login')
        .Value := username;
      WebBrowser1.OleObject.Document.getElementByID('password')
        .Value := password; (WebBrowser1.Document as IHTMLDocument2)
      .ParentWindow.execScript('submitForm();', 'JavaScript')
    end;
  end;
end;

procedure TFrmMain.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (ssCTRL in Shift) and (Key = 67) then
    Edit1.perform(WM_COPY, 0, 0);

  if (ssCTRL in Shift) and (Key = 86) then
    Edit1.perform(WM_PASTE, 0, 0);

  if (ssCTRL in Shift) and (Key = 88) then
    Edit1.perform(WM_CUT, 0, 0);
end;

procedure TFrmMain.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    b_checkdata.Click;

  if not (Key in [#8, '0'..'9']) then begin
    Key := #0;
  end;
end;

function TFrmMain.ErrorToString(ErrorCode: DWORD): string;
begin
  if ErrorCode >= $80000000 then
    Result := PCSCErrorToString(ErrorCode)
  else
    Result := WindowsErrorToString(ErrorCode);
end;

procedure TFrmMain.AddLogMemo(Msg: string);
begin
  LogMemo.Lines.Add(Msg);
  Caption := Fromcaption+Msg;
end;

procedure TFrmMain.BtClearClick(Sender: TObject);
begin
  TxtSearchCID.Clear;
  TxtCID.Clear;
  TxtTitle.Clear;
  TxtFirstname.Clear;
  TxtLastname.Clear;
  TxtSex.Clear;
  TxtBirthdate.Clear;
  TxtNation.Clear;
  TxtMoo.Clear;
  TxtAmphur.Clear;
  TxtProvince.Clear;
  TxtCardid.Clear;
  Txtstartdate.Clear;
  Txtmaininsclcode.Clear;
  Txtmaininsclname.Clear;
  Txtsubinscl.Clear;
  Txtsubinsclname.Clear;
  TxtHMain.Clear;
  TxtHName.Clear;
  TxtHSub.Clear;
  TxtHSubname.Clear;
  TxtExpdate.Clear;
  TxtTumbon.Clear;
  TxtPurchaseprovince.Clear;
  TxtPurchaseprovince_name.Clear;
  TxtHmain_op.Clear;
  TxtHmain_op_name.Clear;
  TxtMastercup_id.Clear;
  TxtCount_select.Clear;
  TxtPaid_model.Clear;
  Image1.Picture.Assign(nil);
  ImageProgressBar.Position := 0;
  if sPageControl1.ActivePageIndex = 1then
    TxtSearchCID.SetFocus;
end;

procedure TFrmMain.FormActivate(Sender: TObject);
begin
  { if not Initialized then begin
   Initialized := true;

   if not(FPCSC.Valid) then AddLogMemo('SCardEstablishContext failed.')
   else begin
   AddLogMemo('SCardEstablishContext succeeded.');
   FPCSC.OnReaderFound := ReaderFound;
   FPCSC.OnReaderRemoved := ReaderRemoved;
   FPCSC.OnCardStateChanged := CardStateChanged;
   FPCSC.OnCardInserted := CardInserted;
   FPCSC.OnCardRemoved := CardRemoved;
   FPCSC.OnCardError := CardError;

   FPCSC.Start;
   end;
   end;  }
//   TxtSearchCID.SetFocus;
end;

procedure TFrmMain.GetToken(FTokenFile: string);
var
  TokenFile: String;
  s: TStringList;
  x: string;
begin
  TokenPid := '';
  TokenFile := FTokenFile;
  if FileExists(TokenFile) then
  begin
    s := TStringList.Create;
    try
      s.Loadfromfile(TokenFile);
      x := s.Text;
      x := StringReplace(x, '#', ',', [rfReplaceAll]);
      s.CommaText := x;
      TokenPid := s[0];
      TxtPid.Text := Copy(s[0], 1, length(s[0]) - 3) + 'XXX';
      TxtToken.Text := s[1];
    finally
      s.Free;
    end;
  end
  else
  begin
    ShowMessage('ระบบไม่สามารถใช้งานได้' + sLineBreak +
        'ไม่พบไฟล์ nhso_token.txt ที่  Path: c:\NHSOAuthen\');
//    Application.Terminate;
  end;
end;

procedure TFrmMain.SKCOpenSql(sComand: string; Clid: TClientDataSet);
begin
  Clid.Close;
  Clid.CommandText := sComand;
  Clid.Open;
end;

procedure TFrmMain.GetTokenFromDB;
var
  TokenFile: String;
  s: TStringList;
  x: string;
  Sql: string;
begin
  TokenPid := '';
  TokenFile := '';

  Sql := 'SELECT PB_TOKEN FROM PBM_TOKEN WHERE PB_TYPE = ''UC'' ';
  SKCOpenSql(Sql, UniQ1);

  s := TStringList.Create;
  try
    s.Text := UniQ1.FieldByName('PB_TOKEN').AsString;
    x := s.Text;
    x := StringReplace(x, '#', ',', [rfReplaceAll]);
    s.CommaText := x;
    TokenPid := s[0];
    TxtPid.Text := Copy(s[0], 1, length(s[0]) - 3) + 'XXX';
    TxtToken.Text := s[1];
  finally
    s.Free;
  end;

end;

procedure TFrmMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  SKC.Connected := False;
end;

procedure TFrmMain.FormCreate(Sender: TObject);
//var
//  TokenFile: String;
//  s: TStringList;
//  x: string;
begin
  WebBrowser1.Silent := True;
  FCancelled := false;
  SetCurrentDir( ExtractFileDir( ParamStr( 0 ) ) );

  FTesseract := TTesseract.Create
  (
   ExtractFilePath(Application.ExeName)+'tesseract.dll',
   ExtractFilePath(Application.ExeName)
  );
  {

     (
    'tesseract.dll',
    '..\Tesseract\'
  );
}


  FTesseract.OnTaskCancel := TesseractCancel;
  FTesseract.OnTaskProgress := TesseractProgress;
  FTesseract.OnTaskEnd := TesseractTerminate;
  FTesseract.OnTaskError := TesseractError;


  Fromcaption := Caption;
  Caption := Fromcaption+'  ';
  Application.OnIdle := ProcessEvents;
  LogMemo.Clear;
  Initialized := False;
  FPCSC := TPCSC.Create;
  CurDispatch := nil;
//  GetToken('c:\NHSOAuthen\nhso_token.txt');
  GetTokenFromDB;

  step := 0;
  try
//    WebBrowser1.Navigate(
//      'http://www.sso.go.th/hospital/login.jsp?isHospital=true');
//    WebBrowser1.Navigate('https://www.sso.go.th/esv/hospital/login.do');
    WebBrowser1.Navigate('https://esvh.sso.go.th/esvh/hospital/login.do');

    WebBrowser1.Silent := true;
//   xStep1 := True;
//  b_loadClick(Sender);

  except

  end;
end;

procedure TFrmMain.FormDestroy(Sender: TObject);
begin
  FPCSC.Free;
end;

procedure TFrmMain.FormShow(Sender: TObject);
begin
  sPageControl1.ActivePageIndex := 0;
  sPageControl1Change(Sender);
end;

procedure TFrmMain.frxReport1GetValue(const VarName: string;
  var Value: Variant);
begin
  if VarName = 'cardid' then
    if TxtCardid.Text = '' then
      Value := '-';
  if VarName = 'mastercup_id' then
    if TxtMastercup_id.Text = '' then
      Value := '-';
  if VarName = 'Purchaseprovince' then
    if TxtPurchaseprovince.Text = '' then
      Value := '-';
  if VarName = 'purchaseprovince_name' then
    if TxtPurchaseprovince_name.Text = '' then
      Value := '-';
  if VarName = 'subinscl' then
    if Txtsubinscl.Text = '' then
      Value := '-';
  if VarName = 'subinscl_name' then
    if Txtsubinsclname.Text = '' then
      Value := '-';
  if VarName = 'hmain' then
    if TxtHMain.Text = '' then
      Value := '-';
  if VarName = 'hmain_name' then
    if TxtHName.Text = '' then
      Value := '-';
  if VarName = 'hsub' then
    if TxtHSub.Text = '' then
      Value := '-';
  if VarName = 'hsub_name' then
    if TxtHSubname.Text = '' then
      Value := '-';
  if VarName = 'hmain_op' then
    if TxtHmain_op.Text = '' then
      Value := '-';
  if VarName = 'hmain_op_name' then
    if TxtHmain_op_name.Text = '' then
      Value := '-';
  if VarName = 'paid_model' then
    if TxtPaid_model.Text = '' then
      Value := '-';
  if VarName = 'count_select' then
    if TxtCount_select.Text = '' then
      Value := '-';
end;

procedure TFrmMain.ProcessEvents(Sender: TObject; var Done: boolean);
begin
  if FPCSC.Valid then
    FPCSC.ProcessEvent;
  Done := True;
end;

procedure TFrmMain.ReadButtonClick(Sender: TObject);
var
  PCSCResult: DWORD;
  PCSCReader: TPCSCReader;
  DataIn: TBytes;
  DataOut: TBytes;
  SW12: Word;
  txt, Sresult, RequestCommand1, RequestCommand2, RequestCommand3,
    RequestCommand4, RequestImageCommand1, RequestImageCommand2: string;
  DataIn_APDU_FIRST, DataIn_APDU_CID, DataIn_APDU_NAME, DataIn_APDU_ADDRESS,
    DataIn_APDU_CARDDATE, DataIn_APDU_OFFICE, DataIn_APDU_IMAGE_ID,
    DataIn_APDU_IMAGE: TBytes;
  DataOut_APDU_FIRST, DataOut_APDU_CID, DataOut_APDU_NAME,
    DataOut_APDU_ADDRESS, DataOut_APDU_CARDDATE, DataOut_APDU_OFFICE,
    DataOut_APDU_IMAGE_ID, DataOut_APDU_IMAGE: TBytes;
  APDU_FIRST, APDU_CID, APDU_NAME, APDU_ADDRESS, APDU_CARDDATE, APDU_OFFICE,
    APDU_IMAGE_ID, APDU_IMAGE: string;
  sp2, sp3, sp6, spx: string;
  ImageResultString, img: AnsiString; // string;     ทำให้มันแสดงรูป
  ImageStream: TMemoryStream;
  I, xof, xwd: Integer;
  SmartCardResult: SmartCardResultRecord;
begin
  with SmartCardResult do
  begin
    CID := '';
  end;

  try
    APDU_FIRST := '00A4040008A000000054480001';
    APDU_CID := '80B0000402000D';
    APDU_NAME := '80B000110200D1';
    APDU_ADDRESS := '80B01579020064';
    APDU_CARDDATE := '80B00167020012';
    APDU_OFFICE := '80B000E2020064';
    APDU_IMAGE_ID := '80B015C3020064';
    APDU_IMAGE := '80b000040200de';

    RequestCommand1 := '00c000000d';
    RequestCommand2 := '00c00000d1';
    RequestCommand3 := '00c0000064';
    RequestCommand4 := '00c0000012';

    if ReaderListBox.ItemIndex < 0 then
      exit;
    PCSCReader := FPCSC.GetPCSCReader
      (ReaderListBox.Items[ReaderListBox.ItemIndex]);
    if PCSCReader = nil then
      exit;

    // if CommandComboBox.Items.IndexOf(lowercase(trim(CommandComboBox.Text))) < 0 then CommandComboBox.Items.Insert(0, CommandComboBox.Text);
    DataIn_APDU_FIRST := HexStringToBuffer(APDU_FIRST);
    // if PCSCReader.Protocol = prRaw then begin
    // AddLogMemo('Sending Escape command to reader: ' + BufferToHexString(DataIn));
    // PCSCResult := PCSCReader.IOCTL(IOCTL_CCID_ESCAPE, DataIn, DataOut);
    // if PCSCResult = SCARD_S_SUCCESS then begin
    // AddLogMemo('SCardControl succeeded.');
    // if length(DataOut) > 0 then AddLogMemo('Response data: ' + BufferToHexString(DataOut));
    // end
    // else AddLogMemo(Format('SCardControl failed with error code %s (%s)', [IntToHex(PCSCResult, 8), ErrorToString(PCSCResult)]));
    // end
    // else begin
    AddLogMemo('Sending APDU to card: ' + BufferToHexString(DataIn));
    PCSCResult := PCSCReader.TransmitSW(DataIn_APDU_FIRST, DataOut, SW12);
    if PCSCResult = SCARD_S_SUCCESS then
    begin
      AddLogMemo('SCardTransmit succeeded.');
      AddLogMemo('Card response status word: ' + IntToHex(SW12,
          4) + ' (' + CardErrorToString(SW12) + ')');

      // CID
      DataIn_APDU_CID := HexStringToBuffer(APDU_CID);
      AddLogMemo('Sending APDU to card: ' + BufferToHexString(DataIn_APDU_CID)
        );
      PCSCResult := PCSCReader.TransmitSW(DataIn_APDU_CID, DataOut, SW12);
      if PCSCResult = SCARD_S_SUCCESS then
      begin
        AddLogMemo('SCardTransmit succeeded.');
        AddLogMemo('Card response status word: ' + IntToHex(SW12,
            4) + ' (' + CardErrorToString(SW12) + ')');
        DataIn_APDU_CID := HexStringToBuffer(RequestCommand1);
        AddLogMemo('Sending APDU to card: ' + BufferToHexString
            (DataIn_APDU_CID));
        PCSCResult := PCSCReader.TransmitSW(DataIn_APDU_CID, DataOut, SW12);
        if PCSCResult = SCARD_S_SUCCESS then
        begin
          AddLogMemo('Card response data: ' + HexStrToStr2
              (BufferToHexString(DataOut)));
          AddLogMemo('Card response data: ' + (BufferToHexString(DataOut)));
          SmartCardResult.CID := HexStrToStr2(BufferToHexString(DataOut));
        end;
      end;

      // EXPORT
      //
      TCID := SmartCardResult.CID;

      // Output
      if sPageControl1.ActivePageIndex = 0 then
      begin
        Edit1.Text := TCID;
        b_checkdata.Click;
        UpdateButtons;
        exit;
      end;

      TxtSearchCID.Text := TCID;

      // APDU_IMAGE
      if sCheckBox1.Checked then
      begin
        ImageResultString := '';
        ImageProgressBar.min := 0;
        ImageProgressBar.max := 20;
        ImageProgressBar.Position := 0;
        ImageProgressBar.visible := True;
        AddLogMemo('Reading image...');
        // StatusMemo.lines.add('Reading image...');
        Application.processmessages;

        for I := 0 to 20 do
        begin
          ImageProgressBar.stepby(1);
          xof := I * 254 + 379;
          if I = 20 then
            xwd := 38
          else
            xwd := 254;

          sp2 := IntToHex(((xof shr 8) and $FF), 2);
          sp3 := IntToHex((xof and $FF), 2);
          sp6 := IntToHex((xwd and $FF), 2);
          spx := IntToHex((xwd and $FF), 2);

          RequestImageCommand1 := '80b000040200de';
          RequestImageCommand1 := lowercase
            ('80b0' + sp2 + sp3 + '0200' + sp6);
          RequestImageCommand2 := lowercase('00c00000' + spx);
          // logmemo.lines.add('xof = '+inttostr(xof)+' xof shr 8 = '+inttostr(xof shr 8)+' sp2='+inttostr((xof shr 8) and $ff));
          //
          // logmemo.lines.add('Req img1 '+inttostr(i+1)+' = '+RequestImageCommand1);
          // logmemo.lines.add('Req img2 '+inttostr(i+1)+' = '+RequestImageCommand2);

          DataIn := HexStringToBuffer(RequestImageCommand1);
          PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
          Sresult := BufferToHexString(DataOut);
          begin
            DataIn := HexStringToBuffer(RequestImageCommand2);
            PCSCResult := PCSCReader.TransmitSW(DataIn, DataOut, SW12);
            Sresult := hex2bin(BufferToHexString(DataOut));
            ImageResultString := (ImageResultString) + Copy((Sresult), 1,
              xwd); // xwd
            // img := (img) + copy((Sresult), 1, xwd); //xwd
            // LogMemo.Lines.Add('img-->'+ ((ImageResultString)));
            // AddLogMemo(ImageResultString);
            // application.processmessages;
          end;
        end;
        // AddLogMemo('============================================');
        // AddLogMemo(hex2bin(img));
        if length(ImageResultString) > 0 then
        begin
          // ImageResultString := ((img));
          ImageStream := TMemoryStream.Create;
          try
            // TFileStream.create('d:\smartcardimage.jpg',fmCreate);
            // ImageStream.savetofile('d:\smartcardimage.jpg');
            ImageStream.Position := 0;
            ImageStream.Write(ImageResultString[1],
              length(ImageResultString));
            ImageStream.SaveToFile(SmartCardResult.CID + '.jpg');
            Image1.Picture.Loadfromfile(SmartCardResult.CID + '.jpg');
            // Image1.Picture.Graphic.LoadFromFile(ImageStream);
            // Image1.Picture.Graphic.LoadFromStream(ImageStream);
            // ReadPictureFromStream(Image1.Picture, ImageStream);
          finally
            ImageStream.Free;
            AddLogMemo('Read Image Complete');
          end;
        end;
      end;

    end
    else
      AddLogMemo(Format('SCardTransmit failed with error code %s (%s)',
          [IntToHex(PCSCResult, 8), ErrorToString(PCSCResult)]));
    // end;
  finally
    UpdateButtons;
  end;

end;

procedure TFrmMain.ReaderFound(Sender: TObject; ReaderName: string);
begin
  AddLogMemo('New reader found: ' + ReaderName);
  UpdatePCSCReaderList;
end;

procedure TFrmMain.ReaderListBoxClick(Sender: TObject);
begin
  UpdateButtons;
end;

procedure TFrmMain.ReaderListBoxDrawItem(Control: TWinControl;
  Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  sState: string;
  PCSCReader: TPCSCReader;
begin
  with TListBox(Control).Canvas do
  begin
    PCSCReader := FPCSC.GetPCSCReader(TListBox(Control).Items[Index]);
    if PCSCReader = nil then
      exit;

    if odSelected in State then
    begin
      Brush.Color := $00CEFF;
      Font.Color := clBlack;
    end
    else
    begin
      Brush.Color := clWhite;
      Font.Color := clBlack;
    end;
    Pen.Color := Brush.Color;

    Rectangle(Rect.Left, Rect.Top, Rect.Right, Rect.Bottom);
    TextOut(Rect.Left + 4, Rect.Top + 2, TListBox(Control).Items[Index]);

    if PCSCReader <> nil then
    begin
      case PCSCReader.CardState of
        csExclusive:
          begin
            Font.Color := clGreen;
            sState :=
              'Card state = exclusive, ATR = ' + PCSCReader.ATRasString;
          end;
        csShared:
          begin
            Font.Color := clGreen;
            sState := 'Card state = shared, ATR = ' + PCSCReader.ATRasString;
          end;
        csAvailable:
          begin
            Font.Color := clGreen;
            sState :=
              'Card state = available, ATR = ' + PCSCReader.ATRasString;
          end;
        csBadCard:
          begin
            Font.Color := $808080;
            sState := 'Card state = bad card';
          end;
        csNoCard:
          begin
            Font.Color := clGray;
            sState := 'Card state = no card';
          end;
      else
        begin
          Font.Color := clGray;
          sState := 'Card state = unknown';
        end;
      end;
      TextOut(Rect.Left + 20, Rect.Top + 15, sState);
    end;
  end;
end;

procedure TFrmMain.ReaderRemoved(Sender: TObject; ReaderName: string);
begin
  AddLogMemo('Reader removed: ' + ReaderName);
  UpdatePCSCReaderList;
end;

procedure TFrmMain.sPageControl1Change(Sender: TObject);
begin
  case sPageControl1.ActivePageIndex of
    0:
      begin
        Edit1.Text := '';
        Edit1.SetFocus;
      end;
    1:
      begin
        Image1.Picture.Assign(nil);
        ImageProgressBar.Position := 0;
        if Edit1.Text <> '' then
        begin
          TxtSearchCID.Text := Edit1.Text;
          BtSearch.Click;
        end
        else
        begin
          TxtSearchCID.Text := '';
          BtClear.Click;
        end;

        TxtSearchCID.SetFocus;
      end;
  end;
end;

procedure TFrmMain.Timer1Timer(Sender: TObject);
var
  I, y: Integer;
  Elem: IHTMLElement;
  Elements: IHTMLElement3;

  Documento: OleVariant;
  Elementos: OleVariant;
  HTMLDocument3:IHTMLDocument3;
  C: IHTMLElementCollection;
  ix: IHTMLElement;
begin
  Timer1.Enabled := false;

  HTMLDocument3 := WebBrowser1.Document as IHTMLDocument3;

  C := HTMLDocument3.getElementsByTagName('*');
  for i := 0 to c.length-1 do
  begin
    ix := c.item(i, EmptyParam) as IHTMLElement;
    if ((ix.tagName='BUTTON') and (ix.className='btn btn-primary')) then
    begin
      ix.click;
    end;
  end;

  Timer2.Enabled := true;

  //Sleep(3000);

  //b_step3Click(Sender);

  //step := 3;
end;

procedure TFrmMain.Timer2Timer(Sender: TObject);
begin
  Timer2.Enabled := false;
  b_step3Click(Sender);
  step := 3;
end;

procedure TFrmMain.TxtSearchCIDKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = chr(13) then
  begin
    // BtSearch.SetFocus;
    Image1.Picture.Assign(nil);
    ImageProgressBar.Position := 0;
    BtSearchClick(Sender);
  end;

  if not (Key in [#8, '0'..'9']) then begin
    Key := #0;
  end;
end;

procedure TFrmMain.UpdateButtons;
var
  PCSCReader: TPCSCReader;
begin
  ConnectSharedButton.Enabled := False;
  DisconnectButton.Enabled := False;

  if ReaderListBox.ItemIndex < 0 then
    exit;
  PCSCReader := FPCSC.GetPCSCReader
    (ReaderListBox.Items[ReaderListBox.ItemIndex]);
  if PCSCReader = nil then
    exit;

  if (PCSCReader.CardState = csAvailable) or
    (PCSCReader.CardState = csExclusive) or
    (PCSCReader.CardState = csShared) then
  begin
    if PCSCReader.CardHandle = INVALID_HANDLE_VALUE then
    begin
      ConnectSharedButton.Enabled := True;
    end;
  end;
  if PCSCReader.CardHandle <> INVALID_HANDLE_VALUE then
  begin
    DisconnectButton.Enabled := True;
  end;
end;

procedure TFrmMain.UpdatePCSCReaderList;
var
  I, j: Integer;
  Found: boolean;
  ReaderName: string;
begin
  for I := ReaderListBox.Items.Count - 1 downto 0 do
  begin
    ReaderName := ReaderListBox.Items[I];
    Found := False;
    for j := 0 to FPCSC.ReaderList.Count - 1 do
    begin
      if ReaderName = FPCSC.ReaderList[j] then
      begin
        Found := True;
        break;
      end;
    end;
    if not Found then
      ReaderListBox.Items.Delete(I);
  end;

  for I := 0 to FPCSC.ReaderList.Count - 1 do
  begin
    Found := False;
    for j := 0 to ReaderListBox.Items.Count - 1 do
    begin
      ReaderName := ReaderListBox.Items[j];
      if ReaderName = FPCSC.ReaderList[I] then
      begin
        Found := True;
        break;
      end;
    end;
    if not Found then
    begin
      ReaderName := FPCSC.ReaderList[I];
      ReaderListBox.Items.Add(ReaderName);
    end;
  end;

end;

procedure TFrmMain.GetInputByName(name, value: string);
var
  HTMLDocument3:IHTMLDocument3;
  input: IHtmlinputelement;
  C: IHTMLElementCollection;
  i :Integer;
begin
  HTMLDocument3 := WebBrowser1.Document as IHTMLDocument3;
  C := HTMLDocument3.getElementsByName(name);
  for i := 0 to c.length-1 do
  begin
     input := c.item(I, EmptyParam) as IHtmlinputelement;
     input.value := value;
  end;
end;

procedure SetFieldValue(theForm: IHTMLFormElement;
  const fieldName: string; const newValue: string;
  const instance: integer=0);
var
  field: IHTMLElement;
  inputField: IHTMLInputElement;
  selectField: IHTMLSelectElement;
  textField: IHTMLTextAreaElement;
begin
  field := theForm.Item(fieldName,instance) as IHTMLElement;
  if Assigned(field) then
  begin
    if field.tagName = 'INPUT' then
    begin
      inputField := field as IHTMLInputElement;
      if (inputField.type_ <> 'radio') and
         (inputField.type_ <> 'checkbox')
      then
        inputField.value := newValue
      else
        inputField.checked := (newValue = 'checked');
    end
    else if field.tagName = 'SELECT' then
    begin
      selectField := field as IHTMLSelectElement;
      selectField.value := newValue;
    end
    else if field.tagName = 'TEXTAREA' then
    begin
      textField := field as IHTMLTextAreaElement;
      textField.value := newValue;
    end;
  end;
end;

function GetFormByNumber(document: IHTMLDocument2;
    formNumber: integer): IHTMLFormElement;
var
  forms: IHTMLElementCollection;
begin
  forms := document.Forms as IHTMLElementCollection;
  if formNumber < forms.Length then
    result := forms.Item(formNumber,'') as IHTMLFormElement
  else
    result := nil;
end;

procedure TFrmMain.CallSetFieldValue(newValue:string);
var
  document: IHTMLDocument2;
  theForm: IHTMLFormElement;
  index: integer;
begin
  document := WebBrowser1.Document as IHTMLDocument2;
  theForm := GetFormByNumber(WebBrowser1.Document as IHTMLDocument2,0);
  SetFieldValue(theForm,'captcha',newValue);
end;

procedure TFrmMain.WebBrowser1DocumentComplete(ASender: TObject;
  const pDisp: IDispatch; var URL: OleVariant);
var
  // Documento: IHTMLDocument2;
  I, y: Integer;
  Elem: IHTMLElement;
  Elements: IHTMLElement3;

  Documento: OleVariant;
  Elementos: OleVariant;
  HTMLDocument3:IHTMLDocument3;
  C: IHTMLElementCollection;
  ix: IHTMLElement;


  img : IHTMLImgElement ;
  rnd : IHTMLElementRender ;
begin
//  if URL = 'https://www.sso.go.th/esv/hospital/login.do' then
  if URL = 'https://esvh.sso.go.th/esvh/hospital/login.do' then
  begin
    step := 0;
    Panel2.Enabled := true;
  end;

  if (pDisp = CurDispatch) then
  begin
    CurDispatch := nil; { clear the global variable }
      Inc(step);
      if step = 1 then
      begin
        GetInputByName('login', '221001501');
        GetInputByName('password', 'emergency');

        //
       img := GetImgElementById(WebBrowser1.Document,'captcha');
        // img1 is TImage
        img1.Height := img.height ;
        img1.Width := img.width ;
        rnd := img as IHTMLElementRender ;
        rnd.DrawToDC(img1.Canvas.Handle);

        img1.Picture.SaveToFile(ExtractFilePath(Application.ExeName)+'captcha.jpg');

        Recaptchawithfile(ExtractFilePath(Application.ExeName)+'captcha.jpg');

//      CallSetFieldValue;

//      GetInputByName('captcha', TextMemo.Text);

//     sleep(3000);
      //MessageDlg('message', mtWarning, [mbOK], 0);
      HTMLDocument3 := WebBrowser1.Document as IHTMLDocument3;
      Timer1.Enabled := true;  //art text image
      C := HTMLDocument3.getElementsByTagName('*');
      for i := 0 to c.length-1 do
      begin
        ix := c.item(i, EmptyParam) as IHTMLElement;
        if ((ix.tagName='BUTTON') and (ix.className='btn btn-primary')) then
        begin
          ix.click;
        end;
      end;
    end;

    if step = 2 then
    begin
      Timer2.Enabled := true;
      Panel2.Enabled := False;
    end;


    if GetSSOdata then
       FindText('เลขบัตรประชาชน');
  end;















//  if URL = 'https://www.sso.go.th/esv/hospital/login.do' then
//    step := 0;

//  if URL = 'http://www.sso.go.th/hospital/login.jsp' then
//  if URL = 'https://www.sso.go.th/esv/hospital/login.do' then
//    step := 0;

//  if (pDisp = CurDispatch) then
//  begin
//    CurDispatch := nil; { clear the global variable }
//    Inc(step);
//    if step = 1 then
//    begin
//      GetInputByName('login', '221001501');
//      GetInputByName('password', 'emergency');
//
//      HTMLDocument3 := WebBrowser1.Document as IHTMLDocument3;
//
//      C := HTMLDocument3.getElementsByTagName('*');
//      for i := 0 to c.length-1 do
//      begin
//        ix := c.item(i, EmptyParam) as IHTMLElement;
//        if ((ix.tagName='BUTTON') and (ix.className='btn btn-primary')) then
//        begin
//          ix.click;
//    //
//    //      b_step3Click(Sender);
//        end;
//      end;
//    end;
//
//    if GetSSOdata then
//       FindText('เลขบัตรประชาชน');
//
//  end;


//  if (pDisp = CurDispatch) then
//  begin
//    CurDispatch := nil; { clear the global variable }
//    Inc(step);
//    if step = 1 then
//    begin
//      GetInputByName('login', '221001501');
//      GetInputByName('password', 'emergency');
////      ClickStep('221001501', 'emergency');
////        Hide;
//      HTMLDocument3 := WebBrowser1.Document as IHTMLDocument3;
//
//      C := HTMLDocument3.getElementsByTagName('*');
//      for i := 0 to c.length-1 do
//      begin
//        ix := c.item(i, EmptyParam) as IHTMLElement;
//        if ((ix.tagName='BUTTON') and (ix.className='btn btn-primary')) then
//        begin
//          ix.click;
//        end;
//      end;
//    end
//    else if step = 2 then
//    begin
//      WebBrowser1.Navigate(
////        'http://www.sso.go.th/hospital/service01_for_hospital.jsp?webId=0&cat=247');
//        'https://www.sso.go.th/esv/hospital/hospital01SelectHospital.do');
//    end
//    else if step = 3 then
//    begin
//      Document := WebBrowser1.Document as IHTMLDocument2;
//      // FindText('ค้นหา');
//    end;
//
//    {if GetSSOdata then
//    begin
//      b_getdata.Click;
//      // FindText('หมายเหตุ');
//    end;}
//
//    if step > 2 then
//      WB_ScrollTo(WebBrowser1, wbPosBottom);
//
//    {if GetSSOdata then
//    begin
//      b_getdata.Click;
//      // FindText('หมายเหตุ');
//    end; }
//  end;
end;

procedure TFrmMain.WebBrowser1NavigateComplete2(ASender: TObject;
  const pDisp: IDispatch; var URL: OleVariant);
var
  I, y: Integer;
  Elem: IHTMLElement;
  Elements: IHTMLElement3;

  Documento: OleVariant;
  Elementos: OleVariant;
  HTMLDocument3:IHTMLDocument3;
  C: IHTMLElementCollection;
  ix: IHTMLElement;
begin
  if CurDispatch = nil then
    CurDispatch := pDisp; { save for comparison }
end;

procedure TFrmMain.WebBrowser1ProgressChange(ASender: TObject; Progress,
  ProgressMax: Integer);
begin
  ProgressBar1.Max := ProgressMax;
  ProgressBar1.Position := Progress;
end;

procedure TFrmMain.FindText(Text : String);
var
  selection: IHTMLSelectionObject;
  textRange: IHtmlTxtRange;
  scrollpos: Integer;
  Metrics : IHTMLTextRangeMetrics;
  Document: IHTMLDocument2;
begin
  Document := WebBrowser1.Document as IHTMLDocument2;

  Selection := Document.Selection;
  TextRange := selection.createRange as IHTMLTxtRange;

  TextRange.collapse(false);
  if TextRange.findText(Text, 1, 0) then
  begin
    TextRange.select;
    TextRange.scrollIntoView(True);
    TextRange.QueryInterface(IHTMLTextRangeMetrics, Metrics);
    if Metrics <> Nil then
      Document.parentWindow.scrollBy(0, Metrics.offsetTop);
  end;
end;

procedure TFrmMain.TesseractCancel(sender: TObject);
begin
  FCancelled := true;
  ShowMessage( 'Cancelled' );
end;

procedure TFrmMain.TesseractError(sender: TObject; errorCode: cardinal);
begin
  ShowMEssage( 'Error code: ' + IntToStr( errorCode ) );
  ProgressBar1.Position := 0;
  Screen.Cursor := crDefault;
end;

procedure TFrmMain.TesseractProgress(sender: TObject);
begin
  if ProgressBar1.Position >= ProgressBar1.Max then
    ProgressBar1.Position := 0;

  ProgressBar1.StepIt();
  Application.ProcessMessages();
end;

procedure TFrmMain.TesseractTerminate( sender : TObject; text : string );
begin
  if not FCancelled then
    TextMemo.Text := text;

  ProgressBar1.Position := 0;
  Screen.Cursor := crDefault;
end;

procedure TFrmMain.Recaptcha(Sender: TObject);
begin
  if FTesseract.TaskIsRunning then
    Exit;

  FCancelled := false;

  with TOpenDialog.Create( nil ) do
  try
    Title := 'Choose an image file';

    if Execute() then
    begin
      try
        FTesseract.RunTesseract( FileName );
       // InputImage.Picture.LoadFromFile( FileName );
      except
        on E : Exception do
        begin
          Application.MessageBox
          (
            PChar( Format
            (
              'Sorry, an error ocurr: "%s"',
              [ E.Message ]
            )),
            'Error'
          );
        end;
      end;
    end;
  finally
    Free();
  end;
end;

procedure TFrmMain.Recaptchawithfile(FileName: string);
begin
  if FTesseract.TaskIsRunning then
    Exit;

  FCancelled := false;


      try
//        FTesseract.RunTesseract( FileName, tpsmFullyAutomaticWithNoOSD, 'tha' );
        FTesseract.RunTesseract( FileName );
        CallSetFieldValue(TextMemo.Text);
       // InputImage.Picture.LoadFromFile( FileName );
      except
        on E : Exception do
        begin
          Application.MessageBox
          (
            PChar( Format
            (
              'Sorry, an error ocurr: "%s"',
              [ E.Message ]
            )),
            'Error'
          );
        end;
      end;

end;

end.
