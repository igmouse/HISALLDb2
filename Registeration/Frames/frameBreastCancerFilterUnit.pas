unit frameBreastCancerFilterUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, HISScrollBox, StdCtrls, AdvEdit, AdvMoneyEdit, AdvGlassButton,
  AdvOfficeButtons, ExtCtrls, ToolPanels, Generics.Collections, CommonKHS2,
  PrefixUpdateUnit, SConnect, DBClient;

type
  TframeBreastCancerFilter = class(TFrame)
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

    function DoGetppt_breast_cancer: boolean;
    function DoGetppt_request_compensation_breast_cancer: boolean;

    function DoSaveppt_breast_cancer: string;
    function DoSaveppt_request_compensation_breast_cancer: string;

    function DoEditppt_breast_cancer: string;
    function DoEditppt_request_compensation_breast_cancer: string;

    function DoGetSaveppt_breast_cancer: boolean;
    function DoGetSaveppt_request_compensation_breast_cancer: boolean;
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

procedure TframeBreastCancerFilter.ClearClick(Sender: TObject);
begin
  DoClear(TWinControl(Sender).Parent);
end;

constructor TframeBreastCancerFilter.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  CDataSet := TClientDataSet.Create(AOwner);
  AdvToolPanel1.TabOrder := 1;
  AdvToolPanel2.TabOrder := 2;
end;

destructor TframeBreastCancerFilter.Destroy;
begin
  Prefix := nil;
  CDataSet.Close;
  CDataSet.Free;
  SocketConnection := nil;
  inherited;
end;

procedure TframeBreastCancerFilter.DoClear(Sender: TObject);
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

procedure TframeBreastCancerFilter.DoClearAll;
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

function TframeBreastCancerFilter.DoGetSave(F: string): boolean;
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

function TframeBreastCancerFilter.DoGetSaveppt_breast_cancer: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_breast_cancer');
end;

function TframeBreastCancerFilter.DoGetSaveppt_request_compensation_breast_cancer: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_request_compensation_breast_cancer');
end;

function TframeBreastCancerFilter.DoSaveSQL: TList<string>;
begin

end;

function TframeBreastCancerFilter.DoUpdateSQL: TList<string>;
begin

end;

procedure TframeBreastCancerFilter.Get;
begin
  DoClearAll;
  DoGetppt_breast_cancer;
  DoGetppt_request_compensation_breast_cancer;
end;

procedure TframeBreastCancerFilter.Save;
begin
  if DoGetSaveppt_breast_cancer then
    CDataSet.CommandText := DoEditppt_breast_cancer
  else
    CDataSet.CommandText := DoSaveppt_breast_cancer;
  CDataSet.Execute;

  if DoGetSaveppt_request_compensation_breast_cancer then
    CDataSet.CommandText := DoEditppt_request_compensation_breast_cancer
  else
    CDataSet.CommandText := DoSaveppt_request_compensation_breast_cancer;
  CDataSet.Execute;
end;

procedure TframeBreastCancerFilter.SetCDataSet(const Value: TClientDataSet);
begin
  FCDataSet := Value;
end;

procedure TframeBreastCancerFilter.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

procedure TframeBreastCancerFilter.SetSocketConnection(
  const Value: TSocketConnection);
begin
  FSocketConnection := Value;
  CDataSet.RemoteServer := Value;
  CDataSet.ProviderName := 'dsp_cmd';
end;

function TframeBreastCancerFilter.DoGetppt_breast_cancer: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_breast_cancer ' + Prefix.PrefixUpdateSQL;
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

function TframeBreastCancerFilter.DoGetppt_request_compensation_breast_cancer: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_request_compensation_breast_cancer ' + Prefix.PrefixUpdateSQL;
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

function TframeBreastCancerFilter.DoSaveppt_breast_cancer: string;
const
  insert = 'insert into ppt_breast_cancer($#$#$, A1, AText11, A2)values(';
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
    SB.Append(RadioBox([rdRegular, rdIrregular]));
    SB.Append(TextBox(edDetail));
    SB.Append(CheckBox(ckClients_know, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TframeBreastCancerFilter.DoSaveppt_request_compensation_breast_cancer: string;
const
  insert = 'insert into ppt_request_compensation_breast_cancer ' +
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

function TframeBreastCancerFilter.DoEditppt_breast_cancer: string;
const
  Update = 'update ppt_breast_cancer set $#$#$ ';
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
    SB1.Append(RadioBox('A1', [rdRegular, rdIrregular]));
    SB1.Append(TextBox('AText11', edDetail));
    SB1.Append(CheckBox('A2', ckClients_know, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TframeBreastCancerFilter.DoEditppt_request_compensation_breast_cancer: string;
const
  Update = 'update ppt_request_compensation_breast_cancer set $#$#$ ';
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
