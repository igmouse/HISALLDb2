unit PasswordUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, Menus,
  cxLookAndFeelPainters, cxButtons, DB, DBClient, CommonKHS, siComp, cxGraphics,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, OleCtrls, {DPFPCtlXLib_TLB,} SuperObject, IdHttp, msxml, IdURI,
  EmployeeDTOUnit, cxLabel, ExtCtrls, AppWebServiceUnit, StrUtils;

type
  TfrmLogin = class(TForm)
    e_user: TcxTextEdit;
    e_password: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    cds_user_detail: TClientDataSet;
    siLang1: TsiLang;
    Label3: TLabel;
    cxLabel1: TcxLabel;
    Timer1: TTimer;
    procedure b_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure e_passwordKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure VerificationComplete(ASender: TObject;
      const pFeatureSet, pStatus: IDispatch);
    procedure Timer1Timer(Sender: TObject);
    procedure e_userKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);

  private
    { Private declarations }
  public
    { Public declarations }
    login_sum: integer;
    sWhere: string;
    //function GetService(const AURL, AJson: string): TEmployeeDTO;
    //FFingerScans
  end;

var
  frmLogin: TfrmLogin;

implementation

{$R *.dfm}

uses dmMasterUnit;

procedure TfrmLogin.b_okClick(Sender: TObject);
begin
  {cds_user_detail.CommandText :=  'select a.pb_reg_sts, a.dft_dep_cd '+
                                  'from '+
                                  'scm_user_detail a '+
                                  'inner join scm_user b on(a.pb_user=b.pb_user) '+
                                  'where a.pb_user='+QtdStr(e_user.Text, ' and b.pb_user_pwd=')+
                                  QtdStr(e_password.Text, ' and a.pb_cmp_cd=')+
                                  QtdStr(user.pb_cmp_cd, '');}
  //if (user.pb_cmp_cd='1') or (user.pb_cmp_cd='48') or (user.pb_cmp_cd='27') or (user.pb_cmp_cd='15')  or (user.pb_cmp_cd='23') then
  //begin
   if (trim(e_user.Text)='') then
   begin
     MessageDlg('กรุณาใส่ user', mtError, [mbOK], 0);
     exit;
   end;


   if (trim(e_password.Text)='') then
   begin
     MessageDlg('กรุณาใส่ Password', mtError, [mbOK], 0);
     exit;
   end;

//   cds_user_detail.CommandText :=  'select a.pb_reg_sts, a.dft_dep_cd '+
//                                    'from '+
//                                    'scm_user_detail a '+
//                                    'inner join scm_user b on(a.pb_user=b.pb_user) '+
//                                    'where a.pb_user='+QtdStr(e_user.Text, ' and b.pb_user_pwd=')+
//                                    QtdStr(e_password.Text, ' and a.pb_cmp_cd=')+
//                                    QtdStr(user.pb_cmp_cd, ' and b.pb_disable_sts <> ''Y'' ');

   cds_user_detail.CommandText :=  'select a.pb_reg_sts, a.dft_dep_cd '+
                                    'from scm_user_detail a '+
                                    'inner join scm_user b on(a.pb_user=b.pb_user) '+
                                    'where a.pb_user='''+e_user.Text+''' and b.pb_user_pwd='''+e_password.Text+''' '+
//                                    ''+IfThen(sWhere <> '', 'and b.reg_approve = ''Y'' ')+' '+
                                    'and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and b.pb_disable_sts <> ''Y'' '+
                                    ''+sWhere+' ';

  //end;
  {else
  begin
    cds_user_detail.CommandText :=  'select a.pb_reg_sts, a.dft_dep_cd '+
                                    'from '+
                                    'scm_user_detail a '+
                                    'inner join scm_user b on(a.pb_user=b.pb_user) '+
                                    'where a.pb_user='+QtdStr(e_password.Text, ' and b.pb_user_pwd=')+
                                    QtdStr(e_password.Text, ' and a.pb_cmp_cd=')+
                                    QtdStr(user.pb_cmp_cd, '');
    e_user.Text := e_password.Text;
  end;}
  cds_user_detail.Data := cds_user_detail.DataRequest(cds_user_detail.CommandText);
  if cds_user_detail.IsEmpty then
  begin
    //if cds_user_detail.FieldByName('') =REG_DEP then
    if login_sum<3 then
    begin
      if MessageDlg('ผู้ใช้ไม่ถูกต้อง', mtError, [mbOK], 0)=id_ok then
      begin
        login_sum  := login_sum+1;
        exit;
      end;
    end
    else
    begin
      MessageDlg('บันทึกไม่สำเร็จโปรดติดต่อผู้ดูแลระบบ', mtWarning, [mbOK], 0);
      cds_user_detail.close;
      ModalResult := mrCancel;
      exit;
    end;
  end
  else
  begin
    if trim(cds_user_detail.FieldByName('pb_reg_sts').AsString)='2' then
    begin
      MessageDlg('ผู้ใช้ไม่ถูกต้อง', mtError, [mbOK], 0);
      exit;
    end;
  end;
  cds_user_detail.close;
  ModalResult := mrOk;
end;

procedure TfrmLogin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  sWhere := '';
end;

procedure TfrmLogin.FormShow(Sender: TObject);
begin
  e_user.SetFocus;
  cxLabel1.Caption := '';
  Timer1.Enabled := false;
  login_sum := 1;
end;

{function TfrmLogin.GetService(const AURL, AJson: string): TEmployeeDTO;
var
  i: integer;
  //ctx: TSuperRttiContext;
  Obj, ss: ISuperObject;
  req: IXMLHttpRequest;
  IdHTTP: TIdHTTP;
  jsonToSend: TStringStream;
  s: string;
  sd: TSuperRttiContext;
  EMP: TEmployeeDTO;
begin
  IdHTTP := TIdHTTP.Create(nil);
  jsonToSend := TStringStream.Create();
  try
    try
      IdHTTP.Get(TIdURI.URLEncode(AURL), jsonToSend);
      s := TEncoding.UTF8.GetString(jsonToSend.Bytes);
      ss := SO(s);
      sd := TSuperRttiContext.Create;
      EMP := sd.AsType<TEmployeeDTO>(ss);
      result := EMP;
    except
      ShowMessage('มีความผิดพลาดเกิดขึ้น');
    end;
  finally
    jsonToSend.Free;
    IdHTTP.Free;
  end;
end;}


procedure TfrmLogin.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled := false;
  cxlabel1.Caption := '';

end;

procedure TfrmLogin.VerificationComplete(ASender: TObject;
  const pFeatureSet, pStatus: IDispatch);
var
  template : TBytes;
  Feature : TBytes;
  FeatureSet: Variant;
  Res: IDispatch;
  xRes: Variant;
  xVerified : Boolean;
  i: integer;
  s: string;
  d: string;
  a: byte;
  EMP: TEmployeeDTO;
begin
  FeatureSet := pFeatureSet;
  Feature := FeatureSet.Serialize;
  d := '[';
  for a in Feature do
  begin
    d := d+inttostr(a)+',';
  end;
  d[length(d)] := ']';
  s := '{"CompanyCode":"'+user.pb_cmp_cd+'", "DepartmentCode":"'+DefaultDepartment.REG+'", "FeatureSet":'+d+'}';
  //label1.Caption := PostJsonService('http://localhost/FingerScanService/api/FingerScan/VarifyFingerScan', s);
  EMP := GetService(DefaultDepartment.URI +'VarifyFingerScan?featureSetDto='+s, s);
  e_user.Text := EMP.UserCode;
  e_password.Text := EMP.UserPassword;
  if (EMP.UserCode='') or (EMP.UserPassword='') then
  begin
    cxLabel1.Caption := 'ลองใหม่อีกครั้ง';
    Timer1.Enabled := true;
    exit;
  end;
  cxLabel1.Caption := '';
  b_okClick(nil);
end;

procedure TfrmLogin.e_passwordKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       b_okClick(nil);
                     end;
        end;
end;

procedure TfrmLogin.e_userKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       e_password.SetFocus;
                     end;
        end;
end;

end.
