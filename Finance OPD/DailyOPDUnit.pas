unit DailyOPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxPC, CommonKHS, FinOPDUnit, AppEvnts, siComp,
  fraOPDReportUnit, ActnList, Menus, DB, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu;
  
{$INCLUDE ..\DEF.PAS}

type
  TDailyOPDFrm = class(TForm)
    pc_master: TcxPageControl;
    ts_seach_daily: TcxTabSheet;
    FinOPDFra1: TFinOPDFra;
    siLang1: TsiLang;
    ts_opdreport: TcxTabSheet;
    fraOPDReport1: TfraOPDReport;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pc_masterChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DailyOPDFrm: TDailyOPDFrm;

implementation

uses dmMasterUnit, DMFinOPDUnit, DisposeUnit;

{$R *.dfm}

procedure TDailyOPDFrm.FormCreate(Sender: TObject);
begin
  //dm_finopd := Tdm_finopd.Create(self);
  pc_master.ActivePageIndex := 0;
  FinOPDFra1.CommandExec(dm_master.socket_conn);
  FinOPDFra1.al_main.State := asNormal;
  Application.OnMessage := FinOPDFra1.AOnMessage;
  FinOPDFra1.EnableSTS;
  with FinOPDFra1 do
  begin
    {$IF DEFINED(SERIAL)}
    cds_searchpb_now_comname.FieldKind := fkData;
    cds_searchpb_now_cd.FieldKind := fkData;
    cds_searchpb_now_type.FieldKind := fkData;
    cb_serail.Visible := true;
    cb_serail.Checked := true;
    cb_group_drug.Checked := false;
    cb_group_drug.Visible := false;
    t_main.Enabled := true;
    {$ELSE}
    cds_searchpb_now_comname.FieldKind := fkCalculated;
    cds_searchpb_now_cd.FieldKind := fkCalculated;
    cds_searchpb_now_type.FieldKind := fkCalculated;
    FinOPDFra1.g_mainDBTableView1STS.Visible := false;
    cb_serail.Visible := false;
    cb_serail.Checked := false;
    at_payout.Enabled := true;
    {$IFEND}
    if cb_serail.Checked then
    begin
      cb_byvnpn.Enabled := false;
      e_vt_no.Enabled := false;
      e_asgn_no.Enabled := false;
    end;
  end;
end;

procedure TDailyOPDFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  //FreeAndNull(dm_finopd);
  DisposeOPDKeepFrm;
  DisposeFinOrderRigthFrm;
  //DisposeFinIPDOrderRigthFrm;
  FinOPDFra1.t_main.Enabled := false;
  Application.OnMessage := nil;
  Action := caFree;
end;

procedure TDailyOPDFrm.FormShow(Sender: TObject);
begin
  {$IF DEFINED(SERIAL)}
  FinOPDFra1.e_bydate.SetFocus;
  {$ELSE}
  FinOPDFra1.e_vt_no.SetFocus;
  {$IFEND}
end;

procedure TDailyOPDFrm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //FinOPDFra1.AKeyPreview(Sender, key, Shift);
end;

procedure TDailyOPDFrm.pc_masterChange(Sender: TObject);
begin
  if TcxPageControl(Sender).ActivePage=ts_seach_daily then
  begin
    fraOPDReport1.al_finopd.State := asSuspended;
    FinOPDFra1.al_main.State := asNormal;
    FinOPDFra1.t_main.Enabled := true;

    FinOPDFra1.EnableSTS;
  end;
  if TcxPageControl(Sender).ActivePage=ts_opdreport then
  begin
    fraOPDReport1.al_finopd.State := asNormal;
    FinOPDFra1.t_main.Enabled := true;
    FinOPDFra1.al_main.State := asSuspended;
  end;
end;

procedure TDailyOPDFrm.FormActivate(Sender: TObject);
begin
  {$IFDEF SERIAL}
  if FinOPDFra1.cb_serail.Checked then
  begin
    if not FinOPDFra1.t_main.Enabled then
      FinOPDFra1.t_main.Enabled := true;
  end
  else
    FinOPDFra1.t_main.Enabled := false;
  {$ENDIF}  
end;

procedure TDailyOPDFrm.FormDeactivate(Sender: TObject);
begin
  {$IFDEF SERIAL}
  if FinOPDFra1.cb_serail.Checked then
    FinOPDFra1.t_main.Enabled := false;
  {$ENDIF}  
end;

end.
