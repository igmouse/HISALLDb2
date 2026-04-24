unit MasterExpendGrp2Unit;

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
  TMasterExpendgrp2Fra = class(TMasterTypeFra)
    g_masterDBTableView1DBFN_EXPGRP2_CD: TcxGridDBColumn;
    g_masterDBTableView1DBFN_EXPGRP2_DES: TcxGridDBColumn;
    cxButton1: TcxButton;
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    OpenSTS: boolean;
    procedure CommandExec(socket_conn: TSocketConnection);
  end;

//var
  //MasterExpendgrp2Fra: TMasterExpendgrp2Fra;

//function GetMasterExpendgrp2Run(self: TComponent; socket_conn: TSocketConnection): TMasterExpendgrp2Fra;

implementation

uses dmPrintUnit, dmMasterUnit, MainUnit;

{$R *.dfm}

procedure TMasterExpendgrp2Fra.CommandExec(socket_conn: TSocketConnection);
begin
  ATable := 'FNM_EXPEND_GRP2';
  AKey := 'pb_rec_no';
  cds.RemoteServer := socket_conn;
  cds.ProviderName := 'dsp_cmd';
  cds.CommandText := 'select * from '+ATable+' order by pb_rec_no';
  cds.Data := cds.DataRequest(cds.CommandText);
  OpenSTS := true;
end;

procedure TMasterExpendgrp2Fra.cxButton1Click(Sender: TObject);
var
  s1, s2, temp, temp1, temp2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  S1 :='select '' ข้อมูลหลัก รหัสกลุ่ม 2  '' as Title from dummy where T=''T''';
  PRT.DeviceType := PChar('Screen');


  s2 := 'select FN_EXPGRP2_CD as FN_EXPGRP_CD, FN_EXPGRP2_DES as FN_EXPGRP_DES '+
        'from FNM_EXPEND_GRP2 '+
        'order by FN_EXPGRP2_CD ';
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
 