unit MasterARBCTranfromUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxLookAndFeels, cxPC, cxControls, cxSplitter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxContainer, cxTextEdit,
  Menus, cxLookAndFeelPainters, StdCtrls, cxButtons, cxMaskEdit,
  cxButtonEdit, HisComboBox, cxDropDownEdit, DBClient, commonkhs,
  cxRadioGroup, cxSpinEdit, CommonDll, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  cxNavigator, Grids, DBGrids, cxImageComboBox, ImgList, cxCheckBox;

type
  TMasterARBCTranfromFra = class(TFrame)
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxSplitter1: TcxSplitter;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    Label2: TLabel;
    e_fn_bc_des: TcxTextEdit;
    b_add: TcxButton;
    b_edit: TcxButton;
    b_del: TcxButton;
    b_cancel: TcxButton;
    b_save: TcxButton;
    hbe_bc_cd: THisButtonEdit;
    e_fn_des: TcxTextEdit;
    e_fn_cd: TcxTextEdit;
    cb_io: TcxComboBox;
    cb_cb: TcxComboBox;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cds_fn: TClientDataSet;
    cds_bc: TClientDataSet;
    ds_fn: TDataSource;
    ds_bc: TDataSource;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cds_update: TClientDataSet;
    cb_type: TcxComboBox;
    Label5: TLabel;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    Label6: TLabel;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cb_bookcode: TcxComboBox;
    b_print: TcxButton;
    bCopy: TcxButton;
    bPaste: TcxButton;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxSplitter2: TcxSplitter;
    Label7: TLabel;
    b_rigth_des: TcxTextEdit;
    b_rigth_cd: TcxTextEdit;
    ds_rigth: TDataSource;
    cds_rigth: TClientDataSet;
    cxTabSheet3: TcxTabSheet;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    e_fn_bc_des1: TcxTextEdit;
    hbe_bc_cd1: THisButtonEdit;
    cb_io1: TcxComboBox;
    cb_cb1: TcxComboBox;
    cb_type1: TcxComboBox;
    cb_bookcode1: TcxComboBox;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cxImageList1: TcxImageList;
    cb_sts: TcxCheckBox;
    cb_sts1: TcxCheckBox;
    procedure b_addClick(Sender: TObject);
    procedure cds_fnAfterScroll(DataSet: TDataSet);
    procedure cds_bcAfterScroll(DataSet: TDataSet);
    procedure b_editClick(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure b_cancelClick(Sender: TObject);
    procedure cb_typePropertiesChange(Sender: TObject);
    procedure b_printClick(Sender: TObject);
    procedure b_delClick(Sender: TObject);
    procedure bCopyClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
  private
    FIO: string;
    FFN_CD: string;
    FCB: string;
    FBC_AR: string;
    FTYPE_CD: string;
    procedure SetBC_AR(const Value: string);
    procedure SetCB(const Value: string);
    procedure SetFN_CD(const Value: string);
    procedure SetIO(const Value: string);
    procedure SetTYPE_CD(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    OpenSTS: boolean;
    FSTS: TNevigator;
    procedure CommandExec;
    property FN_CD: string read FFN_CD write SetFN_CD;
    property TYPE_CD: string read FTYPE_CD write SetTYPE_CD;
    property IO: string read FIO write SetIO;
    property CB: string read FCB write SetCB;
    property BC_AR: string read FBC_AR write SetBC_AR;
  end;

implementation

uses dmPrintUnit, dmMasterUnit, MainUnit;

{$R *.dfm}

procedure TMasterARBCTranfromFra.b_addClick(Sender: TObject);
begin
  //e_fn_cd.Text := cds_fn.FieldByName('fn_cd').AsString;
  //e_fn_des.Text := cds_fn.FieldByName('FN_DESTHI').AsString;
  cb_io.Text := '';
  cb_cb.Text := '';
  hbe_bc_cd.Text := '';
  e_fn_bc_des.Text := '';
  cb_type.Text := '';
  cxGrid1.Enabled := false;
  cxGrid2.Enabled := false;
  cxGrid3.Enabled := false;
  cb_io.Enabled := true;
  cb_cb.Enabled := true;
  hbe_bc_cd.Enabled := true;
  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_cancel.Enabled := true;
  b_del.Enabled := false;
  b_save.Enabled := true;
  cb_type.Enabled := true;
  cb_sts.Enabled := true;
  cb_bookcode.Enabled := true;
  FSTS := ntAdd;
  cb_type.SetFocus;
end;

procedure TMasterARBCTranfromFra.CommandExec;
begin
  //cds_rigth.AfterScroll := nil;
  //cds_rigth.CommandText := 'select fn_pay_cd, fn_pay_des from FNM_PAY order by fn_pay_cd';
  //cds_rigth.Open;
  cds_fn.AfterScroll := nil;
  cds_fn.CommandText := 'select * from fnm_code order by fn_cd ';
  cds_fn.Open;
  cds_fn.AfterScroll := cds_fnAfterScroll;
  //cds_rigth.AfterScroll := cds_fnAfterScroll;
  //cds_fnAfterScroll(nil);

  //cds_rigth.AfterScroll := //cds_fnAfterScroll;
  //cds_fnAfterScroll(nil);

  OpenSTS := true;
  b_add.Enabled := true;
  FSTS := ntNone;
  hbe_bc_cd.HISProperties.CommandDef := 'pb_cmp_cd='+user.pb_cmp_cd;
end;

procedure TMasterARBCTranfromFra.cxButton1Click(Sender: TObject);
begin
  cxPageControl2.ActivePageIndex := 1;
end;

procedure TMasterARBCTranfromFra.cxButton2Click(Sender: TObject);
begin
  cxPageControl2.ActivePageIndex := 0;
end;

procedure TMasterARBCTranfromFra.cxButton3Click(Sender: TObject);
var
  io, cb, _type: string;
  sts: string;
begin
if cb_type1.Text='' then
  begin
    ShowMessage('กรุณากรอกประเภทการชำระเงิน ');
    cb_type1.SetFocus;
    exit;
  end;

  if cb_io1.Text='' then
  begin
    ShowMessage('กรุณากรอกประเภทคนไข้ ');
    cb_io1.SetFocus;
    exit;
  end;

  if cb_cb1.Text='' then
  begin
    ShowMessage('กรุณากรอกประเภทเอกสาร  ');
    cb_cb1.SetFocus;
    exit;
  end;

  if hbe_bc_cd1.Text='' then
  begin
    ShowMessage('กรุณากรอกรหัส BC');
    hbe_bc_cd1.SetFocus;
    exit;
  end;

  if cb_bookcode1.Text='' then
  begin
    ShowMessage('กรุณากรอก Book code');
    cb_bookcode1.SetFocus;
    exit;
  end;

  if cb_type1.ItemIndex<=3 then
  if cb_io1.ItemIndex=2 then
  begin
    MessageDlg('ข้อมูล "ไม่มีค่า" จะใช้ได้เฉพาะ ใบเสร็จ Extra เท่านั้น ' , mtWarning, [mbOK], 0);
    cb_io1.SetFocus;
    exit;
  end;

  io := 'I';
  cb := 'D';
  if cb_io1.ItemIndex=0 then
    io := 'O';

  if cb_cb1.ItemIndex=0 then
    cb := 'C';

  case cb_type1.ItemIndex of
    0: _type := '001';
    1: _type := '002';
    2: _type := '003';
    3: begin
         _type := '006';
       end;
    4: begin
         _type := '004';
         io := 'N';
       end;
    5: begin
         _type := '007';
         io := 'N';
       end;
    6: begin
         _type := '008';
         io := 'N';
       end;
  end;

  sts := 'N';
  if cb_sts1.Checked then
    sts := 'Y';

  cds_update.CommandText := 'insert into BCARTransform(PB_CMP_CD, FN_CD, BC_CD, FN_DOC_TYPE, '+
      'CB_STS, IO_STS, PB_USER_CREATE, '+
      'PB_USER_LAST, PB_USER_NOW, BC_BOOK_CD, FN_PAY_CD, STS)values('+
      QtdStr(user.pb_cmp_cd)+QtdStr(cds_fn.FieldByName('fn_cd').AsString)+QtdStr(hbe_bc_cd1.Text)+QtdStr(_type)+
      QtdStr(cb)+QtdStr(io)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+
      QtdStr(user.pb_user_cd)+QtdStr(cb_bookcode1.Text)+QtdStr(cds_rigth.FieldByName('fn_pay_cd').AsString)+QtdStr(sts, ')');
  cds_update.Execute;
  cds_fnAfterScroll(nil);
end;

procedure TMasterARBCTranfromFra.cds_fnAfterScroll(DataSet: TDataSet);
begin
  cds_bc.Close;
  cds_bc.CommandText := 'select * from V_MASTER_BCARTRANSFORM '+
    'where PB_CMP_CD='+
    QtdStr(user.pb_cmp_cd, ' and FN_CD=')+
    //QtdStr(cds_fn.FieldByName('fn_cd'), ' and sts=''Y'' order by FN_DOC_TYPE, IO_STS, CB_STS');
    //' and sts=''Y'' order by FN_DOC_TYPE ASC, CB_STS DESC'
    QtdStr(cds_fn.FieldByName('fn_cd'), ' and fn_pay_cd=')+
    //QtdStr(cds_rigth.FieldByName('fn_pay_cd'), ' and sts=''Y'' order by FN_DOC_TYPE ASC, CB_STS DESC');
    QtdStr(cds_rigth.FieldByName('fn_pay_cd'), ' order by FN_DOC_TYPE ASC, CB_STS DESC');
  cds_bc.Open;
  e_fn_cd.Text := cds_fn.FieldByName('fn_cd').AsString;
  e_fn_des.Text := cds_fn.FieldByName('FN_DESTHI').AsString;
  b_rigth_cd.Text := cds_rigth.FieldByName('fn_pay_cd').AsString;
  b_rigth_des.Text := cds_rigth.FieldByName('fn_pay_des').AsString;
end;

procedure TMasterARBCTranfromFra.cds_bcAfterScroll(DataSet: TDataSet);
begin
  b_edit.Enabled := DataSet.RecordCount>0;
  b_del.Enabled := DataSet.RecordCount>0;
  cb_io.Text := DataSet.FieldByName('IO_STS').AsString;
  b_rigth_cd.Text := DataSet.FieldByName('fn_pay_cd').AsString;
  cb_cb.Text := DataSet.FieldByName('CB_STS').AsString;
  hbe_bc_cd.Text := DataSet.FieldByName('BC_CD').AsString;
  cb_sts.Checked := DataSet.FieldByName('STS').AsString='Y';
  hbe_bc_cd.ExitControl;
  cb_type.Text := DataSet.FieldByName('FN_DOC_TYPE').AsString;
  cb_bookcode.Text := DataSet.FieldByName('BC_BOOK_CD').AsString;
  if trim(hbe_bc_cd.Text)='' then
    e_fn_bc_des.Text := '';
end;

procedure TMasterARBCTranfromFra.b_editClick(Sender: TObject);
begin
  cxGrid1.Enabled := false;
  cxGrid2.Enabled := false;
  cxGrid3.Enabled := false;
  cb_io.Enabled := true;
  cb_cb.Enabled := true;
  hbe_bc_cd.Enabled := true;
  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_cancel.Enabled := true;
  b_del.Enabled := false;
  b_save.Enabled := true;
  cb_type.Enabled := true;
  cb_sts.Enabled := true;
  cb_bookcode.Enabled := true;
  FSTS := ntEdit;
  cb_type.SetFocus;
end;

procedure TMasterARBCTranfromFra.b_saveClick(Sender: TObject);
var
  io, cb, _type: string;
  sts: string;
  //IX: integer;
begin
  if cb_type.Text='' then
  begin
    ShowMessage('กรุณากรอกประเภทการชำระเงิน ');
    cb_type.SetFocus;
    exit;
  end;

  if cb_io.Text='' then
  begin
    ShowMessage('กรุณากรอกประเภทคนไข้ ');
    cb_io.SetFocus;
    exit;
  end;

  if cb_cb.Text='' then
  begin
    ShowMessage('กรุณากรอกประเภทเอกสาร  ');
    cb_cb.SetFocus;
    exit;
  end;

  if hbe_bc_cd.Text='' then
  begin
    ShowMessage('กรุณากรอกรหัส BC');
    hbe_bc_cd.SetFocus;
    exit;
  end;

  if cb_bookcode.Text='' then
  begin
    ShowMessage('กรุณากรอก Book code');
    cb_bookcode.SetFocus;
    exit;
  end;
  
  if cb_type.ItemIndex<=3 then
  if cb_io.ItemIndex=2 then
  begin
    MessageDlg('ข้อมูล "ไม่มีค่า" จะใช้ได้เฉพาะ ใบเสร็จ Extra เท่านั้น ' , mtWarning, [mbOK], 0);
    cb_io.SetFocus;
    exit;
  end;
  
  io := 'I';
  cb := 'D';
  if cb_io.ItemIndex=0 then
    io := 'O';

  if cb_cb.ItemIndex=0 then
    cb := 'C';

  case cb_type.ItemIndex of
    0: _type := '001';
    1: _type := '002';
    2: _type := '003';
    3: begin
         _type := '006';
       end;  
    4: begin
         _type := '004';
         io := 'N';
       end;
    5: begin
         _type := '007';
         io := 'N';
       end;
    6: begin
         _type := '008';
         io := 'N';
       end;
  end;

  //ix := cb_bookcode.te;
  sts := 'N';
  if cb_sts.Checked then
    sts := 'Y';

  if FSTS=ntAdd then
  begin
    cds_update.CommandText := 'insert into BCARTransform(PB_CMP_CD, FN_CD, BC_CD, FN_DOC_TYPE, '+
      'CB_STS, IO_STS, PB_USER_CREATE, '+
      'PB_USER_LAST, PB_USER_NOW, BC_BOOK_CD, FN_PAY_CD, STS)values('+
      QtdStr(user.pb_cmp_cd)+QtdStr(e_fn_cd.Text)+QtdStr(hbe_bc_cd.Text)+QtdStr(_type)+
      QtdStr(cb)+QtdStr(io)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+
      QtdStr(user.pb_user_cd)+QtdStr(cb_bookcode.Text)+QtdStr(b_rigth_cd.Text)+QtdStr(sts, ')');
  end
  else
  if FSTS=ntEdit then
  begin
    cds_update.CommandText := 'update BCARTransform set BC_BOOK_CD='+QtdStr(cb_bookcode.Text)+
      'BC_CD='+QtdStr(hbe_bc_cd.Text)+
      'CB_STS='+QtdStr(cb)+'IO_STS='+QtdStr(io)+'PB_USER_LAST=PB_USER_NOW, PB_USER_NOW='+
      QtdStr(user.pb_user_cd, ', FN_DOC_TYPE=')+QtdStr(_type, ', sts=')+QtdStr(sts, ' where roworder=')+
      QtdStr(cds_bc.FieldByName('roworder'), '');
  end;
  cds_update.Execute;
  cds_fnAfterScroll(nil);
  cxGrid1.Enabled := true;
  cxGrid2.Enabled := true;
  cxGrid3.Enabled := true;
  cb_io.Enabled := false;
  cb_cb.Enabled := false;
  hbe_bc_cd.Enabled := false;
  b_add.Enabled := true;
  b_edit.Enabled := false;
  b_cancel.Enabled := false;
  b_del.Enabled := true;
  b_save.Enabled := false;
  cb_type.Enabled := false;
  cb_sts.Enabled := false;
  cb_bookcode.Enabled := false;
  FSTS := ntNone;
  //CommandExec;
  //io := cds_fn.FieldByName('fn_cd').AsString;
end;

procedure TMasterARBCTranfromFra.b_cancelClick(Sender: TObject);
begin
  e_fn_cd.Text := cds_fn.FieldByName('fn_cd').AsString;
  e_fn_des.Text := cds_fn.FieldByName('FN_DESTHI').AsString;
  
  cb_io.Text := cds_bc.FieldByName('IO_STS').AsString;
  cb_cb.Text := cds_bc.FieldByName('CB_STS').AsString;
  hbe_bc_cd.Text := cds_bc.FieldByName('BC_CD').AsString;
  cb_type.Text := cds_bc.FieldByName('FN_DOC_TYPE').AsString;
  cxGrid1.Enabled := true;
  cxGrid2.Enabled := true;
  cxGrid3.Enabled := true;
  cb_io.Enabled := false;
  cb_cb.Enabled := false;
  hbe_bc_cd.Enabled := false;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_cancel.Enabled := false;
  b_del.Enabled := true;
  b_save.Enabled := false;
  cb_type.Enabled := false;
  cb_sts.Enabled := false;
  cb_bookcode.Enabled := false;
  FSTS := ntNone;
end;

procedure TMasterARBCTranfromFra.cb_typePropertiesChange(Sender: TObject);
begin
  if cb_type.Enabled then
    if (cb_type.ItemIndex>=4) then
    begin
      cb_io.Enabled := false;
      cb_io.ItemIndex := 2;
    end
    else
    begin
      cb_io.Enabled := true;
    end;
end;

procedure TMasterARBCTranfromFra.b_printClick(Sender: TObject);
var
  s1, s2, temp, temp1, temp2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  S1 :='select '' ข้อมูลหลักเข้าบัญชี  '' as Title from dummy where T=''T''';
  PRT.DeviceType := PChar('Screen');

  s2 := 'select * from V_PRT_BCARTRANS order by cb_sts DESC, IO_STS DESC, FN_CD';
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := PCHAR(S2);
  PRT.caption := PChar(path+F_REPORT_PATH+'');
  if FileExists(path+F_REPORT_PATH+'V_PRT_BCARTRANS.rtm') then
    PRT.AFile := PChar(path+F_REPORT_PATH+'V_PRT_BCARTRANS.rtm')
  else
    PRT.AFile := PChar('');
  PRT.caption := pchar(PRT.AFile);
  PRT.PRT := pchar('FNM01_PRT');
  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TMasterARBCTranfromFra.b_delClick(Sender: TObject);
begin
  if not cds_bc.Active then
  begin
		MessageDlg('ต้องมีรายการก่อน', mtError, [mbOK], 0);
    exit;
  end;

  if cds_bc.RecordCount=0 then
  begin
		MessageDlg('ต้องมีตัวเลือกก่อน', mtError, [mbOK], 0);
    exit;
  end;
  cds_update.CommandText := 'delete from BCARTRANSFORM where ROWORDER='+cds_bc.FieldByName('ROWORDER').Asstring;
  cds_update.Execute;
  cds_fnAfterScroll(nil);
end;

procedure TMasterARBCTranfromFra.SetBC_AR(const Value: string);
begin
  FBC_AR := Value;
end;

procedure TMasterARBCTranfromFra.SetCB(const Value: string);
begin
  FCB := Value;
end;

procedure TMasterARBCTranfromFra.SetFN_CD(const Value: string);
begin
  FFN_CD := Value;
end;

procedure TMasterARBCTranfromFra.SetIO(const Value: string);
begin
  FIO := Value;
end;

procedure TMasterARBCTranfromFra.SetTYPE_CD(const Value: string);
begin
  FTYPE_CD := Value;
end;

procedure TMasterARBCTranfromFra.bCopyClick(Sender: TObject);
begin
{  if (e_fn_cd.Text='') then
  begin
    FN_CD := e_fn_cd.Text;
    IO := cb_io.Text;
    TYPE_CD := cb_type.Text;
    IO := cb_io.Text;
    IO := cb_io.Text;
    IO := cb_io.Text;
    IO := cb_io.Text;
  end;}
end;

end.

