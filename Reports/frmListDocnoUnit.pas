unit frmListDocnoUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, siComp, StdCtrls, cxButtons,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxButtonEdit, HisComboBox, cxCheckBox, cxGraphics, cxLookAndFeels,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue;

type
  TfrmListDocno = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    de_start: TcxDateEdit;
    de_end: TcxDateEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    siLang1: TsiLang;
    e_hospital_cd: THisButtonEdit;
    e_hospital: TcxTextEdit;
    Label31: TLabel;
    cb_selectall: TcxCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure cb_selectallPropertiesChange(Sender: TObject);
    procedure de_startPropertiesChange(Sender: TObject);
  private
    FRunFirst: boolean;
    procedure SetRunFirst(const Value: boolean);
    { Private declarations }
  public
    { Public declarations }
    //FFirst: boolean;
    property RunFirst: boolean read FRunFirst write SetRunFirst; 
  end;

var
  frmListDocno: TfrmListDocno;

implementation

uses dmMasterUnit;

{$R *.dfm}

{ TfrmListDocno }

procedure TfrmListDocno.SetRunFirst(const Value: boolean);
begin
  FRunFirst := Value;
end;

procedure TfrmListDocno.FormCreate(Sender: TObject);
begin
  FRunFirst := false;
end;

procedure TfrmListDocno.cb_selectallPropertiesChange(Sender: TObject);
begin
  if cb_selectall.Checked then
    e_hospital_cd.Enabled := false
  else
    e_hospital_cd.Enabled := true;

end;

procedure TfrmListDocno.de_startPropertiesChange(Sender: TObject);
begin
  de_end.Date := de_start.Date;
end;

end.
