unit frmRiskFilterUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvGlowButton, AdvEdit, AdvMoneyEdit, AdvOfficeButtons, StdCtrls,
  AdvGlassButton, ExtCtrls, ToolPanels, HISScrollBox, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, Menus, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxButtons, cxPC,
  PrefixUpdateUnit, SConnect, DBClient, CommonKHS2, Math, Generics.Collections;
  //dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver;{, CommonKHS3Unit;}

type
  TfrmRiskFilter = class(TForm)
    sbMain: THISScrollBox;
    AdvToolPanel2: TAdvToolPanel;
    Label5: TLabel;
    AdvSmoothLabel1: TLabel;
    ckDiabetes2: TAdvOfficeCheckBox;
    ckHypertension2: TAdvOfficeCheckBox;
    ckGout2: TAdvOfficeCheckBox;
    ckChronicRenal2: TAdvOfficeCheckBox;
    ckMyocardialInfarction2: TAdvOfficeCheckBox;
    ckCerebral2: TAdvOfficeCheckBox;
    ckEmphysema2: TAdvOfficeCheckBox;
    ckUnknown2: TAdvOfficeCheckBox;
    ckOther2: TAdvOfficeCheckBox;
    AdvGlassButton2: TAdvGlassButton;
    AdvToolPanel3: TAdvToolPanel;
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
    rdHypertension_Never: TAdvOfficeRadioButton;
    rdHypertension_No: TAdvOfficeRadioButton;
    rdHypertension_Have: TAdvOfficeRadioButton;
    rdLiver_Have: TAdvOfficeRadioButton;
    rdLiver_No: TAdvOfficeRadioButton;
    rdLiver_Never: TAdvOfficeRadioButton;
    rdDiabetes_Have: TAdvOfficeRadioButton;
    rdDiabetes_NO: TAdvOfficeRadioButton;
    rdDiabetes_Never: TAdvOfficeRadioButton;
    rdPalsy_Have: TAdvOfficeRadioButton;
    rdPalsy_No: TAdvOfficeRadioButton;
    rdPalsy_Never: TAdvOfficeRadioButton;
    rdHeart_Have: TAdvOfficeRadioButton;
    rdHeart_No: TAdvOfficeRadioButton;
    rdHeart_Never: TAdvOfficeRadioButton;
    rdLipidDisorders_Have: TAdvOfficeRadioButton;
    rdLipidDisorders_No: TAdvOfficeRadioButton;
    rdLipidDisorders_Never: TAdvOfficeRadioButton;
    rdFoot_ulcer_amputation_of_diabetes_Have: TAdvOfficeRadioButton;
    rdFoot_ulcer_amputation_of_diabetes_No: TAdvOfficeRadioButton;
    rdChildbirth_weight_less_than4kg_Have: TAdvOfficeRadioButton;
    rdChildbirth_weight_less_than4kg_No: TAdvOfficeRadioButton;
    rdDrink_water_often_Have: TAdvOfficeRadioButton;
    rdDrink_water_often_No: TAdvOfficeRadioButton;
    rd3_times_to_urinate_Have: TAdvOfficeRadioButton;
    rd3_times_to_urinate_No: TAdvOfficeRadioButton;
    rdEat_a_lot_thinner_Have: TAdvOfficeRadioButton;
    rdEat_a_lot_thinner_No: TAdvOfficeRadioButton;
    rdWeight_loss_Have: TAdvOfficeRadioButton;
    rdWeight_loss_No: TAdvOfficeRadioButton;
    rdUlcers_lips_Have: TAdvOfficeRadioButton;
    rdUlcers_lips_No: TAdvOfficeRadioButton;
    rdItchy_skin_Have: TAdvOfficeRadioButton;
    rdItchy_skin_No: TAdvOfficeRadioButton;
    rdBleary_eyed_Have: TAdvOfficeRadioButton;
    rdBleary_eyed_No: TAdvOfficeRadioButton;
    rdHand_foot_cable_Have: TAdvOfficeRadioButton;
    rdHand_foot_cable_No: TAdvOfficeRadioButton;
    AdvGlassButton3: TAdvGlassButton;
    rb_Treated_but_not_regularly: TAdvOfficeRadioButton;
    rb_Is_treated_treated_as_medical_advice: TAdvOfficeRadioButton;
    rdBeen_maintained: TAdvOfficeRadioButton;
    AdvToolPanel4: TAdvToolPanel;
    Label29: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    rdNo_smoke: TAdvOfficeRadioButton;
    rdSmoke: TAdvOfficeRadioButton;
    rdSmoke_but_stop: TAdvOfficeRadioButton;
    edThe_number_of_nodes: TAdvMoneyEdit;
    edThe_number_of_Pack: TAdvMoneyEdit;
    edType: TAdvEdit;
    rdTypes_of_cigarettes: TAdvEdit;
    edPeriod: TAdvMoneyEdit;
    AdvGlassButton5: TAdvGlassButton;
    AdvToolPanel6: TAdvToolPanel;
    rd30minutes_of_exercise_everyday: TAdvOfficeRadioButton;
    rdExercise_3times_per_week_for_30minutes_regularly: TAdvOfficeRadioButton;
    rdExercise_lessthan_3times_per_week: TAdvOfficeRadioButton;
    rdNot_exercise: TAdvOfficeRadioButton;
    rdExercise_morethan_3times_perweek_for_30minutes_regularly: TAdvOfficeRadioButton;
    AdvGlassButton6: TAdvGlassButton;
    AdvToolPanel7: TAdvToolPanel;
    ckCrispy: TAdvOfficeCheckBox;
    cklSalty: TAdvOfficeCheckBox;
    ckNot_at_all: TAdvOfficeCheckBox;
    ckSweet: TAdvOfficeCheckBox;
    AdvGlassButton7: TAdvGlassButton;
    AdvToolPanel8: TAdvToolPanel;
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
    edBlood_pressure1_1: TAdvMoneyEdit;
    edBlood_pressure1_2: TAdvMoneyEdit;
    edBlood_pressure2_1: TAdvMoneyEdit;
    edBlood_pressure2_2: TAdvMoneyEdit;
    edBMI: TAdvMoneyEdit;
    edHigh: TAdvMoneyEdit;
    edWaist: TAdvMoneyEdit;
    edWeight: TAdvMoneyEdit;
    AdvGlassButton8: TAdvGlassButton;
    ckBlood_sugar_Of_vein_after: TAdvOfficeCheckBox;
    edBlood_sugar_Of_vein_after: TAdvMoneyEdit;
    edResult_Blood_sugar_Of_vein: TAdvMoneyEdit;
    ckBlood_sugar_Of_vein_Without_dieting: TAdvOfficeCheckBox;
    edBlood_sugar_Of_vein_Without_dieting: TAdvMoneyEdit;
    edResult_Blood_sugar_Of_vein_Without_dieting: TAdvMoneyEdit;
    ckBlood_sugar_Of_capillaries_after: TAdvOfficeCheckBox;
    edBlood_sugar_Of_capillaries_after: TAdvMoneyEdit;
    edResutl_Blood_sugar_Of_capillaries_after: TAdvMoneyEdit;
    ckBlood_sugar_Of_capillaries_Without_dieting: TAdvOfficeCheckBox;
    edBlood_sugar_Of_capillaries_Without_dieting: TAdvMoneyEdit;
    edResutl_Blood_sugar_Of_capillaries_Without_dieting: TAdvMoneyEdit;
    AdvToolPanel10: TAdvToolPanel;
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
    rdInspection: TAdvOfficeRadioButton;
    rdNot_Inspection: TAdvOfficeRadioButton;
    edHDL: TAdvMoneyEdit;
    edLDL: TAdvMoneyEdit;
    edTriglyceride: TAdvMoneyEdit;
    rdIrregular_LDL: TAdvOfficeRadioButton;
    rdIrregular_Total_cholesterol: TAdvOfficeRadioButton;
    rdIrregular_Total_HDL: TAdvOfficeRadioButton;
    rdIrregular_Triglyceride: TAdvOfficeRadioButton;
    rdRegular_HDL: TAdvOfficeRadioButton;
    rdRegular_LDL: TAdvOfficeRadioButton;
    rdRegular_Total_cholesterol: TAdvOfficeRadioButton;
    rdRegular_Triglyceride: TAdvOfficeRadioButton;
    edTotal: TAdvMoneyEdit;
    AdvGlassButton11: TAdvGlassButton;
    AdvToolPanel11: TAdvToolPanel;
    ckForward_to_maintain: TAdvOfficeCheckBox;
    ckRisk_of_Metabolic_Disease_Group_register: TAdvOfficeCheckBox;
    ckThe_instructions_for_selfcare: TAdvOfficeCheckBox;
    AdvGlassButton12: TAdvGlassButton;
    AdvToolPanel12: TAdvToolPanel;
    Label90: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    rdNot_request: TAdvOfficeRadioButton;
    rdRequest: TAdvOfficeRadioButton;
    AdvGlassButton13: TAdvGlassButton;
    edCharges: TAdvMoneyEdit;
    AdvToolPanel5: TAdvToolPanel;
    Label42: TLabel;
    AdvGlassButton4: TAdvGlassButton;
    rdNo_Drink: TAdvOfficeRadioButton;
    rdStop_drinking: TAdvOfficeRadioButton;
    rdDrink: TAdvOfficeRadioButton;
    edDrink_period: TAdvMoneyEdit;
    AdvToolPanel1: TAdvToolPanel;
    Label93: TLabel;
    ckDiabetes1: TAdvOfficeCheckBox;
    ckChronicRenal1: TAdvOfficeCheckBox;
    ckEmphysema1: TAdvOfficeCheckBox;
    ckHypertension1: TAdvOfficeCheckBox;
    ckMyocardialInfarction1: TAdvOfficeCheckBox;
    ckUnknown1: TAdvOfficeCheckBox;
    ckGout1: TAdvOfficeCheckBox;
    ckCerebral1: TAdvOfficeCheckBox;
    ckOther1: TAdvOfficeCheckBox;
    AdvGlassButton1: TAdvGlassButton;
    Adv40: TAdvToolPanel;
    cbObesity: TAdvOfficeCheckBox;
    cbStoke: TAdvOfficeCheckBox;
    cbHT: TAdvOfficeCheckBox;
    cbDM: TAdvOfficeCheckBox;
    rdThere_are_risks: TAdvOfficeRadioButton;
    rdThere_are_no_risks: TAdvOfficeRadioButton;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label6: TLabel;
    bSave: TcxButton;
    deVisitDate: TcxDateEdit;
    bClose: TcxButton;
    eOther1: TAdvEdit;
    eOther2: TAdvEdit;
    procedure FormCreate(Sender: TObject);
    procedure bSaveClick(Sender: TObject);
    procedure bCloseClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edWeightChange(Sender: TObject);
    procedure edTotalExit(Sender: TObject);
    procedure edHDLExit(Sender: TObject);
    procedure edLDLExit(Sender: TObject);
    procedure edTriglycerideExit(Sender: TObject);
  private
    { Private declarations }
    FPrefix: TPrefixUpdate;
    FSocketConnection: TSocketConnection;
    FCDataSet: TClientDataSet;
    ////SB: TStringBuilder;
    procedure SetPrefix(const Value: TPrefixUpdate);

    function DoSaveppt_dparents_disease: string;
    function DoSaveppt_dbrother_disease: string;
    function DoSaveppt_dconditions_dis: string;
    function DoSaveppt_dsmoking: string;
    function DoSaveppt_ddrinking: string;
    function DoSaveppt_dexercise: string;
    function DoSaveppt_dspicyfood: string;
    function DoSaveppt_dExamination: string;
    function DoSaveppt_dconfirm_screen: string;
    function DoSaveppt_dfat_blood: string;
    function DoSaveppt_doperation: string;
    function DoSaveppt_dcompensation_risk_filter: string;

    function DoEditppt_dparents_disease: string;
    function DoEditppt_dbrother_disease: string;
    function DoEditppt_dconditions_dis: string;
    function DoEditppt_dsmoking: string;
    function DoEditppt_ddrinking: string;
    function DoEditppt_dexercise: string;
    function DoEditppt_dspicyfood: string;
    function DoEditppt_dExamination: string;
    function DoEditppt_dconfirm_screen: string;
    function DoEditppt_dfat_blood: string;
    function DoEditppt_doperation: string;
    function DoEditppt_dcompensation_risk_filter: string;

    function DoGetppt_dparents_disease: boolean;
    function DoGetppt_dbrother_disease: boolean;
    function DoGetppt_dconditions_dis: boolean;
    function DoGetppt_dsmoking: boolean;
    function DoGetppt_ddrinking: boolean;
    function DoGetppt_dexercise: boolean;
    function DoGetppt_dspicyfood: boolean;
    function DoGetppt_dExamination: boolean;
    function DoGetppt_dconfirm_screen: boolean;
    function DoGetppt_dfat_blood: boolean;
    function DoGetppt_doperation: boolean;
    function DoGetppt_dcompensation_risk_filter: boolean;
    function DoGetSave(F: string): boolean;
    function DoGetSaveppt_dparents_disease: boolean;
    function DoGetSaveppt_dbrother_disease: boolean;
    function DoGetSaveppt_dconditions_dis: boolean;
    function DoGetSaveppt_dsmoking: boolean;
    function DoGetSaveppt_ddrinking: boolean;
    function DoGetSaveppt_dexercise: boolean;
    function DoGetSaveppt_dspicyfood: boolean;
    function DoGetSaveppt_dExamination: boolean;
    function DoGetSaveppt_dconfirm_screen: boolean;
    function DoGetSaveppt_dfat_blood: boolean;
    function DoGetSaveppt_doperation: boolean;
    function DoGetSaveppt_dcompensation_risk_filter: boolean;
    procedure SetSocketConnection(const Value: TSocketConnection);
    procedure SetCDataSet(const Value: TClientDataSet);
    procedure DoClearAll;
    procedure DoClear(Sender: TObject);

    function DoSaveHeader: string;
    function DoGetSaveHeader: boolean;
    function DoGetSaveDetail: boolean;
  public
    { Public declarations }
    procedure Get;
    procedure GetDefault;
    procedure Save;
    //property Prefix: TPrefixUpdate read FPrefix write SetPrefix;
    property Prefix: TPrefixUpdate read FPrefix write SetPrefix;
    property CDataSet: TClientDataSet read FCDataSet write SetCDataSet;
    property SocketConnection: TSocketConnection read FSocketConnection write SetSocketConnection;
    class function Edit(Prefix: TPrefixUpdate): boolean;
    class function Insert(Prefix: TPrefixUpdate): boolean;
  end;

//var
  //frmRiskFilter: TfrmRiskFilter;

//function InsertRiskFilter(Prefix: TPrefixUpdate): boolean;
//function EditRiskFilter(Prefix: TPrefixUpdate): boolean;

function CheckBox1(b: boolean; continue: string = ', '): string;

implementation

uses dmMasterUnit, frmPPItemizedUnit;

{$R *.dfm}

function CheckBox1(b: boolean; continue: string = ', '): string;
begin
  result := '';
  if b then
  begin
    result := '1' + continue;
  end
  else
  begin
    result := '0' + continue;
  end;
end;

class function TfrmRiskFilter.Edit(Prefix: TPrefixUpdate): boolean;
var
  frm: TfrmRiskFilter;
begin
  frm := TfrmRiskFilter.Create(nil);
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

procedure TfrmRiskFilter.edLDLExit(Sender: TObject);
begin
  if (edLDL.Value>=0) and (edLDL.Value<=130) then
    rdRegular_LDL.Checked := true
  else
    rdIrregular_LDL.Checked := true;
end;

procedure TfrmRiskFilter.edTotalExit(Sender: TObject);
begin
  if (edTotal.Value=0) then
    exit;
  if (edTotal.Value>=140) and (edTotal.Value<=220) then
  begin
    rdRegular_Total_cholesterol.Checked := true;
  end
  else
  begin
    rdIrregular_Total_cholesterol.Checked := true;
  end;
end;

procedure TfrmRiskFilter.edTriglycerideExit(Sender: TObject);
begin
  if (edTriglyceride.Value=0) then
    exit;
  if (edTriglyceride.Value>=36) and (edTriglyceride.Value<=160) then
    rdRegular_Triglyceride.Checked := true
  else
    rdIrregular_Triglyceride.Checked := true;
end;

procedure TfrmRiskFilter.edWeightChange(Sender: TObject);
begin
  if edWeight.Value=0 then
    exit;
  if edHigh.Value=0 then
    exit;
  edBMI.Value := edWeight.Value/power(edHigh.Value/100, 2);
end;

class function TfrmRiskFilter.Insert(Prefix: TPrefixUpdate): boolean;
var
  frm: TfrmRiskFilter;
begin
  frm := TfrmRiskFilter.Create(nil);
  try
    frm.Top := Screen.WorkAreaTop;
    frm.Left := frmPPItemized.Width;
    frm.Height := Screen.WorkAreaHeight;
    frm.SocketConnection := dm_master.socket_conn;
    //frm.deVisitDate.Date := dm_master.GetDateTime;
    frm.DoClearAll;
    frm.Prefix := Prefix;
    frm.ShowModal;
  finally
    frm.Free;
  end;
end;

procedure TfrmRiskFilter.bCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmRiskFilter.bSaveClick(Sender: TObject);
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

procedure TfrmRiskFilter.DoClear(Sender: TObject);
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
      if TAdvOfficeRadioButton(B.Controls[i]).Tag=1 then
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

procedure TfrmRiskFilter.DoClearAll;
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

function TfrmRiskFilter.DoEditppt_dbrother_disease: string;
const
  Update = 'update ppt_dbrother_disease set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_dbrother_disease set ';
    S := S + CheckBox('A1', ckDiabetes2);
    S := S + CheckBox('A2', ckHypertension2);
    S := S + CheckBox('A3', ckGout2);
    S := S + CheckBox('A4', ckChronicRenal2);
    S := S + CheckBox('A5', ckMyocardialInfarction2);
    S := S + CheckBox('A6', ckCerebral2);
    S := S + CheckBox('A7', ckEmphysema2);
    S := S + CheckBox('A8', ckUnknown2);
    S := S + CheckBox('A9', ckOther2);
    S := S + TextBox('AText91', eOther2, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;//SB.ToString;
    //S := 'update ppt_dbrother_disease set ';

  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoEditppt_dcompensation_risk_filter: string;
//const
  //Update = 'update ppt_dcompensation_risk_filter set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_dcompensation_risk_filter set ';
    S := S + RadioBox('A1', [rdRequest, rdNot_request]);
    S := S + TextBox('AText11', edCharges, '');
    //SB.Replace('$#$#$', //SB1.ToString);
    S := S + Prefix.PrefixUpdateSQL;
    result := S;//SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoEditppt_dconditions_dis: string;
//const
  //Update = 'update ppt_dconditions_dis set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    // //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    // //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'update ppt_dconditions_dis set ';
    S := S + RadioBox('A1', [rdDiabetes_Have, rdDiabetes_NO,
        rdDiabetes_Never]);
    S := S + RadioBox('A2', [rdHypertension_Have, rdHypertension_No,
        rdHypertension_Never]);
    S := S + RadioBox('A3', [rdLiver_Have, rdLiver_No, rdLiver_Never]);
    S := S + RadioBox('A4', [rdPalsy_Have, rdPalsy_No, rdPalsy_Never]);
    S := S + RadioBox('A5', [rdHeart_Have, rdHeart_No, rdHeart_Never]);
    S := S + RadioBox('A6', [rdLipidDisorders_Have, rdLipidDisorders_No,
        rdLipidDisorders_Never]);
    S := S + RadioBox('A7', [rdFoot_ulcer_amputation_of_diabetes_Have,
        rdFoot_ulcer_amputation_of_diabetes_No]);
    S := S + RadioBox('A8', [rdChildbirth_weight_less_than4kg_Have,
        rdChildbirth_weight_less_than4kg_No]);
    S := S + RadioBox('A9', [rdDrink_water_often_Have,
        rdDrink_water_often_No]);
    S := S + RadioBox('A10', [rd3_times_to_urinate_Have,
        rd3_times_to_urinate_No]);
    S := S + RadioBox('A11', [rdEat_a_lot_thinner_Have,
        rdEat_a_lot_thinner_No]);
    S := S + RadioBox('A12', [rdWeight_loss_Have, rdWeight_loss_No]);
    S := S + RadioBox('A13', [rdUlcers_lips_Have, rdUlcers_lips_No]);
    S := S + RadioBox('A14', [rdItchy_skin_Have, rdItchy_skin_No]);
    S := S + RadioBox('A15', [rdBleary_eyed_Have, rdBleary_eyed_No]);
    S := S + RadioBox('A16', [rdHand_foot_cable_Have, rdHand_foot_cable_No]);
    S := S + RadioBox('A17', [rb_Treated_but_not_regularly,
        rb_Is_treated_treated_as_medical_advice, rdBeen_maintained], '');
    S := S+Prefix.PrefixUpdateSQL;
    //SB.Replace('$#$#$', //SB1.ToString);
    result := S;//SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoEditppt_dconfirm_screen: string;
//const
  //Update = 'update ppt_dconfirm_screen set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_dconfirm_screen set ';
    S := S + RadioBox('A1', [rdThere_are_no_risks, rdThere_are_risks]);
    S := S + CheckBox('A2', cbDM);
    S := S + CheckBox('A3', cbHT);
    S := S + CheckBox('A4', cbStoke);
    S := S + CheckBox('A5', cbObesity, '');
    //SB.Replace('$#$#$', //SB1.ToString);
    S := S + Prefix.PrefixUpdateSQL;
    result := S;//SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoEditppt_ddrinking: string;
//const
  //Update = 'update ppt_ddrinking set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_ddrinking set ';
    S := S + RadioBox('A1', [rdNo_Drink, rdDrink, rdStop_drinking]);
    S := S + TextBox('AText21', edDrink_period, '');
    //SB.Replace('$#$#$', //SB1.ToString);
    S := S + Prefix.PrefixUpdateSQL;
    result := S;//SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoEditppt_dExamination: string;
//const
  //Update = 'update ppt_dExamination set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_dExamination set ';
    S := S + TextBox('A1', edWeight);
    S := S + TextBox('A2', edHigh);
    S := S + TextBox('A3', edBMI);
    S := S + TextBox('A4', edWaist);
    S := S + TextBox('A5', edBlood_pressure1_1);
    S := S + TextBox('A6', edBlood_pressure1_2);
    S := S + TextBox('A7', edBlood_pressure2_1);
    S := S + TextBox('A8', edBlood_pressure2_2);
    //S := S + CheckBox('A9', ckBlood_sugar_Of_vein_after);
    S := S + TextBox('AText91', edBlood_sugar_Of_vein_after);
    S := S + TextBox('AText92', edResult_Blood_sugar_Of_vein);
    //S := S + CheckBox('A10', ckBlood_sugar_Of_vein_Without_dieting);
    S := S + TextBox('AText101', edBlood_sugar_Of_vein_Without_dieting);
    S := S + TextBox('AText102',
        edResult_Blood_sugar_Of_vein_Without_dieting);
    //S := S + CheckBox('A11', ckBlood_sugar_Of_capillaries_after);
    S := S + TextBox('AText111', edBlood_sugar_Of_capillaries_after);
    S := S + TextBox('AText112', edResutl_Blood_sugar_Of_capillaries_after);
    //S := S + CheckBox('A12', ckBlood_sugar_Of_capillaries_Without_dieting);
    S := S + TextBox('AText121',
        edBlood_sugar_Of_capillaries_Without_dieting);
    S := S + TextBox('AText122',
        edResutl_Blood_sugar_Of_capillaries_Without_dieting, '');
    //SB.Replace('$#$#$', //SB1.ToString);
    S := S + Prefix.PrefixUpdateSQL;
    result := S;//SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoEditppt_dexercise: string;
//const
  //Update = 'update ppt_dexercise set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_dexercise set ';
    S := S + RadioBox('A1', [rd30minutes_of_exercise_everyday,
        rdExercise_morethan_3times_perweek_for_30minutes_regularly,
        rdExercise_3times_per_week_for_30minutes_regularly,
        rdExercise_lessthan_3times_per_week, rdNot_exercise], '');
    //SB.Replace('$#$#$', //SB1.ToString);
    S := S + Prefix.PrefixUpdateSQL;
    result := S;//SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoEditppt_dfat_blood: string;
//const
  //Update = 'update ppt_dfat_blood set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_dfat_blood set ';
    S := S + RadioBox('A1', [rdInspection, rdNot_Inspection]);
    S := S + TextBox('AText2', edTotal);
    S := S + RadioBox('A21', [rdRegular_Total_cholesterol,
        rdIrregular_Total_cholesterol]);
    S := S + TextBox('AText3', edHDL);
    S := S + RadioBox('A31', [rdRegular_HDL, rdIrregular_Total_HDL]);
    S := S + TextBox('AText4', edLDL);
    S := S + RadioBox('A41', [rdRegular_LDL, rdIrregular_LDL]);
    S := S + TextBox('AText5', edTriglyceride);
    S := S + RadioBox('A51', [rdRegular_Triglyceride,
        rdIrregular_Triglyceride], '');
    //SB.Replace('$#$#$', //SB1.ToString);
    S := S + Prefix.PrefixUpdateSQL;
    result := S;//SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoEditppt_doperation: string;
//const
  //Update = 'update ppt_doperation set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_doperation set ';
    S := S + CheckBox('A1', ckThe_instructions_for_selfcare);
    S := S + CheckBox('A2', ckRisk_of_Metabolic_Disease_Group_register);
    S := S + CheckBox('A3', ckForward_to_maintain, '');
    //SB.Replace('$#$#$', //SB1.ToString);
    S := S + Prefix.PrefixUpdateSQL;
    result := S;//SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoEditppt_dparents_disease: string;
const
  Update = 'update ppt_dparents_disease set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    // //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    // //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'update ppt_dparents_disease set ';
    S := S + CheckBox('A1', ckDiabetes1);
    S := S + CheckBox('A2', ckHypertension1);
    S := S + CheckBox('A3', ckGout1);
    S := S + CheckBox('A4', ckChronicRenal1);
    S := S + CheckBox('A5', ckMyocardialInfarction1);
    S := S + CheckBox('A6', ckCerebral1);
    S := S + CheckBox('A7', ckEmphysema1);
    S := S + CheckBox('A8', ckUnknown1);
    S := S + CheckBox('A9', ckOther1);
    S := S + TextBox('AText91', eOther1, '');
    S := S + Prefix.PrefixUpdateSQL;
    //S := S + TextBox('AText91', eOther1, ''));
    //SB.Replace('$#$#$', //SB1.ToString);
    result := S;//SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoEditppt_dsmoking: string;
//const
  //Update = 'update ppt_dsmoking set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_dsmoking set ';
    S := S + RadioBox('A1', [rdNo_smoke, rdSmoke, rdSmoke_but_stop]);
    S := S + TextBox('AText21', edThe_number_of_nodes);
    S := S + TextBox('AText22', edThe_number_of_Pack);
    S := S + TextBox('AText23', edType);
    S := S + TextBox('AText31', rdTypes_of_cigarettes);
    S := S + TextBox('AText32', edPeriod, ' ');

    //SB.Replace('$#$#$', //SB1.ToString);
    S := S + Prefix.PrefixUpdateSQL;
    result := S;//SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoEditppt_dspicyfood: string;
//const
  //Update = 'update ppt_dspicyfood set $#$#$ ';
  // where pb_cmp_cd=$pb_cmp_cd$ and op_hn=$op_hn$ and '+
  // 'op_vt_date=$op_vt_date$ and op_vt_no=$op_vt_no$ and op_asgn_date=$op_asgn_date$ and op_asgn_no=$op_asgn_no$';
  // 'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //SB, //SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_dspicyfood set ';
    S := S + CheckBox('A1', ckSweet);
    S := S + CheckBox('A2', cklSalty);
    S := S + CheckBox('A3', ckCrispy);
    S := S + CheckBox('A4', ckNot_at_all, '');
    S := S + Prefix.PrefixUpdateSQL;
    //SB.Replace('$#$#$', //SB1.ToString);

    result := S;//SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmRiskFilter.DoGetSave(F: string): boolean;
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

function TfrmRiskFilter.DoGetSaveDetail: boolean;
begin
end;

function TfrmRiskFilter.DoGetSaveHeader: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_hriskfilter');
end;

function TfrmRiskFilter.DoGetppt_dbrother_disease: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dbrother_disease ' + Prefix.PrefixUpdateSQL;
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

function TfrmRiskFilter.DoGetppt_dcompensation_risk_filter: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dcompensation_risk_filter ' + Prefix.PrefixUpdateSQL;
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

function TfrmRiskFilter.DoGetppt_dconditions_dis: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dconditions_dis ' + Prefix.PrefixUpdateSQL;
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

function TfrmRiskFilter.DoGetppt_dconfirm_screen: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dconfirm_screen ' + Prefix.PrefixUpdateSQL;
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

function TfrmRiskFilter.DoGetppt_ddrinking: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText := 'select * from ppt_ddrinking ' + Prefix.PrefixUpdateSQL;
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

function TfrmRiskFilter.DoGetppt_dExamination: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText := 'select * from ppt_dExamination ' + Prefix.PrefixUpdateSQL;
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

function TfrmRiskFilter.DoGetppt_dexercise: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText := 'select * from ppt_dexercise ' + Prefix.PrefixUpdateSQL;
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

function TfrmRiskFilter.DoGetppt_dfat_blood: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText := 'select * from ppt_dfat_blood ' + Prefix.PrefixUpdateSQL;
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
    GetValue(CDataSet.FieldByName('AText5'), edTriglyceride);
    GetValue(CDataSet.FieldByName('A51'), [rdRegular_Triglyceride,
      rdIrregular_Triglyceride]);
  finally
    CDataSet.Close;
  end;
end;

function TfrmRiskFilter.DoGetppt_doperation: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText := 'select * from ppt_doperation ' + Prefix.PrefixUpdateSQL;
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

function TfrmRiskFilter.DoGetppt_dparents_disease: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dparents_disease ' + Prefix.PrefixUpdateSQL;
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

function TfrmRiskFilter.DoGetppt_dsmoking: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  try
    CDataSet.CommandText := 'select * from ppt_dsmoking ' + Prefix.PrefixUpdateSQL;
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

function TfrmRiskFilter.DoGetppt_dspicyfood: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  try
    CDataSet.CommandText := 'select * from ppt_dspicyfood ' + Prefix.PrefixUpdateSQL;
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

function TfrmRiskFilter.DoGetSaveppt_dbrother_disease: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dbrother_disease');
end;

function TfrmRiskFilter.DoGetSaveppt_dcompensation_risk_filter: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dcompensation_risk_filter');
end;

function TfrmRiskFilter.DoGetSaveppt_dconditions_dis: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dconditions_dis');
end;

function TfrmRiskFilter.DoGetSaveppt_dconfirm_screen: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dconfirm_screen');
end;

function TfrmRiskFilter.DoGetSaveppt_ddrinking: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_ddrinking');
end;

function TfrmRiskFilter.DoGetSaveppt_dExamination: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dExamination');
end;

function TfrmRiskFilter.DoGetSaveppt_dexercise: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dexercise');
end;

function TfrmRiskFilter.DoGetSaveppt_dfat_blood: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dfat_blood');
end;

function TfrmRiskFilter.DoGetSaveppt_doperation: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_doperation');
end;

function TfrmRiskFilter.DoGetSaveppt_dparents_disease: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dparents_disease');
end;

function TfrmRiskFilter.DoGetSaveppt_dsmoking: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dsmoking');
end;

function TfrmRiskFilter.DoGetSaveppt_dspicyfood: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dspicyfood');
end;

{function TfrmRiskFilter.DoSaveSQL: TList<string>;
var
  S: string;
  i: integer;
begin
  result := TList<string>.Create;
  try
    result.Add(DoSaveppt_dparents_disease);
    result.Add(DoSaveppt_dbrother_disease);
    result.Add(DoSaveppt_dconditions_dis);
    result.Add(DoSaveppt_dsmoking);
    result.Add(DoSaveppt_ddrinking);
    result.Add(DoSaveppt_dexercise);
    result.Add(DoSaveppt_dspicyfood);
    result.Add(DoSaveppt_dExamination);
    result.Add(DoSaveppt_dconfirm_screen);
    result.Add(DoSaveppt_dfat_blood);
    result.Add(DoSaveppt_doperation);
    result.Add(DoSaveppt_dcompensation_risk_filter);
  finally
  end;
end;}


function TfrmRiskFilter.DoSaveppt_dconditions_dis: string;
//const
  //insert =
    //'insert into ppt_dconditions_dis($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, ' +
    //'A9, A10, A11, A12, A13, A14, A15, A16, A17)values(';
var
  ////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'insert into ppt_dconditions_dis('+
      Prefix.PrefixInsertSQL+
      ', A1, A2, A3, A4, A5, A6, A7, A8, ' +
      'A9, A10, A11, A12, A13, A14, A15, A16, A17)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + RadioBox([rdDiabetes_Have, rdDiabetes_NO, rdDiabetes_Never]);
    S := S + RadioBox([rdHypertension_Have, rdHypertension_No,
        rdHypertension_Never]);
    S := S + RadioBox([rdLiver_Have, rdLiver_No, rdLiver_Never]);
    S := S + RadioBox([rdPalsy_Have, rdPalsy_No, rdPalsy_Never]);
    S := S + RadioBox([rdHeart_Have, rdHeart_No, rdHeart_Never]);
    S := S + RadioBox([rdLipidDisorders_Have, rdLipidDisorders_No,
        rdLipidDisorders_Never]);
    S := S + RadioBox([rdFoot_ulcer_amputation_of_diabetes_Have,
        rdFoot_ulcer_amputation_of_diabetes_No]);
    S := S + RadioBox([rdChildbirth_weight_less_than4kg_Have,
        rdChildbirth_weight_less_than4kg_No]);
    S := S + RadioBox([rdDrink_water_often_Have, rdDrink_water_often_No]);
    S := S + RadioBox([rd3_times_to_urinate_Have, rd3_times_to_urinate_No]);
    S := S + RadioBox([rdEat_a_lot_thinner_Have, rdEat_a_lot_thinner_No]);
    S := S + RadioBox([rdWeight_loss_Have, rdWeight_loss_No]);
    S := S + RadioBox([rdUlcers_lips_Have, rdUlcers_lips_No]);
    S := S + RadioBox([rdItchy_skin_Have, rdItchy_skin_No]);
    S := S + RadioBox([rdBleary_eyed_Have, rdBleary_eyed_No]);
    S := S + RadioBox([rdHand_foot_cable_Have, rdHand_foot_cable_No]);
    S := S + RadioBox([rb_Treated_but_not_regularly,
        rb_Is_treated_treated_as_medical_advice, rdBeen_maintained], ');');
    result := S;//SB.ToString;
  finally
    //SB.Free;
  end;
end;

function TfrmRiskFilter.DoSaveppt_dconfirm_screen: string;
const
  insert = 'insert into ppt_dconfirm_screen($#$#$, A1, A2, A3, A4, A5)values(';
var
  ////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_dconfirm_screen('+
      Prefix.PrefixInsertSQL+
      ', A1, A2, A3, A4, A5)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + RadioBox([rdThere_are_no_risks, rdThere_are_risks]);
    S := S + CheckBox(cbDM);
    S := S + CheckBox(cbHT);
    S := S + CheckBox(cbStoke);
    S := S + CheckBox(cbObesity, ');');
    result := S;//SB.ToString;
  finally
    //SB.Free;
  end;
end;

function TfrmRiskFilter.DoSaveppt_ddrinking: string;
const
  insert = 'insert into ppt_ddrinking($#$#$, A1, AText21)values(';
var
  ////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'insert into ppt_ddrinking('+
      Prefix.PrefixInsertSQL+
      ', A1, AText21)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + RadioBox([rdNo_Drink, rdDrink, rdStop_drinking]);
    S := S + TextBox(edDrink_period, ');');
    result := S;//SB.ToString;
  finally
    //SB.Free;
  end;
end;

function TfrmRiskFilter.DoSaveppt_dExamination: string;
const
  insert =
    'insert into ppt_dExamination($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91 , AText92 , A10, AText101, AText102, A11, AText111, AText112, A12, AText121, AText122)values(';
var
  ////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'insert into ppt_dExamination('+
      Prefix.PrefixInsertSQL+
      ', A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91 , AText92 , A10, AText101, AText102, A11, AText111, AText112, A12, AText121, AText122)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + TextBox(edWeight);
    S := S + TextBox(edHigh);
    S := S + TextBox(edBMI);
    S := S + TextBox(edWaist);
    S := S + TextBox(edBlood_pressure1_1);
    S := S + TextBox(edBlood_pressure1_2);
    S := S + TextBox(edBlood_pressure2_1);
    S := S + TextBox(edBlood_pressure2_2);
    S := S + CheckBox(ckBlood_sugar_Of_vein_after);
    S := S + TextBox(edBlood_sugar_Of_vein_after);
    S := S + TextBox(edResult_Blood_sugar_Of_vein);
    S := S + CheckBox(ckBlood_sugar_Of_vein_Without_dieting);
    S := S + TextBox(edBlood_sugar_Of_vein_Without_dieting);
    S := S + TextBox(edResult_Blood_sugar_Of_vein_Without_dieting);
    S := S + CheckBox(ckBlood_sugar_Of_capillaries_after);
    S := S + TextBox(edBlood_sugar_Of_capillaries_after);
    S := S + TextBox(edResutl_Blood_sugar_Of_capillaries_after);
    S := S + CheckBox(ckBlood_sugar_Of_capillaries_Without_dieting);
    S := S + TextBox(edBlood_sugar_Of_capillaries_Without_dieting);
    S := S + TextBox(edResutl_Blood_sugar_Of_capillaries_Without_dieting,
        ');');
    result := S;//SB.ToString;
  finally
    //SB.Free;
  end;
end;

function TfrmRiskFilter.DoSaveppt_dexercise: string;
const
  insert = 'insert into ppt_dexercise($#$#$, A1)values(';
var
  ////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'insert into ppt_dexercise('+
      Prefix.PrefixInsertSQL+
      ', A1)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + RadioBox([rd30minutes_of_exercise_everyday,
        rdExercise_morethan_3times_perweek_for_30minutes_regularly,
        rdExercise_3times_per_week_for_30minutes_regularly,
        rdExercise_lessthan_3times_per_week, rdNot_exercise], ');');
    result := S;//SB.ToString;
  finally
    //SB.Free;
  end;
end;

function TfrmRiskFilter.DoSaveppt_dfat_blood: string;
const
  insert =
    'insert into ppt_dfat_blood($#$#$, A1, AText2, A21, AText3, A31, AText4, A41, AText5, A51)values(';
var
  ////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'insert into ppt_dfat_blood('+
      Prefix.PrefixInsertSQL+
      ', A1, AText2, A21, AText3, A31, AText4, A41, AText5, A51)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + RadioBox([rdInspection, rdNot_Inspection]);
    S := S + TextBox(edTotal);
    S := S + RadioBox([rdRegular_Total_cholesterol,
        rdIrregular_Total_cholesterol]);
    S := S + TextBox(edHDL);
    S := S + RadioBox([rdRegular_HDL, rdIrregular_Total_HDL]);
    S := S + TextBox(edLDL);
    S := S + RadioBox([rdRegular_LDL, rdIrregular_LDL]);
    S := S + TextBox(edTriglyceride);
    S := S + RadioBox([rdRegular_Triglyceride, rdIrregular_Triglyceride],
        ');');
    result := S;//SB.ToString;
  finally
    //SB.Free;
  end;
end;

function TfrmRiskFilter.DoSaveppt_doperation: string;
const
  insert = 'insert into ppt_doperation($#$#$, A1, A2, A3)values(';
var
  ////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'insert into ppt_doperation('+
      Prefix.PrefixInsertSQL+
      ', A1, A2, A3)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + CheckBox(ckThe_instructions_for_selfcare);
    S := S + CheckBox(ckRisk_of_Metabolic_Disease_Group_register);
    S := S + CheckBox(ckForward_to_maintain, ');');
    result := S;//SB.ToString;
  finally
    //SB.Free;
  end;
end;

function TfrmRiskFilter.DoSaveppt_dparents_disease: string;
//const
  //insert =
  //  'insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  //////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  ////SB := TStringBuilder.Create;
  ////SB.Clear;
  try
    S := 'insert into ppt_dparents_disease('+
      Prefix.PrefixInsertSQL+', A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + CheckBox(ckDiabetes1);
    S := S + CheckBox(ckHypertension1);
    S := S + CheckBox(ckGout1);
    S := S + CheckBox(ckChronicRenal1);
    S := S + CheckBox(ckMyocardialInfarction1);
    S := S + CheckBox(ckCerebral1);
    S := S + CheckBox(ckEmphysema1);
    S := S + CheckBox(ckUnknown1);
    S := S + CheckBox(ckOther1);
    S := S + TextBox(eOther1, ');');
    Result := S;
    ////SB := TStringBuilder.Create;
    {//SB.Clear;
    //SB.Append('insert into ppt_dparents_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(');
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := S + CheckBox(ckDiabetes1));
    S := S + CheckBox(ckHypertension1));
    S := S + CheckBox(ckGout1));
    S := S + CheckBox(ckChronicRenal1));
    S := S + CheckBox(ckMyocardialInfarction1));
    S := S + CheckBox(ckCerebral1));
    S := S + CheckBox(ckEmphysema1));
    S := S + CheckBox(ckUnknown1));
    S := S + CheckBox(ckOther1));
    ////SB.Append(eOther1.Text+ ');');
    //S := S + TextBox(eOther1, ');'));
    result := //SB.ToString;}
  finally
    ////SB.Clear;
    ////SB.Free;
  end;
end;

function TfrmRiskFilter.DoSaveppt_dsmoking: string;
const
  insert =
    'insert into ppt_dsmoking($#$#$, A1, AText21, AText22, AText23, AText31, AText32)values(';
var
  ////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'insert into ppt_dsmoking('+
      Prefix.PrefixInsertSQL+
      ', A1, AText21, AText22, AText23, AText31, AText32)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + RadioBox([rdNo_smoke, rdSmoke, rdSmoke_but_stop]);
    S := S + TextBox(edThe_number_of_nodes);
    S := S + TextBox(edThe_number_of_Pack);
    S := S + TextBox(edType);
    S := S + TextBox(rdTypes_of_cigarettes);
    S := S + TextBox(edPeriod, ');');
    result := S;//SB.ToString;
  finally
    //SB.Free;
  end;
end;

function TfrmRiskFilter.DoSaveppt_dspicyfood: string;
const
  insert = 'insert into ppt_dspicyfood($#$#$, A1, A2, A3, A4)values(';
var
  ////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'insert into ppt_dspicyfood('+
      Prefix.PrefixInsertSQL+
      ', A1, A2, A3, A4)values('+
      Prefix.StringInsertSQL+ ', ';
    S := S + CheckBox(ckSweet);
    S := S + CheckBox(cklSalty);
    S := S + CheckBox(ckCrispy);
    S := S + CheckBox(ckNot_at_all, ');');
    result := S;//SB.ToString;
  finally
    //SB.Free;
  end;
end;

procedure TfrmRiskFilter.edHDLExit(Sender: TObject);
begin
  if (edHDL.Value=0) then
    exit;
  if (edHDL.Value>=30) and (edHDL.Value<=92) then
    rdRegular_HDL.Checked := true
  else
    rdIrregular_Total_HDL.Checked := true;
end;

{function TfrmRiskFilter.DoUpdateSQL: TList<string>;
var
  S: string;
  i: integer;
begin
  result := TList<string>.Create;
  try
    result.Add(DoEditppt_dparents_disease);
    result.Add(DoEditppt_dbrother_disease);
    result.Add(DoEditppt_dconditions_dis);
    result.Add(DoEditppt_dsmoking);
    result.Add(DoEditppt_ddrinking);
    result.Add(DoEditppt_dexercise);
    result.Add(DoEditppt_dspicyfood);
    result.Add(DoEditppt_dExamination);
    result.Add(DoEditppt_dconfirm_screen);
    result.Add(DoEditppt_dfat_blood);
    result.Add(DoEditppt_doperation);
    result.Add(DoEditppt_dcompensation_risk_filter);
  finally
  end;
end;}

procedure TfrmRiskFilter.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  //Prefix := nil;
  CDataSet.Close;
  CDataSet.Free;
  //SB.Clear;
  //SB.Free;
  Prefix := nil;
  SocketConnection := nil;
end;

procedure TfrmRiskFilter.FormCreate(Sender: TObject);
begin
  //inherited Create(AOwner);
  //Prefix := TPrefixUpdate.Create;
  CDataSet := TClientDataSet.Create(self);
  //SB := TStringBuilder.Create;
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

procedure TfrmRiskFilter.Get;
begin
  DoClearAll;
  DoGetppt_dparents_disease;
  DoGetppt_dbrother_disease;
  DoGetppt_dconditions_dis;
  DoGetppt_dsmoking;
  DoGetppt_ddrinking;
  DoGetppt_dexercise;
  DoGetppt_dspicyfood;
  DoGetppt_dExamination;
  DoGetppt_dconfirm_screen;
  DoGetppt_dfat_blood;
  DoGetppt_doperation;
  DoGetppt_dcompensation_risk_filter;
end;

procedure TfrmRiskFilter.GetDefault;
begin

end;

function TfrmRiskFilter.DoSaveppt_dbrother_disease: string;
const
  insert =
    'insert into ppt_dbrother_disease($#$#$, A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values(';
var
  ////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S :=  'insert into ppt_dbrother_disease('+Prefix.PrefixInsertSQL+
      ', A1, A2, A3, A4, A5, A6, A7, A8, A9, AText91)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + CheckBox(ckDiabetes2);
    S := S + CheckBox(ckHypertension2);
    S := S + CheckBox(ckGout2);
    S := S + CheckBox(ckChronicRenal2);
    S := S + CheckBox(ckMyocardialInfarction2);
    S := S + CheckBox(ckCerebral2);
    S := S + CheckBox(ckEmphysema2);
    S := S + CheckBox(ckUnknown2);
    S := S + CheckBox(ckOther2);
    S := S + TextBox(eOther2, ');');
    result := S;//SB.ToString;

  finally
    ////SB.Free;
  end;
end;

function TfrmRiskFilter.DoSaveppt_dcompensation_risk_filter: string;
//const
  //insert = 'insert into ppt_dcompensation_risk_filter($#$#$, A1, AText11)values(';
var
  ////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'insert into ppt_dcompensation_risk_filter('+
      Prefix.PrefixInsertSQL+
      ', A1, AText11)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + RadioBox([rdRequest, rdNot_request]);
    S := S + TextBox(edCharges, ');');
    result := S;//SB.ToString;
  finally
    //SB.Free;
  end;
end;

{ function TframeRiskFilter.Save: boolean;
  begin

  end; }

procedure TfrmRiskFilter.Save;
begin
  if not DoGetSaveHeader then
  begin
    CDataSet.CommandText := DoSaveHeader;
    CDataSet.Execute;
  end;

  if DoGetSaveppt_dparents_disease then
    CDataSet.CommandText := DoEditppt_dparents_disease
  else
  begin
    CDataSet.CommandText := DoSaveppt_dparents_disease;
  end;
  CDataSet.Execute;

  if DoGetSaveppt_dbrother_disease then
    CDataSet.CommandText := DoEditppt_dbrother_disease
  else
    CDataSet.CommandText := DoSaveppt_dbrother_disease;
  CDataSet.Execute;

  if DoGetSaveppt_dconditions_dis then
    CDataSet.CommandText := DoEditppt_dconditions_dis
  else
    CDataSet.CommandText := DoSaveppt_dconditions_dis;
  CDataSet.Execute;

  if DoGetSaveppt_dsmoking then
    CDataSet.CommandText := DoEditppt_dsmoking
  else
    CDataSet.CommandText := DoSaveppt_dsmoking;
  CDataSet.Execute;

  if DoGetSaveppt_ddrinking then
    CDataSet.CommandText := DoEditppt_ddrinking
  else
    CDataSet.CommandText := DoSaveppt_ddrinking;
  CDataSet.Execute;

  if DoGetSaveppt_dexercise then
    CDataSet.CommandText := DoEditppt_dexercise
  else
    CDataSet.CommandText := DoSaveppt_dexercise;
  CDataSet.Execute;

  if DoGetSaveppt_dspicyfood then
    CDataSet.CommandText := DoEditppt_dspicyfood
  else
    CDataSet.CommandText := DoSaveppt_dspicyfood;
  CDataSet.Execute;

  if DoGetSaveppt_dExamination then
    CDataSet.CommandText := DoEditppt_dExamination
  else
    CDataSet.CommandText := DoSaveppt_dExamination;
  CDataSet.Execute;

  if DoGetSaveppt_dconfirm_screen then
    CDataSet.CommandText := DoEditppt_dconfirm_screen
  else
    CDataSet.CommandText := DoSaveppt_dconfirm_screen;
  CDataSet.Execute;

  if DoGetSaveppt_dfat_blood then
    CDataSet.CommandText := DoEditppt_dfat_blood
  else
    CDataSet.CommandText := DoSaveppt_dfat_blood;
  CDataSet.Execute;

  if DoGetSaveppt_doperation then
    CDataSet.CommandText := DoEditppt_doperation
  else
    CDataSet.CommandText := DoSaveppt_doperation;
  CDataSet.Execute;

  if DoGetSaveppt_dcompensation_risk_filter then
    CDataSet.CommandText := DoEditppt_dcompensation_risk_filter
  else
    CDataSet.CommandText := DoSaveppt_dcompensation_risk_filter;
  CDataSet.Execute;
end;

function TfrmRiskFilter.DoSaveHeader: string;
//const
//  insert =
//    'insert into ppt_hriskfilter($#$#$)values(';
var
  //////SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  ////SB := TStringBuilder.Create;
  ////SB.Clear;
  try
    {//SB := TStringBuilder.Create;
    //SB.Clear;
    //SB.Append('insert into ppt_hriskfilter($#$#$)values(');
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL+');');
    result := //SB.ToString;   }
    S := 'insert into ppt_hriskfilter('+Prefix.PrefixInsertSQL+')values(';
    S := S+Prefix.StringInsertSQL+');';
    result := S;
  finally
    ////SB.Clear;
    ////SB.Free;
  end;
end;

procedure TfrmRiskFilter.SetCDataSet(const Value: TClientDataSet);
begin
  FCDataSet := Value;
end;

procedure TfrmRiskFilter.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

{procedure TframeRiskFilter.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;}

procedure TfrmRiskFilter.SetSocketConnection(const Value: TSocketConnection);
begin
  FSocketConnection := Value;
  CDataSet.RemoteServer := Value;
  CDataSet.ProviderName := 'dsp_cmd';
end;


end.
