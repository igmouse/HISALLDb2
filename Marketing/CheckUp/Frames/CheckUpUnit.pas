unit CheckUpUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, StdCtrls, cxContainer, cxTextEdit,
  cxMaskEdit, cxButtonEdit, HisComboBox, ExtCtrls, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxSplitter, cxDropDownEdit, cxCalendar, Menus,
  cxLookAndFeelPainters, ActnList, cxButtons, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, DBClient, commonkhs,
  cxNavigator, DBCtrls, Grids, DBGrids, cxLookAndFeels, cxDBNavigator,
  siComp, MConnect, SConnect, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  TFraCheckUp = class(TFrame)
    Panel3: TPanel;
    ac_list: TActionList;
    ac_edit_h: TAction;
    ac_delete_h: TAction;
    ac_cancel_h: TAction;
    ac_add_h: TAction;
    Panel1: TPanel;
    cxSplitter1: TcxSplitter;
    g_detail: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    ac_add_d: TAction;
    ac_edit_d: TAction;
    ac_cancel_d: TAction;
    ac_delete_d: TAction;
    g_head: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxGridDBTableView2Pack_cd: TcxGridDBColumn;
    cxGridDBTableView2ar_cd: TcxGridDBColumn;
    cxGridDBTableView2Pack_name: TcxGridDBColumn;
    cxGridDBTableView2mk_begin_pack: TcxGridDBColumn;
    cxGridDBTableView2mk_end_pack: TcxGridDBColumn;
    cxGridDBTableView1Type_cd: TcxGridDBColumn;
    cxGridDBTableView1Item_cd: TcxGridDBColumn;
    cxGridDBTableView1Price: TcxGridDBColumn;
    cxGridDBTableView1Item_thai: TcxGridDBColumn;
    cxGridDBTableView1Item_england: TcxGridDBColumn;
    cds_head: TClientDataSet;
    ds_head: TDataSource;
    ds_detail: TDataSource;
    cds_detail: TClientDataSet;
    cxGridDBTableView2ar_des: TcxGridDBColumn;
    cxGridDBTableView1fn_cd: TcxGridDBColumn;
    ac_post_h: TAction;
    ds_type: TDataSource;
    cds_type: TClientDataSet;
    ac_post_d: TAction;
    cds_update: TClientDataSet;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    siLang1: TsiLang;
    Panel2: TPanel;
    SocketConnection1: TSocketConnection;
    cds_ar: TClientDataSet;
    ds_ar: TDataSource;
    cds_lab_code: TClientDataSet;
    ds_lab_code: TDataSource;
    ds_df_code: TDataSource;
    cds_df_code: TClientDataSet;
    ds_xray_code: TDataSource;
    cds_xray_code: TClientDataSet;
    ds_service_code: TDataSource;
    cds_service_code: TClientDataSet;
    RzGroupBox4: TPanel;
    Label15: TLabel;
    Label8: TLabel;
    cb_status: TcxComboBox;
    e_company_cd: THisButtonEdit;
    cxTextEdit1: TcxTextEdit;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    e_ar_cd: THisButtonEdit;
    e_pack_cd: TcxTextEdit;
    e_pack: TcxTextEdit;
    de_begin: TcxDateEdit;
    de_end: TcxDateEdit;
    b_cancel_h: TcxButton;
    b_delete_h: TcxButton;
    b_edit_h: TcxButton;
    b_add_h: TcxButton;
    cxLookupComboBox1: TcxLookupComboBox;
    b_post_h: TcxButton;
    Button1: TButton;
    Label2: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    lbc_type: TcxLookupComboBox;
    e_item_thai: TcxTextEdit;
    e_item_england: TcxTextEdit;
    e_price: TcxCurrencyEdit;
    b_add_d: TcxButton;
    b_edit_d: TcxButton;
    b_delete_d: TcxButton;
    b_cencel_d: TcxButton;
    e_fn_pay_cd: THisButtonEdit;
    cxLookupComboBox2: TcxLookupComboBox;
    cxLookupComboBox3: TcxLookupComboBox;
    b_post_d: TcxButton;
    e_item_cd: THisButtonEdit;
    cxButton1: TcxButton;
    procedure cds_headBeforePost(DataSet: TDataSet);
    procedure cds_headAfterScroll(DataSet: TDataSet);
    procedure ac_add_hExecute(Sender: TObject);
    procedure ac_cancel_hExecute(Sender: TObject);
    procedure ac_post_hExecute(Sender: TObject);
    procedure e_ar_cdExit(Sender: TObject);
    procedure e_packKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lbc_typeExit(Sender: TObject);
    procedure ac_add_dExecute(Sender: TObject);
    procedure ac_cancel_dExecute(Sender: TObject);
    procedure ac_delete_dExecute(Sender: TObject);
    procedure ac_edit_dExecute(Sender: TObject);
    procedure ac_post_dExecute(Sender: TObject);
    procedure cds_detailAfterScroll(DataSet: TDataSet);
    procedure e_fn_pay_cdExit(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure cds_detailBeforePost(DataSet: TDataSet);
    procedure ac_edit_hExecute(Sender: TObject);
    procedure ac_delete_hExecute(Sender: TObject);
    procedure cb_statusClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure e_item_cdExit(Sender: TObject);
    procedure cb_statusPropertiesChange(Sender: TObject);
    procedure e_company_cdExit(Sender: TObject);
    procedure de_endKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    FOwner: TComponent;
    FForm: TForm;
  public
    { Public declarations }
    h, d: TClientDataSet;
    socket_conn: TSocketConnection;
    procedure Init;
    procedure Search;
    //constructor Create(AOwner: TComponent); override;
    //procedure Loaded; override;
  end;

implementation

{$R *.dfm}

procedure TFraCheckUp.cds_headBeforePost(DataSet: TDataSet);
begin
  case DataSet.State of
    dsEdit: begin
              if trim(DataSet.fieldbyname('PB_USER_LAST').AsString)<>'' then
              begin
                DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_CREATE').AsString;
                DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user;
              end
              else
              begin
                DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_NOW').AsString;
                DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user;
              end; 
            end;
    dsInsert:
            begin
              DataSet.fieldbyname('PB_USER_CREATE').AsString  := user.pb_user;
              DataSet.fieldbyname('PB_USER_LAST').AsString    := user.pb_user;
              DataSet.fieldbyname('PB_USER_NOW').AsString     := user.pb_user;

              //DataSet.FieldByName('pack_cd').AsString := 'XXXXXXX';
              DataSet.FieldByName('mk_cmp_cd').AsString := User.pb_cmp;
            end;
  end;
end;

procedure TFraCheckUp.Init;
var
  S: string;
begin
  SetPanalTextDef(panel1, 1);
  SetPanalTextDef(panel1, 2);
  DisableControl(panel1, 1);
  DisableControl(panel1, 2);
  e_item_cd.Clear;
  cds_type.Data := cds_type.DataRequest('select PB_REC_CD, PB_REC_DES from PBM_RECORD_STATUS where PB_REC_TYPE=''CHECKUP''');
  {SetPanalTextDef(RzGroupBox1, 2);
  SetPanalTextDef(RzGroupBox2, 2);}
  {S := '"select * from mkm_pack_h where pack_h_sts<>''CANCEL''";';
  S := S+'"select * from mkm_pack_d where pack_d_sts<>''CANCEL'' and mk_cmp_cd=:mk_cmp_cd and ar_cd=:ar_cd and pack_cd=:pack_cd"';
  cds_head.Data := cds_head.DataRequest(S);
  cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]);

  cds_type.Data := cds_type.DataRequest('select PB_REC_CD, PB_REC_DES from PBM_RECORD_STATUS where PB_REC_TYPE=''CHECKUP''');

  case cb_status.ItemIndex of
    0: begin
         cds_head.Filter := 'mk_select=''AR''';
         cds_head.Filtered := true;
       end;
    1: begin
         cds_head.Filter := 'mk_select=''GENERAL''';
         cds_head.Filtered := true;
       end;
  end;}

  {ac_add_h.Enabled := true;
  if cds_head.RecordCount=0 then
  begin
    ac_edit_h.Enabled := false;
    ac_delete_h.Enabled := false;
  end
  else
  begin
    ac_edit_h.Enabled := true;
    ac_delete_h.Enabled := true;
  end;
  ac_cancel_h.Enabled := false;
  ac_post_h.Enabled := false;

  ac_add_d.Enabled := true;
  if cds_detail.RecordCount=0 then
  begin
    ac_edit_d.Enabled := false;
    ac_delete_d.Enabled := false;
  end
  else
  begin
    ac_edit_d.Enabled := true;
    ac_delete_d.Enabled := true;
  end;
  ac_cancel_d.Enabled := false;
  ac_post_d.Enabled := false;

  DisableControl(RzGroupBox1, 2);
  DisableControl(RzGroupBox2, 2);}
end;

procedure TFraCheckUp.cds_headAfterScroll(DataSet: TDataSet);
begin
  e_pack_cd.Text := DataSet.FieldByName('pack_cd').AsString;
  e_pack.Text    := DataSet.FieldByName('pack_name').AsString;
  e_ar_cd.Text   := DataSet.FieldByName('ar_cd').AsString;
  cxLookupComboBox1.EditValue := DataSet.FieldByName('ar_cd').AsString;
  de_begin.Date  := DataSet.FieldByName('mk_begin_pack').AsDateTime;
  de_end.Date    := DataSet.FieldByName('mk_end_pack').AsDateTime;
end;

procedure TFraCheckUp.ac_add_hExecute(Sender: TObject);
var
  D: TDateTime;
begin
  cds_head.Append;
  e_pack_cd.Text := '';
  D := GetDateTimeFromServer(socket_conn);
  de_begin.Date := D;
  de_end.Date := D;
  ac_add_h.Enabled := false;
  ac_edit_h.Enabled := false;
  ac_delete_h.Enabled := false;
  ac_cancel_h.Enabled := true;
  ac_post_h.Enabled := true;
  EnableControl(Panel1, 2);
  SetPanalTextDef(Panel1, 2);
  e_pack_cd.Enabled := true;
  e_pack_cd.SetFocus;
  if cb_status.ItemIndex=1 then
  begin
    e_ar_cd.Text := 'GENERAL';
    e_ar_cd.Enabled := false;
  end;
  //e_pack.Enabled := true;
  //e_ar_cd.Enabled := true;
  
end;

procedure TFraCheckUp.ac_cancel_hExecute(Sender: TObject);
begin
  cds_head.Cancel;
  ac_add_h.Enabled := true;
  if cds_head.IsEmpty then
  begin
    ac_edit_h.Enabled := false;
    ac_delete_h.Enabled := false;
  end
  else
  begin
    ac_edit_h.Enabled := true;
    ac_delete_h.Enabled := true;
  end;
  ac_cancel_h.Enabled := false;
  ac_post_h.Enabled := false;
  DisableControl(Panel1, 2);
end;

procedure TFraCheckUp.ac_post_hExecute(Sender: TObject);
begin
  if trim(e_pack.Text)='' then
  begin
    MessageDlg('ต้องบันทึก "คำอธิบาย" ก่อน', mtError, [mbOK], 0);
    e_pack.SetFocus;
    exit;
  end;

  if trim(e_company_cd.Text)='' then
  begin
    MessageDlg('ต้องบันทึก "รหัสลูกหนี้" ก่อน', mtError, [mbOK], 0);
    e_company_cd.SetFocus;
    exit;
  end;

  if trim(de_begin.Text)='' then
  begin
    MessageDlg('ต้องบันทึก "วันที่" ก่อน', mtError, [mbOK], 0);
    de_begin.SetFocus;
    exit;
  end;

  if trim(de_end.Text)='' then
  begin
    MessageDlg('ต้องบันทึก "วันที่" ก่อน', mtError, [mbOK], 0);
    de_end.SetFocus;
    exit;
  end;
  cds_head.FieldByName('pack_name').AsString := e_pack.Text;
  //cds_head.FieldByName('ar_cd').AsString := e_company_cd.Text;
  cds_head.FieldByName('mk_begin_pack').AsDateTime := de_begin.Date;
  cds_head.FieldByName('mk_end_pack').AsDateTime := de_end.Date;

  if cds_head.State=dsInsert then
  begin
    cds_head.FieldByName('ar_cd').AsString := e_company_cd.Text;
    cds_head.FieldByName('Pack_cd').AsString := e_pack_cd.Text;
    case cb_status.ItemIndex of
      0: begin
           cds_head.FieldByName('mk_select').AsString := 'AR';
         end;
      1: begin
           cds_head.FieldByName('mk_select').AsString := 'GENERAL';
         end;
    end;
  end;
  cds_head.Post;
  ac_add_h.Enabled := true;
  ac_edit_h.Enabled := true;
  ac_delete_h.Enabled := true;
  ac_cancel_h.Enabled := false;
  ac_post_h.Enabled := false;
  b_add_d.SetFocus;
  DisableControl(Panel1, 2);
end;

procedure TFraCheckUp.e_ar_cdExit(Sender: TObject);
begin
  if e_ar_cd.HISProperties.PrimaryKeyValue<>'' then
  begin
    cxLookupComboBox1.EditValue := e_ar_cd.HISProperties.PrimaryKeyValue;
  end
  else
    cxLookupComboBox1.EditValue := '';
end;

{procedure TFraCheckUp.Loaded;
begin
//  FForm := TForm(FOwner);
//  inherited Loaded;
end;

{constructor TFraCheckUp.Create(AOwner: TComponent);
begin
//  inherited Create(AOwner);
//  FOwner := AOwner;
end;}

procedure TFraCheckUp.e_packKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//  NextKeyEnter(FForm.Handle, Key, Shift);
end;

procedure TFraCheckUp.lbc_typeExit(Sender: TObject);
begin
  if trim(lbc_type.Text)<>'' then
    cxLookupComboBox3.EditValue := lbc_type.Text
  else
    cxLookupComboBox3.EditValue := '';
  if lbc_type.Text='LAB' then
  begin
    e_item_cd.HISProperties.DataSource := ds_lab_code;
    e_item_cd.HISProperties.FieldsName := 'lb_cd;lb_des';
    e_item_cd.HISProperties.ReturnValue := 'lb_cd';
    e_item_cd.HISProperties.LookupField := 'lb_des';
    e_item_cd.HISProperties.PrimaryKey := 'lb_cd';
  end
  else
  if lbc_type.Text='PE' then
  begin
    e_item_cd.HISProperties.DataSource := ds_df_code;
    e_item_cd.HISProperties.FieldsName := 'df_cd;df_des';
    e_item_cd.HISProperties.ReturnValue := 'df_cd';
    e_item_cd.HISProperties.LookupField := 'df_des';
    e_item_cd.HISProperties.PrimaryKey := 'df_cd';
  end
  else
  if lbc_type.Text='XRAY' then
  begin
    e_item_cd.HISProperties.DataSource := ds_xray_code;
    e_item_cd.HISProperties.FieldsName := 'xr_cd;xr_des';
    e_item_cd.HISProperties.ReturnValue := 'xr_cd';
    e_item_cd.HISProperties.LookupField := 'xr_des';
    e_item_cd.HISProperties.PrimaryKey := 'xr_cd';
  end
  else
  if lbc_type.Text='SERVICE' then
  begin
    e_item_cd.HISProperties.DataSource := ds_service_code;
    e_item_cd.HISProperties.FieldsName := 'sv_cd;sv_des';
    e_item_cd.HISProperties.ReturnValue := 'sv_cd';
    e_item_cd.HISProperties.LookupField := 'sv_des';
    e_item_cd.HISProperties.PrimaryKey := 'sv_cd';
  end;
end;

procedure TFraCheckUp.ac_add_dExecute(Sender: TObject);
begin
  if e_pack_cd.Text='' then
  begin
    MessageDlg('ต้องคีย์ข้อมูลที่ "Head" ก่อน', mtError, [mbOK], 0);
    Exit;
  end;  

  cds_detail.Append;
  ac_add_d.Enabled := false;
  ac_edit_d.Enabled := false;
  ac_delete_d.Enabled := false;
  ac_cancel_d.Enabled := true;
  ac_post_d.Enabled := true;
  EnableControl(Panel1, 1);
  SetPanalTextDef(Panel1, 1);
  //e_item_cd.Text := 'XXXXXXX';
  e_price.Value := 0;
  lbc_type.SetFocus;

end;

procedure TFraCheckUp.ac_cancel_dExecute(Sender: TObject);
begin
  cds_detail.Cancel;
  ac_add_d.Enabled := true;
  if cds_detail.IsEmpty then
  begin
    ac_edit_d.Enabled := false;
    ac_delete_d.Enabled := false;
  end
  else
  begin
    ac_edit_d.Enabled := true;
    ac_delete_d.Enabled := true;
  end;
  ac_cancel_d.Enabled := false;
  ac_post_d.Enabled := false;
  DisableControl(Panel1, 1);

end;

procedure TFraCheckUp.ac_delete_dExecute(Sender: TObject);
begin
  cds_detail.Delete;
  ac_add_d.Enabled := true;
  if cds_detail.IsEmpty then
  begin
    ac_edit_d.Enabled := false;
    ac_delete_d.Enabled := false;
  end
  else
  begin
    ac_edit_d.Enabled := true;
    ac_delete_d.Enabled := true;
  end;
  ac_cancel_d.Enabled := false;
  ac_post_d.Enabled := false;
end;

procedure TFraCheckUp.ac_edit_dExecute(Sender: TObject);
begin
  cds_detail.Edit;
  ac_add_d.Enabled := false;
  ac_edit_d.Enabled := false;
  ac_delete_d.Enabled := false;
  ac_cancel_d.Enabled := true;
  ac_post_d.Enabled := true;
  EnableControl(Panel1, 1);
end;

procedure TFraCheckUp.ac_post_dExecute(Sender: TObject);
begin
    if trim(lbc_type.Text)='' then
  begin
    MessageDlg('ต้องบันทึก "Type" ก่อน', mtError, [mbOK], 0);
    lbc_type.SetFocus;
    exit;
  end;

  {if trim(e_item_thai.Text)='' then
  begin
    MessageDlg('ต้องบันทึก "Item Thai" ก่อน', mtError, [mbOK], 0);
    e_item_thai.SetFocus;
    exit;
  end;}

  {if trim(e_item_england.Text)='' then
  begin
    MessageDlg('ต้องบันทึก "Item England" ก่อน', mtError, [mbOK], 0);
    e_item_england.SetFocus;
    exit;
  end;}

  {if trim(e_fn_pay_cd.Text)='' then
  begin
    MessageDlg('ต้องบันทึก "รหัสการเงิน" ก่อน', mtError, [mbOK], 0);
    e_fn_pay_cd.SetFocus;
    exit;
  end;}

  if trim(e_item_cd.Text)='' then
  begin
    MessageDlg('ต้องบันทึก "รหัสการทำการ" ก่อน', mtError, [mbOK], 0);
    e_item_cd.SetFocus;
    exit;
  end;

  if trim(e_price.Text)='' then
  begin
    MessageDlg('ต้องบันทึก "ราคา" ก่อน', mtError, [mbOK], 0);
    e_price.SetFocus;
    exit;
  end;

  if cds_detail.State=dsBrowse then
    cds_detail.Edit;
  cds_detail.FieldByName('item_type').AsString := lbc_type.Text;
  cds_detail.FieldByName('item_cd').AsString := e_item_cd.Text;
  cds_detail.FieldByName('item_des_thai').AsString := e_item_thai.Text;
  cds_detail.FieldByName('item_des_eng').AsString := e_item_england.Text;
  cds_detail.FieldByName('item_price').AsVariant := e_price.Value;
  cds_detail.FieldByName('fn_cd').AsString := e_fn_pay_cd.Text;
  //cds_detail.FieldByName('fn_cd').AsString := '1';//e_fn_pay_cd.Text;

  cds_detail.Post;
  ac_add_d.Enabled := true;
  ac_edit_d.Enabled := true;
  ac_delete_d.Enabled := true;
  ac_cancel_d.Enabled := false;
  ac_post_d.Enabled := false;
  DisableControl(Panel1, 1);
  b_add_d.SetFocus;
end;

procedure TFraCheckUp.cds_detailAfterScroll(DataSet: TDataSet);
begin
  lbc_type.Text := DataSet.FieldByName('item_type').AsString;
  cxLookupComboBox3.EditValue := lbc_type.Text;
  e_item_cd.Text := DataSet.FieldByName('item_cd').AsString;
  e_item_thai.Text := DataSet.FieldByName('item_des_thai').AsString;
  e_item_england.Text := DataSet.FieldByName('item_des_eng').AsString;
  e_fn_pay_cd.Text := DataSet.FieldByName('fn_cd').AsString;
  cxLookupComboBox2.EditValue := e_fn_pay_cd.Text;
  if not DataSet.FieldByName('item_price').IsNull then
    e_price.Value := DataSet.FieldByName('item_price').AsFloat
  else
    e_price.Value := 0.00;
end;

procedure TFraCheckUp.e_fn_pay_cdExit(Sender: TObject);
begin
  if e_fn_pay_cd.HISProperties.PrimaryKeyValue<>'' then
  begin
    cxLookupComboBox2.EditValue := e_fn_pay_cd.HISProperties.PrimaryKeyValue;
  end
  else
    cxLookupComboBox2.EditValue := '';
end;

procedure TFraCheckUp.b_saveClick(Sender: TObject);
var
  //h, d, cds_update: TClientDataSet;
  cds: TClientDataSet;
  Rec_no: integer;
  mk_cmp_cd, ar_cd, pack_cd, update, item_cd: string;
  
  procedure detail1;
  begin
    while not d.Eof do
    begin
      case d.UpdateStatus of
        usUnmodified: begin
                        //mk_cmp_cd := d.fieldbyname('mk_cmp_cd').AsString;
                        //ar_cd     := d.fieldbyname('ar_cd').AsString;
                        //pack_cd   := d.fieldbyname('pack_cd').AsString;
                        //item_cd   := d.fieldbyname('item_cd').AsString;
                        Rec_no := d.fieldbyname('pb_rec_no').AsInteger;
                        d.Next;
                        update := 'update mkm_pack_d set '+
                                  SQLUpdate(d.FieldByName('ITEM_TYPE'))+
                                  SQLUpdate(d.FieldByName('FN_CD'))+
                                  SQLUpdate(d.FieldByName('ITEM_CD'))+
                                  SQLUpdate(d.FieldByName('ITEM_DES_THAI'))+
                                  SQLUpdate(d.FieldByName('ITEM_DES_ENG'))+
                                  SQLUpdate(d.FieldByName('ITEM_PRICE'))+
                                  //SQLUpdate(d.FieldByName('ITEM_PRICE'))+
                                  SQLUpdate(d.FieldByName('PB_USER_CREATE'))+
                                  SQLUpdate(d.FieldByName('PB_USER_LAST'))+
                                  SQLUpdate(d.FieldByName('PB_USER_NOW'));
                        update := CutOffQtdStr(update)+ ' where pb_rec_no='+ QtdStr(Rec_no, '');
                        {update := CutOffQtdStr(update)+ ' where mk_cmp_cd='+
                                  QtdStr(mk_cmp_cd, ' and ar_cd=')+
                                  QtdStr(ar_cd, ' and pack_cd=')+
                                  QtdStr(pack_cd, '');//' and item_cd=')+}
                                  //QtdStr(item_cd, ' ');
                        cds.CommandText := update;
                        cds.Execute;
                      end;
        usInserted  : begin
                        {cds.CommandText := 'select max(ITEM_CD) as max_pack from mkm_pack_d';
                        cds.Open;
                        if cds.FieldByName('max_pack').IsNull then
                          item_cd := '0000001'
                        else
                          item_cd   := Generate(cds.FieldByName('max_pack').AsInteger+1, 7);
                        cds.close;}
                        update := 'insert into mkm_pack_d (MK_CMP_CD, AR_CD, PACK_CD, '+
                                  'ITEM_TYPE, ITEM_CD, FN_CD, '+
                                  'ITEM_DES_THAI, ITEM_DES_ENG, ITEM_PRICE, '+
                                  'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW) values ('+
                                  QtdStr(d.FieldByName('MK_CMP_CD'))+
                                  QtdStr(d.FieldByName('AR_CD'))+
                                  QtdStr(pack_cd)+

                                  QtdStr(d.FieldByName('ITEM_TYPE'))+
                                  QtdStr(d.FieldByName('ITEM_CD'))+
                                  QtdStr(d.FieldByName('FN_CD'))+

                                  QtdStr(d.FieldByName('ITEM_DES_THAI'))+
                                  QtdStr(d.FieldByName('ITEM_DES_ENG'))+
                                  QtdStr(d.FieldByName('ITEM_PRICE'))+

                                  QtdStr(d.FieldByName('PB_USER_CREATE'))+
                                  QtdStr(d.FieldByName('PB_USER_LAST'))+
                                  QtdStr(d.FieldByName('PB_USER_NOW'), ')');

                        cds.CommandText := update;
                        cds.Execute;
                      end;
        usDeleted	  : begin
                        //mk_cmp_cd := d.fieldbyname('mk_cmp_cd').AsString;
                        //ar_cd     := d.fieldbyname('ar_cd').AsString;
                        //pack_cd   := d.fieldbyname('pack_cd').AsString;
                        //item_cd   := d.fieldbyname('item_cd').AsString;
                        Rec_no := d.fieldbyname('pb_rec_no').AsInteger;
                        update := 'update mkm_pack_d set pack_d_sts='+QtdStr('CANCEL')+'pb_user_now='+QtdStr(user.pb_user);
                        update := CutOffQtdStr(update)+ ' where pb_rec_no='+ QtdStr(Rec_no, '');
                        {update := CutOffQtdStr(update)+ ' where mk_cmp_cd='+
                                  QtdStr(mk_cmp_cd, ' and ar_cd=')+
                                  QtdStr(ar_cd, ' and pack_cd=')+
                                  QtdStr(pack_cd, ' and item_cd=')+
                                  QtdStr(item_cd, ' ');}
                        cds.CommandText := update;
                        cds.Execute;
                      end;
      end;
      d.Next;
    end;
  end;

begin

  if cds_head.ChangeCount<=0 then
    exit;
  try
    cds := TClientDataSet.Create(Application);
    cds.RemoteServer := socket_conn;
    cds.ProviderName := 'dsp_cmd';
    h := TClientDataSet.Create(Application);
    d := TClientDataSet.Create(Application);
    h.Data := cds_head.Delta;
    d.DataSetField := TDataSetField(h.Fields[h.fieldcount-1]);
    while not h.Eof do
    begin
      case h.UpdateStatus of
        usUnmodified: begin
                        mk_cmp_cd := h.fieldbyname('mk_cmp_cd').AsString;
                        ar_cd     := h.fieldbyname('ar_cd').AsString;
                        pack_cd   := h.fieldbyname('pack_cd').AsString;
                        //pack_cd   := h.fieldbyname('').AsString;
                        h.Next;
                        if h.UpdateStatus<>usUnmodified then
                        begin
                          update := 'update mkm_pack_h set '+
                                    SQLUpdate(h.FieldByName('PACK_NAME'))+
                                    SQLUpdate(h.FieldByName('MK_BEGIN_PACK'))+
                                    SQLUpdate(h.FieldByName('MK_END_PACK'))+

                                    SQLUpdate(h.FieldByName('PB_USER_CREATE'))+
                                    SQLUpdate(h.FieldByName('PB_USER_LAST'))+
                                    SQLUpdate(h.FieldByName('PB_USER_NOW'));
                          update := CutOffQtdStr(update)+ ' where mk_cmp_cd='+
                                    QtdStr(mk_cmp_cd, ' and ar_cd=')+
                                    QtdStr(ar_cd, ' and pack_cd=')+
                                    QtdStr(pack_cd, ' ');
                          cds.CommandText := update;
                          cds.Execute;
                        end;
                        detail1;
                      end;
        usInserted	: begin
                        cds.CommandText := 'select pack_cd from mkm_pack_h where mk_cmp_cd='+
                          QtdStr(user.pb_cmp, ' and pack_cd=')+
                          QtdStr(e_pack_cd.Text, ' ');
                        cds.Data := cds.DataRequest(cds.CommandText);
                                                
                        if not cds.IsEmpty then
                        begin
                          ac_add_h.Enabled := false;
                          ac_edit_h.Enabled := false;
                          ac_delete_h.Enabled := false;
                          ac_cancel_h.Enabled := true;
                          ac_post_h.Enabled := true;
                          EnableControl(Panel1, 2);
                          e_pack_cd.Enabled := true;
                          e_pack.SetFocus;
                          Exit;
                        end;

                        cds.Close;
                        pack_cd := e_pack_cd.Text;
                        
                        if cb_status.ItemIndex=1 then
                        begin
                          e_ar_cd.Text := 'GENERAL';
                          e_ar_cd.Enabled := false;
                        end;

                        cds.close;
                        update := 'insert into mkm_pack_h(mk_select, MK_CMP_CD, AR_CD, PACK_CD, '+
                                           'PACK_NAME, MK_BEGIN_PACK, MK_END_PACK, '+
                                           'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('+
                                           QtdStr(h.FieldByName('mk_select'))+
                                           QtdStr(h.FieldByName('MK_CMP_CD'))+
                                           QtdStr(h.FieldByName('AR_CD'))+
                                           QtdStr(pack_cd)+

                                           QtdStr(h.FieldByName('PACK_NAME'))+
                                           QtdStr(h.FieldByName('MK_BEGIN_PACK'))+
                                           QtdStr(h.FieldByName('MK_END_PACK'))+

                                           QtdStr(h.FieldByName('PB_USER_CREATE'))+
                                           QtdStr(h.FieldByName('PB_USER_LAST'))+
                                           QtdStr(h.FieldByName('PB_USER_NOW'), ')');
                        cds.CommandText := update;
                        cds.Execute;
                        detail1;                        
                      end;
        usDeleted	  : begin
                        mk_cmp_cd := h.fieldbyname('mk_cmp_cd').AsString;
                        ar_cd     := h.fieldbyname('ar_cd').AsString;
                        pack_cd   := h.fieldbyname('pack_cd').AsString;
                        update := 'update mkm_pack_h set pack_h_sts='+QtdStr('CANCEL')+'pb_user_now='+QtdStr(user.pb_user);
                        update := CutOffQtdStr(update)+ ' where mk_cmp_cd='+
                                  QtdStr(mk_cmp_cd, ' and ar_cd=')+
                                  QtdStr(ar_cd, '');
                        cds.CommandText := update;
                        cds.Execute;
                      end;
      end;
      h.Next;
    end;
    Init;
    Search;
    MessageDlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
  finally
    d.Free;
    h.Free;
    cds.Free;
  end;
end;

procedure TFraCheckUp.cds_detailBeforePost(DataSet: TDataSet);
begin
  case DataSet.State of
    dsEdit: begin
              if trim(DataSet.fieldbyname('PB_USER_LAST').AsString)<>'' then
              begin
                DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_CREATE').AsString;
                DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user;
              end
              else
              begin
                DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_NOW').AsString;
                DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user;
              end;
            end;
    dsInsert:
            begin
              DataSet.fieldbyname('PB_USER_CREATE').AsString  := user.pb_user;
              DataSet.fieldbyname('PB_USER_LAST').AsString    := user.pb_user;
              DataSet.fieldbyname('PB_USER_NOW').AsString     := user.pb_user;
              //DataSet.fieldbyname('PB_REC_NO').AsInteger     := 1;
              //DataSet.FieldByName('pack_cd').AsString := 'XXXXXXX';
              //DataSet.FieldByName('mk_cmp_cd').AsString := User.pb_cmp;
            end;
  end;

end;

procedure TFraCheckUp.ac_edit_hExecute(Sender: TObject);
begin
  cds_head.Edit;
  ac_add_h.Enabled := false;
  ac_edit_h.Enabled := false;
  ac_delete_h.Enabled := false;
  ac_cancel_h.Enabled := true;
  ac_post_h.Enabled := true;
  EnableControl(Panel1, 2);
  e_pack_cd.Enabled := false;
  if cb_status.ItemIndex=1 then
  begin
    e_ar_cd.Text := 'GENERAL';
    e_ar_cd.Enabled := false;
  end;
end;

procedure TFraCheckUp.ac_delete_hExecute(Sender: TObject);
begin
  cds_head.Delete;
  ac_add_h.Enabled := true;
  if cds_head.IsEmpty then
  begin
    ac_edit_h.Enabled := false;
    ac_delete_h.Enabled := false;
  end
  else
  begin
    ac_edit_h.Enabled := true;
    ac_delete_h.Enabled := true;
  end;
  ac_cancel_h.Enabled := false;
  ac_post_h.Enabled := false;
end;

procedure TFraCheckUp.cb_statusClick(Sender: TObject);
begin
  if cb_status.ItemIndex=1 then
  begin
    e_company_cd.Text := 'GENERAL';
    e_company_cd.ExitControl;
    e_company_cd.Enabled := false;
    search;
  end
  else
  begin
    e_company_cd.Text := '';
    e_company_cd.ExitControl;
    e_company_cd.Enabled := true;
    search;
  end;
  {case cb_status.ItemIndex of
    0: begin
         cds_head.Filter := 'mk_select=''AR'' and ar_cd='+QuotedStr(e_company_cd.Text);
         cds_head.Filtered := true;
       end;
    1: begin
         cds_head.Filter := 'mk_select=''GENERAL''';
         cds_head.Filtered := true;
       end;
  end;}
end;

procedure TFraCheckUp.Button1Click(Sender: TObject);
begin
  cds_head.Filtered := false;
end;

procedure TFraCheckUp.e_item_cdExit(Sender: TObject);
begin

  if lbc_type.Text<>'PE' then
  begin
    if e_item_cd.HISProperties.DataSource.DataSet.Locate(e_item_cd.HISProperties.ReturnValue, e_item_cd.Text, []) then
    begin
      e_fn_pay_cd.Text := e_item_cd.HISProperties.DataSource.DataSet.FieldByName('fn_cdopd').AsString;
    end;
  end
  else
  begin
    if e_item_cd.HISProperties.DataSource.DataSet.Locate(e_item_cd.HISProperties.ReturnValue, e_item_cd.Text, []) then
    begin
      e_fn_pay_cd.Text := e_item_cd.HISProperties.DataSource.DataSet.FieldByName('fn_cd').AsString;
    end;
  end;  
    
  if trim(e_item_thai.Text)='' then
  begin
    //if e_item_cd.HISProperties.DataSource.DataSet.Locate(e_item_cd.HISProperties.ReturnValue, e_item_cd.Text, []) then
    begin
      e_item_thai.Text := e_item_cd.HISProperties.DataSource.DataSet.FieldByName(e_item_cd.HISProperties.LookupField).AsString;
    end;
    {if lbc_type.Text='LAB' then
    begin
      e_item_cd.HISProperties.DataSource.DataSet.Locate('' := dm_master.ds_lab_code;
      e_item_cd.HISProperties.FieldsName := 'lb_cd;lb_des';
      //e_item_cd.HISProperties.ReturnValue := 'lb_cd';
      e_item_cd.HISProperties.ReturnValue := 'lb_des';
      e_item_cd.HISProperties.PrimaryKey := 'lb_cd';
    end
    else
    if lbc_type.Text='DF' then
    begin
      e_item_cd.HISProperties.DataSource := dm_master.ds_df_code;
      e_item_cd.HISProperties.FieldsName := 'df_cd;df_des';
      //e_item_cd.HISProperties.ReturnValue := 'df_cd';
      e_item_cd.HISProperties.ReturnValue := 'df_des';
      e_item_cd.HISProperties.PrimaryKey := 'df_cd';
    end
    else
    if lbc_type.Text='XRAY' then
    begin
      e_item_cd.HISProperties.DataSource := dm_master.ds_xray_code;
      e_item_cd.HISProperties.FieldsName := 'xr_cd;xr_des';
      //e_item_cd.HISProperties.ReturnValue := 'xr_cd';
      e_item_cd.HISProperties.ReturnValue := 'xr_des';
      e_item_cd.HISProperties.PrimaryKey := 'xr_cd';
    end
    else
    if lbc_type.Text='SERVICE' then
    begin
      e_item_cd.HISProperties.DataSource := dm_master.ds_service_code;
      e_item_cd.HISProperties.FieldsName := 'sv_cd;sv_des';
      //e_item_cd.HISProperties.ReturnValue := 'sv_cd';
      e_item_cd.HISProperties.ReturnValue := 'sv_des';
      e_item_cd.HISProperties.PrimaryKey := 'sv_cd';
    end;}
  end;

end;

procedure TFraCheckUp.cb_statusPropertiesChange(Sender: TObject);
begin
  //e_company_cd.Enabled := cb_status.ItemIndex = 0;
  Search;
  e_company_cd.Enabled := cb_status.ItemIndex=0;
end;

procedure TFraCheckUp.e_company_cdExit(Sender: TObject);
{var
  s: string;}
begin
  {if cb_status.ItemIndex=0 then
  begin
    s := cds_head.Filter;
    cds_head.Filter := s+' and ar_cd='+QuotedStr(e_company_cd.Text);
  end;}
  Search;
end;

procedure TFraCheckUp.Search;
var
  S: string;
begin
  SetPanalTextDef(Panel1, 2);
  SetPanalTextDef(Panel1, 1);
  if cb_status.ItemIndex=0 then
  begin
    s := '"select * from mkm_pack_h where mk_cmp_cd='+QtdStr(user.pb_cmp, ' and mk_select=''AR'' and ar_cd=')+
         QtdStr(e_company_cd.Text, ' and pack_h_sts<>''CENCEL''"');
    //s := 'select * from mkm_pack_h where mk_cmp_cd='+QtdStr(user.pb_cmp, ' and mk_select=''AR'' and ar_cd=')+
    //     QtdStr(e_company_cd.Text, ' and pack_h_sts<>''CENCEL''');
    //S := '"select * from mkm_pack_h";';
    //S := 'select * from mkm_pack_h';
  end
  else
  begin
    S := '"select * from mkm_pack_h where mk_cmp_cd='+QtdStr(user.pb_cmp, ' and mk_select=''GENERAL'' and ar_cd=')+
         QtdStr(e_company_cd.Text, ' and pack_h_sts<>''CENCEL''"');
  end;
  S := S+';"select * from mkm_pack_d where mk_cmp_cd=:mk_cmp_cd and mk_select=:mk_select and pack_cd=:pack_cd and ar_cd=:ar_cd and pack_d_sts<>''CANCEL'' "';

  cds_head.Data := cds_head.DataRequest(S);
  cds_detail.DataSetField := TDataSetField(cds_head.Fields[cds_head.FieldCount-1]);
    ac_add_h.Enabled := true;
  if cds_head.RecordCount=0 then
  begin
    ac_edit_h.Enabled := false;
    ac_delete_h.Enabled := false;
  end
  else
  begin
    ac_edit_h.Enabled := true;
    ac_delete_h.Enabled := true;
  end;
  ac_cancel_h.Enabled := false;
  ac_post_h.Enabled := false;

  ac_add_d.Enabled := true;
  if cds_detail.RecordCount=0 then
  begin
    ac_edit_d.Enabled := false;
    ac_delete_d.Enabled := false;
  end
  else
  begin
    ac_edit_d.Enabled := true;
    ac_delete_d.Enabled := true;
  end;
  ac_cancel_d.Enabled := false;
  ac_post_d.Enabled := false;

  DisableControl(Panel1, 2);
  DisableControl(Panel1, 1);

end;

procedure TFraCheckUp.de_endKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=vk_return then
  begin
    ac_post_h.Execute;
  end;
end;

end.
