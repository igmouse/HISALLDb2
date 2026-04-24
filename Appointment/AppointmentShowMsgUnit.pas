unit AppointmentShowMsgUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxPC, DBClient, cxLookAndFeels, siComp,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator,
  cxPCdxBarPopupMenu;

type
  TfrmAppointmentShowmsg = class(TForm)
    g_aptDBTableView1: TcxGridDBTableView;
    g_aptLevel1: TcxGridLevel;
    g_apt: TcxGrid;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label1: TLabel;
    l_hn_local: TLabel;
    g_aptDBTableView1Column1: TcxGridDBColumn;
    g_aptDBTableView1Column2: TcxGridDBColumn;
    g_aptDBTableView1Column3: TcxGridDBColumn;
    cds_apt: TClientDataSet;
    ds_apt: TDataSource;
    g_aptDBTableView1Column4: TcxGridDBColumn;
    siLang1: TsiLang;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAppointmentShowmsg: TfrmAppointmentShowmsg;

implementation

uses dmMasterUnit;

{$R *.dfm}

end.
