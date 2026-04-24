unit frmARBelowHNUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RzBckgnd, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxLookAndFeelPainters,
  cxCurrencyEdit, StdCtrls, cxButtons, cxDropDownEdit, cxCalendar,
  cxTextEdit, cxContainer, cxMaskEdit, cxButtonEdit, HisComboBox, cxPC,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, AdvGlassButton,
  cxImage, cxLookAndFeels, DBClient, CommonKHS, ExtCtrls, DBCtrls, cxDBEdit,
  ExtDlgs, Grids, DBGrids, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkSide, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, jpeg,
  EnDiGrph, EnMisc, EnScan, AdvSmoothImageListBox, DBAdvSmoothImageListBox,
  GDIPPictureContainer, AdvOfficeImage, dxSkinDarkRoom, dxSkinFoggy,
  dxSkinSeven, dxSkinSharp, cxMemo, cxCheckBox, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator,
  cxPCdxBarPopupMenu, ComCtrls, dxCore, cxDateUtils;

type
  TfrmARBelowHN = class(TForm)
    g_rigth: TcxGrid;
    g_rigthDBTableView1: TcxGridDBTableView;
    g_rigthDBTableView1Column2: TcxGridDBColumn;
    g_rigthDBTableView1Column3: TcxGridDBColumn;
    g_rigthDBTableView1Column4: TcxGridDBColumn;
    g_rigthDBTableView1Column5: TcxGridDBColumn;
    g_rigthDBTableView1Column6: TcxGridDBColumn;
    g_rigthDBTableView1Column7: TcxGridDBColumn;
    g_rigthDBTableView1Column8: TcxGridDBColumn;
    g_rigthLevel1: TcxGridLevel;
    cxPageControl4: TcxPageControl;
    cxTabSheet7: TcxTabSheet;
    Label23: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    e_ar_cd: THisButtonEdit;
    e_ar1: TcxTextEdit;
    de_start: TcxDateEdit;
    de_end: TcxDateEdit;
    ce_acci_amount: TcxCurrencyEdit;
    ce_opd_amount: TcxCurrencyEdit;
    ce_er_amount: TcxCurrencyEdit;
    ce_ipd_amount: TcxCurrencyEdit;
    cds_image: TClientDataSet;
    ds_load: TDataSource;
    cds_load: TClientDataSet;
    cds_update: TClientDataSet;
    t_main: TTimer;
    g_rigthDBTableView1Column9: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cs_close: TcxStyle;
    opd_open: TOpenPictureDialog;
    m_image: TcxImage;
    Label52: TLabel;
    Label1: TLabel;
    l_hn_local: TLabel;
    l_ptname: TLabel;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    gb_add: TcxButton;
    gb_edit: TcxButton;
    gb_cancel: TcxButton;
    gb_save: TcxButton;
    b_add: TcxButton;
    gb_close_sts: TcxButton;
    b_close: TcxButton;
    g_rigthDBTableView1Column1: TcxGridDBColumn;
    ic_image: TcxImageCollection;
    b_prev: TcxButton;
    b_next: TcxButton;
    b_edit: TcxButton;
    b_del: TcxButton;
    l_page: TLabel;
    dbi_image: TcxDBImage;
    ds_image: TDataSource;
    b_scan: TcxButton;
    b_scan_setup: TcxButton;
    DBAdvSmoothImageListBox1: TDBAdvSmoothImageListBox;
    AdvOfficeImage1: TAdvOfficeImage;
    Label2: TLabel;
    Label3: TLabel;
    de_BEGINCONTRACT: TcxDateEdit;
    de_ENDCONTRACT: TcxDateEdit;
    mm_contract: TcxMemo;
    cds_update_image: TClientDataSet;
    b_ok: TcxButton;
    b_ar_picture: TcxButton;
    cb_ar_default: TcxCheckBox;
    cds_procedure: TClientDataSet;
    IntegerField4: TIntegerField;
    StringField58: TStringField;
    StringField59: TStringField;
    StringField60: TStringField;
    StringField61: TStringField;
    StringField62: TStringField;
    StringField63: TStringField;
    StringField64: TStringField;
    StringField65: TStringField;
    StringField66: TStringField;
    StringField67: TStringField;
    StringField68: TStringField;
    StringField69: TStringField;
    StringField70: TStringField;
    DateField3: TDateField;
    TimeField3: TTimeField;
    StringField71: TStringField;
    StringField72: TStringField;
    StringField73: TStringField;
    StringField74: TStringField;
    StringField75: TStringField;
    FloatField3: TFloatField;
    StringField76: TStringField;
    StringField77: TStringField;
    StringField78: TStringField;
    StringField79: TStringField;
    StringField80: TStringField;
    StringField81: TStringField;
    StringField82: TStringField;
    StringField83: TStringField;
    StringField84: TStringField;
    StringField85: TStringField;
    StringField86: TStringField;
    StringField87: TStringField;
    StringField88: TStringField;
    StringField89: TStringField;
    SQLTimeStampField3: TSQLTimeStampField;
    SQLTimeStampField4: TSQLTimeStampField;
    StringField90: TStringField;
    g_rigthDBTableView1Column10: TcxGridDBColumn;
    cb_sequence: TcxComboBox;
    Label4: TLabel;
    cds_check: TClientDataSet;
    procedure FormShow(Sender: TObject);
    procedure gb_addClick(Sender: TObject);
    procedure gb_editClick(Sender: TObject);
    procedure gb_cancelClick(Sender: TObject);
    procedure gb_saveClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure t_mainTimer(Sender: TObject);
    procedure de_startKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure g_rigthDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gb_close_stsClick(Sender: TObject);
    procedure cds_loadAfterScroll(DataSet: TDataSet);
    procedure b_add1Click(Sender: TObject);
    procedure b_prevClick(Sender: TObject);
    procedure b_nextClick(Sender: TObject);
    procedure b_addClick(Sender: TObject);
    procedure b_scanClick(Sender: TObject);
    procedure b_scan_setupClick(Sender: TObject);
    procedure e_ar_cdExit(Sender: TObject);
    procedure g_rigthDBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure b_ar_pictureClick(Sender: TObject);
    procedure g_rigthDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
  private
    FNevigator: TNevigator;
    FHN: string;
    FHN_LOCAL: string;
    FRoworder: Integer;
    FPTNAME: string;
    FPictureNumber: integer;
    procedure SetNevigator(const Value: TNevigator);
    procedure SetHN(const Value: string);
    procedure SetHN_LOCAL(const Value: string);
    procedure SetRoworder(const Value: Integer);
    procedure SetPTNAME(const Value: string);
    procedure SetPictureNumber(const Value: integer);
    function check_dup_sequence(sequence, hn: string): boolean;
    { Private declarations }
  public
    { Public declarations }
    sText: string;
    procedure SetARDefalut;
    procedure SaveAdd;
    procedure SaveEdit;
    procedure GetData(AHN: String);
    procedure GetClose;
    procedure OnAcquire( const DibHandle    : THandle;
                               const XDpi         : Word;
                               const YDpi         : Word;
                               const CallBackData : LongInt );
    property HN: string read FHN write SetHN;
    property Roworder: Integer read FRoworder write SetRoworder;
    property HN_LOCAL: string read FHN_LOCAL write SetHN_LOCAL;
    property Nevigator: TNevigator read FNevigator write SetNevigator default ntNone;
    property PTNAME: string read FPTNAME write SetPTNAME;
    property PictureNumber: integer read FPictureNumber write SetPictureNumber;
  end;

var
  frmARBelowHN: TfrmARBelowHN;

implementation

uses dmMasterUnit, frmARPictureUnit;

{$R *.dfm}

procedure TfrmARBelowHN.FormShow(Sender: TObject);
begin
  //
  //t_main.Enabled := true;
end;

procedure TfrmARBelowHN.SetNevigator(const Value: TNevigator);
var
  P: TPicture;
  V: TNevigator;
begin
  if FNevigator<>Value then
  begin
    V := FNevigator;
    FNevigator := Value;
    case FNevigator of
      ntNone: begin
                g_rigth.Enabled := true;
                gb_add.Enabled := true;
                if cds_load.Active then
                  gb_edit.Enabled := not cds_load.IsEmpty;
                gb_cancel.Enabled := false;
                gb_close_sts.Enabled := false;
                gb_save.Enabled := false;
                b_scan.Enabled := false;
                e_ar_cd.Enabled := false;
                de_start.Enabled := false;
                de_end.Enabled := false;
                ce_acci_amount.Enabled := false;
                ce_opd_amount.Enabled := false;
                ce_er_amount.Enabled := false;
                ce_ipd_amount.Enabled := false;
                b_add.Enabled := false;
                cb_ar_default.Enabled := false;
                cb_sequence.Enabled := false;
                cds_loadAfterScroll(cds_load);
              end;
      ntAdd:  begin
                g_rigth.Enabled := false;
                gb_add.Enabled := false;
                gb_edit.Enabled := false;
                gb_cancel.Enabled := true;
                gb_close_sts.Enabled := false;
                gb_save.Enabled := true;
                b_scan.Enabled := true;
                ic_image.Items.Clear;
                m_image.Clear;
                FPictureNumber := 0;
                PictureNumber := 0;
                e_ar_cd.Enabled := true;
                b_scan_setup.Enabled := true;
                de_start.Enabled := true;
                de_end.Enabled := true;
                ce_acci_amount.Enabled := true;
                ce_opd_amount.Enabled := true;
                ce_er_amount.Enabled := true;
                ce_ipd_amount.Enabled := true;
                b_add.Enabled := true;
                cb_ar_default.Enabled := true;

                cb_sequence.Enabled := true;
                cb_sequence.ItemIndex := -1;

                e_ar_cd.Text := '';
                de_start.Date := dm_master.GetDateTime;
                de_end.Date := de_start.Date;
                e_ar_cd.ExitControl;
                ce_acci_amount.Value := 0;
                ce_opd_amount.Value := 0;
                ce_er_amount.Value := 0;
                ce_ipd_amount.Value := 0;
                P := TPicture.Create;
                m_image.Picture.Assign(P);
                P.Free;
              end;
      ntEdit: begin
                g_rigth.Enabled := false;
                gb_add.Enabled := false;
                gb_edit.Enabled := false;
                gb_cancel.Enabled := true;
                gb_close_sts.Enabled := false;
                gb_save.Enabled := true;
                b_scan.Enabled := true;
                roworder := cds_load.FieldByName('id').AsInteger;
                e_ar_cd.Enabled := true;
                b_scan_setup.Enabled := true;
                de_start.Enabled := true;
                de_end.Enabled := true;
                ce_acci_amount.Enabled := true;
                ce_opd_amount.Enabled := true;
                ce_er_amount.Enabled := true;
                ce_ipd_amount.Enabled := true;
                b_add.Enabled := true;
                cb_ar_default.Enabled := true;
                cb_sequence.Enabled := true;
              end;
      ntCloseSTS:
              begin

              end;
      ntSave: begin
                if V=ntAdd then
                  SaveAdd
                else
                if V=ntEdit then
                  SaveEdit;

                g_rigth.Enabled := true;
                gb_add.Enabled := true;
                if cds_load.Active then
                  gb_edit.Enabled := not cds_load.IsEmpty;
                gb_cancel.Enabled := false;
                gb_close_sts.Enabled := false;
                gb_save.Enabled := false;
                b_scan.Enabled := false;
                e_ar_cd.Enabled := false;
                de_start.Enabled := false;
                de_end.Enabled := false;
                ce_acci_amount.Enabled := false;
                ce_opd_amount.Enabled := false;
                ce_er_amount.Enabled := false;
                ce_ipd_amount.Enabled := false;
                b_add.Enabled := false;
                cb_ar_default.Enabled := false;
                cb_sequence.Enabled := false;
              end;
    end;
  end;
end;

procedure TfrmARBelowHN.gb_addClick(Sender: TObject);
begin
  Nevigator := ntAdd;
  Roworder := -1;
end;

procedure TfrmARBelowHN.gb_editClick(Sender: TObject);
begin
  Nevigator := ntEdit;
  //Roworder := -1;
end;

procedure TfrmARBelowHN.gb_cancelClick(Sender: TObject);
begin
  Nevigator := ntNone;
end;

procedure TfrmARBelowHN.gb_saveClick(Sender: TObject);
begin
  Nevigator := ntSave;
end;

function TfrmARBelowHN.check_dup_sequence(sequence, hn: string): boolean;
var
  s: string;
begin
  cds_check.Close;
  result := false;
  s := 'select count(*) xcount from fnm_ar '
    +'where op_hn = '''+hn+''' and op_importance = '+sequence+' and op_sts <> ''F'' ';
  cds_check.CommandText := s;
  cds_check.Open;
  if cds_check.FieldByName('xcount').AsInteger > 0 then
    result := true;
end;

procedure TfrmARBelowHN.SaveAdd;
begin
  if trim(e_ar_cd.Text)='' then
  begin
    MessageDlg('ไม่มีคู่สัญญา', mtError, [mbOK], 0);
    e_ar_cd.SetFocus;
    exit;
  end;
  if trim(de_start.Text)='' then
  begin
    MessageDlg('ไม่มีวันที่เริ่มต้น', mtError, [mbOK], 0);
    e_ar_cd.SetFocus;
    exit;
  end;
  if trim(de_end.Text)='' then
  begin
    MessageDlg('ไม่มีวันที่สิ้นสุด', mtError, [mbOK], 0);
    de_end.SetFocus;
    exit;
  end;

  if check_dup_sequence(cb_sequence.Text, HN) = true then
  begin
    Nevigator := ntAdd;
//    MessageDlg('ลำดับการใช้งานซ้ำ', mtError, [mbOK], 0);
    cb_sequence.SetFocus;
    raise Exception.Create('ลำดับการใช้งานซ้ำ');
//    exit;
  end;

  {cds_update.Close;
  cds_update.CommandText := 'insert into FNM_AR(PB_CMP_CD, OP_HN, '+
  'OP_AR_CD, OP_START, OP_END, OP_ACCI_AMOUNT, OP_OPD_AMOUNT, OP_IPD_AMOUNT, OP_ER_AMOUNT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, OP_STS) '+
  'values (:PB_CMP_CD, :OP_HN, '+
  ':OP_AR_CD, :OP_START, :OP_END, :OP_ACCI_AMOUNT, :OP_OPD_AMOUNT, :OP_IPD_AMOUNT, :OP_ER_AMOUNT, :PB_USER_CREATE, :PB_USER_CREATE, :PB_USER_CREATE, :OP_STS)';
  cds_update.Params.Clear;
  cds_update.Params.ParamByName('PB_CMP_CD').AsString := user.pb_cmp_cd;
  cds_update.Params.ParamByName('OP_HN').AsString := HN;
  cds_update.Params.ParamByName('OP_AR_CD').AsString := e_ar_cd.Text;
  cds_update.Params.ParamByName('OP_START').AsDate := de_start.Date;
  cds_update.Params.ParamByName('OP_END').AsDate := de_end.Date;
  cds_update.Params.ParamByName('OP_ACCI_AMOUNT').AsFloat := ce_acci_amount.Value;
  cds_update.Params.ParamByName('OP_OPD_AMOUNT').AsFloat := ce_opd_amount.Value;
  cds_update.Params.ParamByName('OP_IPD_AMOUNT').AsFloat := ce_ipd_amount.Value;
  cds_update.Params.ParamByName('OP_ER_AMOUNT').AsFloat := ce_er_amount.Value;
  cds_update.Params.ParamByName('PB_USER_CREATE').AsString := User.pb_user_cd;
  cds_update.Params.ParamByName('OP_STS').AsString := '';
  cds_update.Execute; }
  //cds_image.ApplyUpdates(-1);
  try
  sText := 'INSERT INTO FNM_AR '
        +'(PB_CMP_CD, OP_HN, OP_AR_CD, '
        +'OP_START, OP_END, OP_ACCI_AMOUNT, '
        +'OP_OPD_AMOUNT, OP_IPD_AMOUNT, OP_ER_AMOUNT, '
        +'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, '
        +'OP_STS, OP_IMPORTANCE) VALUES '
        +'('''+user.pb_cmp_cd+''', '''+HN+''', '''+e_ar_cd.Text+''', '
        +''''+FormatDateTime('yyyy-mm-dd 00:00:00',de_start.Date)+''', '''+FormatDateTime('yyyy-mm-dd 00:00:00',de_end.Date)+''', '+FormatFloat('0.##',ce_acci_amount.Value)+', '
        +''+FormatFloat('0.##',ce_opd_amount.Value)+', '+FormatFloat('0.##',ce_ipd_amount.Value)+', '+FormatFloat('0.##',ce_er_amount.Value)+', '
        +''''+User.pb_user_cd+''', '''+User.pb_user_cd+''', '''+User.pb_user_cd+''', '
        +''''', '+cb_sequence.Text+') ';
  cds_update.CommandText := sText;
  cds_update.Execute;
  except
    Nevigator := ntAdd;
  end;

  SetARDefalut;

  cds_load.Close;
  cds_load.Open;
end;

procedure TfrmARBelowHN.SaveEdit;
begin
  if (StrToInt(cb_sequence.Text) <> cds_load.FieldByName('op_importance').AsInteger) then
  begin
    if check_dup_sequence(cb_sequence.Text, HN) = true then
    begin
//      MessageDlg('ลำดับการใช้งานซ้ำ', mtError, [mbOK], 0);
      Nevigator := ntEdit;
      cb_sequence.SetFocus;
      raise Exception.Create('ลำดับการใช้งานซ้ำ');
//      exit;
    end;
  end;

  if trim(e_ar_cd.Text)='' then
  begin
    MessageDlg('ไม่มีคู่สัญญา', mtError, [mbOK], 0);
    e_ar_cd.SetFocus;
    exit;
  end;
  if trim(de_start.Text)='' then
  begin
    MessageDlg('ไม่มีวันที่เริ่มต้น', mtError, [mbOK], 0);
    e_ar_cd.SetFocus;
    exit;
  end;
  if trim(de_end.Text)='' then
  begin
    MessageDlg('ไม่มีวันที่สิ้นสุด', mtError, [mbOK], 0);
    de_end.SetFocus;
    exit;
  end;
  {cds_update.CommandText := 'update FNM_AR set '+
    'OP_AR_CD=:OP_AR_CD, OP_START=:OP_START, OP_END=:OP_END, OP_ACCI_AMOUNT=:OP_ACCI_AMOUNT, '+
    'OP_OPD_AMOUNT=:OP_OPD_AMOUNT, OP_IPD_AMOUNT=:OP_IPD_AMOUNT, OP_ER_AMOUNT=:OP_ER_AMOUNT, '+
    'PB_USER_LAST=PB_USER_NOW, PB_USER_NOW=:PB_USER_NOW

    where ID=:ID ';
//    'PB_USER_LAST=PB_USER_NOW, PB_USER_NOW=:PB_USER_NOW where roworder=:roworder ';
    cds_update.Params.ParamByName('OP_AR_CD').AsString := e_ar_cd.Text;
    cds_update.Params.ParamByName('OP_START').AsDate := de_start.Date;
    cds_update.Params.ParamByName('OP_END').AsDate := de_end.Date;
    cds_update.Params.ParamByName('OP_ACCI_AMOUNT').AsFloat := ce_acci_amount.Value;
    cds_update.Params.ParamByName('OP_OPD_AMOUNT').AsFloat := ce_opd_amount.Value;
    cds_update.Params.ParamByName('OP_IPD_AMOUNT').AsFloat := ce_ipd_amount.Value;
    cds_update.Params.ParamByName('OP_ER_AMOUNT').AsFloat := ce_er_amount.Value;
    cds_update.Params.ParamByName('PB_USER_NOW').AsString := User.pb_user_cd;
    cds_update.Params.ParamByName('ID').AsInteger := roworder; }
  try
  sText := 'UPDATE FNM_AR SET '
        +'OP_AR_CD = '''+e_ar_cd.Text+''', '
        +'OP_START = '''+FormatDateTime('yyyy-mm-dd 00:00:00',de_start.Date)+''', '
        +'OP_END = '''+FormatDateTime('yyyy-mm-dd 00:00:00',de_end.Date)+''','
        +'OP_ACCI_AMOUNT = '+FormatFloat('0.##',ce_acci_amount.Value)+', '
        +'OP_OPD_AMOUNT = '+FormatFloat('0.##',ce_opd_amount.Value)+', '
        +'OP_IPD_AMOUNT = '+FormatFloat('0.##',ce_ipd_amount.Value)+', '
        +'OP_ER_AMOUNT = '+FormatFloat('0.##',ce_er_amount.Value)+', '
        +'OP_IMPORTANCE = '+cb_sequence.Text+', '
        +'PB_USER_LAST = '''+User.pb_user_cd+''', '
        +'PB_USER_NOW = '''+User.pb_user_cd+''' '
        +'WHERE ID = '+IntToStr(roworder)+' ';
  cds_update.CommandText := sText;
  cds_update.Execute;

  except
    Nevigator := ntEdit;
  end;
  //cds_image.ApplyUpdates(-1);
  SetARDefalut;

  cds_load.Close;
  cds_load.Open;
end;

procedure TfrmARBelowHN.SetARDefalut;
var
  p: TParam;
begin
  if cb_ar_default.Checked then
  begin
    cds_procedure.CommandText := 'check_ar_default';
    cds_procedure.Params.Clear;
    p := cds_procedure.Params.CreateParam(ftString, 'pb_cmp_cd', ptInput);
    p.AsString := user.pb_cmp_cd;
    p := cds_procedure.Params.CreateParam(ftString, 'op_hn', ptInput);
    p.AsString := HN;
    p := cds_procedure.Params.CreateParam(ftString, 'OP_AR_CD', ptInput);
    p.AsString := e_ar_cd.Text;
    cds_procedure.Execute;
  end;
end;

procedure TfrmARBelowHN.SetHN(const Value: string);
begin
  FHN := Value;
  GetData(FHN);
end;

procedure TfrmARBelowHN.SetHN_LOCAL(const Value: string);
begin
  FHN_LOCAL := Value;
  l_hn_local.Caption := ConvertHN(FHN_LOCAL);
end;

procedure TfrmARBelowHN.FormCreate(Sender: TObject);
begin
  Nevigator := ntNone;
end;

procedure TfrmARBelowHN.SetRoworder(const Value: Integer);
begin
  FRoworder := Value;
end;

procedure TfrmARBelowHN.GetData(AHN: String);
begin
  cds_load.AfterScroll := nil;
  cds_load.close;
  cds_load.CommandText := 'select * from V_FNM_AR_M1 where pb_cmp_cd='''+user.pb_cmp_cd+''' and OP_HN='''+HN+''' and op_sts <> ''F'' '
//                         +'and OP_END >= '''+FormatDateTime('yyyy-mm-dd', dm_master.GetDateTime)+''' '
                         +'order by op_importance';
  cds_load.Open;
  cds_load.AfterScroll := cds_loadAfterScroll;
  cds_loadAfterScroll(cds_load);
end;

procedure TfrmARBelowHN.t_mainTimer(Sender: TObject);
begin
  t_main.Enabled := false;
  //WindowState := wsMaximized;
end;

procedure TfrmARBelowHN.de_startKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(handle, Key, Shift);
end;

procedure TfrmARBelowHN.e_ar_cdExit(Sender: TObject);
begin
  cds_update.CommandText := 'select * from bcar where code='+QuotedStr(e_ar_cd.Text);
  cds_update.Open;
  mm_contract.Text := cds_update.FieldByName('memo3').AsString;

  if cds_update.FieldByName('BEGINCONTRACT').AsDateTime = 0 then
    de_BEGINCONTRACT.EditValue := null
  else
    de_BEGINCONTRACT.Date := cds_update.FieldByName('BEGINCONTRACT').AsDateTime;

  if cds_update.FieldByName('ENDCONTRACT').AsDateTime = 0 then
    de_ENDCONTRACT.EditValue := null
  else
    de_ENDCONTRACT.Date := cds_update.FieldByName('ENDCONTRACT').AsDateTime;

  cds_update.Close;
end;

procedure TfrmARBelowHN.g_rigthDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  ModalResult := mrOk;
end;

procedure TfrmARBelowHN.g_rigthDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Sdate, Endate: tdatetime;
begin
  try
//    Sdate := StrToDate(FormatDateTime('dd/mm/yyyy',AViewInfo.GridRecord.Values[2]));
    endate := StrToDate(FormatDateTime('dd/mm/yyyy',AViewInfo.GridRecord.Values[4]));
    if (Endate < Date) then
      begin
        ACanvas.Font.Color :=  clRed;
      end;

    ACanvas.Canvas.FillRect(AViewInfo.Bounds);
  except

  end;
end;

procedure TfrmARBelowHN.g_rigthDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  //
  if (ARecord is TcxGridDataRow) then
  begin
    if (ARecord.Values[g_rigthDBTableView1Column9.Index]='F') then
    begin
      AStyle := cs_close;
    end;
  end;
end;

procedure TfrmARBelowHN.gb_close_stsClick(Sender: TObject);
begin
  cds_update.CommandText := 'update FNM_AR set op_sts=''F'' where id='+cds_load.FieldByName('id').AsString;
  cds_update.Execute;
  cds_load.Close;
  cds_load.Open;
end;

procedure TfrmARBelowHN.GetClose;
begin
  if cds_load.Active then
    if cds_load.FieldByName('op_sts').AsString='F' then
    begin
      gb_close_sts.Enabled := false;
      gb_edit.Enabled := false;
      //gb_image.Enabled := false;
    end
    else
    begin
      gb_close_sts.Enabled := not cds_load.IsEmpty;
      gb_edit.Enabled := true;
      //gb_image.Enabled := true;
    end;  
end;

procedure TfrmARBelowHN.cds_loadAfterScroll(DataSet: TDataSet);
var
  P: TPicture;
  B: TMemoryStream;
  A: TcxImageCollectionItem;
begin
  //cds_load.AfterScroll := nil;
  try
    GetClose;
    //e_right_cd.Text := DataSet.FieldByName('op_rigth_cd').AsString;
    e_ar_cd.Text := DataSet.FieldByName('op_ar_cd').AsString;
    de_start.Date := DataSet.FieldByName('op_start').AsDateTime;
    de_end.Date := DataSet.FieldByName('op_end').AsDateTime;
    ce_acci_amount.Value := DataSet.FieldByName('op_acci_amount').AsFloat;
    ce_opd_amount.Value := DataSet.FieldByName('op_opd_amount').AsFloat;
    ce_er_amount.Value := DataSet.FieldByName('op_er_amount').AsFloat;
    ce_ipd_amount.Value := DataSet.FieldByName('op_ipd_amount').AsFloat;
    cb_ar_default.Checked := DataSet.FieldByName('op_default').AsString = 'T';
    cb_sequence.Text := IntToStr(DataSet.FieldByName('op_importance').AsInteger);
    //e_right_cd.ExitControl;
    e_ar_cd.ExitControl;
    {cds_image.Close;
    cds_image.CommandText := 'select roworder, PB_CMP_CD, OP_HN, OP_AR_CD, FN_IMAGE, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW from fnm_ar_images where pb_cmp_cd=:pb_cmp_cd '+
    //cds_image.CommandText := 'select PB_CMP_CD, OP_HN, OP_AR_CD, FN_IMAGE, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW from fnm_ar_images where pb_cmp_cd=:pb_cmp_cd '+
      'and op_hn=:op_hn and '+
      'op_ar_cd=:op_ar_cd';
    cds_image.Params.ParamByName('pb_cmp_cd').AsString := user.pb_cmp_cd;
    cds_image.Params.ParamByName('op_hn').AsString := DataSet.FieldByName('op_hn').AsString;
    cds_image.Params.ParamByName('op_ar_cd').AsString := DataSet.FieldByName('op_ar_cd').AsString;
    cds_image.Open;}
  finally

  end;
end;

procedure TfrmARBelowHN.b_add1Click(Sender: TObject);
var
  J: TJPEGImage;
  B: TBitmap;
  A: TcxImageCollectionItem;
begin
  if opd_open.Execute then
  begin
    if UpperCase(ExtractFileExt(opd_open.FileName))='.BMP' then
    begin
      m_image.Picture.LoadFromFile(opd_open.FileName);
      A := ic_image.Items.Add;
      A.Tag := 1;
      A.Picture.Bitmap := m_image.Picture.Bitmap;
    end
    else
    if UpperCase(ExtractFileExt(opd_open.FileName))='.JPG' then
    begin
      J := TJPEGImage.Create;
      B := TBitmap.Create;
      J.LoadFromFile(opd_open.FileName);
      B.Assign(J);
      A := ic_image.Items.Add;
      A.Tag := 1;
      A.Picture.Bitmap := B;
      //m_image.Picture.Bitmap := B;
      J.Free;
      B.Free;
    end;
    PictureNumber := ic_image.Items.Count;
  end;

  {if Nevigator=ntEdit then
  begin
    if opd_open.Execute then
    begin
      if cds_image.IsEmpty then
      begin
        cds_image.Insert;
        cds_image.FieldByName('pb_cmp_cd').AsString := user.pb_cmp_cd;
        cds_image.FieldByName('op_hn').AsString := HN;
        cds_image.FieldByName('op_rigth_cd').AsString := e_right_cd.Text;
        cds_image.FieldByName('op_ar_cd').AsString := e_ar_cd.Text;
      end
      else
        cds_image.Edit;
      B := TMemoryStream.Create;
      B.LoadFromFile(opd_open.FileName);
      TBlobField(cds_image.FieldByName('fn_image')).LoadFromStream(B);
      m_image.Picture.LoadFromFile(opd_open.FileName);
      B.Free;
      cds_image.Post;
    end;
  end
  else
  begin
    if opd_open.Execute then
    begin
      cds_image.Insert;
      cds_image.FieldByName('pb_cmp_cd').AsString := user.pb_cmp_cd;
      cds_image.FieldByName('op_hn').AsString := HN;
      B := TMemoryStream.Create;
      B.LoadFromFile(opd_open.FileName);
      TBlobField(cds_image.FieldByName('fn_image')).LoadFromStream(B);
      m_image.Picture.LoadFromFile(opd_open.FileName);
      B.Free;
      cds_image.Post;
    end;
  end;}
end;

procedure TfrmARBelowHN.SetPTNAME(const Value: string);
begin
  FPTNAME := Value;
  l_ptname.Caption := FPTNAME;
end;

procedure TfrmARBelowHN.SetPictureNumber(const Value: integer);
begin
  if Value<1 then
  begin
    l_page.Caption := inttostr(FPictureNumber)+'/'+inttostr(ic_image.Count);
    exit;
  end;  
  {if Value > 0 then
  begin
    FPictureNumber := 1;
    m_image.Picture.Assign(ic_image.Items.Items[FPictureNumber].Picture);
    exit;
  end;}
  if Value>ic_image.Count then
  begin
    FPictureNumber := ic_image.Count;
    l_page.Caption := inttostr(FPictureNumber)+'/'+inttostr(ic_image.Count);
    Exit;
  end;

  if Value=ic_image.Count then
  begin
    FPictureNumber := ic_image.Count;
    m_image.Picture.Assign(ic_image.Items.Items[FPictureNumber-1].Picture);
    l_page.Caption := inttostr(FPictureNumber)+'/'+inttostr(ic_image.Count);
    exit;
  end;

  if Value<>FPictureNumber then
  begin
    FPictureNumber := Value;
    m_image.Picture.Assign(ic_image.Items.Items[FPictureNumber-1].Picture);
    l_page.Caption := inttostr(FPictureNumber)+'/'+inttostr(ic_image.Count);
  end;
end;

procedure TfrmARBelowHN.b_prevClick(Sender: TObject);
begin
  PictureNumber := PictureNumber-1;
end;

procedure TfrmARBelowHN.b_nextClick(Sender: TObject);
begin
  PictureNumber := PictureNumber+1;
end;

procedure TfrmARBelowHN.b_addClick(Sender: TObject);
var
  J: TJPEGImage;
  B: TBitmap;
  S: TMemoryStream;
begin
  {if opd_open.Execute then
  begin
    {B := TBitmap.Create;
    if UpperCase(ExtractFileExt(opd_open.FileName))='.BMP' then
    begin
      B.LoadFromFile(opd_open.FileName);
    end
    else
    if UpperCase(ExtractFileExt(opd_open.FileName))='.JPG' then
    begin
      J := TJPEGImage.Create;
      J.LoadFromFile(opd_open.FileName);
      B.Assign(J);
      J.Free;
    end;}
    //S := TMemoryStream.Create;
    //B.SaveToStream(S);
    //cds_image.Insert;
    //cds_image.FieldByName('pb_cmp_cd').AsString := user.pb_cmp_cd;
    //cds_image.FieldByName('op_hn').AsString := HN;
    //cds_image.FieldByName('op_ar_cd').AsString := e_ar_cd.Text;
    //TBlobField(cds_image.FieldByName('fn_image')).LoadFromStream(S);
    //cds_image.Post;
    //Roworder := Roworder-1;
    //cds_image.ApplyUpdates(-1);
    //B.Free;
    //S.Free;
    {cds_image.Close;
    cds_image.CommandText := 'select roworder, PB_CMP_CD, OP_HN, OP_AR_CD, FN_IMAGE, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW from fnm_ar_images where pb_cmp_cd=:pb_cmp_cd '+
    //cds_image.CommandText := 'select PB_CMP_CD, OP_HN, OP_AR_CD, FN_IMAGE, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW from fnm_ar_images where pb_cmp_cd=:pb_cmp_cd '+
      'and op_hn=:op_hn and '+
      'op_ar_cd=:op_ar_cd';
    cds_image.Params.ParamByName('pb_cmp_cd').AsString := user.pb_cmp_cd;
    cds_image.Params.ParamByName('op_hn').AsString := HN;
    cds_image.Params.ParamByName('op_ar_cd').AsString := e_ar_cd.Text;
    cds_image.Open;}
  //end;

  
end;

procedure TfrmARBelowHN.b_ar_pictureClick(Sender: TObject);
begin
  ARPictureExec(HN, HN_LOCAL, cds_load.FieldByName('op_ar_cd').AsString, cds_load.FieldByName('op_ar_des').AsString, PTNAME);
end;

procedure TfrmARBelowHN.b_scanClick(Sender: TObject);
var
  ScanInfo: TScanInfo;
begin
  if not Scanner.IsConfigured then
  begin
    ShowMessage('A scanner is not configured on your computer');
    Exit;
  end;
  FillChar(ScanInfo, SizeOf(ScanInfo), 0);
  try
    ScanInfo.MultiPage := False;
    Self.Enabled := False;
    try
      Scanner.OpenSource;
      {$Warnings off}
      Scanner.AcquireWithSourceOpen(OnAcquire, LongInt(@ScanInfo));
      {$Warnings on}
    finally
      Scanner.CloseSource;
    end;
  finally
    Self.Enabled := true;
  end;
end;

procedure TfrmARBelowHN.OnAcquire( const DibHandle    : THandle;
                               const XDpi         : Word;
                               const YDpi         : Word;
                               const CallBackData : LongInt );
var
  Graphic    : TDibGraphic;
  pScanInfo  : TpScanInfo;
  H: HBITMAP;
  B: TBitmap;
  S: TMemoryStream;
begin
    {$WARNINGS OFF}
    pScanInfo := TpScanInfo(CallBackData);
    Graphic := TDibGraphic.Create;
    try
      Graphic.AssignFromDIBHandle(DibHandle);
      Graphic.XDotsPerInch := XDpi;
      Graphic.YDotsPerInch := YDpi;
      B := TBitmap.Create;
      B.Assign(Graphic);
      S := TMemoryStream.Create;
      B.SaveToStream(S);
      cds_image.Insert;
      cds_image.FieldByName('pb_cmp_cd').AsString := user.pb_cmp_cd;
      cds_image.FieldByName('op_hn').AsString := HN;
      cds_image.FieldByName('op_ar_cd').AsString := e_ar_cd.Text;
      TBlobField(cds_image.FieldByName('fn_image')).LoadFromStream(S);
      cds_image.Post;
      cds_image.ApplyUpdates(-1);
      Roworder := Roworder-1;
      B.Free;
      S.Free;
    finally
        Graphic.Free;
    end;
    {$WARNINGS ON}
end;

procedure TfrmARBelowHN.b_scan_setupClick(Sender: TObject);
begin
  Scanner.SelectScanner;
end;

end.
