unit frmPPItemized2Unit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  fraRiskFilterUnit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxContainer, cxEdit, Menus, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, ActnList,
  DBClient, cxSplitter, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, ExtCtrls, cxTextEdit,
  StdCtrls, cxButtons, cxLabel, cxMaskEdit, cxDropDownEdit, cxCalendar, cxPC,
  CommonKHS, Dialogs, Grids, DBGrids;

type
  TfrmPPItemized2 = class(TForm)
    cdsSearch: TClientDataSet;
    dsSearch: TDataSource;
    alMain: TActionList;
    atSearch: TAction;
    atClear: TAction;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label54: TLabel;
    Label32: TLabel;
    Label11: TLabel;
    Label33: TLabel;
    deVisit: TcxDateEdit;
    cxLabel1: TcxLabel;
    bSearch: TcxButton;
    e_local_hn: TcxTextEdit;
    e_name: TcxTextEdit;
    e_surname: TcxTextEdit;
    e_hn: TcxTextEdit;
    bClear: TcxButton;
    Panel1: TPanel;
    pcMain: TcxPageControl;
    Panel2: TPanel;
    gMain: TcxGrid;
    gMainDBTableView1: TcxGridDBTableView;
    gMainDBTVCHN: TcxGridDBColumn;
    gMainDBTVCName: TcxGridDBColumn;
    gMainLevel1: TcxGridLevel;
    Panel3: TPanel;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    cxLabel2: TcxLabel;
    deOuterVisitDate: TcxDateEdit;
    cxButton1: TcxButton;
    atSave: TAction;
    cxSplitter1: TcxSplitter;
    cxPageControl3: TcxPageControl;
    cxTabSheet4: TcxTabSheet;
    lCaption: TcxLabel;
    fraRiskFilter1: TfraRiskFilter;
    procedure atSearchExecute(Sender: TObject);
    procedure bClearClick(Sender: TObject);
    procedure cdsSearchAfterScroll(DataSet: TDataSet);
    procedure cxButton1Click(Sender: TObject);
    procedure bSearchClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure frameRiskFilter1AdvGlassButton3Click(Sender: TObject);
  private
    { Private declarations }
    FHN: string;
    FAssignDate: TDate;
    FCompanyCode: string;
    FAssignNo: integer;
    FVisitDate: TDate;
    FVisitNo: integer;
    procedure SetAssignDate(const Value: TDate);
    procedure SetAssignNo(const Value: integer);
    procedure SetCompanyCode(const Value: string);
    procedure SetHN(const Value: string);
    procedure SetVisitDate(const Value: TDate);
    procedure SetVisitNo(const Value: integer);
  public
    { Public declarations }
    procedure DoSearchA;
    procedure DoClearA;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property HN: string read FHN write SetHN;
    property VisitNo: integer read FVisitNo write SetVisitNo;
    property VisitDate: TDate read FVisitDate write SetVisitDate;
    property AssignNo: integer read FAssignNo write SetAssignNo;
    property AssignDate: TDate read FAssignDate write SetAssignDate;
  end;

var
  frmPPItemized2: TfrmPPItemized2;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmPPItemized2.atSearchExecute(Sender: TObject);
begin
  DoSearchA;
end;

procedure TfrmPPItemized2.bClearClick(Sender: TObject);
begin
  DoClearA;
end;

procedure TfrmPPItemized2.cdsSearchAfterScroll(DataSet: TDataSet);
begin
  CompanyCode := user.pb_cmp_cd;
  HN := DataSet.FieldByName('op_hn').AsString;
  VisitNo := DataSet.FieldByName('op_vt_no').AsInteger;
  VisitDate := DataSet.FieldByName('op_vt_date').AsDateTime;
  AssignNo := DataSet.FieldByName('op_asgn_no').AsInteger;
  AssignDate := DataSet.FieldByName('op_asgn_date').AsDateTime;
  fraRiskFilter1.Prefix.HN := HN;
  fraRiskFilter1.Prefix.CompanyCode := CompanyCode;
  fraRiskFilter1.Prefix.VisitDate := VisitDate;
  fraRiskFilter1.Prefix.VisitNo := VisitNo;
  fraRiskFilter1.Prefix.AssignDate := AssignDate;
  fraRiskFilter1.Prefix.AssignNo := AssignNo;
  fraRiskFilter1.Prefix.OutVisitDate := StrToDate('30/12/1899');
  fraRiskFilter1.Get;

  {frameDental1.Prefix.HN := HN;
  frameDental1.Prefix.CompanyCode := CompanyCode;
  frameDental1.Prefix.VisitDate := VisitDate;
  frameDental1.Prefix.VisitNo := VisitNo;
  frameDental1.Prefix.AssignDate := AssignDate;
  frameDental1.Prefix.AssignNo := AssignNo;
  frameDental1.Prefix.OutVisitDate := StrToDate('30/12/1899');
  frameDental1.Get;}

  if fraRiskFilter1.Prefix.OutVisitDate=StrToDate('30/12/1899') then
  begin
    deOuterVisitDate.EditValue := '';
    lCaption.Style.TextColor := clRed
  end
  else
  begin
    deOuterVisitDate.Date := fraRiskFilter1.Prefix.OutVisitDate;
    lCaption.Style.TextColor := clBlue;
  end;
  lCaption.Caption := 'Visit Date : '+DataSet.FieldByName('op_asgn_date').AsString+' HN : '+DataSet.FieldByName('op_hn_local').AsString+' Patient Name : '+DataSet.FieldByName('ptname').AsString;
end;

procedure TfrmPPItemized2.cxButton1Click(Sender: TObject);
var
  str: string;
  //SB: TList<string>;
  i: integer;
begin
  if trim(deOuterVisitDate.Text)='' then
  begin
    ShowMessage('กรุณาใส่วันที่ตรวจ');
    deOuterVisitDate.SetFocus;
    exit;
  end;

  fraRiskFilter1.Prefix.OutVisitDate := deOuterVisitDate.Date;
  fraRiskFilter1.Save;
  {frameDental1.Prefix.OutVisitDate := deOuterVisitDate.Date;
  frameDental1.Save;}
end;

procedure TfrmPPItemized2.bSearchClick(Sender: TObject);
begin
  DoSearchA;
end;

procedure TfrmPPItemized2.DoClearA;
begin
  e_local_hn.Text := '';
  e_hn.Text := '';
  e_name.Text := '';
  e_surname.Text := '';
end;

procedure TfrmPPItemized2.DoSearchA;
var
  s: string;
begin
  s := 'select * from search_ppitemized where pb_cmp_cd='+
    QtdStr(user.pb_cmp_cd, ' and op_vt_date=')+
    QtdBDMY_WO_TIME(deVisit.Date, ' ');
  if trim(e_local_hn.Text)<>'' then
  begin
    s := s+' and op_hn_local='+QtdStr(trim(e_local_hn.Text), ' ');
  end;
  if trim(e_hn.Text)<>'' then
  begin
    s := s+' and op_hn='+QtdStr(trim(e_hn.Text), ' ');
  end;
  if trim(e_name.Text)<>'' then
  begin
    s := s+' and op_name='+QtdStr(trim(e_name.Text), ' ');
  end;
  if trim(e_surname.Text)<>'' then
  begin
    s := s+' and op_sname='+QtdStr(trim(e_surname.Text), ' ');
  end;
  cdsSearch.Close;
  try
    cdsSearch.AfterScroll := nil;
    cdsSearch.DisableControls;
    cdsSearch.CommandText := s;
    cdsSearch.Open;
    //cdsSearch.AfterScroll := cdsSearchAfterScroll;
  finally
    cdsSearch.EnableControls;
    cdsSearch.AfterScroll := cdsSearchAfterScroll;
    cdsSearchAfterScroll(cdsSearch);
  end;
end;

procedure TfrmPPItemized2.FormCreate(Sender: TObject);
begin
  deVisit.date := dmmaster.GetDateTime;
  fraRiskFilter1.SocketConnection := dmmaster.socket_conn;
  //frameDental1.SocketConnection := dm_master.socket_conn;
end;

procedure TfrmPPItemized2.frameRiskFilter1AdvGlassButton3Click(Sender: TObject);
begin
  //frameRiskFilter1.AdvGlassButton1Click(Sender);
  //frameDental1.DoClearAll;
end;

procedure TfrmPPItemized2.SetAssignDate(const Value: TDate);
begin
  FAssignDate := Value;
end;

procedure TfrmPPItemized2.SetAssignNo(const Value: integer);
begin
  FAssignNo := Value;
end;

procedure TfrmPPItemized2.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TfrmPPItemized2.SetHN(const Value: string);
begin
  FHN := Value;
end;

procedure TfrmPPItemized2.SetVisitDate(const Value: TDate);
begin
  FVisitDate := Value;
end;

procedure TfrmPPItemized2.SetVisitNo(const Value: integer);
begin
  FVisitNo := Value;
end;

end.
