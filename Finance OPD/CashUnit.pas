unit CashUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, StdCtrls, dxmdaset, DBClient,
  cxDBLookupComboBox, cxContainer, cxTextEdit, cxCurrencyEdit, cxGroupBox,
  cxCheckGroup, ExtCtrls, Menus, cxLookAndFeelPainters, cxButtons, commonkhs,
  siComp, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxNavigator;

type
  TCashFra = class(TFrame)
    g_cash: TcxGrid;
    g_cashDBTableView1: TcxGridDBTableView;
    g_cashLevel1: TcxGridLevel;
    md_cash: TdxMemData;
    md_cashfn_pay_cd: TStringField;
    md_cashfn_paid: TCurrencyField;
    md_cashfn_bank_no: TStringField;
    ds_cash: TDataSource;
    cds_paid: TClientDataSet;
    ds_paid_des: TDataSource;
    vt_fn_paid_des: TcxGridDBColumn;
    vt_fn_bank_no: TcxGridDBColumn;
    vt_fn_paying: TcxGridDBColumn;
    ce_paying: TcxCurrencyEdit;
    Bevel1: TBevel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    ce_paid: TcxCurrencyEdit;
    Label4: TLabel;
    ce_change: TcxCurrencyEdit;
    b_print: TcxButton;
    Bevel2: TBevel;
    b_exit: TcxButton;
    siLang1: TsiLang;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    b_add: TcxButton;
    b_del: TcxButton;
    b_edit: TcxButton;
    b_save: TcxButton;
    b_cancel: TcxButton;
    procedure md_cashBeforePost(DataSet: TDataSet);
    procedure g_cashExit(Sender: TObject);
    procedure ce_paidPropertiesEditValueChanged(Sender: TObject);
    procedure ce_paidKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure b_exitClick(Sender: TObject);
    procedure b_printClick(Sender: TObject);
    procedure ce_paidEnter(Sender: TObject);
    procedure ce_paidExit(Sender: TObject);
    procedure b_addClick(Sender: TObject);
    procedure b_editClick(Sender: TObject);
    procedure b_delClick(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure b_cancelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    AOwer: TForm;
  end;

implementation

uses FinOrderRigthUnit, ShowCashUnit, dmMasterUnit;

{$R *.dfm}

procedure TCashFra.md_cashBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State=dsEdit) or (DataSet.State=dsInsert) then
  begin
    if trim(DataSet.FieldByName('fn_paid_cd').AsString)='CAS' then
    begin
      ce_paying.Value := DataSet.FieldByName('fn_paying').AsCurrency;
    end;
  end;
end;

procedure TCashFra.g_cashExit(Sender: TObject);
begin
  if (md_cash.State=dsEdit) or (md_cash.State=dsInsert) then
  begin
    md_cash.post;
    ce_paidPropertiesEditValueChanged(nil);
  end;
end;

procedure TCashFra.ce_paidPropertiesEditValueChanged(Sender: TObject);
var
  v: Currency;
begin
  {if ce_paid.Value=0 then
  begin
    ce_change.Value := 0.00;
    exit;
  end;
  ce_change.Value := ce_paid.Value-ce_paying.Value;}
  if TFinOrderRigthFrm(AOwer).ShowCashFrm=nil then
    exit;

  if trim(ce_paid.Text)='' then
    exit;

  if not TryStrToCurr(ce_paid.Text, v) then
    exit;
  //b :=  StrToFloat(ce_paid.Text)
  //ShowCashFrm.led_play1.Caption := FormatCurr('#,##0.00', ce_paying.Value);
  v := StrToCurr(ce_paid.text)-ce_paying.Value;
  TFinOrderRigthFrm(AOwer).ShowCashFrm.led_play3.Caption := FormatCurr('#,##0.00', v);
  if v>=0 then
  begin
    TFinOrderRigthFrm(AOwer).ShowCashFrm.led_play3.SegOnColor := clLime;
    TFinOrderRigthFrm(AOwer).ShowCashFrm.led_play3.SegOffColor := $00003300;
  end
  else
  begin
    TFinOrderRigthFrm(AOwer).ShowCashFrm.led_play3.SegOnColor := clRed;
    TFinOrderRigthFrm(AOwer).ShowCashFrm.led_play3.SegOffColor := $00000053;
  end;
  //TFinOrderRigthFrm(AOwer).ShowCashFrm.led_play2.Caption := FormatCurr('#,##0.00', StrToFloat(ce_paid.Text));
  //TFinOrderRigthFrm(AOwer).ShowCashFrm.led_play2.Caption := FormatCurr('#,##0.00', StrToCurr(ce_paid.text));
end;

procedure TCashFra.ce_paidKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if AOwer<>nil then
    NextKeyEnter(AOwer.Handle, Key, Shift);
  Inherited;  
end;

procedure TCashFra.b_exitClick(Sender: TObject);
begin
  TFinOrderRigthFrm(AOwer).ModalResult := id_ok;

end;

procedure TCashFra.b_printClick(Sender: TObject);
begin
  TFinOrderRigthFrm(AOwer).Save2ServerSplit;
end;

procedure TCashFra.ce_paidEnter(Sender: TObject);
begin
  {if TFinOrderRigthFrm(AOwer).ShowCashFrm=nil then
  begin
    TFinOrderRigthFrm(AOwer).ShowCashFrm := TShowCashFrm.Create(AOwer);
    TFinOrderRigthFrm(AOwer).ShowCashFrm.Cash := self;
  end;
  TFinOrderRigthFrm(AOwer).ShowCashFrm.Left := (Screen.Width-TFinOrderRigthFrm(AOwer).ShowCashFrm.Width-1);
  TFinOrderRigthFrm(AOwer).ShowCashFrm.Top := 1;
  //ShowCashFrm.Width := Screen.Width-200;
  //ShowCashFrm.Height := Screen.Height-200;
  TFinOrderRigthFrm(AOwer).ShowCashFrm.led_play1.Caption := FormatCurr('#,##0.00', ce_paying.Value);
  TFinOrderRigthFrm(AOwer).ShowCashFrm.Show;}
end;

procedure TCashFra.ce_paidExit(Sender: TObject);
begin
//  TFinOrderRigthFrm(AOwer).ShowCashFrm.Hide;
end;

procedure TCashFra.b_addClick(Sender: TObject);
begin
  md_cash.Insert;
  cxDBLookupComboBox1.Enabled := true;
  cxDBTextEdit1.Enabled := true;
  cxDBCurrencyEdit1.Enabled := true;

  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_del.Enabled := false;
  b_save.Enabled := true;
  b_cancel.Enabled := true;
  
end;

procedure TCashFra.b_editClick(Sender: TObject);
begin
  md_cash.Edit;
  cxDBLookupComboBox1.Enabled := true;
  cxDBTextEdit1.Enabled := true;
  cxDBCurrencyEdit1.Enabled := true;

  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_del.Enabled := false;
  b_save.Enabled := true;
  b_cancel.Enabled := true;
end;

procedure TCashFra.b_delClick(Sender: TObject);
begin
  if md_cash.RecordCount>0 then
    md_cash.Delete;
end;

procedure TCashFra.b_saveClick(Sender: TObject);
begin
  md_cash.Post;
  cxDBLookupComboBox1.Enabled := false;
  cxDBTextEdit1.Enabled := false;
  cxDBCurrencyEdit1.Enabled := false;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_del.Enabled := true;
  b_save.Enabled := false;
  b_cancel.Enabled := false;
end;

procedure TCashFra.b_cancelClick(Sender: TObject);
begin
  md_cash.cancel;
  cxDBLookupComboBox1.Enabled := false;
  cxDBTextEdit1.Enabled := false;
  cxDBCurrencyEdit1.Enabled := false;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_del.Enabled := true;
  b_save.Enabled := false;
  b_cancel.Enabled := false;
end;

end.
