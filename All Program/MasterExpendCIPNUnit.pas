unit MasterExpendCIPNUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, MasterFraUnit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, DB, cxDBData, Menus,
  siComp, cxClasses, DBClient, StdCtrls, cxButtons, ExtCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, commonkhs, MConnect, SConnect, CommonDll;

type
  TMasterExpendCIPN = class(TMasterTypeFra)
    bPrint: TcxButton;
    g_masterDBTableViewCode: TcxGridDBColumn;
    g_masterDBTableViewDescription: TcxGridDBColumn;
    procedure bPrintClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    OpenSTS: boolean;
    procedure CommandExec(socket_conn: TSocketConnection);
  end;

var
  MasterExpendCIPN: TMasterExpendCIPN;

implementation

uses dmPrintUnit, dmMasterUnit, MainUnit;

{$R *.dfm}

{ TMasterExpendCIPN }

procedure TMasterExpendCIPN.bPrintClick(Sender: TObject);
var
  s1, s2, temp, temp1, temp2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  S1 :='select '' ข้อมูลหลัก รหัสกลุ่ม SSData  '' as Title from dummy where T=''T''';
  PRT.DeviceType := PChar('Screen');

  s2 := 'select FN_EXPGRP_CD, FN_EXPGRP_DES '+
        'from FNM_EXPEND_GRP_CIPN '+
        'order by FN_EXPGRP_CD ';
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := PCHAR(S2);
  PRT.caption := PChar(path+F_REPORT_PATH+'');
  if FileExists(path+F_REPORT_PATH+'FNM_EXPEND_GRP_CIPN.rtm') then
    PRT.AFile := PChar(path+F_REPORT_PATH+'FNM_EXPEND_GRP_CIPN.rtm')
  else
    PRT.AFile := PChar('');
  PRT.caption := pchar(PRT.AFile);
  PRT.PRT := pchar('FNM01_PRT');
  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TMasterExpendCIPN.CommandExec(socket_conn: TSocketConnection);
begin
  ATable := 'FNM_EXPEND_GRP_CIPN';
  AKey := 'ID';
  cds.RemoteServer := socket_conn;
  cds.ProviderName := 'dsp_cmd';
  cds.CommandText := 'select * from '+ATable+' order by ID';
  cds.Data := cds.DataRequest(cds.CommandText);
  OpenSTS := true;
end;

end.
