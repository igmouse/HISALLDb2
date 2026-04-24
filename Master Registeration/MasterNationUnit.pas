unit MasterNationUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, MasterFraUnit, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxLookAndFeelPainters,
  DBClient, StdCtrls, cxButtons, ExtCtrls, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, MConnect, SConnect, Menus, siComp, cxLookAndFeels,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator;

type
  TMasterNationFra = class(TMasterTypeFra)
    g_masterDBTableView1DBColumn1: TcxGridDBColumn;
    g_masterDBTableView1DBColumn2: TcxGridDBColumn;
  private
    { Private declarations }
  public
    { Public declarations }
    OpenSTS: boolean;
    procedure CommandExec(socket_conn: TSocketConnection);
  end;

implementation

{$R *.dfm}

procedure TMasterNationFra.CommandExec(socket_conn: TSocketConnection);
begin
  ATable := 'pbm_natl';
  AKey := 'pb_rec_no';
  cds.RemoteServer := socket_conn;
  cds.ProviderName := 'dsp_cmd';
  cds.CommandText := 'select * from '+ATable+' order by pb_rec_no';
  cds.Open;
  OpenSTS := true;
end;


end.
