unit PrtSelectANUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxLookAndFeelPainters, cxLookAndFeels, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, cxButtons, cxCheckBox, cxButtonEdit, HisComboBox, cxGraphics,
  cxRadioGroup, siComp, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, Menus, DB, DBClient, commonkhs;

type
  TfrmPrtSelectAN = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label35: TLabel;
    b_ok: TcxButton;
    de_start: TcxDateEdit;
    de_end: TcxDateEdit;
    b_cancel: TcxButton;
    e_right: TcxComboBox;
    e_card_dep_cd: THisButtonEdit;
    e_dep: TcxTextEdit;
    cds_dep: TClientDataSet;
    ds_dep: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure de_startPropertiesChange(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrtSelectAN: TfrmPrtSelectAN;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmPrtSelectAN.de_startPropertiesChange(Sender: TObject);
begin
  de_end.Date := de_start.Date;
end;

procedure TfrmPrtSelectAN.FormCreate(Sender: TObject);
begin
  de_start.Date := now;
  de_end.Date := now;
  cds_dep.Close;
  cds_dep.CommandText := 'select * from pbm_depart where pb_dep_cmp_cd='+
    QtdStr(user.pb_cmp_cd, ' and pb_dep_sts=''W'' order by pb_dep_cd');
  cds_dep.Open;
end;

procedure TfrmPrtSelectAN.FormDestroy(Sender: TObject);
begin
  cds_dep.Close;
end;

end.
