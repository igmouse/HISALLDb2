unit DailyIPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxPC, CommonKHS, FinIPDUnit, siComp,
  fraOPDReportUnit, ActnList, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu;//, FinIPDUnit;

type
  TDailyIPDFrm = class(TForm)
    pc_master: TcxPageControl;
    ts_finipd: TcxTabSheet;
    FinIPDFra1: TFinIPDFra;
    siLang1: TsiLang;
    cxTabSheet1: TcxTabSheet;
    fraOPDReport1: TfraOPDReport;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DailyIPDFrm: TDailyIPDFrm;

implementation

uses dmMasterUnit, DMFinIPDUnit, DisposeUnit;

{$R *.dfm}

procedure TDailyIPDFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  //dm_finipd.Free;
  DisposeFNIPDKeepFrm;
  DisposeFinIPDOrderRigthFrm;
  Action := caFree;
end;

procedure TDailyIPDFrm.FormShow(Sender: TObject);
begin
  FinIPDFra1.e_an.SetFocus;
end;

procedure TDailyIPDFrm.FormCreate(Sender: TObject);
begin
  FinIPDFra1.CommandExec(dm_master.socket_conn);
  fraOPDReport1.al_finopd.State := asNormal;
end;

end.
