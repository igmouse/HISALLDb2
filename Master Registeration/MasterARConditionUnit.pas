unit MasterARConditionUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxButtonEdit,
  HisComboBox, cxPC, cxControls, StdCtrls, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxSpinEdit, Menus, cxLookAndFeelPainters,
  cxButtons, DBClient, commonkhs, cxDBLookupComboBox, CommonDll, cxLookAndFeels,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  cxNavigator;

type
  TMasterARConditionFra = class(TFrame)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label1: TLabel;
    e_ardes: TcxTextEdit;
    cxPageControl2: TcxPageControl;
    ts_opd: TcxTabSheet;
    ts_ipd: TcxTabSheet;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxPageControl3: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    e_fn_des: TcxTextEdit;
    hbe_code: THisButtonEdit;
    Label2: TLabel;
    se_discount: TcxSpinEdit;
    Label3: TLabel;
    Label4: TLabel;
    b_add: TcxButton;
    b_edit: TcxButton;
    b_save: TcxButton;
    b_search: TcxButton;
    cxGrid1DBTableView1fn_cd: TcxGridDBColumn;
    cxGrid1DBTableView1fn_des: TcxGridDBColumn;
    cxGrid1DBTableView1fn_discount: TcxGridDBColumn;
    cds_dis_opd: TClientDataSet;
    ds_dis_opd: TDataSource;
    cds_dis_ipd: TClientDataSet;
    ds_dis_ipd: TDataSource;
    e_ar_cd: THisButtonEdit;
    cds_update: TClientDataSet;
    b_cancel: TcxButton;
    cxPageControl5: TcxPageControl;
    cxTabSheet3: TcxTabSheet;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    e_fn_des1: TcxTextEdit;
    hbe_code1: THisButtonEdit;
    se_discount1: TcxSpinEdit;
    b_add1: TcxButton;
    b_edit1: TcxButton;
    b_save1: TcxButton;
    b_cancel1: TcxButton;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    b_del: TcxButton;
    b_del1: TcxButton;
    b_print: TcxButton;
    b_print1: TcxButton;
    procedure b_searchClick(Sender: TObject);
    procedure b_addClick(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure cds_dis_opdAfterScroll(DataSet: TDataSet);
    procedure b_cancelClick(Sender: TObject);
    procedure b_editClick(Sender: TObject);
    procedure b_add1Click(Sender: TObject);
    procedure b_edit1Click(Sender: TObject);
    procedure b_cancel1Click(Sender: TObject);
    procedure b_save1Click(Sender: TObject);
    procedure cds_dis_ipdAfterScroll(DataSet: TDataSet);
    procedure b_delClick(Sender: TObject);
    procedure b_del1Click(Sender: TObject);
    procedure b_printClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses dmMasterUnit, dmPrintUnit, MainUnit;

{$R *.dfm}

procedure TMasterARConditionFra.b_searchClick(Sender: TObject);
var
  S: string;
begin
  S := 'select * from arm_invoice_condition where ar_code='+QtdStr(e_ar_cd.Text, ' and ar_type=''O'' ');
  cds_dis_opd.Data := cds_dis_opd.DataRequest(S);
  S := 'select * from arm_invoice_condition where ar_code='+QtdStr(e_ar_cd.Text, ' and ar_type=''I'' ');
  cds_dis_ipd.Data := cds_dis_ipd.DataRequest(S);
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_save.Enabled := false;
  b_del.Enabled := true;
  b_del1.Enabled := true;
  b_cancel.Enabled := false;
  b_add1.Enabled := true;
  b_edit1.Enabled := true;
  b_save1.Enabled := false;
  b_cancel1.Enabled := false;
end;

procedure TMasterARConditionFra.b_addClick(Sender: TObject);
begin
  e_ar_cd.Enabled := false;
  b_search.Enabled := false;
  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_save.Enabled := true;
  b_del.Enabled := false;
  //b_del1.Enabled := false;
  hbe_code.Text := '';
  e_fn_des.Text := '';
  se_discount.Value := 1;
  b_cancel.Enabled := true;
  hbe_code.Enabled := true;
  se_discount.Enabled := true;
  cxGrid1.Enabled := false;
  cds_dis_opd.Append;
end;

procedure TMasterARConditionFra.b_saveClick(Sender: TObject);
var
 S: String;
begin
  if trim(hbe_code.Text)='' then
  begin
    MessageDlg('กรุณาใส่รหัสการเงิน', mtError, [mbOK], 0);
    hbe_code.SetFocus;
    exit;
  end;
  if cds_dis_opd.FieldByName('IDX_NO').IsNull then
  begin
    cds_update.CommandText := 'insert into arm_invoice_condition (pb_cmp_cd, AR_CODE, AR_TYPE, '+
      'FN_CODE, AR_DISCOUNT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+QtdStr(user.pb_cmp_cd)+QtdStr(e_ar_cd.Text)+'''O'', '+
      QtdStr(hbe_code.Text)+QtdStr(StrToInt(se_discount.Value))+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
    cds_update.Execute;
  end
  else
  begin
    //cds_update.CommandText := 'insert into ar_invoice_condition (AR_CODE, AR_TYPE, '+
    //  'FN_CODE, AR_DISCOUNT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+QtdStr(e_ar_cd.Text)+'''O'', '+
    //  QtdStr(hbe_code.Text)+QtdStr(IntToStr(se_discount.Value))+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
    cds_update.CommandText := 'update arm_invoice_condition set pb_cmp_cd='''+user.pb_cmp_cd+''', FN_CODE='+QtdStr(hbe_code.Text)+' AR_DISCOUNT='+
      QtdStr(StrToInt(se_discount.Value))+' PB_USER_LAST=PB_USER_NOW, PB_USER_NOW='+
      QtdStr(user.pb_user_cd, ' where IDX_NO=')+QtdStr(cds_dis_opd.FieldByName('IDX_NO').AsInteger, '');
    cds_update.Execute;
  end;
  S := 'select * from arm_invoice_condition where ar_code='+QtdStr(e_ar_cd.Text, ' and ar_type=''O'' ');
  cds_dis_opd.Data := cds_dis_opd.DataRequest(S);
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_save.Enabled := false;
  b_cancel.Enabled := false;
  hbe_code.Enabled := false;
  se_discount.Enabled := false;
  cxGrid1.Enabled := true;
  e_ar_cd.Enabled := true;
  b_search.Enabled := true;
  b_del.Enabled := true;
  //b_del1.Enabled := true;
end;

procedure TMasterARConditionFra.cds_dis_opdAfterScroll(DataSet: TDataSet);
begin
  if not DataSet.Active then
    exit;
  hbe_code.Text := DataSet.FieldByName('fn_code').AsString;
  se_discount.Value := DataSet.FieldByName('AR_DISCOUNT').AsInteger;
end;

procedure TMasterARConditionFra.b_cancelClick(Sender: TObject);
begin
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_save.Enabled := false;
  b_cancel.Enabled := false;
  hbe_code.Enabled := false;
  se_discount.Enabled := false;
  cxGrid1.Enabled := true;
  e_ar_cd.Enabled := true;
  b_search.Enabled := true;
  b_del.Enabled := true;
  //b_del1.Enabled := true;
end;

procedure TMasterARConditionFra.b_editClick(Sender: TObject);
begin
  e_ar_cd.Enabled := false;
  b_search.Enabled := false;
  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_save.Enabled := true;
  //hbe_code.Text := '';
  //se_discount.Value := 1;
  b_cancel.Enabled := true;
  hbe_code.Enabled := true;
  se_discount.Enabled := true;
  cxGrid1.Enabled := false;
  b_del.Enabled := false;
  //b_del1.Enabled :=false;
end;

procedure TMasterARConditionFra.b_add1Click(Sender: TObject);
begin
  e_ar_cd.Enabled := false;
  b_search.Enabled := false;
  b_add1.Enabled := false;
  b_edit1.Enabled := false;
  b_save1.Enabled := true;
  hbe_code1.Text := '';
  e_fn_des1.Text := '';
  se_discount1.Value := 1;
  b_cancel1.Enabled := true;
  hbe_code1.Enabled := true;
  se_discount1.Enabled := true;
  cxGrid2.Enabled := false;
  cds_dis_ipd.Append;
  b_del1.Enabled := false;
end;

procedure TMasterARConditionFra.b_edit1Click(Sender: TObject);
begin
  e_ar_cd.Enabled := false;
  b_search.Enabled := false;
  b_add1.Enabled := false;
  b_edit1.Enabled := false;
  b_save1.Enabled := true;
  //hbe_code.Text := '';
  //se_discount.Value := 1;
  b_cancel1.Enabled := true;
  hbe_code1.Enabled := true;
  se_discount1.Enabled := true;
  cxGrid2.Enabled := false;
  b_del1.Enabled := false;
end;

procedure TMasterARConditionFra.b_cancel1Click(Sender: TObject);
begin
  b_add1.Enabled := true;
  b_edit1.Enabled := true;
  b_save1.Enabled := false;
  b_cancel1.Enabled := false;
  hbe_code1.Enabled := false;
  se_discount1.Enabled := false;
  cxGrid2.Enabled := true;
  e_ar_cd.Enabled := true;
  b_search.Enabled := true;
  b_del1.Enabled := true;
end;

procedure TMasterARConditionFra.b_save1Click(Sender: TObject);
var
 S: String;
begin
  if trim(hbe_code.Text)='' then
  begin
    MessageDlg('กรุณาใส่รหัสการเงิน', mtError, [mbOK], 0);
    hbe_code.SetFocus;
    exit;
  end;
  if cds_dis_ipd.FieldByName('IDX_NO').IsNull then
  begin
    cds_update.CommandText := 'insert into arm_invoice_condition (pb_cmp_cd, AR_CODE, AR_TYPE, '+
      'FN_CODE, AR_DISCOUNT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+QtdStr(user.pb_cmp_cd)+QtdStr(e_ar_cd.Text)+'''I'', '+
      QtdStr(hbe_code1.Text)+QtdStr(StrToInt(se_discount1.Value))+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
    cds_update.Execute;
  end
  else
  begin
    //cds_update.CommandText := 'insert into ar_invoice_condition (AR_CODE, AR_TYPE, '+
    //  'FN_CODE, AR_DISCOUNT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+QtdStr(e_ar_cd.Text)+'''O'', '+
    //  QtdStr(hbe_code.Text)+QtdStr(IntToStr(se_discount.Value))+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
    cds_update.CommandText := 'update arm_invoice_condition set pb_cmp_cd='''+user.pb_cmp_cd+''', FN_CODE='+QtdStr(hbe_code1.Text)+' AR_DISCOUNT='+
      QtdStr(StrToInt(se_discount1.Value))+' PB_USER_LAST=PB_USER_NOW, PB_USER_NOW='+
      QtdStr(user.pb_user_cd, ' where IDX_NO=')+QtdStr(cds_dis_ipd.FieldByName('IDX_NO').AsInteger, '');
    cds_update.Execute;
  end;
  S := 'select * from arm_invoice_condition where ar_code='+QtdStr(e_ar_cd.Text, ' and ar_type=''I'' ');
  cds_dis_ipd.Data := cds_dis_ipd.DataRequest(S);
  b_add1.Enabled := true;
  b_edit1.Enabled := true;
  b_save1.Enabled := false;
  b_cancel.Enabled := false;
  hbe_code1.Enabled := false;
  se_discount1.Enabled := false;
  cxGrid2.Enabled := true;
  e_ar_cd.Enabled := true;
  b_search.Enabled := true;
  b_del1.Enabled := true;
end;

procedure TMasterARConditionFra.cds_dis_ipdAfterScroll(DataSet: TDataSet);
begin
  if not DataSet.Active then
    exit;
  hbe_code1.Text := DataSet.FieldByName('fn_code').AsString;
  se_discount1.Value := DataSet.FieldByName('AR_DISCOUNT').AsInteger;
end;

procedure TMasterARConditionFra.b_delClick(Sender: TObject);
begin
  cds_update.CommandText := 'delete from ar_invoice_condition where ar_type=''O'' and IDX_NO='+
    QtdStr(cds_dis_opd.FieldByName('IDX_NO').AsInteger, '');
  cds_update.Execute;
  b_searchClick(nil);
end;

procedure TMasterARConditionFra.b_del1Click(Sender: TObject);
begin
  cds_update.CommandText := 'delete from ar_invoice_condition where ar_type=''I'' and IDX_NO='+
    QtdStr(cds_dis_ipd.FieldByName('IDX_NO').AsInteger, '');
  cds_update.Execute;
  b_searchClick(nil);
end;

procedure TMasterARConditionFra.b_printClick(Sender: TObject);
var
  s1, s2, temp, temp1, temp2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  S1 :='select '' ข้อมูลหลักส่วนลดตามบริษัท'' as Title from dummy where T=''T''';
  PRT.DeviceType := PChar('Screen');

  s2 := 'select * from v_prt_ar_inv_condi order by ar_type, ar_code ';
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := PCHAR(S2);
  PRT.caption := PChar(path+F_REPORT_PATH+'');
  if FileExists(path+F_REPORT_PATH+'v_prt_ar_inv_condi.rtm') then
    PRT.AFile := PChar(path+F_REPORT_PATH+'v_prt_ar_inv_condi.rtm')
  else
    PRT.AFile := PChar('');
  PRT.caption := pchar(PRT.AFile);
  PRT.PRT := pchar('FNM01_PRT');
  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

end.
