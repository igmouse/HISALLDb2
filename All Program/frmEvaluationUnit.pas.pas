unit frmEvaluationUnit.pas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvOfficeButtons, StdCtrls, AdvEdit, AdvMoneyEdit, ExtCtrls,
  ToolPanels, HISScrollBox, AdvGlassButton, PrefixUpdateUnit, SConnect,
  DBClient, CommonKHS2, Generics.Collections, CommonKHS, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, Menus, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxButtons, cxPC;

type
  TfrmEvaluation = class(TForm)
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
    AdvToolPanel12: TAdvToolPanel;
    Label90: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    rdNot_request: TAdvOfficeRadioButton;
    rdRequest: TAdvOfficeRadioButton;
    AdvGlassButton13: TAdvGlassButton;
    edCharges: TAdvMoneyEdit;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label12: TLabel;
    bSave: TcxButton;
    deVisitDate: TcxDateEdit;
    bClose: TcxButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEvaluation: TfrmEvaluation;

implementation

{$R *.dfm}

procedure TfrmEvaluation.FormCreate(Sender: TObject);
begin
  CDataSet := TClientDataSet.Create(self);
  AdvToolPanel1.TabOrder := 0;
  AdvToolPanel2.TabOrder := 1;
  AdvToolPanel3.TabOrder := 2;
  AdvToolPanel4.TabOrder := 3;
  AdvToolPanel5.TabOrder := 4;
  AdvToolPanel6.TabOrder := 5;
  AdvToolPanel7.TabOrder := 6;
  AdvToolPanel8.TabOrder := 7;
end;

end.
