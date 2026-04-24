unit ChangeOPDCard;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxControls, Menus, cxLookAndFeelPainters, StdCtrls,
  cxButtons, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxContainer, cxTextEdit, cxGroupBox,
  cxRadioGroup, cxMaskEdit, cxDropDownEdit, cxMemo, Provider,
  DBClient, cxNavigator, cxDBNavigator, cxDBEdit, Commondll, Commonkhs,
  siComp, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxPCdxBarPopupMenu, cxLookAndFeels, dxCore;

type
  TChangeOPDCardFrm = class(TForm)
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    Label1: TLabel;
    Label3: TLabel;
    e_hn: TcxTextEdit;
    Label2: TLabel;
    g_main: TcxGrid;
    g_mainDBTableView1: TcxGridDBTableView;
    g_mainLevel1: TcxGridLevel;
    cds_moving_opd_card: TClientDataSet;
    Label4: TLabel;
    e_local_hn: TcxTextEdit;
    g_mainDBTable_opt_req_des: TcxGridDBColumn;
    g_mainDBTable_op_req_date: TcxGridDBColumn;
    cxDBNavigator1: TcxDBNavigator;
    ds_moving_opd_card: TDataSource;
    e_op_dep: TcxDBTextEdit;
    e_op_note: TcxDBMemo;
    g_mainDBTable_op_sts: TcxGridDBColumn;
    b_print: TcxButton;
    Label5: TLabel;
    cxTextEdit1: TcxTextEdit;
    siLang1: TsiLang;
    Label6: TLabel;
    e_ptname: TcxTextEdit;
    procedure cds_moving_opd_cardAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
    FCDS_UPDATE: TClientDataSet;
  public
    { Public declarations }
    command: string;
    dt: TDateTime;
    gen_id: integer;
    procedure GetDB;
    procedure InitializeA;
    procedure FinallylizeA;
  end;

//var
  //FOLD_APP: TApplication;

//function ChangeOPDCardExec(APP: TApplication; CDS: TClientDataSet; U: PUserInfomation; HN, LOCAL_HN: OleVariant; DATE_TIME: TDateTime; GEN: integer): boolean; stdcall;
function ChangeOPDCardExec(RC: TRecordCard): boolean; stdcall;

implementation

{$R *.dfm}

//function ChangeOPDCardExec(APP: TApplication; CDS: TClientDataSet; U: PUserInfomation; HN, LOCAL_HN: OleVariant; DATE_TIME: TDateTime; GEN: integer): boolean; stdcall;
function ChangeOPDCardExec(RC: TRecordCard): boolean; stdcall;
var
  ChangeOPDCardFrm: TChangeOPDCardFrm;
begin
  Application := RC.MISC.App;
  ChangeOPDCardFrm := TChangeOPDCardFrm.Create(Application);
  result := false;
  with ChangeOPDCardFrm do
  begin
    try
      siLang1.ActiveLanguage := RC.MISC.LangDispatcher.ActiveLanguage;
      cds_moving_opd_card.RemoteServer := RC.MISC.RemoteServer;//CDS.RemoteServer;
      cds_moving_opd_card.ProviderName := 'dsp_cmd';
      //dt := DATE_TIME;
      gen_id := RC.GEN;
      User := RC.MISC.User;
      e_hn.Text := string(RC.General.HN);
      e_local_hn.Text := string(RC.General.LocalHN);
      e_ptname.Text := string(RC.General.PTNAME);
      InitializeA;
      ChangeOPDCardFrm.ShowModal;
      result := true;
    finally
      FinallylizeA;
      ChangeOPDCardFrm.Free;
    end;
  end;
end;

{ TChangeOPDCardFrm }

procedure TChangeOPDCardFrm.FinallylizeA;
begin
  cds_moving_opd_card.Close;
end;

procedure TChangeOPDCardFrm.GetDB;
begin
  {
  cds_moving_opd_card.CommandText := 'select dep.pb_dep_des, rc.op_req_date, rs.pb_rec_des, rc.op_cause '+
      'from opt_req_card rc '+
      'left join pbm_depart dep on(rc.op_req_dep=dep.pb_dep_cd and rc.pb_cmp_cd=dep.pb_dep_cmp_cd) '+
      'left join pbm_record_status rs on(rc.op_req_sts=rs.pb_rec_cd) '+
      'where rc.pb_cmp_cd='+
      QtdStr(user.pb_cmp, ' and rc.op_hn=')+
      qtdstr(e_hn.Text, ' and rc.op_req_date=')+
      QtdBDMYA(dt, ' and rc.op_gen_id=')+
      qtdstr(gen_id, '');
  cds_moving_opd_card.Open;
  }
  cds_moving_opd_card.CommandText := 'select dep.pb_dep_des, rc.op_req_date, rs.pb_rec_des, rc.op_cause '+
      'from opt_req_card rc '+
      'left join pbm_depart dep on(rc.op_req_dep=dep.pb_dep_cd and rc.pb_cmp_cd=dep.pb_dep_cmp_cd) '+
      'left join pbm_record_status rs on(rc.op_req_sts=rs.pb_rec_cd) '+
      'where rc.pb_cmp_cd='+
      QtdStr(user.pb_cmp_Cd, ' and rc.op_hn=')+
      qtdstr(e_hn.Text, ' and rc.op_gen_id=')+
      qtdstr(gen_id, '');
  cds_moving_opd_card.Data := cds_moving_opd_card.DataRequest(cds_moving_opd_card.CommandText);
end;

procedure TChangeOPDCardFrm.InitializeA;
begin
  GetDB;
end;

procedure TChangeOPDCardFrm.cds_moving_opd_cardAfterScroll(
  DataSet: TDataSet);
begin
  //e_op_dep.Text := cds_moving_opd_card.Fieldbyname('pb_rec_des').AsString;
  //e_op_note.Text := cds_moving_opd_card.Fieldbyname('op_cause').AsString;
end;

initialization
  dxInitialize;
finalization
  dxFinalize;

end.
