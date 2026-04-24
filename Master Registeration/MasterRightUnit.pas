unit MasterRightUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, MasterFraUnit, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxLookAndFeelPainters,
  DBClient, StdCtrls, cxButtons, ExtCtrls, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, MConnect, SConnect, cxDBLookupComboBox,
  cxDropDownEdit, cxCheckComboBox, Menus, siComp, cxLookAndFeels, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinsDefaultPainters, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxNavigator, cxCheckBox, cxTextEdit;

type
  TMasterRightFra = class(TMasterTypeFra)
    g_masterDBTableView1DBColumn1: TcxGridDBColumn;
    g_masterDBTableView1DBColumn2: TcxGridDBColumn;
    g_masterDBTableView1DBColumn3: TcxGridDBColumn;
    g_masterDBTableView1DBColumn4: TcxGridDBColumn;
    g_masterDBTableView1DBColumn5: TcxGridDBColumn;
    g_masterDBTableView1DBColumn6: TcxGridDBColumn;
    g_masterDBTableView1DBColumn7: TcxGridDBColumn;
    g_masterDBTableView1DBColumn8: TcxGridDBColumn;
    g_masterDBTableView1DBColumn9: TcxGridDBColumn;
    g_masterDBTableView1DBColumn10: TcxGridDBColumn;
    g_masterDBTableView1DBColumn11: TcxGridDBColumn;
    g_masterDBTableView1DBColumn12: TcxGridDBColumn;
    cds_record_sts: TClientDataSet;
    ds_record_sys: TDataSource;
    g_masterDBTableView1CompanyCode: TcxGridDBColumn;
    g_masterDBTableView1Column2: TcxGridDBColumn;
    cds_CompanyCode: TClientDataSet;
    ds_CompanyCode: TDataSource;
    g_masterDBTableView1Column1: TcxGridDBColumn;
    g_masterDBTableView1Column3: TcxGridDBColumn;
  private
    { Private declarations }
  public
    { Public declarations }
    OpenSTS: boolean;
    procedure CommandExec(socket_conn: TSocketConnection);
  end;

implementation

{$R *.dfm}

procedure TMasterRightFra.CommandExec(socket_conn: TSocketConnection);
begin
  cds_CompanyCode.RemoteServer := socket_conn;
  cds_CompanyCode.ProviderName := 'dsp_cmd';
  cds_CompanyCode.CommandText :=
    'select pb_cmp_cd, pb_cmp_des, pb_nsho_id from pbm_cmp where pb_cmp_cd<>''GLOBAL'' order by pb_cmp_id';
  cds_CompanyCode.Open;

  ATable := 'fnm_pay';
  AKey := 'pb_rec_no';
  cds.RemoteServer := socket_conn;
  cds.ProviderName := 'dsp_cmd';
  cds_record_sts.RemoteServer := socket_conn;
  cds_record_sts.ProviderName := 'dsp_cmd';
  cds_record_sts.CommandText := 'select * from PBM_RECORD_STATUS where pb_pay_grp=''1''';
  cds_record_sts.Open;
  cds.CommandText := 'select * from '+ATable+' order by fn_pay_cd';
  cds.Open;
  OpenSTS := true;
end;

end.
