unit frmPPItemized2Unit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  cxGraphics, cxControls, cxLookAndFeels,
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
  CommonKHS, Dialogs, Grids, DBGrids, frameRiskFilterUnit, PrefixUpdateUnit,
  frameDentalUnit, framePracticeBirthUnit, frameBreastCancerFilterUnit,
  frameCompensationDespressionUnit, AdvSmoothPanel;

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
    bSave: TcxButton;
    atSave: TAction;
    cxSplitter1: TcxSplitter;
    cxPageControl3: TcxPageControl;
    cxTabSheet4: TcxTabSheet;
    lCaption: TcxLabel;
    tsRiskFilter: TcxTabSheet;
    frameRiskFilter1: TframeRiskFilter;
    tsDental: TcxTabSheet;
    frameDental1: TframeDental;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tsPracticeBirth: TcxTabSheet;
    framePracticeBirth1: TframePracticeBirth;
    tsBreastCancer: TcxTabSheet;
    frameBreastCancerFilter1: TframeBreastCancerFilter;
    tsDepressionFilter: TcxTabSheet;
    frameCompensationDespression1: TframeCompensationDespression;
    spSave: TAdvSmoothPanel;
    eIDCard: TcxTextEdit;
    procedure atSearchExecute(Sender: TObject);
    procedure bClearClick(Sender: TObject);
    procedure cdsSearchAfterScroll(DataSet: TDataSet);
    procedure bSaveClick(Sender: TObject);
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
    FPrefix: TPrefixUpdate;
    procedure SetAssignDate(const Value: TDate);
    procedure SetAssignNo(const Value: integer);
    procedure SetCompanyCode(const Value: string);
    procedure SetHN(const Value: string);
    procedure SetVisitDate(const Value: TDate);
    procedure SetVisitNo(const Value: integer);
    procedure SetPrefix(const Value: TPrefixUpdate);
  public
    { Public declarations }
    procedure DoSearchA;
    procedure DoClearA;
    property Prefix: TPrefixUpdate read FPrefix write SetPrefix;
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

  Prefix.HN := HN;
  Prefix.CompanyCode := CompanyCode;
  Prefix.VisitDate := VisitDate;
  Prefix.VisitNo := VisitNo;
  Prefix.AssignDate := AssignDate;
  Prefix.AssignNo := AssignNo;
  Prefix.OutVisitDate := StrToDate('30/12/1899');
  frameRiskFilter1.Get;
  frameDental1.Get;
  framePracticeBirth1.Get;
  frameBreastCancerFilter1.Get;
  frameCompensationDespression1.Get;

  {frameDental1.Prefix.HN := HN;
  frameDental1.Prefix.CompanyCode := CompanyCode;
  frameDental1.Prefix.VisitDate := VisitDate;
  frameDental1.Prefix.VisitNo := VisitNo;
  frameDental1.Prefix.AssignDate := AssignDate;
  frameDental1.Prefix.AssignNo := AssignNo;
  frameDental1.Prefix.OutVisitDate := StrToDate('30/12/1899');
  frameDental1.Get;}

  if frameRiskFilter1.Prefix.OutVisitDate=StrToDate('30/12/1899') then
  begin
    deOuterVisitDate.EditValue := '';
    lCaption.Style.TextColor := clRed
  end
  else
  begin
    deOuterVisitDate.Date := frameRiskFilter1.Prefix.OutVisitDate;
    lCaption.Style.TextColor := clBlue;
  end;
  lCaption.Caption := 'Visit Date : '+DataSet.FieldByName('op_asgn_date').AsString+' HN : '+DataSet.FieldByName('op_hn_local').AsString+' Patient Name : '+DataSet.FieldByName('ptname').AsString;
end;

procedure TfrmPPItemized2.bSaveClick(Sender: TObject);
var
  str: string;
  //SB: TList<string>;
  i: integer;
begin
  try
    if trim(Prefix.HN)='' then
    begin
      ShowMessage('ไม่มีข้อมูล');
      exit;
    end;

    if trim(deOuterVisitDate.Text)='' then
    begin
      ShowMessage('กรุณาใส่วันที่ตรวจ');
      deOuterVisitDate.SetFocus;
      exit;
    end;
    spSave.Visible := true;
    bSave.Enabled := false;
    Application.ProcessMessages;
    Prefix.OutVisitDate := deOuterVisitDate.Date;
    frameRiskFilter1.Save;
    frameDental1.Save;
    framePracticeBirth1.Save;
    frameBreastCancerFilter1.Save;
    frameCompensationDespression1.Save;
  finally
    bSave.Enabled := true;
    spSave.Visible := false;
    Application.ProcessMessages;
  end;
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
  s := 'select * from search_ppitemized1 where pb_cmp_cd='+
    QtdStr(user.pb_cmp_cd, ' ');
  if trim(eIDCard.Text)<>'' then
  begin
    s := s+' and op_id_no='+QtdStr(trim(eIDCard.Text), ' ');
  end;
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
  Prefix := TPrefixUpdate.Create;
  frameRiskFilter1.Prefix := Prefix;
  frameDental1.Prefix := Prefix;
  framePracticeBirth1.Prefix := Prefix;
  frameBreastCancerFilter1.Prefix := Prefix;
  frameCompensationDespression1.Prefix := Prefix;
  frameRiskFilter1.SocketConnection := dmmaster.socket_conn;
  frameDental1.SocketConnection := dmmaster.socket_conn;
  framePracticeBirth1.SocketConnection := dmmaster.socket_conn;
  frameBreastCancerFilter1.SocketConnection := dmmaster.socket_conn;
  frameCompensationDespression1.SocketConnection := dmmaster.socket_conn;
  spSave.Visible := false;
  pcmain.ActivePageIndex := 0;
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

procedure TfrmPPItemized2.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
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
