unit MasterPayTypeUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxPC, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxContainer, StdCtrls, cxTextEdit, cxMaskEdit, cxButtonEdit,
  HisComboBox, cxCheckBox, Menus, cxButtons, commonkhs, DBClient,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxNavigator, cxPCdxBarPopupMenu;

type
  TFraMasterPayType = class(TFrame)
    gPayMessageTypeDBTableView1: TcxGridDBTableView;
    gPayMessageTypeLevel1: TcxGridLevel;
    gPayMessageType: TcxGrid;
    pcMain: TcxPageControl;
    gPayMessageTypeCompany: TcxGridDBColumn;
    gPayMessageTypeShow: TcxGridDBColumn;
    gPayMessageTypeShowMessage: TcxGridDBColumn;
    gPayMessageTypePay: TcxGridDBColumn;
    cxTabSheet1: TcxTabSheet;
    e_hospital_cd: THisButtonEdit;
    e_hospital: TcxTextEdit;
    Label31: TLabel;
    Label131: TLabel;
    e_right_cd: THisButtonEdit;
    e_right: TcxTextEdit;
    cbShowMessage: TcxCheckBox;
    eShowMessage: TcxTextEdit;
    Label1: TLabel;
    bAdd: TcxButton;
    bEdit: TcxButton;
    bSave: TcxButton;
    bDelete: TcxButton;
    cdsPayMessage: TClientDataSet;
    dsPayMessage: TDataSource;
    cdsSaveOrUpdate: TClientDataSet;
    bCancel: TcxButton;
    procedure bAddClick(Sender: TObject);
    procedure bEditClick(Sender: TObject);
    procedure cdsPayMessageAfterScroll(DataSet: TDataSet);
    procedure e_hospital_cdExit(Sender: TObject);
    procedure e_right_cdExit(Sender: TObject);
    procedure cbShowMessageExit(Sender: TObject);
    procedure eShowMessageExit(Sender: TObject);
    procedure bCancelClick(Sender: TObject);
    procedure bSaveClick(Sender: TObject);
  private
    { Private declarations }
    FShowMessage: string;
    FShowStatus: boolean;
    FCompanyCode: string;
    FFinanceCode: string;
    Nevigator: TNevigator;
    FirstActivate: boolean;
    FID: integer;
    procedure SetCompanyCode(const Value: string);
    procedure SetFinanceCode(const Value: string);
    procedure SetShowMessage(const Value: string);
    procedure SetShowStatus(const Value: boolean);
    procedure Edit;
    procedure Add;
    procedure Cancel;
    procedure Delete;
    procedure SaveOrUpdate;
    procedure EnableControl;
    procedure DisableControl;
    procedure GetPayShow;
    procedure SetID(const Value: integer);
  public
    //constructor Create(AOwner: );
    constructor Create(AOwner: TComponent); override;
    procedure CommandExec;
    property ID: integer read FID write SetID;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property FinanceCode: string read FFinanceCode write SetFinanceCode;
    property ShowStatus: boolean read FShowStatus write SetShowStatus;
    property ShowMessage: string read FShowMessage write SetShowMessage;
  end;

implementation

uses dmMasterUnit;

{$R *.dfm}

{ TFraMasterPayType }

procedure TFraMasterPayType.Add;
begin
  Nevigator := ntAdd;
  EnableControl;
  CompanyCode := '';
  FinanceCode := '';
  ShowMessage := '';
  ShowStatus := true;
end;

procedure TFraMasterPayType.bAddClick(Sender: TObject);
begin
  Add;
end;

procedure TFraMasterPayType.bCancelClick(Sender: TObject);
begin
  Cancel;
end;

procedure TFraMasterPayType.bEditClick(Sender: TObject);
begin
  Edit;
end;

procedure TFraMasterPayType.bSaveClick(Sender: TObject);
begin
  SaveOrUpdate;
end;

procedure TFraMasterPayType.Cancel;
begin
  {e_hospital_cd.Text := cdsPayMessage.FieldByName('pb_cmp_cd').AsString;
  e_hospital_cd.
  e_right_cd.Text := cdsPayMessage.FieldByName('fn_pay_cd').AsString;
  cbShowMessage.Text := cdsPayMessage.FieldByName('fn_show_sts').AsString='T';
  eShowMessage.Text := cdsPayMessage.FieldByName('fn_show_message').AsString;}
  cdsPayMessageAfterScroll(cdsPayMessage);
  DisableControl;
end;

procedure TFraMasterPayType.cbShowMessageExit(Sender: TObject);
begin
  ShowStatus := TcxCheckBox(Sender).Checked;
end;

procedure TFraMasterPayType.cdsPayMessageAfterScroll(DataSet: TDataSet);
begin
  CompanyCode := DataSet.FieldByName('pb_cmp_cd').AsString;
  FinanceCode := DataSet.FieldByName('fn_pay_cd').AsString;
  ShowStatus := DataSet.FieldByName('fn_show_sts').AsString='T';
  ShowMessage := DataSet.FieldByName('fn_show_message').AsString;
end;

procedure TFraMasterPayType.CommandExec;
begin
  if not FirstActivate then
  begin
    GetPayShow;
    FirstActivate := true;
  end;
end;

constructor TFraMasterPayType.Create(AOwner: TComponent);
begin
  inherited;
  FirstActivate := false;
end;

procedure TFraMasterPayType.Delete;
begin

end;

procedure TFraMasterPayType.DisableControl;
begin
  e_hospital_cd.Enabled := false;
  e_right_cd.Enabled := false;
  cbShowMessage.Enabled := false;
  eShowMessage.Enabled := false;
  gPayMessageType.Enabled := true;
  bAdd.Enabled := true;
  bEdit.Enabled := true;
  bSave.Enabled := false;
  bDelete.Enabled := true;
  bCancel.Enabled := false;
end;

procedure TFraMasterPayType.Edit;
begin
  Nevigator := ntEdit;
  EnableControl;
  e_hospital_cd.Enabled := false;
  e_right_cd.Enabled := false;
end;

procedure TFraMasterPayType.EnableControl;
begin
  e_hospital_cd.Enabled := true;
  e_right_cd.Enabled := true;
  cbShowMessage.Enabled := true;
  eShowMessage.Enabled := true;
  gPayMessageType.Enabled := false;
  bAdd.Enabled := false;
  bEdit.Enabled := false;
  bSave.Enabled := true;
  bDelete.Enabled := false;
  bCancel.Enabled := true;
end;

procedure TFraMasterPayType.eShowMessageExit(Sender: TObject);
begin
  ShowMessage := TcxTextEdit(Sender).Text;
end;

procedure TFraMasterPayType.e_hospital_cdExit(Sender: TObject);
begin
  CompanyCode := THisButtonEdit(Sender).Text;
end;

procedure TFraMasterPayType.e_right_cdExit(Sender: TObject);
begin
  FinanceCode := THisButtonEdit(Sender).Text;
end;

procedure TFraMasterPayType.GetPayShow;
begin
  cdsPayMessage.Close;
  cdsPayMessage.CommandText := 'select * from v_fnm_pay_show order by pb_cmp_cd, fn_pay_cd';
  cdsPayMessage.Open;
end;

procedure TFraMasterPayType.SaveOrUpdate;
var
  fn_show_sts: string;
begin
  if Nevigator=ntAdd then
  begin
    CompanyCode := e_hospital_cd.Text;
    FinanceCode := e_right_cd.Text;
    ShowStatus := cbShowMessage.Checked;
    ShowMessage := eShowMessage.Text;
    fn_show_sts := '';
    if ShowStatus then
      fn_show_sts := 'T';
    cdsSaveOrUpdate.CommandText := 'insert into fnm_pay_show(pb_cmp_cd, fn_pay_cd, fn_show_sts, '+
      'fn_show_message, pb_user_create, pb_user_last, pb_user_now)values('+
      QtdStr(CompanyCode)+QtdStr(FinanceCode)+QtdStr(fn_show_sts)+QtdStr(ShowMessage)+
      QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
    cdsSaveOrUpdate.Execute;
    GetPayShow;
  end
  else
  if Nevigator=ntEdit then
  begin
    CompanyCode := e_hospital_cd.Text;
    FinanceCode := e_right_cd.Text;
    ShowStatus := cbShowMessage.Checked;
    ShowMessage := eShowMessage.Text;
    ID := cdsPayMessage.FieldByName('ID').AsInteger;
    fn_show_sts := '';
    if ShowStatus then
      fn_show_sts := 'T';
    cdsSaveOrUpdate.CommandText := 'update fnm_pay_show set fn_show_sts='+QtdStr(fn_show_sts)+
      'fn_show_message='+QtdStr(ShowMessage, ' where ID=')+QtdStr(ID, '');
    cdsSaveOrUpdate.Execute;
    GetPayShow;
  end;
  Nevigator := ntNone;
  DisableControl;
end;

procedure TFraMasterPayType.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
  e_hospital_cd.Text := FCompanyCode;
  e_hospital_cd.ExitControl;
end;

procedure TFraMasterPayType.SetFinanceCode(const Value: string);
begin
  FFinanceCode := Value;
  e_right_cd.Text := FFinanceCode;
  e_right_cd.ExitControl;
end;

procedure TFraMasterPayType.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TFraMasterPayType.SetShowMessage(const Value: string);
begin
  FShowMessage := Value;
  eShowMessage.Text := FShowMessage;
end;

procedure TFraMasterPayType.SetShowStatus(const Value: boolean);
begin
  FShowStatus := Value;
  cbShowMessage.Checked := FShowStatus;
end;

end.
