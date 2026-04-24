unit frmPPItemizedUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  dxNavBarCollns, dxNavBarBase, dxNavBar, Menus,
  ActnList, StdCtrls, cxButtons, cxContainer, cxLabel, ExtCtrls, cxPC,
  dxSkinsForm, cxButtonEdit, PrefixUpdateUnit, DBClient,
  dmMasterUnit, CommonKHS, ComCtrls, cxTreeView, Generics.Collections,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinsdxNavBarPainter, cxNavigator, cxPCdxBarPopupMenu;
  //dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver;

type
  TfrmPPItemized = class(TForm)
    alCommand: TActionList;
    atBreastCancerFilter: TAction;
    atCompensationDespression: TAction;
    atDental: TAction;
    atPracticeBirth: TAction;
    atRiskFilter: TAction;
    nb: TdxNavBar;
    nbgPPItemizedAdd: TdxNavBarGroup;
    nbiRiskFilter: TdxNavBarItem;
    nbiPracticeBirth: TdxNavBarItem;
    nbiDental: TdxNavBarItem;
    nbiCompensationDespression: TdxNavBarItem;
    nbiBreastCancerFilter: TdxNavBarItem;
    Panel1: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    l_risk: TcxLabel;
    bAdd: TcxButton;
    cds: TClientDataSet;
    ds: TDataSource;
    bCancel: TcxButton;
    nbiEvaluation: TdxNavBarItem;
    atEvaluation: TAction;
    procedure atRiskFilterExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bAddClick(Sender: TObject);
    procedure cxGrid1DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure bCancelClick(Sender: TObject);
    procedure atPracticeBirthExecute(Sender: TObject);
    procedure atDentalExecute(Sender: TObject);
    procedure atBreastCancerFilterExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FHN: string;
    FCompanyCode: string;
    FPrefix: TPrefixUpdate;
    FPatientName: string;
    FIndexName: integer;
    procedure SetCompanyCode(const Value: string);
    procedure SetHN(const Value: string);
    procedure SetPrefix(const Value: TPrefixUpdate);
    procedure SetPatientName(const Value: string);
    procedure Get(table: string);
    procedure SetIndexName(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property HN: string read FHN write SetHN;
    property IndexName: integer read FIndexName write SetIndexName;
    property PatientName: string read FPatientName write SetPatientName;
    property Prefix: TPrefixUpdate read FPrefix write SetPrefix;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
  end;

var
  frmPPItemized: TfrmPPItemized;

function PPItemized(PB_CMP_CD, OP_HN : string): boolean;

implementation

uses frmRiskFilterUnit, frmPracticeBirthUnit, frmDentalUnit,
frmBreastCancerFilterUnit, frmCompensationDespressionUnit, frmEvaluationUnit;

{$R *.dfm}

function PPItemized(PB_CMP_CD, OP_HN: string): boolean;
begin
  frmPPItemized := TfrmPPItemized.Create(nil);
  frmPPItemized.Top := screen.WorkAreaTop;
  frmPPItemized.Left := screen.WorkAreaLeft;
  frmPPItemized.Height := screen.WorkAreaHeight;
  frmPPItemized.HN := OP_HN;
  frmPPItemized.CompanyCode := PB_CMP_CD;
  try
    frmPPItemized.ShowModal;
  finally
    frmPPItemized.Free;
  end;
end;

procedure TfrmPPItemized.Get(table: string);
begin
  cds.Close;
  cds.CommandText := 'select * from '+table+' where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and op_hn=')+QtdStr(HN, '');
  cds.Open;
end;

procedure TfrmPPItemized.atBreastCancerFilterExecute(Sender: TObject);
begin
  TfrmBreastCancerFilter.Insert(Prefix);
end;

procedure TfrmPPItemized.atDentalExecute(Sender: TObject);
begin
  TfrmDental.Insert(Prefix);
end;

procedure TfrmPPItemized.atPracticeBirthExecute(Sender: TObject);
begin
  TfrmPracticeBirth.Insert(Prefix);
  //cds.Close;
  //cds.Open;
end;

procedure TfrmPPItemized.atRiskFilterExecute(Sender: TObject);
begin
  l_risk.Caption := TAction(Sender).Caption;
  IndexName := TAction(Sender).Tag;
  case TAction(Sender).Tag of
    1:  begin
          Get('search_riskfilter');
        end;
    2:  begin
          Get('search_PracticeBirth');
        end;
    3:  begin
          Get('search_dental');
        end;
    4:  begin
          Get('search_compensation');
        end;
    5:  begin
          Get('search_BreastCancer');
        end;
    6:  begin
          Get('search_Evaluation');
        end;
  end;
end;

procedure TfrmPPItemized.bAddClick(Sender: TObject);
begin
  case IndexName of
    1: begin
      TfrmRiskFilter.Insert(Prefix);
      cds.Close;
      cds.Open;
      //cds.Refresh;
    end;
    2: begin
      TfrmPracticeBirth.Insert(Prefix);
      cds.Close;
      cds.Open;
      //cds.Refresh;
    end;
    3: begin
      TfrmDental.Insert(Prefix);
      cds.Close;
      cds.Open;
      //cds.Refresh;
    end;
    4: begin
      TfrmCompensationDespression.Insert(Prefix);
      cds.Close;
      cds.Open;
      //cds.Refresh;
    end;
    5: begin
      TfrmBreastCancerFilter.Insert(Prefix);
      cds.Close;
      cds.Open;
      //cds.Refresh;
    end;
    6: begin
      TfrmEvaluation.Insert(Prefix);
      cds.Close;
      cds.Open;
      //cds.Refresh;
    end;

  end;
end;

procedure TfrmPPItemized.bCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmPPItemized.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  Prefix.OutVisitDate := cds.FieldByName('OUT_VT_DATE').AsDateTime;
  case IndexName of
    1: TfrmRiskFilter.Edit(Prefix);
    2: TfrmPracticeBirth.Edit(Prefix);
    3: TfrmDental.Edit(Prefix);
    4: TfrmCompensationDespression.Insert1(Prefix);
    5: TfrmBreastCancerFilter.Edit(Prefix);
    6: TfrmEvaluation.Edit(Prefix);
  end;
end;

procedure TfrmPPItemized.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  cds.Close;
  Prefix.Free;
end;

procedure TfrmPPItemized.FormCreate(Sender: TObject);
begin
  Prefix := TPrefixUpdate.Create;

  {l_risk.Caption := nbiRiskFilter.Caption;
  IndexName := 1;
  Get('search_riskfilter');}
  //atRiskFilterExecute(nbiRiskFilter);
end;

procedure TfrmPPItemized.FormShow(Sender: TObject);
begin
  l_risk.Caption := nbiRiskFilter.Caption;
  IndexName := 1;
  Get('search_riskfilter');
end;

procedure TfrmPPItemized.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
  Prefix.CompanyCode := Value;
end;

procedure TfrmPPItemized.SetHN(const Value: string);
begin
  FHN := Value;
  Prefix.HN := Value;
end;

procedure TfrmPPItemized.SetIndexName(const Value: integer);
begin
  FIndexName := Value;
end;

procedure TfrmPPItemized.SetPatientName(const Value: string);
begin
  FPatientName := Value;
end;

procedure TfrmPPItemized.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

end.
