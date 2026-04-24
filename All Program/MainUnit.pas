unit MainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, dxNavBar, cxGraphics, cxControls, dxStatusBar, dxBar,
  dxNavBarBase, dxNavBarCollns, dxBarExtItems, cxSplitter, CommonKHS,
  ActnList, XPStyleActnCtrls, ActnMan, ImgList, cxLookAndFeels, cxStyles, cxPC,
  XPMan, StdCtrls, Buttons, siComp, CheckLogonUnit, cxClasses, CommonDllClient,
  CommonDll, MSI_Common, MSI_Network, math, AboutUnit, MSI_Machine, DBCtrls,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue,  dxSkinsdxStatusBarPainter,
  dxSkinsdxBarPainter, DB, DBClient, dxSkinsForm, menus, Inifiles,
  MSI_Software, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, ScanBarcode, ZBar, DllPDFViewerUnit, dxGDIPlusAPI,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinsdxNavBarPainter, MD_PCSC, PCSCConnector;

type
  TMainFrm = class(TForm)
    nb_group: TdxNavBar;
    bmg_main: TdxBarManager;
    sb_main: TdxStatusBar;
    nbg_reg: TdxNavBarGroup;
    cxSplitter1: TcxSplitter;
    bsi_database: TdxBarSubItem;
    bb_login: TdxBarButton;
    nb_reg: TdxNavBarItem;
    nb_appointment: TdxNavBarItem;
    nbg_cash: TdxNavBarGroup;
    nb_cashopd: TdxNavBarItem;
    nb_cashipd: TdxNavBarItem;
    bb_logout: TdxBarButton;
    dxBarButton4: TdxBarButton;
    t_login_active: TTimer;
    t_main: TTimer;
    t_alloc: TTimer;
    ActionManager1: TActionManager;
    ac_register: TAction;
    ndg_master: TdxNavBarGroup;
    nb_reg_master: TdxNavBarItem;
    ac_reg_master: TAction;
    nb_fnm_master: TdxNavBarItem;
    ac_fnm_master: TAction;
    nb_marketing_master: TdxNavBarItem;
    ac_marketing_master: TAction;
    bsi_change_lang: TdxBarSubItem;
    bb_change: TdxBarButton;
    nbg_refresh: TdxNavBarGroup;
    nb_refresh: TdxNavBarItem;
    ac_refresh: TAction;
    siLang1: TsiLang;
    bsi_option: TdxBarSubItem;
    bb_option: TdxBarButton;
    nb_reg_icd109_opd: TdxNavBarItem;
    at_reg_icd109_opd: TAction;
    nb_reg_icd109_ipd: TdxNavBarItem;
    at_reg_icd109_ipd: TAction;
    Network: TMiTeC_Network;
    at_about: TAction;
    bb_about: TdxBarButton;
    bs_vat: TdxBarSubItem;
    bb_includevat: TdxBarButton;
    bb_excludevat: TdxBarButton;
    bb_vat: TdxBarButton;
    mt_Machine: TMiTeC_Machine;
    ndg_cash_out: TdxNavBarGroup;
    nb_reg_cash_out: TdxNavBarItem;
    at_extraacc: TAction;
    dxSkinController1: TdxSkinController;
    dxBarSeparator1: TdxBarSeparator;
    imgl_main: TImageList;
    bb_version: TdxBarButton;
    tThaiToEng: TTimer;
    dxBarButton1: TdxBarButton;
    dxBarSubItem1: TdxBarSubItem;
    dxBarButton2: TdxBarButton;
    cxLookAndFeelController1: TcxLookAndFeelController;
    bsPCSC: TdxBarStatic;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    procedure t_login_activeTimer(Sender: TObject);
    procedure t_mainTimer(Sender: TObject);
    procedure t_allocTimer(Sender: TObject);
    procedure ac_registerExecute(Sender: TObject);
    procedure ac_reg_masterExecute(Sender: TObject);
    procedure dxBarLargeButton1Click(Sender: TObject);
    procedure bb_loginClick(Sender: TObject);
    procedure dxBarButton4Click(Sender: TObject);
    procedure bb_logoutClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ac_fnm_masterExecute(Sender: TObject);
    procedure nb_cashopdClick(Sender: TObject);
    procedure nb_cashipdClick(Sender: TObject);
    procedure ac_marketing_masterExecute(Sender: TObject);
    procedure bb_changeClick(Sender: TObject);
    procedure ac_refreshExecute(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure at_reg_icd109_opdExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure at_reg_icd109_ipdExecute(Sender: TObject);
    procedure bb_aboutClick(Sender: TObject);
    procedure bb_vatClick(Sender: TObject);
    procedure at_extraaccExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure tThaiToEngTimer(Sender: TObject);
    procedure dxBarButton1Click(Sender: TObject);
    procedure dxBarButton2Click(Sender: TObject);
    procedure PCSCConnector1CardInserted(Sender: TObject);
    procedure PCSCConnector1CardRemoved(Sender: TObject);
  private
    { Private declarations }

    Handle_Marketing: THandle;
    FSkinEx: string;
    procedure SkinClick(Sender: TObject);
    function Version: string;
    procedure LoadThairemanence;
    procedure SetSkinEx(const Value: string);
  public
    { Public declarations }
    MarketingExec: TMarketingExec;
    FAddMenu: TdxBarButton;
    procedure CardInserted(Sender: TObject);
    procedure CardRemoved(Sender: TObject);
    procedure ReaderRemoved(Sender: TObject);
    procedure ReaderFound(Sender: TObject);
    procedure GetAccess;
    procedure SetToolBarDisable;
    procedure SetAccessPoint;
    function FindForm(Form: string): TObject;
    property SkinEx: string read FSkinEx write SetSkinEx;
  end;

var
  MainFrm: TMainFrm;
  FPCSC: TPCSC;

procedure ShowTiming(F: integer);
function CheckFN_CANCEL_STS:string;
procedure RefThame;

implementation

uses dmmasterunit, SpUnit, LoginUnit, RegDailyUnit, MasterPFXFraUnit, MasterFrameUnit,
  LogoutProcessUnit, MasterRegUnit, MasterFNMUnit, DailyOPDUnit, DailyIPDUnit,
  dmPrintUnit, GetICD910Unit, SelectUnit, ICD109OPDUnit, ICD109IPDUnit, MessageWaitingUnit,
  DisposeUnit, CommonRegUnit, frmExtraAccountUnit; //MasterCheckUpUnit;

{$R *.dfm}

procedure RefThame;
begin
  if MainFrm <> nil then
  begin
    MainFrm.FAddMenu.Click;
    DefaultSkin.Skin := MainFrm.FAddMenu.Caption;
  end;
end;

procedure ShowTiming(F: integer);
begin
  if MainFrm=nil then
    exit;
  MainFrm.sb_main.Panels[4].Text := 'Timing '+FormatFloat('#,##0', F);
end;

function CheckFN_CANCEL_STS:string;
var
  cds: TClientDataSet;
begin
  cds := TClientDataSet.Create(nil);
  try
    cds.RemoteServer := dm_master.socket_conn;
    cds.ProviderName := 'dsp_cmd';
    cds.CommandText := 'select pb_power_fn_sts from SCM_USER_DETAIL '+
      'where pb_cmp_cd='+ QtdStr(user.pb_cmp_cd ,' and pb_user=')+QtdStr(user.pb_user_cd, '');
    cds.Open;
    result := '';
    if cds.FieldByName('pb_power_fn_sts').AsString='1' then
      result := 'T';
  finally
    cds.Close;
    cds.Free;
  end;  
end;

procedure TMainFrm.t_login_activeTimer(Sender: TObject);
var
  DT: TDateTime;
begin
  t_login_active.Enabled := False;
  self.Enabled := false;
  SpFrm.Free;
  SetToolBarDisable;
  t_main.Enabled := false;
  SetAccessPoint;
end;

procedure TMainFrm.t_mainTimer(Sender: TObject);
var
  DT: TDateTime;
begin
  DT := now;
  sb_main.Panels[0].Text := 'Local: '+DateTimeToStr(DT);
  sb_main.Panels[1].Text := 'Server: '+DateTimeToStr(DT+DateTimeFromServer);
end;

function TMainFrm.Version: string;
const
  TRANSLATION_INFO = '\\VarFileInfo\\Translation';
  InfoNum = 10;
  InfoStr: array[1..InfoNum] of string = ('CompanyName', 'FileDescription',
            'InternalName', 'LegalCopyright', 'LegalTradeMarks','OriginalFileName',
            'ProductName', 'ProductVersion', 'FileVersion', 'Comments');
var
  FVersionInfo     : PChar;
  VersionNumber    : PChar;
  FVersionInfoSize : integer;
  ResultLen        : UInt;
  lpdwhandle       : DWord;
  dwHandle         : integer;
  PTranslationTable: pointer;
  stranslationkey  : string;
  n, Len, i: DWORD;
  Buf: PChar;
  Value: PChar;
begin
  FVersionInfoSize := GetFileVersionInfoSize(PChar(Application.ExeName), lpdwhandle);
  GetMem(FVersionInfo, FVersionInfoSize+1);
  GetFileVersionInfo(PChar(Application.ExeName), dwHandle, FVersionInfoSize, FVersionInfo);
  VerQueryValue(FVersionInfo, pchar(TRANSLATION_INFO), pTranslationTable,ResultLen);
  sTranslationKey := '\\StringFileInfo\\'+
                    IntToHex(LoWord(LongInt(pTranslationTable^)),4)+
                    IntToHex(HiWord(LongInt(pTranslationTable^)),4)+
                    '\\';
  n := GetFileVersionInfoSize(PChar(Application.ExeName), n);
  if n > 0 then
  begin
     Buf := AllocMem(n);
     GetFileVersionInfo(PChar(Application.ExeName), 0, n, Buf);
     for i := 1 to InfoNum do
     begin
       if InfoStr[i]='FileVersion' then
       begin
         if VerQueryValue(Buf, PChar(sTranslationKey + InfoStr[i]), Pointer(Value), Len) then
           result := StrPas(Value);
       end;
     end;
  end;
  FreeMem(Buf, n);
end;

procedure TMainFrm.tThaiToEngTimer(Sender: TObject);
var
  H: THandle;
begin
  H := FindWindow(Pchar('ThunderRTForm'), PChar('Thai Romanization 1.4'));
  if H>0 then
  begin
    if ShowWindow(H, SW_HIDE) then
    begin
      tThaiToEng.Enabled := false;
    end;
  end;
end;

procedure TMainFrm.t_allocTimer(Sender: TObject);
var
  s: string;
begin
  str(AllocMemCount, s);
  sb_main.Panels[2].Text := 'Alloc Memory '+ S + ' Byte.';
end;

procedure TMainFrm.GetAccess;
var
  i: integer;
begin
  if user.scm_acc[26]=1 then
  begin
    nb_reg.Enabled := true;
    nb_reg_master.Enabled := true;
    //nb_reg.Caption := nb_reg.Caption+'xxxx';
  end;
  //for i:=0 to scm_count do
  //begin
    //case user.scm_acc[i] then
    //  1:
    //end;
  //end;
end;

procedure TMainFrm.LoadThairemanence;
var
  H: THandle;
begin
  H := FindWindow(Pchar('ThunderRTForm'), PChar('Thai Romanization 1.4'));
  if H>0 then
    Exit;
  if FileExists('C:\Program Files\ThaiRoman\TRoman.exe') then
  begin
    WinExec(PAnsiChar('C:\Program Files\ThaiRoman\TRoman.exe'), SW_HIDE);
    tThaiToEng.Enabled := true;
  end;
end;

procedure TMainFrm.SetToolBarDisable;
var
  i: integer;
begin
  for i:=0 to nb_group.Items.Count-1 do
  begin
    nb_group.Items[i].Enabled := False;
  end;
end;

procedure TMainFrm.SkinClick(Sender: TObject);
begin
  dxSkinController1.SkinName := TdxBarButton(Sender).Caption;
  DefaultSkin.Skin := TdxBarButton(Sender).Caption;
  dxSkinController1.NativeStyle := False;
  TdxBarButton(Sender).Down := True;
  FAddMenu := TdxBarButton(Sender);
  DefaultSkin.Skin := TdxBarButton(Sender).Caption;
end;

procedure TMainFrm.ac_registerExecute(Sender: TObject);
var
  i: integer;
begin
  for i := 0 to self.MDIChildCount-1 do
  begin
    if self.MDIChildren[i] is TRegDailyFrm then
    begin
      self.MDIChildren[i].Show;
      Exit;
    end;
  end;

  with TRegDailyFrm.Create(Application) do
  begin
    if dm_master.siLangDispatcher1.ActiveLanguage=1 then
      caption := 'เวชระเบียน - '+user.pb_cmp_des
    else
    if dm_master.siLangDispatcher1.ActiveLanguage=2 then
      caption := 'Registration - '+user.pb_cmp_des;
    Show;
  end;
end;

procedure TMainFrm.SetAccessPoint;
begin
  try
    if ExecLogin(dm_master.socket_conn, User) then
    begin
      bb_login.Enabled := False;
      bb_logout.Enabled := true;
      DateTimeFromServer := now-dm_master.GetDateTime;
      dm_master.socket_conn.AppServer.Login( (user.pb_dep_cd),  (user.pb_user_des),  (user.pb_user_pwd), dm_master.socket_conn.Host);
      t_main.Enabled := true;
      GetAccess;
      sb_main.Panels[3].Text := 'User : '+user.pb_user_des;
    end
    else
    begin
      bb_login.Enabled := true;
      bb_logout.Enabled := false;
    end;
  finally
    self.Enabled := true;
  end;
end;

procedure TMainFrm.SetSkinEx(const Value: string);
begin
  FSkinEx := Value;
end;

procedure TMainFrm.ac_reg_masterExecute(Sender: TObject);
var
  i: integer;
  //MFrame: TMasterFrame;
  //MF: TMasterFrm;
  S: string;
  TS: TcxTabSheet;
begin
  for i := 0 to self.MDIChildCount-1 do
  begin
    if self.MDIChildren[i] is TMasterRegFrm then
    begin
      self.MDIChildren[i].Show;
      Exit;
    end;
  end;

  with TMasterRegFrm.Create(Application) do
  begin
    Show;
  end;

  {MF := TMasterFrm.Create(Application);
  S := 'select pb_pfx_des from pbm_pfx order by pb_pfx_des';
  MFrame := GetMasterFrame(MF, dm_master.socket_conn, s, 'pb_pfx_des', 'คำนำหน้า');
  TS := TcxTabSheet.Create(MF);
  TS.Parent := MF;
  MF.pc_master.ActivePage := TS;
  MF.Show;}
end;

procedure TMainFrm.dxBarLargeButton1Click(Sender: TObject);
var
  S: TdxBarButton;
  L: TdxBarItemLink;
begin
  L := bmg_main.Bars[0].ItemLinks.Add;

  //L.Control.Item.;
  //S.Caption := 'asdf';
  //L.
  //L := bmg_main.Bars[0].ItemLinks;
  //L.;
  // Bars[0].ItemLinks.Add;
  //L.
  //S.CurItemLink :=
  //S.
  //L.Control.Item.

  //L := bmg_main.Bars[0].ItemLinks;
  //L.Item.
  //S.Caption := 'dddd';
  //S
end;

procedure TMainFrm.bb_loginClick(Sender: TObject);
begin
  //SetAccessPoint;
  UserLogin;//(dm_master.cds_utility);
end;

procedure TMainFrm.dxBarButton1Click(Sender: TObject);
begin
  //LoadPDFViewLibrary;
//  PDFViewInitialization(Application.Handle, Config);
  ///PDFViewExecute1(Application.Handle, 'http://172.16.16.80', '1', '2013000001', 2);
  //FinalizeGDIPlus;
  //PDFViewFinalization;
end;

procedure TMainFrm.dxBarButton2Click(Sender: TObject);
begin
  //LoadPDFViewLibrary;
  //PDFViewInitialization(Application.Handle, Config);
  ///PDFViewExecute1(Application.Handle, 'http://172.16.16.80', '1', '2006040999', 2);
  //FinalizeGDIPlus;
  //PDFViewFinalization;
end;

procedure TMainFrm.dxBarButton4Click(Sender: TObject);
begin
  Close;
end;

procedure TMainFrm.bb_logoutClick(Sender: TObject);
var
  Form: TForm;
  i: integer;
begin
  //if (LHKMain.ActiveMDIChild) is TCRCFrm then
  //  exit;
  
  if messagedlg('คุณต้องการจบการทำงานหรือไม่?', mtInformation, [mbYes, mbNo], 0)=ID_NO then
    exit; 	

  try
    LogoutprocessFrm := TLogoutprocessFrm.Create(application);
    LogoutprocessFrm.Show;
    LogoutprocessFrm.Update;

    while self.MDIChildCount<>0 do
    begin
      Form := TForm(self.MDIChildren[0]);
      Form.Close;
      Form.Free;     
      //Form := nil;
      //LHKMain.MDIChildren[0].Free;
    end;  

    {sb_main.Panels[3].Text := '< Log out >';
    bb_login.Enabled := true;
    bb_logout.Enabled := false;}
  finally
    //SetToolBarDisable;
    LogoutprocessFrm.Free;
  end;
end;

procedure TMainFrm.FormCreate(Sender: TObject);
var
  i: integer;
  Skin: TdxSkinName;
  //bMenu: TdxSkinsProjectOptionsMenuExpert;
  //dxSkinsProjectSettings: TdxSkinsProjectSettings;
  menux: TMenuItem;
  AddMenu: TdxBarButton;
  BarLink: TdxBarItemLink;
  AResNameList, ASkinNameList: TStringList;
  PCSCReader: TPCSCReader;
begin
  LoadThairemanence;
  bb_version.Caption := 'Version '+Version;
  DateTimeFromServer := now-dm_master.GetDateTime;
  Network.RefreshData;
  //showmessage('4');
  {if Network.TCPIP.AdapterCount>0 then
    for i:=0 to Network.TCPIP.AdapterCount-1 do begin
      n:=Tree.Items.AddChild(r,Format('%s - %s (%s)',[Network.TCPIP.Adapter[i].Name, Network.TCPIP.Adapter[i].Address,Network.TCPIP.Adapter[i].IPAddress.CommaText]));
    end
  else
    for i:=0 to Network.PhysicalAdapters.Count-1 do begin
      n:=Tree.Items.AddChild(r,Format('%s - %s (%s)',[Network.PhysicalAdapters[i],Network.MACAddresses[i],Network.IPAddresses[i]]));
    end;

    }
  //showmessage( (user.pb_dep_cd)+  (user.pb_user_des)+  (user.pb_user_pwd));
  //showmessage('5');
  //dm_master.socket_conn.AppServer.Login( (user.pb_dep_cd),  (user.pb_user_des),  (user.pb_user_pwd), Network.TCPIP.HostName+' [ '+Network.TCPIP.Adapter[0].IPAddress.CommaText+' ]');//dm_master.socket_conn.Host);
  //r:=Tree.Items.AddChild(nil,'Network');
  COMNAME := Network.TCPIP.HostName;
  {if Network.TCPIP.AdapterCount>0 then
    for i:=0 to 0 do begin
      //n:=Tree.Items.AddChild(r,Format('%s - %s (%s)',[Network.TCPIP.Adapter[i].Name,Network.TCPIP.Adapter[i].Address,Network.TCPIP.Adapter[i].IPAddress.CommaText]));
      dm_master.socket_conn.AppServer.UserLogin(VarArrayOf([user.pb_dep_des, user.pb_user_des, Network.TCPIP.HostName+' [ '+Network.TCPIP.Adapter[0].IPAddress.CommaText+' ]']));//dm_master.socket_conn.Host);

      IP_ADDRESS := Network.TCPIP.Adapter[0].IPAddress.Text;
    end
  else
  begin
    //for i:=0 to Network.PhysicalAdapters.Count-1 do begin
      //n:=Tree.Items.AddChild(r,Format('%s - %s (%s)',[Network.PhysicalAdapters[i],Network.MACAddresses[i],Network.IPAddresses[i]]));
    //dm_master.socket_conn.AppServer.Login( (user.pb_dep_cd),  (user.pb_user_des),  (user.pb_user_pwd), Network.TCPIP.HostName);//dm_master.socket_conn.Host);
    IP_ADDRESS := Network.TCPIP.HostName;
  end;}

  //end;
  //dm_master.socket_conn.AppServer.Login( (user.pb_dep_cd),  (user.pb_user_des),  (user.pb_user_pwd), Network.TCPIP.HostName);//dm_master.socket_conn.Host);  
  //dm_master.socket_conn.AppServer.Login( (user.pb_dep_cd),  (user.pb_user_des),  (user.pb_user_pwd), Network.TCPIP.HostName);//dm_master.socket_conn.Host);
  t_main.Enabled := true;
  Handle_Marketing := 0;
  GetAccess;
  dm_master.siLangDispatcher1.ActiveLanguage := 1;
  sb_main.Panels[3].Text := 'User : '+user.pb_user_cd+' / '+user.pb_user_des;
  Caption := 'Hospital Imformation System';  
  WindowState := wsMaximized;
  dm_prinserver := Tdm_prinserver.Create(self);

  nbg_reg.Visible := user.scm_acc[0] > 0;
  if (user.scm_acc[1]>0) or (user.scm_acc[2]>0) then
  begin
    nb_cashopd.Visible := user.scm_acc[1] > 0;
    nb_cashipd.Visible := user.scm_acc[2] > 0;
  end
  else
  begin
    nbg_cash.Visible := false;
  end;

  //if (user.scm_acc[3]>0) then
  //begin
    nb_reg_icd109_opd.Visible := user.scm_acc[3] > 0;
    nb_reg_icd109_ipd.Visible := user.scm_acc[3] > 0;
  //end
  //else
  //begin
  //  nb_reg_icd109_opd.Visible := user.scm_acc[3] > 0;
  //  nb_reg_icd109_ipd.Visible := user.scm_acc[3] > 0;
  //end

  {if user.scm_acc[0]=0 then
  begin
    nbg_reg.Visible := false;
  end;}
  
  dm_master.cds_utility.CommandText := 'select a.PB_MAS_REG_STS, a.PB_MAS_FN_STS, '+
    'a.FN_VAT_ENABLE, b.SC_PRT_DRIVE, a.pb_extraacc_fn_sts, a.pb_reg_sts '+
    'from SCM_USER_DETAIL a '+
    'left join scm_user_prt b on (b.SC_PRT_CD=a.SC_PRT_CD) '+
    'where a.pb_cmp_cd='+
    QtdStr(user.pb_cmp_cd ,' and a.pb_user=')+QtdStr(user.pb_user_cd, '');
  try
    dm_master.cds_utility.Open;
    if not dm_master.cds_utility.IsEmpty then
    begin
      F_REPORT_PATH := dm_master.cds_utility.FieldByName('SC_PRT_DRIVE').AsString;
      if dm_master.cds_utility.FieldByName('PB_MAS_REG_STS').AsString='1' then
        nb_reg_master.Visible := true
      else
        nb_reg_master.Visible := False;

      if dm_master.cds_utility.FieldByName('PB_MAS_FN_STS').AsString='1' then
        nb_fnm_master.Visible := true
      else
        nb_fnm_master.Visible := False;

      if dm_master.cds_utility.FieldByName('pb_extraacc_fn_sts').AsString='1' then
        ndg_cash_out.Visible := true
      else
        ndg_cash_out.Visible := false;

      DefaultHN.Default_usepassword := dm_master.cds_utility.FieldByName('pb_reg_sts').AsString;

      F_VAT_ENABLE := dm_master.cds_utility.FieldByName('FN_VAT_ENABLE').AsString='1';
      bb_vat.Down := F_VAT_ENABLE;

      ndg_master.Visible := nb_reg_master.Visible or nb_fnm_master.Visible;
    end;

  finally
    dm_master.cds_utility.Close;
  end;

  dm_master.cds_utility.CommandText := 'select fn_vat from fnm_vat';
  try
    dm_master.cds_utility.Open;
    INCLUDE_VAT := dm_master.cds_utility.FieldbyName('fn_vat').AsFloat;
    //F_VAT_ENABLE :=
  finally
    dm_master.cds_utility.Close;
  end;
  dm_master.cds_def_reg.Close;
  dm_master.cds_def_reg.CommandText := 'select PB_DFT_OPDDEP, PB_DEF_DOC, PB_DFT_REGDEP, pb_def_prt '+
                                       'from pbm_cmp '+
                                       'where pb_cmp_cd='''+user.pb_cmp_cd+'''';
  dm_master.cds_def_reg.Open;
  if not dm_master.cds_def_reg.IsEmpty then
  begin
    REG_DEP := dm_master.cds_def_reg.FieldByName('PB_DFT_REGDEP').AsString;
    DEFAULT_DEP := dm_master.cds_def_reg.FieldByName('PB_DFT_OPDDEP').AsString;
    DEFAULT_DOC := dm_master.cds_def_reg.FieldByName('PB_DEF_DOC').AsString;
    F_REPORT_PATH := dm_master.cds_def_reg.FieldByName('pb_def_prt').AsString; 
  end;
  dm_master.cds_def_reg.Close;
  bb_vat.Enabled := false;
  bb_vat.Down := false;

  frmMessageWaiting := TfrmMessageWaiting.Create(self);

  frmMessageWaiting := TfrmMessageWaiting.Create(self);
  AResNameList := TStringList.Create;
  ASkinNameList := TStringList.Create;
  try
    dxSkinsPopulateSkinResources(HInstance, AResNameList, ASkinNameList);
    for i := 0 to ASkinNameList.Count - 1 do
    begin
      AddMenu := TdxBarButton.Create(bsi_option);
      AddMenu.ButtonStyle := bsChecked;
      AddMenu.Tag := -1;
      AddMenu.GroupIndex := 1;
      if DefaultSkin.Skin=ASkinNameList[i] then
      begin
        AddMenu.Down := true;
        FAddMenu := AddMenu;
      end;
      AddMenu.Caption := ASkinNameList[i];
      AddMenu.OnClick := SkinClick;
      BarLink := bsi_option.ItemLinks.AddButton;
      BarLink.Item := AddMenu;
    end;
    RefThame;
  finally
    AResNameList.Free;
    ASkinNameList.Free;
  end;
  //cxDefaultLookAndFeelSkinName
  {dxSkinsProjectSettings := TdxSkinsProjectSettings.Create;

  for I := 0 to dxSkinsProjectSettings.UnitStateList.Count - 1 do
  begin
    AddMenu := TdxBarButton.Create(bsi_option);
    AddMenu.ButtonStyle := bsChecked;
    AddMenu.Tag := -1;
    AddMenu.GroupIndex := 1;
    if DefaultSkin.Skin=dxSkinsProjectSettings.UnitStateList.Item[I].Name then
    begin
      AddMenu.Down := true;
      FAddMenu := AddMenu;
    end;
    AddMenu.Caption := dxSkinsProjectSettings.UnitStateList.Item[I].Name;
    AddMenu.OnClick := SkinClick;
    BarLink := bsi_option.ItemLinks.AddButton;
    BarLink.Item := AddMenu;
  end;
  RefThame;}

  processor := zbar_processor_create(0);
  Assert(Assigned(processor), 'zbar-processor');
  if zbar_processor_init(processor, nil, 1)=1 then
  begin
    zbar_processor_error_spew(processor, 0);
  end;
  if ImageOPDURL.Enable then
  begin
    LoadPDFViewLibrary;
    PDFViewInitialization(Application.Handle, ImageOPDURL.ImageURI);
  end;
  //PCSCConnector1.Open;
  FPCSC.OnACardInserted := CardInserted;
  FPCSC.OnACardRemoved := CardRemoved;
  FPCSC.OnAReaderFound := ReaderFound;
  FPCSC.OnAReaderRemoved := ReaderRemoved;
  if FPCSC.ReaderList.Count>0 then
  begin
    PCSCReader := FPCSC.GetPCSCReader(FPCSC.ReaderList[0]);
    if PCSCReader.CardState=csAvailable then
    begin
      CardInserted(nil);
    end
    else
    begin
      CardRemoved(nil);
    end;
  end;
  //FPCSC.ProcessEvent;
end;

function TMainFrm.FindForm(Form: string): TObject;
var
  i: integer;
begin
  for i := 0 to self.MDIChildCount-1 do
  begin
    if MDIChildren[i].ClassName = Form then
    begin
      result := MDIChildren[i];
    end;
  end;
end;

procedure TMainFrm.ac_fnm_masterExecute(Sender: TObject);
var
  i: integer;
  //MFrame: TMasterFrame;
  //MF: TMasterFrm;
  S: string;
  TS: TcxTabSheet;
begin
  for i := 0 to self.MDIChildCount-1 do
  begin
    if self.MDIChildren[i] is TMasterFNMFrm then
    begin
      self.MDIChildren[i].Show;
      Exit;
    end;
  end;

  with TMasterFNMFrm.Create(Application) do
  begin
    Show;
  end;

  {MF := TMasterFrm.Create(Application);
  S := 'select pb_pfx_des from pbm_pfx order by pb_pfx_des';
  MFrame := GetMasterFrame(MF, dm_master.socket_conn, s, 'pb_pfx_des', 'คำนำหน้า');
  TS := TcxTabSheet.Create(MF);
  TS.Parent := MF;
  MF.pc_master.ActivePage := TS;
  MF.Show;}
end;

procedure TMainFrm.nb_cashopdClick(Sender: TObject);
var
  i: integer;
  S: string;
  TS: TcxTabSheet;
begin
  for i := 0 to self.MDIChildCount-1 do
  begin
    if self.MDIChildren[i] is TDailyOPDFrm then
    begin
      self.MDIChildren[i].Show;
      Exit;
    end;
  end;
  {if DailyOPDFrm<>nil then
  begin
    DailyOPDFrm.Show;
    exit;
  end;}

  DailyOPDFrm := TDailyOPDFrm.Create(self);
  with DailyOPDFrm do
  begin
    if dm_master.siLangDispatcher1.ActiveLanguage=1 then
      caption := 'การเงินนอก - '+user.pb_cmp_des
    else
    if dm_master.siLangDispatcher1.ActiveLanguage=2 then
      caption := 'Finance OPD - '+user.pb_cmp_des;
    //caption := 'การเงินนอก - '+user.pb_cmp_des;
    Show;
  end;
end;

procedure TMainFrm.PCSCConnector1CardInserted(Sender: TObject);
begin
  bsPCSC.Style := cxStyle2;
end;

procedure TMainFrm.PCSCConnector1CardRemoved(Sender: TObject);
begin
  bsPCSC.Style := cxStyle1;
end;

procedure TMainFrm.ReaderFound(Sender: TObject);
begin
  //bsPCSC.Style := cxStyle1;
  //bsPCSC.Caption := 'No card install';
end;

procedure TMainFrm.ReaderRemoved(Sender: TObject);
begin
  bsPCSC.Style := cxStyle1;
  bsPCSC.Caption := ' No card install ';
end;

procedure TMainFrm.CardRemoved(Sender: TObject);
begin
  bsPCSC.Style := cxStyle2;
  bsPCSC.Caption := ' Card Removed ';
end;

procedure TMainFrm.nb_cashipdClick(Sender: TObject);
var
  i: integer;
  S: string;
  TS: TcxTabSheet;
begin
  for i := 0 to self.MDIChildCount-1 do
  begin
    if self.MDIChildren[i] is TDailyIPDFrm then
    begin
      self.MDIChildren[i].Show;
      Exit;
    end;
  end;

  with TDailyIPDFrm.Create(Application) do
  begin
    if dm_master.siLangDispatcher1.ActiveLanguage=1 then
      caption := 'การเงินใน - '+user.pb_cmp_des
    else
    if dm_master.siLangDispatcher1.ActiveLanguage=2 then
      caption := 'Finance IPD - '+user.pb_cmp_des;
    //caption := 'การเงินใน - '+user.pb_cmp_des;
    Show;
  end;
end;

procedure TMainFrm.ac_marketing_masterExecute(Sender: TObject);
var
  i: integer;
  Marketing: TMarketing;
begin
 { if Handle_Marketing=0 then
  begin
    Handle_Marketing := LoadLibrary(Pchar(Path+'bin\HISMaketing.dll'));
    if Handle_Marketing = HINSTANCE_ERROR then
      raise Exception.Create('Unable to Load HISMaketing.dll');
    @MarketingExec := GetProcAddress(Handle_Marketing, 'MarketingExec');
  end;
  Marketing.MICS.App := Application;
  Marketing.MICS.User := user;
  Marketing.MICS.Self := Self;
  Marketing.MICS.RemoteServer := dm_master.socket_conn;
  Marketing.MICS.LangDispatcher :=  dm_master.siLangDispatcher1;
  Marketing.cds_ar := dm_master.cds_ar_code;
  Marketing.cds_lab_code := dm_master.cds_lab_code;
  Marketing.cds_df_code := dm_master.cds_df_code;
  Marketing.cds_xray_code := dm_master.cds_xray_code;
  Marketing.cds_service_code := dm_master.cds_service_code;
  Marketing.cds_ctry := dm_master.cds_ctry;
  Marketing.cds_prov := dm_master.cds_prov;
  Marketing.cds_ampr := dm_master.cds_ampr;
  Marketing.cds_dist := dm_master.cds_dist;
  MarketingExec(Marketing);    }
  //MarketingExec;
end;

procedure TMainFrm.bb_changeClick(Sender: TObject);
begin
  case dm_master.siLangDispatcher1.ActiveLanguage of
    2: begin
         dm_master.siLangDispatcher1.ActiveLanguage := 1;
         bsi_change_lang.Caption := 'เปลี่ยนภาษา';
         bb_change.Caption := 'ไทย';
         Caption := 'Hospital Imformation System';
       end;
    1: begin
         dm_master.siLangDispatcher1.ActiveLanguage := 2;
         bsi_change_lang.Caption := 'Change language';
         bb_change.Caption := 'English';
         Caption := 'Hospital Imformation System';
       end;  
  end; 
end;

procedure TMainFrm.ac_refreshExecute(Sender: TObject);
begin
  dm_master.initialed;
  //dm_master.GetDatabase;
end;

procedure TMainFrm.FormDestroy(Sender: TObject);
begin
  zbar_processor_destroy(processor);
  {if Handle_Marketing<>0 then
    FreeLibrary(Handle_Marketing);}
  if Handle_Marketing<>0 then
    FreeLibrary(Handle_Marketing);
  if ImageOPDURL.Enable then
  begin
    PDFViewFinalization;
  end;
  FPCSC.OnACardInserted := nil;
  FPCSC.OnAReaderFound :=  nil;
  FPCSC.OnAReaderFound := nil;
  FPCSC.OnAReaderRemoved := nil;
  //PCSCConnector1.Close;
  {if OPD_LibHandle<>0 then
    FreeLibrary(OPD_LibHandle);}
  //DisposeFNIPDKeepFrm;
  //dm_prinserver.Free;
  //frmMessageWaiting.free; 
end;

procedure TMainFrm.at_reg_icd109_opdExecute(Sender: TObject);
var
  i: integer;
begin
  for i := 0 to self.MDIChildCount-1 do
  begin
    if self.MDIChildren[i] is TFrmICD109OPD then
    begin
      self.MDIChildren[i].Show;
      Exit;
    end;
  end;
  with TFrmICD109OPD.Create(self) do
  begin
    if dm_master.siLangDispatcher1.ActiveLanguage=1 then
      caption := 'ICD10-9 OPD - '+user.pb_cmp_des
    else
    if dm_master.siLangDispatcher1.ActiveLanguage=2 then
      caption := 'ICD10-9 OPD- '+user.pb_cmp_des;
    Show;
  end;
end;

procedure TMainFrm.FormShow(Sender: TObject);
begin
  //ac_refreshExecute(Sender);
  //Enabled := false;
  //frmSelect := TfrmSelect.Create(self);
  //frmSelect.Show;
  dxSkinController1.SkinName := DefaultSkin.Skin;
  Top := 0;
  Left := 0;
  Width := Screen.WorkAreaWidth;
  Height := Screen.WorkAreaHeight;
end;

procedure TMainFrm.at_reg_icd109_ipdExecute(Sender: TObject);
var
  i: integer;
begin
  for i := 0 to self.MDIChildCount-1 do
  begin
    if self.MDIChildren[i] is TFrmICD109IPD then
    begin
      self.MDIChildren[i].Show;
      Exit;
    end;
  end;
  with TFrmICD109IPD.Create(self) do
  begin
    if dm_master.siLangDispatcher1.ActiveLanguage=1 then
      caption := 'ICD10-9 IPD - '+user.pb_cmp_des
    else
    if dm_master.siLangDispatcher1.ActiveLanguage=2 then
      caption := 'ICD10-9 IPD- '+user.pb_cmp_des;
    Show;
  end;
end;

procedure TMainFrm.bb_aboutClick(Sender: TObject);
const
  TRANSLATION_INFO = '\\VarFileInfo\\Translation';
  InfoNum = 10;
  InfoStr: array[1..InfoNum] of string = ('CompanyName', 'FileDescription',
            'InternalName', 'LegalCopyright', 'LegalTradeMarks','OriginalFileName',
            'ProductName', 'ProductVersion', 'FileVersion', 'Comments');
var
  FVersionInfo     : PChar;
  VersionNumber    : PChar;
  FVersionInfoSize : integer;
  ResultLen        : UInt;
  lpdwhandle       : DWord;
  dwHandle         : integer;
  PTranslationTable: pointer;
  stranslationkey  : string;
  n, Len, i: DWORD;
  Buf: PChar;
  Value: PChar;
begin
  FVersionInfoSize := GetFileVersionInfoSize(PChar(Application.ExeName), lpdwhandle);
  GetMem(FVersionInfo, FVersionInfoSize+1);
  GetFileVersionInfo(PChar(Application.ExeName), dwHandle, FVersionInfoSize, FVersionInfo);
  VerQueryValue(FVersionInfo, pchar(TRANSLATION_INFO), pTranslationTable,ResultLen);
  sTranslationKey := '\\StringFileInfo\\'+
                    IntToHex(LoWord(LongInt(pTranslationTable^)),4)+
                    IntToHex(HiWord(LongInt(pTranslationTable^)),4)+
                    '\\';
  n := GetFileVersionInfoSize(PChar(Application.ExeName), n);

  FrmAbout := TFrmAbout.Create(self);
  if n > 0 then
  begin
     Buf := AllocMem(n);
     GetFileVersionInfo(PChar(Application.ExeName), 0, n, Buf);
     for i := 1 to InfoNum do
       if VerQueryValue(Buf, PChar(sTranslationKey + InfoStr[i]), Pointer(Value), Len) then
         FrmAbout.mm_about.Lines.Add(InfoStr[i] + ' : ' + Value);
     FrmAbout.mm_about.Lines.Add('Created : '+ DateTimeToStr(FileDateToDateTime(Fileage(Application.ExeName))));
     FreeMem(Buf, n);
  end;
  mt_Machine.RefreshData;
  FrmAbout.mm_configs.Lines.Add('Local name : '+mt_Machine.MachineName);
  FrmAbout.mm_configs.Lines.Add('User Name: '+mt_Machine.User);
  if trim(LoadBanlance)='TRUE' then
    FrmAbout.mm_configs.Lines.Add('Server name : '+dm_master.sob_balance.Servers.GetBalancedName)
  else
    FrmAbout.mm_configs.Lines.Add('Server name : '+dm_master.socket_conn.Host);
  FrmAbout.mm_configs.Lines.Add('Broker name : '+dm_master.socket_conn.ServerName);
  FrmAbout.mm_configs.Lines.Add('File Printed path : '+path+F_REPORT_PATH);
  FrmAbout.mm_configs.Lines.Add('File Pictures Path : '+defaultCapture.path);
  try
    FrmAbout.ShowModal;
  finally
    FrmAbout.Free;
  end;
end;

procedure TMainFrm.bb_vatClick(Sender: TObject);
begin
  F_VAT_ENABLE := bb_vat.Down;
end;

procedure TMainFrm.CardInserted(Sender: TObject);
var
  i: integer;
begin
  bsPCSC.Style := cxStyle3;
  bsPCSC.Caption := ' Card Inserted ';
  for i:=0 to MDIChildCount-1 do
  begin
    if MDIChildren[i] is TRegDailyFrm then
    begin
      if (MDIChildren[i] as TRegDailyFrm).pc_controls.ActivePageIndex = 0 then
      begin
        (MDIChildren[i] as TRegDailyFrm).frame_seach.Search;
      end;
    end;
  end;

end;

procedure TMainFrm.at_extraaccExecute(Sender: TObject);
begin
  HISExtraAccExec;
end;

procedure TMainFrm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
  F: TIniFile;
begin
  t_alloc.Enabled := false;
  t_main.Enabled := false;
  t_login_active.Enabled := false;
  F := TIniFile.Create(Config);
  F.WriteString('SKIN', 'SKIN', DefaultSkin.Skin);
  F.Free;
end;

//initialization
//  dxInitializeGDIPlus;
//finalization
//  dxFinalizeGDIPlus;
initialization
  FPCSC := TPCSC.Create;
  FPCSC.Start;
finalization
  //FPCSC.OnCardInserted := nil;
  FPCSC.Free;

end.
