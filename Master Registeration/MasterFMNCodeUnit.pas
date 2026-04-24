unit MasterFMNCodeUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, MasterFraUnit, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxLookAndFeelPainters,
  DBClient, StdCtrls, cxButtons, ExtCtrls, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxDBLookupComboBox, commonkhs, MConnect, SConnect,
  Menus, siComp, CommonDll, cxLookAndFeels, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, Grids, DBGrids,
  dxSkinsDefaultPainters, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxNavigator;

type
  TMasterFMNCodeFra = class(TMasterTypeFra)
    g_masterDBTableView1DBFN_CD: TcxGridDBColumn;
    g_masterDBTableView1DBfn_grp_cd: TcxGridDBColumn;
    g_masterDBTableView1DBfn_desthi: TcxGridDBColumn;
    g_masterDBTableView1DBfn_deseng: TcxGridDBColumn;
    g_masterDBTableView1DBfn_cd_des: TcxGridDBColumn;
    g_masterDBTableView1DBFN_MAX_DISC: TcxGridDBColumn;
    g_masterDBTableView1DBFN_PAY_CD: TcxGridDBColumn;
    g_masterDBTableView1DBDEPOSIT_STS: TcxGridDBColumn;
    g_masterDBTableView1DBFN_SGRP2_CD: TcxGridDBColumn;
    g_masterDBTableView1DBFN_EXPGRP1_CD: TcxGridDBColumn;
    g_masterDBTableView1DBFN_EXPGRP2_CD: TcxGridDBColumn;
    g_masterDBTableView1DBFN_EXPGRP3_CD: TcxGridDBColumn;
    g_masterDBTableView1DBFN_EXPGRP2_IPD_CD: TcxGridDBColumn;
    g_masterDBTableView1DBACC_CODE: TcxGridDBColumn;
    ds_expgrp1: TDataSource;
    cds_expgrp1: TClientDataSet;
    cds_expgrp2: TClientDataSet;
    ds_expgrp2: TDataSource;
    cds_expgrp3: TClientDataSet;
    ds_expgrp3: TDataSource;
    g_masterDBTableView1DBfn_in_debit: TcxGridDBColumn;
    g_masterDBTableView1DBfn_out_debit: TcxGridDBColumn;
    g_masterDBTableView1DBfn_in_credit: TcxGridDBColumn;
    g_masterDBTableView1DBfn_out_credit: TcxGridDBColumn;
    cxButton1: TcxButton;
    g_masterDBTableView1DBSummary_cd: TcxGridDBColumn;
    ds_summary: TDataSource;
    cds_summary: TClientDataSet;
    ds_expgrp4: TDataSource;
    cds_expgrp4: TClientDataSet;
    cds_expgrp5: TClientDataSet;
    ds_expgrp5: TDataSource;
    g_masterDBTableView1expgrp4: TcxGridDBColumn;
    g_masterDBTableView1expgrp5: TcxGridDBColumn;
    cds_expoprefer: TClientDataSet;
    ds_expoprefer: TDataSource;
    g_masterDBTableView1Refer: TcxGridDBColumn;
    g_masterDBTableView1SSData: TcxGridDBColumn;
    ds_expssdata: TDataSource;
    cds_expssdata: TClientDataSet;
    g_masterDBTableView1ChangeItem: TcxGridDBColumn;
    cds_changeitem: TClientDataSet;
    ds_changeitem: TDataSource;
    g_masterDBTableView1fn_extgrpdoc_cd: TcxGridDBColumn;
    cds_expsscipn: TClientDataSet;
    ds_expsscipn: TDataSource;
    g_masterDBTableView1fn_expend_cipn: TcxGridDBColumn;
    g_masterDBTableView1pb_simb_cd: TcxGridDBColumn;
    g_masterDBTableView1Column1: TcxGridDBColumn;
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    OpenSTS: boolean;
    procedure CommandExec(socket_conn: TSocketConnection);
  end;

//var
  //MasterFMNCodeFra: TMasterFMNCodeFra;

//function GetFMNCodeRun(self: TComponent; socket_conn: TSocketConnection): TMasterFMNCodeFra;


implementation

uses dmPrintUnit, dmMasterUnit, MainUnit;

{$R *.dfm}

procedure TMasterFMNCodeFra.CommandExec(socket_conn: TSocketConnection);
begin
  OpenSTS := false;
  cds_expgrp1.RemoteServer := socket_conn;
  cds_expgrp1.ProviderName := 'dsp_cmd';
  cds_expgrp1.CommandText := 'select FN_EXPGRP1_CD, FN_EXPGRP1_DES from FNM_EXPEND_GRP1 order by FN_EXPGRP1_CD';
  cds_expgrp1.Open;

  cds_expgrp2.RemoteServer := socket_conn;
  cds_expgrp2.ProviderName := 'dsp_cmd';
  cds_expgrp2.CommandText := 'select FN_EXPGRP2_CD, FN_EXPGRP2_DES from FNM_EXPEND_GRP2 order by FN_EXPGRP2_CD';
  cds_expgrp2.Open;

  cds_expgrp3.RemoteServer := socket_conn;
  cds_expgrp3.ProviderName := 'dsp_cmd';
  cds_expgrp3.CommandText := 'select FN_EXPGRP3_CD, FN_EXPGRP3_DES from FNM_EXPEND_GRP3 order by FN_EXPGRP3_CD';
  cds_expgrp3.Open;

  cds_expgrp5.RemoteServer := socket_conn;
  cds_expgrp5.ProviderName := 'dsp_cmd';
  cds_expgrp5.CommandText := 'select FN_EXPGRP_CD, FN_EXPGRP_DES from FNM_EXPEND_GRP5 order by ID';
  cds_expgrp5.Open;

  cds_expoprefer.RemoteServer := socket_conn;
  cds_expoprefer.ProviderName := 'dsp_cmd';
  cds_expoprefer.CommandText := 'select FN_EXPGRP_CD, FN_EXPGRP_DES from FNM_EXPEND_GRP_OPREFER order by ID';
  cds_expoprefer.Open;

  cds_expssdata.RemoteServer := socket_conn;
  cds_expssdata.ProviderName := 'dsp_cmd';
  cds_expssdata.CommandText := 'select FN_EXPGRP_CD, FN_EXPGRP_DES from FNM_EXPEND_GRP_SSDATA order by ID';
  cds_expssdata.Open;

  cds_summary.RemoteServer := socket_conn;
  cds_summary.ProviderName := 'dsp_cmd';
  cds_summary.CommandText := 'select FN_SUMMARY_CD, FN_SUMMARY_DES from FNM_SUMMARY order by ID';
  cds_summary.Open;

  cds_changeitem.RemoteServer := socket_conn;
  cds_changeitem.ProviderName := 'dsp_cmd';
  cds_changeitem.CommandText := 'select FN_CHANGEITEM_CD, FN_CHANGEITEM_DES from FNM_CHANGEITEM order by pb_rec_no';
  cds_changeitem.Open;

  cds_expsscipn.RemoteServer := socket_conn;
  cds_expsscipn.ProviderName := 'dsp_cmd';
  cds_expsscipn.CommandText := 'select FN_EXPGRP_CD, FN_EXPGRP_DES from FNM_EXPEND_GRP_CIPN order by ID';
  cds_expsscipn.Open;

  ATable := 'fnm_code';
  AKey := 'pb_rec_no';
  cds.RemoteServer := socket_conn;
  cds.ProviderName := 'dsp_cmd';
  cds.CommandText := 'select * from '+ATable+' order by pb_rec_no';
  cds.Data := cds.DataRequest(cds.CommandText);
  OpenSTS := true;
end;


procedure TMasterFMNCodeFra.cxButton1Click(Sender: TObject);
var
  s1, s2, temp, temp1, temp2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  S1 :='select '' ข้อมูลหลัก รหัสการเงิน  '' as Title from dummy where T=''T''';
  PRT.DeviceType := PChar('Screen');


  s2 := 'select a.FN_CD, FN_CD_DES, a.FN_DESTHI, a.fn_deseng, b.fn_expgrp1_des, c.fn_expgrp2_des, e.fn_expgrp3_des, c.fn_expgrp2_des as fn_expgrp2_ipd_des, a.fn_summary_cd, a.FN_EXPSSDATAXML_CD '+
        'from fnm_code a '+
        'left join FNM_EXPEND_GRP1 b on (b.FN_EXPGRP1_CD=a.fn_expgrp1_cd) '+
        'left join FNM_EXPEND_GRP2 c on (c.FN_EXPGRP2_CD=a.fn_expgrp2_cd) '+
        'left join FNM_EXPEND_GRP3 e on (e.FN_EXPGRP3_CD=a.fn_expgrp3_cd) '+
        'left join FNM_EXPEND_GRP2 d on (d.FN_EXPGRP2_CD=a.fn_expgrp2_ipd_cd) '+
        'left join FNM_SUMMARY f on (f.FN_SUMMARY_CD=a.fn_summary_cd) '+
        'order by a.FN_CD ';
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := PCHAR(S2);
  PRT.caption := PChar(path+F_REPORT_PATH+'');
  if FileExists(path+F_REPORT_PATH+'fnm_code.rtm') then
    PRT.AFile := PChar(path+F_REPORT_PATH+'fnm_code.rtm')
  else
    PRT.AFile := PChar('');
  PRT.caption := pchar(PRT.AFile);
  PRT.PRT := pchar('FNM01_PRT');
  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    //end;
  //finally
  //  frmTopten.Free;
  //end;
end;

end.
