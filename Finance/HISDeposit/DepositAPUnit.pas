unit DepositAPUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxPC, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit, cxLookAndFeels,
  StdCtrls, Menus, cxLookAndFeelPainters, cxButtons, cxDBLookupComboBox,
  ExtCtrls, cxMaskEdit, cxButtonEdit, HisComboBox, dxmdaset, commonkhs,
  DBClient, CommonDll, cxCheckBox, siComp, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, ActnList,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxPCdxBarPopupMenu, cxNavigator;

type
  TfrmDepositDD = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label4: TLabel;
    l_fn_deposit_no: TLabel;
    l_op_hn: TLabel;
    Label7: TLabel;
    Label5: TLabel;
    l_ptname: TLabel;
    hbe_code: THisButtonEdit;
    Shape2: TShape;
    e_fn_des: TcxTextEdit;
    Shape1: TShape;
    e_amt: TcxCurrencyEdit;
    Shape4: TShape;
    g_main: TcxGrid;
    g_mainDBTableView1: TcxGridDBTableView;
    tv_fn_cd: TcxGridDBColumn;
    tv_fn_desthi: TcxGridDBColumn;
    tv_fn_amt_pay: TcxGridDBColumn;
    g_mainLevel1: TcxGridLevel;
    Label1: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    b_add: TcxButton;
    Label2: TLabel;
    l_ip_an: TLabel;
    md_list: TdxMemData;
    md_listph_drug: TStringField;
    md_listph_des: TStringField;
    md_listmd_amt: TFloatField;
    ds_list: TDataSource;
    b_save: TcxButton;
    b_clear: TcxButton;
    b_saveall: TcxButton;
    cds_update: TClientDataSet;
    cds_genno: TClientDataSet;
    cb_select: TcxCheckBox;
    siLang1: TsiLang;
    ActionList1: TActionList;
    atAdd: TAction;
    atConfirm: TAction;
    atSave: TAction;
    atClear: TAction;
    atDocument: TAction;
    b_doc: TcxButton;
    b_close: TcxButton;
    atClose: TAction;
    cb_preview: TcxCheckBox;
    procedure FormShow(Sender: TObject);
    procedure e_amtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure b_saveallClick(Sender: TObject);
    procedure b_docClick(Sender: TObject);
    procedure atAddExecute(Sender: TObject);
    procedure atConfirmExecute(Sender: TObject);
    procedure atSaveExecute(Sender: TObject);
    procedure atClearExecute(Sender: TObject);
    procedure atDocumentExecute(Sender: TObject);
    procedure atCloseExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    Fop_vt_date: TDate;
    Fop_asgn_date: TDate;
    Fop_vt_no: Integer;
    Fop_asgn_no: Integer;
    Ffn_pay_cd: string;
    Fdr_cmp_cd: string;
    Fdr_cd: string;
    Far_code: string;
  public
    { Public declarations }
    cmp_cd: string;
    op_hn: string;
  end;

var
  frmDepositDD: TfrmDepositDD;

procedure DepositDDExec(apb_cmp_cd, aop_hn_local, aop_hn, aip_an, apt_name: string;
  op_vt_date :TDate; op_vt_no: integer; op_asgn_date: TDate; op_asgn_no: integer;
  fn_pay_cd, dr_cmp_cd, dr_cd, ar_code: string);

implementation

uses dmMasterUnit, MainUnit, dmPrintUnit;

{$R *.dfm}

procedure DepositDDExec(apb_cmp_cd, aop_hn_local, aop_hn, aip_an, apt_name: string;
  op_vt_date :TDate; op_vt_no: integer; op_asgn_date: TDate; op_asgn_no: integer;
  fn_pay_cd, dr_cmp_cd, dr_cd, ar_code: string);
begin
  frmDepositDD := TfrmDepositDD.Create(application);
  try
    frmDepositDD.l_op_hn.Caption := aop_hn_local;
    frmDepositDD.op_hn := aop_hn;
    frmDepositDD.cmp_cd := apb_cmp_cd;
    frmDepositDD.l_ip_an.Caption := aip_an;
    frmDepositDD.l_ptname.Caption := apt_name;
    frmDepositDD.Fop_vt_date := op_vt_date;
    frmDepositDD.Fop_asgn_date := op_asgn_date;
    frmDepositDD.Fop_vt_no := op_vt_no;
    frmDepositDD.Fop_asgn_no := op_asgn_no;
    frmDepositDD.Ffn_pay_cd := fn_pay_cd;
    frmDepositDD.Fdr_cmp_cd := dr_cmp_cd;
    frmDepositDD.Fdr_cd := dr_cd;
    frmDepositDD.Far_code := ar_code;
    frmDepositDD.md_list.Active := true;
    frmDepositDD.ShowModal;
  finally
    FreeAndNil(frmDepositDD);
  end;
end;

procedure TfrmDepositDD.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (md_list.RecordCount>0) and (atAdd.Enabled=true) then
  begin
    if MessageDlg('ยังไม่ได้บันทึกจะปิดหน้าต่างนี้เหรอไม่?', mtError, mbOKCancel, 0)=id_ok then
      CanClose := true
    else
      CanClose := false;
  end;
end;

procedure TfrmDepositDD.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
  b_add.SetFocus;
end;

procedure TfrmDepositDD.atAddExecute(Sender: TObject);
begin
  EnableControl(frmDepositDD.cxTabSheet1, 1);
  hbe_code.SetFocus;
  e_fn_des.Text := '';
  atAdd.Enabled := false;
  atConfirm.Enabled := true;
  if md_list.RecordCount>0 then
    atSave.Enabled := true
  else
    atSave.Enabled := false;
end;

procedure TfrmDepositDD.e_amtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       atConfirm.Execute;
                       //hbe_code.Text := '';
                       //e_amt.Value := 0;
                       //hbe_code.SetFocus;
                     end;
        end;
end;

procedure TfrmDepositDD.b_saveallClick(Sender: TObject);
var
  S, dc: string;
  V: OleVariant;
  B: TBookmark;
begin
  V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, 'FN_DEPOSIT', 'YYYYNNNNNN']));
  dc := trim(VarToStr(V[0]));
  S := 'insert into FNT_DEPOSIT_H(FN_DOC_NO, PB_CMP_CD, OP_HN, '+
       'IP_AN, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, op_vt_no, op_vt_date, op_asgn_no, op_asgn_date, '+
       'fn_pay_cd, dr_cmp_cd, dr_cd, ar_code) values ('+
       QtdStr(dc)+QtdStr(user.pb_cmp_cd)+QtdStr(op_hn)+
       QtdStr(l_ip_an.Caption)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+
       QtdStr(Fop_vt_no)+QtdBDMY_WO_TIME(Fop_vt_date)+
       QtdStr(Fop_asgn_no)+QtdBDMY_WO_TIME(Fop_asgn_date)+
       QtdStr(Ffn_pay_cd)+QtdStr(Fdr_cmp_cd)+
       QtdStr(Fdr_cd)+QtdStr(Far_code, ')');
  cds_update.CommandText := S;
  cds_update.Execute;     
  B := md_list.GetBookmark;
  md_list.DisableControls;
  md_list.First;     
  while not md_list.Eof do
  begin
    S := 'insert into FNT_DEPOSIT_D(FN_DOC_NO, PB_CMP_CD, OP_HN, PH_DRUG, FN_DEPOSIT_AMT) values ('+
         QtdStr(dc)+QtdStr(user.pb_cmp_cd)+QtdStr(op_hn)+QtdStr(md_list.FieldByName('ph_drug'))+
         QtdStr(md_list.FieldByName('md_amt'), ')');
    cds_update.CommandText := S;
    cds_update.Execute;
    md_list.Next;
  end;
  md_list.GotoBookmark(B);
  md_list.EnableControls;
  l_fn_deposit_no.Caption := dc;
  b_add.Enabled := false;
  b_saveall.Enabled := false;
  b_doc.Enabled := true;
end;

procedure TfrmDepositDD.atClearExecute(Sender: TObject);
begin
  hbe_code.Text := '';
  e_fn_des.Text := '';
  e_amt.Value := 0.00;
  md_list.Active := false;
  md_list.Active := true;
  atConfirm.Enabled := false;
  atAdd.Enabled := true;
  atSave.Enabled := false;
  atDocument.Enabled := false;
end;

procedure TfrmDepositDD.atCloseExecute(Sender: TObject);
begin
  close;
end;

procedure TfrmDepositDD.atConfirmExecute(Sender: TObject);
begin
  if trim(hbe_code.Text)='' then
  begin
    hbe_code.SetFocus;
    exit;
  end;
  md_list.Insert;
  md_list.FieldByName('ph_drug').AsString := hbe_code.Text;
  md_list.FieldByName('ph_des').AsString := hbe_code.Text;
  md_list.FieldByName('md_amt').AsFloat := e_amt.Value;
  md_list.Post;
  //EnableControl(frmDepositDD.cxTabSheet1, 1);
  //e_fn_des.Text := '';
  //hbe_code.SetFocus;
  atAdd.Enabled := true;
  atConfirm.Enabled := false;
  b_add.SetFocus;
  hbe_code.Enabled := false;
  hbe_code.Text := '';
  hbe_code.ExitControl;
  e_amt.Value := 0.00;
  e_amt.Enabled := false;
  if md_list.RecordCount>0 then
    atSave.Enabled := true
  else
    atSave.Enabled := false;
end;

procedure TfrmDepositDD.atDocumentExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  CommandTextA, CommandTextB: string;
begin
  {try
    CommandTextA := 'select sum(FN_DEPOSIT_AMT) as SUM_DEPOSIT_AMT from FNT_DEPOSIT_D where FN_DOC_NO='+
                    QtdStr(l_fn_deposit_no.Caption, ' and pb_cmp_cd=')+
                    QtdStr(user.pb_cmp_cd, ' ');

    cds_update.Data := cds_update.DataRequest(CommandTextA);
    if cb_select.Checked then
      CommandTextA := BathStrThai(cds_update.FieldByName('SUM_DEPOSIT_AMT').AsFloat)
    else
      CommandTextA := BathStrEng(cds_update.FieldByName('SUM_DEPOSIT_AMT').AsFloat);
    cds_update.Close;
    {CommandTextA := 'select a.FN_DOC_NO, a.OP_HN, c.op_hn_local, a.FN_DOC_DATE, a.pb_cmp_cd, '+
       '(b.PB_PFX_DES||'' ''||b.OP_NAME||'' ''||b.OP_SNAME) as ptname, '+
       '(case when a.fn_sts=''T'' then ''คืนเงินมัดจำ'' else ''ใบรับเงินมัดจำ'' end) as fn_sts, '+
       '(f.PB_PFX_DES||'' ''||f.EM_NAME||'' ''||f.EM_SNAME) as pb_user_name,  '''+CommandTextA+''' as SUM_AMT_STR '+
       'from FNT_DEPOSIT_H a '+
       'left join opm_pt b on(a.op_hn=b.op_hn) '+
       'left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd) '+
       'left join scm_user_detail d on(d.pb_user=a.pb_user_create and '+
       'd.pb_cmp_cd=a.pb_cmp_cd and d.em_cmp_cd=a.pb_cmp_cd) '+
       'left join EMM_EMPLOYEE f on (f.EM_CD=d.em_cd and f.EM_CMP_CD=d.em_cmp_cd) '+
       'where a.FN_DOC_NO='+QtdStr(l_fn_deposit_no.Caption, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');}
   { CommandTextA := 'select a.*, '''+CommandTextA+''' as SUM_AMT_STR  from v_lending_products a. where a.FN_DOC_NO='+
      QtdStr(l_fn_deposit_no.Caption, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');

    CommandTextB := 'select a.PH_DRUG, b.PH_TRADNAME, a.FN_DEPOSIT_AMT '+
                    'from FNT_DEPOSIT_D a '+
                    'left join phm_drug b on(b.PH_DRUG_CD=a.PH_DRUG) '+
                    'where a.FN_DOC_NO='+QtdStr(l_fn_deposit_no.Caption, ' and a.pb_cmp_cd=')+
                    QtdStr(user.pb_cmp_cd, ' order by a.PH_DRUG');

    if FileExists(path+F_REPORT_PATH+'fin_depositap.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'fin_depositap.rtm');
      PRT.PRT := PChar('FIN01_PRT');
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_depositap.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
    MISC.RemoteServer := dm_master.socket_conn;
    PRT.command_str1 := PCHAR(CommandTextA);
    PRT.command_str2 := Pchar(CommandTextB);
    PRT.caption := PRT.AFile;
    PRT.DeviceType := 'Screen';
    if cb_preview.Checked then
      PRT.DeviceType := PChar('Screen')
    else
      PRT.DeviceType := PChar('Printer');
    dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
  finally

  end;}

  try

    CommandTextA := 'select sum(FN_DEPOSIT_AMT) as SUM_DEPOSIT_AMT from FNT_DEPOSIT_D where FN_DOC_NO='+
                    QtdStr(l_fn_deposit_no.Caption, ' and pb_cmp_cd=')+
                    QtdStr(user.pb_cmp_cd, ' ');

    cds_update.Data := cds_update.DataRequest(CommandTextA);
    if cb_select.Checked then
      CommandTextA := BathStrThai(cds_update.FieldByName('SUM_DEPOSIT_AMT').AsFloat)
    else
      CommandTextA := BathStrEng(cds_update.FieldByName('SUM_DEPOSIT_AMT').AsFloat);
    cds_update.Close;
    {CommandTextA := 'select a.FN_DOC_NO, a.OP_HN, c.op_hn_local, a.FN_DOC_DATE, a.pb_cmp_cd, '+
       '(b.PB_PFX_DES||'' ''||b.OP_NAME||'' ''||b.OP_SNAME) as ptname, '+
       '(case when a.fn_sts=''T'' then ''คืนเงินมัดจำ'' else ''ใบรับเงินมัดจำ'' end) as fn_sts, '+
       '(f.PB_PFX_DES||'' ''||f.EM_NAME||'' ''||f.EM_SNAME) as pb_user_name,  '''+CommandTextA+''' as SUM_AMT_STR '+
       'from FNT_DEPOSIT_H a '+
       'left join opm_pt b on(a.op_hn=b.op_hn) '+
       'left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd) '+
       'left join scm_user_detail d on(d.pb_user=a.pb_user_create and '+
       'd.pb_cmp_cd=a.pb_cmp_cd and d.em_cmp_cd=a.pb_cmp_cd) '+
       'left join EMM_EMPLOYEE f on (f.EM_CD=d.em_cd and f.EM_CMP_CD=d.em_cmp_cd) '+
       'where a.FN_DOC_NO='+QtdStr(cds_head.FieldByName('fn_doc_no').AsString, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');
    }

    CommandTextA := 'select a.*, '''+CommandTextA+''' as SUM_AMT_STR  from v_lending_products a where a.FN_DOC_NO='+
      QtdStr(l_fn_deposit_no.Caption, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');

    CommandTextB := 'select a.idx_id, a.PH_DRUG, b.PH_TRADNAME, a.FN_DEPOSIT_AMT '+
                    'from FNT_DEPOSIT_D a '+
                    'left join phm_drug b on(b.PH_DRUG_CD=a.PH_DRUG) '+
                    'where a.FN_DOC_NO='+QtdStr(l_fn_deposit_no.Caption, ' and a.pb_cmp_cd=')+
                    QtdStr(user.pb_cmp_cd, ' order by a.PH_DRUG');

    if FileExists(path+F_REPORT_PATH+'fin_depositap.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'fin_depositap.rtm');
      PRT.PRT := PChar('FIN01_PRT');
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_depositap.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
    MISC.RemoteServer := dm_master.socket_conn;
    PRT.command_str1 := PCHAR(CommandTextA);
    PRT.command_str2 := Pchar(CommandTextB);
    PRT.caption := PRT.AFile;
    if cb_preview.Checked then
      PRT.DeviceType := PChar('Screen')
    else
      PRT.DeviceType := PChar('Printer');
    dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
  finally

  end;

end;

procedure TfrmDepositDD.atSaveExecute(Sender: TObject);
var
  S, dc: string;
  V: OleVariant;
  B: TBookmark;
begin
  V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, 'FN_DEPOSIT', 'YYYYNNNNNN']));
  dc := trim(VarToStr(V[0]));

  S := 'insert into FNT_DEPOSIT_H(FN_DOC_NO, PB_CMP_CD, OP_HN, '+
       'IP_AN, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, op_vt_no, op_vt_date, op_asgn_no, op_asgn_date, '+
       'fn_pay_cd, dr_cmp_cd, dr_cd, ar_code) values ('+
       QtdStr(dc)+QtdStr(user.pb_cmp_cd)+QtdStr(op_hn)+
       QtdStr(l_ip_an.Caption)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+
       QtdStr(Fop_vt_no)+QtdBDMY_WO_TIME(Fop_vt_date)+
       QtdStr(Fop_asgn_no)+QtdBDMY_WO_TIME(Fop_asgn_date)+
       QtdStr(Ffn_pay_cd)+QtdStr(Fdr_cmp_cd)+
       QtdStr(Fdr_cd)+QtdStr(Far_code, ')');

  {S := 'insert into FNT_DEPOSIT_H(FN_DOC_NO, PB_CMP_CD, OP_HN, '+
       'IP_AN, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW) values ('+//, op_vt_no, op_vt_date, op_asgn_no, op_asgn_date) values ('+
       QtdStr(dc)+QtdStr(user.pb_cmp_cd)+QtdStr(op_hn)+
       QtdStr(l_ip_an.Caption)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');}
  cds_update.CommandText := S;
  cds_update.Execute;
  B := md_list.GetBookmark;
  md_list.DisableControls;
  md_list.First;
  while not md_list.Eof do
  begin
    S := 'insert into FNT_DEPOSIT_D(FN_DOC_NO, PB_CMP_CD, OP_HN, PH_DRUG, FN_DEPOSIT_AMT) values ('+
         QtdStr(dc)+QtdStr(user.pb_cmp_cd)+QtdStr(op_hn)+QtdStr(md_list.FieldByName('ph_drug'))+
         QtdStr(md_list.FieldByName('md_amt'), ')');
    cds_update.CommandText := S;
    cds_update.Execute;
    md_list.Next;
  end;
  md_list.GotoBookmark(B);
  md_list.EnableControls;
  l_fn_deposit_no.Caption := dc;
  atAdd.Enabled := false;
  atSave.Enabled := false;
  atConfirm.Enabled := false;
  atDocument.Enabled := true;
end;


procedure TfrmDepositDD.b_docClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  CommandTextA, CommandTextB: string;
begin
  try

    CommandTextA := 'select sum(FN_DEPOSIT_AMT) as SUM_DEPOSIT_AMT from FNT_DEPOSIT_D where FN_DOC_NO='+
                    QtdStr(l_fn_deposit_no.Caption, ' and pb_cmp_cd=')+
                    QtdStr(user.pb_cmp_cd, ' ');

    cds_update.Data := cds_update.DataRequest(CommandTextA);
    if cb_select.Checked then
      CommandTextA := BathStrThai(cds_update.FieldByName('SUM_DEPOSIT_AMT').AsFloat)
    else
      CommandTextA := BathStrEng(cds_update.FieldByName('SUM_DEPOSIT_AMT').AsFloat);
    cds_update.Close;
    CommandTextA := 'select a.FN_DOC_NO, a.OP_HN, c.op_hn_local, a.FN_DOC_DATE, a.pb_cmp_cd, '+
       '(b.PB_PFX_DES||'' ''||b.OP_NAME||'' ''||b.OP_SNAME) as ptname, '+
       '(case when a.fn_sts=''T'' then ''คืนเงินมัดจำ'' else ''ใบรับเงินมัดจำ'' end) as fn_sts, '+
       '(f.PB_PFX_DES||'' ''||f.EM_NAME||'' ''||f.EM_SNAME) as pb_user_name,  '''+CommandTextA+''' as SUM_AMT_STR '+
       'from FNT_DEPOSIT_H a '+
       'left join opm_pt b on(a.op_hn=b.op_hn) '+
       'left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd) '+
       'left join scm_user_detail d on(d.pb_user=a.pb_user_create and '+
       'd.pb_cmp_cd=a.pb_cmp_cd and d.em_cmp_cd=a.pb_cmp_cd) '+
       'left join EMM_EMPLOYEE f on (f.EM_CD=d.em_cd and f.EM_CMP_CD=d.em_cmp_cd) '+
       'where a.FN_DOC_NO='+QtdStr(l_fn_deposit_no.Caption, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');

    CommandTextB := 'select a.PH_DRUG, b.PH_TRADNAME, a.FN_DEPOSIT_AMT '+
                    'from FNT_DEPOSIT_D a '+
                    'left join phm_drug b on(b.PH_DRUG_CD=a.PH_DRUG) '+
                    'where a.FN_DOC_NO='+QtdStr(l_fn_deposit_no.Caption, ' and a.pb_cmp_cd=')+
                    QtdStr(user.pb_cmp_cd, ' order by a.PH_DRUG');

    if FileExists(path+F_REPORT_PATH+'fin_depositap.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'fin_depositap.rtm');
      PRT.PRT := PChar('FIN01_PRT');
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_depositap.rtm ไม่เจอ', mtError, [mbOK], 0);
      exit;
    end;
    MISC.RemoteServer := dm_master.socket_conn;
    PRT.command_str1 := PCHAR(CommandTextA);
    PRT.command_str2 := Pchar(CommandTextB);
    PRT.caption := PRT.AFile;
    PRT.DeviceType := 'Screen';
    dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
  finally

  end;
end;

end.
