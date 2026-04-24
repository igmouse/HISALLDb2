unit FraRegICD910Unit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxLookAndFeelPainters,
  DBClient, ActnList, cxLookAndFeels, StdCtrls, cxButtons, cxCheckBox,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxContainer, cxTextEdit, cxPC,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, Commondll,
  CommonDllClient, MainUnit, siComp, MConnect, SConnect, CommonKHS,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxNavigator, cxPCdxBarPopupMenu, ComCtrls, dxCore,
  cxDateUtils;//, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  //dxSkinOffice2010Silver;

type
  TFraRegICD910 = class(TFrame)
    g_reglist: TcxGrid;
    g_reglistDBTableView1: TcxGridDBTableView;
    g_reglistDBTableView1OP_VT_DATE: TcxGridDBColumn;
    g_reglistDBTableView1OP_HN: TcxGridDBColumn;
    g_reglistDBTableView1OP_HN_LOCAL: TcxGridDBColumn;
    g_reglistDBTableView1PTNAME: TcxGridDBColumn;
    g_reglistLevel1: TcxGridLevel;
    cxPageControl1: TcxPageControl;
    ts_control: TcxTabSheet;
    Label33: TLabel;
    Label54: TLabel;
    Label32: TLabel;
    Label11: TLabel;
    Label1: TLabel;
    e_hn: TcxTextEdit;
    e_local_hn: TcxTextEdit;
    e_name: TcxTextEdit;
    e_surname: TcxTextEdit;
    de_date: TcxDateEdit;
    cb_searchbydate: TcxCheckBox;
    b_search: TcxButton;
    b_clear: TcxButton;
    cds_reglist: TClientDataSet;
    ds_reglist: TDataSource;
    cds: TClientDataSet;
    cxPageControl2: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    b_icd910: TcxButton;
    al_regicd910: TActionList;
    at_search: TAction;
    at_clear: TAction;
    at_changedate: TAction;
    g_reglistDBTableView1Column1: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    ICD910: TMenuItem;
    g_reglistDBTableView1op_asgn_no: TcxGridDBColumn;
    g_reglistDBTableView1op_asgn_date: TcxGridDBColumn;
    siLang1: TsiLang;
    PopupMenu2: TPopupMenu;
    mi_icd910: TMenuItem;
    mi_refer: TMenuItem;
    b_refer: TcxButton;
    procedure at_searchcExecute(Sender: TObject);
    procedure at_changedatecExecute(Sender: TObject);
    procedure at_clearcExecute(Sender: TObject);
    procedure de_dateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure b_icd910Click(Sender: TObject);
    procedure g_reglistDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure ICD910Click(Sender: TObject);
    procedure mi_icd910Click(Sender: TObject);
    procedure mi_referClick(Sender: TObject);
  private
    { Private declarations }
    FOwner: TComponent;
    FForm: TForm;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Loaded; override;
  public
    { Public declarations }
  end;

implementation

uses dmMasterUnit, GetICD910Unit, ICD109OPDUnit;

{$R *.dfm}

procedure TFraRegICD910.at_searchcExecute(Sender: TObject);
var
  str_cmp: string;
  str: string;
begin
  if cb_searchbydate.Checked then
  begin
    if trim(de_date.Text)='' then
    begin
      MessageDlg('ต้องป้อนวันที่ก่อน', mtWarning, [mbOK], 0);
      de_date.SetFocus;
      exit;
    end;  
  end
  else
  begin
    if (trim(e_hn.Text)='') and (trim(e_local_hn.Text)='') and
       (trim(e_name.Text)='') and (trim(e_surname.Text)='') then
    begin
      MessageDlg('ต้องป้อนค่าก่อน', mtWarning, [mbOK], 0);
      e_hn.SetFocus;
      exit;
    end;

    if trim(e_hn.Text)<>'' then 
      if Length(trim(e_hn.Text))<>10 then
      begin
        MessageDlg('ต้องป้อนค่าให้ครบ10ตัว', mtWarning, [mbOK], 0);
        e_hn.SetFocus;
      end;

    if trim(e_local_hn.Text)<>'' then  
      if Length(trim(e_local_hn.Text))<>10 then
      begin
        e_local_hn.SetFocus;
        exit;
      end;
  end;

  try
    str_cmp := 'select b.pb_cmp_des, a.op_hn, d.op_hn_local, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date, '+
               'rtrim(ltrim(c.pb_pfx_des||'' ''||c.op_name||'' ''||op_sname)) as ptname, '+
               'rtrim(ltrim(op_name)) as op_name, rtrim(ltrim(op_sname)) as op_sname '+
               'from '+
               'opt_assign a '+
               'left join pbm_cmp b on(b.pb_cmp_cd=a.pb_cmp_cd) '+
               'left join opm_pt c on(c.op_hn=a.op_hn) '+
               'left join opm_pt_local d on(d.op_hn=a.op_hn and d.pb_cmp_cd=a.pb_cmp_cd) ';
    //str_cmp := 'select * from reg_icd910 ';
    
    if cb_searchbydate.Checked then
    begin
      str_cmp := str_cmp + 'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.OP_ASGN_DATE='+QtdBDMY_WO_TIME(de_date.Date, '');
    end
    else
    begin
      if trim(e_hn.Text)<>'' then
      begin
        str_cmp := str_cmp+'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.op_hn='+QtdStr(e_hn.Text, '');
        exit;
      end;

      if trim(e_local_hn.Text)<>'' then
      begin
        str_cmp := str_cmp+'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and d.op_hn_local='+QtdStr(e_local_hn.Text, '');
        exit;
      end;

      if trim(e_name.Text)<>'' then
      begin
        str_cmp := str_cmp+'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and c.op_name like '+QtdStr(e_name.Text+'%', '');
      end;

      if trim(e_surname.Text)<>'' then
      begin
        if trim(e_name.Text)='' then
        begin
          str_cmp := str_cmp+'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and c.op_sname like '+QtdStr(e_surname.Text+'%', '');
        end
        else
        begin
          str_cmp := str_cmp+'and c.op_sname like '+QtdStr(e_surname.Text+'%', '');
        end
      end;

    end;
  finally
    cds_reglist.Data := cds_reglist.DataRequest(str_cmp);
    if cds_reglist.IsEmpty then
      MessageDlg('ไม่พบข้อมูล', mtInformation, [mbOK], 0);
  end;    
end;

procedure TFraRegICD910.at_changedatecExecute(Sender: TObject);
begin
  //cb_searchbydate.Checked := not cb_searchbydate.Checked;
  if cb_searchbydate.Checked then
  begin
    EnableControl(ts_control, 1);
    DisableControl(ts_control, 2);
    de_date.SetFocus;
  end
  else
  begin
    DisableControl(ts_control, 1);
    EnableControl(ts_control, 2);
    e_local_hn.SetFocus;
  end;
end;

procedure TFraRegICD910.at_clearcExecute(Sender: TObject);
begin
  //
  SetPanalTextDef(ts_control, 1);
  SetPanalTextDef(ts_control, 2);
end;

procedure TFraRegICD910.de_dateKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    vk_return: at_searchcExecute(nil);
    vk_f12: at_searchcExecute(nil);
  end;
end;

procedure TFraRegICD910.b_icd910Click(Sender: TObject);
{var
  ICD10: TICD10Exec;
  GetICD910Exec: TGetICD910Exec;
  DllHandle: THandle;}
begin
  //if not ShowingForm then
    //exit;

  {DllHandle := 0;
  DllHandle := LoadLibrary(Pchar(Path+'bin\HISICD910.dll'));
  try
    if DllHandle = HINSTANCE_ERROR then
      raise Exception.Create('Unable to Load HISICD910.dll');
    @GetICD910Exec := GetProcAddress(DllHandle, 'GetICD910Exec');
    ICD10.MISC.App := Application;
    ICD10.MISC.Self := Self;
    ICD10.MISC.RemoteServer := dm_master.socket_conn;
    ICD10.MISC.LangDispatcher := dm_master.siLangDispatcher1;
    //ICD10.MICS.LookAndFeelController := MainFrm.lafc_main;
    ICD10.User := User;
    ICD10.Genaral.HN := PChar(cds_reglist.FieldByName('op_hn').AsString);
    ICD10.Genaral.AN := PChar('');
    ICD10.Genaral.LocalHN := PChar(cds_reglist.FieldByName('op_hn_local').AsString);
    ICD10.Genaral.PTNAME := PChar(cds_reglist.FieldByName('ptname').AsString);
    ICD10.VT.vt_date := cds_reglist.FieldByName('op_vt_date').AsDateTime;
    ICD10.VT.vt_no := cds_reglist.FieldByName('OP_VT_NO').AsInteger;
    ICD10.VT.asgn_no := 0;
    ICD10.VT.asgn_date := now;
    if GetICD910Exec(ICD10) then
    begin
    end;
  finally
    if DllHandle<>0 then
      FreeLibrary(DllHandle);
  end;}
  GetICD910Exec;
end;

procedure TFraRegICD910.g_reglistDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  i: integer;
begin
  //b_icd910Click(nil);
  MainFrm.at_reg_icd109_opd.Execute;
  for i := 0 to MainFrm.MDIChildCount-1 do
  begin
    if MainFrm.MDIChildren[i] is TFrmICD109OPD then
    begin
      TFrmICD109OPD(MainFrm.MDIChildren[i]).se_between.Text := '0';
      TFrmICD109OPD(MainFrm.MDIChildren[i]).ac_clear.Execute;
      TFrmICD109OPD(MainFrm.MDIChildren[i]).de_date.Date := cds_reglist.fieldbyname('OP_VT_DATE').AsDateTime;
      TFrmICD109OPD(MainFrm.MDIChildren[i]).de_todate.Date := cds_reglist.fieldbyname('OP_VT_DATE').AsDateTime;
      TFrmICD109OPD(MainFrm.MDIChildren[i]).e_lhn.Text := cds_reglist.fieldbyname('OP_HN_LOCAL').AsString;
      TFrmICD109OPD(MainFrm.MDIChildren[i]).ac_search.Execute;
    end;
  end;
end;

procedure TFraRegICD910.ICD910Click(Sender: TObject);
begin
  b_icd910Click(nil);
end;

constructor TFraRegICD910.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FOwner := AOwner;
end;

destructor TFraRegICD910.Destroy;
begin

  inherited;
end;

procedure TFraRegICD910.Loaded;
begin
  FForm := TForm(FOwner);
  inherited Loaded;
end;

procedure TFraRegICD910.mi_icd910Click(Sender: TObject);
var
  i: integer;
begin
  //b_icd910Click(nil);
  if not cds_reglist.Active then
  begin
    MessageDlg('ต้องค้นหาก่อน', mtError, [mbOK], 0);
  end;
  if cds_reglist.RecordCount=0 then
  begin
    MessageDlg('ไม่มี Record', mtError, [mbOK], 0);
  end;

  MainFrm.at_reg_icd109_opd.Execute;
  for i := 0 to MainFrm.MDIChildCount-1 do
  begin
    if MainFrm.MDIChildren[i] is TFrmICD109OPD then
    begin
      TFrmICD109OPD(MainFrm.MDIChildren[i]).se_between.Text := '0';
      TFrmICD109OPD(MainFrm.MDIChildren[i]).ac_clear.Execute;
      TFrmICD109OPD(MainFrm.MDIChildren[i]).de_date.Date := cds_reglist.fieldbyname('OP_VT_DATE').AsDateTime;
      TFrmICD109OPD(MainFrm.MDIChildren[i]).de_todate.Date := cds_reglist.fieldbyname('OP_VT_DATE').AsDateTime;
      TFrmICD109OPD(MainFrm.MDIChildren[i]).e_lhn.Text := cds_reglist.fieldbyname('OP_HN_LOCAL').AsString;
      TFrmICD109OPD(MainFrm.MDIChildren[i]).ac_search.Execute;
    end;
  end;
end;

procedure TFraRegICD910.mi_referClick(Sender: TObject);
{type
  PPT = ^TPT;
  TPT = packed record
    op_vt_no: integer;
    op_vt_date: TDatetime;
    op_hn: string;
    //op_hn_local: string;
  end;}
//type TShowRefer=function (App:TApplication; connect: TSocketConnection; PathDatabase: Pchar): boolean;
type TShowRefer=function (App: TApplication; connect: TSocketConnection; cds_Hospital, cds_Doc: TClientDataSet; pPath:PChar; U: PUserInfomation; P: PPT): boolean;
//type TShowReferOther=function (App: TApplication; connect: TSocketConnection; pPath:PChar; U: PUserInfomation; P: PPT): boolean;
var
  xHandle: integer;
  ShowRefer: TShowRefer;
  //ShowReferOther: TShowReferOther;
  U: PUserInfomation;
  P: PPT;
begin
  xHandle := LoadLibrary(pchar(path+'bin\HISRefer.dll'));
  if xHandle=0 then
  begin
    MessageDlg('Can''t find '+path+'bin\HISRefer.dll', mtWarning, [mbOK], 0);
    exit;
  end;
  try
    //@ShowReferOther := GetProcAddress(xHandle, 'ShowReferOther');
    @ShowRefer := GetProcAddress(xHandle, 'ShowRefer');
    new(U);
    new(P);
    P^.op_vt_no := cds_reglist.FieldByName('op_vt_no').AsInteger;
    P^.op_vt_date := cds_reglist.FieldByName('op_vt_date').AsDateTime;
    P^.op_hn := cds_reglist.FieldByName('op_hn').AsString;
    U^.pb_cmp_cd := user.pb_cmp_cd;
    ShowRefer(Application, dm_master.socket_conn, dm_master.cds_hosital, dm_master.cds_dr, PChar(path+'bin\'), U, P);
    //ShowReferOther(Application, dm_master.socket_conn, PChar(path+'bin\'), U, P);
    //ShowRefer(Application);
  finally
    if U<>nil then
      Dispose(U);
    if P<>nil then
      Dispose(P);
    FreeLibrary(xHandle);
  end;
end;

end.
