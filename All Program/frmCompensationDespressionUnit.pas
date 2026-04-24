unit frmCompensationDespressionUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, Menus, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, StdCtrls, cxButtons, cxPC,
  AdvOfficeButtons, AdvEdit, AdvMoneyEdit, AdvGlassButton, ExtCtrls, ToolPanels,
  HISScrollBox, cxSpinEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  PrefixUpdateUnit, SConnect, DBClient, CommonKHS2, Generics.Collections,
  CommonKHS, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxPCdxBarPopupMenu, ComCtrls, dxCore, cxDateUtils, cxNavigator;//, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver;

type
  TfrmCompensationDespression = class(TForm)
    sbMain: THISScrollBox;
    AdvToolPanel3: TAdvToolPanel;
    Label90: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    rdNot_request: TAdvOfficeRadioButton;
    rdRequest: TAdvOfficeRadioButton;
    AdvGlassButton13: TAdvGlassButton;
    edCharges: TAdvMoneyEdit;
    AdvToolPanel2: TAdvToolPanel;
    ckPsychoeducation: TAdvOfficeCheckBox;
    AdvGlassButton2: TAdvGlassButton;
    AdvToolPanel1: TAdvToolPanel;
    Label2: TLabel;
    ckCancer: TAdvOfficeCheckBox;
    ckDiabetes: TAdvOfficeCheckBox;
    ckHeart: TAdvOfficeCheckBox;
    ckStroke: TAdvOfficeCheckBox;
    ckRenal_failure: TAdvOfficeCheckBox;
    AdvGlassButton1: TAdvGlassButton;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label6: TLabel;
    bSave: TcxButton;
    deVisitDate: TcxDateEdit;
    bClose: TcxButton;
    seDepressionCount: TcxSpinEdit;
    Label5: TLabel;
    Label7: TLabel;
    rb2Q_1: TAdvOfficeRadioButton;
    rb2Q_2: TAdvOfficeRadioButton;
    rb9Q_2: TAdvOfficeRadioButton;
    rb9Q_1: TAdvOfficeRadioButton;
    Label8: TLabel;
    rb8Q_2: TAdvOfficeRadioButton;
    rb8Q_1: TAdvOfficeRadioButton;
    Label9: TLabel;
    rb9Q_3: TAdvOfficeRadioButton;
    rb8Q_3: TAdvOfficeRadioButton;
    AdvToolPanel4: TAdvToolPanel;
    Label11: TLabel;
    AdvGlassButton3: TAdvGlassButton;
    rb9Q_2upto: TAdvOfficeRadioButton;
    rb9Q_1upto: TAdvOfficeRadioButton;
    rb9Q_3upto: TAdvOfficeRadioButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cdsCompensationDespressionSelect: TClientDataSet;
    dsCompensationDespressionSelect: TDataSource;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    bAdd: TcxButton;
    bCancel: TcxButton;
    eb_q2_1: TAdvMoneyEdit;
    eb_q9_1: TAdvMoneyEdit;
    eb_q8_1: TAdvMoneyEdit;
    eb_q9upto_1: TAdvMoneyEdit;
    procedure ClearClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bSaveClick(Sender: TObject);
    procedure bAddClick(Sender: TObject);
    procedure cdsCompensationDespressionSelectAfterScroll(DataSet: TDataSet);
    procedure bCloseClick(Sender: TObject);
  private
    { Private declarations }
    FCDataSet: TClientDataSet;
    FPrefix: TPrefixUpdate;
    FSocketConnection: TSocketConnection;
    FSaveIndex: word;
    procedure DoClear(Sender: TObject);
    function DoGetSave(F: string; Add: string=''): boolean;
    procedure DoClearAll;
    function DoSaveSQL: TList<string>; virtual;
    function DoUpdateSQL: TList<string>; virtual;
    procedure SetCDataSet(const Value: TClientDataSet);
    procedure SetPrefix(const Value: TPrefixUpdate);
    procedure SetSocketConnection(const Value: TSocketConnection);

    function DoGetppt_ddepression_filter(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
    function DoGetppt_ddepression_filter1(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
    function DoGetppt_ddepression_filter2(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
    function DoGetppt_drequest_compensation_depression(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;

    function DoSaveppt_ddepression_filter(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
    function DoSaveppt_ddepression_filter1(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
    function DoSaveppt_ddepression_filter2(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
    function DoSaveppt_drequest_compensation_depression(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;

    function DoEditppt_ddepression_filter(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
    function DoEditppt_ddepression_filter1(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
    function DoEditppt_ddepression_filter2(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
    function DoEditppt_drequest_compensation_depression(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;

    function DoGetSaveppt_ddepression_filter(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
    function DoGetSaveppt_ddepression_filter1(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
    function DoGetSaveppt_ddepression_filter2(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
    function DoGetSaveppt_drequest_compensation_depression(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;

    //function DoSaveppt_depression: string;
    function CheckIsVisit: boolean;
    procedure SetSaveIndex(const Value: word);

    function DoSaveHeader: string;
    function DoGetSaveHeader: boolean;
    function SaveW: boolean;
    procedure DoGetElement;
    procedure DoAdd;
    procedure DoEdit;
  public
    { Public declarations }
    procedure Get;
    procedure Save(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer);
    procedure GetDefault;
    function GetMaxOutVisitNo: integer;
    property Prefix: TPrefixUpdate read FPrefix write SetPrefix;
    property CDataSet: TClientDataSet read FCDataSet write SetCDataSet;
    property SocketConnection: TSocketConnection read FSocketConnection write
      SetSocketConnection;
    property SaveIndex: word read FSaveIndex write SetSaveIndex default 0;
    class function Edit(Prefix: TPrefixUpdate): boolean;
    class function Insert(Prefix: TPrefixUpdate): boolean;
    class function Insert1(Prefix: TPrefixUpdate): boolean;
  end;

  // var
  // frmCompensationDespression: TfrmCompensationDespression;

implementation

uses dmMasterUnit, frmPPItemizedUnit;
{$R *.dfm}

class function TfrmCompensationDespression.Edit(Prefix: TPrefixUpdate): boolean;
var
  frm: TfrmCompensationDespression;
begin
  frm := TfrmCompensationDespression.Create(nil);
  try
    frm.Top := Screen.WorkAreaTop;
    frm.Left := frmPPItemized.Width;
    frm.Height := Screen.WorkAreaHeight;
    frm.SocketConnection := dm_master.socket_conn;
    frm.Prefix := Prefix;
    frm.Get;
    frm.deVisitDate.Date := Prefix.OutVisitDate;
    frm.deVisitDate.Enabled := false;
    frm.ShowModal;
  finally
    frm.Free;
  end;
end;

procedure TfrmCompensationDespression.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Prefix := nil;
  CDataSet.Close;
  CDataSet.Free;
  SocketConnection := nil;
end;

procedure TfrmCompensationDespression.FormCreate(Sender: TObject);
begin
  CDataSet := TClientDataSet.Create(self);
  AdvToolPanel1.TabOrder := 1;
  AdvToolPanel2.TabOrder := 2;
  AdvToolPanel4.TabOrder := 3;
  AdvToolPanel3.TabOrder := 4;
end;

class function TfrmCompensationDespression.Insert(Prefix: TPrefixUpdate)
  : boolean;
var
  frm: TfrmCompensationDespression;
begin
  frm := TfrmCompensationDespression.Create(nil);
  try
    frm.Top := Screen.WorkAreaTop;
    frm.Left := frmPPItemized.Width;
    frm.Height := Screen.WorkAreaHeight;
    frm.SocketConnection := dm_master.socket_conn;
    //frm.deVisitDate.Date := dm_master.GetDateTime;
    frm.Prefix := Prefix;
    frm.AdvToolPanel4.Visible := false;
    frm.AdvToolPanel3.Top := frm.AdvToolPanel4.Top;
    frm.DoClearAll;
    frm.edCharges.Value := 20;
    frm.seDepressionCount.Value := 1;
    frm.ckPsychoeducation.Checked := true;
    frm.SaveIndex := 1;
    frm.bAdd.Enabled := false;
    frm.deVisitDate.Enabled := true;
    //frm.bCancel.Enabled := false;
    frm.ShowModal;
  finally
    frm.Free;
  end;
end;

class function TfrmCompensationDespression.Insert1(Prefix: TPrefixUpdate)
  : boolean;
var
  frm: TfrmCompensationDespression;
begin
  frm := TfrmCompensationDespression.Create(nil);
  try
    frm.Top := Screen.WorkAreaTop;
    frm.Left := frmPPItemized.Width;
    frm.Height := Screen.WorkAreaHeight;
    frm.SocketConnection := dm_master.socket_conn;
    //frm.deVisitDate.Date := dm_master.GetDateTime;
    frm.Prefix := Prefix;
    //frm.AdvToolPanel2.Visible := false;
    //frm.AdvToolPanel3.Top := frm.AdvToolPanel4.Top-frm.AdvToolPanel2.Height+frm.AdvToolPanel4.Height;
    //frm.AdvToolPanel4.Top := frm.AdvToolPanel2.Top;
    frm.SaveIndex := 0;
    frm.DoGetElement;
    frm.bAdd.Enabled := true;
    frm.ShowModal;
  finally
    frm.Free;
  end;
end;

procedure TfrmCompensationDespression.bAddClick(Sender: TObject);
begin
  DoAdd;
end;

procedure TfrmCompensationDespression.bCloseClick(Sender: TObject);
begin
  close;
end;

procedure TfrmCompensationDespression.bSaveClick(Sender: TObject);
begin
  if trim(deVisitDate.Text) = '' then
  begin
    ShowMessage('ไม่มีวันที่');
    Exit;
  end;
  if SaveIndex = 1 then
  begin
    Prefix.OutVisitDate := deVisitDate.Date;
    if not CheckIsVisit then
    begin
      ShowMessage('มีข้อมูลของวันนี้อยู่แล้ว');
      Exit;
    end;
    if MessageDlg('คุณต้องการบันทึกหรือไม่', mtConfirmation, [mbYes, mbCancel],
      0) = ID_YES then
    begin
      Save(Prefix.OutVisitDate, 1);
      Close;
    end;
  end else if SaveIndex = 0 then
  begin
    //SaveEdit
    if MessageDlg('คุณต้องการบันทึกหรือไม่', mtConfirmation, [mbYes, mbCancel],
      0) = ID_YES then
    begin
      if deVisitDate.Date<=Prefix.OutVisitDate then
      begin
        ShowMessage('วันที่รับบริการต้องมากกว่า');
        exit;
      end;
      Save(deVisitDate.Date, round(seDepressionCount.Value));
      Close;
    end;
  end;
end;

procedure TfrmCompensationDespression.cdsCompensationDespressionSelectAfterScroll(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('OUT_VT_SEQ_NO').AsInteger=1 then
  begin
    AdvToolPanel4.Visible := false;
    AdvToolPanel2.Visible := true;
    AdvToolPanel3.Visible := true;
    AdvToolPanel3.Top := 225;
  end
  else
  begin
    AdvToolPanel4.Visible := true;
    AdvToolPanel2.Visible := false;
    AdvToolPanel3.Visible := true;
    AdvToolPanel4.Top := 80;
    AdvToolPanel3.Top := 157;
  end;
  seDepressionCount.Value := DataSet.FieldByName('OUT_VT_SEQ_NO').AsInteger;
  DoGetppt_ddepression_filter(DataSet.FieldByName('OUT_VT_SEQ_DATE').AsDateTime, DataSet.FieldByName('OUT_VT_SEQ_NO').AsInteger);
  DoGetppt_ddepression_filter1(DataSet.FieldByName('OUT_VT_SEQ_DATE').AsDateTime,DataSet.FieldByName('OUT_VT_SEQ_NO').AsInteger);
  DoGetppt_ddepression_filter2(DataSet.FieldByName('OUT_VT_SEQ_DATE').AsDateTime, DataSet.FieldByName('OUT_VT_SEQ_NO').AsInteger);
  DoGetppt_drequest_compensation_depression(DataSet.FieldByName('OUT_VT_SEQ_DATE').AsDateTime, DataSet.FieldByName('OUT_VT_SEQ_NO').AsInteger);
end;

function TfrmCompensationDespression.CheckIsVisit: boolean;
begin
  CDataSet.Close;
  CDataSet.CommandText :=
    'select * from ppt_hdepression ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  result := CDataSet.IsEmpty = true;
  CDataSet.Close;
end;

procedure TfrmCompensationDespression.ClearClick(Sender: TObject);
begin
  DoClear(TWinControl(Sender).Parent);
end;

{ constructor TfrmCompensationDespression.Create(AOwner: TComponent);
  begin
  inherited Create(AOwner);
  CDataSet := TClientDataSet.Create(AOwner);
  AdvToolPanel1.TabOrder := 1;
  AdvToolPanel2.TabOrder := 2;
  AdvToolPanel3.TabOrder := 3;
  end;

  destructor TfrmCompensationDespression.Destroy;
  begin
  Prefix := nil;
  CDataSet.Close;
  CDataSet.Free;
  SocketConnection := nil;
  inherited;
  end; }

procedure TfrmCompensationDespression.DoAdd;
begin
  seDepressionCount.Value := GetMaxOutVisitNo;
  DoClearAll;
  rdRequest.Checked := true;
  case seDepressionCount.Value of
    1:begin
        edCharges.Value := 20;
      end;
    2:begin
        edCharges.Value := 30;
      end;
    3:begin
        edCharges.Value := 50;
      end;
    4, 5:begin
        edCharges.Value := 100;
      end;
  end;
  AdvToolPanel2.Visible := false;
  AdvToolPanel4.Visible := true;
  AdvToolPanel3.Visible := true;
  AdvToolPanel3.Top := 157;
  AdvToolPanel4.Top := 80;
  deVisitDate.Enabled := true;
  bAdd.Enabled := false;
end;

procedure TfrmCompensationDespression.DoClear(Sender: TObject);
var
  i: integer;
  B: TWinControl;
begin
  B := TWinControl(Sender);
  for i := 0 to B.ControlCount - 1 do
  begin
    if B.Controls[i] is TAdvOfficeCheckBox then
    begin
      TAdvOfficeCheckBox(B.Controls[i]).Checked := false;
    end
    else if B.Controls[i] is TAdvEdit then
    begin
      TAdvEdit(B.Controls[i]).Text := '';
    end
    else if B.Controls[i] is TEdit then
    begin
      TEdit(B.Controls[i]).Text := '';
    end
    else if B.Controls[i] is TAdvOfficeRadioButton then
    begin
      if TAdvOfficeRadioButton(B.Controls[i]).Tag = 1 then
        TAdvOfficeRadioButton(B.Controls[i]).Checked := true
      else
        TAdvOfficeRadioButton(B.Controls[i]).Checked := false;
    end
    else if B.Controls[i] is TAdvOfficeCheckBox then
    begin
      TAdvOfficeCheckBox(B.Controls[i]).Checked := false;
    end
    else if B.Controls[i] is TAdvMoneyEdit then
    begin
      TAdvMoneyEdit(B.Controls[i]).Text := '0';
    end;
  end;
end;

procedure TfrmCompensationDespression.DoClearAll;
var
  i: integer;
begin
  for i := 0 to sbMain.ControlCount - 1 do
  begin
    if sbMain.Controls[i] is TAdvToolPanel then
    begin
      DoClear(sbMain.Controls[i] as TAdvToolPanel);
    end;
  end;
end;

function TfrmCompensationDespression.DoGetSave(F: string; Add: string=''): boolean;
begin
  CDataSet.CommandText := F + ' ' + Prefix.PrefixUpdateSQL+Add;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      Exit;
  finally
    CDataSet.Close;
  end;
end;

function TfrmCompensationDespression.DoGetSaveHeader: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_hdepression');
end;

function TfrmCompensationDespression.DoGetSaveppt_ddepression_filter(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
var
  s: string;
begin
  s := ' and OUT_VT_SEQ_DATE='+
    QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+
    QtdStr(OUT_VT_SEQ_NO, '');
  result := DoGetSave('select OP_HN from ppt_ddepression_filter', s);
end;

function TfrmCompensationDespression.DoGetSaveppt_ddepression_filter1(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
var
  s: string;
begin
  s := ' and OUT_VT_SEQ_DATE='+QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+QtdStr(OUT_VT_SEQ_NO, '');
  result := DoGetSave('select OP_HN from ppt_ddepression_filter1', s);
end;

function TfrmCompensationDespression.DoGetSaveppt_ddepression_filter2(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
var
  s: string;
begin
  s := ' and OUT_VT_SEQ_DATE='+QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+QtdStr(OUT_VT_SEQ_NO, '');
  result := DoGetSave('select OP_HN from ppt_ddepression_filter2', s);
end;

function TfrmCompensationDespression.
  DoGetSaveppt_drequest_compensation_depression(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
var
  s: string;
begin
  s := ' and OUT_VT_SEQ_DATE='+QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+QtdStr(OUT_VT_SEQ_NO, '');
  result := DoGetSave('select OP_HN from ppt_drequest_compensation_depression', s);
end;

function TfrmCompensationDespression.DoSaveSQL: TList<string>;
begin

end;

function TfrmCompensationDespression.DoUpdateSQL: TList<string>;
begin

end;

procedure TfrmCompensationDespression.Get;
begin
  DoClearAll;
  //DoGetppt_ddepression_filter;
  //DoGetppt_drequest_compensation_depression;
end;

procedure TfrmCompensationDespression.GetDefault;
begin

end;

function TfrmCompensationDespression.GetMaxOutVisitNo: integer;
begin
  CDataSet.Close;
  CDataSet.CommandText := 'select max(OUT_VT_SEQ_NO) from ppt_ddepression_filter '+Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  result := 1;
  if not CDataSet.IsEmpty then
    result := CDataSet.Fields[0].AsInteger+1;
end;

procedure TfrmCompensationDespression.Save(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer);
begin
  if not DoGetSaveHeader then
  begin
    CDataSet.CommandText := DoSaveHeader;
    CDataSet.Execute;
  end;

  if DoGetSaveppt_ddepression_filter(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO) then
    CDataSet.CommandText := DoEditppt_ddepression_filter(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO)
  else
    CDataSet.CommandText := DoSaveppt_ddepression_filter(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO);
  CDataSet.Execute;

  if DoGetSaveppt_ddepression_filter1(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO) then
    CDataSet.CommandText := DoEditppt_ddepression_filter1(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO)
  else
    CDataSet.CommandText := DoSaveppt_ddepression_filter1(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO);
  CDataSet.Execute;

  if DoGetSaveppt_ddepression_filter2(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO) then
    CDataSet.CommandText := DoEditppt_ddepression_filter2(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO)
  else
    CDataSet.CommandText := DoSaveppt_ddepression_filter2(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO);
  CDataSet.Execute;

  if DoGetSaveppt_drequest_compensation_depression(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO) then
    CDataSet.CommandText := DoEditppt_drequest_compensation_depression(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO)
  else
    CDataSet.CommandText := DoSaveppt_drequest_compensation_depression(OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO);
  CDataSet.Execute;
end;

function TfrmCompensationDespression.SaveW: boolean;
begin
  //CDataSet.CommandText := 'select * from ppt_ddepression_filter where '+Prefix.PrefixUpdateSQL+
end;

procedure TfrmCompensationDespression.SetCDataSet(const Value: TClientDataSet);
begin
  FCDataSet := Value;
end;

procedure TfrmCompensationDespression.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

procedure TfrmCompensationDespression.SetSaveIndex(const Value: word);
begin
  FSaveIndex := Value;
end;

procedure TfrmCompensationDespression.SetSocketConnection
  (const Value: TSocketConnection);
begin
  FSocketConnection := Value;
  CDataSet.RemoteServer := Value;
  CDataSet.ProviderName := 'dsp_cmd';
  cdsCompensationDespressionSelect.RemoteServer := Value;
  cdsCompensationDespressionSelect.ProviderName := 'dsp_cmd';
end;

procedure TfrmCompensationDespression.DoGetElement;
begin
  cdsCompensationDespressionSelect.AfterScroll := nil;
  try
    cdsCompensationDespressionSelect.Close;
    cdsCompensationDespressionSelect.CommandText := 'select * from ppt_ddepression_filter '+Prefix.PrefixUpdateSQL;
    cdsCompensationDespressionSelect.Open;
  finally
    cdsCompensationDespressionSelect.AfterScroll := cdsCompensationDespressionSelectAfterScroll;
    cdsCompensationDespressionSelectAfterScroll(cdsCompensationDespressionSelect);
  end;
end;

function TfrmCompensationDespression.DoGetppt_ddepression_filter(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
begin
  if SocketConnection = nil then
    Exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_ddepression_filter ' +
    Prefix.PrefixUpdateSQL+ ' and OUT_VT_SEQ_DATE='+QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+QtdStr(OUT_VT_SEQ_NO, '');
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      Exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckCancer);
    GetValue(CDataSet.FieldByName('A2'), ckDiabetes);
    GetValue(CDataSet.FieldByName('A3'), ckHeart);
    GetValue(CDataSet.FieldByName('A4'), ckStroke);
    GetValue(CDataSet.FieldByName('A5'), ckRenal_failure);
  finally
    CDataSet.Close;
  end;
end;

function TfrmCompensationDespression.DoGetppt_ddepression_filter1(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
begin
  if SocketConnection = nil then
    Exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_ddepression_filter1 ' + Prefix.PrefixUpdateSQL+ ' and OUT_VT_SEQ_DATE='+QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+QtdStr(OUT_VT_SEQ_NO, '');
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      Exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('AText1'), eb_q2_1);
    GetValue(CDataSet.FieldByName('AText3'), eb_q8_1);
    GetValue(CDataSet.FieldByName('AText2'), eb_q9_1);
    GetValue(CDataSet.FieldByName('A1'), [rb2Q_1, rb2Q_2]);
    GetValue(CDataSet.FieldByName('A2'), [rb9Q_1, rb9Q_2, rb9Q_3]);
    GetValue(CDataSet.FieldByName('A3'), [rb8Q_1, rb8Q_2, rb8Q_3]);
    GetValue(CDataSet.FieldByName('A4'), ckPsychoeducation);
  finally
    CDataSet.Close;
  end;
end;

function TfrmCompensationDespression.DoGetppt_ddepression_filter2(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): boolean;
begin
  if SocketConnection = nil then
    Exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_ddepression_filter2 ' + Prefix.PrefixUpdateSQL+ ' and OUT_VT_SEQ_DATE='+QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+QtdStr(OUT_VT_SEQ_NO, '');
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      Exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rb9Q_1upto, rb9Q_2upto, rb9Q_3upto]);
    GetValue(CDataSet.FieldByName('AText1'), eb_q9upto_1);
  finally
    CDataSet.Close;
  end;
end;

function TfrmCompensationDespression.DoGetppt_drequest_compensation_depression(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer)
  : boolean;
begin
  if SocketConnection = nil then
    Exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_drequest_compensation_depression '+
    Prefix.PrefixUpdateSQL+ ' and OUT_VT_SEQ_DATE='+QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+QtdStr(OUT_VT_SEQ_NO, '');
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      Exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdRequest, rdNot_request]);
    GetValue(CDataSet.FieldByName('AText11'), edCharges);
  finally
    CDataSet.Close;
  end;
end;

function TfrmCompensationDespression.DoSaveHeader: string;
const
  Insert = 'insert into ppt_hdepression($#$#$)values(';
var
  //SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    Exit;
  end;
  try
    S := 'insert into ppt_hdepression('+Prefix.PrefixInsertSQL+')values(';
    S := S+Prefix.StringInsertSQL+');';
    result := S;
  finally
    //SB.Free;
  end;
end;

function TfrmCompensationDespression.DoSaveppt_ddepression_filter(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
const
  Insert =
    'insert into ppt_ddepression_filter($#$#$, OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO, A1, A2, A3, A4, A5)values(';
var
  //SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    Exit;
  end;
  try
    S := 'insert into ppt_ddepression_filter('+
      Prefix.PrefixInsertSQL+
      ', OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO, A1, A2, A3, A4, A5)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE);
    S := S + QtdStr(OUT_VT_SEQ_NO);
    S := S + CheckBox(ckCancer);
    S := S + CheckBox(ckDiabetes);
    S := S + CheckBox(ckHeart);
    S := S + CheckBox(ckStroke);
    S := S + CheckBox(ckRenal_failure, ');');
    result := S;
  finally
  end;
end;

function TfrmCompensationDespression.DoSaveppt_ddepression_filter1(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
const
  Insert =
    'insert into ppt_ddepression_filter1($#$#$, OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO, A1, A2, A3, A4)values(';
var
  //SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    Exit;
  end;
  try
    S := 'insert into ppt_ddepression_filter1('+
      Prefix.PrefixInsertSQL+
      ', OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO, AText1, AText2, AText3, A1, A2, A3, A4)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE);
    S := S + QtdStr(OUT_VT_SEQ_NO);
    S := S + TextBox(eb_q2_1);
    S := S + TextBox(eb_q9_1);
    S := S + TextBox(eb_q8_1);
    S := S + RadioBox([rb2Q_1, rb2Q_2]);
    S := S + RadioBox([rb9Q_1, rb9Q_2, rb9Q_3]);
    S := S + RadioBox([rb8Q_1, rb8Q_2, rb8Q_3]);
    S := S + CheckBox(ckPsychoeducation, ');');
    result := S;
  finally
  end;
end;

function TfrmCompensationDespression.DoSaveppt_ddepression_filter2(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
const
  Insert =
    'insert into ppt_ddepression_filter2($#$#$, OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO, A1)values(';
var
  //SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    Exit;
  end;
  try
    S := 'insert into ppt_ddepression_filter2('+
      Prefix.PrefixInsertSQL+
      ', OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO, AText1, A1)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE);
    S := S + QtdStr(OUT_VT_SEQ_NO);
    S := S + TextBox(eb_q9upto_1);
    S := S + RadioBox([rb9Q_1upto, rb9Q_2upto, rb9Q_3upto], ');');
    result := S;
  finally

  end;
end;

function TfrmCompensationDespression.DoSaveppt_drequest_compensation_depression(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer)
  : string;
const
  Insert = 'insert into ppt_drequest_compensation_depression ' +
    '($#$#$, OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO, A1, AText11)values(';
var
  //SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    Exit;
  end;
  try
    S := 'insert into ppt_drequest_compensation_depression('+
      Prefix.PrefixInsertSQL+
      ', OUT_VT_SEQ_DATE, OUT_VT_SEQ_NO, A1, AText11)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE);
    S := S + QtdStr(OUT_VT_SEQ_NO);
    S := S + RadioBox([rdRequest, rdNot_request]);
    S := S + TextBox(edCharges, ');');
    result := S;
  finally
    //SB.Free;
  end;
end;

procedure TfrmCompensationDespression.DoEdit;
begin

end;

function TfrmCompensationDespression.DoEditppt_ddepression_filter(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
const
  Update = 'update ppt_ddepression_filter set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    Exit;
  end;
  try
    S := 'update ppt_ddepression_filter set ';
    S := S + CheckBox('A1', ckCancer);
    S := S + CheckBox('A2', ckDiabetes);
    S := S + CheckBox('A3', ckHeart);
    S := S + CheckBox('A4', ckStroke);
    S := S + CheckBox('A5', ckRenal_failure, '');
    S := S + Prefix.PrefixUpdateSQL + ' and OUT_VT_SEQ_DATE='+
      QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+
      QtdStr(OUT_VT_SEQ_NO, '');
    result := S;
  finally
  end;
end;

function TfrmCompensationDespression.DoEditppt_ddepression_filter1(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
const
  Update = 'update ppt_ddepression_filter1 set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    Exit;
  end;
  try
    S := 'update ppt_ddepression_filter1 set ';
    S := S + TextBox('AText1', eb_q2_1);
    S := S + TextBox('AText2', eb_q9_1);
    S := S + TextBox('AText3', eb_q8_1);
    S := S + RadioBox('A1', [rb2Q_1, rb2Q_2]);
    S := S + RadioBox('A2', [rb9Q_1, rb9Q_2, rb9Q_3]);
    S := S + RadioBox('A3', [rb8Q_1, rb8Q_2, rb8Q_3]);
    S := S + CheckBox('A4', ckPsychoeducation, '');
    S := S + Prefix.PrefixUpdateSQL + ' and OUT_VT_SEQ_DATE='+
      QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+
      QtdStr(OUT_VT_SEQ_NO, '');
    result := S;
  finally
  end;
end;

function TfrmCompensationDespression.DoEditppt_ddepression_filter2(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer): string;
const
  Update = 'update ppt_ddepression_filter2 set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    Exit;
  end;
  try
    S := 'update ppt_ddepression_filter2 set ';
    S := S + TextBox('AText1', eb_q9upto_1);
    S := S + RadioBox('A1', [rb9Q_1upto, rb9Q_2upto, rb9Q_3upto], '');
    S := S + Prefix.PrefixUpdateSQL + ' and OUT_VT_SEQ_DATE='+
      QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+
      QtdStr(OUT_VT_SEQ_NO, '');
    result := S;
  finally

  end;
end;

function TfrmCompensationDespression.DoEditppt_drequest_compensation_depression(OUT_VT_SEQ_DATE: TDate; OUT_VT_SEQ_NO: integer)
  : string;
const
  Update = 'update ppt_drequest_compensation_depression set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    Exit;
  end;
  try
    S := 'update ppt_drequest_compensation_depression set ';
    S := S + RadioBox('A1', [rdRequest, rdNot_request]);
    S := S + TextBox('AText11', edCharges, '');
    S := S + Prefix.PrefixUpdateSQL + ' and OUT_VT_SEQ_DATE='+
      QtdBDMY_WO_TIME(OUT_VT_SEQ_DATE, ' and OUT_VT_SEQ_NO=')+
      QtdStr(OUT_VT_SEQ_NO, '');
    result := S;
  finally

  end;
end;

end.
