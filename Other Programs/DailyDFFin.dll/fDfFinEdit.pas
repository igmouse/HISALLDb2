unit fDfFinEdit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, StdCtrls, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCurrencyEdit, Menus, cxLookAndFeelPainters, cxButtons, cxMaskEdit,
  cxButtonEdit, cxLabel, cxGroupBox, DBClient, DBCtrls, siComp,
  dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter;

type
  TfrmDfFinEdit = class(TForm)
    cxTabControl1: TcxTabControl;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    Label2: TLabel;
    cxTabControl2: TcxTabControl;
    Label1: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    Label3: TLabel;
    btnClose: TcxButton;
    cxGroupBox1: TcxGroupBox;
    cxLabel1: TcxLabel;
    cxDBButtonEdit1: TcxDBButtonEdit;
    cxGroupBox2: TcxGroupBox;
    cxLabel2: TcxLabel;
    cxGroupBox3: TcxGroupBox;
    cxDBTextEdit3: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    cxDBButtonEdit2: TcxDBButtonEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    Label4: TLabel;
    cxButtonEdit1: TcxButtonEdit;
    cxTextEdit1: TcxTextEdit;
    cxButtonEdit2: TcxButtonEdit;
    cxTextEdit2: TcxTextEdit;
    Label5: TLabel;
    cxLabel5: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel6: TcxLabel;
    cxButtonEdit3: TcxButtonEdit;
    cxButtonEdit4: TcxButtonEdit;
    cxTextEdit4: TcxTextEdit;
    cxTextEdit5: TcxTextEdit;
    Label6: TLabel;
    btnSave: TcxButton;
    cxTextEdit7: TcxTextEdit;
    cxTextEdit8: TcxTextEdit;
    cxCurrencyEdit1: TcxCurrencyEdit;
    cxCurrencyEdit2: TcxCurrencyEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    DBLookupComboBox3: TDBLookupComboBox;
    cds1: TClientDataSet;
    dcds1: TDataSource;
    cds2: TClientDataSet;
    dcds2: TDataSource;
    cds3: TClientDataSet;
    dcds3: TDataSource;
    siLang1: TsiLang;
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cxDBButtonEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxButtonEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxButtonEdit3KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBButtonEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBButtonEdit2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnSaveClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxButtonEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure cxButtonEdit4KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  //function ShowSearch(MainApp: TApplication; fdm: TCustomRemoteServer; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, fdr_cmp_cd, fdr_cd , far_cd, ftable :OleVariant ; R : TRect): TclientDataset; StdCall; External 'SearchData.dll';
  procedure SearchData(sender: TObject);

var
  frmDfFinEdit: TfrmDfFinEdit;
  sumamt: double;
  R : TRect;
  
implementation

uses fDfFin, CommonRef;

{$R *.dfm}

procedure SearchData(sender: TObject);
var c: TclientDataset;
begin
  windows.GetWindowRect(Twincontrol(sender).Handle, R);
  try
    c := ShowSearch(dlluser.dll_RemoteServer,
                    olevariant(form1.siLangDispatcher1.ActiveLanguage),
                    olevariant(dlluser.dll_user),
                    olevariant(dlluser.dll_use_cmp_cd),
                    olevariant(dlluser.dll_em_cmp_cd),
                    olevariant(dlluser.dll_em_cd ),
                    olevariant(dlluser.dll_dft_cmp_cd),
                    olevariant(dlluser.dll_dft_dep_cd),
                    olevariant(dlluser.dll_user_type),
                    olevariant(dlluser.dll_dr_cmp_cd),
                    olevariant(dlluser.dll_dr_cd),
                    olevariant(''),
                    olevariant(dlluser.dll_table),
                    R);
    if c<>nil then
       form1.cSearch.CloneCursor(c, false)
    else
       form1.cSearch.close;
  finally
    if c<>nil then
       c.Free;
  end;
end;

procedure TfrmDfFinEdit.cxDBButtonEdit1PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  dlluser.dll_table := 'emm_employee_d';
  Searchdata(Twincontrol(sender));
  if form1.csearch.active then
  begin
     if form1.csearch.Recordcount > 0 then
     begin
        if sender = cxDBButtonEdit1 then
        begin
           form1.fnt_recept_detail.Edit;
           form1.fnt_recept_detail.FieldByName('DR_CD').Value     := form1.csearch.fieldbyname('EM_CD').value;
           form1.fnt_recept_detail.FieldByName('DR_CMP_CD').Value := form1.csearch.fieldbyname('EM_CMP_CD').value;
           form1.fnt_recept_detail.FieldByName('DR_NAME').Value   := form1.csearch.fieldbyname('EM_FULLNAME').value;
        end else
        if sender = cxButtonEdit1 then
        begin
           cxButtonEdit1.Text := form1.csearch.fieldbyname('EM_CD').value;
           cxTextEdit7.Text   := form1.csearch.fieldbyname('EM_CMP_CD').value;
           cxTextEdit1.Text   := form1.csearch.fieldbyname('EM_FULLNAME').value;
        end else
        if sender = cxButtonEdit3 then
        begin
           cxButtonEdit3.Text := form1.csearch.fieldbyname('EM_CD').value;
           cxTextEdit8.Text   := form1.csearch.fieldbyname('EM_CMP_CD').value;
           cxTextEdit5.Text   := form1.csearch.fieldbyname('EM_FULLNAME').value;
        end;
        SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
     end;
     form1.csearch.Close;
  end;
end;

procedure TfrmDfFinEdit.cxDBButtonEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then begin
     s:='SELECT EMM_EMPLOYEE.EM_CMP_CD, EMM_EMPLOYEE.EM_CD ,'
       +' EMM_EMPLOYEE.PB_SEC_CMP_CD, EMM_EMPLOYEE.PB_SEC_CD, PBM_SECTION.PB_SEC_DES,'
       +' (EMM_EMPLOYEE.PB_PFX_DES||'' ''||EMM_EMPLOYEE.EM_NAME||'' ''||EMM_EMPLOYEE.EM_SNAME)EM_FULLNAME,'
       +' EMM_EMPLOYEE.DR_APPCASE_AMT,EMM_EMPLOYEE.DR_APPCASE_INTVL '
       +' FROM EMM_EMPLOYEE'
       +' LEFT JOIN PBM_SECTION ON PBM_SECTION.PB_SEC_CD = EMM_EMPLOYEE.PB_SEC_CD'
       +' AND PBM_SECTION.PB_SEC_CMP_CD = EMM_EMPLOYEE.PB_SEC_CMP_CD'
       +' WHERE EMM_EMPLOYEE.EM_TYPE = ''D'''
       +' AND EMM_EMPLOYEE.EM_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
       +' AND EMM_EMPLOYEE.EM_CD =';
     if sender = cxDBButtonEdit1 then
        s:=s+' '''+cxDBButtonEdit1.text+''''
     else
     if sender = cxButtonEdit1 then
        s:=s+' '''+cxButtonEdit1.text+''''
     else
     if sender = cxButtonEdit3 then
        s:=s+' '''+cxButtonEdit3.text+'''';
     form1.csearch.Data := form1.csearch.datarequest(s);
     if form1.csearch.IsEmpty then
        messagedlg('รหัสแพทย์ไม่ถูกต้อง',mterror,[mbok],0)
     else begin
        if sender = cxDBButtonEdit1 then
        begin
           form1.fnt_recept_detail.Edit;
           form1.fnt_recept_detail.FieldByName('DR_CD').Value     := form1.csearch.fieldbyname('EM_CD').value;
           form1.fnt_recept_detail.FieldByName('DR_CMP_CD').Value := form1.csearch.fieldbyname('EM_CMP_CD').value;
           form1.fnt_recept_detail.FieldByName('DR_NAME').Value   := form1.csearch.fieldbyname('EM_FULLNAME').value;
        end else
        if sender = cxButtonEdit1 then
        begin
           cxButtonEdit1.Text := form1.csearch.fieldbyname('EM_CD').value;
           cxTextEdit7.Text   := form1.csearch.fieldbyname('EM_CMP_CD').value;
           cxTextEdit1.Text   := form1.csearch.fieldbyname('EM_FULLNAME').value;
        end else
        if sender = cxButtonEdit3 then
        begin
           cxButtonEdit3.Text := form1.csearch.fieldbyname('EM_CD').value;
           cxTextEdit8.Text   := form1.csearch.fieldbyname('EM_CMP_CD').value;
           cxTextEdit5.Text   := form1.csearch.fieldbyname('EM_FULLNAME').value;
        end;
        SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
     end;
  end;
end;

procedure TfrmDfFinEdit.cxButtonEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  cxDBButtonEdit1KeyPress(sender,key);
end;

procedure TfrmDfFinEdit.cxButtonEdit3KeyPress(Sender: TObject;
  var Key: Char);
begin
  cxDBButtonEdit1KeyPress(sender,key);
end;

procedure TfrmDfFinEdit.cxDBButtonEdit2KeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then
  begin
    s := 'SELECT '
        +'DFM_AGREE.PB_CMP_CD,'
        +'DFM_AGREE.DR_CD,'
        +'DFM_AGREE.DR_CMP_CD,'
        +'DFM_AGREE.DF_CD,'
        +'DFM_AGREE.PRI_STD,'
        +'DFM_AGREE.PRI_MIN,'
        +'DFM_AGREE.PRI_MAX,'
        +'DFM_CODE.DF_DES,'
        +'DFM_CODE.DF_TYPE,'
        +'DFM_CODE.FN_CD '
        +'FROM DFM_AGREE '
        +'INNER JOIN DFM_CODE ON DFM_CODE.DF_CD = DFM_AGREE.DF_CD '
        +'WHERE DFM_AGREE.PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND DFM_AGREE.DR_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND DFM_AGREE.DR_CD = '''+cxDBButtonEdit1.Text+''' '
        +'AND DFM_AGREE.DF_CD = '''+cxDBButtonEdit2.Text+'''';
    form1.csearch.Data := form1.csearch.datarequest(s);
    if form1.csearch.RecordCount > 0 then
    begin
      form1.fnt_recept_detail.Edit;
      form1.fnt_recept_detail.FieldByName('DF_CD').Value  := form1.csearch.fieldbyname('DF_CD').value;
      form1.fnt_recept_detail.FieldByName('DF_DES').Value := form1.csearch.fieldbyname('DF_DES').value;
      SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
    end else
       messagedlg('แพทย์ไม่มีเงื่อนไขรหัสค่าแพทย์นี้ได้ หรือ รหัสค่าแพทย์ไม่ถูกต้อง',mterror,[mbok],0);
  end;
end;

procedure TfrmDfFinEdit.cxDBButtonEdit2PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  dlluser.dll_table := 'dfm_code';
  Searchdata(Twincontrol(sender));
  if form1.csearch.active then
  begin
     if form1.csearch.Recordcount > 0 then
     begin
        if sender = cxDBButtonEdit2 then
        begin
           form1.fnt_recept_detail.Edit;
           form1.fnt_recept_detail.FieldByName('DF_CD').Value  := form1.csearch.fieldbyname('DF_CD').value;
           form1.fnt_recept_detail.FieldByName('DF_DES').Value := form1.csearch.fieldbyname('DF_DES').value;
           form1.fnt_recept_detail.FieldByName('DF_AMT').Value := form1.csearch.fieldbyname('PRI_STD').value;
        end else
        if sender = cxButtonEdit2 then
        begin
           cxButtonEdit2.text   := form1.csearch.fieldbyname('DF_CD').value;
           cxTextEdit2.text     := form1.csearch.fieldbyname('DF_DES').value;
           cxCurrencyEdit1.Text := form1.csearch.fieldbyname('PRI_STD').value;
        end else
        if sender = cxButtonEdit4 then
        begin
           cxButtonEdit4.text   := form1.csearch.fieldbyname('DF_CD').value;
           cxTextEdit4.text     := form1.csearch.fieldbyname('DF_DES').value;
           cxCurrencyEdit2.Text := form1.csearch.fieldbyname('PRI_STD').value;
        end;
        SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
     end;
     form1.csearch.Close;
  end;
end;

procedure TfrmDfFinEdit.btnSaveClick(Sender: TObject);
var i:integer;
begin
  if messagedlg('คุณต้องการที่จะบันทึกข้อมูลหรือไม่',mtconfirmation,[mbyes,mbno],0) = mryes then
  begin
     if ((cxDBButtonEdit1.Text =  '') AND (cxDBButtonEdit2.Text <> '')) or
        ((cxDBButtonEdit1.Text <> '') AND (cxDBButtonEdit2.Text =  '')) or
        ((cxDBButtonEdit1.Text <> '') AND (cxDBButtonEdit2.Text <> '')  AND (cxDBCurrencyEdit2.Text = '')) or
        ((cxButtonEdit1.Text   =  '') AND (cxButtonEdit2.Text   <> '')) or
        ((cxButtonEdit1.Text   <> '') AND (cxButtonEdit2.Text   = ''))  or
        ((cxButtonEdit1.Text   <> '') AND (cxButtonEdit2.Text   <> '')  AND (cxCurrencyEdit1.Text = '')) or
        ((cxButtonEdit3.Text   =  '') AND (cxButtonEdit4.Text   <> '')) or
        ((cxButtonEdit3.Text   <> '') AND (cxButtonEdit4.Text   = ''))  or
        ((cxButtonEdit3.Text   <> '') AND (cxButtonEdit4.Text   <> '')  AND (cxCurrencyEdit2.Text = '')) then
     begin
        messagedlg('ข้อมูลที่จะบันทึกไม่สมบูรณ์',mterror,[mbok],0);
        exit;
     end;
     if (cxDBCurrencyEdit2.Value + cxCurrencyEdit1.Value + cxCurrencyEdit2.Value) > sumamt then
     begin
        messagedlg('ค่าแพทย์ที่บันทึกทั้งหมดจะต้องไม่มากกว่า จำนวนเงินช่องบนสุด',mterror,[mbok],0);
        form1.fnt_recept_detail.CancelUpdates;
        exit;
     end;
     // update current record
     s:='UPDATE ';
     if form1.fnt_recept_head.fieldbyname('IP_AN').asstring = '' then
        s:=s+'FNT_RECEPT_DETAIL_OPD '
     else
        s:=s+'FNT_RECEPT_DETAIL_IPD ';
     s:=s+'SET DR_CD = '''+form1.fnt_recept_detail.fieldbyname('DR_CD').asstring+''','
         +'DR_CMP_CD = '''+form1.fnt_recept_detail.fieldbyname('DR_CMP_CD').asstring+''','
         +'DR_WRK_TYPE = '''+form1.fnt_recept_detail.fieldbyname('DR_WRK_TYPE').asstring+''','
         +'DF_CD     = '''+form1.fnt_recept_detail.fieldbyname('DF_CD').asstring+''','
         +'DF_AMT    = '+form1.fnt_recept_detail.fieldbyname('DF_AMT').asstring+' '
         +'WHERE IDX_NO = '+form1.fnt_recept_detail.fieldbyname('IDX_NO').asstring+' ';
     form1.global.DataRequest(s);
     // insert new record 1
     i := 0;
     repeat
       i := i + 1;
       if (i = 1) and (trim(cxButtonEdit1.Text) <> '') or
          (i = 2) and (trim(cxButtonEdit3.Text) <> '') then
       begin
          s:='INSERT INTO ';

          if trim(form1.fnt_recept_head.fieldbyname('IP_AN').asstring) = '' then
             s:=s+'FNT_RECEPT_DETAIL_OPD( '
                 +'OP_VT_NO,'
                 +'OP_VT_DATE,'
                 +'OP_ASGN_NO,'
                 +'OP_ASGN_DATE,'
          else
             s:=s+'FNT_RECEPT_DETAIL_IPD( ';

          s:=s+'FN_CD,'
              +'REF_REC_NO,'
              +'OP_HN,'
              +'IP_AN,'
              +'FN_DOC_NO,'
              +'FN_DOC_TYPE,'
              +'FN_DISC_AMT,'
              +'FN_SERVCHR_AMT,'
              +'FN_STS,'
              +'PB_CMP_CD,'
              +'DR_CMP_CD,'
              +'DR_CD,'
              +'DF_CD,'
              +'DR_WRK_TYPE,'
              +'FN_PAY,'
              +'DF_AMT) '
              +'VALUES(';

           if trim(form1.fnt_recept_head.fieldbyname('IP_AN').asstring) = '' then
             s:=s+''+form1.fnt_recept_detail.fieldbyname('OP_VT_NO').asstring+','
                 +''''+formatdatetime('yyyy-mm-dd',form1.fnt_recept_detail.fieldbyname('OP_VT_DATE').value)+''','
                 +''+form1.fnt_recept_detail.fieldbyname('OP_ASGN_NO').asstring+','
                 +''''+formatdatetime('yyyy-mm-dd',form1.fnt_recept_detail.fieldbyname('OP_ASGN_DATE').value)+''',';

           s:=s+''''+form1.fnt_recept_detail.fieldbyname('FN_CD').asstring+''','
               +''+form1.fnt_recept_detail.fieldbyname('REF_REC_NO').asstring+','
               +''''+form1.fnt_recept_detail.fieldbyname('OP_HN').asstring+''','
               +''''+form1.fnt_recept_detail.fieldbyname('IP_AN').asstring+''','
               +''''+form1.fnt_recept_detail.fieldbyname('FN_DOC_NO').asstring+''','
               +''''+form1.fnt_recept_detail.fieldbyname('FN_DOC_TYPE').asstring+''','
               +''+form1.fnt_recept_detail.fieldbyname('FN_DISC_AMT').asstring+','
               +''+form1.fnt_recept_detail.fieldbyname('FN_SERVCHR_AMT').asstring+','
               +''''+form1.fnt_recept_detail.fieldbyname('FN_STS').asstring+''','
               +''''+form1.fnt_recept_detail.fieldbyname('PB_CMP_CD').asstring+''',';

          if i = 1 then
             s:=s+''''+cxTextEdit7.Text+''','
                 +''''+cxButtonEdit1.text+''','
                 +''''+cxButtonEdit2.Text+''','
                 +''''+cds2.fieldbyname('EM_WRK_TYPE').asstring+''','
                 +'0,'
                 +''+floattostr(cxCurrencyEdit1.EditValue)+')'
          else
             s:=s+''''+cxTextEdit8.Text+''','
                 +''''+cxButtonEdit3.text+''','
                 +''''+cxButtonEdit4.Text+''','
                 +''''+cds3.fieldbyname('EM_WRK_TYPE').asstring+''','
                 +'0,'
                 +''+floattostr(cxCurrencyEdit2.EditValue)+')';
          form1.global.DataRequest(s);
       end;
     until i = 2;
     form1.btnSearchClick(Sender);
     close;
  end;
end;

procedure TfrmDfFinEdit.FormCreate(Sender: TObject);
begin
  sumamt := form1.fnt_recept_detail.fieldbyname('FN_PAY').value;
  cds1.RemoteServer := dlluser.dll_RemoteServer;
  cds2.RemoteServer := dlluser.dll_RemoteServer;
  cds3.RemoteServer := dlluser.dll_RemoteServer;
  s:='SELECT EM_WRK_TYPE, EM_WRK_TYPE_DES '
    +'FROM EMM_WORK_TYPE ';
  cds1.Data := cds1.DataRequest(s);
  cds2.CloneCursor(cds1, false);
  cds3.CloneCursor(cds1, false);
end;

procedure TfrmDfFinEdit.cxButtonEdit2KeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then
  begin
    s := 'SELECT '
        +'DFM_AGREE.PB_CMP_CD,'
        +'DFM_AGREE.DR_CD,'
        +'DFM_AGREE.DR_CMP_CD,'
        +'DFM_AGREE.DF_CD,'
        +'DFM_AGREE.PRI_STD,'
        +'DFM_AGREE.PRI_MIN,'
        +'DFM_AGREE.PRI_MAX,'
        +'DFM_CODE.DF_DES,'
        +'DFM_CODE.DF_TYPE,'
        +'DFM_CODE.FN_CD '
        +'FROM DFM_AGREE '
        +'INNER JOIN DFM_CODE ON DFM_CODE.DF_CD = DFM_AGREE.DF_CD '
        +'WHERE DFM_AGREE.PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND DFM_AGREE.DR_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND DFM_AGREE.DR_CD = '''+cxButtonEdit1.Text+''' '
        +'AND DFM_AGREE.DF_CD = '''+cxButtonEdit2.Text+'''';
    form1.csearch.Data := form1.csearch.datarequest(s);
    if form1.csearch.RecordCount > 0 then
    begin
      cxTextEdit2.Text := form1.csearch.fieldbyname('DF_DES').value;
      SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
    end else
       messagedlg('แพทย์ไม่มีเงื่อนไขรหัสค่าแพทย์นี้ได้ หรือ รหัสค่าแพทย์ไม่ถูกต้อง',mterror,[mbok],0);
  end;
end;

procedure TfrmDfFinEdit.cxButtonEdit4KeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then
  begin
    s := 'SELECT '
        +'DFM_AGREE.PB_CMP_CD,'
        +'DFM_AGREE.DR_CD,'
        +'DFM_AGREE.DR_CMP_CD,'
        +'DFM_AGREE.DF_CD,'
        +'DFM_AGREE.PRI_STD,'
        +'DFM_AGREE.PRI_MIN,'
        +'DFM_AGREE.PRI_MAX,'
        +'DFM_CODE.DF_DES,'
        +'DFM_CODE.DF_TYPE,'
        +'DFM_CODE.FN_CD '
        +'FROM DFM_AGREE '
        +'INNER JOIN DFM_CODE ON DFM_CODE.DF_CD = DFM_AGREE.DF_CD '
        +'WHERE DFM_AGREE.PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND DFM_AGREE.DR_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND DFM_AGREE.DR_CD = '''+cxButtonEdit3.Text+''' '
        +'AND DFM_AGREE.DF_CD = '''+cxButtonEdit4.Text+'''';
    form1.csearch.Data := form1.csearch.datarequest(s);
    if form1.csearch.RecordCount > 0 then
    begin
      cxTextEdit4.Text := form1.csearch.fieldbyname('DF_DES').value;
      SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
    end else
       messagedlg('แพทย์ไม่มีเงื่อนไขรหัสค่าแพทย์นี้ได้ หรือ รหัสค่าแพทย์ไม่ถูกต้อง',mterror,[mbok],0);
  end;
end;

end.
