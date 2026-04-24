unit ExtraUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxContainer, cxEdit, cxTextEdit, cxPC, cxControls, StdCtrls,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, CommonKHS, Commondll,
  Buttons, cxMaskEdit, cxButtonEdit, HisComboBox, cxCurrencyEdit, Menus,
  cxLookAndFeelPainters, cxButtons, cxDropDownEdit, cxCalendar, ActnList,
  dxmdaset, DBClient, cxLookAndFeels, cxDBLookupComboBox, MConnect, SConnect,
  siComp, dmPrintUnit, cxCheckBox, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  cxNavigator;

type
  TfrmExtra = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    e_name: TcxTextEdit;
    Label1: TLabel;
    cxPageControl3: TcxPageControl;
    cxTabSheet3: TcxTabSheet;
    Label3: TLabel;
    Label4: TLabel;
    e_fn_des: TcxTextEdit;
    e_fn_cd: THisButtonEdit;
    Label5: TLabel;
    ce_amt: TcxCurrencyEdit;
    b_add: TcxButton;
    b_save: TcxButton;
    b_cancel: TcxButton;
    b_clear: TcxButton;
    cxPageControl4: TcxPageControl;
    cxTabSheet4: TcxTabSheet;
    b_close: TcxButton;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    al_main: TActionList;
    at_add: TAction;
    at_save: TAction;
    at_cancel: TAction;
    at_clear: TAction;
    at_doc: TAction;
    at_close: TAction;
    md_list: TdxMemData;
    md_listmd_date: TDateTimeField;
    md_listfn_cd: TStringField;
    md_listfn_des: TStringField;
    md_listmd_amt: TFloatField;
    ds_list: TDataSource;
    cds_fn_code: TClientDataSet;
    ds_fn_code: TDataSource;
    b_print: TcxButton;
    at_add1: TAction;
    cds_update: TClientDataSet;
    at_print: TAction;
    cds_genno: TClientDataSet;
    e_hn: TcxTextEdit;
    Label7: TLabel;
    cxButton1: TcxButton;
    at_search_op_hn: TAction;
    cds_search: TClientDataSet;
    ds_search: TDataSource;
    at_saveall: TAction;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    at_addall: TAction;
    siLang1: TsiLang;
    cb_preview: TcxCheckBox;
    cb_thai_eng: TcxCheckBox;
    ce_dis_amt: TcxCurrencyEdit;
    Label6: TLabel;
    md_listad_dis_amt: TFloatField;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    at_doc_cancel: TAction;
    b_doc: TcxButton;
    at_document: TAction;
    cb_vat: TcxComboBox;
    Label2: TLabel;
    ce_total: TcxCurrencyEdit;
    Label8: TLabel;
    ce_include_vat: TcxCurrencyEdit;
    ce_total_net: TcxCurrencyEdit;
    Label9: TLabel;
    cds_sum: TClientDataSet;
    e_discount_type: TcxComboBox;
    cbCheck: TcxCheckBox;
    procedure at_addExecute(Sender: TObject);
    procedure ce_amtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure at_saveExecute(Sender: TObject);
    procedure at_cancelExecute(Sender: TObject);
    procedure at_clearExecute(Sender: TObject);
    procedure de_dateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure at_add1Execute(Sender: TObject);
    procedure at_printExecute(Sender: TObject);
    procedure b_closeClick(Sender: TObject);
    procedure at_search_op_hnExecute(Sender: TObject);
    procedure at_saveallExecute(Sender: TObject);
    procedure at_addallExecute(Sender: TObject);
    procedure at_docExecute(Sender: TObject);
    procedure at_documentExecute(Sender: TObject);
    procedure md_listAfterPost(DataSet: TDataSet);
    procedure cb_vatPropertiesChange(Sender: TObject);
    procedure ce_dis_amtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    HN, EXTRA: string;
    procedure CheckData;
  end;
              
var
  frmExtra: TfrmExtra;

procedure HISExtraExec;

implementation

uses dmMasterUnit, MainUnit, SearchHNExtraUnit, DocumentFNEXTRAUnit;

{$R *.dfm}

procedure HISExtraExec;
begin
  frmExtra := TfrmExtra.Create(Application);
  with frmExtra do
  begin
    try
      md_list.Open;
      {if XExtra.MICS.LangDispatcher<>nil then
      begin
        siLang1.ActiveLanguage := XExtra.MICS.LangDispatcher.ActiveLanguage;
      end;}
      //cds_fn_code.CloneCursor(, true);
      {cds_update.RemoteServer := XExtra.MICS.RemoteServer;
      cds_update.ProviderName := 'dsp_cmd';
      cds_genno.RemoteServer := XExtra.MICS.RemoteServer;
      cds_genno.ProviderName := 'dsp_genno';
      cds_search.RemoteServer := XExtra.MICS.RemoteServer;
      cds_search.ProviderName := 'dsp_cmd';}
      ShowModal;
    finally
      md_list.close;
      Free;
      //dm_prinserver.Free;
    end;
  end;  

end;

procedure TfrmExtra.at_addExecute(Sender: TObject);
begin
  e_fn_cd.Enabled := true;
  ce_amt.Enabled := true;
  at_add.Enabled := false;
  at_save.Enabled := true;
  at_cancel.Enabled := true;
  ce_dis_amt.Enabled := true;
  e_discount_type.Enabled := true;
  e_fn_cd.SetFocus;
  md_list.Append;
end;

procedure TfrmExtra.ce_amtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ssCtrl in Shift  then
    case Key of
      VK_RETURN : begin    
                    at_save.Execute;
                  end;
    end;
  NextKeyEnter(handle, key, shift);  
end;

procedure TfrmExtra.at_saveExecute(Sender: TObject);
begin
  if trim(e_fn_cd.Text)='' then
  begin
    MessageDlg('ต้องกำหนดรายการก่อน', mtError, [mbOK], 0);
    e_fn_cd.SetFocus;
    Exit;
  end;

  if trim(ce_amt.Text)='' then
  begin
    MessageDlg('ต้องกำหนดจำนวนเงินก่อน', mtError, [mbOK], 0);
    ce_amt.SetFocus;
    Exit;
  end;

  md_listmd_date.AsDateTime := now;
  md_listfn_cd.AsString := e_fn_cd.Text;
  md_listfn_des.AsString := e_fn_cd.Text;
  if e_discount_type.ItemIndex=0 then
  begin
    md_listmd_amt.AsFloat := ce_amt.Value-(ce_amt.Value*ce_dis_amt.Value/100);
    md_listad_dis_amt.AsFloat := ce_amt.Value- md_listmd_amt.AsFloat;
  end
  else
  begin
    md_listmd_amt.AsFloat := ce_amt.Value-ce_dis_amt.Value;
    md_listad_dis_amt.AsFloat := ce_dis_amt.Value;
  end;

  e_fn_cd.Text := '';
  e_fn_des.Text := '';
  ce_amt.Text := '0.00';
  ce_dis_amt.Text := '0.00';
  e_fn_cd.Enabled := false;
  ce_amt.Enabled := false;
  at_save.Enabled := false;
  at_cancel.Enabled := false;
  ce_dis_amt.Enabled := false;
  at_add.Enabled := true;
  e_discount_type.Enabled := false;
  b_add.SetFocus;
  md_list.Post;
end;

procedure TfrmExtra.at_cancelExecute(Sender: TObject);
begin
  at_save.Enabled := false;
  at_cancel.Enabled := false;
  at_add.Enabled := true;
  e_fn_cd.Text := '';
  e_fn_des.Text := '';
  ce_amt.Value := 0;
  md_list.Cancel;
end;

procedure TfrmExtra.at_clearExecute(Sender: TObject);
begin
  e_fn_cd.Text := '';
  e_fn_des.Text := '';
  ce_amt.Value := 0;
end;

procedure TfrmExtra.de_dateKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case key of
    VK_RETURN: begin
                 at_add.Execute;
               end;
  end;
end;

procedure TfrmExtra.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TfrmExtra.at_add1Execute(Sender: TObject);
begin
  e_name.Text := '';
  //e_sname.Text := '';
  e_fn_cd.Text := '';
  e_fn_des.Text := '';
  ce_amt.Value := 0;
  md_list.Close;
  md_list.Open;
  e_name.SetFocus;
end;

procedure TfrmExtra.CheckData;
begin

end;

procedure TfrmExtra.at_printExecute(Sender: TObject);
var
  HN, EXTRA: string;
  DT: TDatetime;
  P: TBookmark;
begin
  if (Trim(e_name.Text)='') then
     //(Trim(e_sname.Text)='') then
  begin
    exit;
  end;

  if md_list.IsEmpty then
  begin
    exit;
  end;

  //DT := GetDateTimeFromServer(TSocketConnection(cds_genno.RemoteServer));
  DT := dm_master.GetDateTime;
  HN := Generate(cds_genno, 'GLOBAL;HN_EXTRA', 6);
  cds_update.CommandText := 'insert into fnm_extra(pb_cmp_cd, op_hn, op_name, op_sname, '+
                            'op_date, pb_user_create, pb_user_last, pb_user_now)values('+
                            //QtdStr(user.pb_cmp)+QtdStr(HN)+QtdStr(e_name.Text)+QtdStr(e_sname.Text)+QtdBDMY_WO_TIME(DT)+
                            QtdStr(user.pb_cmp_cd)+QtdStr(HN)+QtdStr(e_name.Text)+QtdStr('')+QtdBDMY_WO_TIME(DT)+
                            QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
  cds_update.Execute;

  EXTRA := Generate(cds_genno, user.pb_cmp_cd+';FN_EXTRA', 6);
  cds_update.CommandText := 'insert into fnt_recept_head(pb_cmp_cd, FN_DOC_DATE, '+
                            'FN_DOC_NO, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, '+
                            'OP_ASGN_DATE, OP_ASGN_NO, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
                            QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DT)+QtdStr(EXTRA)+'''004'', '+QtdStr(HN)+
                            QtdBDMY_WO_TIME(DT)+'1, '+QtdBDMY_WO_TIME(DT)+'1, '+QtdStr(user.pb_user_cd)+
                            QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
  cds_update.Execute;
  md_list.DisableControls;
  try
    P := md_list.GetBookmark;
    md_list.First;
    while not md_list.Eof do
    begin
      cds_update.CommandText := 'insert into fnt_recept_detail(pb_cmp_cd, FN_DOC_DATE, '+
                                'FN_DOC_NO, FN_DOC_TYPE, '+
                                'FN_CD, FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
                                'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
                                QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DT)+
                                QtdStr(EXTRA)+'''004'', '+
                                QtdStr(md_listfn_cd.AsString)+QtdStr(md_listmd_amt.AsFloat)+'0, 0, '+
                                QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
      cds_update.Execute;
      md_list.Next;
    end;
  finally
    md_list.GotoBookmark(P);
    md_list.EnableControls;
  end;
end;

procedure TfrmExtra.b_closeClick(Sender: TObject);
begin
  close;
end;

procedure TfrmExtra.at_search_op_hnExecute(Sender: TObject);
begin
  frmSearchHNExtra := TfrmSearchHNExtra.Create(self);
  try
    if frmSearchHNExtra.ShowModal=id_ok then
    begin
      e_hn.Text := cds_search.FieldByName('op_hn').AsString;
      e_name.Text := cds_search.FieldByName('op_name').AsString;
      //e_ar.Text := cds_search.FieldByName('ar_des').AsString;
      //e_sname.Text := cds_search.FieldByName('op_sname').AsString;
    end;
  finally
    frmSearchHNExtra.Free;
  end;
end;

procedure TfrmExtra.at_saveallExecute(Sender: TObject);
var
  DT: TDatetime;
  P: TBookmark;
  V: OleVariant;
  S: string;
  xpb_cmp_cd: string;
begin
  if md_list.IsEmpty then
  begin
    exit;
  end;

  if (Trim(e_name.Text)='') then
     //(Trim(e_sname.Text)='') then
  begin
    exit;
  end;

  DT := dm_master.GetDateTime;
  if trim(e_hn.Text)<>'' then
  begin
    HN := e_hn.Text;
  end
  else
  begin
    if user.pb_cmp_cd='1' then
      xpb_cmp_cd := 'GLOBAL'
    else
      xpb_cmp_cd := user.pb_cmp_cd;
    V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', xpb_cmp_cd, 'HN_EXTRA', 'YYYYNNNNNN']));
    HN := Trim(VarToStr(V[0]));
    cds_update.CommandText := 'insert into fnm_extra(pb_cmp_cd, op_hn, op_name, op_sname, '+
                            'op_date, pb_user_create, pb_user_last, pb_user_now)values('+
                            QtdStr(user.pb_cmp_cd)+QtdStr(HN)+QtdStr(e_name.Text)+QtdStr('')+QtdBDMY_WO_TIME(DT)+
                            //QtdStr(user.pb_cmp_cd)+QtdStr(HN)+QtdStr(e_name.Text)+QtdStr('')+' current timestamp,'+
                            QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
    cds_update.Execute
  end;  

  if (Trim(e_name.Text)='') then
     //(Trim(e_sname.Text)='') then
  begin
    exit;
  end;

  {if md_list.IsEmpty then
  begin
    exit;
  end;
  }
  //DT := dm_master.GetDateTime;
  //HN := Generate(cds_genno, 'GLOBAL;HN_EXTRA', 6);
  {cds_update.CommandText := 'insert into fnm_extra(pb_cmp_cd, op_hn, op_name, op_sname, '+
                            'op_date, pb_user_create, pb_user_last, pb_user_now)values('+
                            QtdStr(user.pb_cmp_cd)+QtdStr(HN)+QtdStr(e_name.Text)+QtdStr('')+QtdBDMY_WO_TIME(DT)+
                            //QtdStr(user.pb_cmp_cd)+QtdStr(HN)+QtdStr(e_name.Text)+QtdStr('')+' current timestamp,'+
                            QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
  cds_update.Execute;}

  //EXTRA := Generate(cds_genno, user.pb_cmp_cd+';FN_EXTRA', 6);
  case cb_vat.ItemIndex of
    0: S := 'N';
    1: S := 'I';
    2: S := 'E';
  end;
  
  V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, 'FN_EXTRA', 'YYYYNNNNNN']));
  EXTRA := Trim(VarToStr(V[0]));
  cds_update.CommandText := 'insert into fnt_recept_head(pb_cmp_cd, FN_DOC_DATE, '+
                            'FN_DOC_NO, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, '+
                            'OP_ASGN_DATE, OP_ASGN_NO, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, FN_VAT, FN_VAT_EXTENT)values('+
                            QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DT)+QtdStr(EXTRA)+'''004'', '+QtdStr(HN)+
                            QtdBDMY_WO_TIME(DT)+'1, '+QtdBDMY_WO_TIME(DT)+'1, '+QtdStr(user.pb_user_cd)+
                            //QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DT)+QtdStr(EXTRA)+'''004'', '+QtdStr(HN)+
                            //' current timestamp, 1, '+' current timestamp, 1, '+QtdStr(user.pb_user_cd)+
                            QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+DQtdStr(INCLUDE_VAT)+QtdStr(S , ')');
  cds_update.Execute;
  md_list.DisableControls;
  try
    P := md_list.GetBookmark;
    md_list.First;
    while not md_list.Eof do
    begin
      cds_update.CommandText := 'insert into fnt_recept_detail(pb_cmp_cd, FN_DOC_DATE, '+
                                'FN_DOC_NO, FN_DOC_TYPE, '+
                                'FN_CD, FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, '+
                                'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
                                QtdStr(user.pb_cmp_cd)+QtdBDMY_WO_TIME(DT)+
                                QtdStr(EXTRA)+'''004'', '+
                                QtdStr(md_listfn_cd.AsString)+QtdStr(md_listmd_amt.AsFloat)+
                                QtdStr(md_listad_dis_amt.AsFloat)+' 0, '+
                                QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd)+QtdStr(user.pb_user_cd, ')');
      cds_update.Execute;
      md_list.Next;
    end;
  finally
    e_hn.Text := HN;
    at_saveall.Enabled :=  false;
    at_doc.Enabled :=  true;
    //b_doc_cancel.Enabled := true;
    md_list.GotoBookmark(P);
    md_list.EnableControls;
    cb_vat.Enabled := false;
  end;
end;

procedure TfrmExtra.at_addallExecute(Sender: TObject);
begin
  e_name.Text := '';
  e_hn.Text := '';
  //e_sname.Text := '';
  e_fn_cd.Text := '';
  e_fn_des.Text := '';
  ce_amt.Text := '0.00';
  ce_dis_amt.Text := '0.00';
  //ce_amt.Value := 0;
  at_search_op_hn.Enabled := true;
  at_doc.Enabled := false;
  at_saveall.Enabled := true;
  //b_doc_cancel.Enabled := false;
  md_list.Close;
  md_list.Open;
  cb_vat.Enabled := true;
end;

{procedure TfrmExtra.at_docExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  S: string;
  A: Double;
begin
  A := 0;
  //B := 0;
  md_list.First;
  while not md_list.Eof do
  begin
   A := A+(md_list.FieldByName('md_amt').AsFloat);
   //B := B+md_list.FieldByName('ad_dis_amt').AsFloat;
   md_list.next;
  end;

  if cb_thai_eng.Checked then
  begin
    S := ' "select a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
  //'k.fn_pay_des,
    's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+BathStrThai(A)+''' as BathDes, '''+user.pb_user_des+''' as user_name, fn_vat, fn_vat_extent '+
    'from fnt_recept_head a '+
    'left join fnm_extra b on(b.op_hn=a.op_hn) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    //'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+EXTRA+''' and fn_doc_type=''004'' order by a.fn_doc_no "';
    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt '+
         'from fnt_recept_detail a '+
         'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
  end
  else
  begin
    S := ' "select a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
    //'k.fn_pay_des,
    's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+BathStrEng(A)+''' as BathDes, '''+user.pb_user_des+''' as user_name, fn_vat, fn_vat_extent '+
    'from fnt_recept_head a '+
    'left join fnm_extra b on(b.op_hn=a.op_hn) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    //'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+EXTRA+''' and fn_doc_type=''004'' order by a.fn_doc_no "';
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
end;}

procedure TfrmExtra.at_docExecute(Sender: TObject);
var
  MISC: TMISC;
  PRT: TPRT;
  S: string;
  A: Double;
  B: TBookmark;
  SS, SS_VAT: string;
begin
  A := 0;
  //B := 0;
  ss := 'select sum(a.fn_paid_amt) as fn_paid_amt, '+
        'sum(case when b.fn_vat_extent=''N'' then a.fn_paid_amt when b.fn_vat_extent=''I'' then a.fn_paid_amt '+
        'when b.fn_vat_extent=''E'' then (a.fn_paid_amt+(a.fn_paid_amt*b.fn_vat/100)) end) as fn_paid_vat_amt '+
        'from fnt_recept_detail a left join fnt_recept_head b on(b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type and b.pb_cmp_cd=a.pb_cmp_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.fn_doc_no='''+EXTRA+''' and a.fn_doc_type=''004'' ';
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
    S := ' "select a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+

    's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+SS_VAT+''' as BathDes, '''+user.pb_user_des+''' as user_name, fn_vat, fn_vat_extent '+
    'from fnt_recept_head a '+
    'left join fnm_extra b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+

    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+EXTRA+''' and fn_doc_type=''004'' order by a.fn_doc_no "';
    S := S+';"select a.fn_doc_no, b.fn_cd_des, b.fn_desthi as fn_desthi, (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt, a.fn_disc_amt, a.fn_paid_amt as fn_total '+
         'from fnt_recept_detail a '+
         'left join fnm_code b on (b.fn_cd=a.fn_cd) '+
         'where a.pb_cmp_cd=:pb_cmp_cd and a.fn_doc_no=:fn_doc_no and a.fn_doc_type=:fn_doc_type "';
  end
  else
  begin
    S := ' "select a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, (b.op_name||'' ''||b.op_sname) as pt_name, a.fn_doc_date, a.pb_now, '+
    //'k.fn_pay_des,
    's.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr, '''+SS_VAT+''' as BathDes, '''+user.pb_user_des+''' as user_name, fn_vat, fn_vat_extent '+
    'from fnt_recept_head a '+
    'left join fnm_extra b on(b.op_hn=a.op_hn and b.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.pb_user_now) '+
    'left join pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd) '+
    //'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and fn_doc_no='''+EXTRA+''' and fn_doc_type=''004'' order by a.fn_doc_no "';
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
  if cbCheck.Checked then
  begin
    PRT.AFile := PCHAR(path+F_REPORT_PATH+'FINEXTRA1.rtm');
    PRT.caption := PCHAR(path+F_REPORT_PATH+'FINEXTRA1.rtm');
  end
  else
  begin
    PRT.AFile := PCHAR(path+F_REPORT_PATH+'FINEXTRA.rtm');
    PRT.caption := PCHAR(path+F_REPORT_PATH+'FINEXTRA.rtm');
  end;
  PRT.PRT := PCHAR('FIN01_PRT');
  if cb_preview.Checked then
    PRT.DeviceType := PCHAR('Screen')
  else
    PRT.DeviceType := PCHAR('Printer');
  dm_prinserver.NestPrintServer(MISC, PRT, true, MainFrm.bb_option.Down);
end;

procedure TfrmExtra.at_documentExecute(Sender: TObject);
begin
  //
  if e_hn.Text='' then
  begin
    MessageDlg('ต้องเลือก HN ก่อน', mtWarning, [mbOK], 0);
    exit;
  end;
  ADocumentFNEXTRAExec(e_hn.Text, e_name.Text);
end;

procedure TfrmExtra.md_listAfterPost(DataSet: TDataSet);
var
  v: Double;
  b: TBookmark;
begin
  b := DataSet.GetBookmark;
  DataSet.First;
  V := 0;
  while not DataSet.Eof do
  begin
    v := DataSet.FieldByName('md_amt').AsFloat-DataSet.FieldByName('ad_dis_amt').AsFloat+v;
    DataSet.Next;
  end;
  case cb_vat.ItemIndex of
    0: begin
         ce_total.Value := v;
         //v := (v*(100+INCLUDE_VAT))/100;
         ce_include_vat.Value := 0.00;
         ce_total_net.Value := v;
       end;
    1: begin
         ce_total.Value := (v*100)/(100+INCLUDE_VAT);
         ce_include_vat.Value := v;
         ce_total_net.Value := v;
       end;
    2: begin
         ce_total.Value := v;
         ce_include_vat.Value := (v*INCLUDE_VAT)/100;
         ce_total_net.Value :=  (v*(100+INCLUDE_VAT))/100;
       end;   

  end;

end;

procedure TfrmExtra.cb_vatPropertiesChange(Sender: TObject);
begin
  md_listAfterPost(md_list);
end;

procedure TfrmExtra.ce_dis_amtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssCtrl in Shift) then
    if not (ssAlt in Shift) then
      if not (ssShift	in Shift) then
        case Key of
          VK_RETURN : begin
                        at_save.Execute;
                      end;
        end;

  if ssCtrl in Shift then
    if ssAlt in Shift then
    begin
      if LowerCase(Char(key))='p' then
      begin
        e_discount_type.ItemIndex := 0;
      end;
      if LowerCase(Char(key))='b' then
      begin
        e_discount_type.ItemIndex := 1;
      end;
      exit;
    end;
  //NextKeyEnter(handle, key, shift);  
end;

end.
