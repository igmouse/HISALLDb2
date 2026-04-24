unit ReturnCardUnit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, StdCtrls, ExtCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxButtonEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxLookAndFeelPainters, cxButtons, MConnect, SConnect, Commonkhs, DB,
  DBClient, CommonRegUnit, Menus, commondll, cxPC,
  HisComboBox, siComp, cxLookAndFeels, cxGraphics, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  ComCtrls, dxCore, cxDateUtils;

type
  TReturnCardFrm = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Panel1: TPanel;
    Label6: TLabel;
    be_rev_name_des: TcxTextEdit;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    e_hn: TcxTextEdit;
    e_name: TcxTextEdit;
    e_local_hn: TcxTextEdit;
    Label8: TLabel;
    e_an: TcxTextEdit;
    Label5: TLabel;
    cxDateEdit1: TcxDateEdit;
    siLang1: TsiLang;
    be_rev_name_cd: THisButtonEdit;
    cds_update: TClientDataSet;
    cxLookAndFeelController1: TcxLookAndFeelController;
    SocketConnection1: TSocketConnection;
    cds_emp: TClientDataSet;
    ds_emp: TDataSource;
    cds_datatimeserver: TClientDataSet;
    procedure b_okClick(Sender: TObject);
  private
    { Private declarations }
    //FSocket_conn: TSocketConnection;
    //FCds_Search: TClientDataSet;
    FD: String;
    procedure DoSave;
    function DoChack: boolean;
  public
    { Public declarations }
    //Call: TCallBackDll;
    //RS: Tr
    procedure InitializeA;
    procedure FinallylizeA;
  end;

function ReturnCardExec(RC: TReturnCard): boolean; stdcall;

implementation

{$R *.DFM}

function ReturnCardExec(RC: TReturnCard): boolean; stdcall;
var
  ReturnCardFrm: TReturnCardFrm;  
begin
  Application := RC.MISC.App;
  ReturnCardFrm := TReturnCardFrm.Create(Application);
  with ReturnCardFrm do
  begin
    try
      //siLang1.Language := RC.MISC.LangDispatcher.Language;
      cds_datatimeserver.RemoteServer := TSocketConnection(RC.MISC.RemoteServer);
      cds_datatimeserver.CommandText := 'GETDATETIME';
      cxLookAndFeelController1.Kind := RC.MISC.LookAndFeelController.Kind;
      e_hn.Text := widestring(RC.General.HN);
      e_local_hn.text := widestring(RC.General.LocalHN);
      e_name.text := widestring(RC.General.PTNAME);
      cds_update.RemoteServer := RC.MISC.RemoteServer;
      cds_update.ProviderName := 'dsp_cmd';
      //be_rev_name_cd.HISProperties.DataSource := RC.Master.ds_emp;
      User := RC.MISC.User;
      siLang1.ActiveLanguage := RC.MISC.LangDispatcher.ActiveLanguage;
      cds_emp.CloneCursor(RC.Master.cds_emp, True);
      be_rev_name_cd.HISProperties.CommandDef := 'em_cmp_cd='+QtdStr(RC.cmp_rev, '');
      InitializeA;
      result := ReturnCardFrm.ShowModal=ID_OK;
    finally
      cds_update.Close;
      FinallylizeA;
      ReturnCardFrm.free;
    end;
  end;
end;

{ TReqCardFrm }

procedure TReturnCardFrm.FinallylizeA;
begin

end;

procedure TReturnCardFrm.InitializeA;
var
  Cds_Search: TClientDataSet;
begin
  Cds_Search := TClientDataSet.Create(application);
  Cds_Search.RemoteServer := cds_update.RemoteServer;
  Cds_Search.ProviderName := 'dsp_cmd';
  Cds_Search.CommandText := 'select max(op_req_date) as op_req_date from opt_req_card where op_hn='+
                              QtdStr(e_hn.Text, ' and (op_rcv_cd='''' or op_rcv_cd is null)');
  try
    FD := '';
    Cds_Search.Open;
    if not Cds_Search.IsEmpty then
    begin
      if not Cds_Search.FieldByName('op_req_date').IsNull then
      begin
        cxDateEdit1.Date := Cds_Search.FieldByName('op_req_date').AsDateTime;
        FD := FormatDateTime('yyyy-mm-dd hh:mm:ss', Cds_Search.FieldByName('op_req_date').AsDateTime);
      end;
    end;
  finally
    Cds_Search.close;
    Cds_Search.Free;
  end;
end;

procedure TReturnCardFrm.DoSave;
var
  update: TClientDataSet;
  S: string;
  D: TDateTime;
begin
  update := TClientDataSet.Create(Application);
  //D := GetDateTimeFromServer(TSocketConnection(cds_update.RemoteServer));
  cds_datatimeserver.Execute;
  D := cds_datatimeserver.Params.ParamByName('DT').AsDateTime;
  try
    update.RemoteServer := cds_update.RemoteServer;
    update.ProviderName := 'dsp_cmd';

    s := 'update opt_req_card set op_rcv_cd='+
         QtdStr(be_rev_name_cd.Text)+'op_rcv_date='+
         QtdBDMY_WTIME(D)+' op_user_last='+
         QtdStr(user.pb_user_cd)+'op_user_now='+
         QtdStr(user.pb_user_Cd)+'pb_cmp_cd='+
         QtdStr(user.pb_cmp_cd)+'op_hn_local='+
         QtdStr(e_local_hn.Text, ' ')+
         'where op_hn='+QtdStr(e_hn.Text, '')+' and op_req_date='''+FD+'''';
    update.CommandText := s;
    update.Execute;

    s := 'update opm_pt_local set op_dep_cd='+QtdStr(user.pb_user_cd, ', op_card_sts=''NORMAL'' ')+
         'where op_hn='+
         QtdStr(e_hn.Text, ' and op_hn_local=')+
         QtdStr(e_local_hn.Text, ' and pb_cmp_cd=')+
         QtdStr(user.pb_cmp_cd, '');

    update.CommandText := s;
    update.Execute;
    ModalResult := id_ok;
  finally
    update.Free;
  end;

end;

procedure TReturnCardFrm.b_okClick(Sender: TObject);
begin
  if DoChack then
    DoSave;
end;

function TReturnCardFrm.DoChack: boolean;
begin
  result := false;
  if trim(be_rev_name_cd.Text)='' then
  begin
    MessageDlg('ต้องคีย์ ผู้คืนบัตร ก่อน', mtError, [mbOK], 0);
    exit;
  end;
  result := true;
end;

initialization
  dxInitialize;
finalization
  dxFinalize;

end.
