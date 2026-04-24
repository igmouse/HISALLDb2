unit ItemListCheckUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, DB, cxDBData,
  cxDBLookupComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, FinanceModelUnit,
  DBClient, Commonkhs, cxCurrencyEdit;

type
  TFrmFinanceItemListCheck = class(TForm)
    g_main: TcxGrid;
    g_mainDBTableView1: TcxGridDBTableView;
    tv_op_vt_no: TcxGridDBColumn;
    tv_recno: TcxGridDBColumn;
    tv_op_asgn_no: TcxGridDBColumn;
    tv_fn_cd: TcxGridDBColumn;
    tv_fn_desthi: TcxGridDBColumn;
    tv_fn_trn_date: TcxGridDBColumn;
    tv_fn_amt_pay: TcxGridDBColumn;
    tv_pb_dep_des: TcxGridDBColumn;
    tv_dr_des: TcxGridDBColumn;
    tv_username: TcxGridDBColumn;
    g_mainDBTableView1Column1: TcxGridDBColumn;
    g_mainDBTableView1Column2: TcxGridDBColumn;
    g_mainLevel1: TcxGridLevel;
    cds_finkeep: TClientDataSet;
    ds_finkeep: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent; FinanceModel: TFinanceModel);
    //constructor Create(AOwner: TComponent); ;
  end;

var
  FrmFinanceItemListCheck: TFrmFinanceItemListCheck;

function ShowFinanceItemListCheck(FinanceModel: TFinanceModel): Boolean;


implementation
{$R *.dfm}

uses dmMasterUnit;

function ShowFinanceItemListCheck(FinanceModel: TFinanceModel): Boolean;
begin
  FrmFinanceItemListCheck := TFrmFinanceItemListCheck.Create(nil, FinanceModel);
  try
    FrmFinanceItemListCheck.ShowModal;
  finally
    FrmFinanceItemListCheck.Free;
  end;
end;

{ TFrmFinanceItemListCheck }

//constructor TFrmFinanceItemListCheck.Create(AOwner: TComponent; FinanceModel: TFinanceModel);
constructor TFrmFinanceItemListCheck.Create(AOwner: TComponent;
  FinanceModel: TFinanceModel);
  //constructor TFrmFinanceItemListCheck.Create(AOwner: TComponent;
//  FinanceModel: TFinanceModel);
begin
  inherited Create(AOwner);
  cds_finkeep.CommandText := 'select * from fn_items_list_check where pb_cmp_cd='+
    QtdStr(FinanceModel.CompanyCode, ' and op_hn=')+
    QtdStr(FinanceModel.HospitalNumber, ' and op_vt_date=')+
    QtdBDMY_WO_TIME(FinanceModel.VisitDate, ' and op_vt_no=')+
    QtdStr(FinanceModel.VisitNumber, ' and op_asgn_date=')+
    QtdBDMY_WO_TIME(FinanceModel.AssignDate, ' and op_asgn_no=')+
    QtdStr(FinanceModel.AssignNumber, ' order by pb_req_cd, pb_req_no');
  cds_finkeep.Open;
end;

end.
