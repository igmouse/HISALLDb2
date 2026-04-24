unit CheckSSOUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, OleCtrls, SHDocVw, StdCtrls, MSHTML, Grids, ComObj, XMLIntf, XMLDoc,
  ExtCtrls, DB, DBClient, ActiveX, ComCtrls, UTTesseract, jpeg;

type
  TWBPosition = (wbPosBottom, wbPosTop, wbPosRight);

type
  TFrmCheckSSO = class(TForm)
    Panel1: TPanel;
    b_getdata: TButton;
    b_checkdata: TButton;
    TxtSearchCID: TEdit;
    b_load: TButton;
    Label1: TLabel;
    CDS: TClientDataSet;
    Panel2: TPanel;
    WebBrowser1: TWebBrowser;
    Button1: TButton;
    Timer1: TTimer;
    Timer2: TTimer;
    Timer3: TTimer;
    Timer4: TTimer;
    ProgressBar1: TProgressBar;
    img1: TImage;
    TextMemo: TMemo;
    procedure b_loadClick(Sender: TObject);
    procedure WebBrowser1DocumentComplete(ASender: TObject;
      const pDisp: IDispatch; var URL: OleVariant);
    procedure WebBrowser1NavigateComplete2(ASender: TObject;
      const pDisp: IDispatch; var URL: OleVariant);
    procedure b_checkdataClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure b_getdataClick(Sender: TObject);
    function GetInnersByClass(const Doc: IDispatch; const classname: string;var Lst:TStringList): Integer;
    procedure TxtSearchCIDKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure Timer3Timer(Sender: TObject);
    procedure WebBrowser1ProgressChange(ASender: TObject; Progress,
      ProgressMax: Integer);
    procedure WebBrowser1BeforeNavigate2(ASender: TObject;
      const pDisp: IDispatch; var URL, Flags, TargetFrameName, PostData,
      Headers: OleVariant; var Cancel: WordBool);
    procedure Timer4Timer(Sender: TObject);
  private

    FCancelled : boolean;
    FTesseract : TTesseract;
    { Private declarations }
    // CurDispatch: IDispatch;
    procedure ClickStep(username, password: string);
    procedure FindText(Text: String);
    procedure GetInputByName(name, value: string);

  private
    procedure TesseractCancel( sender : TObject );
    procedure TesseractProgress( sender: TObject );
    procedure TesseractTerminate( sender : TObject; text : string );
    procedure TesseractError( sender : TObject; errorCode : cardinal );
    procedure Recaptcha(Sender: TObject);
    procedure Recaptchawithfile(FileName: string);
    procedure CallSetFieldValue(newValue: string);
  public
    { Public declarations }

    step: integer;
    GetSSOdata: boolean;
//    Document: IHTMLDocument2;
    procedure Checkdata;
  end;

var
  FrmCheckSSO: TFrmCheckSSO;
  CurDispatch: IDispatch;
  Document: IHTMLDocument2;
  Chkstep3: boolean = False;
  Chk_press: boolean = False;
  HospCd: string = '' ;
  SSO_datestart: Tdatetime;
  sDdate_start: string = '';
  Ddate_start,Mdate_start,Ydate_start: integer;
  SSO_Expdate: Tdatetime;
  sSSO_Expdate: string = '';
  sDate_exp: string = '';
  Ddate_exp,Mdate_exp,Ydate_exp: integer;
  TranferPT: boolean = False;
  Refresh_click: boolean = False;

  SSO_date_no_start: string ='';
  Msg_SSO_date_expire: string ='';
implementation

uses dmMasterUnit, SearchRegDailyUnit, frmAuthenticateUnit;

{$R *.dfm}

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

function WB_ScrollTo(WB: TWebBrowser; Position: TWBPosition): Boolean;
var
  ParentW: OLEVariant;
begin
  Result := WB.Document <> nil;
  if Result then
  begin
    ParentW := WB.OleObject.Document.ParentWindow;
    case Position of
      wbPosBottom: ParentW.ScrollTo(0, ParentW.Screen.Height);
      wbPosTop: ParentW.ScrollTo(0, 0);
      wbPosRight: ParentW.ScrollTo(ParentW.Screen.Width, 0);
    end;
  end;
end;

procedure TFrmCheckSSO.TesseractCancel(sender: TObject);
begin
  FCancelled := true;
  ShowMessage( 'Cancelled' );
end;

procedure TFrmCheckSSO.TesseractError(sender: TObject; errorCode: cardinal);
begin
  ShowMEssage( 'Error code: ' + IntToStr( errorCode ) );
  ProgressBar1.Position := 0;
  Screen.Cursor := crDefault;
end;

procedure TFrmCheckSSO.TesseractProgress(sender: TObject);
begin
  if ProgressBar1.Position >= ProgressBar1.Max then
    ProgressBar1.Position := 0;

  ProgressBar1.StepIt();
  Application.ProcessMessages();
end;

procedure TFrmCheckSSO.TesseractTerminate( sender : TObject; text : string );
begin
  if not FCancelled then
    TextMemo.Text := text;

  ProgressBar1.Position := 0;
  Screen.Cursor := crDefault;
end;

procedure TFrmCheckSSO.b_loadClick(Sender: TObject);
begin
  {WebBrowser1.Navigate
//    ('http://www.sso.go.th/hospital/login.jsp?isHospital=true');
    ('https://www.sso.go.th/esv/hospital/login.do');    }
  Refresh_click := true;
  step := 0;
  Panel2.Enabled := true;
//  WebBrowser1.Navigate('https://www.sso.go.th/esv/hospital/login.do');
  WebBrowser1.Navigate('https://esvh.sso.go.th/esvh/hospital/login.do');

  GetSSOdata := False;
  Checkdata;
end;

procedure TFrmCheckSSO.Checkdata;
var
  Documento: OleVariant;
  Elementos: OleVariant;
  i: integer;
begin
//  if (step < 3) then
//    exit;
//
//  GetSSOdata := False;
//
//  Documento := WebBrowser1.Document as IHTMLDocument2;
//  for i := 0 to Documento.body.all.length - 1 do
//  begin
//    Elementos := Documento.body.all.item(i);
//    if (Elementos.id = 'pid') then
//    begin
//      WebBrowser1.OleObject.Document.getElementByID('pid').Value := TxtSearchCID.Text;
//      WebBrowser1.OleObject.Document.getElementByID('bsubmit').Click;
//    end;
//  end;
//
//  GetSSOdata := true;
//  Chk_press := True;

  if (step < 3) then
    exit;

  GetSSOdata := False;

  Documento := WebBrowser1.Document as IHTMLDocument2;
  for I := 0 to Documento.Body.all.length - 1 do
  begin
    Elementos := Documento.Body.all.item(I);
    if (Elementos.id = 'ssoNo') then
    begin
      WebBrowser1.OleObject.Document.getElementByID('ssoNo').Value := TxtSearchCID.Text;
      WebBrowser1.OleObject.Document.getElementByID('searchButton').Click;
    end;
  end;

  GetSSOdata := true;
end;

procedure TFrmCheckSSO.Button1Click(Sender: TObject);
var
  vaIn, vaOut: OleVariant;
begin
//  vaIn := 50;
  WebBrowser1.ControlInterface.ExecWB(OLECMDID_PRINTPREVIEW, OLECMDEXECOPT_DONTPROMPTUSER, vaIn, vaOut);
//  WebBrowser1.ControlInterface.ExecWB(OLECMDID_ZOOM,OLECMDEXECOPT_DONTPROMPTUSER, vaIn, vaOut);

end;

procedure TFrmCheckSSO.b_checkdataClick(Sender: TObject);
var
  lst: TStringList;
begin
  {lst := TStringList.Create;
  document := WebBrowser1.Document as IHTMLDocument2;
  lst.Text := trim(document.body.innertext);

  b_load.Visible := (pos(trim('เลขบัตรประชาชน'), lst.Text) = 0);

  if (pos(trim('เลขบัตรประชาชน'), lst.Text) = 0) then
  begin
    step := 0;
    WebBrowser1.Navigate(
      'https://www.sso.go.th/esv/hospital/login.do');
  end
  else}
    Checkdata;
end;

function TFrmCheckSSO.GetInnersByClass(const Doc: IDispatch; const classname: string; var Lst: TStringList): Integer;
var
//  Document: IHTMLDocument2;     // IHTMLDocument2 interface of Doc
  Body: IHTMLElement2;          // document body element
  Tags: IHTMLElementCollection; // all tags in document body
  Tag: IHTMLElement;            // a tag in document body
  I: Integer;                   // loops thru tags in document body
begin
  Lst.Clear;
  Result := 0 ;
  // Check for valid document: require IHTMLDocument2 interface to it
  if not Supports(Doc, IHTMLDocument2, Document) then
    raise Exception.Create('Invalid HTML document');
  // Check for valid body element: require IHTMLElement2 interface to it
  if not Supports(Document.body, IHTMLElement2, Body) then
    raise Exception.Create('Can''t find <body> element');
  // Get all tags in body element ('*' => any tag name)
  Tags := Body.getElementsByTagName('*');
  // Scan through all tags in body
  for I := 0 to Pred(Tags.length) do
  begin
    // Get reference to a tag
    Tag := Tags.item(I, EmptyParam) as IHTMLElement;
    // Check tag's id and return it if id matches
    if AnsiSameText(Tag.className, classname) then
    begin
      Lst.Add(Tag.innerHTML);
      Inc(Result);
    end;
  end;
end;

procedure TFrmCheckSSO.b_getdataClick(Sender: TObject);
var
  i, j: integer;
  ovTable: OleVariant;
  s: string;
  ss: string;
  lst: TStringList;
  LDocument: IXMLDocument;
  LNodeElement, LNode: IXMLNode;
  LAttrValue: string;
  Dateserver: string;
  label l1;
begin
  SSO_date_no_start := '';
  Msg_SSO_date_expire := '';
  lst := TStringList.Create;
  document := WebBrowser1.Document as IHTMLDocument2;
  lst.Text := trim(document.body.innertext);
//  ss := trim(copy(lst.Text,pos(trim('วันหมดสิทธิ'), lst.Text)+11,1));
//  if (pos(trim('ไม่พบข้อมูลของ'), lst.Text) > 0)
  if (pos(trim('ไม่พบข้อมูลของเลขบัตรประชาชน'), lst.Text) > 0)
    or (pos(trim('ไม่พบข้อมูลของหมายเลขบัตรประชาชนนี้'), lst.Text) > 0)
    or (pos(trim('ลาออก'), lst.Text) > 0)
    or (trim(copy(lst.Text,pos(trim('วันหมดสิทธิ'), lst.Text)+11,1)) = '') then
  begin
    HospCd := '';
//    FindText('ไม่พบข้อมูลของ');

    lst.Free;

//    if TranferPT = true then
      goto l1;
//    else
//      exit;
  end
  else
  if (pos(trim('สำนักงานหลักประกันสุขภาพแห่งชาติ'), lst.Text) > 0)
    and (pos(trim('เป็นผู้พิการ'), lst.Text) > 0) then
      HospCd := 'WEL74'
  else
  if (pos(trim('กล้วยน้ำไท'), lst.Text) = 0) and (pos(trim('เป็นผู้พิการ'), lst.Text) > 0) then
    HospCd := 'nonknt'
  else
  //ปิด 7/12/2565 พก ให้เบิกเป็น ปกส ได้  พี่bird บอก ไม่ได้เบิก uc แล้ว
  {if (pos(trim('กล้วยน้ำไท'), lst.Text) > 0) and (pos(trim('เป็นผู้พิการ'), lst.Text) > 0) then
    HospCd := 'SSS'
  else}
  if (pos(trim('กล้วยน้ำไท'), lst.Text) > 0) then
    HospCd := '11583'
  else
  if pos(trim('กล้วยน้ำไท'), lst.Text) = 0 then
    HospCd := 'OthSSS';

  {if copy(lst.Text,pos('วันที่ออกบัตร', lst.Text)+13,1) <> '-' then
  begin
    sDdate_start := copy(lst.Text,pos('วันที่ออกบัตร', lst.Text)+13,10);
    Ddate_start := StrToInt(Copy(sDdate_start,1,2));
    Mdate_start := StrToInt(Copy(sDdate_start,4,2));
    Ydate_start := StrToInt(Copy(sDdate_start,7,4));
    SS := FormatDateTime('dd/mm/yyyy', StrToDate(IntToStr(Ddate_start)+'/'+IntToStr(Mdate_start)+'/'+IntToStr(Ydate_start-543))); //mm/dd/yyyy
    SSO_datestart := StrToDate(SS);
  end;}

  //วันเริ่มสิทธิ
  if trim(copy(lst.Text,pos('วันเริ่มสิทธิ', lst.Text)+13,1)) <> '-' then
  begin
    sDdate_start := trim(copy(lst.Text,pos('วันเริ่มสิทธิ', lst.Text)+13,10));
    Ddate_start := StrToInt(Copy(sDdate_start,1,2));
    Mdate_start := StrToInt(Copy(sDdate_start,4,2));
    Ydate_start := StrToInt(Copy(sDdate_start,7,4));
    SS := FormatDateTime('dd/mm/yyyy', StrToDate(IntToStr(Ddate_start)+'/'+IntToStr(Mdate_start)+'/'+IntToStr(Ydate_start-543))); //mm/dd/yyyy
    SSO_datestart := StrToDate(SS);

    if SSO_datestart <> 0 then
    begin
      sDdate_start := FormatFloat('0000',Ydate_start)+FormatFloat('00',Mdate_start)+FormatFloat('00',Ddate_start); //mm/dd/yyyy
      Dateserver := '';
      Dateserver := FormatDateTime('dd/mm/yyyy',dm_master.GetDateTime);
      if StrToDate(Dateserver) < SSO_datestart  then
      begin
        HospCd := '';
      //    FindText('ไม่พบข้อมูลของ');
        SSO_date_no_start :=  FormatDateTime('dd mmmm yyyy', StrToDate(IntToStr(Ddate_start)+'/'+IntToStr(Mdate_start)+'/'+IntToStr(Ydate_start)));//Ddate_start+'/'+Mdate_start+'/'+Ydate_start;//formatdatetime('dd-mm-yyyy',SSO_datestart);
        lst.Free;

      //    if TranferPT = true then
          goto l1;
      //    else
      //      exit;
      end
    end;
  end;

  if pos(trim('จนสิ้นสุดความเป็นผู้ประกันตน'), lst.Text) > 0 then
  begin
    SSO_Expdate := 0;
    sSSO_Expdate := '';
  end
  else
//  if copy(lst.Text,pos(trim('บัตรหมดอายุ'), lst.Text)+11,1) <> '-' then
//  ShowMessage(trim(copy(lst.Text,pos(trim('วันหมดสิทธิ'), lst.Text)+11,1)));
//  ShowMessage(trim(copy(lst.Text,pos(trim('วันหมดสิทธิ'), lst.Text)+11,1)));
  if (trim(copy(lst.Text,pos(trim('วันหมดสิทธิ'), lst.Text)+11,1)) <> '-')
    or (trim(copy(lst.Text,pos(trim('วันหมดสิทธิ'), lst.Text)+11,1)) = '') then
  begin
    sDate_exp := trim(copy(lst.Text,pos(trim('วันหมดสิทธิ'), lst.Text)+11,10));
    Ddate_exp := StrToInt(Copy(sDate_exp,1,2));
    Mdate_exp := StrToInt(Copy(sDate_exp,4,2));
    Ydate_exp := StrToInt(Copy(sDate_exp,7,4));
    SS := FormatDateTime('dd/mm/yyyy', StrToDate(IntToStr(Ddate_exp)+'/'+IntToStr(Mdate_exp)+'/'+IntToStr(Ydate_exp-543))); //mm/dd/yyyy

    SSO_Expdate := StrToDate(SS);
    if SSO_Expdate <> 0 then
    begin
      sSSO_Expdate := FormatFloat('0000',Ydate_exp)+FormatFloat('00',Mdate_exp)+FormatFloat('00',Ddate_exp); //mm/dd/yyyy
      Dateserver := '';
      Dateserver := FormatDateTime('dd/mm/yyyy',dm_master.GetDateTime);
      if StrToDate(Dateserver) > SSO_Expdate  then
      begin
        Msg_SSO_date_expire :=  FormatDateTime('dd mmmm yyyy', StrToDate(IntToStr(Ddate_exp)+'/'+IntToStr(Mdate_exp)+'/'+IntToStr(Ydate_exp)));
        HospCd := '';
      end;
    end
  end
  else
    HospCd := '';

  lst.Free;
l1:
//  if TranferPT then

  Refresh_click := False;

  if (TranferPT) or (HospCd = '') then
    close;
end;

procedure TFrmCheckSSO.ClickStep(username, password: string);
var
  Documento: OleVariant;
  Elementos: OleVariant;
  i: integer;
begin
  Documento := WebBrowser1.Document as IHTMLDocument2;
  for i := 0 to Documento.body.all.length - 1 do
  begin
    Elementos := Documento.body.all.item(i);
    if (Elementos.id = 'userName') then
    begin
      WebBrowser1.OleObject.Document.getElementByID('userName').Value := username;
      WebBrowser1.OleObject.Document.getElementByID('password').Value := password;
     (WebBrowser1.Document as IHTMLDocument2).parentWindow.execScript('submitForm();', 'JavaScript')
    end;
  end;
end;

procedure TFrmCheckSSO.Timer1Timer(Sender: TObject);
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

//  Sleep(3000);
//  b_step3Click(Sender);
//
//   WebBrowser1.Navigate(
//    'https://www.sso.go.th/esv/hospital/hospital01SelectHospital.do');
//
//  step := 3;

end;

procedure TFrmCheckSSO.Timer2Timer(Sender: TObject);
begin
  Timer2.Enabled := false;

//  WebBrowser1.Navigate('https://www.sso.go.th/esv/hospital/hospital01SelectHospital.do');
  WebBrowser1.Navigate('https://esvh.sso.go.th/esvh/hospital/hospital01SelectHospital.do');

  step := 3;

//  if Refresh_click = true then
//    b_checkdata.Click;

end;

procedure TFrmCheckSSO.Timer3Timer(Sender: TObject);
begin
  Timer3.Enabled := false;
  b_checkdata.Click;
end;

procedure TFrmCheckSSO.Timer4Timer(Sender: TObject);
begin
  WebBrowser1.Silent := True;
  Timer4.Enabled := False;
end;

procedure TFrmCheckSSO.TxtSearchCIDKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    b_checkdata.Click;
end;

procedure TFrmCheckSSO.Recaptcha(Sender: TObject);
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

procedure TFrmCheckSSO.FormCreate(Sender: TObject);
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

//  step := 0;
//  b_load.Click;
  step := 0;
  try
//    WebBrowser1.Navigate
//      ('http://www.sso.go.th/hospital/login.jsp?isHospital=true');

  Timer4.Enabled := True;

//  WebBrowser1.Navigate('https://www.sso.go.th/esv/hospital/login.do');
  WebBrowser1.Navigate('https://esvh.sso.go.th/esvh/hospital/login.do');
  except

  end;
end;

procedure TFrmCheckSSO.FormShow(Sender: TObject);
begin
//  step := 0;
//  b_load.Click;
end;

procedure TFrmCheckSSO.FindText(Text : String);
var
  selection: IHTMLSelectionObject;
  textRange: IHtmlTxtRange;
  scrollpos: Integer;
  Metrics : IHTMLTextRangeMetrics;
begin
  try
    Document := WebBrowser1.Document as IHTMLDocument2;
    Selection := Document.selection;
    TextRange := selection.createRange as IHTMLTxtRange;

    TextRange.collapse(false);
    if TextRange.findText(Text, 1, 0) then begin
      TextRange.select;
      TextRange.scrollIntoView(True);
      TextRange.QueryInterface(IHTMLTextRangeMetrics, Metrics);
      if Metrics <> Nil then
        Document.parentWindow.scrollBy(0, Metrics.offsetTop);
    end;
  except

  end;
end;

//procedure TFrmCheckSSO.GetInputByName(name, value: string);
//var
//  HTMLDocument3:IHTMLDocument3;
//  input: IHtmlinputelement;
//  C: IHTMLElementCollection;
//  i :Integer;
//begin
//  HTMLDocument3 := WebBrowser1.Document as IHTMLDocument3;
//  C := HTMLDocument3.getElementsByName(name);
//  for i := 0 to c.length-1 do
//  begin
//     input := c.item(I, EmptyParam) as IHtmlinputelement;
//     input.value := value;
//  end;
//end;

procedure TFrmCheckSSO.GetInputByName(name, value: string);  //in use with chatGPT
var
  HTMLDocument3: IHTMLDocument3;
  InputElement: IHtmlInputElement;
  ElementCollection: IHTMLElementCollection;
  i: Integer;
begin
  HTMLDocument3 := WebBrowser1.Document as IHTMLDocument3;
  ElementCollection := HTMLDocument3.getElementsByName(name);

  for i := 0 to ElementCollection.length - 1 do
  begin
    if Supports(ElementCollection.item(i, EmptyParam), IHtmlInputElement, InputElement) then
    begin
      InputElement.value := value;
    end;
  end;
end;

procedure TFrmCheckSSO.WebBrowser1BeforeNavigate2(ASender: TObject;
  const pDisp: IDispatch; var URL, Flags, TargetFrameName, PostData,
  Headers: OleVariant; var Cancel: WordBool);
begin
//  WebBrowser1.Silent := True;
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

procedure TFrmCheckSSO.CallSetFieldValue(newValue:string);
var
  document: IHTMLDocument2;
  theForm: IHTMLFormElement;
  index: integer;
begin
  document := WebBrowser1.Document as IHTMLDocument2;
  theForm := GetFormByNumber(WebBrowser1.Document as IHTMLDocument2,0);
  SetFieldValue(theForm,'captcha',newValue);
end;

procedure TFrmCheckSSO.WebBrowser1DocumentComplete(ASender: TObject;
  const pDisp: IDispatch; var URL: OleVariant);
var
//  // Documento: IHTMLDocument2;
//  i, y: integer;
//  Elem: IHTMLElement;
//  Elements: IHTMLElement3;
  I, y: Integer;
  Elem: IHTMLElement;
  Elements: IHTMLElement3;

  Documento: OleVariant;
  Elementos: OleVariant;
  HTMLDocument3:IHTMLDocument3;
  C: IHTMLElementCollection;
  ix: IHTMLElement;

  img : IHTMLImgElement ;

  jpg: TJPEGImage;

  rnd : IHTMLElementRender ;

  Bmp: TBitmap;

  Element: IHTMLElement;
begin
//  if URL = 'http://www.sso.go.th/hospital/login.jsp' then
//  if URL = 'https://www.sso.go.th/esv/hospital/login.do' then
  if URL = 'https://esvh.sso.go.th/esvh/hospital/login.do' then
  begin
    step := 0;
//    GetSSOdata := False;
  end;

  if (pDisp = CurDispatch) then
  begin
    CurDispatch := nil; { clear the global variable }
    Inc(step);
    if step = 1 then
    begin
      GetInputByName('login', '221001501');
      GetInputByName('password', 'emergency');


      ////////////// old //////////////////

      //
//      img := GetImgElementById(WebBrowser1.Document,'captcha');
//      // img1 is TImage
//      img1.Height := img.height ;
//      img1.Width := img.width ;
//      rnd := img as IHTMLElementRender ;
//      rnd.DrawToDC(img1.Canvas.Handle);
//
//      //GetInputByName('captcha', 'emergency');
//
//      img1.Picture.SaveToFile(ExtractFilePath(Application.ExeName)+'captcha.jpg');
//
//      Recaptchawithfile(ExtractFilePath(Application.ExeName)+'captcha.jpg');

      /////////////////// end old //////////////////////////
      ///



       img := GetImgElementById(WebBrowser1.Document, 'captcha');

       if img <> nil then
       begin
         Bmp := TBitmap.Create;
         try
           bmp.SetSize(img.width, img.height);
//            Bmp.Width := img.width;
//            Bmp.Height := img.height;

           rnd := img as IHTMLElementRender;
           rnd.DrawToDC(Bmp.Canvas.Handle);

            // To save as JPEG
           jpg := TJPEGImage.Create;
           try
             jpg.Assign(bmp);
             jpg.CompressionQuality := 100; // Set quality to maximum
             jpg.SaveToFile(ExtractFilePath(Application.ExeName) + 'captcha.jpg');
           finally
             jpg.Free;
           end;

//            Bmp.SaveToFile(ExtractFilePath(Application.ExeName) + 'captcha.bmp');
           Recaptchawithfile(ExtractFilePath(Application.ExeName) + 'captcha.jpg');
         finally
           Bmp.Free;
         end;
       end;





      step := 2;

      HTMLDocument3 := WebBrowser1.Document as IHTMLDocument3;
//
      Timer1.Enabled := true; //art ก่อนต้องใส่ อักษรภาพ
//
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

    if step = 3 then
    begin
      Panel2.Enabled := false;
      Timer2.Enabled := true;
      Refresh_click := true;
    end;


    if (Refresh_click = true) and (step = 4) then
      Timer3.Enabled := true;

    if GetSSOdata then
    begin
      b_getdata.Click;
      FindText('เลขบัตรประชาชน');
    end;
  end;

//  if (pDisp = CurDispatch) then
//  begin
//    CurDispatch := nil; { clear the global variable }
//    inc(step);
//    if step = 1 then
//    begin
//      ClickStep('221001501', 'emergency');
//      Hide;
//    end
//    else if step = 2 then
//    begin
//      WebBrowser1.Navigate(
//        'http://www.sso.go.th/hospital/service01_for_hospital.jsp?webId=0&cat=247');
//    end
//    else if step = 3 then
//    begin
//      Document := WebBrowser1.Document as IHTMLDocument2;
////      FindText('ค้นหา');
//    end;
//
//    if GetSSOdata then
//    begin
//      b_getdata.Click;
////      FindText('หมายเหตุ');
//    end;
//
//    if step > 2 then
//      WB_ScrollTo(WebBrowser1, wbPosBottom);
//  end;
end;

procedure TFrmCheckSSO.WebBrowser1NavigateComplete2(ASender: TObject;
  const pDisp: IDispatch; var URL: OleVariant);
begin
  if CurDispatch = nil then
    CurDispatch := pDisp; { save for comparison }
end;

procedure TFrmCheckSSO.WebBrowser1ProgressChange(ASender: TObject; Progress,
  ProgressMax: Integer);
begin
//  Application.ProcessMessages;
  ProgressBar1.Max := ProgressMax;
  ProgressBar1.Position := Progress;
end;

procedure TFrmCheckSSO.Recaptchawithfile(FileName: string);
begin
  if FTesseract.TaskIsRunning then
    Exit;

  FCancelled := false;


      try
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
