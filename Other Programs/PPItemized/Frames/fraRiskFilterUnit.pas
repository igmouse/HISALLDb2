unit fraRiskFilterUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, Menus, cxCurrencyEdit, HISCheckBoxRadio, cxTextEdit,
  StdCtrls, cxButtons, cxCheckBox, ExtCtrls, HISScrollBox, Generics.Collections,
  CommonKHS2, SConnect, DBClient, PrefixUpdateUnit;

type
  TfraRiskFilter = class(TFrame)
    sbMain: THISScrollBox;
    AdvToolPanel2: TPanel;
    Label5: TLabel;
    AdvSmoothLabel1: TLabel;
    ckDiabetes2: TcxCheckBox;
    ckHypertension2: TcxCheckBox;
    ckGout2: TcxCheckBox;
    ckChronicRenal2: TcxCheckBox;
    ckMyocardialInfarction2: TcxCheckBox;
    ckCerebral2: TcxCheckBox;
    ckEmphysema2: TcxCheckBox;
    ckUnknown2: TcxCheckBox;
    ckOther2: TcxCheckBox;
    AdvGlassButton2: TcxButton;
    eOther2: TcxTextEdit;
    AdvToolPanel3: TPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label1: TLabel;
    rdHypertension_Never: THISRadio;
    rdHypertension_No: THISRadio;
    rdHypertension_Have: THISRadio;
    rdLiver_Have: THISRadio;
    rdLiver_No: THISRadio;
    rdLiver_Never: THISRadio;
    rdDiabetes_Have: THISRadio;
    rdDiabetes_NO: THISRadio;
    rdDiabetes_Never: THISRadio;
    rdPalsy_Have: THISRadio;
    rdPalsy_No: THISRadio;
    rdPalsy_Never: THISRadio;
    rdHeart_Have: THISRadio;
    rdHeart_No: THISRadio;
    rdHeart_Never: THISRadio;
    rdLipidDisorders_Have: THISRadio;
    rdLipidDisorders_No: THISRadio;
    rdLipidDisorders_Never: THISRadio;
    rdFoot_ulcer_amputation_of_diabetes_Have: THISRadio;
    rdFoot_ulcer_amputation_of_diabetes_No: THISRadio;
    rdChildbirth_weight_less_than4kg_Have: THISRadio;
    rdChildbirth_weight_less_than4kg_No: THISRadio;
    rdDrink_water_often_Have: THISRadio;
    rdDrink_water_often_No: THISRadio;
    rd3_times_to_urinate_Have: THISRadio;
    rd3_times_to_urinate_No: THISRadio;
    rdEat_a_lot_thinner_Have: THISRadio;
    rdEat_a_lot_thinner_No: THISRadio;
    rdWeight_loss_Have: THISRadio;
    rdWeight_loss_No: THISRadio;
    rdUlcers_lips_Have: THISRadio;
    rdUlcers_lips_No: THISRadio;
    rdItchy_skin_Have: THISRadio;
    rdItchy_skin_No: THISRadio;
    rdBleary_eyed_Have: THISRadio;
    rdBleary_eyed_No: THISRadio;
    rdHand_foot_cable_Have: THISRadio;
    rdHand_foot_cable_No: THISRadio;
    AdvGlassButton3: TcxButton;
    rb_Treated_but_not_regularly: THISRadio;
    rb_Is_treated_treated_as_medical_advice: THISRadio;
    rdBeen_maintained: THISRadio;
    AdvToolPanel4: TPanel;
    Label29: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    rdNo_smoke: THISRadio;
    rdSmoke: THISRadio;
    rdSmoke_but_stop: THISRadio;
    edThe_number_of_nodes: TcxCurrencyEdit;
    edThe_number_of_Pack: TcxCurrencyEdit;
    edType: TcxTextEdit;
    rdTypes_of_cigarettes: TcxTextEdit;
    edPeriod: TcxCurrencyEdit;
    AdvGlassButton5: TcxButton;
    AdvToolPanel6: TPanel;
    rd30minutes_of_exercise_everyday: THISRadio;
    rdExercise_3times_per_week_for_30minutes_regularly: THISRadio;
    rdExercise_lessthan_3times_per_week: THISRadio;
    rdNot_exercise: THISRadio;
    rdExercise_morethan_3times_perweek_for_30minutes_regularly: THISRadio;
    AdvGlassButton6: TcxButton;
    AdvToolPanel7: TPanel;
    ckCrispy: TcxCheckBox;
    cklSalty: TcxCheckBox;
    ckNot_at_all: TcxCheckBox;
    ckSweet: TcxCheckBox;
    AdvGlassButton7: TcxButton;
    AdvToolPanel8: TPanel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label31: TLabel;
    Label60: TLabel;
    Label62: TLabel;
    Label65: TLabel;
    Label67: TLabel;
    Label61: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    Label66: TLabel;
    Label71: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    Label94: TLabel;
    Label76: TLabel;
    Label77: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    Label2: TLabel;
    edBlood_pressure1_1: TcxCurrencyEdit;
    edBlood_pressure1_2: TcxCurrencyEdit;
    edBlood_pressure2_1: TcxCurrencyEdit;
    edBlood_pressure2_2: TcxCurrencyEdit;
    edBMI: TcxCurrencyEdit;
    edHigh: TcxCurrencyEdit;
    edWaist: TcxCurrencyEdit;
    edWeight: TcxCurrencyEdit;
    AdvGlassButton8: TcxButton;
    ckBlood_sugar_Of_vein_after: TcxCheckBox;
    edBlood_sugar_Of_vein_after: TcxCurrencyEdit;
    edResult_Blood_sugar_Of_vein: TcxCurrencyEdit;
    ckBlood_sugar_Of_vein_Without_dieting: TcxCheckBox;
    edBlood_sugar_Of_vein_Without_dieting: TcxCurrencyEdit;
    edResult_Blood_sugar_Of_vein_Without_dieting: TcxCurrencyEdit;
    ckBlood_sugar_Of_capillaries_after: TcxCheckBox;
    edBlood_sugar_Of_capillaries_after: TcxCurrencyEdit;
    edResutl_Blood_sugar_Of_capillaries_after: TcxCurrencyEdit;
    ckBlood_sugar_Of_capillaries_Without_dieting: TcxCheckBox;
    edBlood_sugar_Of_capillaries_Without_dieting: TcxCurrencyEdit;
    edResutl_Blood_sugar_Of_capillaries_Without_dieting: TcxCurrencyEdit;
    AdvToolPanel10: TPanel;
    Label75: TLabel;
    Label78: TLabel;
    Label79: TLabel;
    Label80: TLabel;
    Label81: TLabel;
    Label82: TLabel;
    Label83: TLabel;
    Label84: TLabel;
    Label85: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    rdInspection: THISRadio;
    rdNot_Inspection: THISRadio;
    edHDL: TcxCurrencyEdit;
    edLDL: TcxCurrencyEdit;
    edTriglyceride: TcxCurrencyEdit;
    rdIrregular_LDL: THISRadio;
    rdIrregular_Total_cholesterol: THISRadio;
    rdIrregular_Total_HDL: THISRadio;
    rdIrregular_Triglyceride: THISRadio;
    rdRegular_HDL: THISRadio;
    rdRegular_LDL: THISRadio;
    rdRegular_Total_cholesterol: THISRadio;
    rdRegular_Triglyceride: THISRadio;
    edTotal: TcxCurrencyEdit;
    AdvGlassButton11: TcxButton;
    AdvToolPanel11: TPanel;
    ckForward_to_maintain: TcxCheckBox;
    ckRisk_of_Metabolic_Disease_Group_register: TcxCheckBox;
    ckThe_instructions_for_selfcare: TcxCheckBox;
    AdvGlassButton12: TcxButton;
    AdvToolPanel12: TPanel;
    Label90: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    rdNot_request: THISRadio;
    rdRequest: THISRadio;
    AdvGlassButton13: TcxButton;
    edCharges: TcxCurrencyEdit;
    AdvToolPanel5: TPanel;
    Label42: TLabel;
    AdvGlassButton4: TcxButton;
    rdNo_Drink: THISRadio;
    rdStop_drinking: THISRadio;
    rdDrink: THISRadio;
    edDrink_period: TcxCurrencyEdit;
    AdvToolPanel1: TPanel;
    Label93: TLabel;
    ckDiabetes1: TcxCheckBox;
    ckChronicRenal1: TcxCheckBox;
    ckEmphysema1: TcxCheckBox;
    ckHypertension1: TcxCheckBox;
    ckMyocardialInfarction1: TcxCheckBox;
    ckUnknown1: TcxCheckBox;
    ckGout1: TcxCheckBox;
    ckCerebral1: TcxCheckBox;
    ckOther1: TcxCheckBox;
    eOther1: TcxTextEdit;
    AdvGlassButton1: TcxButton;
    Adv40: TPanel;
    cbObesity: TcxCheckBox;
    cbStoke: TcxCheckBox;
    cbHT: TcxCheckBox;
    cbDM: TcxCheckBox;
    rdThere_are_risks: THISRadio;
    rdThere_are_no_risks: THISRadio;
  private
    { Private declarations }
    FPrefix: TPrefixUpdate;
    FSocketConnection: TSocketConnection;
    FCDataSet: TClientDataSet;
    procedure DoClear(Sender: TObject);
    procedure DoClearAll;
    function DoSaveSQL: TList<string>; virtual;
    function DoUpdateSQL: TList<string>; virtual;
    procedure SetPrefix(const Value: TPrefixUpdate);
    function DoSaveppt_parents_disease: string;
    function DoSaveppt_brother_disease: string;
    function DoSaveppt_conditions_dis: string;
    function DoSaveppt_smoking: string;
    function DoSaveppt_drinking: string;
    function DoSaveppt_exercise: string;
    function DoSaveppt_spicyfood: string;
    function DoSaveppt_Examination: string;
    function DoSaveppt_confirm_screen: string;
    function DoSaveppt_fat_blood: string;
    function DoSaveppt_operation: string;
    function DoSaveppt_compensation: string;
    function DoEditppt_parents_disease: string;
    function DoEditppt_brother_disease: string;
    function DoEditppt_conditions_dis: string;
    function DoEditppt_smoking: string;
    function DoEditppt_drinking: string;
    function DoEditppt_exercise: string;
    function DoEditppt_spicyfood: string;
    function DoEditppt_Examination: string;
    function DoEditppt_confirm_screen: string;
    function DoEditppt_fat_blood: string;
    function DoEditppt_operation: string;
    function DoEditppt_compensation: string;
    function DoGetppt_parents_disease: boolean;
    function DoGetppt_brother_disease: boolean;
    function DoGetppt_conditions_dis: boolean;
    function DoGetppt_smoking: boolean;
    function DoGetppt_drinking: boolean;
    function DoGetppt_exercise: boolean;
    function DoGetppt_spicyfood: boolean;
    function DoGetppt_Examination: boolean;
    function DoGetppt_confirm_screen: boolean;
    function DoGetppt_fat_blood: boolean;
    function DoGetppt_operation: boolean;
    function DoGetppt_compensation: boolean;
    function DoGetSave(F: string): boolean;
    function DoGetSaveppt_parents_disease: boolean;
    function DoGetSaveppt_brother_disease: boolean;
    function DoGetSaveppt_conditions_dis: boolean;
    function DoGetSaveppt_smoking: boolean;
    function DoGetSaveppt_drinking: boolean;
    function DoGetSaveppt_exercise: boolean;
    function DoGetSaveppt_spicyfood: boolean;
    function DoGetSaveppt_Examination: boolean;
    function DoGetSaveppt_confirm_screen: boolean;
    function DoGetSaveppt_fat_blood: boolean;
    function DoGetSaveppt_operation: boolean;
    function DoGetSaveppt_compensation: boolean;
    procedure SetSocketConnection(const Value: TSocketConnection);
    procedure SetCDataSet(const Value: TClientDataSet);
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Get;
    procedure Save;
    property Prefix: TPrefixUpdate read FPrefix write SetPrefix;
    property CDataSet: TClientDataSet read FCDataSet write SetCDataSet;
    property SocketConnection: TSocketConnection read FSocketConnection write SetSocketConnection;
  end;

implementation

{$R *.dfm}

{ TfraRiskFilter }

constructor TfraRiskFilter.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Prefix := TPrefixUpdate.Create;
  CDataSet := TClientDataSet.Create(AOwner);
  AdvToolPanel1.TabOrder := 0;
  AdvToolPanel2.TabOrder := 1;
  AdvToolPanel3.TabOrder := 2;
  AdvToolPanel4.TabOrder := 3;
  AdvToolPanel5.TabOrder := 4;
  AdvToolPanel6.TabOrder := 5;
  AdvToolPanel7.TabOrder := 6;
  AdvToolPanel8.TabOrder := 7;
  Adv40.TabOrder := 8;
  AdvToolPanel10.TabOrder := 9;
  AdvToolPanel11.TabOrder := 10;
  AdvToolPanel12.TabOrder := 11;
end;

destructor TfraRiskFilter.Destroy;
begin
  Prefix.Free;
  Prefix := nil;
  CDataSet.Close;
  CDataSet.Free;
  SocketConnection := nil;
  inherited;
end;

procedure TfraRiskFilter.DoClear(Sender: TObject);
var
  i: integer;
  B: TWinControl;
begin
  B := TWinControl(Sender);
  for i := 0 to B.ControlCount - 1 do
  begin
    if B.Controls[i] is TcxCheckBox then
    begin
      TcxCheckBox(B.Controls[i]).Checked := false;
    end
    else if B.Controls[i] is TcxTextEdit then
    begin
      TcxTextEdit(B.Controls[i]).Text := '';
    end
    else if B.Controls[i] is THISRadio then
    begin
      if THISRadio(B.Controls[i]).Tag=1 then
        THISRadio(B.Controls[i]).Checked := true
      else
        THISRadio(B.Controls[i]).Checked := false;
    end
    else if B.Controls[i] is TcxCurrencyEdit then
    begin
      TcxCurrencyEdit(B.Controls[i]).Value := 0;
    end;
  end;
end;

procedure TfraRiskFilter.DoClearAll;
var
  i: integer;
begin
  for i := 0 to sbMain.ControlCount - 1 do
  begin
    if sbMain.Controls[i] is TPanel then
    begin
      DoClear(sbMain.Controls[i] as TPanel);
    end;
  end;
end;

function TfraRiskFilter.DoEditppt_brother_disease: string;
const
  Update = 'update ppt_brother_disease set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB1.Append(CheckBox('A1', ckDiabetes2));
    SB1.Append(CheckBox('A2', ckHypertension2));
    SB1.Append(CheckBox('A3', ckGout2));
    SB1.Append(CheckBox('A4', ckChronicRenal2));
    SB1.Append(CheckBox('A5', ckMyocardialInfarction2));
    SB1.Append(CheckBox('A6', ckCerebral2));
    SB1.Append(CheckBox('A7', ckEmphysema2));
    SB1.Append(CheckBox('A8', ckUnknown2));
    SB1.Append(CheckBox('A9', ckOther2));
    SB1.Append(TextBox('AText91', eOther2, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoEditppt_compensation: string;
const
  Update = 'update ppt_compensation1 set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB.Append(RadioBox('A1', [rdRequest, rdNot_request]));
    SB.Append(TextBox('AText11', edCharges, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoEditppt_conditions_dis: string;
const
  Update = 'update ppt_conditions_dis set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    // SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    // SB.Append(Prefix.StringInsertSQL + ', ');
    SB1.Append(RadioBox('A1', [rdDiabetes_Have, rdDiabetes_NO,
        rdDiabetes_Never]));
    SB1.Append(RadioBox('A2', [rdHypertension_Have, rdHypertension_No,
        rdHypertension_Never]));
    SB1.Append(RadioBox('A3', [rdLiver_Have, rdLiver_No, rdLiver_Never]));
    SB1.Append(RadioBox('A4', [rdPalsy_Have, rdPalsy_No, rdPalsy_Never]));
    SB1.Append(RadioBox('A5', [rdHeart_Have, rdHeart_No, rdHeart_Never]));
    SB1.Append(RadioBox('A6', [rdLipidDisorders_Have, rdLipidDisorders_No,
        rdLipidDisorders_Never]));
    SB1.Append(RadioBox('A7', [rdFoot_ulcer_amputation_of_diabetes_Have,
        rdFoot_ulcer_amputation_of_diabetes_No]));
    SB1.Append(RadioBox('A8', [rdChildbirth_weight_less_than4kg_Have,
        rdChildbirth_weight_less_than4kg_No]));
    SB1.Append(RadioBox('A9', [rdDrink_water_often_Have,
        rdDrink_water_often_No]));
    SB1.Append(RadioBox('A10', [rd3_times_to_urinate_Have,
        rd3_times_to_urinate_No]));
    SB1.Append(RadioBox('A11', [rdEat_a_lot_thinner_Have,
        rdEat_a_lot_thinner_No]));
    SB1.Append(RadioBox('A12', [rdWeight_loss_Have, rdWeight_loss_No]));
    SB1.Append(RadioBox('A13', [rdUlcers_lips_Have, rdUlcers_lips_No]));
    SB1.Append(RadioBox('A14', [rdItchy_skin_Have, rdItchy_skin_No]));
    SB1.Append(RadioBox('A15', [rdBleary_eyed_Have, rdBleary_eyed_No]));
    SB1.Append(RadioBox('A16', [rdHand_foot_cable_Have, rdHand_foot_cable_No]));
    SB1.Append(RadioBox('A17', [rb_Treated_but_not_regularly,
        rb_Is_treated_treated_as_medical_advice, rdBeen_maintained], ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoEditppt_confirm_screen: string;
const
  Update = 'update ppt_confirm_screen set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB1.Append(RadioBox('A1', [rdThere_are_no_risks, rdThere_are_risks]));
    SB1.Append(CheckBox('A2', cbDM));
    SB1.Append(CheckBox('A3', cbHT));
    SB1.Append(CheckBox('A4', cbStoke));
    SB1.Append(CheckBox('A5', cbObesity, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoEditppt_drinking: string;
const
  Update = 'update ppt_drinking set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB1.Append(RadioBox('A1', [rdNo_Drink, rdDrink, rdStop_drinking]));
    SB1.Append(TextBox('AText21', edDrink_period, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoEditppt_Examination: string;
const
  Update = 'update ppt_Examination set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB1.Append(TextBox('A1', edWeight));
    SB1.Append(TextBox('A2', edHigh));
    SB1.Append(TextBox('A3', edBMI));
    SB1.Append(TextBox('A4', edWaist));
    SB1.Append(TextBox('A5', edBlood_pressure1_1));
    SB1.Append(TextBox('A6', edBlood_pressure1_2));
    SB1.Append(TextBox('A7', edBlood_pressure2_1));
    SB1.Append(TextBox('A8', edBlood_pressure2_2));
    SB1.Append(CheckBox('A9', ckBlood_sugar_Of_vein_after));
    SB1.Append(TextBox('AText91', edBlood_sugar_Of_vein_after));
    SB1.Append(TextBox('AText92', edResult_Blood_sugar_Of_vein));
    SB1.Append(CheckBox('A10', ckBlood_sugar_Of_vein_Without_dieting));
    SB1.Append(TextBox('AText101', edBlood_sugar_Of_vein_Without_dieting));
    SB1.Append(TextBox('AText102',
        edResult_Blood_sugar_Of_vein_Without_dieting));
    SB1.Append(CheckBox('A11', ckBlood_sugar_Of_capillaries_after));
    SB1.Append(TextBox('AText111', edBlood_sugar_Of_capillaries_after));
    SB1.Append(TextBox('AText112', edResutl_Blood_sugar_Of_capillaries_after));
    SB1.Append(CheckBox('A12', ckBlood_sugar_Of_capillaries_Without_dieting));
    SB1.Append(TextBox('AText121',
        edBlood_sugar_Of_capillaries_Without_dieting));
    SB1.Append(TextBox('AText122',
        edResutl_Blood_sugar_Of_capillaries_Without_dieting, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoEditppt_exercise: string;
const
  Update = 'update ppt_exercise set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB1.Append(RadioBox('A1', [rd30minutes_of_exercise_everyday,
        rdExercise_morethan_3times_perweek_for_30minutes_regularly,
        rdExercise_3times_per_week_for_30minutes_regularly,
        rdExercise_lessthan_3times_per_week, rdNot_exercise], ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoEditppt_fat_blood: string;
const
  Update = 'update ppt_fat_blood set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB1.Append(RadioBox('A1', [rdInspection, rdNot_Inspection]));
    SB1.Append(TextBox('AText2', edTotal));
    SB1.Append(RadioBox('A21', [rdRegular_Total_cholesterol,
        rdIrregular_Total_cholesterol]));
    SB1.Append(TextBox('AText3', edHDL));
    SB1.Append(RadioBox('A31', [rdRegular_HDL, rdIrregular_Total_HDL]));
    SB1.Append(TextBox('AText4', edLDL));
    SB1.Append(RadioBox('A41', [rdRegular_LDL, rdIrregular_LDL]));
    SB1.Append(TextBox('AText5', edTriglyceride));
    SB1.Append(RadioBox('A51', [rdRegular_Triglyceride,
        rdIrregular_Triglyceride], ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoEditppt_operation: string;
const
  Update = 'update ppt_operation set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB1.Append(CheckBox('A1', ckThe_instructions_for_selfcare));
    SB1.Append(CheckBox('A2', ckRisk_of_Metabolic_Disease_Group_register));
    SB1.Append(CheckBox('A3', ckForward_to_maintain, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoEditppt_parents_disease: string;
const
  Update = 'update ppt_parents_disease set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  SB, SB1: TStringBuilder;
  // S: string;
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
    // SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    // SB.Append(Prefix.StringInsertSQL + ', ');
    SB1.Append(CheckBox('A1', ckDiabetes1));
    SB1.Append(CheckBox('A2', ckHypertension1));
    SB1.Append(CheckBox('A3', ckGout1));
    SB1.Append(CheckBox('A4', ckChronicRenal1));
    SB1.Append(CheckBox('A5', ckMyocardialInfarction1));
    SB1.Append(CheckBox('A6', ckCerebral1));
    SB1.Append(CheckBox('A7', ckEmphysema1));
    SB1.Append(CheckBox('A8', ckUnknown1));
    SB1.Append(CheckBox('A9', ckOther1));
    SB1.Append(TextBox('AText91', eOther1, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoEditppt_smoking: string;
const
  Update = 'update ppt_smoking set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB1.Append(RadioBox('A1', [rdNo_smoke, rdSmoke, rdSmoke_but_stop]));
    SB1.Append(TextBox('AText21', edThe_number_of_nodes));
    SB1.Append(TextBox('AText22', edThe_number_of_Pack));
    SB1.Append(TextBox('AText23', edType));
    SB1.Append(TextBox('AText31', rdTypes_of_cigarettes));
    SB1.Append(TextBox('AText32', edPeriod, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoEditppt_spicyfood: string;
const
  Update = 'update ppt_spicyfood set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB1.Append(CheckBox('A1', ckSweet));
    SB1.Append(CheckBox('A2', cklSalty));
    SB1.Append(CheckBox('A3', ckCrispy));
    SB1.Append(CheckBox('A4', ckNot_at_all, ''));
    SB.Replace('$#$#$', SB1.ToString);
    SB.Append(Prefix.PrefixUpdateSQL + ';');
    result := SB.ToString;
  finally
    SB.Free;
    SB1.Free;
  end;
end;

function TfraRiskFilter.DoGetSave(F: string): boolean;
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

function TfraRiskFilter.DoGetppt_brother_disease: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_brother_disease ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckDiabetes2);
    GetValue(CDataSet.FieldByName('A2'), ckHypertension2);
    GetValue(CDataSet.FieldByName('A3'), ckGout2);
    GetValue(CDataSet.FieldByName('A4'), ckChronicRenal2);
    GetValue(CDataSet.FieldByName('A5'), ckMyocardialInfarction2);
    GetValue(CDataSet.FieldByName('A6'), ckCerebral2);
    GetValue(CDataSet.FieldByName('A7'), ckEmphysema2);
    GetValue(CDataSet.FieldByName('A8'), ckUnknown2);
    GetValue(CDataSet.FieldByName('A9'), ckOther2);
    GetValue(CDataSet.FieldByName('AText91'), eOther2);
  finally
    CDataSet.Close;
  end;
end;

function TfraRiskFilter.DoGetppt_compensation: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_compensation1 ' + Prefix.PrefixUpdateSQL;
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

function TfraRiskFilter.DoGetppt_conditions_dis: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_conditions_dis ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdDiabetes_Have, rdDiabetes_NO,
      rdDiabetes_Never]);
    GetValue(CDataSet.FieldByName('A2'), [rdHypertension_Have, rdHypertension_No,
      rdHypertension_Never]);
    GetValue(CDataSet.FieldByName('A3'), [rdLiver_Have, rdLiver_No, rdLiver_Never]);
    GetValue(CDataSet.FieldByName('A4'), [rdPalsy_Have, rdPalsy_No, rdPalsy_Never]);
    GetValue(CDataSet.FieldByName('A5'), [rdHeart_Have, rdHeart_No, rdHeart_Never]);
    GetValue(CDataSet.FieldByName('A6'), [rdLipidDisorders_Have,
      rdLipidDisorders_No, rdLipidDisorders_Never]);
    GetValue(CDataSet.FieldByName('A7'), [rdFoot_ulcer_amputation_of_diabetes_Have,
      rdFoot_ulcer_amputation_of_diabetes_No]);
    GetValue(CDataSet.FieldByName('A8'), [rdChildbirth_weight_less_than4kg_Have,
      rdChildbirth_weight_less_than4kg_No]);
    GetValue(CDataSet.FieldByName('A9'), [rdDrink_water_often_Have,
      rdDrink_water_often_No]);
    GetValue(CDataSet.FieldByName('A10'), [rd3_times_to_urinate_Have,
      rd3_times_to_urinate_No]);
    GetValue(CDataSet.FieldByName('A11'), [rdEat_a_lot_thinner_Have,
      rdEat_a_lot_thinner_No]);
    GetValue(CDataSet.FieldByName('A12'), [rdWeight_loss_Have, rdWeight_loss_No]);
    GetValue(CDataSet.FieldByName('A13'), [rdUlcers_lips_Have, rdUlcers_lips_No]);
    GetValue(CDataSet.FieldByName('A14'), [rdItchy_skin_Have, rdItchy_skin_No]);
    GetValue(CDataSet.FieldByName('A15'), [rdBleary_eyed_Have, rdBleary_eyed_No]);
    GetValue(CDataSet.FieldByName('A16'), [rdHand_foot_cable_Have,
      rdHand_foot_cable_No]);
    GetValue(CDataSet.FieldByName('A17'), [rb_Treated_but_not_regularly,
      rb_Is_treated_treated_as_medical_advice, rdBeen_maintained]);
  finally
    CDataSet.Close;
  end;
end;

function TfraRiskFilter.DoGetppt_confirm_screen: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_confirm_screen ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdThere_are_no_risks, rdThere_are_risks]);
    GetValue(CDataSet.FieldByName('A2'), cbDM);
    GetValue(CDataSet.FieldByName('A3'), cbHT);
    GetValue(CDataSet.FieldByName('A4'), cbStoke);
    GetValue(CDataSet.FieldByName('A5'), cbObesity);
  finally
    CDataSet.Close;
  end;
end;

function TfraRiskFilter.DoGetppt_drinking: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText := 'select * from ppt_drinking ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdNo_Drink, rdDrink, rdStop_drinking]);
    GetValue(CDataSet.FieldByName('AText21'), edDrink_period);
  finally
    CDataSet.Close;
  end;
end;

function TfraRiskFilter.DoGetppt_Examination: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText := 'select * from ppt_examination ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), edWeight);
    GetValue(CDataSet.FieldByName('A2'), edHigh);
    GetValue(CDataSet.FieldByName('A3'), edBMI);
    GetValue(CDataSet.FieldByName('A4'), edWaist);
    GetValue(CDataSet.FieldByName('A5'), edBlood_pressure1_1);
    GetValue(CDataSet.FieldByName('A6'), edBlood_pressure1_2);
    GetValue(CDataSet.FieldByName('A7'), edBlood_pressure2_1);
    GetValue(CDataSet.FieldByName('A8'), edBlood_pressure2_2);
    GetValue(CDataSet.FieldByName('A9'), ckBlood_sugar_Of_vein_after);
    GetValue(CDataSet.FieldByName('AText91'), edBlood_sugar_Of_vein_after);
    GetValue(CDataSet.FieldByName('AText92'), edResult_Blood_sugar_Of_vein);
    GetValue(CDataSet.FieldByName('A10'), ckBlood_sugar_Of_vein_Without_dieting);
    GetValue(CDataSet.FieldByName('AText101'),
      edBlood_sugar_Of_vein_Without_dieting);
    GetValue(CDataSet.FieldByName('AText102'),
      edResult_Blood_sugar_Of_vein_Without_dieting);
    GetValue(CDataSet.FieldByName('A11'), ckBlood_sugar_Of_capillaries_after);
    GetValue(CDataSet.FieldByName('AText111'), edBlood_sugar_Of_capillaries_after);
    GetValue(CDataSet.FieldByName('AText112'),
      edResutl_Blood_sugar_Of_capillaries_after);
    GetValue(CDataSet.FieldByName('A12'),
      ckBlood_sugar_Of_capillaries_Without_dieting);
    GetValue(CDataSet.FieldByName('AText121'),
      edBlood_sugar_Of_capillaries_Without_dieting);
    GetValue(CDataSet.FieldByName('AText122'),
      edResutl_Blood_sugar_Of_capillaries_Without_dieting);
  finally
    CDataSet.Close;
  end;
end;

function TfraRiskFilter.DoGetppt_exercise: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText := 'select * from ppt_exercise ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rd30minutes_of_exercise_everyday,
      rdExercise_morethan_3times_perweek_for_30minutes_regularly,
      rdExercise_3times_per_week_for_30minutes_regularly,
      rdExercise_lessthan_3times_per_week, rdNot_exercise]);
  finally
    CDataSet.Close;
  end;
end;

function TfraRiskFilter.DoGetppt_fat_blood: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText := 'select * from ppt_fat_blood ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdInspection, rdNot_Inspection]);
    GetValue(CDataSet.FieldByName('AText2'), edTotal);
    GetValue(CDataSet.FieldByName('A21'), [rdRegular_Total_cholesterol,
      rdIrregular_Total_cholesterol]);
    GetValue(CDataSet.FieldByName('AText3'), edHDL);
    GetValue(CDataSet.FieldByName('A31'), [rdRegular_HDL, rdIrregular_Total_HDL]);
    GetValue(CDataSet.FieldByName('AText4'), edLDL);
    GetValue(CDataSet.FieldByName('A41'), [rdRegular_LDL, rdIrregular_LDL]);
    GetValue(CDataSet.FieldByName('AText5'), edTotal);
    GetValue(CDataSet.FieldByName('A51'), [rdRegular_Triglyceride,
      rdIrregular_Triglyceride]);
  finally
    CDataSet.Close;
  end;
end;

function TfraRiskFilter.DoGetppt_operation: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText := 'select * from ppt_operation ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckThe_instructions_for_selfcare);
    GetValue(CDataSet.FieldByName('A2'), ckRisk_of_Metabolic_Disease_Group_register);
    GetValue(CDataSet.FieldByName('A3'), ckForward_to_maintain);
  finally
    CDataSet.Close;
  end;
end;

function TfraRiskFilter.DoGetppt_parents_disease: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_parents_disease ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckDiabetes1);
    GetValue(CDataSet.FieldByName('A2'), ckHypertension1);
    GetValue(CDataSet.FieldByName('A3'), ckGout1);
    GetValue(CDataSet.FieldByName('A4'), ckChronicRenal1);
    GetValue(CDataSet.FieldByName('A5'), ckMyocardialInfarction1);
    GetValue(CDataSet.FieldByName('A6'), ckCerebral1);
    GetValue(CDataSet.FieldByName('A7'), ckEmphysema1);
    GetValue(CDataSet.FieldByName('A8'), ckUnknown1);
    GetValue(CDataSet.FieldByName('A9'), ckOther1);
    GetValue(CDataSet.FieldByName('AText91'), eOther1);
  finally
    CDataSet.Close;
  end;
  { 'where pb_cmp_cd=' + QtdStr(Prefix.CompanyCode, ' and op_hn=')+
    QtdStr(Prefix.HN,' and op_vt_date=')+QtdBDMY_WO_TIME(Prefix.VisitDate, ' and op_vt_no=')+
    QtdStr(Prefix.VisitNo, 'and op_asgn_date=')+QtdBDMY_WO_TIME(Prefix.AssignDate, ' and op_asgn_no=')+
    QtdStr(Prefix.AssignNo, ''); }
end;

function TfraRiskFilter.DoGetppt_smoking: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  try
    CDataSet.CommandText := 'select * from ppt_smoking ' + Prefix.PrefixUpdateSQL;
    CDataSet.Open;
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdNo_smoke, rdSmoke, rdSmoke_but_stop]);
    GetValue(CDataSet.FieldByName('AText21'), edThe_number_of_nodes);
    GetValue(CDataSet.FieldByName('AText22'), edThe_number_of_Pack);
    GetValue(CDataSet.FieldByName('AText23'), edType);
    GetValue(CDataSet.FieldByName('AText31'), rdTypes_of_cigarettes);
    GetValue(CDataSet.FieldByName('AText32'), edPeriod);
  finally
    CDataSet.Close;
  end;
end;

function TfraRiskFilter.DoGetppt_spicyfood: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  try
    CDataSet.CommandText := 'select * from ppt_spicyfood ' + Prefix.PrefixUpdateSQL;
    CDataSet.Open;
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckSweet);
    GetValue(CDataSet.FieldByName('A2'), cklSalty);
    GetValue(CDataSet.FieldByName('A3'), ckCrispy);
    GetValue(CDataSet.FieldByName('A4'), ckNot_at_all);
  finally
    CDataSet.Close;
  end;
end;

function TfraRiskFilter.DoGetSaveppt_brother_disease: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_brother_disease');
end;

function TfraRiskFilter.DoGetSaveppt_compensation: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_compensation1');
end;

function TfraRiskFilter.DoGetSaveppt_conditions_dis: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_conditions_dis');
end;

function TfraRiskFilter.DoGetSaveppt_confirm_screen: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_confirm_screen');
end;

function TfraRiskFilter.DoGetSaveppt_drinking: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_drinking');
end;

function TfraRiskFilter.DoGetSaveppt_Examination: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_Examination');
end;

function TfraRiskFilter.DoGetSaveppt_exercise: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_exercise');
end;

function TfraRiskFilter.DoGetSaveppt_fat_blood: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_fat_blood');
end;

function TfraRiskFilter.DoGetSaveppt_operation: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_operation');
end;

function TfraRiskFilter.DoGetSaveppt_parents_disease: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_parents_disease');
end;

function TfraRiskFilter.DoGetSaveppt_smoking: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_smoking');
end;

function TfraRiskFilter.DoGetSaveppt_spicyfood: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_spicyfood');
end;

function TfraRiskFilter.DoSaveSQL: TList<string>;
var
  S: string;
  i: integer;
begin
  result := TList<string>.Create;
  try
    result.Add(DoSaveppt_parents_disease);
    result.Add(DoSaveppt_brother_disease);
    result.Add(DoSaveppt_conditions_dis);
    result.Add(DoSaveppt_smoking);
    result.Add(DoSaveppt_drinking);
    result.Add(DoSaveppt_exercise);
    result.Add(DoSaveppt_spicyfood);
    result.Add(DoSaveppt_Examination);
    result.Add(DoSaveppt_confirm_screen);
    result.Add(DoSaveppt_fat_blood);
    result.Add(DoSaveppt_operation);
    result.Add(DoSaveppt_compensation);
  finally
  end;
end;

function TfraRiskFilter.DoSaveppt_conditions_dis: string;
const
  insert =
    'insert into ppt_conditions_dis($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, ' +
    'A9, A10, A11, A12, A13, A14, A15, A16, A17)values(';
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
    SB.Append(RadioBox([rdDiabetes_Have, rdDiabetes_NO, rdDiabetes_Never]));
    SB.Append(RadioBox([rdHypertension_Have, rdHypertension_No,
        rdHypertension_Never]));
    SB.Append(RadioBox([rdLiver_Have, rdLiver_No, rdLiver_Never]));
    SB.Append(RadioBox([rdPalsy_Have, rdPalsy_No, rdPalsy_Never]));
    SB.Append(RadioBox([rdHeart_Have, rdHeart_No, rdHeart_Never]));
    SB.Append(RadioBox([rdLipidDisorders_Have, rdLipidDisorders_No,
        rdLipidDisorders_Never]));
    SB.Append(RadioBox([rdFoot_ulcer_amputation_of_diabetes_Have,
        rdFoot_ulcer_amputation_of_diabetes_No]));
    SB.Append(RadioBox([rdChildbirth_weight_less_than4kg_Have,
        rdChildbirth_weight_less_than4kg_No]));
    SB.Append(RadioBox([rdDrink_water_often_Have, rdDrink_water_often_No]));
    SB.Append(RadioBox([rd3_times_to_urinate_Have, rd3_times_to_urinate_No]));
    SB.Append(RadioBox([rdEat_a_lot_thinner_Have, rdEat_a_lot_thinner_No]));
    SB.Append(RadioBox([rdWeight_loss_Have, rdWeight_loss_No]));
    SB.Append(RadioBox([rdUlcers_lips_Have, rdUlcers_lips_No]));
    SB.Append(RadioBox([rdItchy_skin_Have, rdItchy_skin_No]));
    SB.Append(RadioBox([rdBleary_eyed_Have, rdBleary_eyed_No]));
    SB.Append(RadioBox([rdHand_foot_cable_Have, rdHand_foot_cable_No]));
    SB.Append(RadioBox([rb_Treated_but_not_regularly,
        rb_Is_treated_treated_as_medical_advice, rdBeen_maintained], ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TfraRiskFilter.DoSaveppt_confirm_screen: string;
const
  insert = 'insert into ppt_confirm_screen($#$#$, A1, A2, A3, A4, A5)values(';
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
    if rdThere_are_no_risks.Checked then
    begin
      S := '1, ';
    end
    else
    begin
      S := '0, ';
    end;

    if (not rdThere_are_no_risks.Checked) and (not rdThere_are_risks.Checked) then
    begin
      S := '-1, ';
    end;
    SB.Append(S);

    if cbDM.Checked then
      S := '1, '
    else
      S := '0, ';
    SB.Append(S);

    if cbHT.Checked then
      S := '1, '
    else
      S := '0, ';
    SB.Append(S);

    if cbStoke.Checked then
      S := '1, '
    else
      S := '0, ';
    SB.Append(S);

    if cbObesity.Checked then
      S := '1);'
    else
      S := '0);';
    SB.Append(S);

    //SB.Append(RadioBox([rdThere_are_no_risks, rdThere_are_risks]));
    //SB.Append(CheckBox(ckDM));
    //SB.Append(CheckBox(ckHT));
    //SB.Append(CheckBox(ckStoke));
    //SB.Append(CheckBox(ckObesity, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TfraRiskFilter.DoSaveppt_drinking: string;
const
  insert = 'insert into ppt_drinking($#$#$, A1, AText21)values(';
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
    SB.Append(RadioBox([rdNo_Drink, rdDrink, rdStop_drinking]));
    SB.Append(TextBox(edDrink_period, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TfraRiskFilter.DoSaveppt_Examination: string;
const
  insert =
    'insert into ppt_Examination($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91 , AText92 , A10, AText101, AText102, A11, AText111, AText112, A12, AText121, AText122)values(';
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
    SB.Append(TextBox(edWeight));
    SB.Append(TextBox(edHigh));
    SB.Append(TextBox(edBMI));
    SB.Append(TextBox(edWaist));
    SB.Append(TextBox(edBlood_pressure1_1));
    SB.Append(TextBox(edBlood_pressure1_2));
    SB.Append(TextBox(edBlood_pressure2_1));
    SB.Append(TextBox(edBlood_pressure2_2));
    SB.Append(CheckBox(ckBlood_sugar_Of_vein_after));
    SB.Append(TextBox(edBlood_sugar_Of_vein_after));
    SB.Append(TextBox(edResult_Blood_sugar_Of_vein));
    SB.Append(CheckBox(ckBlood_sugar_Of_vein_Without_dieting));
    SB.Append(TextBox(edBlood_sugar_Of_vein_Without_dieting));
    SB.Append(TextBox(edResult_Blood_sugar_Of_vein_Without_dieting));
    SB.Append(CheckBox(ckBlood_sugar_Of_capillaries_after));
    SB.Append(TextBox(edBlood_sugar_Of_capillaries_after));
    SB.Append(TextBox(edResutl_Blood_sugar_Of_capillaries_after));
    SB.Append(CheckBox(ckBlood_sugar_Of_capillaries_Without_dieting));
    SB.Append(TextBox(edBlood_sugar_Of_capillaries_Without_dieting));
    SB.Append(TextBox(edResutl_Blood_sugar_Of_capillaries_Without_dieting,
        ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TfraRiskFilter.DoSaveppt_exercise: string;
const
  insert = 'insert into ppt_exercise($#$#$, A1)values(';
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
    SB.Append(RadioBox([rd30minutes_of_exercise_everyday,
        rdExercise_morethan_3times_perweek_for_30minutes_regularly,
        rdExercise_3times_per_week_for_30minutes_regularly,
        rdExercise_lessthan_3times_per_week, rdNot_exercise], ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TfraRiskFilter.DoSaveppt_fat_blood: string;
const
  insert =
    'insert into ppt_fat_blood($#$#$, A1, AText2, A21, AText3, A31, AText4, A41, AText5, A51)values(';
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
    SB.Append(RadioBox([rdInspection, rdNot_Inspection]));
    SB.Append(TextBox(edTotal));
    SB.Append(RadioBox([rdRegular_Total_cholesterol,
        rdIrregular_Total_cholesterol]));
    SB.Append(TextBox(edHDL));
    SB.Append(RadioBox([rdRegular_HDL, rdIrregular_Total_HDL]));
    SB.Append(TextBox(edLDL));
    SB.Append(RadioBox([rdRegular_LDL, rdIrregular_LDL]));
    SB.Append(TextBox(edTriglyceride));
    SB.Append(RadioBox([rdRegular_Triglyceride, rdIrregular_Triglyceride],
        ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TfraRiskFilter.DoSaveppt_operation: string;
const
  insert = 'insert into ppt_operation($#$#$, A1, A2, A3)values(';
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
    SB.Append(CheckBox(ckThe_instructions_for_selfcare));
    SB.Append(CheckBox(ckRisk_of_Metabolic_Disease_Group_register));
    SB.Append(CheckBox(ckForward_to_maintain, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TfraRiskFilter.DoSaveppt_parents_disease: string;
const
  insert =
    'insert into ppt_parents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB.Append(CheckBox(ckDiabetes1));
    SB.Append(CheckBox(ckHypertension1));
    SB.Append(CheckBox(ckGout1));
    SB.Append(CheckBox(ckChronicRenal1));
    SB.Append(CheckBox(ckMyocardialInfarction1));
    SB.Append(CheckBox(ckCerebral1));
    SB.Append(CheckBox(ckEmphysema1));
    SB.Append(CheckBox(ckUnknown1));
    SB.Append(CheckBox(ckOther1));
    SB.Append(TextBox(eOther1, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TfraRiskFilter.DoSaveppt_smoking: string;
const
  insert =
    'insert into ppt_smoking($#$#$, A1, AText21, AText22, AText23, AText31, AText32)values(';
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
    SB.Append(RadioBox([rdNo_smoke, rdSmoke, rdSmoke_but_stop]));
    SB.Append(TextBox(edThe_number_of_nodes));
    SB.Append(TextBox(edThe_number_of_Pack));
    SB.Append(TextBox(edType));
    SB.Append(TextBox(rdTypes_of_cigarettes));
    SB.Append(TextBox(edPeriod, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TfraRiskFilter.DoSaveppt_spicyfood: string;
const
  insert = 'insert into ppt_spicyfood($#$#$, A1, A2, A3, A4)values(';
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
    SB.Append(CheckBox(ckSweet));
    SB.Append(CheckBox(cklSalty));
    SB.Append(CheckBox(ckCrispy));
    SB.Append(CheckBox(ckNot_at_all, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TfraRiskFilter.DoUpdateSQL: TList<string>;
var
  S: string;
  i: integer;
begin
  result := TList<string>.Create;
  try
    result.Add(DoEditppt_parents_disease);
    result.Add(DoEditppt_brother_disease);
    result.Add(DoEditppt_conditions_dis);
    result.Add(DoEditppt_smoking);
    result.Add(DoEditppt_drinking);
    result.Add(DoEditppt_exercise);
    result.Add(DoEditppt_spicyfood);
    result.Add(DoEditppt_Examination);
    result.Add(DoEditppt_confirm_screen);
    result.Add(DoEditppt_fat_blood);
    result.Add(DoEditppt_operation);
    result.Add(DoEditppt_compensation);
  finally
  end;
end;

procedure TfraRiskFilter.Get;
begin
  DoClearAll;
  DoGetppt_parents_disease;
  DoGetppt_brother_disease;
  DoGetppt_conditions_dis;
  DoGetppt_smoking;
  DoGetppt_drinking;
  DoGetppt_exercise;
  DoGetppt_spicyfood;
  DoGetppt_Examination;
  DoGetppt_confirm_screen;
  DoGetppt_fat_blood;
  DoGetppt_operation;
  DoGetppt_compensation;
end;

function TfraRiskFilter.DoSaveppt_brother_disease: string;
const
  insert =
    'insert into ppt_brother_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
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
    SB.Append(CheckBox(ckDiabetes2));
    SB.Append(CheckBox(ckHypertension2));
    SB.Append(CheckBox(ckGout2));
    SB.Append(CheckBox(ckChronicRenal2));
    SB.Append(CheckBox(ckMyocardialInfarction2));
    SB.Append(CheckBox(ckCerebral2));
    SB.Append(CheckBox(ckEmphysema2));
    SB.Append(CheckBox(ckUnknown2));
    SB.Append(CheckBox(ckOther2));
    SB.Append(TextBox(eOther2, ');'));
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;

function TfraRiskFilter.DoSaveppt_compensation: string;
const
  insert = 'insert into ppt_compensation1($#$#$, A1, AText11)values(';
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

{ function TfraRiskFilter.Save: boolean;
  begin

  end; }

procedure TfraRiskFilter.Save;
begin
  if DoGetSaveppt_parents_disease then
    CDataSet.CommandText := DoEditppt_parents_disease
  else
    CDataSet.CommandText := DoSaveppt_parents_disease;
  CDataSet.Execute;

  if DoGetSaveppt_brother_disease then
    CDataSet.CommandText := DoEditppt_brother_disease
  else
    CDataSet.CommandText := DoSaveppt_brother_disease;
  CDataSet.Execute;

  if DoGetSaveppt_conditions_dis then
    CDataSet.CommandText := DoEditppt_conditions_dis
  else
    CDataSet.CommandText := DoSaveppt_conditions_dis;
  CDataSet.Execute;
  {
  if DoGetSaveppt_smoking then
    CDataSet.CommandText := DoEditppt_smoking
  else
    CDataSet.CommandText := DoSaveppt_smoking;
  CDataSet.Execute;

  if DoGetSaveppt_drinking then
    CDataSet.CommandText := DoEditppt_drinking
  else
    CDataSet.CommandText := DoSaveppt_drinking;
  CDataSet.Execute;

  if DoGetSaveppt_exercise then
    CDataSet.CommandText := DoEditppt_exercise
  else
    CDataSet.CommandText := DoSaveppt_exercise;
  CDataSet.Execute;

  if DoGetSaveppt_spicyfood then
    CDataSet.CommandText := DoEditppt_spicyfood
  else
    CDataSet.CommandText := DoSaveppt_spicyfood;
  CDataSet.Execute;

  if DoGetSaveppt_Examination then
    CDataSet.CommandText := DoEditppt_Examination
  else
    CDataSet.CommandText := DoSaveppt_Examination;
  CDataSet.Execute;

  if DoGetSaveppt_confirm_screen then
    CDataSet.CommandText := DoEditppt_confirm_screen
  else
    CDataSet.CommandText := DoSaveppt_confirm_screen;
  CDataSet.Execute;

  if DoGetSaveppt_fat_blood then
    CDataSet.CommandText := DoEditppt_fat_blood
  else
    CDataSet.CommandText := DoSaveppt_fat_blood;
  CDataSet.Execute;

  if DoGetSaveppt_operation then
    CDataSet.CommandText := DoEditppt_operation
  else
    CDataSet.CommandText := DoSaveppt_operation;
  CDataSet.Execute;

  if DoGetSaveppt_compensation then
    CDataSet.CommandText := DoEditppt_compensation
  else
    CDataSet.CommandText := DoSaveppt_compensation;
  CDataSet.Execute;    }
end;

procedure TfraRiskFilter.SetCDataSet(const Value: TClientDataSet);
begin
  FCDataSet := Value;
end;

procedure TfraRiskFilter.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

procedure TfraRiskFilter.SetSocketConnection(const Value: TSocketConnection);
begin
  FSocketConnection := Value;
  CDataSet.RemoteServer := Value;
  CDataSet.ProviderName := 'dsp_cmd';
end;

end.
