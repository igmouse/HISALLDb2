unit frmARChangeUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxButtonEdit, Menus, cxLookAndFeelPainters, StdCtrls, cxButtons,
  HisComboBox, cxGraphics, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmARChange = class(TForm)
    b_cancel: TcxButton;
    b_ok: TcxButton;
    e_ar_cd: THisButtonEdit;
    e_ar: TcxTextEdit;
    procedure be_ar_cdPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmARChange: TfrmARChange;

function frmARChangeExec(CompanyCode, AR_CD: string; AR_NAME: string): boolean;

implementation

uses frmBCARUnit, commonkhs;

{$R *.dfm}

function frmARChangeExec(CompanyCode, AR_CD: string; AR_NAME: string): boolean;
var
  S: String;
begin
  frmARChange := TfrmARChange.Create(Application);
  try
    frmARChange.e_ar_cd.Text := AR_CD;
    frmARChange.e_ar_cd.ExitControl;
    if frmARChange.ShowModal=id_ok then
    begin
      S := 'update FNT_RECEPT_HEAD set AR_CD='''+frmARChange.e_ar_cd.Text+
           ''' where FN_DOC_NO='''+frmBCAR.cds_credit.FieldByName('FN_DOC_NO').AsString+
           ''' and PB_CMP_CD='''+CompanyCode+''' and FN_DOC_TYPE='''+frmBCAR.cds_credit.FieldByName('FN_DOC_TYPE').AsString+'''';
      frmBCAR.cds_update.CommandText := S;
      frmBCAR.cds_update.Execute;
      frmBCAR.Search;   
      //frmBCAR.cds_credit.FieldByName('FN_DOC_NO').as
    end;
  finally
    frmARChange.Free;
  end;
end;

procedure TfrmARChange.be_ar_cdPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  //
  
end;

end.
