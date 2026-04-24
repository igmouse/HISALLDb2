unit MasterMarketingUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxPC, {CheckUpUnit, }cxLookAndFeels, CommonDll, Commonkhs,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxButtonEdit, HisComboBox,
  StdCtrls, MConnect, SConnect, MasterARUnit, {DMMarketingUnit,} MasterUnit,
  MasterTypeUnit, siComp, CheckUpUnit;

type
  TMarketingFrm = class(TForm)
    pc_master: TcxPageControl;
    ts_checkup: TcxTabSheet;
    ts_mastertype: TcxTabSheet;
    fraMasterType1: TfraMasterType;
    siLang1: TsiLang;
    FraCheckUp1: TFraCheckUp;
    ts_marketing: TcxTabSheet;
    FraMarterAR1: TFraMarterAR;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    Marketing: TMarketing;
  end;

var
  MarketingFrm: TMarketingFrm;  

function MarketingExec(Marketing: TMarketing): boolean; stdcall;

implementation

uses DMMarketingUnit;

{$R *.dfm}

function MarketingExec(Marketing: TMarketing): boolean; stdcall;
begin
  result := false;
  Application := Marketing.MICS.App;
  MarketingFrm := TMarketingFrm.Create(Application.MainForm);
  dm_marketing := Tdm_marketing.Create(Application.MainForm);
  MarketingFrm.Marketing := Marketing;
  user := Marketing.MICS.User;
  with MarketingFrm do
    try
      if Marketing.MICS.LangDispatcher<>nil then
      begin
        FraMarterAR1.siLang1.ActiveLanguage := Marketing.MICS.LangDispatcher.ActiveLanguage;
        FraCheckUp1.siLang1.ActiveLanguage := Marketing.MICS.LangDispatcher.ActiveLanguage;
        fraMasterType1.siLang1.ActiveLanguage := Marketing.MICS.LangDispatcher.ActiveLanguage;
        siLang1.ActiveLanguage := Marketing.MICS.LangDispatcher.ActiveLanguage;
      end;
      FraMarterAR1.Init;
      FraMarterAR1.e_company_cd.Text := '';
      FraMarterAR1.e_company_des.Text := '';
      FraCheckUp1.cds_head.RemoteServer := Marketing.MICS.RemoteServer;
      FraCheckUp1.cds_detail.RemoteServer := Marketing.MICS.RemoteServer;
      FraCheckUp1.cds_type.RemoteServer := Marketing.MICS.RemoteServer;
      FraMarterAR1.cds_marketing.RemoteServer := Marketing.MICS.RemoteServer;
      FraCheckUp1.cds_ar.CloneCursor(Marketing.cds_ar, true);
      FraCheckUp1.cds_lab_code.CloneCursor(Marketing.cds_lab_code, true);
      FraCheckUp1.cds_df_code.CloneCursor(Marketing.cds_df_code, true);
      FraCheckUp1.cds_xray_code.CloneCursor(Marketing.cds_xray_code, true);
      FraCheckUp1.cds_service_code.CloneCursor(Marketing.cds_service_code, true);
      FraCheckUp1.Init;
      FraCheckUp1.cb_status.ItemIndex := 0;
      FraCheckUp1.socket_conn := TSocketConnection(Marketing.MICS.RemoteServer);
      fraMasterType1.cds_MasterType.RemoteServer := TSocketConnection(Marketing.MICS.RemoteServer);
      fraMasterType1.Selected;
      dm_marketing.cds_mastertype.CloneCursor(fraMasterType1.cds_MasterType, true);
      with dm_marketing do
      begin
        cds_ar.CloneCursor(Marketing.cds_ar, true);
        cds_ctry.CloneCursor(Marketing.cds_ctry, true);
        cds_dist.CloneCursor(Marketing.cds_dist, true);
        cds_prov.CloneCursor(Marketing.cds_prov, true);
        cds_ampr.CloneCursor(Marketing.cds_ampr, true);
        cds_update.RemoteServer := Marketing.MICS.RemoteServer;
      end;

    finally
       //MarketingFrm.Free;
    end;
  //MarketingFrm := TMarketingFrm.Create();
end;

procedure TMarketingFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  //MarketingFrm.Free;
  dm_marketing.Free;
  Action := caFree;
end;

end.
