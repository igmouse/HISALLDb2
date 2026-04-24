unit ORChangeSequenceUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, StdCtrls,
  cxButtons, ExtCtrls;

type
  TORChangeSequenceFrm = class(TForm)
    RadioGroup1: TRadioGroup;
    b_print_or: TcxButton;
    LabeledEdit1: TLabeledEdit;
    LabeledEdit2: TLabeledEdit;
    procedure b_print_orClick(Sender: TObject);
    procedure LabeledEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure RadioGroup1Click(Sender: TObject);
    procedure LabeledEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ORChangeSequenceFrm: TORChangeSequenceFrm;

implementation

uses DocumentFNIPDUnit;

{$R *.dfm}

procedure TORChangeSequenceFrm.b_print_orClick(Sender: TObject);
begin
  ORSequence := RadioGroup1.ItemIndex;
  CodeKeyin := LabeledEdit1.Text;

  if Trim(LabeledEdit2.Text) <> '' then
    DrValue := StrToFloat(LabeledEdit2.Text)
  else
    DrValue := 0.00;

  ModalResult := id_ok;
end;

procedure TORChangeSequenceFrm.FormShow(Sender: TObject);
begin
  LabeledEdit1.Text := '';
  LabeledEdit2.Text := '';
end;

procedure TORChangeSequenceFrm.LabeledEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then
    LabeledEdit2.SetFocus;
end;

procedure TORChangeSequenceFrm.LabeledEdit2KeyPress(Sender: TObject;
  var Key: Char);
begin
  if not (Key in [#8, '0'..'9', DecimalSeparator]) then
  begin
    Key := #0;
  end;

  if key = #13 then
    b_print_orClick(Sender);
end;

procedure TORChangeSequenceFrm.RadioGroup1Click(Sender: TObject);
begin
  LabeledEdit1.SetFocus;
end;

end.
