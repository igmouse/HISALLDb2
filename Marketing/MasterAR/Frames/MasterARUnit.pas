unit MasterARUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, Buttons, ComCtrls, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxDBEdit, cxMemo, cxMaskEdit, cxButtonEdit,
  HisComboBox, cxDropDownEdit, cxCalendar, cxCurrencyEdit, cxGraphics, DB,
  DBClient, ActnList, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Grids, DBGrids, cxPC, commonkhs, Menus, cxLookAndFeelPainters, cxButtons,
  Mask, DBCtrls, siComp, MConnect, SConnect,IniFiles;

type
  TFraMarterAR = class(TFrame)
    ActionList1: TActionList;
    at_insert: TAction;
    at_edit: TAction;
    at_delete: TAction;
    at_cancel: TAction;
    at_save: TAction;
    cds_marketing: TClientDataSet;
    ds_marketing: TDataSource;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Panel2: TPanel;
    Label1: TLabel;
    e_company_cd: THisButtonEdit;
    e_company_des: TcxTextEdit;
    Panel1: TPanel;
    b_insert: TcxButton;
    b_edit: TcxButton;
    b_delete: TcxButton;
    b_cancel: TcxButton;
    b_save: TcxButton;
    ScrollBox1: TScrollBox;
    cxPageControl2: TcxPageControl;
    ts_panel: TcxTabSheet;
    siLang1: TsiLang;
    SocketBC: TSocketConnection;
    QBccount: TClientDataSet;
    QBCExec: TClientDataSet;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label26: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label31: TLabel;
    Label33: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label38: TLabel;
    Label4: TLabel;
    Label51: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label9: TLabel;
    Label21: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label16: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    BitBtn12: TBitBtn;
    BitBtn13: TBitBtn;
    RadioGroup2: TRadioGroup;
    RadioGroup3: TRadioGroup;
    RadioGroup4: TRadioGroup;
    CheckBox1: TCheckBox;
    BitBtn19: TBitBtn;
    BitBtn18: TBitBtn;
    BitBtn10: TBitBtn;
    BitBtn11: TBitBtn;
    Label40: TLabel;
    Label39: TLabel;
    Edit19: TcxTextEdit;
    Label42: TcxTextEdit;
    Label41: TcxTextEdit;
    e_ctry_cd: THisButtonEdit;
    e_prov_cd: THisButtonEdit;
    e_ampr_cd: THisButtonEdit;
    e_dist_cd: THisButtonEdit;
    e_ctry_des: TcxTextEdit;
    e_prov_des: TcxTextEdit;
    e_ampr_des: TcxTextEdit;
    e_dist_des: TcxTextEdit;
    Label11: TLabel;
    Label13: TLabel;
    Edit24: THisButtonEdit;
    Edit2: TcxTextEdit;
    Edit3: TcxTextEdit;
    Edit4: TcxTextEdit;
    Edit6: TcxTextEdit;
    Edit7: TcxTextEdit;
    Edit8: TcxTextEdit;
    Edit9: TcxTextEdit;
    Edit14: TcxTextEdit;
    Edit15: TcxTextEdit;
    Edit16: TcxTextEdit;
    Edit17: TcxTextEdit;
    Edit18: TcxTextEdit;
    Edit25: TcxTextEdit;
    Edit30: TcxTextEdit;
    Label27: TcxTextEdit;
    Edit5: TcxTextEdit;
    Edit36: TcxTextEdit;
    Edit11: TcxTextEdit;
    Edit13: TcxTextEdit;
    Edit20: TcxTextEdit;
    Edit21: TcxTextEdit;
    Edit31: TcxTextEdit;
    Edit32: TcxTextEdit;
    Edit33: TcxTextEdit;
    Edit34: TcxTextEdit;
    Edit35: TcxTextEdit;
    Edit39: TcxTextEdit;
    Edit40: TcxTextEdit;
    Edit41: TcxTextEdit;
    Edit38: TcxTextEdit;
    Edit37: TcxTextEdit;
    Label15: TLabel;
    Edit1: TcxTextEdit;
    procedure at_insertExecute(Sender: TObject);
    procedure at_editExecute(Sender: TObject);
    procedure at_cancelExecute(Sender: TObject);
    procedure e_ctry_cdExit(Sender: TObject);
    procedure e_prov_cdExit(Sender: TObject);
    procedure e_ampr_cdExit(Sender: TObject);
    procedure at_saveExecute(Sender: TObject);
    procedure e_cmp_typeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Edit26Exit(Sender: TObject);
    procedure Edit27Exit(Sender: TObject);
    procedure Edit28Exit(Sender: TObject);
    procedure e_company_cdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure b_deleteClick(Sender: TObject);
  private
    { Private declarations }
    FOwner: TComponent;
    FForm: TForm;
    FARMasterNev: TNevigator;
  public
    { Public declarations }
    procedure Init;
    procedure SaveAdd;
    procedure SaveEdit;
    procedure ClearText;
    procedure ClearText1;
    procedure EnableText;
    procedure DisableText;
    procedure EditModified(Active: boolean);
    procedure GetAR(cds: TClientDataSet);
    constructor Create(AOwner: TComponent); override;
    procedure Loaded; override;
  end;

implementation

uses DMMarketingUnit, MasterMarketingUnit;

{$R *.dfm}

var
  mydate: TDateTime;
  s: string;
procedure TFraMarterAR.Init;
var
  F: TIniFile;
begin
  //pc_ar.ActivePageIndex := 0;
  DisableText;
  ClearText;
  ClearText1;
  at_edit.Enabled := true;
  at_insert.Enabled := true;
  at_delete.Enabled := true;
  at_cancel.Enabled := false;
  at_save.Enabled := false;
  FARMasterNev := ntNone;
  //===================
  Path := ExtractFilePath(paramstr(0));
  F := TIniFile.Create(Path+'KHSConfig.ini');
  try
    SocketBC.Connected:=false;
    SocketBC.Host := F.ReadString('SERVER2','Server2','200.1.1.7');
    SocketBC.Port := F.ReadInteger('SERVER2','Port',8889);
  finally
    F.Free;
  end;
  //===================

end;

procedure TFraMarterAR.at_insertExecute(Sender: TObject);
begin
  at_edit.Enabled   := false;
  at_insert.Enabled := false;
  at_delete.Enabled := false;
  at_cancel.Enabled := true;
  at_save.Enabled   := true;
  e_company_cd.Enabled := false;
  edit1.Enabled     := true;
  EnableControl(ts_panel, 0);
  ClearText1;
  EnableText;

  FARMasterNev := ntAdd;
end;

procedure TFraMarterAR.GetAR(cds: TClientDataSet);
begin
  //e_cmp_cd.Text := cds.cds_marketing.FieldByName('').AsString;
end;
procedure TFraMarterAR.ClearText1;
begin
Edit1.Clear;
Edit2.Clear;
Edit3.Clear;
Edit4.Clear;
Edit25.Clear;
e_ctry_cd.Clear;
e_ctry_des.Clear;
e_prov_cd.Clear;
e_prov_des.Clear;
e_ampr_cd.Clear;
e_ampr_des.Clear;
e_dist_cd.Clear;
e_dist_des.Clear;
Edit30.Clear;
Edit36.Clear;
Edit8.Clear;
Edit9.Clear;
Edit24.Clear;
Label27.Clear;
Edit6.Clear;
Edit7.Clear;
Edit5.Clear;
Edit14.Clear;
Edit15.Clear;
Edit16.Clear;
Edit17.Clear;
Edit18.Clear;
Edit37.Clear;
Label41.Clear;
Edit38.Clear;
Label42.Clear;
Edit20.Clear;
Edit21.Clear;
Edit11.Clear;
Edit13.Clear;
Edit40.Clear;
Edit39.Clear;
Edit41.Clear;
Edit32.Clear;
Edit31.Clear;
Edit33.Clear;
Edit34.Clear;
Edit35.Clear;
end;


procedure TFraMarterAR.ClearText;
begin
  SetPanalTextDef(ts_panel, 1);
  {SetPanalTextDef(ts_general, 0);
  SetPanalTextDef(ts_general, 1);

  SetPanalTextDef(ts_company_add, 0);
  SetPanalTextDef(ts_company_add, 1);

  SetPanalTextDef(ts_company_bill, 0);
  SetPanalTextDef(ts_company_bill, 1);

  SetPanalTextDef(ts_time_sch, 0);
  SetPanalTextDef(ts_time_sch, 1);

  SetPanalTextDef(ts_send, 0);
  SetPanalTextDef(ts_send, 1);

  SetPanalTextDef(ts_condition, 0);
  SetPanalTextDef(ts_condition, 1);

  SetPanalTextDef(ts_note, 0);
  SetPanalTextDef(ts_note, 1);}
end;

procedure TFraMarterAR.EnableText;
begin
  EnableControl(ts_panel, 1);
  //EnableControl(ts_general, 0);
  {EnableControl(ts_general, 1);

  //EnableControl(ts_company_add, 0);
  EnableControl(ts_company_add, 1);

  //EnableControl(ts_company_bill, 0);
  EnableControl(ts_company_bill, 1);

  //EnableControl(ts_time_sch, 0);
  EnableControl(ts_time_sch, 1);

  //EnableControl(ts_send, 0);
  EnableControl(ts_send, 1);

  //EnableControl(ts_condition, 0);
  EnableControl(ts_condition, 1);

  //EnableControl(ts_note, 0);
  EnableControl(ts_note, 1);}
end;

procedure TFraMarterAR.at_editExecute(Sender: TObject);
begin

  at_edit.Enabled := false;
  at_insert.Enabled := false;
  at_delete.Enabled := false;
  at_cancel.Enabled := true;
  at_save.Enabled := true;
  EnableControl(ts_panel, 0);
  e_company_cd.Enabled := false;
  edit1.Enabled     := false;

  //ClearText;
  //EnableText;
  //e_cmp_cd.Enabled := false;
  FARMasterNev := ntEdit;
end;

procedure TFraMarterAR.at_cancelExecute(Sender: TObject);
begin
  ClearText1;
  at_edit.Enabled := true;
  at_insert.Enabled := true;
  at_delete.Enabled := true;
  at_cancel.Enabled := false;
  at_save.Enabled := false;
  DisableText;
  //cds_marketing.FieldByNameClose;
  FARMasterNev := ntNone;
  e_company_cd.Enabled := true;
  edit1.Enabled     := false;

end;

procedure TFraMarterAR.DisableText;
begin
  {DisableControl(ts_company_add, 1);
  DisableControl(ts_company_bill, 1);
  DisableControl(ts_condition, 1);
  DisableControl(ts_general, 1);
  DisableControl(ts_note, 1);
  DisableControl(ts_send, 1);
  DisableControl(ts_time_sch, 1);}
  DisableControl(ts_panel, 1);
end;

procedure TFraMarterAR.e_ctry_cdExit(Sender: TObject);
begin
  {if trim(e_ctry_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    e_prov_cd.HISProperties.CommandDef := 'pb_ctry_cd='+QuotedStr(e_ctry_cd.HISProperties.PrimaryKeyValue);
    e_prov_cd.ExitControl;
    e_ampr_cd.ExitControl;
    e_dist_cd.ExitControl;
  end;}
end;

procedure TFraMarterAR.e_prov_cdExit(Sender: TObject);
begin
  {if trim(e_prov_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    e_ampr_cd.HISProperties.CommandDef := e_prov_cd.HISProperties.CommandDef+' and pb_prov_cd='+QuotedStr(e_prov_cd.HISProperties.PrimaryKeyValue);
    e_ampr_cd.ExitControl;
    e_dist_cd.ExitControl;
  end;}
end;

procedure TFraMarterAR.e_ampr_cdExit(Sender: TObject);
begin
  {if trim(e_ampr_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    e_dist_cd.HISProperties.CommandDef := e_ampr_cd.HISProperties.CommandDef+' and pb_ampr_cd='+QuotedStr(e_ampr_cd.HISProperties.PrimaryKeyValue);
    e_dist_cd.ExitControl;
  end;}

end;

constructor TFraMarterAR.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FOwner := AOwner;
end;

procedure TFraMarterAR.Loaded;
begin
  FForm := TForm(FOwner);
  inherited Loaded;
end;

procedure TFraMarterAR.at_saveExecute(Sender: TObject);

begin
  {case FARMasterNev of
    ntAdd: begin
             SaveAdd;
           end;
    ntEdit: begin
              SaveEdit;
            end;
  end;}
if (trim(Edit1.text)='')or(trim(Edit3.Text)='')then
   begin
   showmessage('  กรุณาใส่รหัสและชื่อให้ครบ  ');
   exit;
   end;

if trim(Edit19.Text)='' then Edit19.Text:='0';
if trim(Edit34.Text)='' then Edit34.Text:='0';
if trim(Edit35.Text)='' then Edit35.Text:='0';
case FARMasterNev of
    ntAdd: begin
            MyDate:= GetDateTimeFromServer(TSocketConnection(MarketingFrm.Marketing.MICS.RemoteServer));
            S := 'Select count(*)no FROM bcar WHERE code = '''+Edit1.text+'''';
            dm_marketing.Qcount.RemoteServer := TSocketConnection(MarketingFrm.Marketing.MICS.RemoteServer);

            dm_marketing.Qcount.Data:=dm_marketing.Qcount.DataRequest(s);
            if  dm_marketing.Qcount.Fieldbyname('no').Value> 0 then
                begin
                showmessage('รหัสบริษัทซ้ำ !');
                exit;
                end;
            s := 'insert into bcar (code,name1,name2,firstname,defdeliveryaddr,'
            +'defcontactcode,contactname,deftransport,billaddress,workaddress,'
            +'telephone,fax,debtlimit1,debtlimit2,taxno,'
            +'typecode,groupcode,groupofdebt,persontype,custstatus,'
            +'activestatus,mapposition_x,mapposition_y,confirmcode,confirmdatetime,'
            +'disc_opd,disc_opddes,disc_ipd,disc_ipddes,send1'
            +',send2,send3,send4,send5,memo1'
            +',memo2,begincontract,endcontract,ar_type_cd,ar_ctry_cd'
            +',ar_prov_cd,ar_ampr_cd,ar_dist_cd,ar_post_cd,ar_address'
            +',opd_disc_cd,ipd_disc_cd,datecontract_sts,empno,pb_user,pb_now) '
            +'values ('''+Edit1.Text+''','''+edit3.Text+''','''+edit4.Text+''','''+edit2.Text+''','''+edit31.text+''' '
            +','''+edit32.text+''','''+Edit5.Text+''','''+edit33.text+''','''+edit6.text+''','''+edit7.text+''''
            +','''+edit8.text+''','''+edit9.text+''','+edit34.text+','+edit35.text+','''+edit36.text+''''
            +','''+edit39.text+''','''+edit40.text+''','''+edit41.text+''','+inttostr(RadioGroup2.itemindex)+','+inttostr(RadioGroup3.itemindex)+''
            +','+inttostr(RadioGroup4.itemindex)+','+inttostr(-1)+','+inttostr(-1)+','''+user.pb_user+''','''+formatdatetime('yyyy-mm-dd hh:mm:ss',MyDate)+''''
            +',0,'''+edit11.text+''',0,'''+edit13.text+''','''+edit14.text+''''
            +','''+edit15.text+''','''+edit16.text+''','''+edit17.text+''','''+edit18.text+''','''+edit20.text+''''
            +','''+edit21.text+''','''+formatdatetime('yyyy-mm-dd 00:00:00',DateTimePicker1.date)+''','''+formatdatetime('yyyy-mm-dd 00:00:00',DateTimePicker2.date)+''','''+edit24.text+''','''+e_ctry_cd.text+''''
            +','''+e_prov_cd.text+''','''+e_ampr_cd.text+''','''+e_dist_cd.text+''','''+edit30.text+''','''+edit25.text+''''
            +','''+edit37.text+''','''+edit38.text+''',''Y'','+edit19.text+','''+user.pb_user+''','''+formatdatetime('yyyy-mm-dd hh:mm:ss',mydate)+''')';
            dm_marketing.cds_update.RemoteServer := TSocketConnection(MarketingFrm.Marketing.MICS.RemoteServer);
            dm_marketing.cds_update.datarequest(s);
           end;
    ntEdit:begin
            s:='update bcar set name1='''+edit3.Text+''',name2='''+edit4.Text+''',firstname='''+edit2.Text+''',defdeliveryaddr='''+edit31.text+''','
            +'defcontactcode='''+edit32.text+''',contactname='''+Edit5.Text+''',deftransport='''+edit33.text+''',billaddress='''+edit6.text+''',workaddress='''+edit7.text+''','
            +'telephone='''+edit8.text+''',fax='''+edit9.text+''',debtlimit1='+edit34.text+',debtlimit2='+edit35.text+',taxno='''+edit36.text+''','
            +'typecode='''+edit39.text+''',groupcode='''+edit40.text+''',groupofdebt='''+edit41.text+''',persontype='+inttostr(RadioGroup2.itemindex)+',custstatus='+inttostr(RadioGroup3.itemindex)+','
            +'activestatus='+inttostr(RadioGroup4.itemindex)+',mapposition_x='+inttostr(-1)+',mapposition_y='+inttostr(-1)+',confirmcode='''+user.pb_user+''',confirmdatetime='''+formatdatetime('yyyy-mm-dd hh:mm:ss',MyDate)+''','
            +'disc_opd=0,disc_opddes='''+edit11.text+''',disc_ipd=0,disc_ipddes='''+edit13.text+''',send1='''+edit14.text+''''
            +',send2='''+edit15.text+''',send3='''+edit16.text+''',send4='''+edit17.text+''',send5='''+edit18.text+''',memo1='''+edit20.text+''''
            +',memo2='''+edit21.text+''',begincontract='''+formatdatetime('yyyy-mm-dd 00:00:00',DateTimePicker1.date)+''',endcontract='''+formatdatetime('yyyy-mm-dd 00:00:00',DateTimePicker2.date)+''',ar_type_cd='''+edit24.text+''',ar_ctry_cd='''+e_ctry_cd.text+''''
            +',ar_prov_cd='''+e_prov_cd.text+''',ar_ampr_cd='''+e_ampr_cd.text+''',ar_dist_cd='''+e_dist_cd.text+''',ar_post_cd='''+edit30.text+''',ar_address='''+edit25.text+''''
            +',opd_disc_cd='''+edit37.text+''',ipd_disc_cd='''+edit38.text+''',datecontract_sts=''Y'',empno='+edit19.text+',pb_user='''+user.pb_user+''',pb_now='''+formatdatetime('yyyy-mm-dd hh:mm:ss',mydate)+''' '
            +'  where code = '''+edit1.Text+''' ';
            dm_marketing.cds_update.RemoteServer := TSocketConnection(MarketingFrm.Marketing.MICS.RemoteServer);
            dm_marketing.cds_update.datarequest(s);
           end;
  end;

  try
    s:='select count(*) as no from BCAR where Code='''+trim(Edit1.Text)+'''';
    QBccount.close;
    QBccount.Data:=QBccount.DataRequest(s);
    if QBccount.FieldByName('NO').value=0 then
       begin
       s:='insert into bcar(code,name1,name2,workaddress,billaddress,Telephone,Fax,activestatus)'
       +'values('''+Edit1.Text+''','''+Edit3.Text+''','''+Edit4.Text+''','''+Edit25.Text+''','''+Edit25.Text+''','''+Edit8.Text+''','''+Edit9.Text+''',''1'')';
       end
    else
       begin
       s:='update bcar set name1='''+Edit3.Text+''',name2='''+Edit4.Text+''',workaddress='''+Edit25.Text+''',billaddress='''+Edit25.Text+''',Telephone='''+Edit8.Text+''',Fax='''+Edit9.Text+''',activestatus=''1'' where code='''+Edit1.Text+''' ';
       end;

    QBCExec.datarequest(s);
  except

  end;    


  at_edit.Enabled := true;
  at_insert.Enabled := true;
  at_delete.Enabled := true;
  at_cancel.Enabled := false;
  at_save.Enabled := false;
  DisableText;
  //e_cmp_type.EditModified := false;
  FARMasterNev := ntnone;
  e_company_cd.Enabled := true;
  showmessage(' บันทึกเรียบร้อยแล้ว ');
  
end;

procedure TFraMarterAR.e_cmp_typeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(FForm.Handle, Key, Shift);
end;

procedure TFraMarterAR.EditModified(Active: boolean);
begin
  NoneEditModified(ts_panel, Active, 1);
  {NoneEditModified(ts_general, Active, 1);
  NoneEditModified(ts_company_add, Active, 1);
  NoneEditModified(ts_company_bill, Active, 1);
  NoneEditModified(ts_time_sch, Active, 1);
  NoneEditModified(ts_send, Active, 1);
  NoneEditModified(ts_condition, Active, 1);
  NoneEditModified(ts_note, Active, 1);}
end;

procedure TFraMarterAR.SaveAdd;
var
  s: string;
begin
  {s := 'insert into ar_invoice ('+
  //s := 'insert into bcar('+
       'AR_CD, AR_COMPANY_TYPE, AR_NAME_THAI, AR_NAME_ENG, AR_INV_ADDR, AR_TAXNO, AR_TYPE_CD, '+
       'AR_ADD1, AR_CTRY_CD, AR_PROV_CD, AR_DIST_CD, AR_SUBDIST_CD, AR_POST_CD, AR_TEL, AR_FAX, '+
       'AR_ADD2, AR_CTRY_CD2, AR_PROV_CD2, AR_DIST_CD2, AR_SUBDIST_CD2, AR_POST_CD2, AR_TEL2, AR_FAX2, '+
       'AR_BEGIN_CNT, AR_END_CNT, AR_DISC_OPD, AR_DISC_IPD, AR_OPD_LIMIT, AR_IPD_LIMIT, '+
       'AR_SEND1, AR_SEND2, AR_SEND3, AR_SEND4, AR_SEND5, '+
       'AR_CONDITION1, AR_CONDITION2, '+
       'AR_MEMO1, AR_MEMO2)values('+
       QtdStr(e_cmp_cd)+
       QtdStr(e_cmp_type)+
       QtdStr(e_cmp_thai)+
       QtdStr(e_cmp_eng)+
       QtdStr(mm_bill_addr)+
       QtdStr(e_tax_no)+
       QtdStr(e_cmp_type_cd)+
       
       QtdStr(e_add1)+
       QtdStr(e_ctry_cd)+
       QtdStr(e_prov_cd)+
       QtdStr(e_ampr_cd)+
       QtdStr(e_dist_cd)+
       QtdStr(e_post)+
       QtdStr(e_tel)+
       QtdStr(e_fax)+

       QtdStr(e_add2)+
       QtdStr(e_ctry_cd2)+
       QtdStr(e_prov_cd2)+
       QtdStr(e_ampr_cd2)+
       QtdStr(e_dist_cd2)+
       QtdStr(e_post2)+
       QtdStr(e_tel2)+
       QtdStr(e_fax2)+
       
       QtdStr(e_begindate)+
       QtdStr(e_enddate)+
       QtdStr(e_dis_opd)+
       QtdStr(e_dis_ipd)+
       QtdStr(e_max_opd)+
       QtdStr(e_max_ipd)+
       
       QtdStr(e_send1)+
       QtdStr(e_send2)+
       QtdStr(e_send3)+
       QtdStr(e_send4)+
       QtdStr(e_send5)+
       
       QtdStr(mm_condition1)+
       QtdStr(mm_condition2)+

       QtdStr(mm_memo1)+
       QtdStr(mm_memo2, ')');

  dm_marketing.cds_update.DataRequest(s);
  }
end;

procedure TFraMarterAR.SaveEdit;
var
  s: string;
begin
  {s :=  QtdStrNull('AR_CD', e_cmp_cd)+
          QtdStrNull('AR_COMPANY_TYPE', e_cmp_type)+
          QtdStrNull('AR_NAME_THAI', e_cmp_thai)+
          QtdStrNull('AR_NAME_ENG', e_cmp_eng)+
          QtdStrNull('AR_INV_ADDR', mm_bill_addr)+
          QtdStrNull('AR_TAXNO', e_tax_no)+
          QtdStrNull('AR_TYPE_CD', e_cmp_type_cd)+

          QtdStrNull('AR_ADD1', e_add1)+
          QtdStrNull('AR_CTRY_CD', e_ctry_cd)+
          QtdStrNull('AR_PROV_CD', e_prov_cd)+
          QtdStrNull('AR_DIST_CD', e_ampr_cd)+
          QtdStrNull('AR_SUBDIST_CD', e_dist_cd)+
          QtdStrNull('AR_POST_CD', e_post)+
          QtdStrNull('AR_TEL', e_tel)+
          QtdStrNull('AR_FAX', e_fax)+

          QtdStrNull('AR_ADD2', e_add2)+
          QtdStrNull('AR_CTRY_CD2', e_ctry_cd2)+
          QtdStrNull('AR_PROV_CD2', e_prov_cd2)+
          QtdStrNull('AR_DIST_CD2', e_ampr_cd2)+
          QtdStrNull('AR_SUBDIST_CD2', e_dist_cd2)+
          QtdStrNull('AR_POST_CD2', e_post2)+
          QtdStrNull('AR_TEL2', e_tel2)+
          QtdStrNull('AR_FAX2', e_fax2)+

          QtdStrNull('AR_BEGIN_CNT', 'yyyy-mm-dd 00:00:00', e_begindate)+
          QtdStrNull('AR_END_CNT', 'yyyy-mm-dd 00:00:00', e_enddate)+
          QtdStrNull('AR_DISC_OPD', e_dis_opd)+
          QtdStrNull('AR_DISC_IPD', e_dis_ipd)+
          QtdStrNull('AR_OPD_LIMIT', e_max_opd)+
          QtdStrNull('AR_IPD_LIMIT', e_max_ipd)+

          QtdStrNull('AR_SEND1', e_send1)+
          QtdStrNull('AR_SEND2', e_send2)+
          QtdStrNull('AR_SEND3', e_send3)+
          QtdStrNull('AR_SEND4', e_send4)+
          QtdStrNull('AR_SEND5', e_send5)+

          QtdStrNull('AR_CONDITION1', mm_condition1)+
          QtdStrNull('AR_CONDITION2', mm_condition2)+

          QtdStrNull('AR_MEMO1', mm_memo1)+
          QtdStrNull('AR_MEMO2', mm_memo2);

    if s<>'' then
    begin
      s := 'update ar_invoice set '+CutOffQtdStr(s)+' where AR_REC_NO='+cds_marketing.FieldByName('AR_REC_NO').AsString;
      //s := 'update bcar set '+CutOffQtdStr(s)+' where AR_REC_NO='+cds_marketing.FieldByName('AR_REC_NO').AsString;
      dm_marketing.cds_update.DataRequest(s);
      //memo1.Text := s;
      EditModified(false);
    end;}
end;

procedure TFraMarterAR.Edit26Exit(Sender: TObject);
begin
  if trim(e_ctry_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    e_prov_cd.HISProperties.CommandDef := 'pb_ctry_cd='+QuotedStr(e_ctry_cd.HISProperties.PrimaryKeyValue);
    e_prov_cd.Text := '';
    e_ampr_cd.Text := '';
    e_dist_cd.Text := '';
    e_prov_des.Text := '';
    e_ampr_des.Text := '';
    e_dist_des.Text := '';
  end;
end;

procedure TFraMarterAR.Edit27Exit(Sender: TObject);
begin
  if trim(e_prov_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    e_ampr_cd.HISProperties.CommandDef := e_prov_cd.HISProperties.CommandDef+' and pb_prov_cd='+QuotedStr(e_prov_cd.HISProperties.PrimaryKeyValue);
    e_ampr_cd.Text := '';
    e_dist_cd.Text := '';
    e_ampr_des.Text := '';
    e_dist_des.Text := '';
  end;
end;

procedure TFraMarterAR.Edit28Exit(Sender: TObject);
begin
  if trim(e_ampr_cd.HISProperties.PrimaryKeyValue)<>'' then
  begin
    e_dist_cd.HISProperties.CommandDef := e_ampr_cd.HISProperties.CommandDef+' and pb_ampr_cd='+QuotedStr(e_ampr_cd.HISProperties.PrimaryKeyValue);
    e_dist_cd.Text := '';
    e_dist_des.Text := '';
    
  end;
end;

procedure TFraMarterAR.e_company_cdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if key=13 then
   begin
   //if FARMasterNev <> ntNone then exit;
  //Edit1.Text   := cds_marketing.cds_marketing.('CODE').asstring;
  //cds_marketing.CommandText := 'select * from ar_invoice where ar_cd='+QuotedStr(e_company_cd.Text);
  cds_marketing.CommandText := 'select * from bcar where code='+QuotedStr(e_company_cd.Text);
  cds_marketing.Data := cds_marketing.DataRequest(cds_marketing.CommandText);
  if cds_marketing.IsEmpty then exit;  
  Edit1.Text   := cds_marketing.FieldByName('CODE').asstring;
  Edit2.Text   := cds_marketing.FieldByName('FIRSTNAME').asstring;
  Edit3.Text   := cds_marketing.FieldByName('NAME1').asstring;
  Edit4.Text   := cds_marketing.FieldByName('NAME2').asstring;
  Edit5.Text   := cds_marketing.FieldByName('CONTACTNAME').asstring;
  edit25.text  := cds_marketing.FieldByName('AR_ADDRESS').asstring;
  //Label34.text := cds_marketing.FieldByName('PB_CTRY_DES').asstring;
  //Label35.text := cds_marketing.FieldByName('PB_PROV_DES').asstring;
  //Label36.text := cds_marketing.FieldByName('PB_AMPR_DES').asstring;
  //Label37.text := cds_marketing.FieldByName('PB_DIST_DES').asstring;
  e_ctry_cd.text  := cds_marketing.FieldByName('AR_CTRY_CD').asstring;
  e_prov_cd.text  := cds_marketing.FieldByName('AR_PROV_CD').asstring;
  e_ampr_cd.text  := cds_marketing.FieldByName('AR_AMPR_CD').asstring;
  e_dist_cd.text  := cds_marketing.FieldByName('AR_DIST_CD').asstring;
  edit30.text  := cds_marketing.FieldByName('AR_POST_CD').asstring;
  Edit8.Text   := cds_marketing.FieldByName('TELEPHONE').asstring;
  Edit9.Text   := cds_marketing.FieldByName('FAX').asstring;
  edit24.text  := cds_marketing.FieldByName('AR_TYPE_CD').asstring;
  //Label27.text := cds_marketing.FieldByName('MK_TYPE_DES').asstring;
  Edit6.Text   := cds_marketing.FieldByName('BillAddress').asstring;
  Edit7.Text   := cds_marketing.FieldByName('WorkAddress').asstring;
  Edit34.text  := cds_marketing.FieldByName('debtlimit1').value;
  Edit35.Text  := cds_marketing.FieldByName('debtlimit2').value;
  Edit36.Text  := cds_marketing.FieldByName('taxno').asstring;
  Edit39.text  := cds_marketing.FieldByName('typecode').asstring;
  Edit40.Text  := cds_marketing.FieldByName('groupcode').asstring;
  Edit41.Text  := cds_marketing.FieldByName('groupofdebt').asstring;
  RadioGroup2.ItemIndex := cds_marketing.FieldByName('persontype').value;
  RadioGroup3.ItemIndex := cds_marketing.FieldByName('custstatus').value;
  RadioGroup4.ItemIndex := cds_marketing.FieldByName('activestatus').value;
  Edit31.text := cds_marketing.FieldByName('defdeliveryaddr').asstring;
  Edit32.Text := cds_marketing.FieldByName('defcontactcode').asstring;
  Edit33.Text := cds_marketing.FieldByName('deftransport').asstring;
  edit11.text := cds_marketing.FieldByName('DISC_OPDDES').asstring;
  edit13.text := cds_marketing.FieldByName('DISC_IPDDES').asstring;

  //Edit10.Text := cds_marketing.FieldByName('DISC_OPD').asstring;

  //edit12.text := cds_marketing.FieldByName('DISC_IPD').asstring;
  //edit13.text := cds_marketing.FieldByName('DISC_IPDDES').asstring;
  edit14.text := cds_marketing.FieldByName('SEND1').asstring;
  edit15.text := cds_marketing.FieldByName('SEND2').asstring;
  edit16.text := cds_marketing.FieldByName('SEND3').asstring;
  edit17.text := cds_marketing.FieldByName('SEND4').asstring;
  edit18.text := cds_marketing.FieldByName('SEND5').asstring;
  edit20.text := cds_marketing.FieldByName('MEMO1').asstring;
  edit21.text := cds_marketing.FieldByName('MEMO2').asstring;
  //edit22.text := cds_marketing.FieldByName('BEGINCONTRACT').asstring;
  //edit23.text := cds_marketing.FieldByName('ENDCONTRACT').asstring;

  //edit22.text := cds_marketing.FieldByName('begindate').asstring;
  //edit23.text := cds_marketing.FieldByName('enddate').asstring;
  mydate := GetDateTimeFromServer(TSocketConnection(MarketingFrm.Marketing.MICS.RemoteServer));
  if cds_marketing.FieldByName('DATECONTRACT_STS').Asstring = '' then
    begin
      CheckBox1.Checked := False;
      DateTimePicker1.DateTime := MyDate;
      DateTimePicker2.DateTime := MyDate;
    end
  else
    begin
      CheckBox1.Checked := True;
      DateTimePicker1.DateTime := cds_marketing.FieldByName('BEGINCONTRACT').Value;
      DateTimePicker2.DateTime := cds_marketing.FieldByName('ENDCONTRACT').Value;
    end;
  edit37.text := cds_marketing.FieldByName('OPD_DISC_CD').asstring;
  edit38.text := cds_marketing.FieldByName('IPD_DISC_CD').asstring;

  {e_ctry_cd.ExitControl;
  e_prov_cd.ExitControl;
  e_ampr_cd.ExitControl;
  e_dist_cd.ExitControl;

  e_ctry_cd2.ExitControl;
  e_prov_cd2.ExitControl;
  e_ampr_cd2.ExitControl;
  e_dist_cd2.ExitControl;}
  //EditModified(false);     }

   end;
end;

procedure TFraMarterAR.b_deleteClick(Sender: TObject);
begin
if MessageDlg('  คุณต้องการจะลบรหัสที่ '+Edit1.Text+' หรือไม่ ? ', mtConfirmation, [mbYes, mbNo],0) = mrYes then
   begin
   s:='delete from bcar where code='''+Edit1.Text+''' ';
   dm_marketing.cds_update.RemoteServer := TSocketConnection(MarketingFrm.Marketing.MICS.RemoteServer);
   dm_marketing.cds_update.datarequest(s);
   QBCExec.datarequest(s);
   showmessage(' ลบเรียบร้อยแล้ว ');
   end;
end;

end.
