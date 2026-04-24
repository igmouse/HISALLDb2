unit GetICD910Unit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, StdCtrls, Buttons, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxTreeView, cxPC, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxLookAndFeels, cxHint, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, dxNavBar, dxStatusBar,
  cxLookupEdit, cxDBLookupEdit, cxDBExtLookupComboBox, cxButtonEdit,
  DBClient, MConnect, SConnect, AppEvnts, CommonKHS, Grids, DBGrids,
  cxGroupBox, cxRadioGroup, Menus, cxLookAndFeelPainters, cxButtons, CommonDll,
  cxCurrencyEdit, ActnList, cxDBLookupComboBox, cxNavigator, cxDBNavigator,
  cxSplitter, DBActns, cxMemo, HisComboBox, siComp, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinsdxStatusBarPainter;

type
  TGetICD910Frm = class(TForm)
    cxPageControl1: TcxPageControl;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    e_hn: TcxTextEdit;
    e_ptname: TcxTextEdit;
    e_local_hn: TcxTextEdit;
    cxTabSheet1: TcxTabSheet;
    dxStatusBar1: TdxStatusBar;
    cds_icd10h: TClientDataSet;
    cds_icd9: TClientDataSet;
    ApplicationEvents1: TApplicationEvents;
    cxPageControl7: TcxPageControl;
    cxTabSheet6: TcxTabSheet;
    cxPageControl3: TcxPageControl;
    ts_icd10: TcxTabSheet;
    g_icd10_detail: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxPageControl6: TcxPageControl;
    ts_head: TcxTabSheet;
    Label4: TLabel;
    Label7: TLabel;
    ts_icd9: TcxTabSheet;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxPageControl4: TcxPageControl;
    ts_icd9s: TcxTabSheet;
    g_asgnDBTableView1: TcxGridDBTableView;
    g_asgnLevel1: TcxGridLevel;
    g_asgn: TcxGrid;
    g_asgnDBTableView1Column1: TcxGridDBColumn;
    g_asgnDBTableView1Column2: TcxGridDBColumn;
    cds_asgn: TClientDataSet;
    ds_asgn: TDataSource;
    cds_icd10d: TClientDataSet;
    ds_icd10h: TDataSource;
    ds_icd10d: TDataSource;
    Label75: TLabel;
    cxSplitter1: TcxSplitter;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    al_dataset: TActionList;
    ActionList2: TActionList;
    b_add3: TcxButton;
    b_edit3: TcxButton;
    b_cancel3: TcxButton;
    b_delete3: TcxButton;
    b_post3: TcxButton;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    Label9: TLabel;
    Label10: TLabel;
    de_icd9_date: TcxDBDateEdit;
    Label11: TLabel;
    ds_icd9: TDataSource;
    cds_asgn_icd9: TClientDataSet;
    ds_asgn_icd9: TDataSource;
    at_dataset_icd9: TActionList;
    DataSetInsert3: TDataSetInsert;
    DataSetDelete3: TDataSetDelete;
    DataSetEdit3: TDataSetEdit;
    DataSetPost3: TDataSetPost;
    DataSetCancel3: TDataSetCancel;
    mm_note: TcxDBMemo;
    Label12: TLabel;
    cxButton1: TcxButton;
    b_close: TcxButton;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    be_icd9_cd: THisDBButtonEdit;
    be_icd9_dr_cd: THisDBButtonEdit;
    Label13: TLabel;
    cxPageControl8: TcxPageControl;
    cxTabSheet3: TcxTabSheet;
    Label14: TLabel;
    e_an: TcxTextEdit;
    Label16: TLabel;
    siLang1: TsiLang;
    de_begindate: TcxDateEdit;
    Label15: TLabel;
    Label6: TLabel;
    Label5: TLabel;
    b_edit: TcxButton;
    b_add: TcxButton;
    b_del: TcxButton;
    b_saveall: TcxButton;
    b_post: TcxButton;
    b_cancel: TcxButton;
    b_close1: TcxButton;
    e_dr_des: TcxTextEdit;
    e_icd10_des: TcxTextEdit;
    be_lup_icd9_des: TcxTextEdit;
    be_lup_icd9_dr_des: TcxTextEdit;
    e_dpx_des: TcxTextEdit;
    g_asgnDBTableView1Column4: TcxGridDBColumn;
    g_asgnDBTableView1Column5: TcxGridDBColumn;
    Label17: TLabel;
    de_enddate: TcxDateEdit;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    cxDBDateEdit1: TcxDBDateEdit;
    HisDBButtonEdit1: THisDBButtonEdit;
    HisDBButtonEdit2: THisDBButtonEdit;
    HisDBButtonEdit3: THisDBButtonEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    DataSetInsert1: TDataSetInsert;
    DataSetDelete1: TDataSetDelete;
    DataSetEdit1: TDataSetEdit;
    DataSetPost1: TDataSetPost;
    DataSetCancel1: TDataSetCancel;
    procedure ApplicationEvents1Deactivate(Sender: TObject);
    procedure cds_asgnAfterScroll(DataSet: TDataSet);
    procedure de_trn_dateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure de_trn_dateEnter(Sender: TObject);
    procedure e_disease_desKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DataSetEdit1Execute(Sender: TObject);
    procedure DataSetInsert2Execute(Sender: TObject);
    procedure DataSetDelete2Execute(Sender: TObject);
    procedure DataSetEdit2Execute(Sender: TObject);
    procedure DataSetPost2Execute(Sender: TObject);
    procedure DataSetCancel2Execute(Sender: TObject);
    procedure b_saveallClick(Sender: TObject);
    procedure cds_icd10dBeforePost(DataSet: TDataSet);
    procedure cds_icd10hBeforePost(DataSet: TDataSet);
    procedure DataSetInsert3Execute(Sender: TObject);
    procedure DataSetDelete3Execute(Sender: TObject);
    procedure DataSetEdit3Execute(Sender: TObject);
    procedure DataSetPost3Execute(Sender: TObject);
    procedure DataSetCancel3Execute(Sender: TObject);
    procedure cds_icd9BeforePost(DataSet: TDataSet);
    procedure b_close1Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure b_closeClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure b_refreshClick(Sender: TObject);
    procedure e_local_hnKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure b_add1Click(Sender: TObject);
    procedure b_edit1Click(Sender: TObject);
    procedure de_trn_dateExit(Sender: TObject);
    procedure e_icd10_cdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_icd10_cdExit(Sender: TObject);
    procedure b_cancel1Click(Sender: TObject);
    procedure e_cuaseKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure b_addClick(Sender: TObject);
    procedure b_editClick(Sender: TObject);
    procedure b_cancelClick(Sender: TObject);
    procedure b_delClick(Sender: TObject);
    procedure b_postClick(Sender: TObject);
    procedure e_trn_dateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure g_asgnDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure DataSetInsert1Execute(Sender: TObject);
    procedure DataSetCancel1Execute(Sender: TObject);
    procedure cxDBDateEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure HisDBButtonEdit2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxDBTextEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    FHN: String;
    cmd_icd10: string;
    cmd_icd9: string;
    FVT_DATE, FASGN_DATE: TDateTime;
    FVT_NO, FASGN_NO: integer;
    //h, d1, d2: TClientDataSet;
    op_hn : string;
    op_vt_date, op_asgn_date: TDateTime;
    op_vt_no, op_asgn_no: integer;

    procedure GetDataSetButton(DS: TDataSource);
    procedure SaveICD10;
    procedure SaveICD9;
    procedure DoSaveICD10;
    procedure DoSaveICD9;
    function AClose: boolean;
    procedure UpdateButton(Sender: TObject);// override;
    procedure UpdateButtonA(Sender: TObject);// override;
    procedure UpdateButtonB(Sender: TObject);
    procedure Loadlookup;
    procedure LoadDetail;
    procedure Init;
    procedure Final;
    procedure EnableEdit;
    procedure DisableEdit;
    procedure Search;
  end;


function GetICD910Exec: boolean;

implementation

uses Types, dmMasterUnit;

{$R *.dfm}

function GetICD910Exec: boolean; 
var
  GetICD910Frm: TGetICD910Frm;
begin
  //Application := ICD10.MISC.App;
  GetICD910Frm := TGetICD910Frm.Create(Application);
  with GetICD910Frm do
  begin
    try
      de_begindate.Date := now;
      de_enddate.Date := now;
      DisableControl(ts_head, 0);
      DisableControl(cxTabSheet3, 0);
      //ICD10.MISC.
      {cds_lookup_icd10.RemoteServer := ICD10.MISC.RemoteServer;
      cds_lookup_icd10.ProviderName := 'dsp_cmd';
      cds_lookup_icd9.RemoteServer := ICD10.MISC.RemoteServer;
      cds_lookup_icd9.ProviderName := 'dsp_cmd';
      cds_lookup_dr.RemoteServer := ICD10.MISC.RemoteServer;
      cds_lookup_dr.ProviderName := 'dsp_cmd';
      cds_lookup_disease.RemoteServer := ICD10.MISC.RemoteServer;
      cds_lookup_disease.ProviderName := 'dsp_cmd';
      cds_asgn_icd9.RemoteServer := ICD10.MISC.RemoteServer;
      cds_asgn_icd9.ProviderName := 'dsp_nest';
      cds_asgn.RemoteServer := ICD10.MISC.RemoteServer;
      cds_asgn.ProviderName := 'dsp_nest';
      user := ICD10.User;
      e_vt_no.Value := ICD10.VT.vt_no;
      FHN := StrPas(ICD10.Genaral.HN);
      FVT_DATE := ICD10.VT.vt_date;
      FVT_NO := ICD10.VT.vt_no;

      FASGN_NO := 0;
      if ICD10.VT.vt_no>0 then
      begin
        FASGN_NO   := ICD10.VT.asgn_no;
        FASGN_DATE := ICD10.VT.asgn_date;
      end;

      if ICD10.MISC.LangDispatcher<>nil then
      begin
        siLang1.ActiveLanguage := ICD10.MISC.LangDispatcher.ActiveLanguage;
      end;
      GetICD910Frm.e_vt_date.Text := FormatDateTime('dd/mm/yyyy', ICD10.VT.vt_date);
      GetICD910Frm.e_hn.Text := StrPas(ICD10.Genaral.HN);
      GetICD910Frm.e_local_hn.Text := StrPas(ICD10.Genaral.LocalHN);
      GetICD910Frm.e_ptname.Text := StrPas(ICD10.Genaral.PTNAME);
      GetICD910Frm.e_an.Text := StrPas(ICD10.Genaral.AN);

      Init;
      {if ICD10.MISC.LookAndFeelController<>nil then
      begin
        cxLookAndFeelController1.Kind := ICD10.MISC.LookAndFeelController.Kind;
      end;}


      GetICD910Frm.ShowModal;
    finally
      //Final;
      GetICD910Frm.Free;
    end;
  end;
end;

procedure TGetICD910Frm.Final;
begin
  {cds_lookup_icd10.RemoteServer := nil;
  cds_lookup_icd9.RemoteServer := nil;
  cds_lookup_dr.RemoteServer := nil;
  cds_lookup_disease.RemoteServer := nil;
  cds_asgn_icd9.RemoteServer := nil;
  cds_asgn.RemoteServer := nil;
  cds_asgn.Close;
  cds_asgn_icd9.Close;
  cds_lookup_icd10.Close;
  cds_lookup_dr.Close;
  cds_lookup_disease.Close;
  cds_lookup_icd9.Close;}
  //cds_update.RemoteServer := nil;
  //cds_update.ProviderName := '';
  //cds_update.Close;
  //LookupFrm.Free;
end;

procedure TGetICD910Frm.Init;
var
  i: integer;
  S: string;
begin
  //LookupFrm := TLookupFrm.Create(Application);
  
  //DisableControl(ts_head);
  //DisableControl(ts_detail);
  //DisableControl(ts_icd9s);
  //LoadDetail;
  //Loadlookup;
end;

procedure TGetICD910Frm.ApplicationEvents1Deactivate(Sender: TObject);
begin
  //LookupFrm.Hide;
end;

procedure TGetICD910Frm.cds_asgnAfterScroll(DataSet: TDataSet);
begin
  //if cds_asgn_icd9.Active then
    //cds_asgn_icd9.Locate('op_asgn_no', cds_asgn.fieldbyname('op_asgn_no').AsString, [loCaseInsensitive]);
  //LoadDetail;
    
end;

procedure TGetICD910Frm.DisableEdit;
begin
  {be_dpx_cd.Enabled := false;
  be_dr_cd.Enabled := false;
  //SetDisable(cxGridDBTableView1);
  be_icd10_cd.Enabled := false;
  //bc_icd10.Enabled := false;}
end;

procedure TGetICD910Frm.EnableEdit;
begin

end;

procedure TGetICD910Frm.Loadlookup;
begin
  // Debug
  //cxGridDBTableView1.DataController.CreateAllItems;
  {cds_lookup_icd9.Data := cds_lookup_icd10.DataRequest('select pb_icd9_cd, pb_icd9_des from pbm_icd9 ');

  cds_lookup_icd10.Data := cds_lookup_icd10.DataRequest('select pb_icd10_cd, pb_icd10_des from pbm_icd10 ');

  cds_lookup_dr.Data := cds_lookup_dr.DataRequest('select em_cd, (pb_pfx_des||'' ''||em_name||'' ''||em_sname) as dr_name from emm_employee where em_type=''D'' and em_cmp_cd='+QtdStr(user.pb_cmp, ' '));

  cds_lookup_disease.Data := cds_lookup_disease.DataRequest('select pb_rec_cd, pb_rec_des from pbm_record_status where pb_rec_type=''DISEASE'' order by pb_type');
  SetDisable(cxGridDBTableView1);}
end;

procedure TGetICD910Frm.LoadDetail;
begin
  cds_icd10h.CommandText := '"select * '+
       'from pbt_ICD10H '+
       'where op_hn='+
       QtdStr(cds_asgn.FieldByName('op_hn'), '')+' and op_vt_date='+
       QtdBDMY_WO_TIME(cds_asgn.FieldByName('op_vt_date'), ' and op_vt_no=')+
       QtdStr(cds_asgn.FieldByName('op_vt_no'),' and op_asgn_no=')+
       QtdStr(cds_asgn.FieldByName('op_asgn_no'),' and op_asgn_date=')+
       QtdStr(cds_asgn.FieldByName('op_asgn_date'), ' and pb_cmp_cd=')+
       QtdStr(user.pb_cmp_cd, ' ";');
  cds_icd10h.CommandText := cds_icd10h.CommandText+'"select * '+
       'from pbt_ICD10D '+
       'where op_vt_date=:op_vt_date and op_vt_no=:op_vt_no and op_asgn_date=:op_asgn_date and '+
       'op_asgn_no=:op_asgn_no and op_hn=:op_hn and pb_cmp_cd=:pb_cmp_cd"';
  cds_icd10h.Data := cds_icd10h.DataRequest(cds_icd10h.CommandText);
  cds_icd10d.DataSetField := TDataSetField(cds_icd10h.Fields[cds_icd10h.FieldCount-1]);
end;

procedure TGetICD910Frm.de_trn_dateKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(Handle, Key, Shift);
end;

procedure TGetICD910Frm.de_trn_dateEnter(Sender: TObject);
begin
  //dbn_control.DataSource := TcxDBTextEdit(Sender).DataBinding.DataSource;
  //GetDataSetButton(ds_icd10h);
end;

procedure TGetICD910Frm.e_disease_desKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift) then
      begin
        if key=vk_return then
        begin
          cds_icd10d.Post;
          cds_icd10d.Insert;
        end;
      end;
end;

procedure TGetICD910Frm.GetDataSetButton(DS: TDataSource);
begin
  DataSetInsert1.DataSource := DS;
  DataSetDelete1.DataSource := DS;
  DataSetEdit1.DataSource := DS;
  DataSetPost1.DataSource := DS;
  DataSetCancel1.DataSource := DS;
  UpdateButtonA(DS);
end;

procedure TGetICD910Frm.DataSetEdit1Execute(Sender: TObject);
begin
  //b_add.Enabled := false;
  //b_edit.Enabled := false;
  //b_cancel.Enabled := true;
  //b_del.Enabled := false;
  //b_post.Enabled := true;
  Inherited;
  //cds_icd10d.Edit;
  EnableControl(cxTabSheet3, 0);
  //cds_icd10d.Edit;
  //e_icd10_cd_d.SetFocus;
end;

procedure TGetICD910Frm.UpdateButton(Sender: TObject);
begin
  {DataSetInsert1.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetDelete1.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetEdit1.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetPost1.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetCancel1.UpdateTarget(TDataSetAction(Sender).DataSource);}
end;

procedure TGetICD910Frm.UpdateButtonA(Sender: TObject);
begin
  {DataSetInsert2.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetDelete2.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetEdit2.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetPost2.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetCancel2.UpdateTarget(TDataSetAction(Sender).DataSource);}
end;


procedure TGetICD910Frm.DataSetInsert2Execute(Sender: TObject);
begin
  {EnableControl(ts_head);
  DisableControl(ts_detail);
  TDataSetAction(Sender).ExecuteTarget(TDataSetAction(Sender).DataSource);
  UpdateButtonA(Sender);
  de_trn_date.SetFocus;}
end;

procedure TGetICD910Frm.DataSetDelete2Execute(Sender: TObject);
begin
  {if not cds_icd10d.IsEmpty then
  begin
    if MessageDlg('คุณต้องการลบทั้งหมดเหรอไม่?', mtConfirmation, [mbYes,mbNo], 0)=mrNo then
      exit;
    while cds_icd10d.RecordCount>0 do
    begin
      cds_icd10d.Delete;
    end;
  end;
  TDataSetAction(Sender).ExecuteTarget(TDataSetAction(Sender).DataSource);
  UpdateButtonA(Sender);}
end;

procedure TGetICD910Frm.DataSetEdit2Execute(Sender: TObject);
begin
  //de_trn_date.Date := cds_asgn.FieldByName('OP_VT_DATE').AsDateTime;
  {if e_trn_date.Text<>'' then
  begin
    MessageDlg('ICD10 ถูกเพิ่มใว้เรียบร้อยแล้ว', mtWarning, [mbOK], 0);
    exit;
  end;

  {cds_icd10h.Insert;
  cds_icd10h.FieldByName('TRN_DATE').AsDateTime := cds_asgn.FieldByName('OP_VT_DATE').AsDateTime;
  cds_icd10h.FieldByName('OP_VT_DATE').AsDateTime := cds_asgn.FieldByName('OP_VT_DATE').AsDateTime;
  cds_icd10h.FieldByName('OP_VT_NO').AsInteger := cds_asgn.FieldByName('OP_VT_NO').AsInteger;
  cds_icd10h.FieldByName('OP_ASGN_DATE').AsDateTime := cds_asgn.FieldByName('OP_ASGN_DATE').AsDateTime;
  cds_icd10h.FieldByName('OP_ASGN_NO').AsInteger := cds_asgn.FieldByName('OP_ASGN_NO').AsInteger;
  cds_icd10h.FieldByName('DR_CD').AsString := cds_asgn.FieldByName('OP_VT_DATE').AsString;
  cds_icd10h.FieldByName('PB_USER_CREATE').AsString := User.pb_user;
  cds_icd10h.FieldByName('PB_USER_LAST').AsString := User.pb_user;
  cds_icd10h.FieldByName('PB_USER_NOW').AsString := User.pb_user;
  }
  {EnableControl(ts_head);
  DisableControl(ts_detail);
  TDataSetAction(Sender).ExecuteTarget(TDataSetAction(Sender).DataSource);
  UpdateButtonA(Sender);
  if cds_icd10h.FieldByName('dr_cd').AsString='' then
  begin
    cds_icd10h.FieldByName('dr_cd').AsString := cds_asgn.fieldbyname('dr_cd').AsString;
  end;}
end;

procedure TGetICD910Frm.DataSetPost2Execute(Sender: TObject);
begin
  {try
    if cds_icd10h.FieldByName('trn_date').IsNull then
    begin
      MessageDlg('ต้องป้อนข้อมูลของ "วันที่" ก่อน ', mtError, [mbOK], 0);
      de_trn_date.SetFocus;
      exit;
    end;

    if cds_icd10h.FieldByName('pb_icd10_cd').AsString='' then
    begin
      MessageDlg('ต้องป้อนข้อมูลของ "รหัสโรคหลัก" ก่อน ', mtError, [mbOK], 0);
      be_dpx_cd.SetFocus;
      exit;
    end;

    if cds_icd10h.FieldByName('dr_cd').AsString='' then
    begin
      MessageDlg('ต้องป้อนข้อมูลของ "แพทย์ผู้รักษา" ก่อน ', mtError, [mbOK], 0);
      be_dr_cd.SetFocus;
      exit;
    end;

    TDataSetAction(Sender).ExecuteTarget(TDataSetAction(Sender).DataSource);
    UpdateButtonA(Sender);
    DisableControl(ts_head);
    DisableControl(ts_detail);
    b_add.SetFocus;
  except
  end;}
end;

procedure TGetICD910Frm.DataSetCancel2Execute(Sender: TObject);
begin
  
  {DisableControl(ts_head);
  DisableControl(ts_detail);
  TDataSetAction(Sender).ExecuteTarget(TDataSetAction(Sender).DataSource);
  UpdateButtonA(Sender);}
end;

procedure TGetICD910Frm.b_saveallClick(Sender: TObject);
begin
  SaveICD10;
end;

procedure TGetICD910Frm.cds_icd10dBeforePost(DataSet: TDataSet);
begin
  case DataSet.State of
    dsEdit: begin
              DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_NOW').AsString;
              DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user_cd;
            end;
    dsInsert:
            begin
              //DataSet.fieldbyname('IDX_ICD10D').AsInteger := 0;
              DataSet.fieldbyname('PB_USER_CREATE').AsString  := user.pb_user_cd;
              DataSet.FieldByName('pb_user_last').AsString := user.pb_user_cd;
              DataSet.FieldByName('pb_user_now').AsString := user.pb_user_cd;
              //DataSet.FieldByName('idx_icd10d').AsInteger := 0;
              //DataSet.FieldByName('pb_cmp_cd').AsString := user.pb_cmp;
            end;
  end;
end;

procedure TGetICD910Frm.cds_icd10hBeforePost(DataSet: TDataSet);
begin
  case DataSet.State of
    dsEdit: begin
              //DataSet.FieldByName('trn_date').AsDateTime := e_trn_date.Date;
              //DataSet.FieldByName('dr_cd').AsString := e_dr_cd.Text;
              //DataSet.FieldByName('pb_icd10_cd').AsString := e_icd10_cd.Text;
              DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_NOW').AsString;
              DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user_cd;
            end;
    dsInsert:
            begin
              DataSet.fieldbyname('PB_USER_CREATE').AsString  := user.pb_user_cd;
              DataSet.FieldByName('pb_user_last').AsString := user.pb_user_cd;
              DataSet.FieldByName('pb_user_now').AsString := user.pb_user_cd;
              //DataSet.FieldByName('pb_cmp_cd').AsString := cds_asgn.FieldByName('pb_cmp_cd').AsString;
              //DataSet.FieldByName('op_vt_date').AsDateTime := cds_asgn.FieldByName('op_vt_date').AsDateTime;
              //DataSet.FieldByName('op_vt_no').AsInteger := cds_asgn.FieldByName('op_vt_no').AsInteger;
              //DataSet.FieldByName('op_asgn_date').AsDateTime := cds_asgn.FieldByName('op_asgn_date').AsDateTime;
              //DataSet.FieldByName('op_asgn_no').AsInteger := cds_asgn.FieldByName('op_asgn_no').AsInteger;
              //DataSet.FieldByName('op_hn').AsString := cds_asgn.FieldByName('op_hn').AsString;

              {DataSet.FieldByName('trn_date').AsDateTime := e_trn_date.Date;
              DataSet.FieldByName('dr_cd').AsString := e_dr_cd.Text;
              DataSet.FieldByName('pb_icd10_cd').AsString := e_icd10_cd.Text;}
            end;
  end;
end;

procedure TGetICD910Frm.DataSetInsert3Execute(Sender: TObject);
begin
  {EnableControl(ts_icd9s);
  TDataSetAction(Sender).ExecuteTarget(TDataSetAction(Sender).DataSource);
  UpdateButtonB(Sender);
  de_icd9_date.SetFocus;}
end;

procedure TGetICD910Frm.UpdateButtonB(Sender: TObject);
begin
  {DataSetInsert3.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetDelete3.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetEdit3.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetPost3.UpdateTarget(TDataSetAction(Sender).DataSource);
  DataSetCancel3.UpdateTarget(TDataSetAction(Sender).DataSource);}
end;

procedure TGetICD910Frm.DataSetDelete3Execute(Sender: TObject);
begin
  {if MessageDlg('คุณต้องการลบข้อมูลชุดนี้หรือไม่?', mtWarning, [mbYes,mbNo], 0)=mrNo then
    exit;
  TDataSetAction(Sender).ExecuteTarget(TDataSetAction(Sender).DataSource);
  UpdateButtonB(Sender);}
end;

procedure TGetICD910Frm.DataSetEdit3Execute(Sender: TObject);
begin
  {EnableControl(ts_icd9s);
  TDataSetAction(Sender).ExecuteTarget(TDataSetAction(Sender).DataSource);
  UpdateButtonB(Sender);
  if cds_icd9.FieldByName('dr_cd').AsString='' then
  begin
    cds_icd9.FieldByName('dr_cd').AsString := cds_asgn_icd9.fieldbyname('dr_cd').AsString;
  end;
  }
end;

procedure TGetICD910Frm.DataSetPost3Execute(Sender: TObject);
begin
  {  try
    if cds_icd9.FieldByName('trn_date').IsNull then
    begin
      MessageDlg('ต้องป้อนข้อมูลของ "วันที่" ก่อน ', mtError, [mbOK], 0);
      de_icd9_date.SetFocus;
      exit;
    end;

    if cds_icd9.FieldByName('PB_ICD9_CD').AsString='' then
    begin
      MessageDlg('ต้องป้อนข้อมูลของ "รหัสการรักษา" ก่อน ', mtError, [mbOK], 0);
      be_icd9_cd.SetFocus;
      exit;
    end;

    if cds_icd9.FieldByName('DR_CD').AsString='' then
    begin
      MessageDlg('ต้องป้อนข้อมูลของ "แพทย์ผู้รักษา" ก่อน ', mtError, [mbOK], 0);
      be_icd9_dr_cd.SetFocus;
      exit;
    end;

    TDataSetAction(Sender).ExecuteTarget(TDataSetAction(Sender).DataSource);
    UpdateButtonB(Sender);
    DisableControl(ts_icd9s);
    b_add3.SetFocus;
  except
  end;
 }
end;

procedure TGetICD910Frm.DataSetCancel3Execute(Sender: TObject);
begin
 { DisableControl(ts_icd9s);
  TDataSetAction(Sender).ExecuteTarget(TDataSetAction(Sender).DataSource);
  UpdateButtonB(Sender);}
end;

procedure TGetICD910Frm.cds_icd9BeforePost(DataSet: TDataSet);
begin
 { case DataSet.State of
    dsEdit: begin
              DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_NOW').AsString;
              DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user;
            end;
    dsInsert:
            begin

              DataSet.fieldbyname('pb_cmp_cd').AsString := user.pb_cmp;
              DataSet.fieldbyname('op_hn').AsString := e_hn.Text;
              DataSet.fieldbyname('OP_VT_NO').AsString := cds_asgn_icd9.fieldbyname('OP_VT_NO').AsString;
              DataSet.fieldbyname('OP_VT_DATE').AsString := cds_asgn_icd9.fieldbyname('OP_VT_DATE').AsString;
              DataSet.fieldbyname('OP_ASGN_NO').AsString := cds_asgn_icd9.fieldbyname('OP_ASGN_NO').AsString;
              DataSet.fieldbyname('OP_ASGN_DATE').AsString := cds_asgn_icd9.fieldbyname('OP_ASGN_DATE').AsString;

              DataSet.fieldbyname('PB_USER_CREATE').AsString  := user.pb_user;
              DataSet.FieldByName('pb_user_last').AsString := user.pb_user;
              DataSet.FieldByName('pb_user_now').AsString := user.pb_user;
              //DataSet.FieldByName('idx_icd9').AsInteger := 0;

            end;
  end;}
end;

procedure TGetICD910Frm.b_close1Click(Sender: TObject);
begin
  Close;
end;

function TGetICD910Frm.AClose: boolean;
var
  R: word;
begin
 { result := true;
  if (cds_asgn.ChangeCount>0) or (cds_asgn_icd9.ChangeCount>0) then
  begin
    R := MessageDlg('ฐานข้อมูลมีการเปลียนแปลงต้องการ บันทึกหรือไม่?', mtInformation, [mbYes, mbNo, mbCancel], 0);
    case R of
      mrno:  begin
               //result := true;
               close;{ModalResult := mrOk;
             end;
      mryes: begin
               if cds_asgn.ChangeCount>0 then
               begin
                 DoSaveICD10;
               end;
               if cds_asgn_icd9.ChangeCount>0 then
               begin
                 DoSaveICD9;
               end;
               //ModalResult := mrOk;
               //result := true;
               close;
             end;
      mrcancel: result := false;
    end;
  end;                                    }
end;

procedure TGetICD910Frm.DoSaveICD10;
var
  h, d1, d2, cds_update: TClientDataSet;
  hn, asgn_no, asgn_date, vt_no, vt_date, update, cmp_cd: string;
  i: integer;

  procedure detail2;
  begin
    while not d2.Eof do
    begin
      case d2.UpdateStatus of
        usUnmodified: begin
                        i := d2.FieldByName('idx_icd10d').AsInteger;
                        //cmp_cd :=  d2.FieldByName('PB_CMP_CD').AsString;
                        d2.Next;
                        update := 'update pbt_icd10d set '+SQLUpdate(d2.fieldbyname('pb_icd10_cd'))+
                                  SQLUpdate(d2.fieldbyname('PB_ICD10_DISEASE'));
                        update := CutOffQtdStr(update)+ ' where idx_icd10d='+
                                  QtdStr(i, ' ');
                        cds_update.CommandText := update;
                        cds_update.Execute;
                      end;
        usInserted  : begin
                        update := 'insert into pbt_icd10d (PB_ICD10_CD, PB_CMP_CD, PB_ICD10_DISEASE, PB_USER_CREATE, '+
                                  'PB_USER_LAST, PB_USER_NOW, OP_HN, OP_ASGN_DATE, OP_ASGN_NO, OP_VT_DATE, OP_VT_NO) '+
                                  'values('+QtdStr(d2.FieldByName('PB_ICD10_CD'))+
                                  QtdStr(d2.FieldByName('PB_CMP_CD'))+
                                  QtdStr(d2.FieldByName('PB_ICD10_DISEASE'))+
                                  QtdStr(d2.FieldByName('PB_USER_CREATE'))+
                                  QtdStr(d2.FieldByName('PB_USER_LAST'))+
                                  QtdStr(d2.FieldByName('PB_USER_NOW'))+
                                  QtdStr(d2.FieldByName('OP_HN'))+
                                  QtdBDMY_WO_TIME(d2.FieldByName('OP_ASGN_DATE'))+
                                  QtdStr(d2.FieldByName('OP_ASGN_NO'))+
                                  QtdBDMY_WO_TIME(d2.FieldByName('OP_VT_DATE'))+
                                  QtdStr(d2.FieldByName('OP_VT_NO'), ')');
                        cds_update.CommandText := update;
                        cds_update.Execute;
                      end;
        usDeleted	  : begin
                        update := 'delete from pbt_icd10d where IDX_ICD10D='+QtdStr(d2.FieldByName('IDX_ICD10D'), '');
                        cds_update.CommandText := update;
                        cds_update.Execute;
                      end;
      end;
      d2.Next;
    end;
  end;

  procedure Detail1;
  begin
    while not d1.Eof do
    begin
      case d1.UpdateStatus of
        usUnmodified: begin
                        hn := d1.FieldByName('op_hn').AsString;
                        asgn_no := d1.FieldByName('op_asgn_no').AsString;
                        asgn_date := formatdatetime('yyyy-mm-dd 00:00:00', d1.FieldByName('op_asgn_date').AsDateTime);
                        vt_no := d1.FieldByName('op_vt_no').AsString;
                        vt_date := formatdatetime('yyyy-mm-dd 00:00:00', d1.FieldByName('op_vt_date').AsDateTime);
                        d1.Next;
                        if d1.UpdateStatus<>usUnmodified then
                        begin
                          update := 'update pbt_icd10h set '+//+SQLUpdate(d1.fieldbyname('pb_cmp_cd'))+
                                    {SQLUpdate(d1.fieldbyname('op_vt_no'))+
                                    SQLUpdate(d1.fieldbyname('op_vt_date'))+
                                    SQLUpdate(d1.fieldbyname('ip_an'))+}
                                    SQLUpdate(d1.fieldbyname('trn_date'))+
                                    SQLUpdate(d1.fieldbyname('pb_icd10_cd'))+
                                    SQLUpdate(d1.fieldbyname('dr_cd'))+
                                    SQLUpdate(d1.fieldbyname('pb_user_create'))+
                                    SQLUpdate(d1.fieldbyname('pb_user_last'))+
                                    SQLUpdate(d1.fieldbyname('pb_user_now'), '', ' ');
                          update := CutOffQtdStr(update)+ ' where op_hn='+
                                    QtdStr(hn, ' and op_vt_no=')+
                                    vt_no+' and op_vt_date='+
                                    QtdStr(vt_date, ' and op_asgn_no=')+
                                    asgn_no+ ' and op_asgn_date='+
                                    QtdStr(asgn_date, ' ');
                          cds_update.CommandText := update;
                          cds_update.Execute;
                        end;
                        detail2;
                      end;
        usInserted	: begin
                        update := 'insert into pbt_icd10h (OP_HN, OP_ASGN_DATE, OP_ASGN_NO, '+
                                  'PB_CMP_CD, OP_VT_DATE, OP_VT_NO, '+
                                  'IP_AN, TRN_DATE, PB_ICD10_CD, '+
                                  'DR_CD, PB_USER_CREATE, PB_USER_LAST,'+
                                  'PB_USER_NOW)'+
                                  'values('+
                                  QtdStr(d1.FieldByName('OP_HN'))+
                                  QtdBDMY_WO_TIME(d1.FieldByName('OP_ASGN_DATE'))+
                                  QtdStr(d1.FieldByName('OP_ASGN_NO'))+

                                  QtdStr(d1.FieldByName('PB_CMP_CD'))+
                                  QtdBDMY_WO_TIME(d1.FieldByName('OP_VT_DATE'))+
                                  QtdStr(d1.FieldByName('OP_VT_NO'))+

                                  //QtdStr(d1.FieldByName('IP_AN'))+
                                  QtdStr(e_an.Text)+
                                  QtdStr(d1.FieldByName('TRN_DATE'))+
                                  QtdStr(d1.FieldByName('PB_ICD10_CD'))+

                                  QtdStr(d1.FieldByName('DR_CD'))+
                                  QtdStr(d1.FieldByName('PB_USER_CREATE'))+
                                  QtdStr(d1.FieldByName('PB_USER_LAST'))+
                                  
                                  QtdStr(d1.FieldByName('PB_USER_NOW'), ')');
                        cds_update.CommandText := update;
                        cds_update.Execute;
                        detail2;
                      end;
        usDeleted	  : begin
                        update := 'delete from pbt_icd10h where OP_HN='+
                                  QtdStr(d1.FieldByName('OP_HN'), ' and OP_ASGN_DATE=')+
                                  QtdStr(d1.FieldByName('OP_ASGN_DATE'), ' and OP_ASGN_NO=')+
                                  QtdStr(d1.FieldByName('OP_ASGN_NO'), ' ');
                        cds_update.CommandText := update;
                        cds_update.Execute;
                      end;
      end;
      d1.Next;
    end;
  end;
begin
  cds_update := TClientDataSet.Create(application);
  cds_update.RemoteServer := cds_asgn.RemoteServer;
  cds_update.ProviderName := 'dsp_cmd';

  //h := TClientDataSet.Create(Application);
  d1 := TClientDataSet.Create(Application);
  d2 := TClientDataSet.Create(Application);
  try
    d1.Data := cds_icd10h.Delta;
    d2.DataSetField := TDataSetField(d1.Fields[d1.FieldCount-1]);
    Detail1;
    //d2.DataSetField := TDataSetField(d1.Fields[d1.FieldCount-1]);
    //h.First;
    //DataSource2.DataSet := d2;
    {while not h.Eof do
    begin
      case h.UpdateStatus of
        usUnmodified: begin
                        Detail1;
                      end;
      end;
      h.Next;
    end;}
  finally
    //h.EmptyDataSet;
    d2.Free;
    d1.Free;
    //h.Free;
    cds_update.Free;
    LoadDetail;
    MessageDlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
  end;
end;

procedure TGetICD910Frm.DoSaveICD9;
var
  h, d1, cds_update: TClientDataSet;
  //hn, asgn_no, asgn_date,
  update: string;
  i: integer;

  procedure detail1;
  begin
    while not d1.Eof do
    begin
      case d1.UpdateStatus of
        usUnmodified: begin
                        i := d1.FieldByName('idx_icd9').AsInteger;
                        d1.Next;
                        update := 'update pbt_icd9 set '+SQLUpdate(d1.fieldbyname('pb_icd9_cd'))+
                                  SQLUpdate(d1.fieldbyname('dr_cd'))+SQLUpdate(d1.fieldbyname('PB_ICD9_MEMO'));
                        update := CutOffQtdStr(update)+ ' where idx_icd9='+
                                  QtdStr(i, ' ');
                        cds_update.CommandText := update;
                        cds_update.Execute;
                      end;
        usInserted  : begin
                        update := 'insert into pbt_icd9 (PB_ICD9_CD, IP_AN, PB_USER_CREATE, '+
                                  'PB_USER_LAST, PB_USER_NOW, OP_HN, '+
                                  'OP_ASGN_DATE, OP_ASGN_NO, pb_cmp_cd, '+
                                  'dr_cd, trn_date, PB_ICD9_MEMO, '+
                                  'op_vt_date, op_vt_no, PB_ICD9_STS) '+
                                  'values('+
                                  QtdStr(d1.FieldByName('PB_ICD9_CD'))+
                                  //QtdStr(d1.FieldByName('IP_AN'))+
                                  QtdStr(e_an.Text)+
                                  QtdStr(d1.FieldByName('PB_USER_CREATE'))+
                                  
                                  QtdStr(d1.FieldByName('PB_USER_LAST'))+
                                  QtdStr(d1.FieldByName('PB_USER_NOW'))+
                                  QtdStr(d1.FieldByName('OP_HN'))+

                                  QtdStr(d1.FieldByName('OP_ASGN_DATE'))+
                                  QtdStr(d1.FieldByName('OP_ASGN_NO'))+
                                  QtdStr(d1.FieldByName('pb_cmp_cd'))+

                                  QtdStr(d1.FieldByName('dr_cd'))+
                                  QtdStr(d1.FieldByName('trn_date'))+
                                  QtdStr(d1.FieldByName('PB_ICD9_MEMO'))+

                                  QtdBDMY(FVT_DATE)+
                                  QtdStr(FVT_NO)+
                                  QtdStr(d1.FieldByName('PB_ICD9_STS'), ')');
                        cds_update.CommandText := update;
                        cds_update.Execute;
                      end;
        usDeleted	  : begin
                        update := 'delete from pbt_icd9 where IDX_ICD9='+QtdStr(d1.FieldByName('IDX_ICD9'), '');
                        cds_update.CommandText := update;
                        cds_update.Execute;
                      end;
      end;
      d1.Next;
    end;
  end;

begin
  cds_update := TClientDataSet.Create(application);
  cds_update.RemoteServer := cds_asgn_icd9.RemoteServer;
  cds_update.ProviderName := 'dsp_cmd';

  h := TClientDataSet.Create(Application);
  d1 := TClientDataSet.Create(Application);
  try
    h.Data := cds_asgn_icd9.Delta;
    d1.DataSetField := TDataSetField(h.Fields[h.FieldCount-1]);
    h.First;
    //DataSource2.DataSet := d2;
    while not h.Eof do
    begin
      case h.UpdateStatus of
        usUnmodified: begin
                        Detail1;
                      end;
      end;
      h.Next;
    end;
  finally
    //h.EmptyDataSet;
    d1.Free;
    h.Free;
    cds_update.Free;
    LoadDetail;
    MessageDlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
  end;
end;

procedure TGetICD910Frm.SaveICD10;
begin
  if cds_icd10h.ChangeCount=0 then
  begin
    MessageDlg('รหัสโรคไม่มีการเปลียนแปลง!', mtInformation, [mbOK], 0);
    exit;
  end;
  DoSaveICD10;
end;

procedure TGetICD910Frm.SaveICD9;
begin
  if cds_asgn_icd9.ChangeCount=0 then
  begin
    MessageDlg('รหัสหัตถการไม่มีการเปลียนแปลง!', mtInformation, [mbOK], 0);
    exit;
  end;
  DoSaveICD9;
end;

procedure TGetICD910Frm.cxButton1Click(Sender: TObject);
begin
  SaveICD9;
end;

procedure TGetICD910Frm.b_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGetICD910Frm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := AClose;
end;

procedure TGetICD910Frm.b_refreshClick(Sender: TObject);
begin
  Loadlookup;
end;

procedure TGetICD910Frm.e_local_hnKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift) then
      begin
        if key=vk_return then
        begin
          Search;
        end;
      end;
end;

procedure TGetICD910Frm.Search;
var
  Str: string;
  D1, D2: TDateTime;
  M: Word;
  Year, Month, Day: Word;
begin
  if trim(de_begindate.Text)='' then
  begin
    exit;
  end;

  if trim(de_enddate.Text)='' then
  begin
    exit;
  end;

  if trim(e_local_hn.Text)<>'' then
  begin
    Str := 'select a.pb_cmp_cd, a.op_hn, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, '+
           'c.op_hn_local, a.dr_cd, a.dr_cmp_cd, '+
           'a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date '+
           'from opt_assign a '+
           'left join opm_pt b on(b.op_hn=a.op_hn) '+
           'left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd) '+
           'where a.op_hn_local='''+
           e_local_hn.Text+
           ''' and a.op_vt_date between '+
           QtdBDMY_WO_TIME(de_begindate.Date, ' and ')+
           QtdBDMY_WO_TIME(de_enddate.Date, ' order by a.op_vt_date, a.op_vt_no, a.op_hn');
    cds_asgn.Data := cds_asgn.DataRequest(Str);
    exit;
  end;

  if trim(e_hn.Text)<>'' then
  begin  
    Str := 'select a.pb_cmp_cd, a.op_hn, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, '+
           'c.op_hn_local, a.dr_cd, a.dr_cmp_cd, '+
           'a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date '+
           'from opt_assign a '+
           'left join opm_pt b on(b.op_hn=a.op_hn) '+
           'left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd) '+
           'where a.op_hn='''+
           e_hn.Text+
           ''' and a.op_vt_date between '+
           QtdBDMY_WO_TIME(de_begindate.Date, ' and ')+
           QtdBDMY_WO_TIME(de_enddate.Date, ' order by a.op_vt_date, a.op_vt_no, a.op_hn');
    cds_asgn.Data := cds_asgn.DataRequest(Str);
    exit;
  end;

  Str := 'select a.pb_cmp_cd, a.op_hn, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, '+
         'c.op_hn_local, a.dr_cd, a.dr_cmp_cd, '+
         'a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date '+
         'from opt_assign a '+
         'left join opm_pt b on(b.op_hn=a.op_hn) '+
         'left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd) '+
         'where a.op_vt_date between '+
         QtdBDMY_WO_TIME(de_begindate.Date, ' and ')+
         QtdBDMY_WO_TIME(de_enddate.Date, ' order by a.op_vt_date, a.op_vt_no, a.op_hn');
  cds_asgn.Data := cds_asgn.DataRequest(Str);

end;


procedure TGetICD910Frm.b_add1Click(Sender: TObject);
begin
  {if e_trn_date.Text<>'' then
  begin
    MessageDlg('ICD10 ถูกเพิ่มใว้เรียบร้อยแล้ว', mtWarning, [mbOK], 0);
    exit;
  end;

  b_add1.Enabled := false;
  b_edit1.Enabled := false;
  b_cancel1.Enabled := true;
  b_delete1.Enabled := true;
  cds_icd10h.Insert;
  e_trn_date.Date := cds_asgn.FieldByName('OP_VT_DATE').AsDateTime;
  e_dr_cd.Text := cds_asgn.FieldByName('DR_CD').AsString;
  //e_icd10_cd.Text := cds_asgn.FieldByName('DR_CD').AsString;

  //cds_icd10h.FieldByName('TRN_DATE').AsDateTime := cds_asgn.FieldByName('OP_VT_DATE').AsDateTime;
  //cds_icd10h.FieldByName('OP_VT_DATE').AsDateTime := cds_asgn.FieldByName('OP_VT_DATE').AsDateTime;
  //cds_icd10h.FieldByName('OP_VT_NO').AsInteger := cds_asgn.FieldByName('OP_VT_NO').AsInteger;
  //cds_icd10h.FieldByName('OP_ASGN_DATE').AsDateTime := cds_asgn.FieldByName('OP_ASGN_DATE').AsDateTime;
  //cds_icd10h.FieldByName('OP_ASGN_NO').AsInteger := cds_asgn.FieldByName('OP_ASGN_NO').AsInteger;
  //cds_icd10h.FieldByName('DR_CD').AsString := cds_asgn.FieldByName('DR_CD').AsString;
  //cds_icd10h.FieldByName('PB_USER_CREATE').AsString := User.pb_user;
  //cds_icd10h.FieldByName('PB_USER_LAST').AsString := User.pb_user;
  //cds_icd10h.FieldByName('PB_USER_NOW').AsString := User.pb_user;
  EnableControl(ts_head, 0);
  }
end;

procedure TGetICD910Frm.b_edit1Click(Sender: TObject);
begin
  {if e_trn_date.Text='' then
  begin
    MessageDlg('ICD10 ไม่ได้ถูกเพิ่มใว้', mtWarning, [mbOK], 0);
    exit;
  end;
  b_add1.Enabled := false;
  b_edit1.Enabled := false;
  b_cancel1.Enabled := true;
  b_delete1.Enabled := true;

  EnableControl(ts_head, 0);
  cds_icd10h.Edit;

  {cds_icd10h.FieldByName('TRN_DATE').AsDateTime := cds_asgn.FieldByName('OP_VT_DATE').AsDateTime;
  cds_icd10h.FieldByName('OP_VT_DATE').AsDateTime := cds_asgn.FieldByName('OP_VT_DATE').AsDateTime;
  cds_icd10h.FieldByName('OP_VT_NO').AsInteger := cds_asgn.FieldByName('OP_VT_NO').AsInteger;
  cds_icd10h.FieldByName('OP_ASGN_DATE').AsDateTime := cds_asgn.FieldByName('OP_ASGN_DATE').AsDateTime;
  cds_icd10h.FieldByName('OP_ASGN_NO').AsInteger := cds_asgn.FieldByName('OP_ASGN_NO').AsInteger;
  cds_icd10h.FieldByName('DR_CD').AsString := cds_asgn.FieldByName('OP_VT_DATE').AsString;
  cds_icd10h.FieldByName('PB_USER_CREATE').AsString := User.pb_user;
  cds_icd10h.FieldByName('PB_USER_LAST').AsString := User.pb_user;
  cds_icd10h.FieldByName('PB_USER_NOW').AsString := User.pb_user;}
end;

procedure TGetICD910Frm.de_trn_dateExit(Sender: TObject);
begin
  //e_dr_cd.HISProperties.CommandDef := 'em_cmp_cd='''+user.pb_cmp+'''';
end;

procedure TGetICD910Frm.e_icd10_cdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift) then
      begin
        if key=vk_return then
        begin
          //cds_icd10h.post;
          if trim(e_trn_date.Text)='' then
          begin
            MessageDlg('ต้องบันทึกวันที่ก่อน', mtError, [mbOK], 0);
            e_trn_date.SetFocus;
            exit;
          end;

          if trim(e_dr_cd.Text)='' then
          begin
            MessageDlg('ต้องบันทึกชื่อหมอก่อน', mtError, [mbOK], 0);
            e_dr_cd.SetFocus;
            exit;
          end;

          if trim(e_icd10_cd.Text)='' then
          begin
            MessageDlg('ต้องบันทึกรหัสโรคก่อน', mtError, [mbOK], 0);
            e_icd10_cd.SetFocus;
            exit;
          end;

          if cds_icd10h.IsEmpty then
          begin
            cds_icd10h.Append;
            cds_icd10h.FieldByName('pb_cmp_cd').AsString := user.pb_cmp;
            cds_icd10h.FieldByName('op_hn').AsString := op_hn;
            cds_icd10h.FieldByName('op_vt_date').AsDateTime := op_vt_date;
            cds_icd10h.FieldByName('op_vt_no').AsInteger := op_vt_no;
            cds_icd10h.FieldByName('op_asgn_date').AsDateTime := op_asgn_date;
            cds_icd10h.FieldByName('op_asgn_no').AsInteger := op_asgn_no;

            cds_icd10h.FieldByName('TRN_DATE').AsDateTime := e_trn_date.Date;
            cds_icd10h.FieldByName('PB_ICD10_CD').AsString := e_icd10_cd.Text;
            cds_icd10h.FieldByName('DR_CD').AsString := e_dr_cd.Text;
            cds_icd10h.FieldByName('PB_USER_CREATE').AsString := user.pb_cmp;
            cds_icd10h.FieldByName('PB_USER_LAST').AsString := user.pb_cmp;
            cds_icd10h.FieldByName('PB_USER_NOW').AsString := user.pb_cmp;
            cds_icd10h.Post;
          end
          else
          begin
            cds_icd10h.Edit;
            cds_icd10h.FieldByName('TRN_DATE').AsDateTime := e_trn_date.Date;
            cds_icd10h.FieldByName('PB_ICD10_CD').AsString := e_icd10_cd.Text;
            cds_icd10h.FieldByName('DR_CD').AsString := e_dr_cd.Text;
            cds_icd10h.FieldByName('PB_USER_CREATE').AsString := user.pb_cmp;
            cds_icd10h.FieldByName('PB_USER_LAST').AsString := user.pb_cmp;
            cds_icd10h.FieldByName('PB_USER_NOW').AsString := user.pb_cmp;
            cds_icd10h.Post;
          end;

          //cds_icd10d.Insert;
          DataSetInsert1.Execute;
          //b_addClick(nil);

          //cds_icd10h.Post;
          {DisableControl(ts_head, 0);
          EnableControl(cxTabSheet3, 0);
          b_addClick(NIL);
          e_icd10_cd_d.SetFocus;

          b_cancel1Click(nil);}
  //      end;
  //    end;
end;

procedure TGetICD910Frm.e_icd10_cdExit(Sender: TObject);
begin
  //if cds_icd10h.State<>dsBrowse then
  //cds_icd10h.post;
  {if trim(e_trn_date.Text)='' then
  begin
    MessageDlg('ต้องบันทึกวันที่ก่อน', mtError, [mbOK], 0);
    e_trn_date.SetFocus;
    exit;
  end;

  if trim(e_dr_cd.Text)='' then
  begin
    MessageDlg('ต้องบันทึกชื่อหมอก่อน', mtError, [mbOK], 0);
    e_dr_cd.SetFocus;
    exit;
  end;

  if trim(e_icd10_cd.Text)='' then
  begin
    MessageDlg('ต้องบันทึกรหัสโรคก่อน', mtError, [mbOK], 0);
    e_icd10_cd.SetFocus;
    exit;
  end;

  //cds_icd10h.Post;
  {DisableControl(ts_head, 0);
  EnableControl(cxTabSheet3, 0);
  b_add1Click(NIL);
  e_icd10_cd_d.SetFocus;}
end;

procedure TGetICD910Frm.b_cancel1Click(Sender: TObject);
begin
  {b_add1.Enabled := true;
  b_edit1.Enabled := true;
  b_cancel1.Enabled := false;
  b_delete1.Enabled := false;}
end;

procedure TGetICD910Frm.e_cuaseKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift) then
      begin
        if key=vk_return then
        begin
          b_postClick(nil);
        end;
      end;
end;

procedure TGetICD910Frm.b_addClick(Sender: TObject);
begin
  {b_add.Enabled := false;
  b_edit.Enabled := false;
  b_cancel.Enabled := true;
  b_del.Enabled := false;
  b_post.Enabled := true;
  EnableControl(cxTabSheet3, 0);
  cds_icd10d.Insert;
  e_icd10_cd_d.SetFocus;}
end;

procedure TGetICD910Frm.b_editClick(Sender: TObject);
begin
  {b_add.Enabled := false;
  b_edit.Enabled := false;
  b_cancel.Enabled := true;
  b_del.Enabled := false;
  b_post.Enabled := true;
  EnableControl(cxTabSheet3, 0);
  cds_icd10d.Edit;
  e_icd10_cd_d.SetFocus;}
end;

procedure TGetICD910Frm.b_cancelClick(Sender: TObject);
begin
  //b_add.Enabled := true;
  //b_edit.Enabled := true;
  //b_cancel.Enabled := false;
  //b_del.Enabled := true;
  //b_post.Enabled := false;
end;

procedure TGetICD910Frm.b_delClick(Sender: TObject);
begin
  cds_icd10d.Delete;
end;

procedure TGetICD910Frm.b_postClick(Sender: TObject);
begin
  {cds_icd10d.FieldByName('pb_icd10_cd').AsString := e_icd10_cd_d.Text;
  cds_icd10d.FieldByName('pb_icd10_disease').AsString := e_cuase.Text;
  cds_icd10d.Post;
  cds_icd10d.Insert;
  e_icd10_cd_d.Text := '';
  e_cuase.Text := '';
  e_icd10_cd_d.SetFocus;}
end;

procedure TGetICD910Frm.e_trn_dateKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift) then
      begin
        if key=vk_return then
        begin
          e_dr_cd.SetFocus;
        end;
      end;}
end;

procedure TGetICD910Frm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGetICD910Frm.FormCreate(Sender: TObject);
begin
  de_begindate.Date := now;
  de_enddate.Date := now;
end;

procedure TGetICD910Frm.g_asgnDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  //
  LoadDetail;
  {
  if cds_icd10h.IsEmpty then
  begin
    EnableControl(ts_head, 0);
    DisableControl(cxTabSheet3, 0);
    DisableControl(cxTabSheet3, 1);
    e_trn_date.Date := cds_asgn.FieldByName('op_vt_date').AsDateTime;
    e_dr_cd.Text := cds_asgn.FieldByName('dr_cd').AsString;
    e_icd10_cd.SetFocus;
    exit;
  end;
  DisableControl(cxTabSheet3, 0);
  EnableControl(cxTabSheet3, 1);
  e_trn_date.Date := cds_icd10h.FieldByName('TRA_DATE').AsDateTime;
  e_dr_cd.Text := cds_icd10h.FieldByName('DR_CD').AsString;
  e_icd10_cd.Text := cds_icd10h.FieldByName('pb_icd10_cd').AsString;
  e_icd10_cd.SetFocus;}


  EnableControl(ts_head, 0);
  if cds_icd10h.IsEmpty then
  begin
    cds_icd10h.Insert;
    cds_icd10h.FieldByName('op_hn').AsString := cds_asgn.FieldByName('op_hn').asstring;
    cds_icd10h.FieldByName('op_vt_date').AsDateTime := cds_asgn.FieldByName('op_vt_date').AsDateTime;
    cds_icd10h.FieldByName('op_vt_no').AsInteger := cds_asgn.FieldByName('op_vt_no').AsInteger;
    cds_icd10h.FieldByName('op_asgn_no').AsInteger := cds_asgn.FieldByName('op_asgn_no').AsInteger;
    cds_icd10h.FieldByName('op_asgn_date').AsDateTime := cds_asgn.FieldByName('op_asgn_date').AsDateTime;
    cds_icd10h.FieldByName('dr_cd').AsString := cds_asgn.FieldByName('dr_cd').asstring;
    cds_icd10h.FieldByName('TRN_DATE').AsDateTime := cds_asgn.FieldByName('op_asgn_date').AsDateTime;
    cds_icd10h.FieldByName('pb_cmp_cd').asstring := cds_asgn.FieldByName('pb_cmp_cd').asstring;
  end;
  cds_icd10h.Edit;
  HisDBButtonEdit2.SetFocus;
end;

procedure TGetICD910Frm.FormShow(Sender: TObject);
begin
  DisableControl(ts_head, 0);
  DisableControl(cxTabSheet3, 0);
  DisableControl(cxTabSheet3, 1);
end;

procedure TGetICD910Frm.DataSetInsert1Execute(Sender: TObject);
begin
  //b_add.Enabled := false;
  //b_edit.Enabled := false;
  //b_cancel.Enabled := true;
  //b_del.Enabled := false;
  //b_post.Enabled := true;
  Inherited;
  //cds_icd10d.Insert;
  EnableControl(cxTabSheet3, 0);
  //cds_icd10d.Insert;
  //e_icd10_cd_d.SetFocus;
end;

procedure TGetICD910Frm.DataSetCancel1Execute(Sender: TObject);
begin
  Inherited;
  cds_icd10d.Cancel;
  DisableControl(cxTabSheet3, 0);
end;

procedure TGetICD910Frm.cxDBDateEdit1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift) then
      begin
        if key=vk_return then
        begin
          HisDBButtonEdit1.SetFocus;
        end;
      end;
end;

procedure TGetICD910Frm.HisDBButtonEdit2KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift) then
      begin
        if key=vk_return then
        begin
          EnableControl(cxTabSheet3, 0);
          EnableControl(cxTabSheet3, 1);
          HisDBButtonEdit3.SetFocus;
        end;
      end;
end;

procedure TGetICD910Frm.cxDBTextEdit1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift) then
      begin
        if key=vk_return then
        begin
          cds_icd10d.Post;
          cds_icd10d.Insert;
        end;
      end;
end;

end.
