unit frmFINInvoiceUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  StdCtrls, cxDropDownEdit, cxCalendar, cxButtonEdit, HisComboBox,
  cxLookAndFeels, cxCheckBox, cxGraphics, ExtCtrls, Menus,
  cxLookAndFeelPainters, cxButtons, Grids, DBGrids, siComp, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, ComCtrls, dxCore,
  cxDateUtils;

type
  TfrmFINInvoice = class(TForm)
    me_starttime: TcxMaskEdit;
    Label1: TLabel;
    me_endtime: TcxMaskEdit;
    Label2: TLabel;
    de_start_date: TcxDateEdit;
    de_end_date: TcxDateEdit;
    Label3: TLabel;
    Label4: TLabel;
    e_emp_cd: THisButtonEdit;
    e_emp_des: TcxTextEdit;
    Label5: TLabel;
    cb_checktime: TcxCheckBox;
    Label6: TLabel;
    e_hn: TcxTextEdit;
    Label7: TLabel;
    e_ar_cd: THisButtonEdit;
    e_ar_des: TcxTextEdit;
    Label8: TLabel;
    Bevel1: TBevel;
    cb_001: TcxCheckBox;
    cb_003: TcxCheckBox;
    cb_002: TcxCheckBox;
    cb_004: TcxCheckBox;
    Label9: TLabel;
    cb_disable_cancel: TcxCheckBox;
    Bevel2: TBevel;
    cb_opd: TcxCheckBox;
    cb_ipd: TcxCheckBox;
    Label10: TLabel;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    e_rigth: THisButtonEdit;
    cxTextEdit1: TcxTextEdit;
    cb_opdipd: TcxCheckBox;
    be_doc_cd: THisButtonEdit;
    cb_006: TcxCheckBox;
    siLang1: TsiLang;
    cb_deposit: TcxCheckBox;
    cb_009: TcxCheckBox;
    rb_fn_doc_no: TRadioButton;
    rb_op_pay_no: TRadioButton;
    cb_005: TcxCheckBox;
    cbOrder: TcxComboBox;
    procedure b_okClick(Sender: TObject);
    procedure de_start_datePropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFINInvoice: TfrmFINInvoice;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmFINInvoice.b_okClick(Sender: TObject);
begin
  if trim(de_start_date.Text)='' then
  begin
    MessageDlg('ต้องใส่วันที่ก่อน', mtWarning, [mbOK], 0);
    de_start_date.SetFocus;
    exit;
  end;

  if trim(de_end_date.Text)='' then
  begin
    MessageDlg('ต้องใส่วันที่ก่อน', mtWarning, [mbOK], 0);
    de_end_date.SetFocus;
    exit;
  end;

  if cb_opd.Checked and cb_ipd.Checked then
  begin

  end;
  ModalResult := id_ok;
end;

procedure TfrmFINInvoice.de_start_datePropertiesChange(Sender: TObject);
begin
  de_end_date.Date := de_start_date.Date; 
end;

end.
