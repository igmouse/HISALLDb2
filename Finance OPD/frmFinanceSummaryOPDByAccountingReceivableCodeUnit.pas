unit frmFinanceSummaryOPDByAccountingReceivableCodeUnit;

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
  StdCtrls, cxButtons, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxButtonEdit, HisComboBox, cxRadioGroup, dxSkinscxPCPainter, cxPC,
  dxSkinsDefaultPainters;

type
  TfrmFinanceSummaryOPDByAccountingReceivableCode = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    de_date: TcxDateEdit;
    de_todate: TcxDateEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    cb_ar: THisButtonEdit;
    e_ar: TcxTextEdit;
    Label3: TLabel;
    rb_byAssign: TcxRadioButton;
    rb_byDocumentDate: TcxRadioButton;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label4: TLabel;
    e_doc_no: TcxTextEdit;
    Label5: TLabel;
    de_doc_date: TcxDateEdit;
    rb_runable: TcxRadioButton;
    rb_key: TcxRadioButton;
    Label6: TLabel;
    cb_doc_type: THisButtonEdit;
    cxTextEdit1: TcxTextEdit;
    Label7: TLabel;
    de_AssignDate: TcxDateEdit;
    procedure b_okClick(Sender: TObject);
    procedure rb_keyClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure de_datePropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFinanceSummaryOPDByAccountingReceivableCode: TfrmFinanceSummaryOPDByAccountingReceivableCode;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfrmFinanceSummaryOPDByAccountingReceivableCode.b_okClick(
  Sender: TObject);
begin
  if trim(cb_ar.Text)='' then
  begin
    ShowMessage('กรุณา คีย์รหัส');
    cb_ar.SetFocus;
    exit;
  end;

  if trim(cb_doc_type.Text)='' then
  begin
    ShowMessage('กรุณา คีย์ประเภทเอกสาร');
    cb_doc_type.SetFocus;
    exit;
  end;

  if trim(de_date.Text)='' then
  begin
    ShowMessage('กรุณา คีย์วันที่เริ่มต้น');
    de_date.SetFocus;
    exit;
  end;

  if trim(de_todate.Text)='' then
  begin
    ShowMessage('กรุณา คีย์วันที่สิ้นสุด');
    de_todate.SetFocus;
    exit;
  end;

  if not rb_runable.Checked then
  begin
    if trim(e_doc_no.Text)='' then
    begin
      ShowMessage('กรุณา คีย์เลขที่เอกสาร');
      e_doc_no.SetFocus;
      exit;
    end;

    if trim(de_doc_date.Text)='' then
    begin
      ShowMessage('กรุณา คีย์วันที่เอกสาร');
      de_doc_date.SetFocus;
      exit;
    end;
  end;
  ModalResult := ID_OK;
end;

procedure TfrmFinanceSummaryOPDByAccountingReceivableCode.de_datePropertiesChange(
  Sender: TObject);
begin
  de_todate.Date := de_date.Date;
end;

procedure TfrmFinanceSummaryOPDByAccountingReceivableCode.FormCreate(
  Sender: TObject);
begin
  //de_date.Date := dm_master.GetDateTime;
end;

procedure TfrmFinanceSummaryOPDByAccountingReceivableCode.rb_keyClick(
  Sender: TObject);
begin
  if rb_key.Checked then
  begin
    e_doc_no.Enabled := true;
    de_doc_date.Enabled := true;
  end
  else
  begin
    e_doc_no.Enabled := false;
    de_doc_date.Enabled := false;
  end;
end;

end.
