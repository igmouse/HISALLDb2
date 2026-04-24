unit frmFINCheckUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxRadioGroup, Menus, cxLookAndFeelPainters, cxButtons,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxCheckBox, ExtCtrls, siComp, cxGraphics, cxLookAndFeels,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue;

type
  TfrmFINCheck = class(TForm)
    rb_uncomplete: TcxRadioButton;
    rb_completenotstamp: TcxRadioButton;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    de_startdate: TcxDateEdit;
    de_todate: TcxDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    cxRadioButton1: TcxRadioButton;
    Label3: TLabel;
    Label4: TLabel;
    me_starttime: TcxMaskEdit;
    me_endtime: TcxMaskEdit;
    cb_checktime: TcxCheckBox;
    Bevel1: TBevel;
    siLang1: TsiLang;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFINCheck: TfrmFINCheck;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmFINCheck.FormCreate(Sender: TObject);
begin
  de_startdate.Date := Now;
  de_todate.Date := now;
end;

end.
