unit MasterChangeItemUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, MasterFraUnit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, Menus, siComp,
  DBClient, StdCtrls, cxButtons, ExtCtrls, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, commonkhs, MConnect, SConnect, CommonDll, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator;

type
  TMasterChangeItemFra = class(TMasterTypeFra)
    g_masterDBTableView1ChangeItemCode: TcxGridDBColumn;
    g_masterDBTableView1ChangeItemDes: TcxGridDBColumn;
    cxButton1: TcxButton;
  private
    { Private declarations }
  public
    { Public declarations }
    OpenSTS: boolean;
    procedure CommandExec(socket_conn: TSocketConnection);
  end;

var
  MasterChangeItemFra: TMasterChangeItemFra;

implementation

{$R *.dfm}

uses dmPrintUnit, dmMasterUnit, MainUnit;

{ TMasterTypeFra9 }

procedure TMasterChangeItemFra.CommandExec(socket_conn: TSocketConnection);
begin
  ATable := 'FNM_CHANGEITEM';
  AKey := 'pb_rec_no';
  cds.RemoteServer := socket_conn;
  cds.ProviderName := 'dsp_cmd';
  cds.CommandText := 'select FN_CHANGEITEM_CD,PB_REC_NO, FN_CHANGEITEM_DES, PB_USER_CREATE,PB_USER_LAST,PB_USER_NOW, '+
    ' PB_NOW from '+ATable+' order by pb_rec_no';
  cds.Data := cds.DataRequest(cds.CommandText);
  OpenSTS := true;
end;

end.
