unit FFindDoc;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, Menus, cxLookAndFeelPainters,
  StdCtrls, cxButtons, cxLabel, cxContainer, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxPC, DBClient, siComp, cxGroupBox, cxCheckBox,
  cxCurrencyEdit;

type
  TfrmFindDoc = class(TForm)
    cxTabControl1: TcxTabControl;
    cxDateEdit1: TcxDateEdit;
    cxDateEdit2: TcxDateEdit;
    cxLabel2: TcxLabel;
    btnSearch: TcxButton;
    cxTabControl2: TcxTabControl;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1FN_DOC_NO: TcxGridDBColumn;
    cxGrid2DBTableView1FN_DOC_DATE: TcxGridDBColumn;
    cxGrid2DBTableView1OP_HN_LOCAL: TcxGridDBColumn;
    cxGrid2DBTableView1PT_NAME: TcxGridDBColumn;
    btnClose: TcxButton;
    cxGrid2DBTableView1PB_REC_DES: TcxGridDBColumn;
    siLang1: TsiLang;
    cbSearch: TcxComboBox;
    cxLabel3: TcxLabel;
    edtSearch: TcxTextEdit;
    cxGroupBox1: TcxGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1FN_DOC_TYPE: TcxGridDBColumn;
    cxGrid1DBTableView1FN_DOC_DES: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGrid2DBTableView1IP_AN: TcxGridDBColumn;
    cds_h: TClientDataSet;
    cds_d: TClientDataSet;
    dcds_h: TDataSource;
    dcds_d: TDataSource;
    cxGrid2DBTableView2: TcxGridDBTableView;
    chkDate: TcxCheckBox;
    cxGrid2DBTableView1FN_PAID_AMT: TcxGridDBColumn;
    cxGrid2DBTableView1OP_ASGN_DATE: TcxGridDBColumn;
    cxGrid2DBTableView1OP_ASGN_NO: TcxGridDBColumn;
    cxGrid2DBTableView1OP_VT_DATE: TcxGridDBColumn;
    cxGrid2DBTableView1COP_VT_NO: TcxGridDBColumn;
    cxGrid2DBTableView1FN_DOC_DES: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure cxGrid2DBTableView1DblClick(Sender: TObject);
    procedure cxDateEdit1PropertiesChange(Sender: TObject);
    procedure cbSearchPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFindDoc: TfrmFindDoc;

implementation

uses fDfFin,CommonRef;

{$R *.dfm}

procedure TfrmFindDoc.FormCreate(Sender: TObject);
begin
  cds_h.RemoteServer := dlluser.dll_RemoteServer;
  s:='SELECT * FROM ' +
     'FNM_DOCUMENT_TYPE ORDER BY FN_DOC_TYPE';
  form1.fnm_doc_type.data := form1.fnm_doc_type.datarequest(s);
  cxDateEdit1.Date := form1.sysdate.DataRequest('');
  cxDateEdit2.Date := cxDateEdit1.Date;
end;

procedure TfrmFindDoc.btnSearchClick(Sender: TObject);
begin
  s:='SELECT FNT_RECEPT_HEAD.PB_CMP_CD, FNT_RECEPT_HEAD.FN_DOC_DATE, FNT_RECEPT_HEAD.FN_DOC_NO,'
    +'FNT_RECEPT_HEAD.FN_DOC_TYPE, FNM_DOCUMENT_TYPE.FN_DOC_DES , FNT_RECEPT_HEAD.OP_HN, OPM_PT_LOCAL.OP_HN_LOCAL, FNT_RECEPT_HEAD.OP_VT_DATE,'
    +'FNT_RECEPT_HEAD.OP_VT_NO, FNT_RECEPT_HEAD.OP_ASGN_DATE, FNT_RECEPT_HEAD.OP_ASGN_NO,'
    +'FNT_RECEPT_HEAD.IP_AN, FNT_RECEPT_HEAD.IP_AN_CMP_CD, FNT_RECEPT_HEAD.IP_RM_CD,'
    +'FNT_RECEPT_HEAD.FN_PAY_STS,PBM_RECORD_STATUS.PB_REC_DES, '
    +'FNT_RECEPT_HEAD.FN_PAID_DES, FNT_RECEPT_HEAD.FN_PAID_CD, IPT_VISIT.IP_ADM_DATE, IPT_VISIT.IP_ADM_TIME, IPT_VISIT.IP_DISCHR_DATE, IPT_VISIT.IP_DISCHR_TIME,'
    +'(OPM_PT.PB_PFX_DES||'' ''||OP_NAME||'' ''||OP_SNAME) AS PT_NAME, '
    +'(SELECT SUM(FNT_RECEPT_DETAIL.FN_PAID_AMT + FNT_RECEPT_DETAIL.FN_DISC_AMT) '
    +'FROM FNT_RECEPT_DETAIL '
    +'WHERE FNT_RECEPT_HEAD.PB_CMP_CD = FNT_RECEPT_DETAIL.PB_CMP_CD '
    +'AND FNT_RECEPT_HEAD.FN_DOC_TYPE = FNT_RECEPT_DETAIL.FN_DOC_TYPE '
    +'AND FNT_RECEPT_HEAD.FN_DOC_NO   = FNT_RECEPT_DETAIL.FN_DOC_NO)AS FN_PAID_AMT '
    +'FROM FNT_RECEPT_HEAD '
    +'INNER JOIN OPM_PT_LOCAL ON FNT_RECEPT_HEAD.PB_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD AND FNT_RECEPT_HEAD.OP_HN = OPM_PT_LOCAL.OP_HN '
    +'INNER JOIN OPM_PT ON FNT_RECEPT_HEAD.OP_HN = OPM_PT.OP_HN '
    +'INNER JOIN FNM_DOCUMENT_TYPE ON FNM_DOCUMENT_TYPE.FN_DOC_TYPE = FNT_RECEPT_HEAD.FN_DOC_TYPE '
    //+'INNER JOIN FNM_PAY ON FNT_RECEPT_HEAD.FN_PAY_CD = FNM_PAY.FN_PAY_CD '
    +'LEFT  JOIN PBM_RECORD_STATUS ON FNT_RECEPT_HEAD.FN_PAY_STS = PBM_RECORD_STATUS.PB_REC_CD '
    +'LEFT  JOIN IPT_VISIT ON FNT_RECEPT_HEAD.PB_CMP_CD = IPT_VISIT.IP_CMP_CD AND FNT_RECEPT_HEAD.IP_AN = IPT_VISIT.IP_AN '
    +'WHERE FNT_RECEPT_HEAD.PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' ';
  if chkDate.Checked then
  begin
    case cbSearch.ItemIndex of
    0,1 : s:=s+'AND FNT_RECEPT_HEAD.FN_DOC_TYPE = '''+form1.fnm_doc_type.fieldbyname('FN_DOC_TYPE').value+''' '
               +'AND FNT_RECEPT_HEAD.FN_DOC_DATE  BETWEEN '''+formatdatetime('yyyy-mm-dd',cxDateEdit1.date)+''' AND '''+formatdatetime('yyyy-mm-dd',cxDateEdit2.date)+''' ';
    2    : s:=s+'AND FNT_RECEPT_HEAD.OP_VT_DATE   BETWEEN '''+formatdatetime('yyyy-mm-dd',cxDateEdit1.date)+''' AND '''+formatdatetime('yyyy-mm-dd',cxDateEdit2.date)+''' ';
    3    : s:=s+'AND FNT_RECEPT_HEAD.OP_ASGN_DATE BETWEEN '''+formatdatetime('yyyy-mm-dd',cxDateEdit1.date)+''' AND '''+formatdatetime('yyyy-mm-dd',cxDateEdit2.date)+''' ';
    end;
  end;
  if edtSearch.text <> '' then
  begin
    case cbSearch.ItemIndex of
    0 : s:=s+'AND (OPM_PT_LOCAL.OP_HN_LOCAL = '''+edtSearch.Text+''') and (OPM_PT_LOCAL.PB_CMP_CD = FNT_RECEPT_HEAD.PB_CMP_CD) ';
    1 : s:=s+'AND (FNT_RECEPT_HEAD.IP_AN = '''+edtSearch.Text+''') ';
    2 : s:=s+'AND (FNT_RECEPT_HEAD.OP_VT_NO = '+edtSearch.Text+') ';
    3 : s:=s+'AND (FNT_RECEPT_HEAD.OP_ASGN_NO = '+edtSearch.Text+') ';
    end;
  end;
 // s:=s+'ORDER BY FNT_RECEPT_HEAD.FN_DOC_TYPE, FNT_RECEPT_HEAD.FN_DOC_NO DESC';
 {   +'"SELECT '' '' AS CHECK, FNT_RECEPT_DETAIL.PB_CMP_CD, FNT_RECEPT_DETAIL.FN_DOC_DATE,'
    +'FNT_RECEPT_DETAIL.FN_DOC_TYPE, FNT_RECEPT_DETAIL.FN_DOC_NO,FNT_RECEPT_DETAIL.FN_CD,'
    +'FNM_CODE.FN_DESTHI, (FNT_RECEPT_DETAIL.FN_PAID_AMT + FNT_RECEPT_DETAIL.FN_DISC_AMT)FN_PAID_AMT,'
    +'FNT_RECEPT_DETAIL.FN_DISC_AMT,FNT_RECEPT_DETAIL.FN_SERVCHR_AMT '
    +'FROM FNT_RECEPT_DETAIL '
    +'INNER JOIN FNM_CODE ON FNT_RECEPT_DETAIL.FN_CD = FNM_CODE.FN_CD '
    +'WHERE FNT_RECEPT_DETAIL.PB_CMP_CD = :PB_CMP_CD '
    +'AND FNT_RECEPT_DETAIL.FN_DOC_TYPE = :FN_DOC_TYPE '
    +'AND FNT_RECEPT_DETAIL.FN_DOC_NO   = :FN_DOC_NO"';  }
  cds_h.data := cds_h.datarequest(s);
  //cds_d.DataSetField := TDataSetField(cds_h.Fields[cds_h.fieldcount-1]);
end;

procedure TfrmFindDoc.cxGrid2DBTableView1DblClick(Sender: TObject);
begin
  if form1.fnm_doc_type.RecordCount > 0 then
  begin
     form1.edt_doctype.Text := cds_h.fieldbyname('FN_DOC_TYPE').asstring;
     form1.edt_docno.Text   := cds_h.fieldbyname('FN_DOC_NO').asstring;
     ModalResult := mrok;
     close;
  end
  else
     ModalResult := mrAbort;
end;

procedure TfrmFindDoc.cxDateEdit1PropertiesChange(Sender: TObject);
begin
 cxDateEdit2.Date := cxDateEdit1.date;
end;

procedure TfrmFindDoc.cbSearchPropertiesChange(Sender: TObject);
begin
  if (cbSearch.ItemIndex = 2) or (cbSearch.ItemIndex = 3) then
  begin
    chkDate.Properties.ReadOnly := true;
    cxGrid1.Enabled := false;
  end else
  begin
    chkDate.Properties.ReadOnly := false;
    cxGrid1.Enabled := true;
  end;
end;

end.
