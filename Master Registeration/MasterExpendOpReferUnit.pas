unit MasterExpendOpReferUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, MasterFraUnit, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxLookAndFeelPainters,
  DBClient, StdCtrls, cxButtons, ExtCtrls, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, commonkhs, MConnect, SConnect, Menus, siComp, CommonDll,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsDefaultPainters, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator;

type
  TMasterExpendOpRefer = class(TMasterTypeFra)
    g_masterDBTableView1DBFN_EXPOPREFER_CD: TcxGridDBColumn;
    g_masterDBTableView1DBFN_EXPOPREFER_DES: TcxGridDBColumn;
    bPrint: TcxButton;
    procedure bPrintClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    OpenSTS: boolean;
    procedure CommandExec(socket_conn: TSocketConnection);
  end;

var
  MasterExpendOpRefer: TMasterExpendOpRefer;

implementation


uses dmPrintUnit, dmMasterUnit, MainUnit;

{$R *.dfm}

{ TMasterTypeFra9 }

procedure TMasterExpendOpRefer.CommandExec(socket_conn: TSocketConnection);
begin
  ATable := 'FNM_EXPEND_GRP_OPREFER';
  AKey := 'ID';
  cds.RemoteServer := socket_conn;
  cds.ProviderName := 'dsp_cmd';
  cds.CommandText := 'select * from '+ATable+' order by ID';
  cds.Data := cds.DataRequest(cds.CommandText);
  OpenSTS := true;
end;

procedure TMasterExpendOpRefer.bPrintClick(Sender: TObject);
var
  s1, s2, temp, temp1, temp2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  S1 :='select '' ข้อมูลหลัก รหัสกลุ่ม Op Refer  '' as Title from dummy where T=''T''';
  PRT.DeviceType := PChar('Screen');

  s2 := 'select FN_EXPGRP_CD, FN_EXPGRP_DES '+
        'from FNM_EXPEND_GRP_OPREFER '+
        'order by FN_EXPGRP_CD ';
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := PCHAR(S2);
  PRT.caption := PChar(path+F_REPORT_PATH+'');
  if FileExists(path+F_REPORT_PATH+'FNM_EXPEND_GRP.rtm') then
    PRT.AFile := PChar(path+F_REPORT_PATH+'FNM_EXPEND_GRP.rtm')
  else
    PRT.AFile := PChar('');
  PRT.caption := pchar(PRT.AFile);
  PRT.PRT := pchar('FNM01_PRT');
  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);

end;


end.
