unit fDfFin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, DB, DBClient, Buttons, ExtCtrls,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxPC,
  Menus, cxLookAndFeelPainters, cxButtons, cxLabel, cxTextEdit,
  cxButtonEdit, cxContainer, cxMaskEdit, cxDropDownEdit, cxCheckBox, CommonRef,
  cxDBEdit, cxCurrencyEdit, siComp, cxDBLabel, cxVGrid, MConnect,
  SConnect, dxSkinsCore, dxSkinsDefaultPainters, AdvPanel,
  dxSkinscxPCPainter;

const WM_MyMsg = WM_User + 200;  

type
  TfrmDfFin = class(TForm)
    cxTabControl2: TcxTabControl;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabControl1: TcxTabControl;
    cxDBTextEdit1: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    cxLabel5: TcxLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    cxLabel13: TcxLabel;
    cxDBTextEdit11: TcxDBTextEdit;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1FN_DESTHI: TcxGridDBColumn;
    cxGrid1DBTableView1FN_CD: TcxGridDBColumn;
    cxGrid1DBTableView1FN_PAY: TcxGridDBColumn;
    cxGrid1DBTableView1DR_NAME: TcxGridDBColumn;
    cxGrid1DBTableView1DF_CD: TcxGridDBColumn;
    cxGrid1DBTableView1DF_DES: TcxGridDBColumn;
    cxTabControl3: TcxTabControl;
    cxLabel1: TcxLabel;
    edt_doctype: TcxButtonEdit;
    cxEditText1: TcxTextEdit;
    cxLabel2: TcxLabel;
    edt_docno: TcxMaskEdit;
    btnSearch: TcxButton;
    btnClear: TcxButton;
    btnClose: TcxButton;
    cxGrid1DBTableView1PB_REC_DES: TcxGridDBColumn;
    cxGrid1DBTableView1CHECK: TcxGridDBColumn;
    dfm_agree: TClientDataSet;
    siLang1: TsiLang;
    cxDBLabel1: TcxDBLabel;
    cxLabel9: TcxLabel;
    cxTextEdit2: TcxTextEdit;
    cxTextEdit3: TcxTextEdit;
    cxTextEdit4: TcxTextEdit;
    cxTextEdit5: TcxTextEdit;
    btnPayAll: TcxButton;
    btnPaySome: TcxButton;
    btnDelPayAll: TcxButton;
    btnDelPaySome: TcxButton;
    cxGrid1DBTableView1DF_AMT: TcxGridDBColumn;
    cxGrid1DBTableView1FN_OVR: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    cxStyle7: TcxStyle;
    cxStyle8: TcxStyle;
    cxStyle9: TcxStyle;
    cxStyle10: TcxStyle;
    cxStyle11: TcxStyle;
    cxStyle12: TcxStyle;
    cxStyle13: TcxStyle;
    cxStyle14: TcxStyle;
    cxStyle15: TcxStyle;
    cxStyle16: TcxStyle;
    cxStyle17: TcxStyle;
    cxStyle18: TcxStyle;
    cxStyle19: TcxStyle;
    cxStyle20: TcxStyle;
    cxStyle21: TcxStyle;
    cxStyle22: TcxStyle;
    cxStyle23: TcxStyle;
    cxStyle24: TcxStyle;
    cxStyle25: TcxStyle;
    cxStyle26: TcxStyle;
    cxStyle27: TcxStyle;
    cxStyle28: TcxStyle;
    cxStyle29: TcxStyle;
    cxStyle30: TcxStyle;
    cxStyle31: TcxStyle;
    cxStyle32: TcxStyle;
    global: TClientDataSet;
    pb_message: TClientDataSet;
    sysdate: TClientDataSet;
    delta: TClientDataSet;
    delta1: TClientDataSet;
    delta2: TClientDataSet;
    pbm_cmp: TClientDataSet;
    dpbm_cmp: TDataSource;
    delta3: TClientDataSet;
    pbm_depart: TClientDataSet;
    dpbm_depart: TDataSource;
    siLangDispatcher1: TsiLangDispatcher;
    cSearch: TClientDataSet;
    dcSearch: TDataSource;
    dfnm_doc_type: TDataSource;
    fnm_doc_type: TClientDataSet;
    fnt_recept_head: TClientDataSet;
    dfnt_recept_head: TDataSource;
    dfnt_recept_detail: TDataSource;
    fnt_recept_detail: TClientDataSet;
    cxDBTextEdit2: TcxDBTextEdit;
    cxTextEdit1: TcxTextEdit;
    SocketConnection: TSocketConnection;
    cxStyle33: TcxStyle;
    AdvPanel1: TAdvPanel;
    edtPeriodNo: TcxButtonEdit;
    cxLabel4: TcxLabel;
    edtPeriodYear: TcxTextEdit;
    cxLabel10: TcxLabel;
    edtPeriodDate: TcxTextEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButtonEdit1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnSearchClick(Sender: TObject);
    procedure edt_doctypeKeyPress(Sender: TObject; var Key: Char);
    procedure edt_docnoKeyPress(Sender: TObject; var Key: Char);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure cxGrid1DBTableView1CHECKPropertiesChange(Sender: TObject);
    procedure btnConfirmDropDownMenuPopup(Sender: TObject;
      var APopupMenu: TPopupMenu; var AHandled: Boolean);
    procedure btnCancelDropDownMenuPopup(Sender: TObject;
      var APopupMenu: TPopupMenu; var AHandled: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPayAllClick(Sender: TObject);
    procedure btnPaySomeClick(Sender: TObject);
    procedure btnDelPayAllClick(Sender: TObject);
    procedure btnDelPaySomeClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure edt_doctypePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure edtPeriodNoPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure edtPeriodNoPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure insert_dftdaily(sender: TObject);
    procedure delete_dftdaily(sender: TObject);
  end;

  function ShowDfFin(MainApp: TApplication; fdm: TCustomRemoteServer; fcon: TConServer; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype :OleVariant): OleVariant; StdCall;
  function ShowSearch(fdm: TCustomRemoteServer; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, fdr_cmp_cd, fdr_cd , far_cd , ftable :OleVariant ; R : TRect): TclientDataset; StdCall; External 'SearchData.dll';
  function CloseForm(MainApp: TApplication): Boolean; stdcall;
  procedure SearchData(sender: TObject);
  
var
  frmDfFin: TfrmDfFin;
  Form1: TfrmDfFin;
  s:string;
  strdate,enddate:Tdate;
  
implementation

uses FFindDoc, fDfFinEdit;

{$R *.dfm}

function ShowDfFin(MainApp: TApplication; fdm: TCustomRemoteServer; fcon: TConServer; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype :OleVariant): OleVariant; StdCall;
begin
  Application              := MainApp;
  dlluser.dll_RemoteServer := fdm;
  dlluser.dll_user         := fuser;
  dlluser.dll_use_cmp_cd   := fuse_cmp;
  dlluser.dll_em_cmp_cd    := femp_cmp;
  dlluser.dll_em_cd        := femp;
  dlluser.dll_dft_cmp_cd   := fdftcmp;
  dlluser.dll_dft_dep_cd   := fdftdep;
  dlluser.dll_user_type    := fusertype;
  dlluser.dll_lang         := strtoint(flang);
  ConServer.port           := fcon.port;
  ConServer.address        := fcon.address;
  ConServer.ServerNAME     := fcon.ServerNAME;
  Form1 := TfrmDfFin.Create(Application);
  Form1.Show;
end;

function CloseForm(MainApp: TApplication): Boolean; stdcall;
var Action: TCloseAction;
    Sender: TObject;
begin
  if form1 <> nil then
  begin
    Application := MainApp;
    form1.FormClose(Sender, Action);
  end;
end;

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

procedure TfrmDfFin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  form1.free;
  form1 := nil;
end;

procedure TfrmDfFin.cxButtonEdit1PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  dlluser.dll_table := 'emm_period_d';
  Searchdata(Twincontrol(sender));
  if csearch.active then
  begin
    if csearch.Recordcount > 0 then
    begin
      edtPeriodNo.text   := csearch.fieldbyname('EM_PAY_NO').asstring;
      edtPeriodYear.Text := csearch.fieldbyname('EM_PAY_YR').asstring;
      edtPeriodDate.Text := 'เริ่ม '+ csearch.fieldbyname('EM_STR_DATE').asstring +' ถึง '+ csearch.fieldbyname('EM_END_DATE').asstring;
      strdate            := csearch.fieldbyname('EM_STR_DATE').value;
      enddate            := csearch.fieldbyname('EM_END_DATE').value;
      SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
    end;
    csearch.close;
  end;
end;

procedure TfrmDfFin.btnSearchClick(Sender: TObject);
var mr: TModalResult;
begin
   cxtextedit1.Text := '';
   cxtextedit2.Text := '';
   cxtextedit3.Text := '';
   cxtextedit4.Text := '';
   cxtextedit5.Text := '';
   if (edt_doctype.text <> '') and (edt_docno.text <> '') then
   begin
      s:='SELECT FNT_RECEPT_HEAD.PB_CMP_CD, FNT_RECEPT_HEAD.FN_DOC_DATE, FNT_RECEPT_HEAD.FN_DOC_NO, FNT_RECEPT_HEAD.PB_NOW,'
        +'FNT_RECEPT_HEAD.FN_DOC_TYPE, FNT_RECEPT_HEAD.OP_HN, OPM_PT_LOCAL.OP_HN_LOCAL, FNT_RECEPT_HEAD.OP_VT_DATE,'
        +'FNT_RECEPT_HEAD.OP_VT_NO, FNT_RECEPT_HEAD.OP_ASGN_DATE,OPT_ASSIGN.OP_ASGN_TIME, FNT_RECEPT_HEAD.OP_ASGN_NO,'
        +'FNT_RECEPT_HEAD.IP_AN, FNT_RECEPT_HEAD.IP_AN_CMP_CD, FNT_RECEPT_HEAD.IP_RM_CD,'
        +'FNT_RECEPT_HEAD.FN_TOTAL, FNT_RECEPT_HEAD.FN_PAID_STS,FNT_RECEPT_HEAD.PB_DEP_CD,'
        +'FNT_RECEPT_HEAD.FN_DOC_STS, FNT_RECEPT_HEAD.FN_PAY_STS, FNT_RECEPT_HEAD.PROCESS_STS, FNT_RECEPT_HEAD.PROCESS_DATE,'
        +'FNT_RECEPT_HEAD.AR_CD, AR.NAME2, FNT_RECEPT_HEAD.FN_DISC_AMT, FNT_RECEPT_HEAD.OP_ASGN_STS,'
        +'FNT_RECEPT_HEAD.FN_PAY_CD, FNM_PAY.FN_PAY_DES, FNT_RECEPT_HEAD.DF_DOC_NO,FNT_RECEPT_HEAD.DF_DOC_TYPE,'
        +'FNT_RECEPT_HEAD.FN_DIAGNOSIS,FNT_RECEPT_HEAD.IP_RM_TYPE_CD, FNT_RECEPT_HEAD.USER_DOC_CANCEL,'
        +'FNT_RECEPT_HEAD.DATE_DOC_CANCEL, FNT_RECEPT_HEAD.PROCESS_DATE2,FNT_RECEPT_HEAD.FN_PAY_STS,FNM_PAY.FN_PAY_DES,PBM_RECORD_STATUS.PB_REC_DES, '
        +'IPT_VISIT.IP_ADM_DATE, IPT_VISIT.IP_ADM_TIME, IPT_VISIT.IP_DISCHR_DATE, IPT_VISIT.IP_DISCHR_TIME, '
        +'FNT_RECEPT_HEAD.FN_PAID_DES, FNT_RECEPT_HEAD.FN_PAID_CD, '
        +'(OPM_PT.PB_PFX_DES||'' ''||OP_NAME||'' ''||OP_SNAME) AS PT_NAME '
        +'FROM FNT_RECEPT_HEAD '
        +'INNER JOIN OPM_PT_LOCAL ON FNT_RECEPT_HEAD.PB_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD AND FNT_RECEPT_HEAD.OP_HN = OPM_PT_LOCAL.OP_HN '
        +'INNER JOIN OPM_PT ON FNT_RECEPT_HEAD.OP_HN = OPM_PT.OP_HN '
        +'LEFT JOIN OPT_ASSIGN ON (FNT_RECEPT_HEAD.PB_CMP_CD = OPT_ASSIGN.PB_CMP_CD AND FNT_RECEPT_HEAD.OP_ASGN_NO = OPT_ASSIGN.OP_ASGN_NO AND FNT_RECEPT_HEAD.OP_ASGN_DATE = OPT_ASSIGN.OP_ASGN_DATE) '
        +'INNER JOIN FNM_PAY ON FNT_RECEPT_HEAD.FN_PAY_CD = FNM_PAY.FN_PAY_CD '
        +'LEFT  JOIN IPT_VISIT ON FNT_RECEPT_HEAD.PB_CMP_CD = IPT_VISIT.IP_CMP_CD AND FNT_RECEPT_HEAD.IP_AN = IPT_VISIT.IP_AN '
        +'LEFT  JOIN PBM_RECORD_STATUS ON FNT_RECEPT_HEAD.FN_PAY_STS = PBM_RECORD_STATUS.PB_REC_CD '
        +'LEFT  JOIN AR ON FNT_RECEPT_HEAD.AR_CD = AR.CODE '
        +'WHERE FNT_RECEPT_HEAD.PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND FNT_RECEPT_HEAD.FN_DOC_TYPE = '''+edt_doctype.text+''' '
        +'AND FNT_RECEPT_HEAD.FN_DOC_NO   = '''+edt_docno.Text+'''';
      fnt_recept_head.data := fnt_recept_head.datarequest(s);
      if form1.fnt_recept_head.IsEmpty then
      begin
         fnt_recept_head.Close;
         fnt_recept_detail.Close;
         messagedlg('ไม่พบเอกสารการเงินตามที่ต้องการ',mterror,[mbok],0);
      end else
      begin
         if fnt_recept_head.fieldbyname('FN_PAY_STS').Value = 'CANCEL' then
         begin
           btnPayAll.Enabled     := false;
           btnPaySome.Enabled    := false;
           btnDelPayAll.Enabled  := false;
           btnDelPaySome.Enabled := false;
         end else
         begin
           btnPayAll.Enabled     := true;
           btnPaySome.Enabled    := true;
           btnDelPayAll.Enabled  := true;
           btnDelPaySome.Enabled := true;
         end;
         // select dr_name and room
         if form1.fnt_recept_head.FieldByName('IP_AN').AsString = '' then
         begin
           s:='SELECT (OPT_ASSIGN.DR_CD||'' : ''||EMM_EMPLOYEE.PB_PFX_DES||'' ''||EMM_EMPLOYEE.EM_NAME||'' ''||EMM_EMPLOYEE.EM_SNAME)DR_NAME '
             +'FROM OPT_ASSIGN '
             +'INNER JOIN EMM_EMPLOYEE ON OPT_ASSIGN.DR_CMP_CD = EMM_EMPLOYEE.EM_CMP_CD AND OPT_ASSIGN.DR_CD = EMM_EMPLOYEE.EM_CD '
             +'WHERE EM_CMP_CD = '''+fnt_recept_head.FieldByName('PB_CMP_CD').asstring+''' '
             +'AND OPT_ASSIGN.OP_ASGN_NO = '+fnt_recept_head.FieldByName('OP_ASGN_NO').asstring+' '
             +'AND OPT_ASSIGN.OP_ASGN_DATE = '''+formatdatetime('yyyy-mm-dd',fnt_recept_head.FieldByName('OP_ASGN_DATE').value)+''' ';
           cSearch.Data := cSearch.DataRequest(s);
           cxtextedit1.Text := cSearch.fieldbyname('DR_NAME').asstring;
         end
         else
         begin
           s:='SELECT (IPT_VISIT.IP_ATT_DR1||'' : ''||EMM_EMPLOYEE.PB_PFX_DES||'' ''||EMM_EMPLOYEE.EM_NAME||'' ''||EMM_EMPLOYEE.EM_SNAME)DR_NAME, '
             +'IPT_VISIT.IP_ADM_DATE, IPT_VISIT.IP_ADM_TIME, IPT_VISIT.IP_DISCHR_DATE,IPT_VISIT.IP_DISCHR_TIME '
             +'FROM IPT_VISIT '
             +'INNER JOIN EMM_EMPLOYEE ON IPT_VISIT.IP_CMP_CD = EMM_EMPLOYEE.EM_CMP_CD AND IPT_VISIT.IP_ATT_DR1 = EMM_EMPLOYEE.EM_CD '
             +'WHERE IPT_VISIT.IP_CMP_CD = '''+fnt_recept_head.FieldByName('PB_CMP_CD').asstring+''' '
             +'AND IPT_VISIT.IP_AN = '''+fnt_recept_head.FieldByName('IP_AN').asstring+''' ';
           cSearch.Data := cSearch.DataRequest(s);
           cxtextedit1.Text := cSearch.fieldbyname('DR_NAME').asstring;
           cxtextedit2.Text := cSearch.fieldbyname('IP_ADM_DATE').asstring;
           cxtextedit3.Text := cSearch.fieldbyname('IP_ADM_TIME').asstring;
           cxtextedit4.Text := cSearch.fieldbyname('IP_DISCHR_DATE').asstring;
           cxtextedit5.Text := cSearch.fieldbyname('IP_DISCHR_TIME').asstring;
         end;
         //
         s:='SELECT '' '' AS CHECK, FNT_RECEPT_DETAIL.IDX_NO, FNT_RECEPT_DETAIL.FN_CD, FNT_RECEPT_DETAIL.REF_REC_NO,'
           +'FNT_RECEPT_DETAIL.OP_HN, FNT_RECEPT_DETAIL.IP_AN, FNT_RECEPT_DETAIL.OP_VT_NO, FNT_RECEPT_DETAIL.OP_VT_DATE,'
           +'FNT_RECEPT_DETAIL.OP_ASGN_NO, FNT_RECEPT_DETAIL.OP_ASGN_DATE,FNT_RECEPT_DETAIL.FN_DOC_NO,'
           +'FNT_RECEPT_DETAIL.PB_CMP_CD, FNT_RECEPT_DETAIL.DR_WRK_TYPE, FNT_RECEPT_DETAIL.FN_DOC_TYPE,'
           +'FNT_RECEPT_DETAIL.IP_AN, FNM_CODE.FN_DESTHI,'
           +'CASE WHEN FNT_RECEPT_DETAIL.DF_AMT > 0 THEN '
           +'  CASE WHEN FNT_RECEPT_DETAIL.FN_PAY > FNT_RECEPT_DETAIL.DF_AMT THEN '
           +'         FNT_RECEPT_DETAIL.DF_AMT '
           +'       ELSE '
           +'         FNT_RECEPT_DETAIL.FN_PAY + FNT_RECEPT_DETAIL.FN_DISC_AMT '
           +'  END '
           +'ELSE 0 '
           +'END AS DF_AMT, '
         {  +'CASE WHEN value(FNT_RECEPT_DETAIL.DF_AMT,0) = 0 THEN '
           +'     FNT_RECEPT_DETAIL.FN_PAY + FNT_RECEPT_DETAIL.FN_DISC_AMT '
           +'     WHEN FNT_RECEPT_DETAIL.DF_AMT > 0 THEN
           +'     FNT_RECEPT_DETAIL.FN_PAY + FNT_RECEPT_DETAIL.FN_DISC_AMT '
           +'ELSE FNT_RECEPT_DETAIL.FN_PAY END AS FN_PAY,' }
           +'FNT_RECEPT_DETAIL.FN_PAY + FNT_RECEPT_DETAIL.FN_DISC_AMT FN_PAY,'
           +'CASE WHEN FNT_RECEPT_DETAIL.DF_AMT > 0 THEN '
           +'     (FNT_RECEPT_DETAIL.FN_PAY + FNT_RECEPT_DETAIL.FN_DISC_AMT) - FNT_RECEPT_DETAIL.DF_AMT '
           +'ELSE 0 END AS FN_OVR,'
           +'FNT_RECEPT_DETAIL.FN_DISC_AMT,'
           +'FNT_RECEPT_DETAIL.FN_SERVCHR_AMT,'
           +'FNT_RECEPT_DETAIL.FN_STS,'
           +'PBM_RECORD_STATUS.PB_REC_DES,'
           +'FNT_RECEPT_DETAIL.DR_CD,'
           +'FNT_RECEPT_DETAIL.DR_CMP_CD,'
           +'FNT_RECEPT_DETAIL.DF_CD,'
           +'DFM_CODE.DF_DES,'
           +'(FNT_RECEPT_DETAIL.DR_CD||'' > ''||EMM_EMPLOYEE.PB_PFX_DES||'' ''||EMM_EMPLOYEE.EM_NAME||'' ''||EMM_EMPLOYEE.EM_SNAME)DR_NAME ';
         if (fnt_recept_head.fieldbyname('IP_AN').Value = '')  OR
            (fnt_recept_head.fieldbyname('IP_AN').Value = NULL) then
            s:=s+'FROM FNT_RECEPT_DETAIL_OPD '
         else
            s:=s+'FROM FNT_RECEPT_DETAIL_IPD ';
         s:=s+'FNT_RECEPT_DETAIL '
            +'LEFT JOIN  FNM_CODE ON FNT_RECEPT_DETAIL.FN_CD = FNM_CODE.FN_CD '
            +'LEFT JOIN  EMM_EMPLOYEE ON FNT_RECEPT_DETAIL.DR_CMP_CD = EMM_EMPLOYEE.EM_CMP_CD AND FNT_RECEPT_DETAIL.DR_CD = EMM_EMPLOYEE.EM_CD '
            +'LEFT JOIN  DFM_CODE ON FNT_RECEPT_DETAIL.DF_CD = DFM_CODE.DF_CD '
            +'LEFT JOIN  PBM_RECORD_STATUS ON PBM_RECORD_STATUS.PB_REC_CD = FNT_RECEPT_DETAIL.FN_STS '
            +'WHERE FNT_RECEPT_DETAIL.PB_CMP_CD = '''+fnt_recept_head.fieldbyname('PB_CMP_CD').Value+''' '
            +'AND FNT_RECEPT_DETAIL.FN_DOC_TYPE = '''+fnt_recept_head.fieldbyname('FN_DOC_TYPE').Value+''' '
            +'AND FNT_RECEPT_DETAIL.FN_DOC_NO   = '''+fnt_recept_head.fieldbyname('FN_DOC_NO').Value+''' '
            +'ORDER BY FNT_RECEPT_DETAIL.DR_CD ASC,FNT_RECEPT_DETAIL.DF_CD DESC ';
         fnt_recept_detail.data := fnt_recept_detail.datarequest(s);
      end;
   end else
   begin
     if sender <> nil then
     begin
       try
         frmFindDoc := TfrmFindDoc.Create(application);
         mr := frmFindDoc.ShowModal;
       finally
         frmFindDoc.Free;
         if mr = 2 then
           btnSearchClick(nil);
       end;
     end;  
   end;
end;

procedure TfrmDfFin.insert_dftdaily(sender: TObject);
var dfamt,hpamt:double;
begin
  s:='SELECT DFM_AGREE.PB_CMP_CD,'
    +'DFM_AGREE.DR_CD,'
    +'DFM_AGREE.DR_CMP_CD,'
    +'DFM_AGREE.DF_CD,'
    +'DFM_AGREE.PRI_STD,'
    +'DFM_AGREE.PRI_MIN,'
    +'DFM_AGREE.PRI_MAX,'
    +'DFM_AGREE.PRI_MIN1,'
    +'DFM_AGREE.PRI_MAX1,'
    +'DFM_AGREE.PRI_HOL_MIN,'
    +'DFM_AGREE.PRI_HOL_MAX,'
    +'DFM_AGREE.DF_AMT,'
    +'DFM_AGREE.SV_AMT,'
    +'DFM_AGREE.DF1_AMT,'
    +'DFM_AGREE.SV1_AMT,'
    +'DFM_CODE.DF_CUT_AMT,'
    +'DFM_AGREE.DF_TYPE,'
    +'DFM_AGREE.DF_CALC_TYPE,'
    +'DFM_AGREE.DF_DR_TYPE,'
    +'DFM_AGREE.DF_TIME_TYPE,'
    +'DFM_AGREE.PRI_OR_SSN,'
    +'DFM_AGREE.PRI_OTH_AMT,'
    +'DFM_AGREE.PRI_OTH_MIN,'
    +'DFM_AGREE.PRI_OTH_MAX,'
    +'DFM_AGREE.PRI_MAX_XTRA,'
    +'DFM_AGREE.PRI_MAX_XTRA_TYPE '
    +'FROM DFM_AGREE '
    +'INNER JOIN DFM_CODE ON DFM_CODE.DF_CD = DFM_AGREE.DF_CD '
    +'WHERE '
    +'DFM_AGREE.PB_CMP_CD = '''+fnt_recept_detail.fieldbyname('PB_CMP_CD').value+''' AND '
    +'DFM_AGREE.DR_CD     = '''+fnt_recept_detail.fieldbyname('DR_CD').value+''' AND '
    +'DFM_AGREE.DR_CMP_CD = '''+fnt_recept_detail.fieldbyname('DR_CMP_CD').value+''' AND '
    +'DFM_AGREE.DF_CD     = '''+fnt_recept_detail.fieldbyname('DF_CD').Value+'''';
  dfm_agree.Data := dfm_agree.DataRequest(s);
  if dfm_agree.IsEmpty then
  begin
    MessageDlg('กรุณาตรวจสอบข้อมูลเงื่อนไขการจ่ายค่าแพทย์ของแพทย์ท่านนี้ ',mtError, [mbOK], 0);
    btnSearchClick(sender);
    exit;
  end;
  {if dm.QDfgrpDF_STS.Value='1' then
  begin
  if (dm.qIpkeepDF_CD.Value = 'RHI') and (dm.QDfgrpPRI_MAX_XTRA_TYPE.value = '1') and (dm.QDfgrpPRI_MIN.value > 0 ) then
    begin
      if (dfamttemp > dm.QDfgrpPRI_MIN.value) then
         begin
         dfamttemp := dm.qipkeepdf_amt.Value - dm.QDfgrpPRI_MIN.value;
         dfamt:= ((dfamttemp*dm.QDfgrpDF_AMT.Value)/100);
         fnamt:= ((dfamttemp*dm.QDfgrpsvc_AMT.Value)/100);
         end
      else
         begin
         dfamt:=0;
         fnamt:=0;
         end
    end
  else
    begin
    dfamt:= ((dfamttemp*dm.QDfgrpDF_AMT.Value)/100);
    fnamt:= ((dfamttemp*dm.QDfgrpsvc_AMT.Value)/100);
    end
  end
  else
  if dm.QDfgrpDF_STS.Value='2' then
  begin
  dfamt:=dm.QDfgrpDF_AMT.Value;
  fnamt:=dm.QDfgrpsvc_AMT.Value;
  end
  else
  if dm.QDfgrpDF_STS.Value='3' then
  begin
  dfamt:=dfamttemp+((dfamttemp*dm.QDfgrpDF_AMT.Value)/100);
  end
  else
  if dm.QDfgrpDF_STS.Value='4' then
  begin
  if dfamttemp >= dm.QDfgrpPRI_MAX.value then
    begin
      dfamt:= dm.QDfgrpDF1_AMT.Value;
      fnamt:= 0;
    end else
      begin
        dfamt:= dm.QDfgrpDF_AMT.Value;
        fnamt:= 0;
      end;
  end
  else
  if dm.QDfgrpDF_STS.Value='5' then
  begin
  dfamt:=dfamttemp+dm.QDfgrpDF_AMT.Value;
  end
  else
  if dm.QDfgrpDF_STS.Value='6' then
  begin
  dfamt:= ((dm.QDfgrpPRI_MIN.Value*dm.QDfgrpDF_AMT.Value)/100);
  fnamt:= ((dm.QDfgrpPRI_MIN.Value*dm.QDfgrpsvc_AMT.Value)/100);
  end
  else
  if dm.QDfgrpDF_STS.Value='7' then
  begin
  if dfamttemp >= dm.QDfgrpPRI_MAX.value then
    begin
      dfamt:= (dfamttemp*dm.QDfgrpDF1_AMT.Value)/100;
      fnamt:= (dfamttemp*dm.QDfgrpSVC1_AMT.Value)/100;
    end else
      begin
        dfamt:= (dfamttemp*dm.QDfgrpDF_AMT.Value)/100;
        fnamt:= (dfamttemp*dm.QDfgrpSVC_AMT.Value)/100;
      end;
  end;
  fntot := fnamt;
  dfover:=dm.qipkeepfn_amt.Value-dfamttemp;}
  case dfm_agree.fieldbyname('DF_CALC_TYPE').asinteger of
  1: begin
       dfamt := (fnt_recept_detail.fieldbyname('DF_AMT').value * dfm_agree.fieldbyname('DF_AMT').Value) / 100;
       hpamt := (fnt_recept_detail.fieldbyname('DF_AMT').value * dfm_agree.fieldbyname('SV_AMT').Value) / 100;
     end;
  2: begin
       if fnt_recept_detail.fieldbyname('DF_AMT').Value = 0 then
       begin
         dfamt := 0;
         hpamt := fnt_recept_detail.fieldbyname('FN_PAY').Value;
       end else
       begin
         dfamt := dfm_agree.fieldbyname('DF_AMT').Value;
         hpamt := fnt_recept_detail.fieldbyname('FN_PAY').Value - dfm_agree.fieldbyname('DF_AMT').Value;
       end;  
     end;
 3,4:begin
       if fnt_recept_detail.fieldbyname('DF_AMT').Value = fnt_recept_detail.fieldbyname('FN_PAY').Value then
       begin
         if fnt_recept_detail.fieldbyname('FN_OVR').value > 0 then
         begin
           dfamt := ((fnt_recept_detail.fieldbyname('FN_OVR').value - fnt_recept_detail.fieldbyname('DF_AMT').value) * 83.33) / 100;
           hpamt := ((fnt_recept_detail.fieldbyname('FN_OVR').value - fnt_recept_detail.fieldbyname('DF_AMT').value) * 16.67) / 100;
         end else
         begin
           if trim(edt_doctype.text) = '001' then
           begin
             dfamt := (fnt_recept_detail.fieldbyname('DF_AMT').value * 83.33) / 100;
             hpamt := (fnt_recept_detail.fieldbyname('DF_AMT').value * 16.67) / 100;
           end else
           begin
             {if trim(fnt_recept_head.fieldbyname('IP_AN').asstring) <> '' then
             begin
               dfamt := (fnt_recept_detail.fieldbyname('DF_AMT').value * 80) / 100;
               hpamt := (fnt_recept_detail.fieldbyname('DF_AMT').value * 20) / 100;
             end else }
             begin
               dfamt := fnt_recept_detail.fieldbyname('DF_AMT').Value;
               hpamt := fnt_recept_detail.fieldbyname('FN_PAY').Value - fnt_recept_detail.fieldbyname('DF_AMT').Value;
             end;
           end
         end;
       end else
       begin
         dfamt := fnt_recept_detail.fieldbyname('DF_AMT').Value;
         hpamt := fnt_recept_detail.fieldbyname('FN_PAY').Value - fnt_recept_detail.fieldbyname('DF_AMT').Value;
       end;
     end;
  end;
  s:='INSERT INTO DFT_DAILY('
    +'PB_CMP_CD,'
    +'DF_REC_DATE,'
    +'DF_TRN_DATE,'
    +'DF_TRN_TIME,'
    +'DR_CMP_CD,'
    +'DR_CD,'
    +'DF_CD,'
    +'FN_AMT,'
    +'DF_PAY_AMT,'
    +'DF_AMT,'
    +'HP_AMT,'
    +'DR_WRK_TYPE,'
    +'OP_HN,';
    if fnt_recept_head.fieldbyname('IP_AN').Value = '' then
    begin
      s:=s+'OP_VT_DATE,'
          +'OP_VT_NO,'
          +'OP_ASGN_DATE,'
          +'OP_ASGN_NO,';
    end;
 s:=s+'IP_CMP_CD,'
    +'IP_AN,'
    +'FN_PAY_CD,'
    +'FN_DOC_DATE,'
    +'FN_DOC_TYPE,'
    +'FN_DOC_NO,'
    +'REF_MODULE,'
    +'REF_RECNO,'
    +'DF_PAY_DATE,'
    +'PB_USER_CREATE,'
    +'PB_USER_LAST,'
    +'PB_USER_NOW) VALUES('
    +''''+fnt_recept_detail.fieldbyname('PB_CMP_CD').asstring+''','
    +'CURRENT DATE,'
    +''''+formatdatetime('yyyy-mm-dd',fnt_recept_head.fieldbyname('FN_DOC_DATE').value)+''','
    +''''+formatdatetime('hh:mm:ss',fnt_recept_head.fieldbyname('PB_NOW').value)+''','
    +''''+fnt_recept_detail.fieldbyname('DR_CMP_CD').asstring+''','
    +''''+fnt_recept_detail.fieldbyname('DR_CD').asstring+''','
    +''''+fnt_recept_detail.fieldbyname('DF_CD').asstring+''','
    +''+fnt_recept_detail.fieldbyname('FN_PAY').asstring+','
    +''+fnt_recept_detail.fieldbyname('DF_AMT').asstring+','
    +''+floattostr(dfamt)+','
    +''+floattostr(hpamt)+','
    +''''+fnt_recept_detail.fieldbyname('DR_WRK_TYPE').asstring+''','
    +''''+fnt_recept_detail.fieldbyname('OP_HN').asstring+''',';
    if fnt_recept_head.fieldbyname('IP_AN').Value = '' then
    begin
      s:=s+''''+formatdatetime('yyyy-mm-dd',fnt_recept_detail.fieldbyname('OP_VT_DATE').value)+''','
          +''+fnt_recept_detail.fieldbyname('OP_VT_NO').asstring+','
          +''''+formatdatetime('yyyy-mm-dd',fnt_recept_detail.fieldbyname('OP_ASGN_DATE').value)+''','
          +''+fnt_recept_detail.fieldbyname('OP_ASGN_NO').asstring+',';
    end;
 s:=s+''''+fnt_recept_head.fieldbyname('PB_CMP_CD').asstring+''','
    +''''+fnt_recept_head.fieldbyname('IP_AN').asstring+''','
    +''''+fnt_recept_head.fieldbyname('FN_PAY_CD').asstring+''','
    +''''+formatdatetime('yyyy-mm-dd',fnt_recept_head.fieldbyname('FN_DOC_DATE').value)+''','
    +''''+fnt_recept_detail.fieldbyname('FN_DOC_TYPE').asstring+''','
    +''''+fnt_recept_detail.fieldbyname('FN_DOC_NO').asstring+''','
    +'''FINANCE'','
    +''+form1.fnt_recept_detail.FieldByName('IDX_NO').AsString+','
    +''''+formatdatetime('yyyy-mm-dd 00:00:00',enddate)+''','
    +''''+dlluser.dll_em_cmp_cd+''','
    +''''+dlluser.dll_em_cmp_cd+''','
    +''''+dlluser.dll_em_cmp_cd+''')';
  global.DataRequest(s);
  if fnt_recept_head.fieldbyname('IP_AN').Value = '' then
    s:='UPDATE FNT_RECEPT_DETAIL_OPD '
  else
    s:='UPDATE FNT_RECEPT_DETAIL_IPD ';
  s:=s+'SET FN_STS = ''CONFIRM'' '
      +'WHERE IDX_NO = '+fnt_recept_detail.FieldByName('IDX_NO').AsString+'';
  global.DataRequest(s);
end;

procedure TfrmDfFin.delete_dftdaily(sender: TObject);
begin
  s:='DELETE FROM DFT_DAILY '
    +'WHERE REF_MODULE = ''FINANCE'' '
    +'AND REF_RECNO = '+fnt_recept_detail.FieldByName('IDX_NO').AsString+'';
  global.DataRequest(s);
  if fnt_recept_head.fieldbyname('IP_AN').Value = '' then
    s:='UPDATE FNT_RECEPT_DETAIL_OPD '
  else
    s:='UPDATE FNT_RECEPT_DETAIL_IPD ';
  s:=s+'SET FN_STS = '''' '
      +'WHERE IDX_NO = '+fnt_recept_detail.FieldByName('IDX_NO').AsString+'';
  global.DataRequest(s);
end;

procedure TfrmDfFin.edt_doctypeKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
  begin
    s:='SELECT FN_DOC_DES '
      +'FROM  FNM_DOCUMENT_TYPE '
      +'WHERE FN_DOC_TYPE = '''+edt_doctype.text+'''';
    cSearch.Data := cSearch.DataRequest(s);
    if cSearch.RecordCount > 0 then
    begin
      cxEditText1.Text := cSearch.fieldbyname('FN_DOC_DES').AsString;
      SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
    end else
    begin
      cxEditText1.Text := '';
      messagedlg('ประเภทเอกสารไม่ถูกต้อง',mterror,[mbok],0);
    end;
  end;
end;

procedure TfrmDfFin.edt_docnoKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
  begin
     SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
     btnsearchClick(sender);
  end;
end;

procedure TfrmDfFin.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  if fnt_recept_head.fieldbyname('FN_PAY_STS').Value <> 'CANCEL' then
  begin
    if fnt_recept_detail.fieldbyname('FN_STS').Value = 'CONFIRM' then
      messagedlg('ไม่สามารถแก้ไขรายการนี้ได้ เพราะมีการยืนยันแล้ว',mterror,[mbok],0)
    else
    begin
      try
        frmDfFinEdit := TfrmDfFinEdit.create(nil);
        if frmDfFinEdit.showmodal <> mryes then
          fnt_recept_detail.Cancel;
      finally
        frmDfFinEdit.free;
      end;
    end;
  end;
end;

procedure TfrmDfFin.cxGrid1DBTableView1CHECKPropertiesChange(
  Sender: TObject);
begin
  if  (fnt_recept_detail.FieldByName('CHECK').value  = 'T')       AND
     ((fnt_recept_detail.FieldByName('FN_STS').value = 'CANCEL')  OR
      (fnt_recept_detail.FieldByName('FN_STS').value = 'CONFIRM') OR
      (fnt_recept_detail.FieldByName('FN_STS').value = 'PAY'))    then
  begin
     messagedlg('ไม่สามารถทำการใดๆ กับรายการนี้ได้',mterror,[mbok],0);
     fnt_recept_detail.FieldByName('CHECK').value := 'F';
  end;
end;

procedure TfrmDfFin.btnConfirmDropDownMenuPopup(Sender: TObject;
  var APopupMenu: TPopupMenu; var AHandled: Boolean);
begin
  n1.Visible := true;
  n2.Visible := true;
  n3.Visible := false;
  n4.Visible := false;
end;

procedure TfrmDfFin.btnCancelDropDownMenuPopup(Sender: TObject;
  var APopupMenu: TPopupMenu; var AHandled: Boolean);
begin
  n1.Visible := false;
  n2.Visible := false;
  n3.Visible := true;
  n4.Visible := true;
end;

procedure TfrmDfFin.FormCreate(Sender: TObject);
var i:integer;
begin
  if ConServer.ServerNAME <> null then
  begin
    SocketConnection.Address    := conserver.Address;
    SocketConnection.Port       := conserver.Port;
    SocketConnection.ServerName := conserver.ServerNAME;
    dlluser.dll_RemoteServer    := SocketConnection;
  end;
  siLangDispatcher1.ActiveLanguage := dlluser.dll_lang;
  for i:= 0 to componentcount-1 do
    if components[i] is TClientDataset then
    begin
      if TClientDataset(components[i]).ProviderName <> null then
         TClientDataset(components[i]).RemoteServer :=  dlluser.dll_RemoteServer;
    end;
end;

procedure TfrmDfFin.FormShow(Sender: TObject);
begin
  edt_doctype.SetFocus;
end;

procedure TfrmDfFin.btnPayAllClick(Sender: TObject);
begin
  if (trim(edtPeriodNo.Text) = '') or (trim(edtPeriodYear.text) = '') then
  begin
    messagedlg('กรุณาเลือกงวดการจ่ายค่าแพทย์ก่อน',mterror,[mbok],0);
    exit;
  end;

  if messagedlg('คุณแน่ใจที่จะส่งเข้าระบบค่าแพทย์หรือไม่?',mtConfirmation,[mbyes,mbno], 0) = mryes then
  begin
    form1.fnt_recept_detail.first;
    while not form1.fnt_recept_detail.Eof do
    begin
      if (trim(form1.fnt_recept_detail.fieldbyname('FN_STS').Value) = '') AND
         (trim(form1.fnt_recept_detail.fieldbyname('DF_CD').Value) <> '') AND
         fnt_recept_detail.FieldByName('DF_AMT').value > 0 then
         insert_dftdaily(sender);
      form1.fnt_recept_detail.Next;
    end;
    BtnSearchClick(Sender);
    messagedlg('การยืนยันการจ่ายค่าแพทย์เสร็จแล้ว',mtinformation,[mbok],0);
  end;
end;

procedure TfrmDfFin.btnPaySomeClick(Sender: TObject);
begin
  if (trim(edtPeriodNo.Text) = '') or (trim(edtPeriodYear.text) = '') then
  begin
    messagedlg('กรุณาเลือกงวดการจ่ายค่าแพทย์ก่อน',mterror,[mbok],0);
    exit;
  end;
  
  if fnt_recept_detail.FieldByName('DF_AMT').value = 0 then exit;

  if messagedlg('คุณแน่ใจที่จะส่งเข้าระบบค่าแพทย์หรือไม่?',mtConfirmation,[mbyes,mbno], 0) = mryes then
  begin
    if (trim(form1.fnt_recept_detail.fieldbyname('FN_STS').Value) = '') AND
       (trim(form1.fnt_recept_detail.fieldbyname('DF_CD').Value) <> '') then
         insert_dftdaily(sender);
  end;
  BtnSearchClick(Sender);
  messagedlg('การยืนยันการจ่ายค่าแพทย์เสร็จแล้ว',mtinformation,[mbok],0); 
end;

procedure TfrmDfFin.btnDelPayAllClick(Sender: TObject);
begin
  if messagedlg('คุณแน่ใจที่จะยกเลิก ส่งเข้าระบบค่าแพทย์หรือไม่?',mtConfirmation,[mbyes,mbno], 0) = mryes then
  begin
    form1.fnt_recept_detail.first;
    while not form1.fnt_recept_detail.Eof do
    begin
      if (trim(form1.fnt_recept_detail.fieldbyname('FN_STS').Value) <> '') AND
         (trim(form1.fnt_recept_detail.fieldbyname('DF_CD').Value) <> '') then
         delete_dftdaily(sender);
      form1.fnt_recept_detail.Next;
    end;
    BtnSearchClick(Sender);
    messagedlg('การยกเลิกการจ่ายค่าแพทย์เสร็จแล้ว',mtinformation,[mbok],0);
  end;
end;

procedure TfrmDfFin.btnDelPaySomeClick(Sender: TObject);
begin
  if messagedlg('คุณแน่ใจที่จะยกเลิก ส่งเข้าระบบค่าแพทย์หรือไม่?',mtConfirmation,[mbyes,mbno], 0) = mryes then
  begin
    if (trim(form1.fnt_recept_detail.fieldbyname('FN_STS').Value) <> '') AND
       (trim(form1.fnt_recept_detail.fieldbyname('DF_CD').Value) <> '') then
       delete_dftdaily(sender);
  end;
  BtnSearchClick(Sender);
  messagedlg('การยกเลิกการจ่ายค่าแพทย์เสร็จแล้ว',mtinformation,[mbok],0);
end;

procedure TfrmDfFin.btnCloseClick(Sender: TObject);
begin
 close;
end;

procedure TfrmDfFin.btnClearClick(Sender: TObject);
begin
  edt_doctype.Clear;
  edt_docno.Clear;
  cxedittext1.Clear;
end;

procedure TfrmDfFin.edt_doctypePropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  dlluser.dll_table := 'fnm_document_type';
  Searchdata(Twincontrol(sender));
  if form1.csearch.active then
  begin
     if form1.csearch.Recordcount > 0 then
     begin
        edt_doctype.Text := csearch.fieldbyname('FN_DOC_TYPE').value;
        cxedittext1.Text := csearch.fieldbyname('FN_DOC_DES').value;
        SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
     end;
     csearch.Close;
  end;
end;

procedure TfrmDfFin.edtPeriodNoPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  dlluser.dll_table := 'emm_period_d';
  Searchdata(Twincontrol(sender));
  if csearch.active then
  begin
    if csearch.Recordcount > 0 then
    begin
      edtPeriodNo.text   := csearch.fieldbyname('EM_PAY_NO').asstring;
      edtPeriodYear.Text := csearch.fieldbyname('EM_PAY_YR').asstring;
      edtPeriodDate.Text := 'เริ่ม '+ csearch.fieldbyname('EM_STR_DATE').asstring +' ถึง '+ csearch.fieldbyname('EM_END_DATE').asstring;
      strdate            := csearch.fieldbyname('EM_STR_DATE').value;
      enddate            := csearch.fieldbyname('EM_END_DATE').value;
      SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
    end;
    csearch.close;
  end;
end;

procedure TfrmDfFin.edtPeriodNoPropertiesChange(Sender: TObject);
begin
  if trim(edtPeriodNo.Text) = '' then
  begin
    edtPeriodYear.Clear;
    edtPeriodDate.Clear;
  end;
end;

end.
