unit frmAutoFinanceShowUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Menus, cxButtons, DB, DBClient, dmMasterUnit, cxButtonEdit, HisComboBox, commonkhs,
  cxCheckBox, dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint;

type
  TFinanceOption = class
  private
    FDocumentType: string;
    FAutoCloseFinance: boolean;
    procedure SetAutoCloseFinance(const Value: boolean);
    procedure SetDocumentType(const Value: string);
  published
  public
    property DocumentType: string read FDocumentType write SetDocumentType;
    property AutoCloseFinance: boolean read FAutoCloseFinance write SetAutoCloseFinance;
  end;

  TfrmAutoFinanceShow = class(TForm)
    Label3: TLabel;
    bOk: TcxButton;
    bCancel: TcxButton;
    cds_type: TClientDataSet;
    ds_type: TDataSource;
    e_type_cd: THisButtonEdit;
    e_type: TcxTextEdit;
    cds_checked: TClientDataSet;
    cbCloseFinance: TcxCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure bOkClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAutoFinanceShow: TfrmAutoFinanceShow;

function AutoFinanceShow: TFinanceOption;

implementation

{$R *.dfm}

function AutoFinanceShow: TFinanceOption;
begin
  result := TFinanceOption.Create;
  frmAutoFinanceShow := TfrmAutoFinanceShow.Create(nil);
  try
    if frmAutoFinanceShow.ShowModal=ID_OK then
    begin
      result.DocumentType := frmAutoFinanceShow.e_type_cd.Text;
      result.AutoCloseFinance := frmAutoFinanceShow.cbCloseFinance.Checked;
    end;
  finally
    frmAutoFinanceShow.Free;
  end;
end;

procedure TfrmAutoFinanceShow.bOkClick(Sender: TObject);
begin
  cds_checked.close;
  cds_checked.CommandText := 'select FN_DOC_TYPE from FNM_DOCUMENT_TYPE where FN_DOC_TYPE='+QtdStr(e_type_cd.Text, '');
  cds_checked.Open;
  if cds_checked.IsEmpty then
  begin
    ShowMessage('รหัสไม่ถูกต้อง');
    cds_checked.Close;
    exit;
  end;
  cds_checked.Close;
  ModalResult := ID_OK;
end;

procedure TfrmAutoFinanceShow.FormCreate(Sender: TObject);
begin
  cds_type.Close;
  cds_type.CommandText := 'select FN_DOC_TYPE, FN_DOC_DES from FNM_DOCUMENT_TYPE where FN_DOC_TYPE in (''001'', ''002'', ''003'')';
  cds_type.Open;
end;

{ TFinanceOption }

procedure TFinanceOption.SetAutoCloseFinance(const Value: boolean);
begin
  FAutoCloseFinance := Value;
end;

procedure TFinanceOption.SetDocumentType(const Value: string);
begin
  FDocumentType := Value;
end;

end.
