unit frameCompensationDespressionUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, HISScrollBox, AdvOfficeButtons, StdCtrls, AdvEdit, AdvMoneyEdit,
  AdvGlassButton, ExtCtrls, ToolPanels, Generics.Collections, CommonKHS2,
  PrefixUpdateUnit, SConnect, DBClient, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  Menus, cxButtons, cxPC;

type
  TframeCompensationDespression = class(TFrame)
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
    AdvToolPanel1: TAdvToolPanel;
    Label1: TLabel;
    Label2: TLabel;
    ckCancer: TAdvOfficeCheckBox;
    ckDiabetes: TAdvOfficeCheckBox;
    ckHeart: TAdvOfficeCheckBox;
    ckStroke: TAdvOfficeCheckBox;
    ckRenal_failure: TAdvOfficeCheckBox;
    edDepressionCount: TAdvMoneyEdit;
    AdvGlassButton1: TAdvGlassButton;
    AdvGlassButton2: TAdvGlassButton;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label6: TLabel;
    bSave: TcxButton;
    deVisitDate: TcxDateEdit;
    bClose: TcxButton;
    procedure ClearClick(Sender: TObject);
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

    function DoGetppt_depression_filter: boolean;
    function DoGetppt_request_compensation_depression: boolean;

    function DoSaveppt_depression_filter: string;
    function DoSaveppt_request_compensation_depression: string;

    function DoEditppt_depression_filter: string;
    function DoEditppt_request_compensation_depression: string;

    function DoGetSaveppt_depression_filter: boolean;
    function DoGetSaveppt_request_compensation_depression: boolean;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Get;
    procedure Save;
    property Prefix: TPrefixUpdate read FPrefix write SetPrefix;
    property CDataSet: TClientDataSet read FCDataSet write SetCDataSet;
    property SocketConnection: TSocketConnection read FSocketConnection write
      SetSocketConnection;
  end;

implementation

{$R *.dfm}

procedure TframeCompensationDespression.ClearClick(Sender: TObject);
begin
  DoClear(TWinControl(Sender).Parent);
end;

constructor TframeCompensationDespression.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  CDataSet := TClientDataSet.Create(AOwner);
  AdvToolPanel1.TabOrder := 1;
  AdvToolPanel2.TabOrder := 2;
  AdvToolPanel3.TabOrder := 3;
end;

destructor TframeCompensationDespression.Destroy;
begin
  Prefix := nil;
  CDataSet.Close;
  CDataSet.Free;
  SocketConnection := nil;
  inherited;
end;

procedure TframeCompensationDespression.DoClear(Sender: TObject);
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

procedure TframeCompensationDespression.DoClearAll;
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

function TframeCompensationDespression.DoGetSave(F: string): boolean;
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

function TframeCompensationDespression.DoGetSaveppt_depression_filter: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_depression_filter');
end;

function TframeCompensationDespression.DoGetSaveppt_request_compensation_depression: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_request_compensation_depression');
end;

function TframeCompensationDespression.DoSaveSQL: TList<string>;
begin

end;

function TframeCompensationDespression.DoUpdateSQL: TList<string>;
begin

end;

procedure TframeCompensationDespression.Get;
begin
  DoClearAll;
  DoGetppt_depression_filter;
  DoGetppt_request_compensation_depression;
end;

procedure TframeCompensationDespression.Save;
begin
  if DoGetSaveppt_depression_filter then
    CDataSet.CommandText := DoEditppt_depression_filter
  else
    CDataSet.CommandText := DoSaveppt_depression_filter;
  CDataSet.Execute;

  if DoGetSaveppt_request_compensation_depression then
    CDataSet.CommandText := DoEditppt_request_compensation_depression
  else
    CDataSet.CommandText := DoSaveppt_request_compensation_depression;
  CDataSet.Execute;
end;

procedure TframeCompensationDespression.SetCDataSet(const Value: TClientDataSet);
begin
  FCDataSet := Value;
end;

procedure TframeCompensationDespression.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

procedure TframeCompensationDespression.SetSocketConnection(
  const Value: TSocketConnection);
begin
  FSocketConnection := Value;
  CDataSet.RemoteServer := Value;
  CDataSet.ProviderName := 'dsp_cmd';
end;

function TframeCompensationDespression.DoGetppt_depression_filter: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_depression_filter ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('AText1'), edDepressionCount);
    GetValue(CDataSet.FieldByName('A2'), ckCancer);
    GetValue(CDataSet.FieldByName('A3'), ckDiabetes);
    GetValue(CDataSet.FieldByName('A4'), ckHeart);
    GetValue(CDataSet.FieldByName('A5'), ckStroke);
    GetValue(CDataSet.FieldByName('A6'), ckRenal_failure);
    GetValue(CDataSet.FieldByName('A7'), ckPsychoeducation);
  finally
    CDataSet.Close;
  end;
end;

function TframeCompensationDespression.DoGetppt_request_compensation_depression: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_request_compensation_depression ' + Prefix.PrefixUpdateSQL;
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

function TframeCompensationDespression.DoSaveppt_depression_filter: string;
const
  insert = 'insert into ppt_depression_filter($#$#$, AText1, A2, A3, A4, A5, A6, A7)values(';
var
  SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    SB := TStringBuilder.Create;
    SB.Append(insert);
    SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    SB.Append(Prefix.StringInsertSQL + ', ');
    SB.Append(TextBox(edDepressionCount));
    SB.Append(CheckBox(ckCancer));
    SB.Append(CheckBox(ckDiabetes));
    SB.Append(CheckBox(ckHeart));
    SB.Append(CheckBox(ckStroke));
    SB.Append(CheckBox(ckRenal_failure));
    SB.Append(CheckBox(ckPsychoeducation, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TframeCompensationDespression.DoSaveppt_request_compensation_depression: string;
const
  insert = 'insert into ppt_request_compensation_depression ' +
    '($#$#$, A1, AText11)values(';
var
  SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    SB := TStringBuilder.Create;
    SB.Append(insert);
    SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    SB.Append(Prefix.StringInsertSQL + ', ');
    SB.Append(RadioBox([rdRequest, rdNot_request]));
    SB.Append(TextBox(edCharges, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TframeCompensationDespression.DoEditppt_depression_filter: string;
const
  Update = 'update ppt_depression_filter set $#$#$ ';
var
  SB, SB1: TStringBuilder;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    SB := TStringBuilder.Create;
    SB1 := TStringBuilder.Create;
    SB.Append(Update);
    SB.Append(TextBox('AText1', edDepressionCount));
    SB.Append(CheckBox('A2', ckCancer));
    SB.Append(CheckBox('A3', ckDiabetes));
    SB.Append(CheckBox('A4', ckHeart));
    SB.Append(CheckBox('A5', ckStroke));
    SB.Append(CheckBox('A6', ckRenal_failure));
    SB.Append(CheckBox('A7', ckPsychoeducation, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TframeCompensationDespression.DoEditppt_request_compensation_depression: string;
const
  Update = 'update ppt_request_compensation_depression set $#$#$ ';
var
  SB, SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    SB := TStringBuilder.Create;
    SB1 := TStringBuilder.Create;
    SB.Append(Update);
    SB1.Append(RadioBox('A1', [rdRequest, rdNot_request]));
    SB1.Append(TextBox('AText11', edCharges, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;


end.
