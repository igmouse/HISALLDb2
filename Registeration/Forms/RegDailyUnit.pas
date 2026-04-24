unit RegDailyUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxControls, cxStyles, dxBar, ActnList,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxLookAndFeels, //Unit1,
  XPStyleActnCtrls, ActnMan, ImgList, DB, DBClient, SearchRegDailyUnit, CommonDll,
  CommonRegUnit, commonkhs, NewHNUnit, cxEdit, AppEvnts,
  TranferedUnit, cxContainer, cxTextEdit, cxMaskEdit,
  cxDBEdit, siComp, Menus, FraRegListUnit, FraRegICD910Unit, fraRegIPDUnit,
  fraRegReportUnit, fraCardUnit, cxGraphics, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, StdCtrls, cxButtons, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  cxClasses, frameAuthenUnit;//, dxSkinOffice2010Black,
  //dxSkinOffice2010Blue;//, dxSkinOffice2010Silver;

{$INCLUDE ..\..\DEF.PAS}

type
  TRegDailyFrm = class(TForm)
    pc_controls: TcxPageControl;
    ts_old_search: TcxTabSheet;
    frame_seach: TSearchOldFram;
    gpp_oldpatail: TcxGridPopupMenu;
    sr_main: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxRed: TcxStyle;
    cxBlue: TcxStyle;
    cxD: TcxStyle;
    cxCancel: TcxStyle;
    cxSelection: TcxStyle;
    ts_new: TcxTabSheet;
    NewHNFrame1: TNewHNFrame;
    ApplicationEvents1: TApplicationEvents;
    ts_tranfer: TcxTabSheet;
    TranferedFra1: TTranferedFra;
    siLang1: TsiLang;
    ts_reglist: TcxTabSheet;
    FraRegList1: TFraRegList;
    ts_ragicd910: TcxTabSheet;
    FraRegICD9101: TFraRegICD910;
    tb_regipd: TcxTabSheet;
    fraRegIPD1: TfraRegIPD;
    cxTabSheet1: TcxTabSheet;
    fraRegReport1: TfraRegReport;
    tb_card: TcxTabSheet;
    fraCard1: TfraCard;
    cxButton60: TcxButton;
    ts_author: TcxTabSheet;
    FrameAuthor1: TFrameAuthor;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure pc_controlsChange(Sender: TObject);
    procedure ApplicationEvents1Message(var Msg: tagMSG;
      var Handled: Boolean);
    procedure frame_seachcb_serach_by_dateClick(Sender: TObject);
    procedure frame_seachac_return_cardExecute(Sender: TObject);
    procedure frame_seachac_editExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure frame_seache_hnKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FraRegICD9101mi_referClick(Sender: TObject);
    procedure frame_seachbOPDCardScanClick(Sender: TObject);
    procedure NewHNFrame1sbSmartCardClick(Sender: TObject);
    procedure b_appointmentClick(Sender: TObject);
  private
    { Private declarations }
    FActived: boolean;
  public
    { Public declarations }
    procedure Initialize;
    procedure Finallylize;
    procedure GetHNEdit(HN: string);
  end;

var
  RegDailyFrm: TRegDailyFrm;

implementation

uses dmRegUnit, dmMasterUnit, PasswordUnit,
     MessageUnit, AppointmentShowMsgUnit, OldPTReferUnit;

{$R *.dfm}

procedure TRegDailyFrm.b_appointmentClick(Sender: TObject);
type
  TShowAppointCenter = function(MainApp: TApplication;
                                fdm: TCustomRemoteServer;
                                flang,
                                fuser,
                                fuse_cmp,
                                femp_cmp,
                                femp,
                                fdftcmp,
                                fdftdep,
                                fusertype:pchar): pchar; StdCall;
var
  ShowAppointCenter: TShowAppointCenter;
  LibHandle: THandle;
  s, s1: string;
  TRAN: TTRANFER;
begin
  try
    LibHandle := LoadLibrary(pchar(ExtractFilePath(ParamStr(0))+'bin\AppointCenter.dll'));
    if LibHandle <> 0 then
    begin
      @ShowAppointCenter := GetProcAddress(LibHandle, 'ShowAppointCenter');
      //GetMem(p, 20*sizeOf(WideChar));
      //p :=
      s := strpas(ShowAppointCenter(Application,
                        dm_master.socket_conn,
                        pchar(inttostr(siLang1.ActiveLanguage)),
                        pchar(user.pb_user_des),
                        pchar(user.pb_cmp_cd),
                        pchar(user.pb_emp_cmp_cd),
                        pchar(User.pb_emp_cd ),
                        pchar(user.dft_cmp_cd),
                        pchar(user.dft_dep_cd),
                        pchar(user.user_type)));

    end else
      messagedlg('Unable to Load AppointCenter.dll',mterror,[mbok],0);
  finally
    //FreeMem(p);
    FreeLibrary(LibHandle);
  end;
  with frame_seach do
    if trim(s)<>'' then
    begin
      s1 := 'select * from V_APPOINTMENT_TRN where pb_cmp_cd='''+user.pb_cmp_cd+''' and AM_REQ_NO='''+s+'''';
      cds_temp.CommandText := s1;
      cds_temp.Open;
      try
        if not cds_temp.IsEmpty then
        begin
          if cds_temp.FieldByName('OP_HN').AsString<>'' then
          begin
            frame_seach.ac_clear.Execute;
            e_hn.Text := cds_temp.FieldByName('OP_HN').AsString;
            ac_search.Execute;
            dm_master.GetDBMasterTranfer;
            TRAN.HOSPITAL_CD := (e_hospital_cd.Text);
            TRAN.HOSPITAL_DES := (e_hospital.Text);
            TRAN.op_hn := (cds_old_search.FieldByName('op_hn').AsString);
            TRAN.OP_LOCAL_HN := (cds_old_search.FieldByName('op_hn_local').AsString);
            TRAN.OP_NAME := (cds_old_search.FieldByName('ptname').AsString);
            TRAN.DEFAULT_DEP := (DEFAULT_DEP);
            // TRAN.DEFAULT_PAY := PChar(cds_old_search.fieldbyname('fn_pay_cd').AsString);
            TRAN.DEFAULT_PAY := (cds_temp.FieldByName('fn_pay_cd').AsString);
            TRAN.DEFAULT_DOC := cds_temp.FieldByName('AM_TO_DR_CD').AsString;
            TRAN.DEFAULT_AR := (cds_old_search.FieldByName('ar_code').AsString);
            TRAN.OP_AGES := (cds_old_search.FieldByName('cal_age_yr').AsString);
            TRAN.NEW := ('OLD');
            // AutoInsertName;
            OldPTReferExec(dm_master.socket_conn, TRAN);
            cds_old_search_refresh;
          end
          else
          begin
            pc_controls.ActivePageIndex := 1;
            NewHNFrame1.at_new_hn.Execute;
            NewHNFrame1.AppointmentStatus := true;
            NewHNFrame1.Tranfer.DEFAULT_PAY := cds_temp.FieldByName('FN_PAY_CD').AsString;
            NewHNFrame1.Tranfer.DEFAULT_DOC := cds_temp.FieldByName('AM_TO_DR_CD').AsString;
            NewHNFrame1.e_pfx.Text :=  cds_temp.FieldByName('PB_PFX_DES').AsString;
            NewHNFrame1.e_name.Text :=  cds_temp.FieldByName('OP_NAME').AsString;
            NewHNFrame1.e_sname.Text :=  cds_temp.FieldByName('OP_SNAME').AsString;
            NewHNFrame1.cb_sex.Text :=  cds_temp.FieldByName('OP_SEX').AsString;
            NewHNFrame1.em_id_no.Text :=  cds_temp.FieldByName('OP_ID_NO').AsString;
            NewHNFrame1.em_passport_no.Text :=  cds_temp.FieldByName('OP_PASSPORT_NO').AsString;
            NewHNFrame1.e_tel.Text :=  cds_temp.FieldByName('OP_TEL').AsString;
            NewHNFrame1.e_email.Text :=  cds_temp.FieldByName('OP_EMAIL').AsString;
            NewHNFrame1.e_right_cd.Text :=  cds_temp.FieldByName('FN_PAY_CD').AsString;
            NewHNFrame1.e_right_cd.ExitControl;
            //NewHNFrame1.cb_sex.Text :=  cds_temp.FieldByName('OP_BIRTH').AsString;
            //NewHNFrame1.cb_sex.Text :=  cds_temp.FieldByName('OP_SEX').AsString;
            //NewHNFrame1.cb_sex.Text :=  cds_temp.FieldByName('OP_SEX').AsString;
            //NewHNFrame1.cb_sex.Text :=  cds_temp.FieldByName('OP_SEX').AsString;
          end;
        end;
      finally
        cds_temp.Close;
      end;
    end;
end;

procedure TRegDailyFrm.Finallylize;
begin
end;

procedure TRegDailyFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmLogin.Free;
  frmMessage.free;
  Action := caFree;
end;

procedure TRegDailyFrm.Initialize;
var
  Cmp: string;
begin
  FActived := true;
  dm_reg := Tdm_reg.Create(self);
  frame_seach.e_hospital_cd.Text := user.pb_cmp_cd;
  frame_seach.e_hospital_cd.ExitControl;
  with dm_reg do
  begin
    REG_DEP := user.pb_dep_cd;

  end;
  TranferedFra1.Initialize;
  frame_seach.ac_list.State := asNormal;
  pc_controls.ActivePageIndex := 0;
  {$IFDEF SERIAL}
  TranferedFra1.b_add.Visible := false;
  NewHNFrame1.Label13.Font.Color := clBlack;
  NewHNFrame1.Label12.Font.Color := clBlack;
  NewHNFrame1.Label14.Font.Color := clBlack;
  NewHNFrame1.Label26.Font.Color := clBlack;
  NewHNFrame1.Label72.Font.Color := clBlack;
  {$ENDIF}
end;

procedure TRegDailyFrm.NewHNFrame1sbSmartCardClick(Sender: TObject);
begin
  NewHNFrame1.sbSmartCardClick(Sender);

end;

procedure TRegDailyFrm.FormCreate(Sender: TObject);
begin
  pc_controls.ActivePageIndex := 0;
  Initialize;
  NewHNFrame1.AppointmentStatus := false;
  NewHNFrame1.FurtureHN;
  NewHNFrame1.ClearTextAll;
  NewHNFrame1.DisableTextControls;
  frmLogin := TfrmLogin.Create(self);
  frmMessage := TfrmMessage.Create(self);
  frmAppointmentShowmsg := TfrmAppointmentShowmsg.Create(self);

  frame_seach.ac_list.State := asNormal;
  NewHNFrame1.ActionList1.State := asSuspended;
  TranferedFra1.ac_tranfer.State := asSuspended;
  FraRegList1.al_reglist.State := asSuspended;
  FraRegICD9101.al_regICD910.State := asSuspended;
  TranferedFra1.ac_tranfer.State := asSuspended;
  FraRegICD9101.al_regICD910.State := asSuspended;
  fraRegIPD1.al_regipd.State := asSuspended;
  //frame_seach.e_bydate.Date := GetDateTimeFromServer(dm_master.socket_conn);
  //FraRegICD9101.de_date.Date := GetDateTimeFromServer(dm_master.socket_conn);//frame_seach.e_bydate.Date;
  FraRegICD9101.de_date.Date := dm_master.GetDateTime;
  fraRegIPD1.de_date.Date := FraRegICD9101.de_date.Date;//frame_seach.e_bydate.Date;
  fraCard1.de_vt_date.Date := FraRegICD9101.de_date.Date;//frame_seach.e_bydate.Date;
  fraCard1.de_vt_todate.Date := FraRegICD9101.de_date.Date;//frame_seach.e_bydate.Date;

  //frame_seach.bTranferPatients.a
  {$IFDEF PARALEL}
  fraCard1.DisablePRH;
  {$ENDIF}
  //LoadPDFViewLibrary;
  //_controlsChange(nil);
  //SetPanalTextDef(cxTabSheet1, 1);
end;

procedure TRegDailyFrm.pc_controlsChange(Sender: TObject);
var
  cmp, dispaly: string;
begin
  NewHNFrame1.e_hospital.Text := frame_seach.e_hospital.Text;
  NewHNFrame1.HOSPITAL_CD := frame_seach.e_hospital_cd.Text;
  NewHNFrame1.HOSPITAL_DES := frame_seach.e_hospital.Text;

  TranferedFra1.e_hospital.Text := frame_seach.e_hospital.Text;
  TranferedFra1.HOSPITAL_CD := frame_seach.e_hospital_cd.Text;
  TranferedFra1.HOSPITAL_DES := frame_seach.e_hospital.Text;
  TranferedFra1.e_dep_cd.HISProperties.CommandDef := 'pb_dep_cmp_cd='+QuotedStr(TranferedFra1.HOSPITAL_CD);

  NewHNFrame1.e_card_dep_cd.HISProperties.CommandDef := 'pb_dep_cmp_cd='+QuotedStr(frame_seach.e_hospital_cd.Text);
  NewHNFrame1.e_dep_cd.HISProperties.CommandDef := 'pb_dep_cmp_cd='+QuotedStr(frame_seach.e_hospital_cd.Text);
  {if frame_seach.cds_old_search.FieldByName('op_hn').AsString<>NewHNFrame1.e_hn.Text then
  begin
    NewHNFrame1.GetData(frame_seach.cds_old_search.FieldByName('op_hn').AsString);
  end;}

  if (NewHNFrame1.HOSPITAL_CD=user.pb_cmp_cd) then
  begin
    NewHNFrame1.ac_init.Execute;
  end
  else
  begin
    NewHNFrame1.ac_disable.Execute;
  end;

  frame_seach.ac_list.State := asSuspended;
  NewHNFrame1.ActionList1.State := asSuspended;
  TranferedFra1.ac_tranfer.State := asSuspended;
  FraRegList1.al_reglist.State := asSuspended;
  FraRegICD9101.al_regICD910.State := asSuspended;
  TranferedFra1.ac_tranfer.State := asSuspended;
  FraRegICD9101.al_regICD910.State := asSuspended;
  fraRegIPD1.al_regipd.State := asSuspended;
  
  if pc_controls.ActivePage=ts_old_search then
  begin
    frame_seach.ac_list.State := asNormal;
    NewHNFrame1.ActionList1.State := asSuspended;
    TranferedFra1.ac_tranfer.State := asSuspended;
    FraRegList1.al_reglist.State := asSuspended;
    FraRegICD9101.al_regICD910.State := asSuspended;
    frame_seach.e_local_hn.SetFocus;
  end
  else
  if pc_controls.ActivePage=ts_new then
  begin
    frame_seach.ac_list.State := asSuspended;
    FraRegList1.al_reglist.State := asSuspended;
    NewHNFrame1.ActionList1.State := asNormal;
    TranferedFra1.ac_tranfer.State := asSuspended;
    FraRegICD9101.al_regICD910.State := asSuspended;
    fraRegIPD1.al_regipd.State := asSuspended;
    if NewHNFrame1.b_hn_add.Enabled then
      NewHNFrame1.b_hn_add.SetFocus;
  end
  else
  if pc_controls.ActivePage=ts_tranfer then
  begin
    frame_seach.ac_list.State := asSuspended;
    NewHNFrame1.ActionList1.State := asSuspended;
    FraRegList1.al_reglist.State := asSuspended;
    TranferedFra1.ac_tranfer.State := asNormal;
    FraRegICD9101.al_regICD910.State := asSuspended;
    fraRegIPD1.al_regipd.State := asSuspended;
    TranferedFra1.at_changedate.Enabled := true;
    if TranferedFra1.cb_serachbydate.Checked then
      TranferedFra1.e_bydate.SetFocus
    else
      TranferedFra1.e_local_hn.SetFocus;
  end
  else
  if pc_controls.ActivePage=ts_reglist then
  begin
    frame_seach.ac_list.State := asSuspended;
    NewHNFrame1.ActionList1.State := asSuspended;
    TranferedFra1.ac_tranfer.State := asSuspended;
    FraRegList1.al_reglist.State := asNormal;
    FraRegICD9101.al_regICD910.State := asSuspended;
    fraRegIPD1.al_regipd.State := asSuspended;
    FraRegList1.e_local_hn.SetFocus;
  end
  else
  if pc_controls.ActivePage=ts_ragicd910 then
  begin
    frame_seach.ac_list.State := asSuspended;
    NewHNFrame1.ActionList1.State := asSuspended;
    TranferedFra1.ac_tranfer.State := asSuspended;
    FraRegList1.al_reglist.State := asSuspended;
    fraRegIPD1.al_regipd.State := asSuspended;
    FraRegICD9101.al_regICD910.State := asNormal;
    FraRegICD9101.at_search.Enabled := true;
    FraRegICD9101.at_clear.Enabled := true;
    FraRegICD9101.at_changedate.Enabled := true;
    {FraRegICD9101.at_search.Enabled := true;
    FraRegICD9101.at_clear.Enabled := true;
    FraRegICD9101.at_changedate.Enabled := true;}
    if FraRegICD9101.cb_searchbydate.Checked then
      FraRegICD9101.de_date.SetFocus
    else
      FraRegICD9101.e_local_hn.SetFocus;
  end
  else
  if pc_controls.ActivePage=tb_regipd then
  begin
    frame_seach.ac_list.State := asSuspended;
    NewHNFrame1.ActionList1.State := asSuspended;
    TranferedFra1.ac_tranfer.State := asSuspended;
    FraRegList1.al_reglist.State := asSuspended;
    FraRegICD9101.al_regICD910.State := asSuspended;
    fraRegIPD1.al_regipd.State := asNormal;
    fraRegIPD1.at_search.Enabled := true;
    fraRegIPD1.at_clear.Enabled := true;
    fraRegIPD1.at_chage.Enabled := true;
    {FraRegICD9101.at_search.Enabled := true;
    FraRegICD9101.at_clear.Enabled := true;

    FraRegICD9101.at_changedate.Enabled := true;}
    {if fraRegIPD1.cb_searchbydate.Checked then
      fraRegIPD1.de_date.SetFocus
    else
      fraRegIPD1.e_local_hn.SetFocus;}
    fraRegIPD1.e_local_hn.SetFocus;
  end;
end;

procedure TRegDailyFrm.GetHNEdit(HN: string);
begin

end;

procedure TRegDailyFrm.ApplicationEvents1Message(var Msg: tagMSG;
  var Handled: Boolean);
var
  zDelta: integer;
begin
  case Msg.message of
    WM_MOUSEWHEEL: begin
                     //if Msg.hwnd = NewHNFrame1.cxTabSheet1.Handle then
                       case pc_controls.ActivePageIndex of
                         1:  begin
                               zDelta := HIWORD(Msg.wParam);
                               if zDelta>120 then
                               begin
                                 NewHNFrame1.p_newpatient.VertScrollBar.Position := NewHNFrame1.p_newpatient.VertScrollBar.Position+8;
                               end
                               else
                               if zDelta=120 then
                               begin
                                 NewHNFrame1.p_newpatient.VertScrollBar.Position := NewHNFrame1.p_newpatient.VertScrollBar.Position-8;
                               end;
                             end;
                       end;      
                   end;
  end;
end;

procedure TRegDailyFrm.frame_seachcb_serach_by_dateClick(Sender: TObject);
begin
  frame_seach.cb_serach_by_dateClick(Sender);

end;

procedure TRegDailyFrm.frame_seachac_return_cardExecute(Sender: TObject);
begin
  frame_seach.ac_return_cardExecute(Sender);
  frame_seach.Ref;
end;

procedure TRegDailyFrm.frame_seachbOPDCardScanClick(Sender: TObject);
begin
  if not ImageOPDURL.Enable then
  begin
    ShowMessage('การใช้งานทุกปิด');
    frame_seach.e_local_hn.SetFocus;
    exit;
  end;

  if not frame_seach.cds_old_search.Active then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    frame_seach.e_local_hn.SetFocus;
    exit;
  end;

  if frame_seach.cds_old_search.IsEmpty then
  begin
    ShowMessage('ต้องค้นหาก่อน');
    frame_seach.e_local_hn.SetFocus;
    exit;
  end;
end;

procedure TRegDailyFrm.frame_seachac_editExecute(Sender: TObject);
begin
  if not showing then
    exit;
  if frame_seach.cds_old_search.FieldByName('pb_cmp_cd').AsString<>user.pb_cmp_cd then
  begin
    ShowMessage('ต้องรับคนไข้ก่อน');
    exit;
  end;
  NewHNFrame1.GetData(frame_seach.cds_old_search.FieldByName('op_hn_local').AsString);
  pc_controls.ActivePageIndex := 1;
end;

procedure TRegDailyFrm.FormShow(Sender: TObject);
begin
  frame_seach.e_local_hn.SetFocus;
  FrameAuthor1.de_search.Date := now;
end;

procedure TRegDailyFrm.frame_seache_hnKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  frame_seach.e_hospital_cdKeyDown(Sender, Key, Shift);
end;

procedure TRegDailyFrm.FraRegICD9101mi_referClick(Sender: TObject);
begin
  FraRegICD9101.mi_referClick(Sender);

end;

end.
