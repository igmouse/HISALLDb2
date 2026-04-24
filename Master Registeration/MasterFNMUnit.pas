unit MasterFNMUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxControls, cxLookAndFeelPainters, StdCtrls, cxButtons,
  ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, MasterDepartUnit, cxLookAndFeels, siComp,
  MasterFraUnit, MasterFMNCodeUnit, MasterDISCTypeUnit,
  MasterExpendGrp1Unit, MasterExpendGrp2Unit, MasterExpendGrp3Unit,
  MasterTranferUnit, MasterDocTypeUnit, MasterARConditionUnit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, MasterSummaryHospitalUnit, fraMasterDefPayUnit,
  MasterExpendOpReferUnit, MasterExpendSSDataUnit, MasterPayTypeUnit,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  MasterChangeItemUnit, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxPCdxBarPopupMenu, MasterARBCTranfromUnit,
  MasterExpendCIPNUnit;

type
  TMasterFNMFrm = class(TForm)
    pc_master: TcxPageControl;
    siLang1: TsiLang;
    tb_fnt_code: TcxTabSheet;
    ts_disc: TcxTabSheet;
    ts_expendgrp1: TcxTabSheet;
    ts_expendgrp2: TcxTabSheet;
    MasterFMNCodeFra1: TMasterFMNCodeFra;
    MasterDISCTypeFra1: TMasterDISCTypeFra;
    MasterExpendgrp1Fra1: TMasterExpendgrp1Fra;
    MasterExpendgrp2Fra1: TMasterExpendgrp2Fra;
    ts_expendgrp3: TcxTabSheet;
    MasterExpendGrp3Fra1: TMasterExpendGrp3Fra;
    tb_tranfer: TcxTabSheet;
    MasterTranferFra1: TMasterTranferFra;
    ts_doc_type: TcxTabSheet;
    MasterDocTypeFra1: TMasterDocTypeFra;
    tb_ar_disc: TcxTabSheet;
    MasterARConditionFra1: TMasterARConditionFra;
    ts_summary_hospital: TcxTabSheet;
    MasterSummaryHospital1: TMasterSummaryHospital;
    ts_def_pay: TcxTabSheet;
    MasterDefPay1: TMasterDefPay;
    ts_expendoprefer: TcxTabSheet;
    MasterExpendOpRefer1: TMasterExpendOpRefer;
    ts_expendssdata: TcxTabSheet;
    MasterExpendSSData1: TMasterExpendSSData;
    tsPayType: TcxTabSheet;
    FraMasterPayType1: TFraMasterPayType;
    tsChangeItem: TcxTabSheet;
    MasterChangeItemFra1: TMasterChangeItemFra;
    tb_bcartransform: TcxTabSheet;
    MasterARBCTranfromFra1: TMasterARBCTranfromFra;
    tsCIPN: TcxTabSheet;
    MasterExpendCIPN1: TMasterExpendCIPN;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pc_masterChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MasterFNMFrm: TMasterFNMFrm;

implementation

uses dmMasterUnit, CommonKHS;

{$R *.dfm}

procedure TMasterFNMFrm.FormCreate(Sender: TObject);
begin
  pc_master.ActivePageIndex := 0;
  if not MasterFMNCodeFra1.OpenSTS then
  begin
    MasterFMNCodeFra1.CommandExec(dm_master.socket_conn);
  end;
  MasterARBCTranfromFra1.hbe_bc_cd.HISProperties.CommandDef := 'pb_cmp_cd='+QuotedStr(user.pb_cmp_cd);
  //MasterARBCTranfromFra1.hbe_bc_cd1.HISProperties.CommandDef := 'pb_cmp_cd='+QuotedStr(user.pb_cmp_cd);
  //GetMasterDocTypeRun
  //MasterFMNCodeFra1.OpenSTS := true;
  //MasterDISCTypeFra1.OpenSTS := false;
  //GetMasterExpendgrp1Run
  {TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' รหัสการเงิน ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' รหัสการเงิน ';
    2: TS.Caption := ' Finance Code ';
  end;
  GetFMNCodeRun(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' ส่วนลด ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' ส่วนลด ';
    2: TS.Caption := ' Discount ';
  end;
  GetMasterDISCTypeRun(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' กลุ่มค้าใช้จ่ายที่ 1 ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' กลุ่มค้าใช้จ่ายที่ 1 ';
    2: TS.Caption := ' Exp 1 ';
  end;
  GetMasterExpendgrp1Run(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' กลุ่มค้าใช้จ่ายที่ 2 ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' กลุ่มค้าใช้จ่ายที่ 2 ';
    2: TS.Caption := ' Exp 2 ';
  end;
  GetMasterExpendgrp2Run(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' กลุ่มค้าใช้จ่ายที่ 3 ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' กลุ่มค้าใช้จ่ายที่ 3 ';
    2: TS.Caption := ' Exp 3 ';
  end;
  GetMasterExpendgrp3Run(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' ค่าใช้จ่ายคนไข้ใน-คนใข้นอก ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' ค่าใช้จ่ายคนไข้ใน-คนใข้นอก ';
    2: TS.Caption := ' OPD/IPD Exp ';
  end;
  GetMasterTranferRun(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' ใบเสร็จ-ใบแจ้งหนี้ ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' ใบเสร็จ-ใบแจ้งหนี้ ';
    2: TS.Caption := ' Receipt/Invoice ';
  end;
  GetMasterDocTypeRun(TS, dm_master.socket_conn);
  }
  
end;

procedure TMasterFNMFrm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TMasterFNMFrm.pc_masterChange(Sender: TObject);
begin
  case pc_master.ActivePageIndex of
    0: begin
         if not MasterFMNCodeFra1.OpenSTS then
           MasterFMNCodeFra1.CommandExec(dm_master.socket_conn);
       end;
    1: begin
         if not MasterDISCTypeFra1.OpenSTS then
           MasterDISCTypeFra1.CommandExec(dm_master.socket_conn);
       end;
    2: begin
         if not MasterExpendgrp1Fra1.OpenSTS then
           MasterExpendgrp1Fra1.CommandExec(dm_master.socket_conn);
       end;
    3: begin
         if not MasterExpendgrp2Fra1.OpenSTS then
           MasterExpendgrp2Fra1.CommandExec(dm_master.socket_conn);
       end;
    4: begin
         if not MasterExpendgrp3Fra1.OpenSTS then
           MasterExpendgrp3Fra1.CommandExec(dm_master.socket_conn);
       end;
    5: begin
         if not MasterTranferFra1.OpenSTS then
           MasterTranferFra1.CommandExec(dm_master.socket_conn);
       end;
    6: begin
         if not MasterDocTypeFra1.OpenSTS then
           MasterDocTypeFra1.CommandExec(dm_master.socket_conn);
       end;
    8: begin
         if not MasterSummaryHospital1.OpenSTS then
           MasterSummaryHospital1.CommandExec(dm_master.socket_conn);
       end;
    9: begin
         if not MasterDefPay1.OpenSTS then
           MasterDefPay1.Default;
       end;
    10: begin
         if not MasterExpendOpRefer1.OpenSTS then
           MasterExpendOpRefer1.CommandExec(dm_master.socket_conn);
       end;
    11: begin
         if not MasterExpendSSData1.OpenSTS then
           MasterExpendSSData1.CommandExec(dm_master.socket_conn);
       end;
    12: begin
          FraMasterPayType1.CommandExec;
       end;
    13: begin
         if not MasterChangeItemFra1.OpenSTS then
           MasterChangeItemFra1.CommandExec(dm_master.socket_conn);
       end;
    14: begin
         if not MasterARBCTranfromFra1.OpenSTS then
           MasterARBCTranfromFra1.CommandExec;
       end;
    15: begin
         if not MasterExpendCIPN1.OpenSTS then
           MasterExpendCIPN1.CommandExec(dm_master.socket_conn);
       end;
  end;
end;

end.
