unit MasterRegUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxControls, cxLookAndFeelPainters, StdCtrls, cxButtons,
  ExtCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, MasterDepartUnit, cxLookAndFeels, siComp,
  MasterFraUnit, MasterPFXFraUnit, MasterCreedUnit, MasterRectUnit,
  MasterNationUnit, MasterOccuUnit, MasterARFraUnit, MasterRightUnit,
  MasterStreetUnit, MasterRegTypeUnit, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu;

type
  TMasterRegFrm = class(TForm)
    pc_master: TcxPageControl;
    siLang1: TsiLang;
    ts_pfx: TcxTabSheet;
    ts_creed: TcxTabSheet;
    ts_nation: TcxTabSheet;
    ts_race: TcxTabSheet;
    ts_occu: TcxTabSheet;
    MasterPFXFra1: TMasterPFXFra;
    MasterCreedFra1: TMasterCreedFra;
    MasterNationFra1: TMasterNationFra;
    MasterRectFra1: TMasterRectFra;
    MasterOccuFra1: TMasterOccuFra;
    ts_right: TcxTabSheet;
    ts_ar: TcxTabSheet;
    MasterRightFra1: TMasterRightFra;
    MasterARFra1: TMasterARFra;
    ts_depart: TcxTabSheet;
    MasterDepartFra1: TMasterDepartFra;
    ts_street: TcxTabSheet;
    MasterStreetFra1: TMasterStreetFra;
    ts_prov: TcxTabSheet;
    MasterTypeFrame1: TMasterTypeFrame;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pc_masterChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MasterRegFrm: TMasterRegFrm;

implementation

uses dmMasterUnit;{, MasterFrameUnit,
MasterRegTypeUnit, MasterARUnit, MasterDepartFrameUnit,
MasterStreetUnit, MasterNationUnit,
MasterOccuUnit, MasterARFraUnit, MasterRightUnit,
MasterRectUnit, MasterCreedUnit, MasterFMNCodeUnit;}

{$R *.dfm}

procedure TMasterRegFrm.FormCreate(Sender: TObject);
{var
  S: string;
  MFrame: TMasterFrame;
  Prov: TMasterTypeFrame;
  Cop : TMasterARFrame;
  Depart: TMasterDepartFrame;
  TS: TcxTabSheet;}
begin
  {TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' คำนำหน้า ';
    2: TS.Caption := ' Prefix ';
  end;
  GetPFXFraRun(TS, dm_master.socket_conn);}
  pc_master.ActivePageIndex := 0;
  if not MasterPFXFra1.OpenSTS then
    MasterPFXFra1.CommandExec(dm_master.socket_conn);

  {TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' ศาสนา ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' ศาสนา ';
    2: TS.Caption := ' Religion ';
  end;
  GetCreedFraRun(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' สัญชาติ ';
    2: TS.Caption := ' Nation ';
  end;
  //TS.Caption := ' สัญชาติ ';
  GetNationFraRun(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' เชื้อชาติ ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' เชื้อชาติ ';
    2: TS.Caption := ' Race ';
  end;
  GetRaceFraRun(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' อาชีพ ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' อาชีพ ';
    2: TS.Caption := ' Occupation ';
  end;
  GetOccuFraRun(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' บริษัท ';
    2: TS.Caption := ' Company ';
  end;
  //TS.Caption := ' บริษัท ';
  GetARFraRun(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' สิทธิ์ ';
    2: TS.Caption := ' Eligibility ';
  end;
  //TS.Caption := ' เงือนไขการชำระเงิน(สิทธิ์) ';
  GetRightFraRun(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' แผนก ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' แผนก ';
    2: TS.Caption := ' Department ';
  end;
  GetDepartFraRun(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' ถนน ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' ถนน ';
    2: TS.Caption := ' Street ';
  end;
  GetStreetFraRun(TS, dm_master.socket_conn);

  TS := TcxTabSheet.Create(pc_master);
  TS.PageControl := pc_master;
  //TS.Caption := ' ประเทศ-จังหวัด-อำเภอ-ตำบล ';
  case dm_master.siLangDispatcher1.ActiveLanguage of
    1: TS.Caption := ' ประเทศ-จังหวัด-อำเภอ-ตำบล ';
    2: TS.Caption := ' Country-Province-Subdistrict-District ';
  end;
  Prov := GetLocationFrame(TS);
  Prov.Parent := TS;
  Prov.Align := alClient;
  }
end;

procedure TMasterRegFrm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TMasterRegFrm.pc_masterChange(Sender: TObject);
begin
  case pc_master.ActivePageIndex of
    0: begin
         if not MasterPFXFra1.OpenSTS then
           MasterPFXFra1.CommandExec(dm_master.socket_conn);
       end;
    1: begin
         if not MasterCreedFra1.OpenSTS then
           MasterCreedFra1.CommandExec(dm_master.socket_conn);
       end;
    2: begin
         if not MasterNationFra1.OpenSTS then
           MasterNationFra1.CommandExec(dm_master.socket_conn);
       end;
    3: begin
         if not MasterRectFra1.OpenSTS then
           MasterRectFra1.CommandExec(dm_master.socket_conn);
       end;
    4: begin
         if not MasterOccuFra1.OpenSTS then
           MasterOccuFra1.CommandExec(dm_master.socket_conn);
       end;
    5: begin
         if not MasterRightFra1.OpenSTS then
           MasterRightFra1.CommandExec(dm_master.socket_conn);
       end;
    6: begin
         if not MasterARFra1.OpenSTS then
           MasterARFra1.CommandExec(dm_master.socket_conn);
       end;

    7: begin
         if not MasterDepartFra1.OpenSTS then
           MasterDepartFra1.CommandExec(dm_master.socket_conn);
       end;
    8: begin
         if not MasterStreetFra1.OpenSTS then
           MasterStreetFra1.CommandExec(dm_master.socket_conn);
       end;
    9: begin
         if not MasterTypeFrame1.OpenSTS then
           MasterTypeFrame1.CommandExec(dm_master.socket_conn);
       end;   
  end;

end;

end.
