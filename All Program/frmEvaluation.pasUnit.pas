unit frmEvaluation.pasUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvOfficeButtons, StdCtrls, AdvEdit, AdvMoneyEdit, ExtCtrls,
  ToolPanels, HISScrollBox;

type
  TForm9 = class(TForm)
    HISScrollBox1: THISScrollBox;
    AdvToolPanel1: TAdvToolPanel;
    lbWeight: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    ckCheck_body: TAdvOfficeCheckBox;
    edWeight: TAdvMoneyEdit;
    edHeight: TAdvMoneyEdit;
    btClick_Evaluation: TButton;
    edWeight_for_age: TAdvEdit;
    edHeight_for_age: TAdvEdit;
    AdvEdit2: TAdvEdit;
    AdvToolPanel2: TAdvToolPanel;
    ckProvide_advice: TAdvOfficeCheckBox;
    ckBreast_milk_first_6_months: TAdvOfficeCheckBox;
    ckFood: TAdvOfficeCheckBox;
    ckExercise: TAdvOfficeCheckBox;
    rdIn_the_unit: TAdvOfficeRadioButton;
    rdOutside_the_unit: TAdvOfficeRadioButton;
    ckDoctor_referrals: TAdvOfficeCheckBox;
    AdvToolPanel3: TAdvToolPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    rdGovernment: TAdvOfficeRadioButton;
    rdOutside_government: TAdvOfficeRadioButton;
    rdRegular_basis: TAdvOfficeRadioButton;
    rdShould_development: TAdvOfficeRadioButton;
    AdvToolPanel4: TAdvToolPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    ckMuscle: TAdvOfficeCheckBox;
    ckMain_muscles: TAdvOfficeCheckBox;
    ckLanguage: TAdvOfficeCheckBox;
    ckSociety: TAdvOfficeCheckBox;
    ckBehavior_modification: TAdvOfficeCheckBox;
    ckProvide_knowledge: TAdvOfficeCheckBox;
    ckOther: TAdvOfficeCheckBox;
    edSpecify: TAdvEdit;
    edPeriod_Service: TAdvMoneyEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form9: TForm9;

implementation

{$R *.dfm}

end.
