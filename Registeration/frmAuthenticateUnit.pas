unit frmAuthenticateUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms, Dialogs, ExtCtrls, StdCtrls,
  InvokeRegistry, Rio, SOAPHTTPClient, Mask,{ dxGDIPlusClasses,}
  ComCtrls, JPEG, frxClass, ppParameter, ppDesignLayer, ppBands, ppCtrls,
  ppPrnabl, ppClass, ppCache, ppComm, ppRelatv, ppProd, ppReport, EnPngGr, DateUtils, wininet,
  DB, DBClient;

type
  SmartCardResultRecord = record
    CID: string;
  end;

type
  TAuthenticateFrm = class(TForm)
    HTTPRIO1: THTTPRIO;
    sPanel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label20: TLabel;
    BtSearch: TButton;
    BtClear: TButton;
    TxtPid: TEdit;
    TxtSearchCID: TMaskEdit;
    TxtToken: TEdit;
    sStatusBar1: TStatusBar;
    GroupBox1: TPanel;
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
    GroupBox2: TPanel;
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
    TxtSTATUS: TEdit;
    Button3: TButton;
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
    cds_temp: TClientDataSet;
    procedure BtSearchClick(Sender: TObject);
    procedure BtClearClick(Sender: TObject);
    procedure TxtSearchCIDKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure HTTPRIO1BeforeExecute(const MethodName: string;
      SOAPRequest: TStream);
  private
    Initialized: boolean;
    TokenPid : string;

    { Private declarations }
  public
    { Public declarations }
  end;

var
  AuthenticateFrm: TAuthenticateFrm;

  SmartCardResult: SmartCardResultRecord;
  TCID: string;

implementation

{$R *.dfm}

uses UCWSTokenP11, OldPTReferUnit;{, defs, ConvertHex;}

function convertsttodate(s : string) : string;
const
//  NumT:array[0..9]of string=('๐','๑','๒','๓','๔','๕','๖','๗','๘','๙');
  MonT:array[0..12]of string=('00','มกราคม','กุมภาพันธ์','มีนาคม','เมษายน',
        'พฤษภาคม','มิถุนายน','กรกฎาคม','สิงหาคม','กันยายน',
        'ตุลาคม','พฤศจิกายน','ธันวาคม');
var
  y11,m11,d11 : Integer;
begin
  if s <> '' then
  begin
    d11 := StrToInt(Copy(s,7,2));
    m11 := StrToInt(Copy(s,5,2));
    y11 := StrToInt(Copy(s,1,4)); // dd/mm/yyyy
  //  s := FormatDateTime('dd/mm/yyyy', StrToDate(s)); //mm/dd/yyyy
    Result := IntToStr(d11)+' '+MonT[m11]+' '+IntToStr(y11);
  end
  else
    Result := '';
end;

function convertsttodateKS(s: string): string;
const
  // NumT:array[0..9]of string=('๐','๑','๒','๓','๔','๕','๖','๗','๘','๙');
  MonT: array [0 .. 12] of string = ('00','มกราคม', 'กุมภาพันธ์', 'มีนาคม',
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

procedure TAuthenticateFrm.BtSearchClick(Sender: TObject);
var
  nhsoD : nhsoDataSetC1;
  SearchCID, SexName : String;
begin
  try
    SearchCID := '';
    SearchCID := StringReplace(TxtSearchCID.Text, '-', '', [rfReplaceAll]);

    {if TokenPid = '' then
    begin
      ShowMessage('ไม่พบเลขประจำตัวประชำชนผู้ใช้งำนระบบ');
      exit;
    end;

    if TxtToken.text = '' then
    begin
      ShowMessage('ไม่พบ Token');
      exit;
    end;}
    try
//      HTTPRIO1.HTTPWebNode.ConnectTimeout:=30000;
//      HTTPRIO1.HTTPWebNode.SendTimeout:=30000;
//      HTTPRIO1.HTTPWebNode.ReceiveTimeout:=30000;
      nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID(TokenPid,TxtToken.text,SearchCID);
    Except
      BtClearClick(Sender);
      raise Exception.Create('Internet อาจมีปัญหา ไม่สามารถตรวจสอบได้ในขณะนี้ กรุณาลองใหม่');
    end;
//    ShowMessage(nhsoD.ws_status);
    if (nhsoD.ws_status = 'NHSO-00003')then
    begin
      ShowMessage('ไม่มีสิทธิเข้าใช้งาน'+#13+'กรุณา Login ใหม่ด้วยโปรแกรมของ สปสช. ');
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
//    nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID('3340100606981','a6n2zb66ef5225',TxtSearchCID.Text);
    // General Info
//        ShowMessage(nhsoD.count_select.ToString);
//        ShowMessage(nhsoD.paid_model);
        TCID := nhsoD.person_id;

        TxtCID.Text := nhsoD.person_id;
        TxtTitle.Text := nhsoD.title_name;
        TxtFirstname.Text := nhsoD.fname;
        TxtLastname.Text := nhsoD.lname;
        TxtSTATUS.Text := nhsoD.status_desc;

        if copy(nhsoD.birthdate, 5, Length(nhsoD.birthdate)) = '0000' then
          TxtBirthdate.Text := trim(copy(convertsttodate(Copy(nhsoD.birthdate ,1, 4)+'0101'),3,length(convertsttodate(Copy(nhsoD.birthdate ,1, 4)+'0101'))))  //copy(s[0],1,length(s[0])-3)
        else
          TxtBirthdate.Text := trim(copy(convertsttodate(nhsoD.birthdate),3,length(convertsttodate(nhsoD.birthdate))));  //copy(s[0],1,length(s[0])-3)

        TxtNation.Text := nhsoD.nation;
        if nhsoD.sex = '1' then SexName := 'ชาย';
        if nhsoD.sex = '2' then SexName := 'หญิง';
        TxtSex.Text := SexName;
        TxtMoo.Text := nhsoD.primary_moo;
        TxtTumbon.Text := nhsoD.primary_tumbon_name;
        TxtAmphur.Text := nhsoD.primary_amphur_name;
        TxtProvince.Text := nhsoD.primary_province_name;

        // Inscl Info
        TxtCardid.Text := nhsoD.cardid;
        Txtstartdate.Text := nhsoD.startdate;
        try
          if nhsoD.expdate = 'NoExp' then
            TxtExpdate.Text := '-'
          else
            TxtExpdate.Text := convertsttodate(nhsoD.expdate);
  //          TxtExpdate.Text := nhsoD.expdate;//convertsttodate(nhsoD.expdate);
        except
          nhsoD.expdate := 'NoExp';
          TxtExpdate.Text := '-'
        end;

        Txtstartdate.Text := convertsttodate(nhsoD.startdate);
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

        ChkAuthenHos_cd := nhsoD.hmain;
        ChkAuthen_code := nhsoD.maininscl;
        Sub_rights := nhsoD.subinscl;

        try
          if copy(nhsoD.birthdate, 5, Length(nhsoD.birthdate)) = '0000' then
            Uc_Birth := '01/01/' + IntToStr(strtoint(Copy(nhsoD.birthdate, 1, 4)) - 543)
          else
            Uc_Birth := Copy(nhsoD.birthdate, 7, 2) + '/' + Copy(nhsoD.birthdate, 5, 2) + '/' + IntToStr(strtoint(Copy(nhsoD.birthdate, 1, 4)) - 543);

          OldPTReferUnit.CouponAge := YearsBetween(now, StrToDate(Uc_Birth));

        except
          Uc_Birth := '';
          OldPTReferUnit.CouponAge := 0;
        end;

        Authen_ExpDate := nhsoD.expdate;
        Authen_success := true;
//        BtPrint.Click;
      end;
    end;
  except
    ShowMessage('ติดต่อ Web service ของ สปสช. ไม่ได้');
  end;
end;

procedure TAuthenticateFrm.Button3Click(Sender: TObject);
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

procedure TAuthenticateFrm.BtClearClick(Sender: TObject);
begin
  TCID := '';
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

  ChkAuthenHos_cd := '';
  ChkAuthen_code := '';
  Sub_rights := '';
  Authen_ExpDate := '';
  Authen_success := False;

  TxtSearchCID.SetFocus;
end;

procedure TAuthenticateFrm.FormActivate(Sender: TObject);
begin
//  TxtSearchCID.SetFocus;
  sPanel2.SetFocus;

  if TxtSearchCID.Text <> '' then
    BtSearchClick(Sender);
end;

procedure TAuthenticateFrm.FormCreate(Sender: TObject);
var
  TokenFile : String;
  s: TStringList;
  x : string;
  Sql: string;
begin
//  Application.OnIdle := ProcessEvents;
  Initialized := false;

  TokenPid := '';
//  TokenFile := 'x.txt';
  TokenFile := 'c:\NHSOAuthen\nhso_token.txt';
//  TokenFile := 'c:\NHSOAuthen4_2017\NHSOAuthen4.2017\nhso_token.txt';
//  TokenFile := 'nhso_token.txt';

  Sql := 'SELECT PB_TOKEN FROM PBM_TOKEN WHERE PB_TYPE = ''UC'' ';
  cds_temp.Close;
  cds_temp.CommandText := Sql;
  cds_temp.Open;



//  if FileExists(TokenFile) then
//  begin
    s := TStringList.Create;
    try
//      s.Loadfromfile(TokenFile);
      s.Text := cds_temp.FieldByName('PB_TOKEN').AsString;
      x := s.Text;
      x := StringReplace(x, '#', ',', [rfReplaceAll]);
      s.CommaText := x;
      TokenPid := s[0];
      TxtPid.Text := copy(s[0],1,length(s[0])-3)+'XXX';
      TxtToken.Text := s[1];
    finally
      s.Free;
    end;
//  end
//  else
//  begin
//    ShowMessage('ไม่พบไฟล์ nhso_token.txt ใน Path: c:\NHSOAuthen\');
//    close;
//  end;
end;

procedure TAuthenticateFrm.HTTPRIO1BeforeExecute(const MethodName: string;
  SOAPRequest: TStream);
var
 timeout:integer;
begin
 timeout:=30000;
 InternetSetOption(nil, INTERNET_OPTION_CONNECT_TIMEOUT, Pointer(@timeout), SizeOf(timeout));
 InternetSetOption(nil, INTERNET_OPTION_SEND_TIMEOUT, Pointer(@timeout), SizeOf(timeout));
 InternetSetOption(nil, INTERNET_OPTION_RECEIVE_TIMEOUT, Pointer(@timeout), SizeOf(timeout));

end;

procedure TAuthenticateFrm.TxtSearchCIDKeyPress(Sender: TObject; var Key: Char);
begin
  if key = chr(13) then
    BtSearchClick(Sender);
end;

end.
