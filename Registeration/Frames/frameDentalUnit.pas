unit frameDentalUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, HISScrollBox, AdvGlowButton, AdvOfficeButtons, StdCtrls, AdvEdit,
  ExtCtrls, ToolPanels, AdvMoneyEdit, AdvGlassButton, CommonKHS2,
  Generics.Collections, SConnect, DBClient, PrefixUpdateUnit;

type
  TframeDental = class(TFrame)
    sbMain: THISScrollBox;
    Adv2: TAdvToolPanel;
    ckCheck: TAdvOfficeCheckBox;
    ckAdvice_dental: TAdvOfficeCheckBox;
    Adv3: TAdvToolPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    Label14: TLabel;
    rdNo_tooth_decay: TAdvOfficeRadioButton;
    rdTooth_decay: TAdvOfficeRadioButton;
    edNumber_tooth: TAdvMoneyEdit;
    ckCaries: TAdvOfficeCheckBox;
    ckEmpty: TAdvOfficeCheckBox;
    ckFill_teeth: TAdvOfficeCheckBox;
    edEndodontics_number: TAdvMoneyEdit;
    edExtract_tooth_number: TAdvMoneyEdit;
    ckEndodontics: TAdvOfficeCheckBox;
    ckExtract_tooth: TAdvOfficeCheckBox;
    ckDenture: TAdvOfficeCheckBox;
    edDenture_number: TAdvMoneyEdit;
    edckIngrown_tooth_number: TAdvMoneyEdit;
    ckIngrown_tooth: TAdvOfficeCheckBox;
    Adv4: TAdvToolPanel;
    Label17: TLabel;
    Label20: TLabel;
    rdNormal_gums: TAdvOfficeRadioButton;
    rdGingivitis: TAdvOfficeRadioButton;
    edOther_check: TAdvEdit;
    ckSaliva_stones: TAdvOfficeCheckBox;
    ckScraping_stone_saliva: TAdvOfficeCheckBox;
    ckWhittle_root: TAdvOfficeCheckBox;
    ckPeriodontal_inflammation: TAdvOfficeCheckBox;
    ckOther_check: TAdvOfficeCheckBox;
    edOther_Treat: TAdvEdit;
    ckOther_Treat: TAdvOfficeCheckBox;
    Adv5: TAdvToolPanel;
    rdCare_unit: TAdvOfficeRadioButton;
    rdOther_services: TAdvOfficeRadioButton;
    Adv6: TAdvToolPanel;
    ckScrape_plaque_and_clean: TAdvOfficeCheckBox;
    Adv7: TAdvToolPanel;
    Label90: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    rdNot_request: TAdvOfficeRadioButton;
    rdRequest: TAdvOfficeRadioButton;
    AdvGlassButton13: TAdvGlassButton;
    edCharges: TAdvMoneyEdit;
    AdvGlassButton1: TAdvGlassButton;
    AdvGlassButton3: TAdvGlassButton;
    AdvGlassButton4: TAdvGlassButton;
    AdvGlassButton5: TAdvGlassButton;
    AdvGlassButton6: TAdvGlassButton;
    edFill_teeth_number: TAdvMoneyEdit;
    Label3: TLabel;
    AdvToolPanel1: TAdvToolPanel;
    Label2: TLabel;
    edLicense_number: TAdvEdit;
    AdvGlassButton2: TAdvGlassButton;
    procedure DoClear(Sender: TObject);
    procedure DoClearAll;
    function DoSaveSQL: TList<string>; virtual;
    function DoUpdateSQL: TList<string>; virtual;
    procedure ClearClick(Sender: TObject);
  private
    FCDataSet: TClientDataSet;
    FPrefix: TPrefixUpdate;
    FSocketConnection: TSocketConnection;
    procedure SetCDataSet(const Value: TClientDataSet);
    procedure SetPrefix(const Value: TPrefixUpdate);
    procedure SetSocketConnection(const Value: TSocketConnection);
    function DoGetppt_licent_no: boolean;
    function DoGetppt_dental_knowledge: boolean;
    function DoGetppt_dental_condition: boolean;
    function DoGetppt_periodontal_condition: boolean;
    function DoGetppt_scrape_plaque_pregnancy_patient: boolean;
    function DoGetppt_scrape_plaque_pregnancy_activity: boolean;
    function DoGetppt_request_compensation_dental: boolean;

    function DoSaveppt_licent_no: string;
    function DoSaveppt_dental_knowledge: string;
    function DoSaveppt_dental_condition: string;
    function DoSaveppt_periodontal_condition: string;
    function DoSaveppt_scrape_plaque_pregnancy_patient: string;
    function DoSaveppt_scrape_plaque_pregnancy_activity: string;
    function DoSaveppt_request_compensation_dental: string;

    function DoEditppt_licent_no: string;
    function DoEditppt_dental_knowledge: string;
    function DoEditppt_dental_condition: string;
    function DoEditppt_periodontal_condition: string;
    function DoEditppt_scrape_plaque_pregnancy_patient: string;
    function DoEditppt_scrape_plaque_pregnancy_activity: string;
    function DoEditppt_request_compensation_dental: string;

    function DoGetSaveppt_licent_no: boolean;
    function DoGetSaveppt_dental_knowledge: boolean;
    function DoGetSaveppt_dental_condition: boolean;
    function DoGetSaveppt_periodontal_condition: boolean;
    function DoGetSaveppt_scrape_plaque_pregnancy_patient: boolean;
    function DoGetSaveppt_scrape_plaque_pregnancy_activity: boolean;
    function DoGetSaveppt_request_compensation_dental: boolean;

    function DoGetSave(F: string): boolean;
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

procedure TframeDental.ClearClick(Sender: TObject);
begin
  DoClear(TWinControl(Sender).Parent);
end;

constructor TframeDental.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  //Prefix := TPrefixUpdate.Create;
  CDataSet := TClientDataSet.Create(AOwner);
  //AdvX1.TabOrder := 0;
  Adv2.TabOrder := 1;
  Adv3.TabOrder := 2;
  Adv4.TabOrder := 3;
  Adv5.TabOrder := 4;
  Adv6.TabOrder := 5;
  Adv7.TabOrder := 6;
end;

destructor TframeDental.Destroy;
begin
  //Prefix.Free;
  Prefix := nil;
  CDataSet.Close;
  CDataSet.Free;
  SocketConnection := nil;
  inherited;
end;

procedure TframeDental.DoClear(Sender: TObject);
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

procedure TframeDental.DoClearAll;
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

function TframeDental.DoEditppt_dental_condition: string;
const
  Update = 'update ppt_dental_condition set $#$#$ ';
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
    // A1, A2, A3, A4, A5, AText51, A6, AText61, A7, AText71, A8, AText81, A9, AText91
    SB1.Append(RadioBox('A1', [rdNo_tooth_decay, rdTooth_decay]));
    SB1.Append(TextBox('AText11', edNumber_tooth));
    SB1.Append(CheckBox('A3', ckCaries));
    SB1.Append(CheckBox('A4', ckEmpty));
    SB1.Append(CheckBox('A5', ckFill_teeth));
    SB1.Append(TextBox('AText51', edFill_teeth_number));
    SB1.Append(CheckBox('A6', ckExtract_tooth));
    SB1.Append(TextBox('AText61', edExtract_tooth_number));
    SB1.Append(CheckBox('A7', ckEndodontics));
    SB1.Append(TextBox('AText71', edEndodontics_number));
    SB1.Append(CheckBox('A8', ckIngrown_tooth));
    SB1.Append(TextBox('AText81', edckIngrown_tooth_number));
    SB1.Append(CheckBox('A9', ckDenture));
    SB1.Append(TextBox('AText91', edDenture_number, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TframeDental.DoEditppt_dental_knowledge: string;
const
  Update = 'update ppt_dental_knowledge set $#$#$ ';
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
    SB1.Append(CheckBox('A1', ckCheck));
    SB1.Append(CheckBox('A2', ckAdvice_dental, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TframeDental.DoEditppt_licent_no: string;
const
  Update = 'update ppt_licent_no set $#$#$ ';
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
    SB1.Append(TextBox('AText1', edLicense_number, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TframeDental.DoEditppt_periodontal_condition: string;
const
  Update = 'update ppt_periodontal_condition set $#$#$ ';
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
    // A1, A2, A3, A4, AText41, A5, A6, A7, AText71
    SB1.Append(RadioBox('A1', [rdNormal_gums, rdGingivitis]));
    SB1.Append(CheckBox('A2', ckSaliva_stones));
    SB1.Append(CheckBox('A3', ckPeriodontal_inflammation));
    SB1.Append(CheckBox('A4', ckOther_check));
    SB1.Append(TextBox('AText41', edOther_check));
    SB1.Append(CheckBox('A5', ckScraping_stone_saliva));
    SB1.Append(CheckBox('A6', ckWhittle_root));
    SB1.Append(CheckBox('A7', ckOther_Treat));
    SB1.Append(TextBox('AText71', edOther_Treat, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TframeDental.DoEditppt_request_compensation_dental: string;
const
  Update = 'update ppt_request_compensation_dental set $#$#$ ';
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

function TframeDental.DoEditppt_scrape_plaque_pregnancy_activity: string;
const
  Update = 'update ppt_scrape_plaque_pregnancy_activity set $#$#$ ';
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
    SB1.Append(CheckBox('A1', ckScrape_plaque_and_clean, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TframeDental.DoEditppt_scrape_plaque_pregnancy_patient: string;
const
  Update = 'update ppt_scrape_plaque_pregnancy_patient set $#$#$ ';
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
    SB1.Append(RadioBox('A1', [rdCare_unit, rdOther_services], ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TframeDental.DoGetppt_dental_condition: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dental_condition ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdNo_tooth_decay, rdTooth_decay]);
    GetValue(CDataSet.FieldByName('AText11'), edNumber_tooth);
    GetValue(CDataSet.FieldByName('A3'), ckCaries);
    GetValue(CDataSet.FieldByName('A4'), ckEmpty);
    GetValue(CDataSet.FieldByName('A5'), ckFill_teeth);
    GetValue(CDataSet.FieldByName('AText51'), edFill_teeth_number);
    GetValue(CDataSet.FieldByName('A6'), ckExtract_tooth);
    GetValue(CDataSet.FieldByName('AText61'), edExtract_tooth_number);
    GetValue(CDataSet.FieldByName('A7'), ckEndodontics);
    GetValue(CDataSet.FieldByName('AText71'), edEndodontics_number);
    GetValue(CDataSet.FieldByName('A8'), ckIngrown_tooth);
    GetValue(CDataSet.FieldByName('AText81'), edckIngrown_tooth_number);
    GetValue(CDataSet.FieldByName('A9'), ckDenture);
    GetValue(CDataSet.FieldByName('AText91'), edDenture_number);
  finally
    CDataSet.Close;
  end;
end;

function TframeDental.DoGetppt_dental_knowledge: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dental_knowledge ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckCheck);
    GetValue(CDataSet.FieldByName('A2'), ckAdvice_dental);
  finally
    CDataSet.Close;
  end;
end;

function TframeDental.DoGetppt_licent_no: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_licent_no ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('AText1'), edLicense_number);
  finally
    CDataSet.Close;
  end;
end;

function TframeDental.DoGetppt_periodontal_condition: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_periodontal_condition ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdNormal_gums, rdGingivitis]);
    GetValue(CDataSet.FieldByName('A2'), ckSaliva_stones);
    GetValue(CDataSet.FieldByName('A3'), ckPeriodontal_inflammation);
    GetValue(CDataSet.FieldByName('A4'), ckOther_check);
    GetValue(CDataSet.FieldByName('AText41'), edOther_check);
    GetValue(CDataSet.FieldByName('A5'), ckScraping_stone_saliva);
    GetValue(CDataSet.FieldByName('A6'), ckWhittle_root);
    GetValue(CDataSet.FieldByName('A7'), ckOther_Treat);
    GetValue(CDataSet.FieldByName('AText71'), edOther_Treat);
  finally
    CDataSet.Close;
  end;

end;

function TframeDental.DoGetppt_request_compensation_dental: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_request_compensation_dental ' + Prefix.PrefixUpdateSQL;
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

function TframeDental.DoGetppt_scrape_plaque_pregnancy_activity: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_scrape_plaque_pregnancy_activity ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckScrape_plaque_and_clean);
  finally
    CDataSet.Close;
  end;
end;

function TframeDental.DoGetppt_scrape_plaque_pregnancy_patient: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_scrape_plaque_pregnancy_patient ' +
    Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdCare_unit, rdOther_services]);
  finally
    CDataSet.Close;
  end;
end;

function TframeDental.DoGetSave(F: string): boolean;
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

function TframeDental.DoGetSaveppt_dental_condition: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dental_condition');
end;

function TframeDental.DoGetSaveppt_dental_knowledge: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dental_knowledge');
end;

function TframeDental.DoGetSaveppt_licent_no: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_licent_no');
end;

function TframeDental.DoGetSaveppt_periodontal_condition: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_periodontal_condition');
end;

function TframeDental.DoGetSaveppt_request_compensation_dental
  : boolean;
begin
  result := DoGetSave('select OP_HN from ppt_request_compensation_dental');
end;

function TframeDental.DoGetSaveppt_scrape_plaque_pregnancy_activity
  : boolean;
begin
  result := DoGetSave('select OP_HN from ppt_scrape_plaque_pregnancy_activity');
end;

function TframeDental.DoGetSaveppt_scrape_plaque_pregnancy_patient
  : boolean;
begin
  result := DoGetSave('select OP_HN from ppt_scrape_plaque_pregnancy_patient');
end;

function TframeDental.DoSaveppt_dental_condition: string;
const
  insert =
    'insert into ppt_dental_condition($#$#$, A1, AText11, A3, A4, A5, AText51, A6, AText61, A7, AText71, A8, AText81, A9, AText91)values(';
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
    SB.Append(RadioBox([rdNo_tooth_decay, rdTooth_decay]));
    SB.Append(TextBox(edNumber_tooth));
    SB.Append(CheckBox(ckCaries));
    SB.Append(CheckBox(ckEmpty));
    SB.Append(CheckBox(ckFill_teeth));
    SB.Append(TextBox(edFill_teeth_number));
    SB.Append(CheckBox(ckExtract_tooth));
    SB.Append(TextBox(edExtract_tooth_number));
    SB.Append(CheckBox(ckEndodontics));
    SB.Append(TextBox(edEndodontics_number));
    SB.Append(CheckBox(ckIngrown_tooth));
    SB.Append(TextBox(edckIngrown_tooth_number));
    SB.Append(CheckBox(ckDenture));
    SB.Append(TextBox(edDenture_number, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TframeDental.DoSaveppt_dental_knowledge: string;
const
  insert = 'insert into ppt_dental_knowledge($#$#$, A1, A2)values(';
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
    SB.Append(CheckBox(ckCheck));
    SB.Append(CheckBox(ckAdvice_dental, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TframeDental.DoSaveppt_licent_no: string;
const
  insert = 'insert into ppt_licent_no($#$#$, AText1)values(';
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
    SB.Append(TextBox(edLicense_number, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TframeDental.DoSaveppt_periodontal_condition: string;
const
  insert =
    'insert into ppt_periodontal_condition($#$#$, A1, A2, A3, A4, AText41, A5, A6, A7, AText71)values(';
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
    SB.Append(RadioBox([rdNormal_gums, rdGingivitis]));
    SB.Append(CheckBox(ckSaliva_stones));
    SB.Append(CheckBox(ckPeriodontal_inflammation));
    SB.Append(CheckBox(ckOther_check));
    SB.Append(TextBox(edOther_check));
    SB.Append(CheckBox(ckScraping_stone_saliva));
    SB.Append(CheckBox(ckWhittle_root));
    SB.Append(CheckBox(ckOther_Treat));
    SB.Append(TextBox(edOther_Treat, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TframeDental.DoSaveppt_request_compensation_dental
  : string;
const
  insert = 'insert into ppt_request_compensation_dental ' +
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

function TframeDental.DoSaveppt_scrape_plaque_pregnancy_activity
  : string;
const
  insert = 'insert into ppt_scrape_plaque_pregnancy_activity ' +
    '($#$#$, A1)values(';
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
    SB.Append(CheckBox(ckScrape_plaque_and_clean, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TframeDental.DoSaveppt_scrape_plaque_pregnancy_patient
  : string;
const
  insert = 'insert into ppt_scrape_plaque_pregnancy_patient ' +
    '($#$#$, A1)values(';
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
    SB.Append(RadioBox([rdNormal_gums, rdGingivitis], ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TframeDental.DoSaveSQL: TList<string>;
var
  S: string;
  i: integer;
begin
  result := TList<string>.Create;
  try
    result.Add(DoSaveppt_licent_no);
    result.Add(DoSaveppt_dental_knowledge);
    result.Add(DoSaveppt_dental_condition);
    result.Add(DoSaveppt_periodontal_condition);
    result.Add(DoSaveppt_scrape_plaque_pregnancy_patient);
    result.Add(DoSaveppt_scrape_plaque_pregnancy_activity);
    result.Add(DoSaveppt_request_compensation_dental);
  finally
  end;
end;

function TframeDental.DoUpdateSQL: TList<string>;
var
  S: string;
  i: integer;
begin
  result := TList<string>.Create;
  try
    result.Add(DoEditppt_licent_no);
    result.Add(DoEditppt_dental_knowledge);
    result.Add(DoEditppt_dental_condition);
    result.Add(DoEditppt_periodontal_condition);
    result.Add(DoEditppt_scrape_plaque_pregnancy_patient);
    result.Add(DoEditppt_scrape_plaque_pregnancy_activity);
    result.Add(DoEditppt_request_compensation_dental);
  finally
  end;
end;

procedure TframeDental.Get;
begin
  DoClearAll;
  DoGetppt_licent_no;
  DoGetppt_dental_knowledge;
  DoGetppt_dental_condition;
  DoGetppt_periodontal_condition;
  DoGetppt_scrape_plaque_pregnancy_patient;
  DoGetppt_scrape_plaque_pregnancy_activity;
  DoGetppt_request_compensation_dental;
end;

procedure TframeDental.Save;
begin
  if DoGetSaveppt_licent_no then
    CDataSet.CommandText := DoEditppt_licent_no
  else
    CDataSet.CommandText := DoSaveppt_licent_no;
  CDataSet.Execute;

  if DoGetSaveppt_dental_knowledge then
    CDataSet.CommandText := DoEditppt_dental_knowledge
  else
    CDataSet.CommandText := DoSaveppt_dental_knowledge;
  CDataSet.Execute;

  if DoGetSaveppt_dental_condition then
    CDataSet.CommandText := DoEditppt_dental_condition
  else
    CDataSet.CommandText := DoSaveppt_dental_condition;
  CDataSet.Execute;

  if DoGetSaveppt_periodontal_condition then
    CDataSet.CommandText := DoEditppt_periodontal_condition
  else
    CDataSet.CommandText := DoSaveppt_periodontal_condition;
  CDataSet.Execute;

  if DoGetSaveppt_scrape_plaque_pregnancy_patient then
    CDataSet.CommandText := DoEditppt_scrape_plaque_pregnancy_patient
  else
    CDataSet.CommandText := DoSaveppt_scrape_plaque_pregnancy_patient;
  CDataSet.Execute;

  if DoGetSaveppt_scrape_plaque_pregnancy_activity then
    CDataSet.CommandText := DoEditppt_scrape_plaque_pregnancy_activity
  else
    CDataSet.CommandText := DoSaveppt_scrape_plaque_pregnancy_activity;
  CDataSet.Execute;

  if DoGetSaveppt_request_compensation_dental then
    CDataSet.CommandText := DoEditppt_request_compensation_dental
  else
    CDataSet.CommandText := DoSaveppt_request_compensation_dental;
  CDataSet.Execute;

end;

procedure TframeDental.SetCDataSet(const Value: TClientDataSet);
begin
  FCDataSet := Value;
end;

procedure TframeDental.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

procedure TframeDental.SetSocketConnection
  (const Value: TSocketConnection);
begin
  FSocketConnection := Value;
  CDataSet.RemoteServer := Value;
  CDataSet.ProviderName := 'dsp_cmd';
end;

end.
