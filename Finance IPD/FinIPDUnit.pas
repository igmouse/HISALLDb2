unit FinIPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxLookAndFeelPainters, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, StdCtrls,
  ExtCtrls, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxButtonEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxButtons,
  cxContainer, cxTextEdit, ActnList, ImgList, CommonKHS, DBClient,
  cxCheckBox, SConnect, MConnect, Menus, Grids, DBGrids, cxCurrencyEdit,
  cxSplitter, cxPC, cxSpinEdit, cxGridBandedTableView,
  cxGridDBBandedTableView, cxGroupBox, cxRadioGroup, siComp,
  commondllclient, commondll, ppBands, ppModule, {raCodMod,} ppClass,
  ppCtrls, ppReport, ppStrtch, ppSubRpt, ppVar, ppPrnabl, ppCache,
  ppParameter, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppEndUsr,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkSide, dxSkinGlassOceans, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinDarkRoom, dxSkinFoggy,
  dxSkinSeven, dxSkinSharp, cxImage, ImageService, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  ComCtrls, dxCore, cxDateUtils, cxNavigator, ShellAPI, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, IdHTTP, frmReceptDatetimeUnit;

type
  TFinIPDFra = class(TFrame)
    al_main: TActionList;
    at_doctor_fee: TAction;
    at_order_fin: TAction;
    at_total_money: TAction;
    at_doc_essential: TAction;
    at_free: TAction;
    at_change_right: TAction;
    at_part: TAction;
    at_change: TAction;
    at_seetotal: TAction;
    imgl_main: TImageList;
    at_search: TAction;
    at_clear: TAction;
    cds_search: TClientDataSet;
    ds_search: TDataSource;
    cds_update: TClientDataSet;
    cxPageControl1: TcxPageControl;
    p_search: TcxTabSheet;
    Label31: TLabel;
    Label33: TLabel;
    Label32: TLabel;
    Label11: TLabel;
    Label54: TLabel;
    Label9: TLabel;
    e_name: TcxTextEdit;
    e_surname: TcxTextEdit;
    e_old_search: TcxButton;
    b_old_clr: TcxButton;
    e_hn: TcxTextEdit;
    e_local_hn: TcxTextEdit;
    cb_state: TcxComboBox;
    e_hos_cd: TcxTextEdit;
    cxPageControl2: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Panel2: TPanel;
    b_doctor_fee: TcxButton;
    b_order_fin: TcxButton;
    b_doc_essential: TcxButton;
    b_change_right: TcxButton;
    g_main: TcxGrid;
    g_mainDBTableView1: TcxGridDBTableView;
    tv_no: TcxGridDBColumn;
    tv_op_hn: TcxGridDBColumn;
    tv_op_hn_local: TcxGridDBColumn;
    tv_ptname: TcxGridDBColumn;
    tv_fn_pay_des: TcxGridDBColumn;
    tv_dr_name: TcxGridDBColumn;
    p_sts: TPanel;
    PharShape: TShape;
    Label4: TLabel;
    Label5: TLabel;
    LabShape: TShape;
    Label6: TLabel;
    XrayShape: TShape;
    Label7: TLabel;
    DfShape: TShape;
    AdmitShape: TShape;
    Label8: TLabel;
    PhyShape: TShape;
    KnyShape: TShape;
    DenShape: TShape;
    OthrShape: TShape;
    Label10: TLabel;
    Label1: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    cxStyleRepository1: TcxStyleRepository;
    cxred: TcxStyle;
    cxSoftRed: TcxStyle;
    cxCancel: TcxStyle;
    Shape1: TShape;
    Label14: TLabel;
    Shape2: TShape;
    Label15: TLabel;
    Shape3: TShape;
    Label16: TLabel;
    at_document: TAction;
    tv_fn_pay: TcxGridDBColumn;
    tv_fn_paid: TcxGridDBColumn;
    tv_fn_arrear_pay: TcxGridDBColumn;
    cxWhite: TcxStyle;
    cxout: TcxStyle;
    Label17: TLabel;
    e_an: TcxTextEdit;
    tv_op_asgn_no: TcxGridDBColumn;
    tv_op_asgn_date: TcxGridDBColumn;
    tv_op_vt_no: TcxGridDBColumn;
    tv_op_vt_date: TcxGridDBColumn;
    tv_ip_an: TcxGridDBColumn;
    tv_dischage_sts: TcxGridDBColumn;
    Label18: TLabel;
    Shape4: TShape;
    cxblue: TcxStyle;
    b_deposit: TcxButton;
    at_deposit: TAction;
    tv_deposit: TcxGridDBColumn;
    tv_deposit_ban: TcxGridDBColumn;
    tv_deposit_remain: TcxGridDBColumn;
    g_mainLevel2: TcxGridLevel;
    g_mainDBBandedTableView1: TcxGridDBBandedTableView;
    btv_op_hn: TcxGridDBBandedColumn;
    btv_ip_an: TcxGridDBBandedColumn;
    btv_op_hn_local: TcxGridDBBandedColumn;
    btv_ptname: TcxGridDBBandedColumn;
    btv_dr_name: TcxGridDBBandedColumn;
    btv_fn_pay_des: TcxGridDBBandedColumn;
    btv_fn_pay: TcxGridDBBandedColumn;
    btv_fn_paid: TcxGridDBBandedColumn;
    btv_fn_arrear_pay: TcxGridDBBandedColumn;
    btv_deposit: TcxGridDBBandedColumn;
    btv_deposit_ban: TcxGridDBBandedColumn;
    btv_deposit_remain: TcxGridDBBandedColumn;
    btv_dischage_sts: TcxGridDBBandedColumn;
    siLang1: TsiLang;
    Shape5: TShape;
    Label19: TLabel;
    cxStyle1: TcxStyle;
    btv_show_sts: TcxGridDBBandedColumn;
    at_out: TAction;
    g_mainDBBandedTableView1Column1: TcxGridDBBandedColumn;
    g_mainDBBandedTableView1Column2: TcxGridDBBandedColumn;
    cxButton1: TcxButton;
    at_fin_spilt: TAction;
    cds_fnsumkeep: TClientDataSet;
    cds_fnsumkeepip_an: TStringField;
    cds_fnsumkeepop_hn: TStringField;
    cds_fnsumkeepfn_cd: TStringField;
    cds_fnsumkeepfn_desthi: TStringField;
    cds_fnsumkeeptotal_pay: TCurrencyField;
    cds_finkeep: TClientDataSet;
    cds_finkeepfn_cd: TStringField;
    cds_finkeepfn_desthi: TStringField;
    cds_finkeeppb_now: TDateTimeField;
    cds_finkeepfn_amt: TCurrencyField;
    cds_finkeepfn_disc_amt: TCurrencyField;
    cds_finkeepfn_servchr_amt: TCurrencyField;
    cds_finkeeppb_dep_des: TStringField;
    cds_finkeeppb_dep_cd: TStringField;
    cds_finkeepdr_cd: TStringField;
    cds_finkeepdr_des: TStringField;
    cds_finkeepdf_cd: TStringField;
    cds_finkeepdf_des: TStringField;
    cds_finkeepfn_paid: TCurrencyField;
    cds_finkeepip_an: TStringField;
    cds_finkeepop_hn: TStringField;
    cds_paids: TClientDataSet;
    at_extra: TAction;
    at_content: TAction;
    btv_fn_disc_amt: TcxGridDBBandedColumn;
    cds_searchIP_CMP_CD: TStringField;
    cds_searchIP_AN: TStringField;
    cds_searchOP_HN: TStringField;
    cds_searchOP_HN_LOCAL: TStringField;
    cds_searchPTNAME: TStringField;
    cds_searchFN_PAY_CD: TStringField;
    cds_searchSHOW_STS: TStringField;
    cds_searchFN_PAY_DES: TStringField;
    cds_searchFN_PAY: TFloatField;
    cds_searchFN_DISC_AMT: TFloatField;
    cds_searchFN_DEPOSIT_AMT: TFloatField;
    cds_searchIP_DISCHR_STS_CD: TStringField;
    cds_searchDISCHR_STS: TStringField;
    cds_searchDR_NAME: TStringField;
    cds_searchFN_PAID_AMT: TFloatField;
    cds_searchcal_fn_arrear_pay: TFloatField;
    cds_searchcal_fn_deposit_remain: TFloatField;
    cds_searchFN_PAID_DEPOSIT: TFloatField;
    cds_searchOP_NAME: TStringField;
    cds_searchOP_SNAME: TStringField;
    cxClose: TcxStyle;
    b_content: TcxButton;
    cds_finkeepfn_trn_date: TDateField;
    cds_searchOP_VT_NO: TIntegerField;
    cds_searchOP_VT_DATE: TDateField;
    cxButton2: TcxButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    F121: TMenuItem;
    N3: TMenuItem;
    F91: TMenuItem;
    F81: TMenuItem;
    F11: TMenuItem;
    atdocument1: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    F61: TMenuItem;
    at_total: TAction;
    b_message: TcxButton;
    at_message: TAction;
    cds_message: TClientDataSet;
    g_mainDBBandedTableView1Column3: TcxGridDBBandedColumn;
    g_mainDBBandedTableView1Column4: TcxGridDBBandedColumn;
    cds_searchip_adm_to_rm: TStringField;
    cds_searchip_adm_datetime: TStringField;
    b_chage_doc: TcxButton;
    at_change_doc: TAction;
    cds_searchip_att_dr1: TStringField;
    b_closedata: TcxButton;
    at_closedata: TAction;
    g_mainDBBandedTableView1Column5: TcxGridDBBandedColumn;
    cds_searchip_adn_to_ward_des: TStringField;
    cds_searchOP_ASGN_DATE: TDateField;
    cds_searchOP_ASGN_NO: TIntegerField;
    de_dischardate: TcxDateEdit;
    Label2: TLabel;
    cb_check_debug: TcxCheckBox;
    cxButton3: TcxButton;
    at_payout: TAction;
    g_mainDBBandedTableView1Column6: TcxGridDBBandedColumn;
    cds_searchIP_DISCHR_DATE: TStringField;
    b_scaner: TcxButton;
    b_ar: TcxButton;
    cds_temp: TClientDataSet;
    img_hn: TcxImage;
    cxButton4: TcxButton;
    at_content_1: TAction;
    b_finance_account: TcxButton;
    b_sendinvoid: TcxButton;
    IdHTTP1: TIdHTTP;
    b_fntrantime: TcxButton;
    cxButton5: TcxButton;
    b_pay: TcxButton;
    cds_update1: TClientDataSet;
    Button1: TButton;
    procedure at_clearExecute(Sender: TObject);
    procedure e_vt_noPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure at_searchExecute(Sender: TObject);
    procedure cds_searchCalcFields(DataSet: TDataSet);
    procedure cds_searchAfterScroll(DataSet: TDataSet);
    procedure e_start_dateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure at_doctor_feeExecute(Sender: TObject);
    procedure at_order_finExecute(Sender: TObject);
    procedure g_mainDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure at_doc_essentialExecute(Sender: TObject);
    procedure cb_group_drugPropertiesChange(Sender: TObject);
    procedure at_depositExecute(Sender: TObject);
    procedure g_mainDBBandedTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure at_outExecute(Sender: TObject);
    procedure at_fin_spiltExecute(Sender: TObject);
    procedure cds_finkeepCalcFields(DataSet: TDataSet);
    procedure at_extraExecute(Sender: TObject);
    procedure at_contentExecute(Sender: TObject);
    procedure at_totalExecute(Sender: TObject);
    procedure at_messageExecute(Sender: TObject);
    procedure at_change_docExecute(Sender: TObject);
    procedure at_change_rightExecute(Sender: TObject);
    procedure at_closedataExecute(Sender: TObject);
    procedure b_closedataClick(Sender: TObject);
    procedure getConnectStyle1(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure cb_statePropertiesChange(Sender: TObject);
    procedure at_payoutExecute(Sender: TObject);
    procedure b_scanerClick(Sender: TObject);
    procedure b_arClick(Sender: TObject);
    procedure img_hnClick(Sender: TObject);
    procedure at_content_1Execute(Sender: TObject);
    procedure b_finance_accountClick(Sender: TObject);
    procedure b_sendinvoidClick(Sender: TObject);
    procedure b_fntrantimeClick(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure b_payClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    OwnerHandle: THandle;
    procedure CommandExec(socket_conn: TSocketConnection);
    procedure Initialize;
    procedure Finallylize;
    procedure SearchNonDate;
    procedure SearchByDate;
    procedure Search_nocommand;
  end;

//function FinIPDFraRun(self: TComponent; socket_conn: TSocketConnection): TFinIPDFra;

implementation

uses DoctorFeeUnit, IPDKeepFrmUnit, DocumentFNIPDUnit, dmRegUnit,
     dmMasterUnit, FinIPDOrderRigthUnit, MainUnit, dmPrintUnit,
     SendMsgFrm, PrtTotalIPDUnit, frmChangeRightUnit, frmDocUnit,
     FinCheckMainUnit, DepositUnit, DepositPayOutUnit, Contract,
     frmShowImageUnit;

{$R *.dfm}

{function FinIPDFraRun(self: TComponent; socket_conn: TSocketConnection): TFinIPDFra;
begin
  result := TFinIPDFra.Create(self);
  try
    //DisableControl(result.sb_control);
    with result do
    begin
      e_start_date.Date := Trunc(GetDateTimeFromServer(socket_conn));
      e_to_date.Date := e_start_date.Date+5;
      cb_state.ItemIndex := 0;
      //result.e_bydate.Date := Tdate(GetDateTimeFromServer(socket_conn));
      cds_search.RemoteServer := socket_conn;
      cds_search.ProviderName := 'dsp_cmd';
      cds_update.RemoteServer := socket_conn;
      cds_update.ProviderName := 'dsp_cmd';
      OwnerHandle := TWinControl(self.Owner.Owner).Handle;
      Parent := TWinControl(self);
      e_hos_cd.Text := user.pb_cmp_des;
      Initialize;
    end;
  finally

  end;
end;}

procedure TFinIPDFra.at_clearExecute(Sender: TObject);
begin
  SetPanalTextDef(p_search, 1);
end;

procedure TFinIPDFra.Finallylize;
begin
  cb_state.ItemIndex := 0;
  //e_bydate.Date := now;
end;

procedure TFinIPDFra.Initialize;
begin

end;

procedure TFinIPDFra.SearchByDate;
var
  S: string;
  B: boolean;
begin
  {if cb_search_by.Checked then
  begin
    if ((trim(e_start_date.Text)='') or
       (trim(e_to_date.Text)='')) then
    begin
      messagedlg('วันที่ค้นหาต้องไม่ว่าง.', mtError, [mbOK], 0);
      e_start_date.SetFocus;
      exit;
    end;
  end;}
  {S := 'select distinct '+
        '(select sum(fn_amt) from fnt_ip_keep where ip_an=a.ip_an) as fn_pay, '+
        '(select sum(fn_pay) from fnt_recept_detail_ipd where ip_an=a.ip_an and fn_sts is null) as fn_paid, '+
        '(select sum(deposit_money) from ipt_deposit_h where ip_an=a.ip_an) as deposit, '+
        '(select sum(ipt_paid) from ipt_deposit_d where ip_an=a.ip_an and ipt_sts='''') as deposit_ban, '+
        'a.op_asgn_date, a.ip_an, a.op_hn, f.op_hn_local, '+
        '(d.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, c.op_name, '+
        'c.op_sname, a.op_vt_date, a.fn_pay_cd, a.op_vt_no, '+
        'a.op_asgn_no, a.ip_dischr_sts_cd, a.show_sts, '+
        'e.fn_pay_des, (case a.ip_dischr_sts_cd when '''' then ''คนไข้นอน'' else ''Discharge'' end) as dischr_sts '+
        'from ipt_visit a '+
        'left join fnt_ip_keep g on(a.ip_an=g.ip_an) '+
        'left join opm_pt_local f on (f.op_hn=a.op_hn and f.pb_cmp_cd=a.ip_cmp_cd) '+
        'left join opm_pt c on(a.op_hn=c.op_hn) '+
        'left join pbm_pfx d on(c.pb_pfx_des=d.pb_pfx_des) '+
        'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
        'where a.ip_cmp_cd ='+QtdStr(User.pb_cmp, ' ');}
  //B := false;
  //if cb_state.ItemIndex=1 then
  //begin
  //debug

  if (trim(e_an.Text)='') and (trim(e_local_hn.Text)='') and
     (trim(e_name.Text)='') and (trim(e_hn.Text)='') and
     (trim(e_surname.Text)='') then
  begin
    if MessageDlg('เงื่อนไขที่ค้นหาอาจจะใช้เวลานานก็ได้', mtWarning, [mbOK, mbCancel], 0)=mrCancel then
    begin
      exit;
    end;
  end;
  //end;
  //S := 'select * from fin_ip_search_rpt1 where ip_cmp_cd ='+QtdStr(User.pb_cmp_cd, ' ');
  S := 'select * from fin_ip_search_rpt_TEST where ip_cmp_cd ='+QtdStr(User.pb_cmp_cd, ' ');
  try
    at_search.Enabled := false;
    if cb_state.ItemIndex=0 then
    begin
      if cb_check_debug.Checked then
        s := s + 'and ip_dischr_sts_cd<>'''' and show_sts=''Y'' '
      else
        s := s + 'and ip_dischr_sts_cd<>'''' ';
    end
    else
    if cb_state.ItemIndex=1 then
    begin
      if cb_check_debug.Checked then
        s := s + 'and ip_dischr_sts_cd='''' and show_sts=''Y'' '
      else
        s := s + 'and ip_dischr_sts_cd='''' ';
    end;

    if trim(e_an.text)<>'' then
    begin
      S := S+'and ip_an = '+QtdStr(e_an.text, ' ');
      exit;
    end;

    if trim(e_hn.text)<>'' then
    begin
      S := S+'and op_hn = '+QtdStr(e_hn.text, ' ');
      exit;
    end;

    if trim(e_local_hn.text)<>'' then
    begin
      S := S+'and op_hn_local = '+QtdStr(e_local_hn.text, ' ');
      exit;
    end;

    if trim(e_name.text)<>'' then
    begin
      S := S+'and op_name like '+QtdStr(e_name.text+'%', ' ');
    end;

    if trim(e_surname.text)<>'' then
    begin
      S := S+'and op_sname like '+QtdStr(e_surname.text+'%', ' ');
    end;

    {if de_dischardate.Enabled then
    begin
      if de_dischardate.Text<>'' then
      begin
        s := s+'and ip_dischr_date='+QtdBDMY_WO_TIME(de_dischardate.Date, ' ');
      end;
    end;}

  finally
    S := S + ' order by ip_an';
    //cds_search.Filtered := false;

    cds_search.Close;
    cds_search.AfterScroll := nil;
    cds_search.CommandText := S;
    //cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
    cds_search.Open;
    cds_search.AfterScroll := cds_searchAfterScroll;
    cds_searchAfterScroll(cds_search);
    at_search.Enabled := true;
    if cds_search.IsEmpty then
    begin
      MessageDlg('ไม่พบข้อมูลที่ต้องการค้นหา', mtInformation, [mbYes], 0);
    end;
  end;

end;

procedure TFinIPDFra.SearchNonDate;
begin

end;

procedure TFinIPDFra.e_vt_noPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  if trim(string(DisplayValue))<>'' then
  begin
    try
      strtoint(DisplayValue);
    except
      ErrorText := 'กรอกข้อมูลเป็นจำนวนเต็มเท่านั้น เช่น 1, 2, 5 ';
      Error := true;
    end;
  end
  else
  begin
    ErrorText := 'กรอกข้อมูลเป็นจำนวนเต็มเท่านั้น เช่น 1, 2, 5 ';
    Error := true;
  end;
end;

procedure TFinIPDFra.at_searchExecute(Sender: TObject);
begin
  SearchByDate;
end;

procedure TFinIPDFra.cds_searchCalcFields(DataSet: TDataSet);
begin
  //DataSet.FieldByName('cal_order').AsInteger := DataSet.RecNo;
  DataSet.FieldByName('cal_fn_arrear_pay').AsCurrency := DataSet.FieldByName('fn_pay').AsCurrency-DataSet.FieldByName('fn_disc_amt').AsCurrency-DataSet.FieldByName('FN_PAID_AMT').AsCurrency;
  DataSet.FieldByName('cal_fn_deposit_remain').AsCurrency :=
    DataSet.FieldByName('FN_DEPOSIT_AMT').AsCurrency-DataSet.FieldByName('FN_PAID_DEPOSIT').AsCurrency;
end;

procedure TFinIPDFra.cds_searchAfterScroll(DataSet: TDataSet);

var
  S: string;

  procedure AssignBrushSts(S: TShape; FieldStr: string);
  begin
    if trim(DataSet.FieldByName(FieldStr).AsString)='' then
      S.Brush.Color := clWhite
    else
      S.Brush.Color := clRed;
  end;

  procedure DefShape;
  var
    i: integer;
  begin
    for i:=0 to p_sts.ComponentCount-1 do
    begin
      if p_sts.Components[i] is TShape then
        TShape(p_sts.Components[i]).Brush.Color := clWhite;
    end;
  end;

begin

  GetFaceImage(img_hn, DataSet.FieldByName('op_hn').AsString);

  if not DataSet.Active then
  begin
    //DefShape;
    at_order_fin.Enabled := false;
    at_doc_essential.Enabled := false;
    at_deposit.Enabled := false;
    at_content.Enabled := false;
    at_content_1.Enabled := false;
    at_doc_essential.Enabled := false;
    at_doctor_fee.Enabled := false;
    at_total.Enabled := false;
    at_message.Enabled := false;
    at_change_doc.Enabled := false;
    at_change_right.Enabled := false;
    exit;
  end
  else
  begin  
    at_doctor_fee.Enabled := true;
    at_deposit.Enabled := true;
    at_content.Enabled := true;
    at_content_1.Enabled := true;
    at_doc_essential.Enabled := true;
    at_total.Enabled := true;
    at_message.Enabled := true;
    at_change_doc.Enabled := true;
    at_change_right.Enabled := true;
  end;

  at_closedata.Enabled := true;
//  if DataSet.FieldByName('show_sts').AsString='Y' then
//    if DataSet.FieldByName('IP_DISCHR_STS_CD').AsString<>'' then
//      if DataSet.FieldByName('fn_pay').AsFloat>0 then
//        //if DataSet.FieldByName('cal_fn_arrear_pay').AsFloat=0 then
//        begin
//          at_closedata.Enabled := true;
//        end;

  at_doctor_fee.Enabled := true;
  at_change_doc.Enabled := true;

  {if  DataSet.FieldByName('show_sts').AsString='Y' then
  begin
    b_closedata.Enabled := true;
  end
  else
  begin
    b_closedata.Enabled := false;
  end;}

  S := 'select op_memo from opm_pt_local where op_hn='''+
       DataSet.FieldByName('op_hn').AsString+
       ''' and pb_cmp_cd='''+ (user.pb_cmp_cd)+'''';
  cds_message.Data := cds_message.DataRequest(S);
  if trim(cds_message.FieldByName('OP_MEMO').value) <> '' then
  begin
    ShowMemoDlg(application,
                dm_master.socket_conn,
                1,
                 (user.pb_user_cd),
                 (user.pb_cmp_cd),
                 (user.pb_emp_cmp_cd),
                 (user.pb_emp_cd),
                 (user.pb_emp_cmp_cd),
                 (user.pb_dep_cd),
                'USERTYPE0',
                DataSet.fieldbyname('OP_HN_LOCAL').asstring);
  end;
  cds_message.Close;

  if DataSet.FieldByName('show_sts').AsString='Y' then
  begin
    at_out.Enabled := false;
    at_order_fin.Enabled := false;
  end
  else
  begin
    at_out.Enabled := true;
    at_order_fin.Enabled := true;
  end;

  if DataSet.FieldByName('ip_dischr_sts_cd').AsString='' then
  begin
    at_out.Enabled := true;
    at_order_fin.Enabled := true;
  end
  else
  begin
    at_out.Enabled := false;
    at_order_fin.Enabled := false;
  end;

  {if (DataSet.FieldByName('fn_pay').AsFloat>0) and
     (DataSet.FieldByName('fn_arrear_pay').AsFloat=0) then
  begin
    at_pay_close.Enabled := true;
  end
  else
  begin
    at_pay_close.Enabled := false;
  end;
  }
  if DataSet.FieldByName('FN_PAID_AMT').AsFloat=0 then
  begin
    at_order_fin.Enabled := true;
    at_fin_spilt.Enabled := true;
  end
  else
  begin
    //at_order_fin.Enabled := false;
    at_order_fin.Enabled := true;
    at_fin_spilt.Enabled := true;
  end;
  {begin
    if ((DataSet.FieldByName('fn_pay').AsFloat-DataSet.FieldByName('fn_disc_amt').AsFloat)=DataSet.FieldByName('fn_paid').AsFloat) then
    begin
      at_order_fin.Enabled := false;
      at_fin_spilt.Enabled := false;
      //at_pay_close.Enabled := true;
      exit;
    end
    else
    begin
      at_order_fin.Enabled := true;
      at_fin_spilt.Enabled := true;
      //at_pay_close.Enabled := false;
    end;

    if DataSet.FieldByName('fn_paid').AsFloat>0 then
      if (DataSet.FieldByName('fn_pay').AsFloat>DataSet.FieldByName('fn_paid').AsFloat) then
      begin
        at_order_fin.Enabled := FALSE;
        at_fin_spilt.Enabled := true;
        exit;
      end;
  end
  else
  begin
    if (DataSet.FieldByName('fn_paid').AsFloat=0) and (DataSet.FieldByName('fn_arrear_pay').AsFloat=0) then
    begin
      at_order_fin.Enabled := false;
      at_fin_spilt.Enabled := false;
    end
    else
    begin
      at_order_fin.Enabled := true;
      at_fin_spilt.Enabled := true;
    end;
  end;


  {if DataSet.IsEmpty then
  begin
    //DefShape;
    at_order_fin.Enabled := false;
    at_doc_essential.Enabled := false;
    exit;
  end
  else
  begin
    at_order_fin.Enabled := true;
    at_doc_essential.Enabled := true;
  end;}

  e_an.Text := DataSet.FieldByName('ip_an').AsString;
  e_hn.Text := DataSet.FieldByName('op_hn').AsString;
  e_local_hn.Text := DataSet.FieldByName('op_hn_local').AsString;
  e_name.Text := DataSet.FieldByName('op_name').AsString;
  e_surname.Text := DataSet.FieldByName('op_sname').AsString;

end;

procedure TFinIPDFra.e_start_dateKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {NextKeyEnter(OwnerHandle, Key, Shift);
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       SearchByDate;
                     end;
        end;
  }
end;

procedure TFinIPDFra.at_doctor_feeExecute(Sender: TObject);
Type
  TShowDFCharge = function(MainApp:TApplication; fdm: TCustomRemoteServer; flang, fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, fmode, fan, fasgn_no : OleVariant ; fasgn_date: Tdate): OleVariant; StdCall;
var
  ShowDFCharge: TShowDFCharge;
  LibHandle: THandle;
  dlldata: OleVariant;
begin
  LibHandle := LoadLibrary(pchar(ExtractFilePath(ParamStr(0))+'bin\DailyDFCharge.dll'));
  try
    if LibHandle = 0 then
       messagedlg('Unable to Load DailyDFCharge.dll',mterror,[mbok],0);
    @ShowDFCharge := GetProcAddress(LibHandle, 'ShowDFCharge');
    if not (@ShowDFCharge = nil) then
       dlldata := ShowDFCharge(Application,
                               dm_master.socket_conn,
                               olevariant(dm_master.siLangDispatcher1.ActiveLanguage),
                               olevariant((user.pb_user_cd)),
                               olevariant((user.pb_cmp_cd)),
                               olevariant((user.pb_cmp_cd)),
                               olevariant((user.pb_emp_cd)),
                               olevariant((user.pb_cmp_cd)),
                               olevariant((user.pb_dep_cd)),
                               olevariant(''),
                               olevariant('fin'),
                               olevariant(cds_search.fieldbyname('ip_an').value),
                               olevariant(''),
                               0);
  finally
    FreeLibrary(LibHandle);
  end;
end;

procedure TFinIPDFra.at_order_finExecute(Sender: TObject);
//var
  //h: string;
begin
  if g_mainDBTableView1.Controller.SelectedRecordCount=-1 then
  begin
    MessageDlg('ต้องเลือกใบยาก่อน', mtWarning, [mbOK], 0);
    exit;
  end;
  
  if FNIPDKeepExec(cds_search, cds_search.FieldByName('op_vt_no').AsInteger,
    cds_search.FieldByName('OP_ASGN_NO').AsInteger,
    cds_search.FieldByName('OP_VT_DATE').AsDateTime,
    cds_search.FieldByName('OP_ASGN_DATE').AsDateTime) then
  begin
    //h := cds_search.FieldByName('ip_an').AsString;
    //cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
    //Search_nocommand;
    //cds_search.Locate('ip_an', VarArrayOf([h]), [loPartialKey]);
    SearchByDate;
  end;
end;

procedure TFinIPDFra.g_mainDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  {
  if (ARecord is TcxGridDataRow) then
  begin
    at_order_fin.Enabled := true;
    if  VarToStr(ARecord.Values[tv_dischage_sts.Index])<>'' then
    begin
      AStyle := cxBlue;
      //at_order_fin.Enabled := false;
      exit;
    end;
                          btv_fn_pay
    if (ARecord.Values[tv_fn_pay.Index]=ARecord.Values[tv_fn_paid.Index]) then
    begin
      AStyle := cxred;
      //at_order_fin.Enabled := false;
      exit;
    end;

    if VarToStr(ARecord.Values[tv_fn_paid.Index])='' then
    begin
      AStyle := cxWhite;
      //at_order_fin.Enabled := true;
      exit;
    end;

    if ((ARecord.Values[tv_fn_pay.Index]>ARecord.Values[tv_fn_paid.Index]) and
       ARecord.Values[tv_fn_arrear_pay.Index]<>ARecord.Values[tv_fn_pay.Index]) then
    begin
      AStyle := cxout;
      //at_order_fin.Enabled := true;
      exit;
    end;

  end;
  }
  if (ARecord is TcxGridDataRow) then
  begin
    at_order_fin.Enabled := true;
    if  VarToStr(ARecord.Values[btv_dischage_sts.Index])<>'' then
    begin
      AStyle := cxBlue;
      //at_order_fin.Enabled := false;
      exit;
    end;

    if ARecord.Values[btv_fn_pay.Index]=(ARecord.Values[btv_fn_disc_amt.Index]+ARecord.Values[btv_fn_paid.Index])then
    begin
      AStyle := cxClose;
      exit;
    end;

    AStyle := cxWhite;

    {if (ARecord.Values[btv_fn_pay.Index]>0) and
      (ARecord.Values[btv_fn_arrear_pay.Index]=0) then
    begin
      AStyle := cxred;
      exit;
    end;

    if ARecord.Values[btv_fn_pay.Index]=(ARecord.Values[btv_fn_disc_amt.Index]+ARecord.Values[btv_fn_paid.Index])then
    begin
      AStyle := cxWhite;
      //at_order_fin.Enabled := true;
      exit;
    end;

    {if ((ARecord.Values[tv_fn_pay.Index]>ARecord.Values[tv_fn_paid.Index]) and
       ARecord.Values[tv_fn_arrear_pay.Index]<>ARecord.Values[tv_fn_pay.Index]) then
    begin
      AStyle := cxout;
      //at_order_fin.Enabled := true;
      exit;
    end;
    }
  end;
end;

procedure TFinIPDFra.img_hnClick(Sender: TObject);
begin
  ShowImage(TcxImage(Sender));
end;

procedure TFinIPDFra.at_doc_essentialExecute(Sender: TObject);
begin
  if DocumentFNIPDExec(cds_search) then
  begin
    //Search_nocommand;
    SearchByDate;
  end;
end;

procedure TFinIPDFra.cb_group_drugPropertiesChange(Sender: TObject);
begin
  //if TcxCheckBox(Sender).Checked then
  //begin
  //  g_mainDBTableView1.Controller.
  //end;
end;

procedure TFinIPDFra.at_depositExecute(Sender: TObject);
var
  //LibHandle: THandle;
  //DepositExec: TDepositExec;
  Dep: TDeposit;
begin
  {LibHandle := LoadLibrary(PChar(Path+'bin\HISDeposit.dll'));
  try
    if LibHandle = HINSTANCE_ERROR then
    begin
      ShowMessage('Unable to Load HISDeposit.dll');
      exit;
    end;

    @DepositExec := GetProcAddress(LibHandle, 'DepositExec');
    Dep.MICS.App := application;
    Dep.MICS.User := user;
    Dep.MICS.LangDispatcher := dm_master.siLangDispatcher1;
    Dep.MICS.RemoteServer := dm_master.socket_conn;//TCustomRemoteServer(dm_master.socket_conn);
    dep.General.HN := PChar(cds_search.FieldByName('op_hn').AsString);
    dep.General.AN := PChar(cds_search.FieldByName('ip_an').AsString);
    dep.General.PTNAME := PChar(cds_search.FieldByName('ptname').AsString);
    DepositExec(Dep);
    //if not (@ShowForm = nil) then
    //   dlldata := DepositExec('MISSIONMEDIRECORD','pb_reg_sts');
  finally
    FreeLibrary(LibHandle);
    //cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
    Search_nocommand;
  end;}

  Dep.MICS.App := application;
  Dep.MICS.User := user;
  Dep.MICS.LangDispatcher := dm_master.siLangDispatcher1;
  Dep.MICS.RemoteServer := dm_master.socket_conn;//TCustomRemoteServer(dm_master.socket_conn);
  dep.General.HN := PChar(cds_search.FieldByName('op_hn').AsString);
  dep.General.LocalHN := PChar(cds_search.FieldByName('OP_HN_LOCAL').AsString);
  dep.General.AN := PChar(cds_search.FieldByName('ip_an').AsString);
  dep.General.PTNAME := PChar(cds_search.FieldByName('ptname').AsString);    
  DepositExec(dep);
  at_search.Execute;
end;

procedure TFinIPDFra.g_mainDBBandedTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    at_order_fin.Enabled := true;
    {if (VarToStr(ARecord.Values[btv_fn_pay.Index])<>'') and
      (VarToStr(ARecord.Values[btv_fn_paid.Index])<>'') and
      (ARecord.Values[btv_fn_arrear_pay.Index]=0) then
    begin
      AStyle := cxWhite;
      at_order_fin.Enabled := TRUE;
      exit;
    end;}

    if VarToStr(ARecord.Values[btv_show_sts.Index])='N' then
    begin
      AStyle := cxStyle1;
      //at_out.Enabled := false;
      //at_order_fin.Enabled := false;
      exit;
    end;
    //else
      //at_out.Enabled := true;

    if  VarToStr(ARecord.Values[g_mainDBBandedTableView1Column1.Index])<>'' then
    begin
      if not (ARecord.Values[btv_fn_pay.Index]=Null) then
      begin
        if (ARecord.Values[btv_fn_pay.Index]=ARecord.Values[btv_fn_paid.Index]) then
        begin
          AStyle := cxStyle1;
          //at_order_fin.Enabled := false;
          exit;
        end;
      end;
      AStyle := cxBlue;

      //at_out.Enabled := true;
      //at_order_fin.Enabled := false;
      exit;
    end;
    //else
      //at_out.Enabled := false;

    if not (ARecord.Values[btv_fn_pay.Index]=Null) then
    begin
      if (ARecord.Values[btv_fn_pay.Index]=ARecord.Values[btv_fn_paid.Index]) then
      begin
        AStyle := cxred;
        //at_order_fin.Enabled := false;
        exit;
      end;
    end;

    if VarToStr(ARecord.Values[btv_fn_paid.Index])='' then
    begin
      AStyle := cxWhite;
      //at_order_fin.Enabled := true;
      exit;
    end;

    if ((ARecord.Values[btv_fn_pay.Index]>ARecord.Values[btv_fn_paid.Index]) and
       ARecord.Values[btv_fn_arrear_pay.Index]<>ARecord.Values[btv_fn_pay.Index]) then
    begin
      AStyle := cxout;
      //at_order_fin.Enabled := true;
      exit;
    end;

  end;

end;

procedure TFinIPDFra.at_outExecute(Sender: TObject);
begin
  //
  if MessageDlg('ต้งการนำคนไข้ HN:'+cds_search.fieldbyname('op_hn').AsString+' '+cds_search.fieldbyname('ptname').AsString+' ออกจากโรงบาลนี้หรือไม่', mtInformation, [mbYes,mbNo], 0)=mrYes then
  begin
    cds_update.CommandText := 'update ipt_visit set show_sts=''N'' where ip_cmp_cd='+
           QtdStr(user.pb_cmp_cd, ' and ip_an=')+
           QtdStr(cds_search.fieldbyname('ip_an'), ' and op_hn=')+
           QtdStr(cds_search.fieldbyname('op_hn'), ' ');
    cds_update.Execute;
    Search_nocommand;
    //cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
  end;
end;

procedure TFinIPDFra.CommandExec(socket_conn: TSocketConnection);
begin
  //de_dischardate.Date := Trunc(GetDateTimeFromServer(socket_conn));
  de_dischardate.Date := Trunc(dm_master.GetDateTime);
  cds_search.RemoteServer := socket_conn;
  cds_search.ProviderName := 'dsp_cmd';
  cds_update.RemoteServer := socket_conn;
  cds_update.ProviderName := 'dsp_cmd';
  cds_update1.RemoteServer := socket_conn;
  cds_update1.ProviderName := 'dsp_cmd';
  cds_fnsumkeep.RemoteServer := socket_conn;
  cds_fnsumkeep.ProviderName := 'dsp_cmd';
  cds_paids.RemoteServer := socket_conn;
  cds_paids.ProviderName := 'dsp_cmd';
  cds_finkeep.RemoteServer := socket_conn;
  cds_finkeep.ProviderName := 'dsp_cmd';

  e_hos_cd.Text := user.pb_cmp_des;
  cb_state.ItemIndex := 0;
  Initialize;
end;

procedure TFinIPDFra.cxButton5Click(Sender: TObject);
var
  Str,s, ar: string;
begin
//  if cds_search.FieldByName('cal_fn_arrear_pay').AsFloat=0 then
//  begin
//    MessageDlg('ไม่มีรายการเก็บเงิน', mtWarning, [mbOK], 0);
//    exit;
//  end;
  if not cds_search.Active then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;
  if cds_search.IsEmpty then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;
  frmPrtTotal := TfrmPrtTotal.Create(self);
  try
    if frmPrtTotal.ShowModal=id_ok then
    begin
      with dm_master, frmPrtTotal do
      begin
        //s := 'select * from fin_ip_balanced_fax where ip_an='''+cds_searchIP_AN.AsString+''' and pb_cmp_cd='''+user.pb_cmp_cd+'''';
        //ClientDataSet1.Data := ClientDataSet1.DataRequest(S);
       { cds_temp.Close;
        cds_temp.CommandText := 'select '+e_discount.Text+' as discount, '''+
          S+''' as StrDes, a.* from prt_fin_ip2 a where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
        cds_temp.Open;}

        if e_thai.Checked then
          //S := BathStrThai(cds_search.FieldByName('fn_pay').AsFloat-cds_search.FieldByName('fn_disc_amt').AsFloat-e_discount.Value)
          //S := BathStrThai(cds_search.FieldByName('cal_fn_arrear_pay').AsFloat-e_discount.Value)
          //S := BathStrThai(ClientDataSet1.FieldByName('fn_balanced').AsFloat)
          S := BathStrThai(cds_search.FieldByName('fn_pay').AsFloat)
        else
          //S := BathStrEng(cds_search.FieldByName('fn_pay').AsFloat-cds_search.FieldByName('fn_disc_amt').AsFloat-e_discount.Value);
          //S := BathStrEng(cds_search.FieldByName('cal_fn_arrear_pay').AsFloat-e_discount.Value);
          //S := BathStrEng(ClientDataSet1.FieldByName('fn_balanced').AsFloat);
          S := BathStrEng(cds_search.FieldByName('fn_pay').AsFloat);

        if trim(be_ar.Text)='' then
        begin
          Str := 'select '+e_discount.Text+' as discount, '''+
          S+''' as StrDes, a.* from prt_fin_ip2 a where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
          ClientDataSet1.Data := ClientDataSet1.DataRequest(Str);
        end
        else
        begin
          Str := 'select code, name1, billaddress from bcar where code='''+be_ar.Text+'''';
          ClientDataSet3.Data := ClientDataSet3.DataRequest(Str);
          if ClientDataSet3.FieldByName('billaddress').asstring='' then
            ar := '.'
          else
            ar := ClientDataSet3.FieldByName('billaddress').asstring;
          Str := 'select '''+ClientDataSet3.FieldByName('name1').asstring+''' as AR, '''+
          ar+''' as billaddress, '+e_discount.Text+' as discount, '''+
          S+''' as StrDes, a.* from prt_fin_ip2 a where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
          ClientDataSet1.Data := ClientDataSet1.DataRequest(Str);
        end;

        AGroupSumIPDA(ClientDataSet2, ClientDataSet4, cds_search.FieldByName('ip_an').AsString, e_thai.Checked);

        if FileExists(path+F_REPORT_PATH+'FINIPD-TOTAL-002.rtm') then
        begin
          ppReport1.Template.FileName := path+F_REPORT_PATH+'FINIPD-TOTAL-002.rtm';
          ppReport1.Template.LoadFromFile;
        end
        else
        begin
          ppReport1.Template.New;
        end;

        if MainFrm.bb_option.Down then
        begin
          ppDesigner1.ShowModal;
        end
        else
        begin
          if cb_printpreview.Checked then
          begin
            ppReport1.DeviceType := 'Screen';
          end
          else
          begin
            ppReport1.DeviceType := 'Printer';
          end;
          ppReport1.PrinterSetup.PrinterName := 'FIN01_PRT';
          ppReport1.Print;
        end;
      end;
    end;
  finally
    frmPrtTotal.free;
  end;

end;


procedure TFinIPDFra.at_fin_spiltExecute(Sender: TObject);
var
  h: string;
begin
  if cds_search.FieldByName('cal_fn_arrear_pay').AsFloat<=0 then
  begin
    MessageDlg('ไม่มีรายการ', mtWarning, [mbOK], 0);
    exit;
  end;

  if g_mainDBTableView1.Controller.SelectedRecordCount=-1 then
  begin
    MessageDlg('ต้องเลือกใบยาก่อน', mtWarning, [mbOK], 0);
    exit;
  end;

  {if FNIPDKeepExec(cds_search) then
  begin
    h := cds_search.FieldByName('ip_an').AsString;
    cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
    cds_search.Locate('ip_an', VarArrayOf([h]), [loPartialKey]);
  end;}
  //GetBalanced(cds_finkeep, cds_search.fieldbyname('ip_an').AsString);
  cds_fnsumkeep.Close;
  cds_paids.close;
  GroupSumIPD(cds_search, cds_fnsumkeep, cds_paids, cds_search.fieldbyname('ip_an').AsString);
  
  //if FinIPDOrderRigthExec(cds_fnsumkeep, cds_finkeep, cds_search.fieldbyname('op_hn').AsString,
  if FinIPDOrderRigthExec(cds_fnsumkeep, cds_finkeep,
    cds_search.fieldbyname('op_hn').AsString,
    cds_search.fieldbyname('ip_an').AsString,
    cds_search.fieldbyname('ptname').AsString,
    cds_search.fieldbyname('cal_fn_deposit_remain').AsFloat) then
  begin
    //h := cds_search.FieldByName('ip_an').AsString;
    //Search_nocommand;
    SearchByDate;
  end;
end;

procedure TFinIPDFra.cds_finkeepCalcFields(DataSet: TDataSet);
//var
  //value1, value2, value3: Currency;
begin
  {value1 := 0;
  value2 := 0;
  if DataSet.FieldByName('fn_servchr_type').AsString='%' then
  begin
    value1 := ((DataSet.FieldByName('fn_amt').AsCurrency*DataSet.FieldByName('fn_servchr_amt').AsCurrency)/100);
  end
  else
  begin
    value1 := DataSet.FieldByName('fn_servchr_amt').AsCurrency;
  end;

  if DataSet.FieldByName('fn_disc_type').AsString='%' then
  begin
    value2 := ((DataSet.FieldByName('fn_amt').AsCurrency*DataSet.FieldByName('fn_disc_amt').AsCurrency)/100);
  end
  else
  begin
    value2 := DataSet.FieldByName('fn_disc_amt').AsCurrency;
  end;
  value3 := 0;
  if not DataSet.FieldByName('fn_paid').IsNull then
  begin
    value3 := DataSet.FieldByName('fn_paid').AsCurrency;
  end;
  DataSet.FieldByName('cal_fn_disc_amt').AsCurrency := value2;
  DataSet.FieldByName('cal_fn_servchr_amt').AsCurrency := value1;
  DataSet.FieldByName('cal_fn_disc_total').AsCurrency := DataSet.FieldByName('fn_amt').AsCurrency+value1-value2-value3;
  }
end;

procedure TFinIPDFra.at_extraExecute(Sender: TObject);
var
  LibHandle: THandle;
  HISExtraExec: THISExtraExec;
  Extra: TExtraExec; 
begin
  LibHandle := LoadLibrary(PChar(Path+'bin\HISExtra.dll'));
  try
    if LibHandle = HINSTANCE_ERROR then
    begin
      ShowMessage('Unable to Load HISExtra.dll');
      exit;
    end; 

    @HISExtraExec := GetProcAddress(LibHandle, 'HISExtraExec');
    Extra.MICS.App := application;
    Extra.MICS.User := user;
    Extra.MICS.LangDispatcher := dm_master.siLangDispatcher1;
    Extra.MICS.RemoteServer := dm_master.socket_conn;//TCustomRemoteServer(dm_master.socket_conn);
    Extra.Path := PChar(Path);
    Extra.cds_fn_code := dm_master.cds_fn_code;
    HISExtraExec(Extra);
    //if not (@ShowForm = nil) then
    //   dlldata := DepositExec('MISSIONMEDIRECORD','pb_reg_sts');
  finally
    FreeLibrary(LibHandle);
  end;

end;

procedure TFinIPDFra.at_contentExecute(Sender: TObject);
var
  //LH: THandle;
  cmp_str: string;
  CheckContent: TCheckContent;
  //CheckContentExec: TCheckContentExec;
  asgns_no: TStringList;
begin

  {asgns_no := TStringList.Create;
  if cb_group_drug.Checked then
  begin
    cds_common.CommandText := 'select a.op_asgn_no, a.op_asgn_date, b.fn_pay_des '+
                              'from opt_assign a left join fnm_pay b on(a.fn_pay_cd=b.fn_pay_cd) '+
                              'where a.op_hn='+
      QtdStr(cds_search.FieldByName('op_hn'), ' and a.op_vt_no=')+
      QtdStr(cds_search.FieldByName('op_vt_no'), ' and a.op_vt_date=')+
      QtdStr(cds_search.FieldByName('op_vt_date'), ' and a.op_asgn_sts='''' ');
    cds_common.Data := cds_update.DataRequest(cds_common.CommandText);
    if cds_common.IsEmpty then
    begin

    end
    else
      while not cds_common.Eof do
      begin
        asgns_no.add(cds_common.FieldByName('op_asgn_no').AsString);
        cds_common.Next;
      end;
  end
  else
  begin
    asgns_no.add(cds_common.FieldByName('op_asgn_no').AsString);
  end;

  cmp_str := GetSQLAndOrString(asgns_no);
  }
  {LH := LoadLibrary(PCHAR(path+'bin\HISCheckContent.dll'));
  try
    if LH = 0 then
    begin
      messagedlg('Unable to Load HISCheckContent.dll',mterror,[mbok],0);
      exit;
    end;}
  try
    //CheckContent.MISC.App := Application;
    //CheckContent.MISC.LangDispatcher := dm_master.siLangDispatcher1;
    //CheckContent.MISC.User := User;
    //CheckContent.MISC.RemoteServer := dm_master.socket_conn;
    CheckContent.General.HN := PChar(cds_search.FieldByName('op_hn').AsString);
    CheckContent.General.LocalHN := PChar(cds_search.FieldByName('op_hn_local').AsString);
    CheckContent.General.PTNAME := PChar(cds_search.FieldByName('ptname').AsString);
    CheckContent.Assign := PChar(cmp_str);
    CheckContent.vt_date := cds_search.FieldByName('op_vt_date').AsDateTime;
    CheckContent.vt_no := cds_search.FieldByName('op_vt_no').AsInteger;
    CheckContent.asgn_date := cds_search.FieldByName('op_asgn_date').AsDateTime;
    CheckContent.asgn_no := cds_search.FieldByName('op_asgn_no').AsInteger;
    CheckContent.General.AN := pchar(cds_search.FieldByName('ip_an').AsString);

    //@CheckContentExec := GetProcAddress(LH, 'CheckContentExec');
    CheckContentExec(CheckContent);
  finally
    //FreeLibrary(LH);
    //asgns_no.Free;

  end;
end;

procedure TFinIPDFra.at_content_1Execute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if cds_search.IsEmpty then
    exit;
  if cds_searchIP_AN.Value='' then
    exit;

  s1 :=
    'select '''+cds_searchPTNAME.Value+''' as ptname, op_hn, '''+
    trim(cds_searchOP_HN_LOCAL.Value)+''' as op_hn_local, '''+trim(cds_searchIP_AN.Value)+
    ''' as ip_an, '''+cds_searchIP_CMP_CD.Value+''' as pb_cmp_cd, ''ค่าบริการอื่นๆ'' as Caption '+
    'from opm_pt '+
    'where op_hn='''+trim(cds_searchOP_HN.Value)+''' ';

  s2 := 'select a.fn_trn_date, a.fn_trn_time, a.fn_cd, b.fn_desthi, a.FN_AMT '+
        'from fnt_ip_keep a '+
        'left join FNM_CODE b on (a.fn_cd=b.fn_cd) '+
        'where a.pb_cmp_cd='''+trim(cds_searchIP_CMP_CD.Value)+''' and a.ip_an='''+
        trim(cds_searchIP_AN.Value)+''' and fn_amt<>0 order by a.fn_trn_date, a.fn_trn_time';


  if FileExists(path+F_REPORT_PATH+'req_content_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_content_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_content_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);

end;

procedure TFinIPDFra.at_totalExecute(Sender: TObject);
var
  Str,s, ar: string;
begin
//  if cds_search.FieldByName('cal_fn_arrear_pay').AsFloat=0 then
//  begin
//    MessageDlg('ไม่มีรายการเก็บเงิน', mtWarning, [mbOK], 0);
//    exit;
//  end;
  frmPrtTotal := TfrmPrtTotal.Create(self);
  try
    if frmPrtTotal.ShowModal=id_ok then
    begin
      with dm_master, frmPrtTotal do
      begin
        cds_temp.Close;
        s := 'SELECT F_CHECK_IP_SUM('''+user.pb_cmp_cd+''', '''+cds_search.FieldByName('ip_an').AsString+''') AS FX FROM DUMMY;';
        cds_temp.Data := cds_temp.DataRequest(S);
        if cds_temp.FieldByName('FX').AsInteger=1 then
        begin
          cds_temp.Close;
          s := 'UPDATE fnt_ip_keep set pb_cmp_cd='''+user.pb_cmp_cd+''' WHERE  pb_cmp_cd='''+user.pb_cmp_cd+''' AND ip_an='''+
            cds_search.FieldByName('ip_an').AsString+'''';
          cds_temp.DataRequest(S);
        end;
        cds_temp.Close;
        //s := 'select * from fin_ip_balanced_fax where ip_an='''+cds_searchIP_AN.AsString+''' and pb_cmp_cd='''+user.pb_cmp_cd+'''';
        //ClientDataSet1.Data := ClientDataSet1.DataRequest(S);
       { cds_temp.Close;
        cds_temp.CommandText := 'select '+e_discount.Text+' as discount, '''+
          S+''' as StrDes, a.* from prt_fin_ip2 a where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
        cds_temp.Open;}

        if e_thai.Checked then
          //S := BathStrThai(cds_search.FieldByName('fn_pay').AsFloat-cds_search.FieldByName('fn_disc_amt').AsFloat-e_discount.Value)
          S := BathStrThai(cds_search.FieldByName('cal_fn_arrear_pay').AsFloat-e_discount.Value)
          //S := BathStrThai(ClientDataSet1.FieldByName('fn_balanced').AsFloat)
        else
          //S := BathStrEng(cds_search.FieldByName('fn_pay').AsFloat-cds_search.FieldByName('fn_disc_amt').AsFloat-e_discount.Value);
          S := BathStrEng(cds_search.FieldByName('cal_fn_arrear_pay').AsFloat-e_discount.Value);
          //S := BathStrEng(ClientDataSet1.FieldByName('fn_balanced').AsFloat);

        if trim(be_ar.Text)='' then
        begin
          Str := 'select '+e_discount.Text+' as discount, '''+
            S+''' as StrDes, a.* from prt_fin_ip2 a where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
          dm_master.ClientDataSet1.Data := dm_master.ClientDataSet1.DataRequest(Str);

//          if frmPrtTotal.cb_simb.checked then
//          begin
//            //Str := 'select '+e_discount.Text+' as discount, '''+
//            //S+''' as StrDes, a.* from prt_fin_ip2 a where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
//            Str := 'SELECT grp, grp_des, bsg, bsg_des, bsg_des_detail, qty, amount/qty  AS amount, amount AS total FROM TABLE(F_FN_IP_KEEP_NET_AMOUNT('''+user.pb_cmp_cd+''', '''+cds_search.fieldbyname('ip_an').AsString+''')) a;';
//            dm_master.ClientDataSet1.Data := dm_master.ClientDataSet1.DataRequest(Str);
//          end else
//          begin
//            Str := 'select '+e_discount.Text+' as discount, '''+
//            S+''' as StrDes, a.* from prt_fin_ip2 a where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
//            dm_master.ClientDataSet1.Data := dm_master.ClientDataSet1.DataRequest(Str);
//          end;
        end
        else
        begin
          Str := 'select code, name1, billaddress from bcar where code='''+be_ar.Text+'''';
          dm_master.ClientDataSet3.Data := dm_master.ClientDataSet3.DataRequest(Str);
          if dm_master.ClientDataSet3.FieldByName('billaddress').asstring='' then
            ar := '.'
          else
            ar := dm_master.ClientDataSet3.FieldByName('billaddress').asstring;
          Str := 'select '''+dm_master.ClientDataSet3.FieldByName('name1').asstring+''' as AR, '''+
          ar+''' as billaddress, '+e_discount.Text+' as discount, '''+
          S+''' as StrDes, a.* from prt_fin_ip2 a where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
          dm_master.ClientDataSet1.Data := dm_master.ClientDataSet1.DataRequest(Str);

//          if frmPrtTotal.cb_simb.checked then
//          begin
//            Str := 'select code, name1, billaddress from bcar where code='''+be_ar.Text+'''';
//            dm_master.ClientDataSet3.Data := dm_master.ClientDataSet3.DataRequest(Str);
//            if dm_master.ClientDataSet3.FieldByName('billaddress').asstring='' then
//              ar := '.'
//            else
//              ar := dm_master.ClientDataSet3.FieldByName('billaddress').asstring;
//            Str := 'select '''+dm_master.ClientDataSet3.FieldByName('name1').asstring+''' as AR, '''+
//            ar+''' as billaddress, '+e_discount.Text+' as discount, '''+
//            S+''' as StrDes, grp, grp_des, bsg, bsg_des, bsg_des_detail, qty, amount/qty  AS amount, amount AS total FROM TABLE(F_FN_IP_KEEP_NET_AMOUNT('''+user.pb_cmp_cd+''', '''+cds_search.fieldbyname('ip_an').AsString+''')) a;';
//            dm_master.ClientDataSet1.Data := dm_master.ClientDataSet1.DataRequest(Str);
//          end else
//          begin
//            Str := 'select code, name1, billaddress from bcar where code='''+be_ar.Text+'''';
//            dm_master.ClientDataSet3.Data := dm_master.ClientDataSet3.DataRequest(Str);
//            if dm_master.ClientDataSet3.FieldByName('billaddress').asstring='' then
//              ar := '.'
//            else
//              ar := dm_master.ClientDataSet3.FieldByName('billaddress').asstring;
//            Str := 'select '''+dm_master.ClientDataSet3.FieldByName('name1').asstring+''' as AR, '''+
//            ar+''' as billaddress, '+e_discount.Text+' as discount, '''+
//            S+''' as StrDes, a.* from prt_fin_ip2 a where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
//            dm_master.ClientDataSet1.Data := dm_master.ClientDataSet1.DataRequest(Str);
//          end;
        end;

        if frmPrtTotal.cb_simb.checked then
        begin
          Str := 'SELECT grp, grp_des, bsg, bsg_des, bsg_des_detail, qty, amount/qty  AS amount, amount AS total FROM TABLE(F_FN_IP_KEEP_NET_AMOUNT('''+user.pb_cmp_cd+''', '''+cds_search.fieldbyname('ip_an').AsString+''')) a;';
          dm_master.ClientDataSet2.Close;
          dm_master.ClientDataSet2.Data := dm_master.ClientDataSet2.DataRequest(Str);
        end else
        begin
          AGroupSumIPD(dm_master.ClientDataSet2, dm_master.ClientDataSet4, cds_search.FieldByName('ip_an').AsString, frmPrtTotal.e_thai.Checked);
        end;

        if frmPrtTotal.cb_simb.checked then
        begin
          if FileExists(path+F_REPORT_PATH+'FINIPD-TOTAL-002-SIMB.rtm') then
          begin
            dm_master.ppReport1.Template.FileName := path+F_REPORT_PATH+'FINIPD-TOTAL-002-SIMB.rtm';
            dm_master.ppReport1.Template.LoadFromFile;
          end
          else
          begin
            dm_master.ppReport1.Template.New;
          end;

          if MainFrm.bb_option.Down then
          begin
            dm_master.ppDesigner1.ShowModal;
          end
          else
          begin
            if cb_printpreview.Checked then
            begin
              dm_master.ppReport1.DeviceType := 'Screen';
            end
            else
            begin
              dm_master.ppReport1.DeviceType := 'Printer';
            end;
            dm_master.ppReport1.PrinterSetup.PrinterName := 'FIN01_PRT';
            dm_master.ppReport1.Print;
          end;
        end else
        begin
          if FileExists(path+F_REPORT_PATH+'FINIPD-TOTAL-002.rtm') then
          begin
            dm_master.ppReport1.Template.FileName := path+F_REPORT_PATH+'FINIPD-TOTAL-002.rtm';
            dm_master.ppReport1.Template.LoadFromFile;
          end
          else
          begin
            dm_master.ppReport1.Template.New;
          end;

          if MainFrm.bb_option.Down then
          begin
            dm_master.ppDesigner1.ShowModal;
          end
          else
          begin
            if cb_printpreview.Checked then
            begin
              dm_master.ppReport1.DeviceType := 'Screen';
            end
            else
            begin
              dm_master.ppReport1.DeviceType := 'Printer';
            end;
            dm_master.ppReport1.PrinterSetup.PrinterName := 'FIN01_PRT';
            dm_master.ppReport1.Print;
          end;
        end;
      end;
    end;
  finally
    frmPrtTotal.free;
  end;

end;

procedure TFinIPDFra.Button1Click(Sender: TObject);
begin
  SQLProcedure(VarArrayOf(['P_FIN_IPD_SIMB', user.pb_cmp_cd,
            '2025002879',
            '003']));
end;

{procedure TFinIPDFra.at_totalExecute(Sender: TObject);
var
  Str,s, ar: string;
begin
  frmPrtTotal := TfrmPrtTotal.Create(self);
  try
    if frmPrtTotal.ShowModal=id_ok then
    begin
      with dm_master, frmPrtTotal do
      begin
        if e_thai.Checked then
          S := BathStrThai(cds_search.FieldByName('fn_pay').AsFloat-cds_search.FieldByName('fn_disc_amt').AsFloat-e_discount.Value)
        else
          S := BathStrEng(cds_search.FieldByName('fn_pay').AsFloat-cds_search.FieldByName('fn_disc_amt').AsFloat-e_discount.Value);
          
        if trim(be_ar.Text)='' then
        begin
          Str := 'select '+e_discount.Text+' as discount, '''+
          S+''' as StrDes, a.* from prt_fin_ip a where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+'''';
          ClientDataSet1.Data := ClientDataSet1.DataRequest(Str);
        end
        else
        begin

          Str := 'select code, name1, billaddress from bcar where code='''+be_ar.Text+'''';
          ClientDataSet3.Data := ClientDataSet3.DataRequest(Str);

          if ClientDataSet3.FieldByName('billaddress').asstring='' then
            ar := ' '
          else
            ar := ClientDataSet3.FieldByName('billaddress').asstring;
          Str := 'select '''+ClientDataSet3.FieldByName('name1').asstring+''' as AR, '''+
          ar+''' as billaddress, '+e_discount.Text+' as discount, '''+
          S+''' as StrDes, a.* from prt_fin_ip a where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+'''';
          ClientDataSet1.Data := ClientDataSet1.DataRequest(Str);
        end;

        if e_thai.Checked then
        begin
          Str := 'select a.ip_an, a.op_hn, a.fn_cd, b.fn_desthi, '+
                 'sum(a.fn_amt+a.fn_servchr_amt) as fn_pay, '+
                 'sum(a.fn_disc_amt) as fn_disc_amt '+
                 'from fnt_ip_keep a '+
                 'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
                 'where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+
                 ''' group by a.ip_an, a.op_hn, a.fn_cd, b.fn_desthi';
        end
        else
        begin

          Str := 'select a.ip_an, a.op_hn, a.fn_cd, b.fn_deseng as fn_desthi, '+
                 'sum(a.fn_amt+a.fn_servchr_amt) as fn_pay, '+
                 'sum(a.fn_disc_amt) as fn_disc_amt '+
                 'from fnt_ip_keep a '+
                 'left join fnm_code b on(b.fn_cd=a.fn_cd) '+
                 'where a.ip_an='''+cds_search.fieldbyname('ip_an').AsString+
                 ''' group by a.ip_an, a.op_hn, a.fn_cd, b.fn_deseng';
        end;
        ClientDataSet2.Data := ClientDataSet2.DataRequest(Str);
        ClientDataSet2.First;
        while not ClientDataSet2.Eof do
        begin
          if ClientDataSet2.FieldByName('fn_pay').AsFloat<=0 then
          begin
            ClientDataSet2.Delete;
          end;
          ClientDataSet2.next;
        end;

        if FileExists(path+F_REPORT_PATH+'FINIPD-TOTAL-002.rtm') then
        begin
          ppReport1.Template.FileName := path+F_REPORT_PATH+'FINIPD-TOTAL-002.rtm';
          ppReport1.Template.LoadFromFile;
        end
        else
        begin
          ppReport1.Template.New;
        end;

        if MainFrm.bb_option.Down then
        begin
          //ppReport1.DeviceType := '';
          ppDesigner1.ShowModal;
        end
        else
        begin
          if cb_printpreview.Checked then
          begin
            ppReport1.DeviceType := 'Screen';
          end
          else
          begin
            ppReport1.DeviceType := 'Printer';
          end;
          ppReport1.PrinterSetup.PrinterName := 'FIN01_PRT';
          ppReport1.Print;
        end;
        ClientDataSet1.Close;
        ClientDataSet2.Close;
        ClientDataSet3.close;
      end;
    end;  
  finally
    frmPrtTotal.free;
  end;


end;}

procedure TFinIPDFra.at_messageExecute(Sender: TObject);
begin
  ShowMemoDlg(application,
              dm_master.socket_conn,
              1,
               (user.pb_user_cd),
               (user.pb_cmp_cd),
               (user.pb_emp_cmp_cd),
               (user.pb_emp_cd),
               (user.pb_emp_cmp_cd),
               (user.pb_dep_cd),
              'USERTYPE0',
              cds_search.fieldbyname('OP_HN_LOCAL').asstring);
end;

procedure TFinIPDFra.Search_nocommand;
var
  ip_an: string;
begin
  ip_an := cds_search.FieldByName('ip_an').AsString;
  cds_search.AfterScroll := nil;
  cds_search.Data := cds_search.DataRequest(cds_search.CommandText);
  cds_search.Locate('ip_an', VarArrayOf([ip_an]), [loPartialKey]);
  cds_search.AfterScroll := cds_searchAfterScroll;
end;

procedure TFinIPDFra.at_change_docExecute(Sender: TObject);
begin
  frmDoc := TfrmDoc.Create(self);
  try
    frmDoc.e_doctor_cd.Text := cds_search.FieldByName('ip_att_dr1').AsString;
    frmDoc.dr_cd := cds_search.FieldByName('ip_att_dr1').AsString;

    if frmDoc.ShowModal=id_ok then
    begin
      if frmDoc.dr_cd<>frmDoc.e_doctor_cd.Text then
      begin
        cds_update.CommandText := 'update ipt_visit set ip_att_dr1='''+
          frmDoc.e_doctor_cd.Text+''', pb_user_last=pb_user_now, pb_user_now='''+user.pb_cmp_cd+'''  where ip_an='''+
        cds_search.FieldByName('ip_an').AsString+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
        cds_update.DataRequest(cds_update.CommandText);
        //Search_nocommand;
        SearchByDate;
      end;
    end;
  finally
    frmDoc.Free;
  end;
end;

procedure TFinIPDFra.at_change_rightExecute(Sender: TObject);
begin
  {frmChangeRigth := TfrmChangeRigth.Create(self);
  try
    frmChangeRigth.e_right_cd.Text := cds_search.FieldByName('fn_pay_cd').AsString;
    frmChangeRigth.rigth_cd := cds_search.FieldByName('fn_pay_cd').AsString;

    if frmChangeRigth.ShowModal=id_ok then
    begin
      if frmChangeRigth.rigth_cd<>frmChangeRigth.e_right_cd.Text then
      begin
        cds_update.CommandText := 'update ipt_visit set fn_pay_cd='''+
          frmChangeRigth.e_right_cd.Text+'''  '+
          ''' where ip_an='''+cds_search.FieldByName('ip_an').AsString+'''';
        cds_update.DataRequest(cds_update.CommandText);
        Search_nocommand;
      end;
    end;
  finally
    frmChangeRigth.Free;
  end;}
end;

procedure TFinIPDFra.at_closedataExecute(Sender: TObject);
var
  S: string;
begin
  S := 'select fn_pay, fn_disc_amt, fn_paid_amt from fin_ip_search_rpt_TEST '
    +'where ip_cmp_cd ='+QtdStr(cds_searchIP_CMP_CD.AsString, ' ')
    +'and ip_dischr_sts_cd<>'''' and show_sts=''Y'' '
    +'and ip_an = '+QtdStr(cds_searchIP_AN.AsString, ' ');
  try
    cds_temp.CommandText := S;
    cds_temp.Open;

    if cds_temp.FieldByName('fn_pay').AsFloat - (cds_temp.FieldByName('fn_paid_amt').AsFloat+cds_temp.FieldByName('fn_disc_amt').AsFloat) <=1 then
    begin
      if (MessageDlg('ต้องการปิดค่าใช้จ่ายคนไข้ใน หรือไม่', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
        exit;
    end
    else
    begin
      ShowMessage('ยอดเงินไม่เข้าเงื่อนไข');
      exit;
    end;
  finally
    cds_temp.Close;
  end;

  S := 'update ipt_visit set show_sts=''N'' where ip_an='+
       QtdStr(cds_search.FieldByName('ip_an'), '')+
       ' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  cds_update.CommandText := S;
  cds_update.DataRequest(cds_update.CommandText);

  S := 'insert into ipt_finance '
    +'(ip_cmp_cd, ip_an, fn_close_date, '
    +'fn_close_time, fn_des, pb_user_create) values '
    +'('''+user.pb_cmp_cd+''', '''+cds_searchIP_AN.AsString+''', '''+FormatDateTime('YYYY-MM-DD 00:00:00', dm_master.GetDateTime)+''', '
    +''''+FormatDateTime('HH:MM:SS', dm_master.GetDateTime)+''', '''', '''+User.pb_user_cd+''') ';
  cds_update.CommandText := S;
  cds_update.DataRequest(cds_update.CommandText);
  //Search_nocommand;
  SearchByDate;
end;

procedure TFinIPDFra.b_closedataClick(Sender: TObject);
var
  S: string;
begin
  S := 'update ipt_visit set show_sts=''N'' where ip_an='+
       QtdStr(cds_search.FieldByName('ip_an'), '')+
       ' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  cds_update.CommandText := S;
  cds_update.DataRequest(cds_update.CommandText);
  Search_nocommand;
end;

procedure TFinIPDFra.b_finance_accountClick(Sender: TObject);
var
  URL, s: string;
begin
  if cds_search.Active then
  begin
    if not cds_search.IsEmpty then
    begin
      s := cds_search.FieldByName('ip_an').AsString;
      URL := 'https://report.kluaynamthai.co.th/ReportViewer4?name=knt_finance_account&param=company%3D'+user.pb_cmp_cd+'%26an%3D'+s+'&export=PDF';
      ShellExecute(0, 'open', PChar(URL), nil, nil, SW_SHOWNORMAL);
    end;
  end;
end;

procedure TFinIPDFra.b_fntrantimeClick(Sender: TObject);
var
  s, ss: string;
  date: TDateTime;
begin
  if not cds_search.Active then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;
  if cds_search.IsEmpty then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;

  s := 'select pb_finnace_time from ipt_visit where ip_an='+
   QtdStr(cds_search.FieldByName('ip_an'), '')+
   ' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  cds_update1.Close;
  cds_update1.CommandText := s;
  cds_update1.Open;
  cds_update1.First;
  if trim(cds_update1.FieldByName('pb_finnace_time').AsString)='' then
  begin
    MessageDlg('ต้องไป กด แจ้งใบเสร็จให้การเงินนอก', mtInformation, [mbOK], 0);
    exit;
  end;

  s := 'select PB_RECEPT_TIME from ipt_visit where ip_an='+
   QtdStr(cds_search.FieldByName('ip_an'), '')+
   ' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  cds_update1.Close;
  cds_update1.CommandText := s;
  cds_update1.Open;
  cds_update1.First;
  if trim(cds_update1.FieldByName('PB_RECEPT_TIME').AsString)<>'' then
  begin
    date := cds_update1.FieldByName('PB_RECEPT_TIME').AsDateTime;
    MessageDlg('รับไปแล้วเมื่อวันที่ '+DateTimeToStr(date), mtInformation, [mbOK], 0);
    exit;
  end;

  try
    S := 'select PB_FINNACE_TIME, PB_RECEPT_TIME from ipt_visit where ip_an='+
           QtdStr(cds_search.FieldByName('ip_an'), '')+
           ' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
    cds_update1.Close;
    cds_update1.CommandText := s;
    cds_update1.Open;
    cds_update1.First;
    if cds_update1.FieldByName('PB_FINNACE_TIME').AsString='' then
    begin
      exit;
    end;
    date :=  cds_update1.FieldByName('PB_FINNACE_TIME').AsDateTime;
  Except
    on E: Exception do
      ss := e.Message;
  end;
  FrmReceptDateTime := TFrmReceptDateTime.Create(Self);
  try
    FrmReceptDateTime.dt_datetime.Date := now;
    FrmReceptDateTime.dt_datetime.Properties.MinDate := date;
    //FrmReceptDateTime.dt_datetime.Properties.MinValue := date;
    FrmReceptDateTime.Caption := 'วันเวลารับเงิน : '+cds_search.FieldByName('PTNAME').asstring;
    if FrmReceptDateTime.ShowModal=ID_OK then
    begin
      cds_update1.Close;
        S := 'update ipt_visit set pb_recept_time='+QtdBDMY_SQL(FrmReceptDateTime.dt_datetime.Date, ' ')+' where ip_an='+
         QtdStr(cds_search.FieldByName('ip_an'), '')+
         ' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
      //cds_update1.CommandText := S;
      cds_update1.DataRequest(S);
      MessageDlg('เรียบร้อย', mtInformation, [mbOK], 0);
      //cds_update1.Close;
    end;
  finally
    FrmReceptDateTime.Free;
  end;
end;

procedure TFinIPDFra.b_payClick(Sender: TObject);
var
  s, str:string;
begin
  if not cds_search.Active then
  begin
    ShowMessage('ต้องคนหารายชื่อผู้ป่วยก่อน');
    exit;
  end;
  try
    s := 'SELECT pb_cmp_cd, fn_doc_no, fn_doc_type FROM FNT_RECEPT_HEAD WHERE pb_cmp_cd='''+User.pb_cmp_cd
      +''' AND ip_an='''+cds_searchIP_AN.AsString+''' AND fn_doc_type=''002'' AND fn_pay_sts='''';';
    cds_temp.Data := cds_temp.DataRequest(S);
    if cds_temp.FieldByName('pb_cmp_cd').AsString='' then
    begin
      ShowMessage('ไม่มีเอกสาร');
      exit;
    end;
    while not cds_temp.Eof do
    begin
      str := ImageOPDURL.UrlReport+'name=FinanceIpd&param=pb_cmp_cd%3D'+
        User.pb_cmp_cd+'%26fn_doc_no%3D'+cds_temp.FieldByName('fn_doc_no').AsString+'%26fn_doc_type%3D'+cds_temp.FieldByName('fn_doc_type').AsString+'&export=PDF';
      OpenWebPage(str);
      cds_temp.Next;
    end;
  finally
    cds_temp.Close;
  end;
end;

procedure TFinIPDFra.getConnectStyle1(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
  var AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    //g_mainDBBandedTableView1Column2
    if VarToStr(ARecord.Values[btv_show_sts.Index])='N' then
      if VarToStr(ARecord.Values[g_mainDBBandedTableView1Column1.Index])<>'' then
        //if (ARecord.Values[btv_fn_pay.Index])>0 then
          //if (ARecord.Values[btv_fn_arrear_pay.Index])=0 then
          begin
            AStyle := cxClose;
          end;
  end;
end;

procedure TFinIPDFra.cb_statePropertiesChange(Sender: TObject);
begin
  if cb_state.ItemIndex=0 then
  begin
    de_dischardate.Enabled := true;
  end
  else
  begin
    de_dischardate.Enabled := false;
  end;
end;

procedure TFinIPDFra.at_payoutExecute(Sender: TObject);
var
  hn, hn_local, name, sname: string;
begin
  hn := '';
  hn_local := '';
  name := '';
  sname := '';
  if cds_search.Active then
  begin
    if not cds_search.IsEmpty then
    begin
      hn := cds_searchop_hn.AsString;
      hn_local := cds_searchOP_HN_LOCAL.AsString;
      name := cds_searchop_name.AsString;
      sname := cds_searchop_sname.AsString;
    end;
  end;
  ExecDepositPayout(hn,
      hn_local,
      name,
      sname);   
end;

procedure TFinIPDFra.b_scanerClick(Sender: TObject);
type
  TShowScan = function(MainApp:TApplication; fdm: TCustomRemoteServer; flang, fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, fhn ,fan ,fvt, fasgn : OleVariant ; fvtdate, fasgndate: TDate): OleVariant; StdCall;
var
  ShowScan : TShowScan;
  LibHandle: Thandle;
  dlldata: Olevariant;
begin
  if not cds_search.Active then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;
  if cds_search.IsEmpty then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;
  LibHandle := LoadLibrary(pchar(ExtractFilePath(ParamStr(0))+'bin\DocScan.DLL'));
  try
    if LibHandle = 0 then
       messagedlg('Unable to Load DocScan.DLL',mterror,[mbok],0);

    @ShowScan := GetProcAddress(LibHandle, 'ShowScan');
    if not (@ShowScan = nil) then
        dlldata := ShowScan(Application,
                            //dlluser.dll_RemoteServer,
                            dm_master.socket_conn,
                            olevariant(dm_master.siLangDispatcher1.ActiveLanguage),
                           //olevariant(dlluser.dll_user),
                            olevariant(''),
                           //olevariant(dlluser.dll_use_cmp_cd),
                            olevariant(user.pb_cmp_cd),
                           //olevariant(dlluser.dll_em_cmp_cd),
                            olevariant(''),
                           //olevariant(dlluser.dll_em_cd ),
                            olevariant(''),
                           //olevariant(dlluser.dll_dft_cmp_cd),
                            olevariant(''),
                           //olevariant(dlluser.dll_dft_dep_cd),
                            olevariant(''),
                           //olevariant(dlluser.dll_user_type),
                            olevariant(''),
                           //olevariant(opt_visit.FieldByName('OP_HN').value),
                            olevariant(cds_search.FieldByName('OP_HN').Value),
                           //olevariant(''),
                            olevariant(''),
                           //olevariant(opt_visit.FieldByName('OP_VT_NO').value),
                            olevariant('0'),
                           //olevariant(opt_visit.FieldByName('OP_ASGN_NO').value),
                            olevariant('0'),
                           //opt_visit.FieldByName('OP_VT_DATE').value,
                            0,
                           //opt_visit.FieldByName('OP_ASGN_DATE').value);
                            0);
  finally
    FreeLibrary(LibHandle);
  end;
end;

procedure TFinIPDFra.b_sendinvoidClick(Sender: TObject);
var
  params: TStringStream;
  s, d: string;
  ss: string;
  date: TDateTime;
begin
//

//  cds_update1.Close;
//  S := 'select pb_recept_time from ipt_visit where ip_an='+
//   QtdStr(cds_search.FieldByName('ip_an'), '')+
//   ' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
//  cds_update1.DataRequest(S);
//  ss := cds_update1.FieldByName('pb_recept_time').AsString;
//  if ss='' then
//  begin
//
//  end;

  //MessageDlg('เรียบร้อย', mtInformation, [mbOK], 0);
  if not cds_search.Active then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;
  if cds_search.IsEmpty then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;

  s := 'select pb_finnace_time from ipt_visit where ip_an='+
   QtdStr(cds_search.FieldByName('ip_an'), '')+
   ' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  cds_update1.Close;
  cds_update1.CommandText := s;
  cds_update1.Open;
  cds_update1.First;
  if trim(cds_update1.FieldByName('pb_finnace_time').AsString)<>'' then
  begin
    date := cds_update1.FieldByName('pb_finnace_time').AsDateTime;
    MessageDlg('ส่งไปแล้วเมื่อวันที่ '+DateTimeToStr(date), mtInformation, [mbOK], 0);
    exit;
  end;

  s := '{"companycode":"'+user.pb_cmp_cd+'", "admisionnumber":"'+cds_search.FieldByName('ip_an').AsString+'"}';
  params := TStringStream.Create(s, TEncoding.UTF8);
  try
    //params.Add('companycode='+user.pb_cmp_cd);
    //params.Add('admisionnumber='+cds_search.FieldByName('ip_an').AsString);
    try
      IdHTTP1.Request.Accept := 'application/json';
      IdHTTP1.Request.ContentType := 'application/json';
      s := IdHTTP1.Post('http://192.168.200.27:6016/api/linenotify', params);
      d := s;
      if s<>'{"result":true}' then
      begin
        ShowMessage('ส่งข้อความไม่ได้');
      end
      else
      begin
        ShowMessage('ส่งข้อความเรียบร้อยแล้ว');
      end;
      
    Except
      on E : Exception do
        ShowMessage(E.ClassName+' error raised, with message : '+E.Message);
    end;
  finally
    params.Free;
  end;
end;

procedure TFinIPDFra.b_arClick(Sender: TObject);
var
  s: string;
begin
  if not cds_search.Active then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;
  if cds_search.IsEmpty then
  begin
    MessageDlg('ต้องค้นหาข้อมูลก่อน', mtError, [mbOK], 0);
    exit;
  end;

  s := 'select ar_code from ipt_visit where ip_cmp_cd='''+user.pb_cmp_cd+
       ''' and ip_an='''+cds_search.FieldByName('ip_an').AsString+'''';
  cds_temp.CommandText := s;
  cds_temp.Open;
  ContractFrm := TContractFrm.Create(self);
  try
    ContractFrm.Str := cds_temp.FieldByName('ar_code').asstring;
    ContractFrm.ShowModal;
  finally
    cds_temp.Close;
    ContractFrm.Free;  
  end;
end;

end.
