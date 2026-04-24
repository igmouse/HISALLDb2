unit framePracticeBirthUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, AdvEdit, AdvGlowButton, AdvOfficeButtons, ExtCtrls,
  ToolPanels, HISScrollBox, AdvMoneyEdit, AdvGlassButton, PrefixUpdateUnit,
  SConnect, DBClient, Generics.Collections, CommonKHS2;

type
  TframePracticeBirth = class(TFrame)
    sbMain: THISScrollBox;
    AdvToolPanel2: TAdvToolPanel;
    AdvToolPanel1: TAdvToolPanel;
    ckContraceptive_pills: TAdvOfficeCheckBox;
    ckInjection: TAdvOfficeCheckBox;
    ckIUD: TAdvOfficeCheckBox;
    ckNorplant: TAdvOfficeCheckBox;
    ckFemale_sterilization: TAdvOfficeCheckBox;
    Label90: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    rdNot_request: TAdvOfficeRadioButton;
    rdRequest: TAdvOfficeRadioButton;
    edCharges: TAdvMoneyEdit;
    AdvGlassButton2: TAdvGlassButton;
    AdvGlassButton1: TAdvGlassButton;
    procedure ClearClick(Sender: TObject);
  private
    FCDataSet: TClientDataSet;
    FPrefix: TPrefixUpdate;
    FSocketConnection: TSocketConnection;
    { Private declarations }
    function DoGetSave(F: string): boolean;
    procedure DoClear(Sender: TObject);
    procedure DoClearAll;
    function DoSaveSQL: TList<string>; virtual;
    function DoUpdateSQL: TList<string>; virtual;
    procedure SetCDataSet(const Value: TClientDataSet);
    procedure SetPrefix(const Value: TPrefixUpdate);
    procedure SetSocketConnection(const Value: TSocketConnection);

    function DoGetppt_practice_birth_control: boolean;
    function DoGetppt_request_compensation_practice_birth_control: boolean;

    function DoSaveppt_practice_birth_control: string;
    function DoSaveppt_request_compensation_practice_birth_control: string;

    function DoEditppt_practice_birth_control: string;
    function DoEditppt_request_compensation_practice_birth_control: string;

    function DoGetSaveppt_practice_birth_control: boolean;
    function DoGetSaveppt_request_compensation_practice_birth_control: boolean;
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

{ TframePracticeBirth }

procedure TframePracticeBirth.ClearClick(Sender: TObject);
begin
  DoClear(TWinControl(Sender).Parent);
end;

constructor TframePracticeBirth.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  //Prefix := TPrefixUpdate.Create;
  CDataSet := TClientDataSet.Create(AOwner);
  //AdvX1.TabOrder := 0;
  AdvToolPanel1.TabOrder := 1;
  AdvToolPanel2.TabOrder := 2;
end;

destructor TframePracticeBirth.Destroy;
begin
  Prefix := nil;
  CDataSet.Close;
  CDataSet.Free;
  SocketConnection := nil;
  inherited;
end;

procedure TframePracticeBirth.DoClear(Sender: TObject);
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

procedure TframePracticeBirth.DoClearAll;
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

function TframePracticeBirth.DoGetSave(F: string): boolean;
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

function TframePracticeBirth.DoGetSaveppt_practice_birth_control: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_practice_birth_control');
end;

function TframePracticeBirth.DoGetSaveppt_request_compensation_practice_birth_control: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_request_compensation_practice_birth_control');
end;

function TframePracticeBirth.DoSaveSQL: TList<string>;
begin

end;

function TframePracticeBirth.DoUpdateSQL: TList<string>;
begin

end;

procedure TframePracticeBirth.Get;
begin
  DoClearAll;
  DoGetppt_practice_birth_control;
  DoGetppt_request_compensation_practice_birth_control;
end;

procedure TframePracticeBirth.Save;
begin
  if DoGetSaveppt_practice_birth_control then
    CDataSet.CommandText := DoEditppt_practice_birth_control
  else
    CDataSet.CommandText := DoSaveppt_practice_birth_control;
  CDataSet.Execute;

  if DoGetSaveppt_request_compensation_practice_birth_control then
    CDataSet.CommandText := DoEditppt_request_compensation_practice_birth_control
  else
    CDataSet.CommandText := DoSaveppt_request_compensation_practice_birth_control;
  CDataSet.Execute;
end;

procedure TframePracticeBirth.SetCDataSet(const Value: TClientDataSet);
begin
  FCDataSet := Value;
end;

procedure TframePracticeBirth.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

procedure TframePracticeBirth.SetSocketConnection(
  const Value: TSocketConnection);
begin
  FSocketConnection := Value;
  CDataSet.RemoteServer := Value;
  CDataSet.ProviderName := 'dsp_cmd';
end;

function TframePracticeBirth.DoGetppt_practice_birth_control: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_practice_birth_control ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckContraceptive_pills);
    GetValue(CDataSet.FieldByName('A2'), ckInjection);
    GetValue(CDataSet.FieldByName('A3'), ckIUD);
    GetValue(CDataSet.FieldByName('A4'), ckNorplant);
    GetValue(CDataSet.FieldByName('A5'), ckFemale_sterilization);
  finally
    CDataSet.Close;
  end;
end;

function TframePracticeBirth.DoGetppt_request_compensation_practice_birth_control: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_request_compensation_practice_birth_control ' + Prefix.PrefixUpdateSQL;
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

function TframePracticeBirth.DoSaveppt_practice_birth_control: string;
const
  insert = 'insert into ppt_practice_birth_control($#$#$, A1, A2, A3, A4, A5)values(';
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
    SB.Append(CheckBox(ckContraceptive_pills));
    SB.Append(CheckBox(ckInjection));
    SB.Append(CheckBox(ckIUD));
    SB.Append(CheckBox(ckNorplant));
    SB.Append(CheckBox(ckFemale_sterilization, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TframePracticeBirth.DoSaveppt_request_compensation_practice_birth_control: string;
const
  insert = 'insert into ppt_request_compensation_practice_birth_control ' +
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

function TframePracticeBirth.DoEditppt_practice_birth_control: string;
const
  Update = 'update ppt_practice_birth_control set $#$#$ ';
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
    SB1.Append(CheckBox('A1', ckContraceptive_pills));
    SB1.Append(CheckBox('A2', ckInjection));
    SB1.Append(CheckBox('A3', ckIUD));
    SB1.Append(CheckBox('A4', ckNorplant));
    SB1.Append(CheckBox('A5', ckFemale_sterilization, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TframePracticeBirth.DoEditppt_request_compensation_practice_birth_control: string;
const
  Update = 'update ppt_request_compensation_practice_birth_control set $#$#$ ';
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
