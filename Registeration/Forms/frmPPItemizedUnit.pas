unit frmPPItemizedUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBClient, CommonKHS, ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxContainer, cxEdit, Menus, dxSkinsdxStatusBarPainter,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  frameRiskFilterUnit, ExtCtrls, cxSplitter, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  dxStatusBar, cxTextEdit, StdCtrls, cxButtons, cxLabel, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxPC;

type
  TfrmPPItemized = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    deVisit: TcxDateEdit;
    cxLabel1: TcxLabel;
    bSearch: TcxButton;
    dxStatusBar1: TdxStatusBar;
    gMain: TcxGrid;
    gMainDBTableView1: TcxGridDBTableView;
    gMainDBTVCHN: TcxGridDBColumn;
    gMainDBTVCName: TcxGridDBColumn;
    gMainLevel1: TcxGridLevel;
    cxSplitter1: TcxSplitter;
    Panel1: TPanel;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    pcMain: TcxPageControl;
    tsRisk: TcxTabSheet;
    deOuterVisitDate: TcxDateEdit;
    cxLabel2: TcxLabel;
    e_local_hn: TcxTextEdit;
    Label54: TLabel;
    e_name: TcxTextEdit;
    Label32: TLabel;
    Label11: TLabel;
    e_surname: TcxTextEdit;
    Label33: TLabel;
    e_hn: TcxTextEdit;
    cxButton1: TcxButton;
    cdsSearch: TClientDataSet;
    dsSearch: TDataSource;
    bClear: TcxButton;
    alMain: TActionList;
    atSearch: TAction;
    atClear: TAction;
    cxButton2: TcxButton;
    cxStyleRepository1: TcxStyleRepository;
    frameRiskFilter1: TframeRiskFilter;
    procedure atSearchExecute(Sender: TObject);
    procedure atClearExecute(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cdsSearchAfterScroll(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    FHN: string;
    FAssignDate: TDate;
    FAssignNo: integer;
    FVisitDate: TDate;
    FVisitNo: integer;
    FCompanyCode: string;
    procedure SetAssignDate(const Value: TDate);
    procedure SetAssignNo(const Value: integer);
    procedure SetHN(const Value: string);
    procedure SetVisitDate(const Value: TDate);
    procedure SetVisitNo(const Value: integer);
    procedure SetCompanyCode(const Value: string);
  public
    { Public declarations }
    procedure DoSearch;
    procedure DoClear;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property HN: string read FHN write SetHN;
    property VisitNo: integer read FVisitNo write SetVisitNo;
    property VisitDate: TDate read FVisitDate write SetVisitDate;
    property AssignNo: integer read FAssignNo write SetAssignNo;
    property AssignDate: TDate read FAssignDate write SetAssignDate;
  end;

var
  frmPPItemized: TfrmPPItemized;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmPPItemized.atClearExecute(Sender: TObject);
begin
  DoClear;
end;

procedure TfrmPPItemized.atSearchExecute(Sender: TObject);
begin
  DoSearch;
end;

procedure TfrmPPItemized.cdsSearchAfterScroll(DataSet: TDataSet);
begin
  CompanyCode := user.pb_cmp_cd;
  HN := DataSet.FieldByName('op_hn').AsString;
  VisitNo := DataSet.FieldByName('op_vt_no').AsInteger;
  VisitDate := DataSet.FieldByName('op_vt_date').AsDateTime;
  AssignNo := DataSet.FieldByName('op_asgn_no').AsInteger;
  AssignDate := DataSet.FieldByName('op_asgn_date').AsDateTime;
  frameRiskFilter1.Prefix.HN := HN;
  frameRiskFilter1.Prefix.CompanyCode := CompanyCode;
  frameRiskFilter1.Prefix.VisitDate := VisitDate;
  frameRiskFilter1.Prefix.VisitNo := VisitNo;
  frameRiskFilter1.Prefix.AssignDate := AssignDate;
  frameRiskFilter1.Prefix.AssignNo := AssignNo;
  frameRiskFilter1.Prefix.OutVisitDate := StrToDate('30/12/1899');
  frameRiskFilter1.Get;
  if frameRiskFilter1.Prefix.OutVisitDate=StrToDate('30/12/1899') then
    deOuterVisitDate.EditValue := ''
  else
    deOuterVisitDate.Date := frameRiskFilter1.Prefix.OutVisitDate;
end;

procedure TfrmPPItemized.cxButton1Click(Sender: TObject);
var
  str: string;
  //SB: TList<string>;
  i: integer;
begin
  if trim(deOuterVisitDate.Text)='' then
  begin
    ShowMessage('กรุณาใส่วันที่ตรวจ');
    exit;
  end;
  frameRiskFilter1.Prefix.OutVisitDate := deOuterVisitDate.Date;
  frameRiskFilter1.Save;
end;

procedure TfrmPPItemized.DoClear;
begin
  e_local_hn.Text := '';
  e_hn.Text := '';
  e_name.Text := '';
  e_surname.Text := '';
end;

procedure TfrmPPItemized.DoSearch;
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

procedure TfrmPPItemized.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  frameRiskFilter1.Free;
  cdsSearch.Close;
  cdsSearch.RemoteServer := nil;
end;

procedure TfrmPPItemized.FormCreate(Sender: TObject);
begin
  self.Top := 0;
  self.Height := screen.WorkAreaHeight;
  deVisit.date := dm_master.GetDateTime;
  frameRiskFilter1.SocketConnection := dm_master.socket_conn;
end;

procedure TfrmPPItemized.SetAssignDate(const Value: TDate);
begin
  FAssignDate := Value;
end;

procedure TfrmPPItemized.SetAssignNo(const Value: integer);
begin
  FAssignNo := Value;
end;

procedure TfrmPPItemized.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TfrmPPItemized.SetHN(const Value: string);
begin
  FHN := Value;
end;

procedure TfrmPPItemized.SetVisitDate(const Value: TDate);
begin
  FVisitDate := Value;
end;

procedure TfrmPPItemized.SetVisitNo(const Value: integer);
begin
  FVisitNo := Value;
end;

end.
