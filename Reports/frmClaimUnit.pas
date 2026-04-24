unit frmClaimUnit;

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
  cxTextEdit, cxMaskEdit, cxButtonEdit, HisComboBox, StdCtrls,
  dxSkinscxPCPainter, cxPC, cxDropDownEdit, cxCalendar, cxLabel, Menus,
  cxButtons, dxSkinsDefaultPainters;

type
  TfrmCliam = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    e_ctry_cd: THisButtonEdit;
    e_ampr_cd: THisButtonEdit;
    e_dist_cd: THisButtonEdit;
    e_prov_cd: THisButtonEdit;
    e_ctry: TcxTextEdit;
    e_prov: TcxTextEdit;
    e_ampr: TcxTextEdit;
    e_dist: TcxTextEdit;
    e_right_cd: THisButtonEdit;
    e_right: TcxTextEdit;
    Label131: TLabel;
    e_ar_cd: THisButtonEdit;
    e_ar: TcxTextEdit;
    Label53: TLabel;
    de_start: TcxDateEdit;
    cxLabel1: TcxLabel;
    de_end: TcxDateEdit;
    cxLabel2: TcxLabel;
    b_ok: TcxButton;
    b_calcel: TcxButton;
    e_hospital_cd: THisButtonEdit;
    Label31: TLabel;
    e_hospital: TcxTextEdit;
    procedure e_ctry_cdExit(Sender: TObject);
    procedure e_prov_cdExit(Sender: TObject);
    procedure e_ampr_cdExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure de_startPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCliam: TfrmCliam;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmCliam.de_startPropertiesChange(Sender: TObject);
begin
  de_end.Date := de_start.Date;
end;

procedure TfrmCliam.e_ampr_cdExit(Sender: TObject);
begin
  if trim(e_ampr_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    try
    e_dist_cd.HISProperties.CommandDef := e_ampr_cd.HISProperties.CommandDef+' and pb_ampr_cd='+QuotedStr(e_ampr_cd.HISProperties.PrimaryKeyValue);
    e_dist_cd.Text := '';
    e_dist.Text := '';
    except
    end;
  end;
end;

procedure TfrmCliam.e_ctry_cdExit(Sender: TObject);
begin
  if trim(e_ctry_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    try
    e_prov_cd.HISProperties.CommandDef := 'pb_ctry_cd='+QuotedStr(e_ctry_cd.HISProperties.PrimaryKeyValue);
    e_prov_cd.Text := '';
    e_ampr_cd.Text := '';
    e_dist_cd.Text := '';
    e_prov.Text := '';
    e_ampr.Text := '';
    e_dist.Text := '';
    except
    end;
  end;
end;

procedure TfrmCliam.e_prov_cdExit(Sender: TObject);
begin
  if trim(e_prov_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    try
    e_ampr_cd.HISProperties.CommandDef := e_prov_cd.HISProperties.CommandDef+' and pb_prov_cd='+QuotedStr(e_prov_cd.HISProperties.PrimaryKeyValue);
    e_ampr_cd.Text := '';
    e_dist_cd.Text := '';
    e_ampr.Text := '';
    e_dist.Text := '';
    except
    end;
  end;
end;

procedure TfrmCliam.FormCreate(Sender: TObject);
begin
  de_start.Date := dm_master.GetDateTime();
  //de_end.Date := de_start.Date;
  //e_hospital_cd.Text := '1';
  //e_hospital_cd.ExitControl;
  e_ctry_cd.Text := '·01';
  e_ctry_cd.ExitControl;
end;

end.
