unit frmFINOPDDocUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, cxLookAndFeels, StdCtrls,
  cxButtons, cxCheckBox, cxTextEdit, cxButtonEdit, HisComboBox,
  cxDropDownEdit, cxCalendar, cxControls, cxContainer, cxEdit, cxMaskEdit,
  ExtCtrls, siComp, cxGraphics, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue;

type
  TfrmFINOPDDoc = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Bevel1: TBevel;
    Label9: TLabel;
    Bevel2: TBevel;
    Label10: TLabel;
    me_starttime: TcxMaskEdit;
    me_endtime: TcxMaskEdit;
    de_start_date: TcxDateEdit;
    de_end_date: TcxDateEdit;
    e_emp_cd: THisButtonEdit;
    e_emp_des: TcxTextEdit;
    cb_checktime: TcxCheckBox;
    cb_001: TcxCheckBox;
    cb_003: TcxCheckBox;
    cb_002: TcxCheckBox;
    cb_004: TcxCheckBox;
    cb_enabel_cancel: TcxCheckBox;
    cb_abstract: TcxCheckBox;
    cb_ipd: TcxCheckBox;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    e_rigth: THisButtonEdit;
    cxTextEdit1: TcxTextEdit;
    siLang1: TsiLang;
    procedure b_okClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFINOPDDoc: TfrmFINOPDDoc;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmFINOPDDoc.b_okClick(Sender: TObject);
begin
  if trim(de_start_date.Text)='' then
  begin
    MessageDlg('ต้องตั่งวันเวลาก่อน', mtWarning, [mbOK], 0);
    de_start_date.SetFocus;
    exit;
  end;
  if trim(de_end_date.Text)='' then
  begin
    MessageDlg('ต้องตั่งวันเวลาก่อน', mtWarning, [mbOK], 0);
    de_end_date.SetFocus;
    exit;
  end;
  ModalResult:= id_ok;
end;

end.
