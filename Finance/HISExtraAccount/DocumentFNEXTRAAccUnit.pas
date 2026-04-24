unit DocumentFNEXTRAAccUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxLookAndFeelPainters,
  StdCtrls, cxButtons, cxPC, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, DBClient, ExtCtrls, cxLookAndFeels,
  cxContainer, cxTextEdit, CommonKHS, MConnect, SConnect, Grids, DBGrids,
  siComp, CommonDll, cxCheckBox, cxCurrencyEdit, dxSkinsCore, dxSkinBlack,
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
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator,
  cxPCdxBarPopupMenu;

type
  TDocumentFNEXTRAFrmAcc = class(TForm)
    g_headDBTableView1: TcxGridDBTableView;
    g_headLevel1: TcxGridLevel;
    g_head: TcxGrid;
    g_detail: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    b_cancel: TcxButton;
    b_print_document: TcxButton;
    b_close: TcxButton;
    cds_head: TClientDataSet;
    ds_head: TDataSource;
    cds_detail: TClientDataSet;
    ds_detail: TDataSource;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    e_hn: TcxTextEdit;
    Label1: TLabel;
    e_name: TcxTextEdit;
    Label2: TLabel;
    g_headDBTableView1Column1: TcxGridDBColumn;
    g_headDBTableView1Column2: TcxGridDBColumn;
    g_headDBTableView1Column3: TcxGridDBColumn;
    g_headDBTableView1Column4: TcxGridDBColumn;
    g_headDBTableView1Column5: TcxGridDBColumn;
    g_headDBTableView1Column6: TcxGridDBColumn;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cds_update: TClientDataSet;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    siLang1: TsiLang;
    g_headDBTableView1Column7: TcxGridDBColumn;
    cxCancel: TcxStyle;
    cds_search: TClientDataSet;
    b_cancelall: TcxButton;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cds_sum: TClientDataSet;
    cb_preview: TcxCheckBox;
    cxGridDBTableView1Column5: TcxGridDBColumn;
    cb_thai_eng: TcxCheckBox;
    g_headDBTableView1Column8: TcxGridDBColumn;
    ClientDataSet1: TClientDataSet;
    e_ar: TcxTextEdit;
    Label3: TLabel;
    procedure b_cancelClick(Sender: TObject);
    procedure g_headDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
    procedure b_cancelallClick(Sender: TObject);
    procedure b_print_documentClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    aresult: boolean;
    CommandTextA, CommandTextB: string;
    FCDS : TClientDataSet;
    InOut: string;
    procedure GetDB;
  end;

function ADocumentFNEXTRAExecAcc(op_hn, op_name, AINOUT: string): boolean;

implementation

uses DMFinOPDUnit, dmMasterUnit, dmPrintUnit, MainUnit;


{$R *.dfm}

function ADocumentFNEXTRAExecAcc(op_hn, op_name, AINOUT: string): boolean;
var
  DocumentFNEXTRAFrmAcc: TDocumentFNEXTRAFrmAcc;
begin
  result := false;
  DocumentFNEXTRAFrmAcc := TDocumentFNEXTRAFrmAcc.Create(Application);
  with DocumentFNEXTRAFrmAcc do
  try
    result := false;
    e_hn.Text := op_hn;
    //e_ar.Text := ar_name;
    //e_local_hn.Text := cds.fieldbyname('op_hn_local').AsString;
    e_name.Text := op_name;
    //e_ar.Text := ar_name;
    DocumentFNEXTRAFrmAcc.InOut := AINOUT;
    //FCDS := cds;
    {cds_head.RemoteServer := cds.RemoteServer;
    cds_head.ProviderName := 'dsp_nest';
    cds_update.RemoteServer := cds.RemoteServer;
    cds_update.ProviderName := 'dsp_cmd';
    cds_search.RemoteServer := cds.RemoteServer;
    cds_search.ProviderName := 'dsp_cmd';}
    aresult := false;
    {CommandTextA := '"select distinct rh.op_hn, rh.fn_doc_no, rs.pb_rec_des, ass.op_asgn_sts, dt.fn_doc_des, rtrim(ltrim(ar.firstname ||'' ''|| ar.name1)) as ar_name, rh.pb_user_now '+
                    'from '+
                    'fnt_recept_head rh '+
                    'left join opt_assign ass on(ass.op_hn=rh.op_hn and ass.op_vt_date=rh.op_vt_date and ass.op_vt_no=rh.op_vt_no and ass.pb_cmp_cd=rh.pb_cmp_cd) '+
                    'left join pbm_record_status rs on(rs.pb_rec_cd=ass.op_asgn_sts) '+
                    'left join fnm_document_type dt on(dt.fn_doc_type=rh.fn_doc_type) '+
                    'left join ar on (ar.code=rh.ar_cd) '+
                    'where rh.op_hn='+QtdStr(e_hn.Text, '"');
    CommandTextA := CommandTextA+';"select fc.fn_desthi, rd.fn_paid_amt, rd.fn_doc_date, rd.fn_doc_no '+
                    'from fnt_recept_detail rd left join fnm_code fc on (fc.fn_cd=rd.fn_cd) '+
                    'where rd.fn_doc_no=:fn_doc_no "';
    cds_head.Data := cds_head.DataRequest(CommandTextA);
    cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]);}

    GetDB;
    DocumentFNEXTRAFrmAcc.ShowModal;
    result := aresult;
  finally
    DocumentFNEXTRAFrmAcc.Free;
  end;
end;

{procedure TDocumentFNEXTRAFrm.b_cancelClick(Sender: TObject);
var
  Last: string;
  D: TdateTime;
  i: integer;
begin
  D := GetDateTimeFromServer(dm_master.socket_conn);

  if Trunc(D)<>
     Trunc(cds_head.FieldByName('fn_doc_date').AsDateTime) then
  begin
    MessageDlg('ยกเลิกไม่ได้เพราะวันที่ต่างกัน', mtError, [mbOK], 0);
    exit;
  end;
  if MessageDlg('คุณต้องการจะยกเลิกเลขที่เอกกระสาร '+cds_head.FieldByName('fn_doc_no').AsString+' Type ของเอกสาร '+cds_head.FieldByName('fn_doc_des').AsString+' หรือไม่', mtError, [mbYes,mbNo], 0)=mrno then
  begin
    exit;
  end;
  Last := cds_head.FieldByName('pb_user_last').AsString;

  {cds_update.CommandText := 'update fnt_head_deposit set fn_deposit_sts='''' where op_hn='+
  QtdStr(cds_head.FieldByName('op_hn'), ' and date(fn_deposit_dt)=')+QtdBDMY_WO_TIME(D, '');
  cds_update.Execute;}

  {cds_update.CommandText := 'update fnt_recept_head set fn_pay_sts=''CANCEL'', pb_user_last='+
    QtdStr(cds_head.FieldByName('pb_user_last').AsString, ', pb_user_now=')+
    QtdStr(user.pb_user, ' ')+
    'where fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no'), ' and fn_doc_type=')+
    QtdStr(cds_head.FieldByName('fn_doc_type'), ' ');}

{  cds_update.CommandText := 'update fnt_recept_head set fn_pay_sts=''CANCEL'', pb_user_last='+
    QtdStr(cds_head.FieldByName('pb_user_last').AsString, ', pb_user_now=')+
    QtdStr(user.pb_user_cd, ' ')+
    'where fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no'), ' and fn_doc_type=')+
    QtdStr(cds_head.FieldByName('fn_doc_type'), ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');
  cds_update.Execute;

  //cds_update.CommandText := 'update fnt_recept_detail_opd set fn_sts=''CANCEL'' '+
    //'where fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no'), ' ');

  cds_update.CommandText := 'update fnt_recept_detail_opd set fn_sts=''CANCEL'' '+
    'where fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no'), ' and fn_doc_type=')+
    QtdStr(cds_head.FieldByName('fn_doc_type'), ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');
  cds_update.Execute;


  GetDB;
  MessageDlg('ยกเลิกเอกสารเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
  aresult := true;
end;}

procedure TDocumentFNEXTRAFrmAcc.b_cancelClick(Sender: TObject);
var
  Last: string;
  D: TdateTime;
  i: integer;
begin
  D := dm_master.GetDateTime;
  if Trunc(D)<>
     Trunc(cds_head.FieldByName('fn_doc_date').AsDateTime) then
  begin
    if CheckFN_CANCEL_STS()<>'T' then
    begin
      MessageDlg('ยกเลิกไม่ได้เพราะวันที่ต่างกัน', mtError, [mbOK], 0);
      exit;
    end;  
  end;
  if not (MessageDlg('คุณต้องการจะยกเลิกเลขที่เอกกระสาร '+cds_head.FieldByName('fn_doc_no').AsString+' Type ของเอกสาร '+cds_head.FieldByName('fn_doc_des').AsString+' หรือไม่', mtError, [mbYes,mbNo], 0)=mryes) then
  begin
    exit;
  end;
  
  SQLProcedure(VarArrayOf(['DOCNO_OPD_CANCEL',
     (user.pb_cmp_cd),
    cds_head.FieldByName('op_hn').AsString,
    cds_head.FieldByName('op_vt_no').AsInteger,
    cds_head.FieldByName('op_vt_date').AsDateTime,
    cds_head.FieldByName('op_asgn_no').AsInteger,
    cds_head.FieldByName('op_asgn_date').AsDateTime,
    cds_head.FieldByName('fn_doc_no').AsString,
    cds_head.FieldByName('fn_doc_type').AsString,
     (user.pb_user_cd)]));

  GetDB;
  MessageDlg('ยกเลิกเอกสารเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
  aresult := true;
end;

{procedure TDocumentFNEXTRAFrm.GetDB;
begin
  CommandTextA := 'select distinct rh.op_hn, rh.fn_doc_type, rh.fn_doc_no, rh.fn_doc_type, rh.fn_doc_date, '+
                    'rs.pb_rec_des, dt.fn_doc_des, '+
                    'rh.pb_user_now, rh.pb_user_last, rh.fn_pay_sts '+
                    'from '+
                    'fnt_recept_head rh '+                         //order by rh.fn_doc_no
                    'left join pbm_record_status rs on(rs.pb_rec_cd=rh.fn_pay_sts) '+
                    'left join fnm_document_type dt on(dt.fn_doc_type=rh.fn_doc_type) '+
                    'where rh.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and rh.op_hn=')+
                    QtdStr(e_hn.Text, ' and rh.fn_doc_type=''009'' ');
  CommandTextB := 'select rd.fn_cd, fc.fn_desthi, rd.fn_paid_amt, rd.fn_disc_amt, rd.fn_doc_date, rd.fn_doc_no '+
                  'from fnt_recept_detail rd '+
                  'left join fnm_code fc on (fc.fn_cd=rd.fn_cd) '+
                  'where rd.fn_doc_no=:fn_doc_no and rd.fn_doc_type=:fn_doc_type ';
  cds_head.Data := cds_head.DataRequest(VarArrayOf([CommandTextA, CommandTextB]));
  cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]);
end;}

procedure TDocumentFNEXTRAFrmAcc.GetDB;
begin
  CommandTextA := 'select distinct rh.pb_cmp_cd, rh.op_hn, a.op_hn_local, rh.fn_doc_type, rh.fn_doc_no, rh.fn_doc_date, '+
                    'rs.pb_rec_des, dt.fn_doc_des, rtrim(ltrim(ar.firstname ||'' ''|| ar.name1)) as ar_name, '+
                    'rh.pb_user_now, rh.op_vt_no, rh.op_vt_date, rh.pb_user_last, rh.pb_user_now, rh.fn_pay_sts, '+
                    'rh.op_vt_no, rh.op_vt_date, rh.op_asgn_no, rh.op_asgn_date, rh.fn_vat, rh.fn_vat_extent '+
                    'from '+
                    'fnt_recept_head rh '+
                    'left join fnm_extraacc a on(a.op_hn=rh.op_hn and a.pb_cmp_cd=rh.pb_cmp_cd) '+
                    'left join opt_assign ass on(ass.op_hn=rh.op_hn and ass.op_vt_date=rh.op_vt_date and ass.op_vt_no=rh.op_vt_no and ass.pb_cmp_cd=rh.pb_cmp_cd) '+
                    'left join pbm_record_status rs on(rs.pb_rec_cd=rh.fn_pay_sts) '+
                    'left join fnm_document_type dt on(dt.fn_doc_type=rh.fn_doc_type) '+
                    'left join BCAR ar on (ar.code=rh.ar_cd) '+
                    'where rh.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and rh.op_hn=')+
                    QtdStr(e_hn.Text, ' ')+' and rh.PB_INOUT='''+INOUT+
                    ''' and rh.fn_doc_type=''009'' and rh.fn_doc_type<>''006'' and rh.ip_an='''' order by rh.fn_doc_date desc ';
  CommandTextB := 'select rd.fn_cd, fc.fn_desthi, '+
                  '(case when rr.fn_vat_extent=''N'' then rd.fn_paid_amt when rr.fn_vat_extent=''I'' then rd.fn_paid_amt '+
                  'when rr.fn_vat_extent=''E'' then (rd.fn_paid_amt+(rd.fn_paid_amt*rr.fn_vat/100)) end) as fn_paid_amt, '+
                  '(case when rr.fn_vat_extent=''N'' then rd.fn_disc_amt when rr.fn_vat_extent=''I'' then rd.fn_disc_amt '+
                  'when rr.fn_vat_extent=''E'' then (rd.fn_disc_amt+(rd.fn_disc_amt*rr.fn_vat/100)) end) as fn_disc_amt, '+
                  'rd.fn_doc_date, rd.fn_doc_no '+
                  'from fnt_recept_detail rd '+
                  'left join fnt_recept_head rr on (rr.fn_doc_no=rd.fn_doc_no and rr.fn_doc_type=rd.fn_doc_type and rr.pb_cmp_cd=rd.pb_cmp_cd) '+
                  'left join fnm_code fc on (fc.fn_cd=rd.fn_cd) '+
                  'where rd.fn_doc_no=:fn_doc_no and rd.fn_doc_type=:fn_doc_type and rd.pb_cmp_cd=:pb_cmp_cd ';
  cds_head.Data := cds_head.DataRequest(VarArrayOf([CommandTextA, CommandTextB]));
  cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]);
end;

{
procedure TDocumentFNEXTRAFrm.b_print_documentClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  S: string;
  A: Double;
begin
  A := 0;
  cds_detail.First;
  while not cds_detail.Eof do
  begin
    A := A+cds_detail.FieldByName('fn_paid_amt').AsFloat;
    cds_detail.next;
  end;

  {S := ' "select a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, '+
  //'k.fn_pay_des,
  's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+BathStrThai(A)+''' as BathDes, '''+user.pb_user_des+''' as user_name '+
  'from fnt_recept_head a '+
  'left join fnm_extra b on(b.op_hn=a.op_hn) '+
  'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
  'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
  //'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
  'where a.pb_cmp_cd='''+user.pb_cmp+''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' and fn_doc_type=''009'' order by a.fn_doc_no "';
  }


{  if cb_thai_eng.Checked then
  begin
    S := ' "select a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
    //'k.fn_pay_des,
    's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+BathStrThai(A)+''' as BathDes, '''+user.pb_user_des+''' as user_name, a.fn_pay_sts '+
    'from fnt_recept_head a '+
    'left join fnm_extra b on(b.op_hn=a.op_hn) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    //'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' and fn_doc_type=''009'' order by a.fn_doc_no desc "';

    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt '+
         'from fnt_recept_detail a '+
         'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
  end
  else
  begin
    S := ' "select a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
    //'k.fn_pay_des,
    's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+BathStrEng(A)+''' as BathDes, '''+user.pb_user_des+''' as user_name, a.fn_pay_sts '+
    'from fnt_recept_head a '+
    'left join fnm_extra b on(b.op_hn=a.op_hn) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    //'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' and fn_doc_type=''009'' order by a.fn_doc_no "';
    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt '+
         'from fnt_recept_detail a '+
         'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
  end;

  MISC.App := Application;
  MISC.RemoteServer := cds_update.RemoteServer;
  MISC.User := user;
  PRT.command_str1 := PCHAR(S);
  PRT.Company := PCHAR('กล้วยน้ำไทย');
  PRT.Address := PCHAR('');
  PRT.AFile := PCHAR(path+F_REPORT_PATH+'FINEXTRA.rtm');
  PRT.caption := PCHAR(path+F_REPORT_PATH+'FINEXTRA.rtm');
  PRT.PRT := PCHAR('FIN01_PRT');
  if cb_preview.Checked then
    PRT.DeviceType := PCHAR('Screen')
  else
    PRT.DeviceType := PCHAR('Printer');

  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
  //NestPrintServer(MISC, PRT);
  //NestPrintServer(MISC, PRT);
end;
}

procedure TDocumentFNEXTRAFrmAcc.g_headDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    if  (ARecord.Values[g_headDBTableView1Column7.Index]='CANCEL') then
    begin
      AStyle := cxCancel;
    end;
  end;
end;

procedure TDocumentFNEXTRAFrmAcc.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TDocumentFNEXTRAFrmAcc.b_cancelallClick(Sender: TObject);
var
  Last: string;
  D: TdateTime;
  i: integer;
begin
  //D := QtdBDMY_WO_TIME(GetDateTimeFromServer(dm_master.TSocketConnection), '');
  //D := GetDateTimeFromServer(dm_master.socket_conn);
  //i := Trunc(D);
  D := dm_master.GetDateTime;
  if Trunc(D)<>
     Trunc(cds_head.FieldByName('fn_doc_date').AsDateTime) then
  begin
    MessageDlg('ยกเลิกไม่ได้เพราะวันที่ต่างกัน', mtError, [mbOK], 0);
    exit;
  end;
  
  if MessageDlg('คุณต้องการจะยกเลิกเลขที่เอกกระสารทั้วหมดหรือไม่', mtError, [mbYes,mbNo], 0)=mrno then
  begin
    exit;
  end;


 {cds_update.CommandText := 'update opt_visit set op_vt_fn_sts='''' where op_hn='+
    QtdStr(cds_head.FieldByName('op_hn'), ' and op_vt_no=')+
    QtdStr(cds_head.FieldByName('op_vt_no'), ' and op_vt_date=')+
    QtdBDMY_WO_TIME(cds_head.FieldByName('op_vt_date'), '');
  cds_update.Execute;

  cds_update.CommandText := 'update opt_assign set op_asgn_fn_sts='''' where op_hn='+
    QtdStr(cds_head.FieldByName('op_hn'), ' and op_vt_no=')+
    QtdStr(cds_head.FieldByName('op_vt_no'), ' and op_vt_date=')+
    QtdBDMY_WO_TIME(cds_head.FieldByName('op_vt_date'), '');
  cds_update.Execute;}

  cds_update.CommandText := 'update fnt_recept_head set fn_pay_sts=''CANCEL'', pb_user_last='+
    QtdStr(cds_head.FieldByName('pb_user_last').AsString, ', pb_user_now=')+
    QtdStr(user.pb_user_cd, ' ')+
    'where fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no'), ' and fn_doc_type=')+
    QtdStr(cds_head.FieldByName('fn_doc_type'), ' ');
  cds_update.Execute;

  {cds_update.CommandText := 'update fnt_recept_detail_opd set fn_sts=''CANCEL'' '+
    'where fn_doc_no='+QtdStr(cds_head.FieldByName('fn_doc_no'), ' ');
  cds_update.Execute;}

  GetDB;
  aresult := true;
end;

procedure TDocumentFNEXTRAFrmAcc.b_print_documentClick(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  S: string;
  A: Double;
  B: TBookmark;
  SS, SS_VAT: string;
begin
  A := 0;
  ss := 'select sum(a.fn_paid_amt) as fn_paid_amt, '+
        'sum(case when b.fn_vat_extent=''N'' then a.fn_paid_amt when b.fn_vat_extent=''I'' then a.fn_paid_amt '+
        'when b.fn_vat_extent=''E'' then (a.fn_paid_amt+(a.fn_paid_amt*b.fn_vat/100)) end) as fn_paid_vat_amt '+
        'from fnt_recept_detail a left join fnt_recept_head b on(b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type and b.pb_cmp_cd=a.pb_cmp_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' and a.fn_doc_type=''009'' ';
        //' group by b.fn_vat_extent, a.fn_paid_amt, b.fn_vat ';
  cds_sum.Data := cds_sum.DataRequest(ss);
  if cb_thai_eng.Checked then
  begin
    SS := BathStrThai(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    SS_VAT := BathStrThai(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
  end
  else
  begin
    SS := BathStrEng(cds_sum.FieldByName('fn_paid_amt').AsFloat);
    SS_VAT := BathStrEng(cds_sum.FieldByName('fn_paid_vat_amt').AsFloat);
  end;
  cds_sum.Close;

  if cb_thai_eng.Checked then
  begin
    S := ' "select a.pb_cmp_cd, a.op_hn, b.op_hn_local, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
    's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+SS_VAT+''' as BathDes, '''+user.pb_user_des+''' as user_name, a.fn_vat, a.fn_vat_extent, a.fn_pay_sts, '+
    'rtrim(ltrim(v.firstname ||'' ''|| v.name1||'' (''||a.ar_cd||'')'')) as ar_name, '+
    'v.billaddress as ar_addr, a.op_vt_no, a.op_asgn_no, a.op_vt_date, a.op_asgn_date, a.fn_pay_cd, z.fn_pay_des, v.taxno '+
    'from fnt_recept_head a '+
    'left join fnm_extraacc b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join bcar v on(v.code=a.ar_cd) '+
    'left join fnm_pay z on(z.fn_pay_cd=a.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' and fn_doc_type=''009'' order by a.fn_doc_no "';
    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt, a.fn_paid_amt as fn_total '+
         'from fnt_recept_detail a '+
         'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
  end
  else
  begin
    S := ' "select a.pb_cmp_cd, a.op_hn, b.op_hn_local, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
    's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+SS_VAT+''' as BathDes, '''+user.pb_user_des+''' as user_name, a.fn_vat, a.fn_vat_extent, a.fn_pay_sts, '+
    'rtrim(ltrim(v.firstname ||'' ''|| v.name1||'' (''||a.ar_cd||'')'')) as ar_name, '+
    'v.billaddress as ar_addr, a.op_vt_no, a.op_asgn_no, a.op_vt_date, a.op_asgn_date, a.fn_pay_cd, z.fn_pay_des, v.taxno '+
    'from fnt_recept_head a '+
    'left join fnm_extraacc b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join bcar v on(v.code=a.ar_cd) '+
    'left join fnm_pay z on(z.fn_pay_cd=a.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+cds_head.FieldByName('fn_doc_no').AsString+''' and fn_doc_type=''009'' order by a.fn_doc_no "';
    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_deseng as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt, a.fn_paid_amt as fn_total '+
         'from fnt_recept_detail a '+
         'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
  end;

  MISC.App := Application;
  MISC.RemoteServer := cds_update.RemoteServer;
  MISC.User := user;
  PRT.command_str1 := PCHAR(S);
  PRT.Company := PCHAR('กล้วยน้ำไทย');
  PRT.Address := PCHAR('');
  PRT.AFile := PCHAR(path+F_REPORT_PATH+'FINEXTRAACC.rtm');
  PRT.caption := PCHAR(path+F_REPORT_PATH+'FINEXTRAACC.rtm');
  PRT.PRT := PCHAR('FIN01_PRT');
  if cb_preview.Checked then
    PRT.DeviceType := PCHAR('Screen')
  else
    PRT.DeviceType := PCHAR('Printer');

  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
end;

end.
