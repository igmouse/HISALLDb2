unit MasterARFraUnit;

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
  TMasterARFra = class(TMasterTypeFra)
    fg_masterDBTableView1DBColumn1: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn2: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn3: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn4: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn5: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn6: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn7: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn8: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn9: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn10: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn11: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn12: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn13: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn14: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn15: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn16: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn17: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn18: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn19: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn20: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn21: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn22: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn23: TcxGridDBColumn;
    g_masterDBTableView1Column1: TcxGridDBColumn;
  private
    { Private declarations }

  public
    { Public declarations }
    OpenSTS: boolean;
    procedure CommandExec(socket_conn: TSocketConnection);
  end;

implementation

{$R *.dfm}

procedure TMasterARFra.CommandExec(socket_conn: TSocketConnection);
begin
  ATable := 'BCAR';
  AKey := 'CODE';
  cds.RemoteServer := socket_conn;
  cds.ProviderName := 'dsp_cmd';
  cds.CommandText := 'select * from '+ATable+' order by CODE';
  cds.Open;
  OpenSTS := true;
end;

end.
