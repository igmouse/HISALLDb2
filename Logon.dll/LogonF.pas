unit LogonF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, DBClient, MConnect, SConnect,
  cxTextEdit, cxControls, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxDBEdit, ExtCtrls,
  cxGraphics, jpeg, DBCtrls, Menus, cxLookAndFeelPainters,
  cxButtons, cxLabel, cxMemo, IniFiles, cxLookAndFeels, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue;//, EnJpgGr;

type
  TLogonFDLL = class(TForm)
    Image1: TImage;
    lblAppName: TcxLabel;
    cxLabel1: TcxLabel;
    cbbCompany: TcxComboBox;
    edtUser: TcxTextEdit;
    cxLabel2: TcxLabel;
    edtPassword: TcxTextEdit;
    cxLabel3: TcxLabel;
    btnOk: TcxButton;
    btnClose: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure cxDBComboBox1KeyPress(Sender: TObject; var Key: Char);
    procedure edtUserKeyPress(Sender: TObject; var Key: Char);
    procedure edtPasswordKeyPress(Sender: TObject; var Key: Char);
    procedure btnOkClick(Sender: TObject);
    procedure cbbCompanyKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }
    procedure CopyFile(const sourcefilename,targetfilename:string);
  end;

  function ShowForm(fappname,fmodule:OleVariant): OleVariant; StdCall;
  function GetModityDate(const TheFile:String):TDatetime;

implementation

uses Dataf;

const
  virus = '1=1--';

var appname,module,s:string;

{$R *.dfm}

function ShowForm(fappname, fmodule:OleVariant): OleVariant; StdCall;
var
  Form1: TLogonFDLL;
begin
  module  := string(fmodule);
  appname := string(fappname);

  dm := Tdm.Create(nil);
  Form1 := TLogonFDLL.Create(nil);
  try
    if Form1.showmodal = mrok then
       Result := dm.scm_user.fieldbyname('pb_user').asstring+'@'+
                 dm.scm_user.fieldbyname('pb_cmp_cd').asstring+'@'+
                 dm.scm_user.fieldbyname('em_cmp_cd').asstring+'@'+
                 dm.scm_user.fieldbyname('em_cd').asstring+'@'+
                 dm.scm_user.fieldbyname('dft_cmp_cd').asstring+'@'+
                 dm.scm_user.fieldbyname('dft_dep_cd').asstring+'@'+
                 dm.scm_user.fieldbyname('pb_user_type').asstring+'@'
    else
       Result := '';

  finally
    dm.SocketConnection.close;
    Form1.Free;
    dm.Free;
  end;
end;


procedure TLogonFDLL.FormCreate(Sender: TObject);
var
  Style : longint;
begin
  try
    image1.Picture.LoadFromFile(ExtractFilePath(ParamStr(0))+'images\Logon.jpg');
  finally
    Style := GetWindowLong(Handle, gwl_Style);
    if (Style and ws_Caption) = ws_Caption then
    begin
       case BorderStyle of bsSingle,
       bsSizeable: SetWindowLong(Handle, gwl_Style, Style and
                   (not (ws_Caption)) or ws_border);
       bsDialog: SetWindowLong(Handle, gwl_Style, Style and
                   (not (ws_Caption)) or ds_modalframe or ws_dlgframe);
       end;
       Height := Height - getSystemMetrics(sm_cyCaption);
       Refresh;
    end;
    dm.pbm_cmp.First;
    while not dm.pbm_cmp.Eof do
    begin
      cbbCompany.Properties.Items.Add(dm.pbm_cmp.fieldbyname('pb_cmp_des').value);
      dm.pbm_cmp.Next;
    end;
    lblappname.caption := ' '+appname;
  end;
end;

procedure TLogonFDLL.edtUserKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
     SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
end;

procedure TLogonFDLL.edtPasswordKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
     btnOkClick(sender);
end;

procedure TLogonFDLL.cxDBComboBox1KeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
     SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
end;

procedure TLogonFDLL.btnOkClick(Sender: TObject);
var FileIni : TIniFile;
begin
  if Pos(virus, edtUser.text) > 0 then exit;
  dm.pbm_cmp.Locate('pb_cmp_des',cbbCompany.Text,[]);
  s := 'SELECT SCM_USER.*,SCM_USER_DETAIL.* FROM SCM_USER'
      +' INNER JOIN SCM_USER_DETAIL ON SCM_USER.PB_USER = SCM_USER_DETAIL.PB_USER'
      +' WHERE SCM_USER_DETAIL.PB_CMP_CD = '''+dm.pbm_cmp.fieldbyname('PB_CMP_CD').value+''''
      +' AND SCM_USER.PB_USER = '''+edtUser.text+''''
      +' AND SCM_USER.PB_USER_PWD = '''+edtPassword.text+''''
      +' AND SCM_USER.PB_USER_TYPE <> ''USERTYPE2''';
  if trim(module) <> '' then
     s := s +' AND '+module+'  = ''1''';
  dm.scm_user.data := dm.scm_user.datarequest(s);

  if not dm.scm_user.IsEmpty then
  begin
    FileIni := TIniFile.Create(ExtractFilePath(ParamStr(0))+'Config\ConfigUser.ini');
    if fileini <> nil then
    begin
      FileIni.WriteString('User', 'User', dm.scm_user.fieldbyname('pb_user').AsString);
      FileIni.WriteString('User', 'Usercmpcd', dm.scm_user.fieldbyname('pb_cmp_cd').AsString);
      FileIni.WriteString('User', 'Emcd',      dm.scm_user.fieldbyname('Em_cd').AsString);
      FileIni.WriteString('User', 'Emcmpcd',   dm.scm_user.fieldbyname('Em_cmp_cd').AsString);
      FileIni.WriteString('User', 'Dftcmpcd',  dm.scm_user.fieldbyname('dft_cmp_cd').AsString);
      FileIni.WriteString('User', 'Dftdepcd',  dm.scm_user.fieldbyname('dft_dep_cd').AsString);
      FileIni.WriteString('User', 'Usertype',  dm.scm_user.fieldbyname('pb_user_type').AsString);
      FileIni.Free;
    end;
    modalresult := mrok;
  end
  else
    messagedlg('คุณไม่มีสิทธิเข้าใช้ระบบได้',mterror,[mbok],0);
end;

procedure TLogonFDLL.cbbCompanyKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
     SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
end;

function GetModityDate(const TheFile:String):TDatetime;
var
  filedate:integer;
begin
  result := 0;
  filedate := FileAge(TheFile);
  if filedate <> -1 then
    result := FileDateToDateTime(filedate);
end;

procedure TLogonFDLL.copyfile(const sourcefilename,targetfilename:string);
Var
  S, T: TFileStream;
Begin
  S := TFileStream.Create( sourcefilename, fmOpenRead );
  try
    T := TFileStream.Create( targetfilename,
                             fmOpenWrite or fmCreate );
    try
      T.CopyFrom(S, S.Size ) ;
    finally
      T.Free;
    end;
  finally
    S.Free;
  end;
  //type II
  //Movefileex(Pchar(s), Pchar(t),MOVEFILE_DELAY_UNTIL_REBOOT);  //MOVEFILE_COPY_ALLOWED
end;

{procedure TLogonFDLL.copyfile(const sourcefilename, targetfilename: string);
var
  FromF, ToF: file;
  NumRead, NumWritten: integer; 
  Buffer: array[1..2048] of Byte;
begin
  AssignFile(FromF, sourcefilename) ;
  Reset(FromF, 1) ;
  AssignFile(ToF, targetfilename) ;
  Rewrite(ToF, 1) ;
  repeat
   BlockRead(FromF, Buffer, SizeOf(Buffer), NumRead) ;
   BlockWrite(ToF, Buffer, NumRead, NumWritten) ;
  until (NumRead = 0) or (NumWritten <> NumRead) ;
  CloseFile(FromF) ;
  CloseFile(ToF) ;
end;     }

procedure TLogonFDLL.FormShow(Sender: TObject);
var
  h: THandle;
  Struct: TOFSTRUCT;
  lastwrite: integer;
  sd,td: TDateTime;
  msgtxt:string;
  i:integer;
  S, T: TFileStream;
begin
  i := 0;
  msgtxt := 'Upgrade List'+#13;
  dm.scm_update_list.Data := dm.scm_update_list.DataRequest('SELECT * FROM SCM_UPDATE_LIST '
                                                           +'WHERE SC_UPD_STS = ''Y''');
  {while not dm.scm_update_list.eof do
  begin
    //source
    sd := GetModityDate(dm.scm_update_list.fieldbyname('SC_SOURCE_NAME').asstring);
    //target
    td := GetModityDate(ExtractFilePath(ParamStr(0))+dm.scm_update_list.fieldbyname('SC_TARGET_NAME').asstring);
    if sd > td then
    begin
      copyfile(dm.scm_update_list.fieldbyname('SC_SOURCE_NAME').asstring,ExtractFilePath(ParamStr(0))+dm.scm_update_list.fieldbyname('SC_TARGET_NAME').asstring);
      msgtxt := msgtxt + dm.scm_update_list.fieldbyname('SC_TARGET_NAME').asstring+#13;
      i := i + 1;
    end;
    dm.scm_update_list.next;
  end;}
  if i > 0 then
     messagedlg(msgtxt,mtinformation,[mbok],0);
end;

end.
