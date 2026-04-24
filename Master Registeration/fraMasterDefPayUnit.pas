unit fraMasterDefPayUnit;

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
  cxTextEdit, cxMaskEdit, cxButtonEdit, HisComboBox, StdCtrls, Menus, cxButtons,
  dxSkinscxPCPainter, cxPC, cxSpinEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxDBLookupComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, DBClient, commonkhs, cxCurrencyEdit,
  dxSkinsDefaultPainters, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxPCdxBarPopupMenu, cxNavigator;

type
  TMasterDefPay = class(TFrame)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    b_search: TcxButton;
    cxPageControl3: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    e_fn_des: TcxTextEdit;
    hbe_code: THisButtonEdit;
    b_add: TcxButton;
    b_edit: TcxButton;
    b_save: TcxButton;
    b_cancel: TcxButton;
    b_del: TcxButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1fn_cd: TcxGridDBColumn;
    cxGrid1DBTableView1fn_amt: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cds_def_pay: TClientDataSet;
    ds_def_pay: TDataSource;
    ce_amt: TcxCurrencyEdit;
    cds_update: TClientDataSet;
    cxGrid1DBTableView1CompanyDes: TcxGridDBColumn;
    Label31: TLabel;
    e_hospital_cd: THisButtonEdit;
    e_hospital: TcxTextEdit;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1fn_Des: TcxGridDBColumn;
    e_pay_cd: THisButtonEdit;
    e_pay_des: TcxTextEdit;
    Label1: TLabel;
    procedure b_searchClick(Sender: TObject);
    procedure b_addClick(Sender: TObject);
    procedure b_editClick(Sender: TObject);
    procedure b_cancelClick(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure cds_def_payAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
    FPayCode: string;
    FNevigator: TNevigator;
    procedure SetPayCode(const Value: string);
    procedure SetNevigator(const Value: TNevigator);
    property PayCode: string read FPayCode write SetPayCode;
    property Nevigator: TNevigator read FNevigator write SetNevigator;
    procedure Add;
    procedure Edit;
    procedure Delete;
    procedure Cancel;
    function Save: Boolean;
    function SaveEdit: Boolean;
    procedure DefaultButton;
  public
    { Public declarations }
    OpenSTS: boolean;
    procedure Default;
    procedure Init;
  end;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TMasterDefPay.Add;
begin
  hbe_code.Enabled := true;
  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_cancel.Enabled := true;
  b_del.Enabled := false;
  b_save.Enabled := true;
end;

procedure TMasterDefPay.b_addClick(Sender: TObject);
begin
  Nevigator := ntAdd;
end;

procedure TMasterDefPay.b_cancelClick(Sender: TObject);
begin
  Nevigator := ntNone;
end;

procedure TMasterDefPay.b_editClick(Sender: TObject);
begin
  Nevigator := ntEdit;
end;

procedure TMasterDefPay.b_saveClick(Sender: TObject);
begin
  if Nevigator=ntAdd then
    if Save then
    begin
      Nevigator := ntNone;
    end;
  if Nevigator=ntEdit then
    if SaveEdit then
    begin
      Nevigator := ntNone;
    end;
end;

procedure TMasterDefPay.b_searchClick(Sender: TObject);
begin
  Default;
end;

procedure TMasterDefPay.Cancel;
begin
  Default;
  //DefaultButton;
end;

procedure TMasterDefPay.cds_def_payAfterScroll(DataSet: TDataSet);
begin
  e_hospital_cd.Text := DataSet.FieldByName('pb_cmp_cd').AsString;
  e_hospital_cd.ExitControl;
  hbe_code.Text := DataSet.FieldByName('fn_cd').AsString;
  hbe_code.ExitControl;
  e_pay_cd.Text := DataSet.FieldByName('fn_pay_cd').AsString;
  e_pay_cd.ExitControl;
  ce_amt.Value := DataSet.FieldByName('fn_amt').AsFloat;
end;

procedure TMasterDefPay.Default;
begin
  {PayCode := trim(e_pay_cd.Text);
  if trim(PayCode)='' then
  begin
    ShowMessage('ต้องคีย์สิทธิ์');
    exit;
  end;}
  OpenSTS := true;
  cds_def_pay.Close;
  cds_def_pay.CommandText := 'select * from v_FNM_DEFAULT_PAID order by pb_cmp_id ';
  //cds_def_pay.CommandText := 'select * from FNM_DEFAULT_PAID where fn_pay_cd='+QtdStr(PayCode, ' and fn_sts='''' ');
  cds_def_pay.Open;
  DefaultButton;
end;

procedure TMasterDefPay.DefaultButton;
begin
  b_add.Enabled := true;
  if cds_def_pay.IsEmpty then
  begin
    b_edit.Enabled := false;
    b_del.Enabled := false;
  end
  else
  begin
    b_edit.Enabled := true;
    b_del.Enabled := true;
  end;
  b_cancel.Enabled := false;
  b_save.Enabled := false;
end;

procedure TMasterDefPay.Delete;
begin

end;

procedure TMasterDefPay.Edit;
begin
  hbe_code.Enabled := true;
  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_cancel.Enabled := true;
  b_del.Enabled := false;
  b_save.Enabled := true;
end;

procedure TMasterDefPay.Init;
begin

end;

function TMasterDefPay.Save: boolean;
begin
  result := false;
  cds_update.Close;
  cds_update.CommandText := 'insert into FNM_DEFAULT_PAID(pb_cmp_cd, fn_pay_cd, fn_cd, fn_amt, pb_user_create, pb_user_last, pb_user_now)'+
    'values('+QtdStr(e_hospital_cd.Text)+QtdStr(e_pay_cd.Text)+QtdStr(hbe_code.Text)+QtdStr(ce_amt.Value)+QtdStr(user.pb_user_cd)+
    QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
  try
    cds_update.Execute;
    result := true;
  except
    on e: Exception do
      ShowMessage(e.Message);
  end;
end;

function TMasterDefPay.SaveEdit: Boolean;
begin
  result := false;
  cds_update.Close;
  cds_update.CommandText := 'update FNM_DEFAULT_PAID set fn_cd='+
    QtdStr(hbe_code.Text, ', fn_amt=')+
    QtdStr(ce_amt.Value, 12, 2, ', pb_user_now=pb_user_last, pb_user_last=')+
    QtdStr(user.pb_user_cd, ', fn_pay_cd=')+
    QtdStr(e_pay_cd.Text, ' where id=')+cds_def_pay.FieldByName('id').AsString;
  try
    cds_update.Execute;
    result := true;
  except
    on e: Exception do
      ShowMessage(e.Message);
  end;
end;

procedure TMasterDefPay.SetNevigator(const Value: TNevigator);
begin
  case Value of
      ntAdd: begin
        Add;
        hbe_code.Text := '';
        hbe_code.ExitControl;
        e_hospital_cd.Text := '';
        e_hospital_cd.ExitControl;
        e_pay_cd.Text := '';
        e_pay_cd.ExitControl;
        ce_amt.Value := 0;
        FNevigator := Value;
        b_search.Enabled := false;
        e_pay_cd.Enabled := true;
        hbe_code.Enabled := true;
        e_hospital_cd.Enabled := true;
        ce_amt.Enabled := true;
      end;
      ntEdit: begin
        Edit;
        FNevigator := Value;
        b_search.Enabled := false;
        e_pay_cd.Enabled := true;
        hbe_code.Enabled := true;
        //e_hospital_cd.Enabled := true;
        ce_amt.Enabled := true;
      end;
      ntNone: begin
        cds_def_pay.Close;
        //cds_def_pay.CommandText := 'select * from FNT_DEFAULT_PAY where fn_pay_cd2='+QtdStr(PayCode, ' and fn_sts='''' ');
        cds_def_pay.CommandText := 'select * from v_FNM_DEFAULT_PAID order by pb_cmp_id ';
        cds_def_pay.Open;
        DefaultButton;
        FNevigator := Value;
        b_search.Enabled := true;
        e_pay_cd.Enabled := false;
        hbe_code.Enabled := false;
        e_hospital_cd.Enabled := false;
        ce_amt.Enabled := false;
      end;
  end;
end;

procedure TMasterDefPay.SetPayCode(const Value: string);
begin
  FPayCode := Value;
end;

end.
