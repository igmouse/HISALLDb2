unit UserLoginUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, Menus, cxLookAndFeelPainters, StdCtrls, cxButtons,
  cxMaskEdit, cxDropDownEdit, cxTextEdit, ExtCtrls, cxControls,
  cxContainer, cxEdit, cxLabel, DB, DBClient, CommonKHS, MSI_Common,
  MSI_Machine, cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, CheckPassword, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, OleCtrls,
  {DPFPCtlXLib_TLB, }EmployeeDTOUnit, AppWebServiceUnit, MSI_Network, StrUtils, shellapi;

type
  TFrmUserLogin = class(TForm)
    Panel1: TPanel;
    e_user: TcxTextEdit;
    e_password: TcxTextEdit;
    cb_company: TcxComboBox;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    l_hospital: TLabel;
    l_user: TLabel;
    l_password: TLabel;
    img_main: TImage;
    l_caption: TLabel;
    pbm_cmp: TClientDataSet;
    dpbm_cmp: TDataSource;
    cds_pro: TClientDataSet;
    mt_machine: TMiTeC_Machine;
    Label1: TLabel;
    cxLabel1: TcxLabel;
    Timer1: TTimer;
    Shape1: TShape;
    cds: TClientDataSet;
    Network: TMiTeC_Network;
    procedure FormCreate(Sender: TObject);
    procedure b_okClick(Sender: TObject);
    procedure e_passwordKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure cb_companyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormDestroy(Sender: TObject);
    procedure DPFPVerificationControl1Complete(ASender: TObject;
      const pFeatureSet, pStatus: IDispatch);
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Count: integer;
    L: TStringList;
    us: TUserInfomation;
    V: OleVariant;
    procedure Login;
  end;

var
  FrmUserLogin: TFrmUserLogin;

function LoginUser(ACaption, Ahospital, Auser, Apwd, Aimg, xuser, xpassword :String; xdef_user:integer): OleVariant;

implementation

uses dmMasterUnit;

{$R *.dfm}

function GetVersion(sFileName: string): string;
var
  VerInfoSize: DWORD;
  VerInfo: Pointer;
  VerValueSize: DWORD;
  VerValue: PVSFixedFileInfo;
  Dummy: DWORD;
begin
  VerInfoSize := GetFileVersionInfoSize(PChar(sFileName), Dummy);
  GetMem(VerInfo, VerInfoSize);
  GetFileVersionInfo(PChar(sFileName), 0, VerInfoSize, VerInfo);
  VerQueryValue(VerInfo, '\', Pointer(VerValue), VerValueSize);
  with VerValue^ do
  begin
    Result := IntToStr(dwFileVersionMS shr 16);
    Result := Result + '.' + IntToStr(dwFileVersionMS and $FFFF);
    Result := Result + '.' + IntToStr(dwFileVersionLS shr 16);
    Result := Result + '.' + IntToStr(dwFileVersionLS and $FFFF);
  end;
  FreeMem(VerInfo, VerInfoSize);
end;

procedure MapDrive(DriveToMap:STRING;PathOfServer:String);
Var
  NRW: TNetResource;
  u,p: PAnsiChar;
Begin
  With NRW Do
    Begin
      dwType := RESOURCETYPE_ANY;
      lpLocalName := pchar(DriveToMap);
      lpRemoteName := pchar(PathOfServer);
      lpProvider := Nil;
    End;
  WNetAddConnection2(NRW, 'qsecofr','administrator',CONNECT_UPDATE_PROFILE);
End;

function LoginUser(ACaption, Ahospital, Auser, Apwd, Aimg, xuser, xpassword :String; xdef_user:integer): OleVariant;
begin
  try
    FrmUserLogin := TFrmUserLogin.Create(application);

    with FrmUserLogin do
    begin
      l_caption.Caption := ACaption;
      l_hospital.Caption := Ahospital;
      l_user.Caption := Auser;
      l_password.Caption := Apwd;
      if xdef_user=1 then
      begin
        e_user.Text := xuser;
        e_password.Text := xpassword; 
      end;

      if FileExists(Aimg) then
        img_main.Picture.LoadFromFile(Aimg);
      FrmUserLogin.Width := Screen.WorkAreaWidth;
      FrmUserLogin.Height := Screen.WorkAreaHeight;
      FrmUserLogin.Top := Screen.WorkAreaTop;
      FrmUserLogin.Left := Screen.WorkAreaLeft;

      //ShowMessage('CHANA3');
      if FrmUserLogin.ShowModal=id_ok then
      begin
        //ShowMessage('CHANA2');
        Result := VarArrayCreate([0, 16], varOleStr);
        //ShowMessage('CHANA1');

        result[0] := V[0];//pbm_cmp.fieldbyname('pb_cmp_cd').AsString;
        result[1] := cb_company.Text;
        result[2] := V[9]; //pbm_cmp.fieldbyname('PB_CMP_DES_ENG').AsString;

        result[3] := e_user.Text;
        result[4] := e_password.Text;
        result[5] := V[7];//pbm_cmp.fieldbyname('USER_DES').AsString;
        result[6] := V[8];//pbm_cmp.fieldbyname('USER_DES_E').AsString;

        result[7] := V[1];//pbm_cmp.fieldbyname('EM_CD').AsString;
        result[8] := V[2];//pbm_cmp.fieldbyname('Em_cmp_cd').AsString;

        result[9] := V[3]; //pbm_cmp.fieldbyname('dft_cmp_cd').AsString;
        result[10] := V[4];//pbm_cmp.fieldbyname('dft_dep_cd').AsString;
        result[11] := V[5];

        result[12] := V[6];//pbm_cmp.fieldbyname('pb_user_type').AsString;

        if VarToStr(V[10])='' then
          result[13] := 0
        else
          result[13] := V[10];//pbm_cmp.fieldbyname('pb_reg_sts').AsInteger;

        if VarToStr(V[11])='' then
          result[14] := 0
        else
          result[14] := V[11];

          //result[13] := V[10];//pbm_cmp.fieldbyname('pb_finopd_sts').AsInteger;
        if VarToStr(V[12])='' then
          result[15] := 0
        else
          result[15] := V[12];

          //result[14] := V[11];//pbm_cmp.fieldbyname('pb_finipd_sts').AsInteger;
        if VarToStr(V[13])='' then
          result[16] := 0
        else
          result[16] := V[13];

          //result[15] := V[12];//pbm_cmp.fieldbyname('pb_icd109_sts').AsInteger;

        {result[0] := cds_pro.fieldbyname('pb_cmp_cd').AsString;
        result[1] := cb_company.Text;
        result[2] := cds_pro.fieldbyname('PB_CMP_DES_ENG').AsString;

        result[3] := e_user.Text;
        result[4] := e_password.Text;
        result[5] := cds_pro.fieldbyname('USER_DES').AsString;
        result[6] := cds_pro.fieldbyname('USER_DES_E').AsString;

        result[7] := cds_pro.fieldbyname('EM_CD').AsString;
        result[8] := cds_pro.fieldbyname('Em_cmp_cd').AsString;

        result[9] := cds_pro.fieldbyname('dft_cmp_cd').AsString;
        result[10] := cds_pro.fieldbyname('dft_dep_cd').AsString;

        result[11] := cds_pro.fieldbyname('pb_user_type').AsString;

        result[12] := cds_pro.fieldbyname('pb_reg_sts').AsInteger;
        result[13] := cds_pro.fieldbyname('pb_finopd_sts').AsInteger;
        result[14] := cds_pro.fieldbyname('pb_finipd_sts').AsInteger;
        result[15] := cds_pro.fieldbyname('pb_icd109_sts').AsInteger;}
      end;
    end;
  finally
    FrmUserLogin.free;
  end;
end;

procedure TFrmUserLogin.FormCreate(Sender: TObject);
const
  TRANSLATION_INFO = '\\VarFileInfo\\Translation';
var
//  Blank            : DWORD;
  FVersionInfo     : PChar;
  VersionNumber    : PChar;
  FVersionInfoSize : integer;
  ResultLen        : UInt;
  lpdwhandle       : DWord;
  dwHandle         : integer;
  PTranslationTable: pointer;
  stranslationkey  : string;
  AppVer,NewVer:String;
//  AppVerYr, AppVerMonth, AppVer
  Appdate: TDatetime;
  outApp: boolean;
  comparefile: integer;
  comparefilebydate: boolean;
  sFileServer, sFileLocal, sFileChange, sBackuptoname: string;
  sTofilelocation: string;
  sIconlocation: string;

  procedure backup_copy_files(sFileChange, sFileLocal, sFileServer, sTofilelocation, sBackuptoname: string);
  var
    BackupName: string;
  begin
    if FileExists(sFileLocal) then
    begin
      BackupName := SysUtils.ExtractFileName(sFileLocal);
      BackupName := ChangeFileExt(BackupName, sBackuptoname);
      RenameFile(sFileLocal, sTofilelocation+BackupName);
    end;
    dm_master.CopyAllFiles(sFileServer, sTofilelocation, true);
  end;

  procedure RunProgram(app: string);
  var
    StartInfo : TStartupInfo;
    ProcInfo : TProcessInformation;
    CreateOK : Boolean;
  begin
    { prepare the structures }
    FillChar(StartInfo, SizeOf(TStartupInfo), #0);
    FillChar(ProcInfo, SizeOf(TProcessInformation), #0);
    StartInfo.cb := SizeOf(TStartupInfo);

    { try to run the program }
    CreateOK := CreateProcess(nil, PChar(app), nil, nil, False,
                              CREATE_NEW_PROCESS_GROUP+NORMAL_PRIORITY_CLASS,
                              nil, nil, StartInfo, ProcInfo);

    { check if the program was run successfully }
    if CreateOK then
    begin
      // Here you can perform any operation once the process has been successfully created,
      // for example, waiting until the process has finished:
      WaitForSingleObject(ProcInfo.hProcess, INFINITE);
    end
    else
    begin
      raise Exception.Create('The process could not be run');
    end;

    CloseHandle(ProcInfo.hProcess);
    CloseHandle(ProcInfo.hThread);
  end;

Begin
  if HISAll_autoupdate ='Y' then
  begin
  try
////----------------------------update auto----------------------------------
    outApp := false;
    MapDrive('','\\192.168.200.51');
  //  MapDriveG('','\\172.19.8.122\g$');

    FileLo:=Copy(ParamStr(0),1,length(ParamStr(0))-Pos('\',ReverseString(ParamStr(0))));
    //check new files
    sTofilelocation := FileLo+'\KNT REPORTS\';
    sFileChange := 'reg_assign.rtm';
    sFileLocal := sTofilelocation+sFileChange;
    sFileServer :='\\192.168.200.51\his2012\01 EXE 2018\EXE\Release EXE\KNT REPORTS\'+sFileChange;
    sBackuptoname := '-'+FormatDateTime('YYYY-MM-DD HHMMSS',Now)+'.rtm';
  //                    CompareFileBydate
  //ปิดชั่วคราว
    if dm_master.CompareFileBydate(sFileLocal, sFileServer) then
      backup_copy_files(sFileChange, sFileLocal, sFileServer, sTofilelocation, sBackuptoname);

  //  comparefilebydate := dm_master.CompareFileBydate('C:\Projects\HIS\KNT NEW D14\Release EXE\KNT REPORTS\reg_assign.rtm',
  //    'C:\Projects\HIS\KNT NEW D14\Release EXE\KNT REPORTS\reg_assign_barcodePT.rtm');
  // comparefilebydate;    ใช้ compare file ถ้าใหม่กว่าให้ copy แล้ว update
        Try
         { If Not FileExists(FileLo+'\REPORT\RT06') Then
            CopyAllFiles('\\172.19.8.122\d$\SETUP\INCIDENT\REPORT\RT06',FileLo+'\REPORT\',True);
          If Not FileExists(FileLo+'\REPORT\RT07') Then
            CopyAllFiles('\\172.19.8.122\d$\SETUP\INCIDENT\REPORT\RT07',FileLo+'\REPORT\',True);
          If Not FileExists(FileLo+'\REPORT\RT08') Then
            CopyAllFiles('\\172.19.8.122\d$\SETUP\INCIDENT\REPORT\RT08',FileLo+'\REPORT\',True);  }
        Except

        End;
  //  Appdate := 0;
  //  Appdate := GetFileLastModDate(filelo+'\Nurse_Station.exe');
    AppVer := GetVersion(Application.ExeName);

    NewVer := GetVersion('\\192.168.200.51\his2012\01 EXE 2018\EXE\Release EXE\HISAll_NEW.exe');

    if (NewVer) > (AppVer) then
    begin
      if MessageDlg('พบเวอร์ชันของโปรแกรมใหม่ในระบบ ต้องการจะปรับปรุงหรือไม่', mtConfirmation, [mbYes,mbNo], 0) =  mryes then
      begin
        outApp := True;
//        RunProgram(filelo+'\UPDATER_HISALL_NEW.exe');
//        ShellExecute(handle, 'open', PCHAR(filelo+'\UPDATER_HISALL_NEW.exe'), NIL, NIL, SW_SHOWNORMAL);
        ShellExecute(0, 'runas', PChar(filelo+'\UPDATER_HISALL_NEW.exe'), nil, nil, SW_SHOWNORMAL);
  //    Timer1.Enabled:=false;
        Application.Terminate;
      end;
    end;
  except
    FileLo:=Copy(ParamStr(0),1,length(ParamStr(0))-Pos('\',ReverseString(ParamStr(0))));
    AppVer := GetVersion(Application.ExeName);
    ShowMessage('ไม่สามารถปรับปรุง Version ได้'+sLineBreak+' การใช้งานเป็น Version เก่า');
  end;
//
  if outApp = true then
    exit;
  end;
//----------------------------end update auto----------------------------------



  //mt_machine.RefreshData;
  Count := 0;
  L := TStringList.Create;
  try
  pbm_cmp.CommandText := 'select PB_CMP_CD, PB_CMP_DES from DB2ADMIN.PBM_CMP order by pb_cmp_id';
  pbm_cmp.Open;
  //pbm_cmp.Data := pbm_cmp.DataRequest(pbm_cmp.CommandText);

  cb_company.Properties.BeginUpdate;
  cb_company.Properties.Items.Clear;

  if pbm_cmp.RecordCount>0 then
  begin
    while not pbm_cmp.Eof do
    begin
      cb_company.Properties.Items.Add(pbm_cmp.FieldByName('PB_CMP_DES').AsString);
      L.Add(pbm_cmp.FieldByName('PB_CMP_CD').AsString);
      pbm_cmp.Next;
    end;
    cb_company.Properties.EndUpdate;
    pbm_cmp.Close;
    if DefaultHN.Hospital='' then
    begin
      cb_company.ItemIndex := -1;
      //cb_company.SetFocus;
    end
    else
    begin
      cb_company.ItemIndex := cb_company.Properties.Items.IndexOf(DefaultHN.Hospital);
      //e_user.SetFocus;
    end;
  end;
  finally
    pbm_cmp.Close;
  end;
end;

procedure TFrmUserLogin.FormDestroy(Sender: TObject);
begin
  L.Free;
end;

procedure TFrmUserLogin.b_okClick(Sender: TObject);
begin
  Login;
end;

procedure TFrmUserLogin.Login;
var
  s: string;
begin
//  if CheckPassword1.CheckPassword(e_user.text, e_password.text) then
//  begin
//    exit;
//  end;
  try
    {pbm_cmp.CommandText := 'SELECT A.PB_USER, B.PB_CMP_CD, B.EM_CD, B.EM_CMP_CD, '+
      'B.DFT_CMP_CD, B.DFT_DEP_CD, a.PB_USER_TYPE, '+
      '(C.PB_PFX_DES||'' ''||C.EM_NAME||'' ''||C.EM_SNAME) as USER_DES, '+
      '(C.EM_PFX_DES_ENG||'' ''||C.EM_NAME_ENG||'' ''||C.EM_SNAME_ENG) as USER_DES_E, '+
      'D.PB_CMP_DES_ENG, b.pb_reg_sts, b.pb_finopd_sts, b.pb_finipd_sts, b.pb_icd109_sts '+
      'FROM SCM_USER A '+
      'INNER JOIN SCM_USER_DETAIL B ON (A.PB_USER=B.PB_USER) '+
      'INNER JOIN EMM_EMPLOYEE C ON (C.EM_CMP_CD=B.EM_CMP_CD and C.EM_CD=B.EM_CD) '+
      'INNER JOIN PBM_CMP D ON (D.PB_CMP_CD=B.PB_CMP_CD) '+
      'WHERE b.PB_CMP_CD = '+QtdStr(L[cb_company.ItemIndex], ' ')+
      'AND a.PB_USER = '+QtdStr(e_user.text, ' ')+
      'AND a.PB_USER_PWD = '+QtdStr(e_password.text, ' ')+
      'AND a.PB_USER_TYPE <> ''USERTYPE2'' ';
    pbm_cmp.Data := pbm_cmp.DataRequest(pbm_cmp.CommandText);}

    {cds_pro.Data := cds_pro.DataRequest(VarArrayOf(['USERLOGIN', QtdStr(L[cb_company.ItemIndex], ''),
      QtdStr(e_user.text, ''), QtdStr(e_password.text, '')]));}
    //ShowMessage('CHANA1');
    V := cds_pro.DataRequest(VarArrayOf(['LOGIN_KNT', L[cb_company.ItemIndex], e_user.text, e_password.text]));
    if V[0]='' then
    //if pbm_cmp.IsEmpty then
    begin
      case Count of
        2: begin
             MessageDlg('ผู้ใช้/รหัสผ่าน ไม่ถูกต้อง', mtWarning, [mbOK], 0);
             Inc(Count);
             Exit;
           end;
        3: begin
             MessageDlg('กรุณาเข้ามาใหม่', mtError, [mbOK], 0);
             //B := true;
             ModalResult := mrCancel;
           end;
        else
        begin
          MessageDlg('ผู้ใช้/รหัสผ่าน ไม่ถูกต้อง', mtWarning, [mbOK], 0);
          Inc(Count);
        end;
        //ShowMessage('CHANA2');
        Network.RefreshData;
        //ShowMessage('CHANA3');
        //mt_Machine.RefreshData;
        //ShowMessage('CHANA4');
        s := copy(Network.IPAddresses[0]+'_'+mt_Machine.User, 1, 20);
        cds.CommandText := 'insert into scm_log(pb_user, pb_cmp_cd, pb_log_application, pb_log_type, pb_log_address)'+
               'values('+QtdStr(e_user.Text)+QtdStr(L[cb_company.ItemIndex])+QtdStr('HISALL')+QtdStr('INVALID')+QtdStr(s, ')');
        cds.Execute;
      end;
      Exit;
    end;
    //ShowMessage('CHANA2');
    Network.RefreshData;
    //ShowMessage('CHANA3');
    //mt_Machine.RefreshData;
    //ShowMessage('CHANA4');
    s := copy(Network.IPAddresses[0]+'_'+mt_Machine.User, 1, 20);
    //ShowMessage(s);
    cds.CommandText := 'insert into scm_log(pb_user, pb_cmp_cd, pb_log_application, pb_log_type, pb_log_address)'+
               'values('+QtdStr(e_user.Text)+QtdStr(L[cb_company.ItemIndex])+QtdStr('HISALL')+QtdStr('VALID')+QtdStr(s, ')');
        cds.Execute;
    ModalResult := mrOk;
  finally
    //pbm_cmp.Close;
  end;
end;

procedure TFrmUserLogin.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled := false;
  cxlabel1.Caption := '';
end;

procedure TFrmUserLogin.e_passwordKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=vk_return then
    Login;
end;

procedure TFrmUserLogin.FormShow(Sender: TObject);
begin
  if DefaultHN.Hospital='' then
  begin
    //cb_company.ItemIndex := -1;
    cb_company.SetFocus;
  end
  else
  begin
    //cb_company.ItemIndex := cb_company.Properties.Items.IndexOf(DefaultHN.Hospital);
    e_user.SetFocus;
  end;
end;

procedure TFrmUserLogin.cb_companyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(Handle, Key, Shift);
end;

procedure TFrmUserLogin.DPFPVerificationControl1Complete(ASender: TObject;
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
  s := '{"CompanyCode":"'+L[cb_company.ItemIndex]+'", "DepartmentCode":"", "FeatureSet":'+d+'}';
  EMP := GetService(DefaultDepartment.URI +'VarifyFingerWithOutDepartment?featureSetDto='+s, s);
  e_user.Text := EMP.UserCode;
  e_password.Text := EMP.UserPassword;
  if (EMP.UserCode='') or (EMP.UserPassword='') then
  begin
    cxLabel1.Caption := 'ลองใหม่อีกครั้ง';
    Timer1.Enabled := true;
    exit;
  end;
  cxLabel1.Caption := EMP.Name;
  b_okClick(nil);
end;

end.
