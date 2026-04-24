unit frmBreastCancerFilterUnit;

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
  HISScrollBox, CommonKHS2, Generics.Collections, SConnect, DBClient, PrefixUpdateUnit;
  //dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver;

type
  TfrmBreastCancerFilter = class(TForm)
    sbMain: THISScrollBox;
    AdvToolPanel2: TAdvToolPanel;
    Label90: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    rdNot_request: TAdvOfficeRadioButton;
    rdRequest: TAdvOfficeRadioButton;
    AdvGlassButton13: TAdvGlassButton;
    edCharges: TAdvMoneyEdit;
    AdvToolPanel1: TAdvToolPanel;
    Label3: TLabel;
    Label4: TLabel;
    edDetail: TAdvEdit;
    rdRegular: TAdvOfficeRadioButton;
    rdIrregular: TAdvOfficeRadioButton;
    AdvGlassButton1: TAdvGlassButton;
    ckClients_know: TAdvOfficeCheckBox;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label6: TLabel;
    bSave: TcxButton;
    deVisitDate: TcxDateEdit;
    bClose: TcxButton;
    procedure ClearClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bCloseClick(Sender: TObject);
    procedure bSaveClick(Sender: TObject);
  private
    { Private declarations }
    FCDataSet: TClientDataSet;
    FPrefix: TPrefixUpdate;
    FSocketConnection: TSocketConnection;
    procedure DoClear(Sender: TObject);
    function DoGetSave(F: string): boolean;
    procedure DoClearAll;
    function DoSaveSQL: TList<string>; virtual;
    function DoUpdateSQL: TList<string>; virtual;
    procedure SetCDataSet(const Value: TClientDataSet);
    procedure SetPrefix(const Value: TPrefixUpdate);
    procedure SetSocketConnection(const Value: TSocketConnection);

    function DoGetppt_dbreast_cancer: boolean;
    function DoGetppt_drequest_compensation_breast_cancer: boolean;

    function DoSaveppt_dbreast_cancer: string;
    function DoSaveppt_drequest_compensation_breast_cancer: string;

    function DoEditppt_dbreast_cancer: string;
    function DoEditppt_drequest_compensation_breast_cancer: string;

    function DoGetSaveppt_dbreast_cancer: boolean;
    function DoGetSaveppt_drequest_compensation_breast_cancer: boolean;

    function DoSaveHeader: string;
    function DoGetSaveHeader: boolean;
  public
    { Public declarations }
    procedure Get;
    procedure GetDefault;
    procedure Save;
    property Prefix: TPrefixUpdate read FPrefix write SetPrefix;
    property CDataSet: TClientDataSet read FCDataSet write SetCDataSet;
    property SocketConnection: TSocketConnection read FSocketConnection write
      SetSocketConnection;
    class function Edit(Prefix: TPrefixUpdate): boolean;
    class function Insert(Prefix: TPrefixUpdate): boolean;
  end;

//var
  //frmBreastCancerFilter: TfrmBreastCancerFilter;

implementation

uses dmMasterUnit, frmPPItemizedUnit;

{$R *.dfm}

class function TfrmBreastCancerFilter.Edit(Prefix: TPrefixUpdate): boolean;
var
  frm: TfrmBreastCancerFilter;
begin
  frm := TfrmBreastCancerFilter.Create(nil);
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

class function TfrmBreastCancerFilter.Insert(Prefix: TPrefixUpdate): boolean;
var
  frm: TfrmBreastCancerFilter;
begin
  frm := TfrmBreastCancerFilter.Create(nil);
  try
    frm.Top := Screen.WorkAreaTop;
    frm.Left := frmPPItemized.Width;
    frm.Height := Screen.WorkAreaHeight;
    frm.SocketConnection := dm_master.socket_conn;
    frm.Prefix := Prefix;
    frm.DoClearAll;
    frm.GetDefault;
    frm.ShowModal;
  finally
    frm.Free;
  end;
end;

procedure TfrmBreastCancerFilter.bCloseClick(Sender: TObject);
begin
  close;
end;

function TfrmBreastCancerFilter.DoSaveHeader: string;
var

  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_hbreast_cancer('+Prefix.PrefixInsertSQL+')values(';
    S := S+Prefix.StringInsertSQL+');';
    result := S;
  finally

  end;
end;

function TfrmBreastCancerFilter.DoGetSaveHeader: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_hbreast_cancer');
end;

procedure TfrmBreastCancerFilter.bSaveClick(Sender: TObject);
begin
  if trim(deVisitDate.Text)='' then
  begin
    ShowMessage('ไม่มีวันที่');
    Exit;
  end;
  if MessageDlg('คุณต้องการบันทึกหรือไม่',
    mtConfirmation, [mbYes, mbCancel], 0)=ID_YES then
  begin
    Prefix.OutVisitDate := deVisitDate.Date;
    Save;
    close;
  end;
end;

procedure TfrmBreastCancerFilter.ClearClick(Sender: TObject);
begin
  DoClear(TWinControl(Sender).Parent);
end;

procedure TfrmBreastCancerFilter.DoClear(Sender: TObject);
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

procedure TfrmBreastCancerFilter.DoClearAll;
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

function TfrmBreastCancerFilter.DoGetSave(F: string): boolean;
begin
  CDataSet.CommandText := F + ' ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
  finally
    CDataSet.Close;
  end;
end;

function TfrmBreastCancerFilter.DoGetSaveppt_dbreast_cancer: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dbreast_cancer');
end;

function TfrmBreastCancerFilter.DoGetSaveppt_drequest_compensation_breast_cancer: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_drequest_compensation_breast_cancer');
end;

function TfrmBreastCancerFilter.DoSaveSQL: TList<string>;
begin

end;

function TfrmBreastCancerFilter.DoUpdateSQL: TList<string>;
begin

end;

procedure TfrmBreastCancerFilter.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  CDataSet.Close;
  CDataSet.Free;
  //Prefix := nil;
  //SocketConnection := nil;
end;

procedure TfrmBreastCancerFilter.FormCreate(Sender: TObject);
begin
  CDataSet := TClientDataSet.Create(self);
  AdvToolPanel1.TabOrder := 1;
  AdvToolPanel2.TabOrder := 2;
end;

procedure TfrmBreastCancerFilter.Get;
begin
  DoClearAll;
  DoGetppt_dbreast_cancer;
  DoGetppt_drequest_compensation_breast_cancer;
end;

procedure TfrmBreastCancerFilter.GetDefault;
begin
  rdRegular.Checked := true;
  ckClients_know.Checked := true;
  rdRequest.Checked := true;
  edCharges.Value := 20;
end;

procedure TfrmBreastCancerFilter.Save;
begin
  if not DoGetSaveHeader then
  begin
    CDataSet.CommandText := DoSaveHeader;
    CDataSet.Execute;
  end;

  if DoGetSaveppt_dbreast_cancer then
    CDataSet.CommandText := DoEditppt_dbreast_cancer
  else
    CDataSet.CommandText := DoSaveppt_dbreast_cancer;
  CDataSet.Execute;

  if DoGetSaveppt_drequest_compensation_breast_cancer then
    CDataSet.CommandText := DoEditppt_drequest_compensation_breast_cancer
  else
    CDataSet.CommandText := DoSaveppt_drequest_compensation_breast_cancer;
  CDataSet.Execute;
end;

procedure TfrmBreastCancerFilter.SetCDataSet(const Value: TClientDataSet);
begin
  FCDataSet := Value;
end;

procedure TfrmBreastCancerFilter.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

procedure TfrmBreastCancerFilter.SetSocketConnection(
  const Value: TSocketConnection);
begin
  FSocketConnection := Value;
  CDataSet.RemoteServer := Value;
  CDataSet.ProviderName := 'dsp_cmd';
end;

function TfrmBreastCancerFilter.DoGetppt_dbreast_cancer: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dbreast_cancer ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdRegular, rdIrregular]);
    GetValue(CDataSet.FieldByName('AText11'), edDetail);
    GetValue(CDataSet.FieldByName('A2'), ckClients_know);
  finally
    CDataSet.Close;
  end;
end;

function TfrmBreastCancerFilter.DoGetppt_drequest_compensation_breast_cancer: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_drequest_compensation_breast_cancer ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdRequest, rdNot_request]);
    GetValue(CDataSet.FieldByName('AText11'), edCharges);
  finally
    CDataSet.Close;
  end;
end;

function TfrmBreastCancerFilter.DoSaveppt_dbreast_cancer: string;
//const
  //insert = 'insert into ppt_dbreast_cancer($#$#$, A1, AText11, A2)values(';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_dbreast_cancer('+
      Prefix.PrefixInsertSQL+', A1, AText11, A2)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + RadioBox([rdRegular, rdIrregular]);
    S := S + TextBox(edDetail);
    S := S + CheckBox(ckClients_know, ');');
    result := S;
  finally

  end;
end;

function TfrmBreastCancerFilter.DoSaveppt_drequest_compensation_breast_cancer: string;
//const
//  insert = 'insert into ppt_drequest_compensation_breast_cancer ' +
//    '($#$#$, A1, AText11)values(';
var
  //SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_drequest_compensation_breast_cancer('+
      Prefix.PrefixInsertSQL+', A1, AText11)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + RadioBox([rdRequest, rdNot_request]);
    S := S + TextBox(edCharges, ');');
    result := S;
  finally

  end;
end;

function TfrmBreastCancerFilter.DoEditppt_dbreast_cancer: string;
const
  Update = 'update ppt_dbreast_cancer set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'update ppt_dbreast_cancer set ';
    S := S + RadioBox('A1', [rdRegular, rdIrregular]);
    S := S + TextBox('AText11', edDetail);
    S := S + CheckBox('A2', ckClients_know, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

function TfrmBreastCancerFilter.DoEditppt_drequest_compensation_breast_cancer: string;
const
  Update = 'update ppt_drequest_compensation_breast_cancer set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'update ppt_drequest_compensation_breast_cancer set ';
    S := S + RadioBox('A1', [rdRequest, rdNot_request]);
    S := S + TextBox('AText11', edCharges, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

end.
