unit DepositListUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxPC, Menus, cxLookAndFeelPainters, StdCtrls,
  cxButtons, cxCurrencyEdit, siComp, cxLookAndFeels, DBClient, cxTextEdit,
  cxContainer, cxCheckBox, ExtCtrls, ActnList, CommonKHS,
  cxDBLookupComboBox, commondll, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator,
  cxPCdxBarPopupMenu;

type
  TfrmDepositList = class(TForm)
    g_head: TcxGrid;
    g_headDBTableView1: TcxGridDBTableView;
    g_headDBTableView1Column8: TcxGridDBColumn;
    g_headDBTableView1Column2: TcxGridDBColumn;
    g_headDBTableView1Column3: TcxGridDBColumn;
    g_headDBTableView1Column6: TcxGridDBColumn;
    g_headLevel1: TcxGridLevel;
    g_detail: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    b_cancel: TcxButton;
    b_print_document: TcxButton;
    b_close: TcxButton;
    cb_preview: TcxCheckBox;
    cb_select: TcxCheckBox;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    e_hn_local: TcxTextEdit;
    e_name: TcxTextEdit;
    cds_head: TClientDataSet;
    ds_head: TDataSource;
    cds_detail: TClientDataSet;
    ds_detail: TDataSource;
    cds_update: TClientDataSet;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxCancel: TcxStyle;
    siLang1: TsiLang;
    cds_search: TClientDataSet;
    cds_sum: TClientDataSet;
    b_view: TcxButton;
    b_select: TcxButton;
    Label4: TLabel;
    Shape2: TShape;
    Label3: TLabel;
    Shape1: TShape;
    cxGridDBTableView1Column5: TcxGridDBColumn;
    cxGridDBTableView1Column6: TcxGridDBColumn;
    cxButton1: TcxButton;
    procedure b_selectClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure b_viewClick(Sender: TObject);
    procedure b_print_documentClick(Sender: TObject);
    procedure b_cancelClick(Sender: TObject);
    procedure g_headDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure cds_detailAfterScroll(DataSet: TDataSet);
    procedure cxGridDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ReturnAmout(D: TDatetime); 
    procedure GetDB;
  end;

var
  frmDepositList: TfrmDepositList;

procedure DepositListExec(op_hn_local, ptname: string);

implementation

uses dmMasterUnit, SearchHNUnit, dmPrintUnit, MainUnit;

{$R *.dfm}

procedure DepositListExec(op_hn_local, ptname: string);
begin
  frmDepositList := TfrmDepositList.Create(application);
  try
    frmDepositList.e_hn_local.Text := op_hn_local;
    frmDepositList.e_name.Text := ptname;
    frmDepositList.ShowModal;
  finally
    FreeAndNil(frmDepositList);
  end;
end; 

procedure TfrmDepositList.b_selectClick(Sender: TObject);
begin
  GetDB;
end;

procedure TfrmDepositList.GetDB;
var
  CommandTextA, CommandTextB: string;
begin
  CommandTextA := 'select a.FN_DOC_NO, a.OP_HN, a.FN_DOC_DATE, a.pb_cmp_cd, '+
       '(b.PB_PFX_DES||'' ''||b.OP_NAME||'' ''||b.OP_SNAME) as ptname, '+
       '(case when a.fn_sts=''T'' then ''คืนเงินเรียบร้อยแล้ว'' else '''' end) as fn_sts, '+
       '(f.PB_PFX_DES||'' ''||f.EM_NAME||'' ''||f.EM_SNAME) as pb_user_name '+
       'from FNT_DEPOSIT_H a '+
       'left join opm_pt b on(a.op_hn=b.op_hn) '+
       'left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd) '+
       'left join scm_user_detail d on(d.pb_user=a.pb_user_create and '+
       'd.pb_cmp_cd=a.pb_cmp_cd and d.em_cmp_cd=a.pb_cmp_cd) '+
       'left join EMM_EMPLOYEE f on (f.EM_CD=d.em_cd and f.EM_CMP_CD=d.em_cmp_cd) '+
       'where c.op_hn_local='+QtdStr(e_hn_local.Text, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');

  CommandTextB := 'select a.idx_id, a.PH_DRUG, b.PH_TRADNAME, a.FN_DEPOSIT_AMT, a.op_return_dt, '+
                  //'(case when a.op_return_dt is null then '' '' else ''R'' end) as STS from FNT_DEPOSIT_D a '+
                  '(case when a.op_return_dt is null then ''X'' else ''W'' end) as STS from FNT_DEPOSIT_D a '+
                  'left join phm_drug b on(b.PH_DRUG_CD=a.PH_DRUG) '+
                  'where a.FN_DOC_NO=:FN_DOC_NO and a.pb_cmp_cd=:pb_cmp_cd order by a.PH_DRUG';
  
  cds_head.Data := cds_head.DataRequest(VarArrayOf([CommandTextA, CommandTextB]));
  cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]);
  if cds_head.IsEmpty then
  begin
    MessageDlg('ไม่มีข้อมูล', mtError, [mbOK], 0);
  end;
end;

procedure TfrmDepositList.FormShow(Sender: TObject);
begin
  frmDepositList.WindowState := wsMaximized;
  if trim(e_hn_local.Text)<>'' then
  begin
    frmDepositList.GetDB;
  end;
end;

procedure TfrmDepositList.b_viewClick(Sender: TObject);
var
  op_hn_local, ptname: string;
begin
  SearchHNExec(op_hn_local, ptname);
  if trim(op_hn_local)<>'' then
  begin
    e_hn_local.Text := op_hn_local;
    e_name.Text := ptname;
    GetDB;
  end;
end;

procedure TfrmDepositList.b_print_documentClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  CommandTextA, CommandTextB: string;
begin
  try

    CommandTextA := 'select sum(FN_DEPOSIT_AMT) as SUM_DEPOSIT_AMT from FNT_DEPOSIT_D where FN_DOC_NO='+
                    QtdStr(cds_head.FieldByName('fn_doc_no').AsString {l_fn_deposit_no.Caption}, ' and pb_cmp_cd=')+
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
      QtdStr(cds_head.FieldByName('fn_doc_no').AsString, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');

    CommandTextB := 'select a.idx_id, a.PH_DRUG, b.PH_TRADNAME, a.FN_DEPOSIT_AMT '+
                    'from FNT_DEPOSIT_D a '+
                    'left join phm_drug b on(b.PH_DRUG_CD=a.PH_DRUG) '+
                    'where a.FN_DOC_NO='+QtdStr(cds_head.FieldByName('fn_doc_no').AsString, ' and a.pb_cmp_cd=')+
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

procedure TfrmDepositList.b_cancelClick(Sender: TObject);
var
  S: string;
  D: TDatetime;
  //B: Tbookmark;
begin
  if (MessageDlg('คุณต้องการคืนเงินมัดจำของ เลขที่เอกสาร หรือไม่', mtInformation, [mbOK, mbCancel], 0)=mrCancel) then
  begin
    exit;
  end;

  //cds_update.CommandText := 'update FNT_DEPOSIT_H set fn_sts=''T'', pb_user_last=pb_user_now, pb_user_now='''+
  //                          user.pb_user_cd+''', '+
  //                          'fn_return_date=current date, fn_return_time=current time, pb_now=current timestamp '+
  //                          'where fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no'), ' ' );
  //cds_update.Execute;
  if cds_detail.State=dsEdit then
    cds_detail.Post;
  //B := cds_detail.GetBookmark;
  cds_detail.DisableControls;
  cds_detail.First;
  try
    //D := GetDateTimeFromServer(dm_master.socket_conn);
    D := dm_master.GetDateTime;
    while not cds_detail.Eof do
    begin
      if cds_detail.FieldByName('sts').AsString='R' then
      begin
        cds_update.CommandText := 'update FNT_DEPOSIT_D set op_return_dt='''+
          FormatDateTime('yyyy-mm-dd hh:mm:ss', D)+''', pb_user_now='+
          QtdStr(user.pb_user_cd, ' where idx_id=')+QtdStr(cds_detail.FieldByName('idx_id'), ' and op_return_dt is null ' );
        cds_update.Execute;
      end;
      cds_detail.Next;
    end;
  finally
    //cds_detail.GotoBookmark(B);
    cds_detail.EnableControls;
  end;
  ReturnAmout(D);
  //b_print_documentClick(nil);
  
  GetDB;
end;

procedure TfrmDepositList.g_headDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    if  (ARecord.Values[g_headDBTableView1Column3.Index]<>'') then
    begin
      AStyle := cxCancel;
    end;
  end;
end;

procedure TfrmDepositList.cds_detailAfterScroll(DataSet: TDataSet);
begin
  if DataSet.FieldByName('op_return_dt').IsNull then
  begin
    DataSet.FieldByName('STS').ReadOnly := false;
  end
  else
  begin
    DataSet.FieldByName('STS').ReadOnly := true;
  end;
end;

procedure TfrmDepositList.ReturnAmout(D: TDatetime);
var
  MISC: TMISC;
  PRT: TPRT;
  CommandTextA, CommandTextB: string;
begin
  try
    CommandTextA := 'select sum(FN_DEPOSIT_AMT) as SUM_DEPOSIT_AMT from FNT_DEPOSIT_D where FN_DOC_NO='+
                    QtdStr(cds_head.FieldByName('fn_doc_no').AsString {l_fn_deposit_no.Caption}, ' and pb_cmp_cd=')+
                    QtdStr(user.pb_cmp_cd, ' ');
                     
    cds_update.Data := cds_update.DataRequest(CommandTextA);
    if cb_select.Checked then
      CommandTextA := BathStrThai(cds_update.FieldByName('SUM_DEPOSIT_AMT').AsFloat)
    else
      CommandTextA := BathStrEng(cds_update.FieldByName('SUM_DEPOSIT_AMT').AsFloat);
    cds_update.Close;
//    CommandTextA := 'select a.FN_DOC_NO, a.OP_HN, c.op_hn_local, a.FN_DOC_DATE, a.pb_cmp_cd, '+
//       '(b.PB_PFX_DES||'' ''||b.OP_NAME||'' ''||b.OP_SNAME) as ptname, '+
//       '(case when a.fn_sts=''T'' then ''คืนเงินมัดจำ'' else ''ใบรับเงินมัดจำ'' end) as fn_sts, '+
//       '(f.PB_PFX_DES||'' ''||f.EM_NAME||'' ''||f.EM_SNAME) as pb_user_name,  '''+CommandTextA+''' as SUM_AMT_STR '+
//       'from FNT_DEPOSIT_H a '+
//       'left join opm_pt b on(a.op_hn=b.op_hn) '+
//       'left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd) '+
//       'left join scm_user_detail d on(d.pb_user=a.pb_user_create and '+
//       'd.pb_cmp_cd=a.pb_cmp_cd and d.em_cmp_cd=a.pb_cmp_cd) '+
//       'left join EMM_EMPLOYEE f on (f.EM_CD=d.em_cd and f.EM_CMP_CD=d.em_cmp_cd) '+
//       'where a.FN_DOC_NO='+QtdStr(cds_head.FieldByName('fn_doc_no').AsString, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');
    CommandTextA := 'select a.*, '''+CommandTextA+''' as SUM_AMT_STR  from v_lending_products a where a.FN_DOC_NO='+
      QtdStr(cds_head.FieldByName('fn_doc_no').AsString, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');

    CommandTextB := 'select a.idx_id, a.PH_DRUG, b.PH_TRADNAME, a.FN_DEPOSIT_AMT '+
                    'from FNT_DEPOSIT_D a '+
                    'left join phm_drug b on(b.PH_DRUG_CD=a.PH_DRUG) '+
                    'where a.FN_DOC_NO='+QtdStr(cds_head.FieldByName('fn_doc_no').AsString, ' and a.pb_cmp_cd=')+
                    QtdStr(user.pb_cmp_cd, ' and op_return_dt=''')+FormatDateTime('yyyy-mm-dd hh:mm:ss', D)+''' order by a.PH_DRUG';

    if FileExists(path+F_REPORT_PATH+'fin_return_doposit.rtm') then
    begin
      PRT.AFile := PChar(path+F_REPORT_PATH+'fin_return_doposit.rtm');
      PRT.PRT := PChar('FIN01_PRT');
    end
    else
    begin
      MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_return_doposit.rtm ไม่เจอ', mtError, [mbOK], 0);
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

procedure TfrmDepositList.cxGridDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    if  not (VarIsNull(ARecord.Values[cxGridDBTableView1Column5.Index])) then
    begin
      AStyle := cxCancel;
    end;
  end;
end;

procedure TfrmDepositList.cxButton1Click(Sender: TObject);
begin
  if cds_detail.Active then
    if not cds_detail.IsEmpty then
      ReturnAmout(cds_detail.FieldByName('op_return_dt').AsDateTime);
end;

end.
