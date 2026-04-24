unit SendMsgFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, Mask, DBCtrls, DB, DBClient, Menus,
  cxLookAndFeelPainters, cxButtons, cxControls, cxPC, jpeg, siComp, cxGraphics,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu, DateUtils;

type
  TDllUser = Record
    dll_user  ,
    dll_use_cmp_cd ,
    dll_em_cmp_cd ,
    dll_em_cd ,
    dll_dft_cmp_cd ,
    dll_dft_dep_cd ,
    dll_user_type ,
    dll_lang,
    dll_lhn : string;
    dll_Ghn : string;
    dll_RemoteServer : TCustomRemoteServer;
  end;
  TfrmSendMsg = class(TForm)
    DBMemo1: TDBMemo;
    opm_pt: TClientDataSet;
    dopm_pt: TDataSource;
    cxTabControl1: TcxTabControl;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    cxTabControl2: TcxTabControl;
    EditBtn: TcxButton;
    CancelBtn: TcxButton;
    SaveBtn: TcxButton;
    CloseBtn: TcxButton;
    Image1: TImage;
    siLang1: TsiLang;
    DBEdit3: TDBEdit;
    Label3: TLabel;
    csearch: TClientDataSet;
    exec: TClientDataSet;
    procedure EditBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CancelBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);

  private
    FYear: integer;
    FShowForm: boolean;
    FItems: string;
    FFinishDate: Tdate;
    FStartDate: Tdate;
    procedure SetFFinishDate(const Value: Tdate);
    procedure SetFItems(const Value: string);
    procedure SetFShowForm(const Value: boolean);
    procedure SetFStartDate(const Value: Tdate);
    procedure SetFYear(const Value: integer);
    { Private declarations }
    property ShowForm: boolean read FShowForm write SetFShowForm;
    property StartDate: Tdate read FStartDate write SetFStartDate;
    property FinishDate: Tdate read FFinishDate write SetFFinishDate;
    property Items: string read FItems write SetFItems;
    property Year: integer read FYear write SetFYear;
  public
    { Public declarations }
    OldMessage: string;
    Ghn: string;
  end;

  function ShowMemoDlg(MainApp: TApplication; fdm: TCustomRemoteServer; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, flhn: OleVariant): OleVariant;
  function ShowMemoDlgAdd(MainApp: TApplication; fdm: TCustomRemoteServer; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, flhn: OleVariant): OleVariant;

var
  frmSendMsg: TfrmSendMsg;
  dlluser: TDlluser;


implementation

uses dmMasterUnit;
const
  advMessage: string = '*** ผู้ป่วยยังไม่ได้รับการตรวจ PAP SMEAR ***';

{$R *.dfm}

function ShowMemoDlg(MainApp: TApplication ; fdm: TCustomRemoteServer ; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, flhn :OleVariant): OleVariant;
var
   Form1: TFrmSendMsg;
begin
  Application              := MainApp;
  dlluser.dll_user         := fuser;
  dlluser.dll_use_cmp_cd   := fuse_cmp;
  dlluser.dll_em_cmp_cd    := femp_cmp;
  dlluser.dll_em_cd        := femp;
  dlluser.dll_dft_cmp_cd   := fdftcmp;
  dlluser.dll_dft_dep_cd   := fdftdep;
  dlluser.dll_user_type    := fusertype;
  dlluser.dll_lhn          := flhn;

  //dlluser.dll_RemoteServer := fdm;
  Form1 := TFrmSendMsg.Create(nil);
  try
    //if Form1.ShowForm then
    begin
      Form1.siLang1.ActiveLanguage := strtoint(flang);
      Form1.ShowModal;
    end;
  finally
    Form1.Free;
  end;  
end;

function ShowMemoDlgAdd(MainApp: TApplication ; fdm: TCustomRemoteServer ; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, flhn :OleVariant): OleVariant;
var
   Form1: TFrmSendMsg;
begin
  Application              := MainApp;
  dlluser.dll_user         := fuser;
  dlluser.dll_use_cmp_cd   := fuse_cmp;
  dlluser.dll_em_cmp_cd    := femp_cmp;
  dlluser.dll_em_cd        := femp;
  dlluser.dll_dft_cmp_cd   := fdftcmp;
  dlluser.dll_dft_dep_cd   := fdftdep;
  dlluser.dll_user_type    := fusertype;
  dlluser.dll_lhn          := flhn;

  //dlluser.dll_RemoteServer := fdm;
  Form1 := TFrmSendMsg.Create(nil);
  try
    //if Form1.ShowForm then
    begin
      Form1.siLang1.ActiveLanguage := strtoint(flang);
      Form1.ShowModal;
    end;
  finally
    Form1.Free;
  end;
end;


procedure TfrmSendMsg.EditBtnClick(Sender: TObject);
begin
  dbmemo1.ReadOnly  := false;
  EditBtn.Enabled   := false;
  CancelBtn.Enabled := true;
  SaveBtn.Enabled   := true;
  opm_pt.Edit;
  dbmemo1.SetFocus;
end;

procedure TfrmSendMsg.FormShow(Sender: TObject);
begin
  dbmemo1.ReadOnly  := true;
  EditBtn.Enabled   := true;
  CancelBtn.Enabled := false;
  SaveBtn.Enabled   := false;
end;

procedure TfrmSendMsg.CancelBtnClick(Sender: TObject);
begin
  opm_pt.cancel;
  FormShow(sender);
end;

procedure TfrmSendMsg.SaveBtnClick(Sender: TObject);
begin
  try
    opm_pt.DataRequest('insert into opt_pt_local_log(pb_cmp_cd, op_hn, op_memo_old, op_memo_new, user_update) values '
    +'('''+dlluser.dll_use_cmp_cd+''', '''+Ghn+''', '''+OldMessage+''', '''+dbmemo1.text+''', '''+dlluser.dll_user+''') ');

    opm_pt.DataRequest('update opm_pt_local set op_memo = '''+dbmemo1.text+''' where pb_cmp_cd = '''+dlluser.dll_use_cmp_cd+''' and op_hn_local = '''+dlluser.dll_lhn+'''');

  except
    on E : Exception do
      ShowMessage(E.ClassName+' error raised, with message : '+E.Message);
  end;

  FormShow(Sender);
end;

procedure TfrmSendMsg.SetFFinishDate(const Value: Tdate);
begin
  FFinishDate := Value;
end;

procedure TfrmSendMsg.SetFItems(const Value: string);
begin
  FItems := Value;
end;

procedure TfrmSendMsg.SetFShowForm(const Value: boolean);
begin
  FShowForm := Value;
end;

procedure TfrmSendMsg.SetFStartDate(const Value: Tdate);
begin
  FStartDate := Value;
end;

procedure TfrmSendMsg.SetFYear(const Value: integer);
begin
  FYear := Value;
end;

procedure TfrmSendMsg.FormCreate(Sender: TObject);
var
  i: integer;
  strList: TStringList;
  myYear, myMonth, myDay : Word;

  function getProfile(): boolean;
  begin
    opm_pt.close;
    opm_pt.Commandtext :=
      'select (opm_pt.pb_pfx_des||'' ''||opm_pt.op_name||'' ''||opm_pt.op_sname) pt_name,' +
      'year(CURRENT TIMESTAMP - opm_pt.op_birth) age,'+
      'opm_pt.op_sex,'+
      'opm_pt.op_hn,'+
      'opm_pt_local.op_hn_local,'+
      'opm_pt_local.op_memo, ' +
      'opm_pt_local.op_card_sts '+
      'from opm_pt_local ' +
      'inner join opm_pt '+
      ' on opm_pt.op_hn = opm_pt_local.op_hn ' +
      ' where pb_cmp_cd = '+QuotedStr(dlluser.dll_use_cmp_cd) +
      ' and op_hn_local = '+QuotedStr(dlluser.dll_lhn);
    opm_pt.open;
    if trim(opm_pt.FieldByName('op_memo').asstring) = '' then
      result := false
    else
    begin
      OldMessage := trim(opm_pt.FieldByName('op_memo').asstring);
      Ghn := opm_pt.FieldByName('op_hn').asstring;
      result := true;
    end;
  end;

begin
//  if dlluser.dll_skin = '' then
//    dxSkinController1.SkinName := 'LiquidSky';
  year := yearof(dm_master.GetDateTime);
  StartDate  := EncodeDate(year, 01, 01);
  FinishDate := EncodeDate(year, 12, 31);

  csearch.CommandText :=
    'SELECT PB_TRACE_PACKAGE '+
    'FROM pbm_trace '+
    'WHERE pb_trace_cd = ''PAPSMEAR'' ';
  csearch.Data := csearch.DataRequest(csearch.CommandText);

  try
    strList := TStringList.Create;
    strList.DelimitedText := csearch.FieldByName('PB_TRACE_PACKAGE').value;
    strList.Delimiter := ',';
    items := '';
    for i := 0 to strList.Count - 1 do
    begin
      items := items + QuotedStr(strList[i]);
      if strList.Count -1 > i then
        items := items + ','
    end;
  finally
    strList.Free;
  end;

  //showForm := getProfile();
  getProfile();
  if ((opm_pt.FieldByName('op_card_sts').AsString='CANCEL') or
     (opm_pt.FieldByName('op_card_sts').AsString='DEAD'))
  then
  begin
    showForm := false;
    exit;
  end;
  
  if ((opm_pt.FieldByName('OP_SEX').Value = 'F') or (opm_pt.FieldByName('OP_SEX').Value = 'หญิง')) and
     ((opm_pt.FieldByName('age').Value >= 30) and (opm_pt.FieldByName('age').Value <= 60))  then
  begin
    exec.close;
    exec.CommandText :=
      'select pbm_cmp.pb_cmp_des,'+
      'lbt_head.op_vt_date '+
      'from lbt_head '+
      'inner join lbt_detail '+
      ' on  lbt_head.pb_cmp_cd = lbt_detail.pb_cmp_cd '+
      ' and lbt_head.lb_req_type = lbt_detail.lb_req_type '+
      ' and lbt_head.lb_req_no = lbt_detail.lb_req_no '+
      'inner join opt_assign '+
      ' on  lbt_head.pb_cmp_cd = opt_assign.pb_cmp_cd '+
      ' and lbt_head.op_vt_date = opt_assign.op_vt_date '+
      ' and lbt_head.op_vt_no = opt_assign.op_vt_no '+
      ' and lbt_head.op_asgn_date = opt_assign.op_asgn_date '+
      ' and lbt_head.op_asgn_no = opt_assign.op_asgn_no '+
      'inner join opm_pt '+
      ' on  lbt_head.op_hn = opm_pt.op_hn '+
      'inner join pbm_cmp '+
      ' on lbt_head.pb_cmp_cd = pbm_cmp.pb_cmp_cd '+
      'where lbt_detail.lb_cd in ('+Items+') '+
      ' and lbt_head.lb_req_date between '+ QuotedStr(formatdatetime('yyyy-mm-dd',startDate)) +' and '+ QuotedStr(formatdatetime('yyyy-mm-dd',finishDate)) +
      ' and lbt_head.op_hn = '+QuotedStr(opm_pt.FieldByName('OP_HN').value) +
      ' and year(CURRENT TIMESTAMP - opm_pt.op_birth) between 30 and 60 ';
    exec.open;
    if exec.RecordCount = 0 then
    begin
      if pos('PAP SMEAR',opm_pt.FieldByName('op_memo').AsString) = 0  then
      begin
        exec.close;
        exec.CommandText :=
          'update opm_pt_local set '+
          ' op_memo = op_memo || CHR(13) || '+ QuotedStr(advMessage) +
          ' where pb_cmp_cd = '+QuotedStr(dlluser.dll_use_cmp_cd) +
          ' and op_hn = '+QuotedStr(opm_pt.FieldByName('OP_HN').value);
        exec.DataRequest(exec.CommandText);
        exec.close;
      end;
    end else
    begin
      exec.close;
      exec.CommandText :=
        'update opm_pt_local set '+
        ' op_memo = REPLACE (op_memo,'+ QuotedStr(advMessage)+','''') '+
        ' where pb_cmp_cd = '+QuotedStr(dlluser.dll_use_cmp_cd) +
        ' and op_hn = '+QuotedStr(opm_pt.FieldByName('OP_HN').value);
      exec.DataRequest(exec.CommandText);
      exec.close;
    end;
  end;

  showForm := getProfile();

//  opm_pt.Data := opm_pt.DataRequest('select (opm_pt.pb_pfx_des||'' ''||opm_pt.op_name||'' ''||opm_pt.op_sname)pt_name,'
//                                   +'opm_pt.op_hn, opm_pt_local.op_hn_local, opm_pt_local.op_memo '
//                                   +'from opm_pt_local '
//                                   +'inner join opm_pt on opm_pt.op_hn = opm_pt_local.op_hn '
//                                   +'where opm_pt_local.pb_cmp_cd = '''+dlluser.dll_use_cmp_cd+''' and opm_pt_local.op_hn_local = '''+dlluser.dll_lhn+'''');
end;

end.
