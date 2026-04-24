unit PrtCreditCardUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, StdCtrls, cxButtons, cxCheckBox,
  cxTextEdit, cxButtonEdit, HisComboBox, cxDropDownEdit, cxCalendar,
  cxControls, cxContainer, cxEdit, cxMaskEdit, ppProd, ppClass, ppReport,
  ppComm, ppRelatv, ppDB, ppDBPipe, DB, DBClient, ppCtrls, ppPrnabl,
  ppBands, ppCache, siComp, cxGraphics, cxLookAndFeels, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue, ppParameter,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  ComCtrls, dxCore, cxDateUtils, ppDesignLayer, cxDBEdit;

type
  TfrmCreditCard = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    me_starttime: TcxMaskEdit;
    me_endtime: TcxMaskEdit;
    de_start_date: TcxDateEdit;
    de_end_date: TcxDateEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    ClientDataSet1: TClientDataSet;
    DataSource1: TDataSource;
    siLang1: TsiLang;
    Label5: TLabel;
    cb_check: TcxCheckBox;
    e_hospital_cd: THisButtonEdit;
    e_hospital: TcxTextEdit;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCreditCard: TfrmCreditCard;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmCreditCard.FormCreate(Sender: TObject);
begin
  de_start_date.Date := now;
  de_end_date.Date := now;
end;

end.
