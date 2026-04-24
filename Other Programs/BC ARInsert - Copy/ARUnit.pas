unit ARUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxGraphics,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxButtonEdit, HisComboBox, StdCtrls, Menus,
  cxLookAndFeelPainters, cxButtons, cxCurrencyEdit, CommonKHS, frmBCARUnit,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmAR = class(TForm)
    e_bank_no: TcxTextEdit;
    e_name: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    be_accounttype_cd: THisButtonEdit;
    Label4: TLabel;
    be_branch_cd: THisButtonEdit;
    e_accounttype: TcxTextEdit;
    e_branch: TcxTextEdit;
    Label5: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    ce_total: TcxCurrencyEdit;
    Label6: TLabel;
    Label7: TLabel;
    be_bank_cd: THisButtonEdit;
    e_bank: TcxTextEdit;
    Label8: TLabel;
    Label9: TLabel;
    ce_disc: TcxCurrencyEdit;
    hbe_bookcode: THisButtonEdit;
    e_bookcode: TcxTextEdit;
    Label10: TLabel;
    cb_project: TcxComboBox;
    Label11: TLabel;
    Label12: TLabel;
    hbe_sale: THisButtonEdit;
    e_sale: TcxTextEdit;
    procedure b_okClick(Sender: TObject);
    procedure e_bank_noKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAR: TfrmAR;

implementation

//uses frmBCARUnit;

{$R *.dfm}

procedure TfrmAR.b_okClick(Sender: TObject);
begin
  {if trim(e_bank_no.Text)='' then
  begin
    MessageDlg('ต้องใส่เลขที่บัญชี', mtError, [mbOK], 0);
    e_bank_no.SetFocus;
    exit;
  end;

  if trim(be_bank_cd.Text)='' then
  begin
    MessageDlg('ต้องใส่ธนาคาร', mtError, [mbOK], 0);
    be_bank_cd.SetFocus;
    exit;
  end;

  if trim(be_branch_cd.Text)='' then
  begin
    MessageDlg('ต้องใส่สาขา', mtError, [mbOK], 0);
    be_branch_cd.SetFocus;
    exit;
  end;

  if trim(be_accounttype_cd.Text)='' then
  begin
    MessageDlg('ต้องใส่ประเภทบัชี', mtError, [mbOK], 0);
    be_accounttype_cd.SetFocus;
    exit;
  end;}
  if trim(hbe_bookcode.Text)='' then
  begin
    MessageDlg('ข้อมูลต้องมีสมุดรายวันด้วย', mtError, [mbOK], 0);
    Exit;
  end;
  if (frmBCAR.cds_credit.FieldByName('fn_doc_type').AsString='002') and (trim(hbe_sale.Text)='') then
  begin
    MessageDlg('ข้อมูลต้องมีผนักงานขายด้วย', mtError, [mbOK], 0);
    Exit;
  end;
  ModalResult := id_ok;
end;

procedure TfrmAR.e_bank_noKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(Handle, Key, Shift);
end;

end.
