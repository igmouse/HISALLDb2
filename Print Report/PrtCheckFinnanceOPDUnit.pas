unit PrtCheckFinnanceOPDUnit;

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
  dxSkinStardust, dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue, Menus,
  cxTextEdit, cxButtonEdit, HisComboBox, siComp, StdCtrls, cxButtons,
  cxMaskEdit, cxDropDownEdit, cxCalendar, dxSkinsDefaultPainters, ComCtrls,
  dxCore, cxDateUtils, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, ExtCtrls;

type
  TPrtCheckFinnanceOPD = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    de_date: TcxDateEdit;
    de_todate: TcxDateEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    siLang1: TsiLang;
    Label3: TLabel;
    cb_doc_type: THisButtonEdit;
    cxTextEdit1: TcxTextEdit;
    RadioGroup1: TRadioGroup;
    procedure de_dateExit(Sender: TObject);
    procedure b_okClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  PrtCheckFinnanceOPD: TPrtCheckFinnanceOPD;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TPrtCheckFinnanceOPD.b_okClick(Sender: TObject);
begin
  //if trim(cb_doc_type.Text)='' then
  //begin
  //  ShowMessage('');
  //end;
  ModalResult := id_ok;
end;

procedure TPrtCheckFinnanceOPD.de_dateExit(Sender: TObject);
begin
  de_todate.Date := de_date.Date;
end;

end.
