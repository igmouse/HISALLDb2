unit frmShowDetailUnit;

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
  dxSkinStardust, dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue,
  cxTextEdit, cxMaskEdit, cxButtonEdit, HisComboBox, StdCtrls, cxCurrencyEdit,
  Menus, cxButtons, dxSkinsDefaultPainters;

type
  TfrmShowDetail = class(TForm)
    Label3: TLabel;
    Label6: TLabel;
    cb_ar: THisButtonEdit;
    e_ar: TcxTextEdit;
    cb_doc_type: THisButtonEdit;
    cxTextEdit1: TcxTextEdit;
    ce_total: TcxCurrencyEdit;
    Label1: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    Label2: TLabel;
    ce_item: TcxCurrencyEdit;
  private
    { Private declarations }
  public
    { Public declarations }
    //procedure Create();
  end;

var
  frmShowDetail: TfrmShowDetail;

implementation

{$R *.dfm}

end.
