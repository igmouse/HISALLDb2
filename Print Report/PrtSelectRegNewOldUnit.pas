unit PrtSelectRegNewOldUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, cxLookAndFeels, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  StdCtrls, cxButtons, cxCheckBox, cxButtonEdit, HisComboBox, cxGraphics,
  cxRadioGroup, siComp, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, DB, DBClient, commonkhs;

type
  TfrmPrtSelectRegNewOld = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label35: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    e_right: TcxComboBox;
    e_card_dep_cd: THisButtonEdit;
    e_dep: TcxTextEdit;
    cds_dep: TClientDataSet;
    ds_dep: TDataSource;
    rb_new: TcxRadioButton;
    rb_old: TcxRadioButton;
    cbSelectTime: TcxCheckBox;
    de_start: TcxDateEdit;
    de_end: TcxDateEdit;
    procedure cbSelectTimePropertiesChange(Sender: TObject);
    procedure de_startPropertiesChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrtSelectRegNewOld: TfrmPrtSelectRegNewOld;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmPrtSelectRegNewOld.cbSelectTimePropertiesChange(Sender: TObject);
begin
  if TcxCheckBox(Sender).Checked then
  begin
    de_start.Properties.Kind := ckDateTime;
    de_end.Properties.Kind := ckDateTime;
    de_start.Properties.ShowTime := true;
    de_start.Properties.SaveTime := true;
    de_end.Properties.ShowTime := true;
    de_end.Properties.SaveTime := true;
  end
  else
  begin
    de_start.Properties.Kind := ckDate;
    de_end.Properties.Kind := ckDate;
    de_start.Properties.ShowTime := false;
    de_start.Properties.SaveTime := false;
    de_end.Properties.ShowTime := false;
    de_end.Properties.SaveTime := false;
  end;
end;

procedure TfrmPrtSelectRegNewOld.de_startPropertiesChange(Sender: TObject);
begin
  de_start.Date := de_end.Date;
end;

procedure TfrmPrtSelectRegNewOld.FormCreate(Sender: TObject);
begin
  de_start.Date := dm_master.GetDateTime;
  de_end.Date := de_start.Date;
  cds_dep.Close;
  cds_dep.CommandText := 'select * from pbm_depart where pb_dep_cmp_cd='+
    QtdStr(user.pb_cmp_cd, ' and pb_dep_sts in (''W'', ''F'') order by pb_dep_cd');
  cds_dep.Open;
end;

end.
