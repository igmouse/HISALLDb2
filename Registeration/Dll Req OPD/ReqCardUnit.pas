unit ReqCardUnit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, StdCtrls, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxButtonEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxLookAndFeelPainters, cxButtons, MConnect, SConnect, Commonkhs, DB,
  DBClient, Menus, cxPC, Commondll, cxMemo, cxGraphics,
  cxDBEdit, siComp, HisComboBox, Grids, DBGrids, cxLookAndFeels,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxPCdxBarPopupMenu, ComCtrls, dxCore, cxDateUtils;

type
  TReqCardFrm = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    e_hn: TcxTextEdit;
    e_name: TcxTextEdit;
    e_local_hn: TcxTextEdit;
    Panel1: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    e_dep_des: TcxTextEdit;
    be_rev_name_des: TcxTextEdit;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    de_borrow_date: TcxDateEdit;
    mm_cause: TcxMemo;
    Label3: TLabel;
    Label8: TLabel;
    e_an: TcxTextEdit;
    Label9: TLabel;
    cb_hospital: TcxComboBox;
    siLang1: TsiLang;
    be_dep_cd: THisButtonEdit;
    be_rev_name_cd: THisButtonEdit;
    cds_update: TClientDataSet;
    ds_dep: TDataSource;
    cds_dep: TClientDataSet;
    ds_emp: TDataSource;
    cds_emp: TClientDataSet;
    cds_temp: TClientDataSet;
    cds_datatimeserver: TClientDataSet;
    ClientDataSet1: TClientDataSet;
    procedure b_okClick(Sender: TObject);
    procedure cb_hospitalPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure DoSave;
    function DoCheck: boolean;
  public
    { Public declarations }
    LA: TStringList;
    op_index_cmd: integer;
    procedure InitializeA;
    procedure FinallylizeA;
  end;

//function ReqCardExec(App: TApplication; U: PUserInfomation; Search: TClientDataSet; HN, Local_hn, op_an, op_name: OleVariant): boolean; stdcall;
function ReqCardExec(RC: TReturnCard): boolean; stdcall;

implementation

//uses dmMasterUnit;

{$R *.DFM}

function ReqCardExec(RC: TReturnCard): boolean; stdcall;
var
  SK: TSocketConnection;
  ReqCardFrm: TReqCardFrm;
begin
  Application := RC.MISC.App;
  ReqCardFrm := TReqCardFrm.Create(Application);
  with ReqCardFrm do
  begin
    try
      cds_datatimeserver.RemoteServer := TSocketConnection(RC.MISC.RemoteServer);
      //de_borrow_date.Date :=  cds_datatimeserver.DataRequest('');
      cds_datatimeserver.CommandText := 'GETDATETIME';
      cds_datatimeserver.Execute;
      de_borrow_date.Date := cds_datatimeserver.Params.ParamByName('DT').AsDateTime;
      e_hn.Text := RC.General.HN;
      e_local_hn.text := RC.General.LocalHN;
      e_name.text := RC.General.PTNAME;
      User := RC.MISC.User;
      LA := TStringList.Create;
      cds_update.RemoteServer := RC.MISC.RemoteServer;
      InitializeA;
      cds_dep.CloneCursor(RC.Master.cds_dep, true);
      cds_emp.CloneCursor(RC.Master.cds_emp, true);
      siLang1.ActiveLanguage := RC.MISC.LangDispatcher.ActiveLanguage;
      //cds_dep := RC.Master.cds_dep;
      //cds_emp := RC.Master.cds_emp;
      //be_dep_cd.HISProperties.DataSource := RC.Master.ds_dep;
      //be_rev_name_cd.HISProperties.DataSource := RC.Master.ds_emp;
      result := ReqCardFrm.ShowModal=ID_OK;
    finally
      FinallylizeA;
      LA.Free;
      ReqCardFrm.free;
    end;
  end;
end;

{function ReqCardExec(App: TApplication; U: TUserInfomation; Search: TClientDataSet; HN, Local_hn, op_an, op_name: OleVariant): boolean; stdcall;
var
  connect: TSocketConnection;
var
  ReqCardFrm: TReqCardFrm;
begin
  Application := App;
  ReqCardFrm := TReqCardFrm.Create(Application);
  with ReqCardFrm do
  begin
    try
      connect := TSocketConnection(Search.RemoteServer);
      DateTimeFromServer := now-GetDateTimeFromServer(connect);
      de_borrow_date.Date := now+DateTimeFromServer;
      e_hn.Text := widestring(HN);
      e_local_hn.text := widestring(Local_hn);
      e_name.text := widestring(op_name);
      User := U;
      LA := TStringList.Create;
      Cds_Search.RemoteServer := Search.RemoteServer;
      Cds_Search.ProviderName := Search.ProviderName;
      InitializeA;
      result := ReqCardFrm.ShowModal=ID_OK;
    finally
      cds_search.Close;
      FinallylizeA;
      LA.Free;
      ReqCardFrm.free;
    end;
  end;
end;
}


{ TReqCardFrm }

procedure TReqCardFrm.FinallylizeA;
begin
  //de_date.Date := now;
end;

procedure TReqCardFrm.InitializeA;
var
  Cds_Search: TClientDataSet;
begin
  Cds_Search := TClientDataSet.Create(Application);
  Cds_Search.RemoteServer := cds_update.RemoteServer;
  Cds_Search.ProviderName := cds_update.ProviderName;
  Cds_Search.CommandText := 'select * from pbm_cmp order by pb_cmp_cd';
  Cds_Search.Data := Cds_Search.DataRequest(Cds_Search.CommandText);
  cb_hospital.Properties.BeginUpdate;
  try
    while not Cds_Search.Eof do
    begin
      cb_hospital.Properties.Items.Add(trim(Cds_Search.FieldByName('pb_cmp_des').AsString));
      LA.Add(trim(Cds_Search.FieldByName('pb_cmp_cd').AsString));
      Cds_Search.Next;
    end;
  finally
    cb_hospital.Properties.EndUpdate;
    if cb_hospital.Properties.Items.Count>=0 then
      cb_hospital.ItemIndex := 0;
    Cds_Search.Close;
    Cds_Search.Free;
  end;
end;

procedure TReqCardFrm.DoSave;
var
  update: TClientDataSet;
  S: string;
  D: TDateTime;
  A: integer;
  //SK: TSocketConnection;
begin
  update := TClientDataSet.Create(Application);
  //SK := TSocketConnection(cds_update.RemoteServer);
  //D := GetDateTimeFromServer(TSocketConnection(cds_update.RemoteServer));
  cds_datatimeserver.Execute;
  D := cds_datatimeserver.Params.ParamByName('DT').AsDateTime;

  try
    update.RemoteServer := cds_update.RemoteServer;
    update.ProviderName := 'dsp_cmd';

    update.CommandText := 'select max(op_gen_id) as op_gen_id from opm_pt_local ';
    update.Open;
    A := update.FieldByName('op_gen_id').AsInteger;
    if A=0 then
    begin
      A := 1
    end
    else
    begin
      A := A+1;
    end;

    update.Close;

    s := 'insert into opt_req_card (pb_cmp_cd, op_hn_local, op_cause, op_req_date, op_hn, '+
         'op_req_dep, op_req_cd, op_gen_id, op_req_sts, op_user_create, op_user_last, op_user_now) '+
         'values('+
         QtdStr(LA[op_index_cmd])+
         QtdStr(e_local_hn.Text)+
         QtdStr(mm_cause.Text)+
         QtdBDMY_WTIME(D)+
         QtdStr(e_hn.Text)+
         QtdStr(be_dep_cd.Text)+
         QtdStr(be_rev_name_cd.Text)+
         QtdStr(A)+
         QtdStr('BORROW')+
         QtdStr(user.pb_user_cd)+
         QtdStr(user.pb_user_cd)+
         QtdStr(user.pb_user_cd, ')');

    update.CommandText := s;
    update.Execute;

    update.CommandText := 'update opm_pt_local set '+
        ' op_opd_card_date='+
        QtdBDMY_WO_TIME(D)+
        ' op_opd_card_time='+
        QtdBDMY_WO_DATE(D)+
        'op_gen_id='+
        QtdStr(A)+
        'op_dep_cd='+
        QtdStr(be_dep_cd.Text, ', op_card_sts=''BORROW'' where op_hn=')+
        QtdStr(e_hn.Text, ' and op_hn_local=')+
        QtdStr(e_local_hn.Text, ' and pb_cmp_cd=')+
        QtdStr(user.pb_cmp_cd, '');
    update.Execute;
    ModalResult := id_ok;
  finally
    update.Free;
  end;
end;

procedure TReqCardFrm.b_okClick(Sender: TObject);
begin
  if DoCheck then
    DoSave;
end;

function TReqCardFrm.DoCheck: boolean;
var
  D: TDateTime;
begin
  result := false;
  D := DateTimeFromServer+now;
  if int(de_borrow_date.Date)<>int(D) then
  begin
    MessageDlg('ต้องคีย์ข้อมูล วันยืมบัตรก่อน', mtError, [mbOK], 0);
    exit;
  end;
  if trim(be_dep_cd.Text)='' then
  begin
    MessageDlg('ต้องคีย์แผนกก่อน', mtError, [mbOK], 0);
    exit;
  end;
  if trim(be_rev_name_cd.Text)='' then
  begin
    MessageDlg('ต้องคีย์ผู้ยืมบัตรก่อน', mtError, [mbOK], 0);
    exit;
  end;
  result := true;
end;

procedure TReqCardFrm.cb_hospitalPropertiesChange(Sender: TObject);
begin
  op_index_cmd := cb_hospital.ItemIndex;
  user.pb_cmp_cd := PCHAR(LA[op_index_cmd]);
  be_dep_cd.Text := '';
  e_dep_des.Text := '';
  be_rev_name_cd.Text := '';
  be_rev_name_des.Text := '';
  be_dep_cd.HISProperties.CommandDef := 'pb_dep_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
  be_rev_name_cd.HISProperties.CommandDef := 'em_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
end;

initialization
  dxInitialize;
finalization
  dxFinalize;

end.
