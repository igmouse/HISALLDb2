unit DepositUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxControls, cxContainer, cxEdit, cxTextEdit, cxPC,
  Menus, cxLookAndFeelPainters, cxButtons, cxCurrencyEdit, ExtCtrls, DB,
  DBClient, CommonKHS, siComp, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ActnList, MConnect, SConnect, CommonDll,
  cxLookAndFeels, ppEndUsr, ppProd, ppClass, ppReport, ppComm, ppRelatv,
  ppDB, ppDBPipe, ppBands, ppCache, Grids, DBGrids, ppCtrls, ppPrnabl,
  ppVar, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkSide, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinDarkRoom, dxSkinFoggy, dxSkinSeven, dxSkinSharp,
  ppParameter, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxPCdxBarPopupMenu, cxNavigator, ppDesignLayer, cxCheckBox;

type

  TDepositFrm = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label3: TLabel;
    b_exit: TcxButton;
    b_ok: TcxButton;
    ce_deposit: TcxCurrencyEdit;
    Bevel1: TBevel;
    cds_deposit: TClientDataSet;
    siLang1: TsiLang;
    Label4: TLabel;
    l_fn_deposit_no: TLabel;
    g_depositDBTableView1: TcxGridDBTableView;
    g_depositLevel1: TcxGridLevel;
    g_deposit: TcxGrid;
    l_op_hn: TLabel;
    Label7: TLabel;
    b_add: TcxButton;
    g_depositDBTableView1Column1: TcxGridDBColumn;
    g_depositDBTableView1Column2: TcxGridDBColumn;
    g_depositDBTableView1Column3: TcxGridDBColumn;
    ActionList1: TActionList;
    at_insert: TAction;
    at_save: TAction;
    cds_insert: TClientDataSet;
    l_ip_an: TLabel;
    Label6: TLabel;
    Label5: TLabel;
    l_ptname: TLabel;
    at_exit: TAction;
    ds_deposit: TDataSource;
    cxButton1: TcxButton;
    at_money: TAction;
    b_print: TcxButton;
    at_print: TAction;
    ppReport1: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    cds_print: TClientDataSet;
    ds_print: TDataSource;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLabel4: TppLabel;
    ppLabel7: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel15: TppLabel;
    ppLine1: TppLine;
    Label1: TLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    g_depositDBTableView1Column4: TcxGridDBColumn;
    cds_chk: TClientDataSet;
    ppDesigner1: TppDesigner;
    ppLabel5: TppLabel;
    ppLine2: TppLine;
    cb_select: TcxCheckBox;
    procedure ce_depositKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure at_insertExecute(Sender: TObject);
    procedure at_saveExecute(Sender: TObject);
    procedure at_exitExecute(Sender: TObject);
    procedure b_printClick(Sender: TObject);
    procedure at_printExecute(Sender: TObject);
    procedure at_moneyExecute(Sender: TObject);
  private
    { Private declarations }
    deposit_number: string;
  public
    { Public declarations }
    Deposit: TDeposit;
    PC: PChar;
  end;

function DepositExec(Dep: TDeposit): boolean;

implementation

uses dmPrintUnit, dmMasterUnit, ReturnDepositUnit, MainUnit;

{$R *.dfm}

function DepositExec(Dep: TDeposit): boolean;
var
  DepositFrm: TDepositFrm;
  //cds_insert: TClientDataSet;
  s, {yr,} count: string;
  i: integer;
  V: OleVariant;
begin
  Result := false;
  //result := PChar('');
  //Application := Dep.MICS.App;
  DepositFrm := TDepositFrm.Create(Application);
  with DepositFrm do
    try
      Deposit := Dep;
      //user := Deposit.User;
      //cds_deposit.RemoteServer := Deposit.MICS.RemoteServer;
      cds_deposit.ProviderName := 'dsp_cmd';
      if Deposit.MICS.LookAndFeelController <>nil then
      begin
        siLang1.ActiveLanguage := Deposit.mics.LangDispatcher.ActiveLanguage;
      end;
      //cds_insert.RemoteServer := Deposit.MICS.RemoteServer;
      cds_insert.ProviderName := 'dsp_cmd';
      s := 'select fn_deposit_no, fn_deposit_sts from fnt_head_deposit where op_hn='+
           QtdStr(string(Deposit.General.HN), ' and ip_an=')+
           QtdStr(string(Deposit.General.AN), ' and pb_cmp_cd=')+
           QtdStr(string(User.pb_cmp_cd), ' and fn_deposit_sts=''''');
      //cds_insert.Data := cds_insert.DataRequest(s);
      cds_insert.CommandText := S;
      cds_insert.Open;
      if cds_insert.IsEmpty then
      begin
        if MessageDlg('คุณต้องการสร้างเลขที่บัญชีใหม่เหรอไม่', mtWarning, [mbYes, mbNo], 0)=id_yes then
        begin
          cds_deposit.ProviderName := 'dsp_genno';
          V := cds_deposit.DataRequest(VarArrayOf(['GENARATE_FULL', 'GLOBAL', 'DEPOSIT', 'YYYYNNNNNN']));
          s := trim(VarToStr(V[0]));
          {s := widestring(cds_deposit.DataRequest('GLOBAL;DEPOSIT'));
          s := trim(s);
          s := GeneratePrimaryKeyYYN(s, 8);}
          
          cds_insert.CommandText :=
            'insert into fnt_head_deposit(fn_deposit_no, op_hn, ip_an, '+
            'pb_user_create, pb_user_last, pb_user_now, pb_cmp_cd) values ('+
            QtdStr(s)+QtdStr( (Deposit.General.HN))+QtdStr( (Deposit.General.AN))+
            QtdStr( (user.pb_user_cd))+ QtdStr( (user.pb_user_cd))+ QtdStr( (user.pb_user_cd)) +
            QtdStr( (user.pb_cmp_cd), ')');
          cds_insert.Execute;
        end
        else
        begin
          exit;
        end;
      end
      else
      begin
        s := cds_insert.FieldByName('fn_deposit_no').AsString;
      end;
      l_ptname.Caption :=  (Deposit.General.PTNAME);
      l_op_hn.Caption :=  (Deposit.General.LocalHN);
      l_ip_an.Caption :=  (Deposit.General.AN);
      l_fn_deposit_no.Caption := s;
      deposit_number := s;
      {cds_deposit.CommandText := 'select a.fn_deposit_dt, a.fn_deposit_no, a.op_hn, a.fn_deposit_amt, '+
           'b.pb_pfx_des||'' ''||b.em_name||'' ''||b.em_sname '+
           'from fnt_deposit a '+
           'left join emm_employee b on(c.em_cd=b.em_cd) '+
           'where fn_deposit_no='+qtdstr(s, ' and op_hn=')+
           QtdStr(Deposit.General.HN, ' and fn_deposit_sts=''''');
      cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);
      }
      cds_deposit.ProviderName := 'dsp_cmd';
      cds_deposit.CommandText := 'select a.fn_deposit_dt, a.fn_deposit_no, a.op_hn, a.ip_an, a.fn_deposit_amt, '+
           //'a.pb_user_create, '+
           '(b.pb_pfx_des||'' ''||b.em_name||'' ''||b.em_sname) as deposit, (case when a.sts=''RECEPT'' then ''รับ'' else ''คืน'' end) as sts '+
           'from fnt_detail_deposit a '+
           'left join scm_user_detail c on(c.pb_user=a.pb_user_create and c.pb_cmp_cd='''+user.pb_cmp_cd+''') '+
           'left join emm_employee b on(b.em_cd=c.em_cd and b.em_cmp_cd=c.pb_cmp_cd) '+
           'where a.fn_deposit_no='+qtdstr(s, ' and a.op_hn=')+
           QtdStr(string(Deposit.General.HN), ' and c.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, 'and a.ip_an=')+
           QtdStr(string(Deposit.General.AN), ' order by a.fn_deposit_dt asc');
      //cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);
      cds_deposit.Open;
      cds_deposit.Last;
      
      if ShowModal=mrok then
      begin
        Result := true;
      end;
    finally
      for i:=0 to DepositFrm.ComponentCount-1 do
      begin
        if DepositFrm.Components[i] is TClientDataSet then
        begin
          TClientDataSet(DepositFrm.Components[i]).RemoteServer := nil;
        end;
      end;
      DepositFrm.Free;
    end;
end;

procedure TDepositFrm.ce_depositKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //NextKeyEnter(handle, key, shift);
  case key of
    VK_RETURN: at_save.Execute;
  end;
end;

procedure TDepositFrm.at_insertExecute(Sender: TObject);
begin
  ce_deposit.Enabled := true;
  cds_deposit.Insert;
  ce_deposit.SetFocus;
  at_insert.Enabled := false;
  at_save.Enabled := true;
end;

procedure TDepositFrm.at_saveExecute(Sender: TObject);
var
  //DT: TDateTime;
  v: Double;
begin
  if TryStrToFloat(ce_deposit.Text, v) then
    if v=0 then
    begin
      MessageDlg('เงินฝากเป็น 0 ไม่ได้', mtWarning, [mbOK], 0);
      exit;
    end;

  if MessageDlg('คุณต้องการจะเพิ่มเงินฝากจำนวน '+FormatFloat('#,##0.00', StrToFloat(ce_deposit.Text))+' หรือไม่?', mtWarning, [mbYes,mbNo], 0)=mrNo then
    exit;

  //DT := GetDateTimeFromServer(TSocketConnection(deposit.MICS.RemoteServer));

  cds_insert.CommandText :=
             'insert into fnt_detail_deposit(fn_deposit_dt, fn_deposit_no, op_hn, fn_deposit_amt, '+
             'pb_user_create, pb_cmp_cd, ip_an, sts) values (current timestamp, '+
             QtdStr(l_fn_deposit_no.Caption)+QtdStr(string(Deposit.General.HN))+QtdStr(StrToInt(ce_deposit.Text))+
             QtdStr(user.pb_user_cd)+QtdStr(User.pb_cmp_cd)+QtdStr(Deposit.General.AN, ', ''RECEPT'')');
  cds_insert.Execute;

  //cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);
  cds_deposit.Close;
  cds_deposit.Open;
  cds_deposit.Last;
  at_insert.Enabled := true;
  at_save.Enabled := false;
  ce_deposit.Enabled := false;
  b_add.SetFocus;
end;

procedure TDepositFrm.at_exitExecute(Sender: TObject);
begin
  close;
end;

procedure TDepositFrm.b_printClick(Sender: TObject);
begin
  //

end;

procedure TDepositFrm.at_printExecute(Sender: TObject);
//begin
//  ppLabel3.Caption := l_op_hn.Caption;//cds_print.FieldByName('fn_deposit_amt');
//  ppLabel11.Caption := l_fn_deposit_no.Caption;
//  ppLabel2.Caption := l_ptname.Caption;
//  ppLabel17.Caption := l_ip_an.Caption;
//
//  if cds_deposit.FieldByName('sts').AsString='รับ' then
//  begin
//    ppLabel4.Caption := 'รับเงินฝาก';
//    ppLabel15.Caption := 'ผู้รับเงินฝาก';
//    ppLabel5.Caption := 'ผู้ฝากเงิน';
//    ppLabel7.Caption := FormatCurr('#,##0.00', cds_deposit.FieldByName('fn_deposit_amt').AsFloat);
//  end
//  else
//  begin
//    ppLabel7.Caption := FormatCurr('#,##0.00', -cds_deposit.FieldByName('fn_deposit_amt').AsFloat);
//    ppLabel4.Caption := 'คืนเงินฝาก';
//    ppLabel15.Caption := 'ผู้คืนเงินฝาก';
//    ppLabel5.Caption := 'ผู้รับเงิน';
//  end;
//
//  ppReport1.Print;
////
//end;
var
  MISC: TMISC;
  PRT: TPRT;
  CommandTextA, CommandTextB: string;
begin
  try
    if cds_deposit.FieldByName('sts').AsString='รับ' then
    begin
      if cb_select.Checked then
        CommandTextA := BathStrThai(cds_deposit.FieldByName('fn_deposit_amt').AsFloat)
      else
        CommandTextA := BathStrEng(cds_deposit.FieldByName('fn_deposit_amt').AsFloat);

      CommandTextA := 'select a.*, '''+CommandTextA+''' as SUM_DEPOSIT_AMT from v_visit_deposit_h a where a.ip_an='+
        QtdStr(Deposit.General.AN, ' and a.ip_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');

      CommandTextB := 'select * from v_detail_deposit where date(fn_deposit_dt)=date('
        +QtdBDMY_SQL(cds_deposit.FieldByName('fn_deposit_dt').AsDateTime, ') and time(fn_deposit_dt)=time(')
        +QtdBDMY_SQL(cds_deposit.FieldByName('fn_deposit_dt').AsDateTime, ') and ip_an=')
        //+QtdBDMY_SQL(cds_deposit.FieldByName('fn_deposit_dt').AsDateTime, ' and ip_an=')+
        +QtdStr(Deposit.General.AN, ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');

      if FileExists(path+F_REPORT_PATH+'fin_deposit.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'fin_deposit.rtm');
        PRT.PRT := PChar('FIN01_PRT');
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_deposit.rtm ไม่เจอ', mtError, [mbOK], 0);
        //exit;
      end;
//      ppLabel4.Caption := 'รับเงินฝาก/Deposit';
//      ppLabel15.Caption := 'ผู้รับเงินฝาก/Deposit takers';
//      ppLabel5.Caption := 'ผู้ฝากเงิน/Depositor';
//      ppLabel7.Caption := FormatCurr('#,##0.00', cds_deposit.FieldByName('fn_deposit_amt').AsFloat);

    end
    else
    begin
//      ppLabel7.Caption := FormatCurr('#,##0.00', -cds_deposit.FieldByName('fn_deposit_amt').AsFloat);
//      ppLabel4.Caption := 'คืนเงินฝาก/Night Deposit';
//      ppLabel15.Caption := 'ผู้คืนเงินฝาก/The night deposit';
//      ppLabel5.Caption := 'ผู้รับเงิน/Depositor';
      if cb_select.Checked then
        CommandTextA := BathStrThai(-cds_deposit.FieldByName('fn_deposit_amt').AsFloat)
      else
        CommandTextA := BathStrEng(-cds_deposit.FieldByName('fn_deposit_amt').AsFloat);

      CommandTextA := 'select a.*, '''+CommandTextA+''' as SUM_DEPOSIT_AMT  from v_visit_deposit_h a where a.ip_an='+
        QtdStr(Deposit.General.AN, ' and a.ip_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');

      CommandTextB := 'select * from v_detail_deposit where date(fn_deposit_dt)=date('
        +QtdBDMY_SQL(cds_deposit.FieldByName('fn_deposit_dt').AsDateTime, ') and time(fn_deposit_dt)=time(')
        +QtdBDMY_SQL(cds_deposit.FieldByName('fn_deposit_dt').AsDateTime, ') and ip_an=')
        //+QtdBDMY_SQL(cds_deposit.FieldByName('fn_deposit_dt').AsDateTime, ' and ip_an=')+
        +QtdStr(Deposit.General.AN, ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');

      if FileExists(path+F_REPORT_PATH+'fin_deposit_wd.rtm') then
      begin
        PRT.AFile := PChar(path+F_REPORT_PATH+'fin_deposit_wd.rtm');
        PRT.PRT := PChar('FIN01_PRT');
      end
      else
      begin
        MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_deposit_wd.rtm ไม่เจอ', mtError, [mbOK], 0);
        //exit;
      end;
    end;
    //CommandTextA := BathStrThai(cds_deposit.FieldByName('fn_deposit_amt').AsFloat);

//  try
//    cds_update.Data := cds_update.DataRequest(CommandTextA);
//    if cb_select.Checked then
//      CommandTextA := BathStrThai(cds_update.FieldByName('SUM_DEPOSIT_AMT').AsFloat)
//    else
//      CommandTextA := BathStrEng(cds_update.FieldByName('SUM_DEPOSIT_AMT').AsFloat);
//    cds_update.Close;
//    {CommandTextA := 'select a.FN_DOC_NO, a.OP_HN, c.op_hn_local, a.FN_DOC_DATE, a.pb_cmp_cd, '+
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
//    }
//
//    CommandTextA := 'select a.*, '''+CommandTextA+''' as SUM_AMT_STR  from v_lending_products a where a.FN_DOC_NO='+
//      QtdStr(cds_head.FieldByName('fn_doc_no').AsString, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ');
//
//    CommandTextB := 'select a.idx_id, a.PH_DRUG, b.PH_TRADNAME, a.FN_DEPOSIT_AMT '+
//                    'from FNT_DEPOSIT_D a '+
//                    'left join phm_drug b on(b.PH_DRUG_CD=a.PH_DRUG) '+
//                    'where a.FN_DOC_NO='+QtdStr(cds_head.FieldByName('fn_doc_no').AsString, ' and a.pb_cmp_cd=')+
//                    QtdStr(user.pb_cmp_cd, ' order by a.PH_DRUG');

//    if FileExists(path+F_REPORT_PATH+'fin_deposit.rtm') then
//    begin
//      PRT.AFile := PChar(path+F_REPORT_PATH+'fin_deposit.rtm');
//      PRT.PRT := PChar('FIN01_PRT');
//    end
//    else
//    begin
//      MessageDlg('หา Report '+path+F_REPORT_PATH+'fin_deposit.rtm ไม่เจอ', mtError, [mbOK], 0);
//      //exit;
//    end;
    MISC.RemoteServer := dm_master.socket_conn;
    PRT.command_str1 := PCHAR(CommandTextA);
    PRT.command_str2 := Pchar(CommandTextB);
    PRT.caption := PRT.AFile;
    if cb_select.Checked then
      PRT.DeviceType := PChar('Screen')
    else
      PRT.DeviceType := PChar('Printer');
    dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
  finally

  end;
end;

procedure TDepositFrm.at_moneyExecute(Sender: TObject);
var
  S: string;
  pay: Double;
begin
  //
  try
    cds_chk.close;
    S := 'select sum(fn_deposit_amt) as fn_pay_amt from fnt_pay_deposit where pb_cmp_cd='''+user.pb_cmp_cd+''' and FN_DEPOSIT_NO='''+l_fn_deposit_no.Caption+''' and (FN_DEPOSIT_STS='''' or FN_DEPOSIT_STS is null) ';
    cds_chk.CommandText := s;
    cds_chk.Open;

    
    pay := cds_chk.FieldByName('fn_pay_amt').AsFloat;
    cds_chk.Close;
    S := 'select sum(fn_deposit_amt) as FN_DEPOSIT_AMT from FNT_DETAIL_DEPOSIT where pb_cmp_cd='''+user.pb_cmp_cd+''' and FN_DEPOSIT_NO='''+l_fn_deposit_no.Caption+''' and (FN_DEPSIT_STS='''' or FN_DEPSIT_STS is null) ';
    cds_chk.CommandText := S;
    cds_chk.Open;
    
    frmReturnDeposit := TfrmReturnDeposit.Create(self);
    frmReturnDeposit.Label3.Caption := FormatCurr('#,##0.00', cds_chk.FieldByName('FN_DEPOSIT_AMT').AsFloat-pay);
    frmReturnDeposit.Fpay := cds_chk.FieldByName('FN_DEPOSIT_AMT').AsFloat-pay;
    cds_chk.Close;
    if frmReturnDeposit.ShowModal=mrOK then
    begin
      cds_insert.CommandText :=
             'insert into fnt_detail_deposit(fn_deposit_dt, fn_deposit_no, op_hn, fn_deposit_amt, '+
             'pb_user_create, pb_cmp_cd, ip_an, sts) values (current timestamp, '+
             QtdStr(l_fn_deposit_no.Caption)+QtdStr(string(Deposit.General.HN))+QtdStr(-frmReturnDeposit.ce_return.Value)+
             QtdStr(user.pb_user_cd)+QtdStr(User.pb_cmp_cd)+QtdStr(Deposit.General.AN, ', ''RETURN'')');
      cds_insert.Execute;

      //cds_deposit.Data := cds_deposit.DataRequest(cds_deposit.CommandText);
      cds_deposit.Close;
      cds_deposit.Open;
      cds_deposit.Last;
      at_insert.Enabled := true;
      at_save.Enabled := false;
      ce_deposit.Enabled := false;
      b_add.SetFocus;
    end;
  finally
    frmReturnDeposit.free;
  end;
end;

end.
