unit ChangeOPDCard;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxControls, Menus, cxLookAndFeelPainters, StdCtrls,
  cxButtons, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxContainer, cxTextEdit, cxGroupBox,
  cxRadioGroup, cxMaskEdit, cxDropDownEdit, cxMemo, xmldom, Provider,
  Xmlxform, DBClient, cxNavigator, cxDBNavigator, siComp, cxLookAndFeels,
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
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu;

type
  TChangeOPDCardFrm = class(TForm)
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    Label1: TLabel;
    Label3: TLabel;
    e_hn: TcxTextEdit;
    Label2: TLabel;
    mm_note: TcxMemo;
    g_main: TcxGrid;
    g_mainDBTableView1: TcxGridDBTableView;
    g_mainLevel1: TcxGridLevel;
    cds_change: TClientDataSet;
    e_dep_des: TcxTextEdit;
    Label4: TLabel;
    cxTextEdit2: TcxTextEdit;
    g_mainDBTable_opt_req_des: TcxGridDBColumn;
    g_mainDBTable_op_req_date: TcxGridDBColumn;
    cxDBNavigator1: TcxDBNavigator;
    siLang1: TsiLang;
  private
    { Private declarations }
    FCDS_UPDATE: TClientDataSet;
  public
    { Public declarations }
    procedure Initialize;
    procedure Finallylize;
  end;

var
  FOLD_APP: TApplication;  

function ChangeOPDCardExec(APP: TApplication; CDS: TClientDataSet; HN, LOCAL_HN: OleVariant; DATE_TIME: TDateTime): boolean; stdcall;

implementation

uses dmMasterUnit;

{$R *.dfm}

function ChangeOPDCardExec(APP: TApplication; CDS: TClientDataSet; HN, LOCAL_HN: OleVariant; DATE_TIME: TDateTime): boolean; stdcall;
var
  ChangeOPDCardFrm: TChangeOPDCardFrm;
begin
  FOLD_APP := Application;
  Application := APP;
  ChangeOPDCardFrm := TChangeOPDCardFrm.Create(Application);
  with ChangeOPDCardFrm do
    try
      //FCDS_UPDATE := TClientDataSet.Create(Application);
      //cds_change := cds;
      ChangeOPDCardFrm.ShowModal;
    finally
      //FCDS_UPDATE.Free;
      ChangeOPDCardFrm.Free;
      Application := FOLD_APP;
    end;
end;

{ TChangeOPDCardFrm }

procedure TChangeOPDCardFrm.Finallylize;
begin

end;

procedure TChangeOPDCardFrm.Initialize;
begin

end;

end.
