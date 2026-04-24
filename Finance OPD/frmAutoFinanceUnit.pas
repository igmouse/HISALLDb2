unit frmAutoFinanceUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxPC, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxImageComboBox, Menus, StdCtrls, cxButtons, Generics.Collections,
  AutoFinanceUnit, DBClient, CommonKHS, cxCurrencyEdit, dmMasterUnit, frmAutoFinanceShowUnit,
  cxContainer, cxLabel, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxPCdxBarPopupMenu, cxNavigator;

type
  TfrmAutoFinance = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    g_main: TcxGrid;
    g_mainDBTableView1: TcxGridDBTableView;
    tv_op_asgn_date: TcxGridDBColumn;
    tv_op_vt_no: TcxGridDBColumn;
    tv_op_asgn_no: TcxGridDBColumn;
    tv_op_hn: TcxGridDBColumn;
    tv_op_hn_local: TcxGridDBColumn;
    tv_ptname: TcxGridDBColumn;
    g_mainLevel1: TcxGridLevel;
    tv_op_vt_date: TcxGridDBColumn;
    bAdd: TcxButton;
    ds_auto_finance: TDataSource;
    cds_auto_finance: TClientDataSet;
    bDeleteAll: TcxButton;
    tv_amount: TcxGridDBColumn;
    bAutoFinance: TcxButton;
    cds_document: TClientDataSet;
    cds_select: TClientDataSet;
    cds_insert: TClientDataSet;
    bClose: TcxButton;
    vt_ardes: TcxGridDBColumn;
    vt_pay: TcxGridDBColumn;
    cxLabel3: TcxLabel;
    vt_doctor: TcxGridDBColumn;
    procedure bAddClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bDeleteAllClick(Sender: TObject);
    procedure bDeleteClick(Sender: TObject);
    procedure bAutoFinanceClick(Sender: TObject);
    procedure cds_auto_financeAfterPost(DataSet: TDataSet);

  private
    FCompanyCode: string;
    procedure SetCompanyCode(const Value: string);
    constructor Create(AOwner: TComponent; CompanyCode: string);
    { Private declarations }
  public
    { Public declarations }
    procedure AddItems;
    //procedure Generatedocument(TypeOfDocument: string; User: string);
    procedure Generatedocument(DocumentOption: TFinanceOption; User: string);
    function GetDocumentNumber(TypeOfDocument: string): string;
    function GenereatHead(AutoFinance: TAutoFinanceRow): string;
    //function GenereatDetail(AutoFinance: TAutoFinanceRow): TStringBuilder;
    procedure GenereatDetail(AutoFinance: TAutoFinanceRow; Str: TStringList);
    procedure GenereatDetailOpd(AutoFinance: TAutoFinanceRow; Str: TStringList);
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
  end;

var
  frmAutoFinance: TfrmAutoFinance;

procedure AutoFinance(AOwner: TComponent; CompanyCode: string);

implementation

uses frmAddAutoFinanceUnit, frmPasswordUnit,
FrmDisplayProgressUnit;

const
    Head =  'insert into FNT_RECEPT_HEAD ('+
            'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, '+
            'OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, '+
            'OP_ASGN_NO, FN_PAID_STS, AR_CD, FN_PAY_CD, '+
            'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values(';

    Detail = 'insert into FNT_RECEPT_DETAIL('+
             'PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, '+
             'FN_CD, FN_PAID_AMT, PB_USER_CREATE, PB_USER_LAST, '+
             'PB_USER_NOW)values(';

    DetailOpd = 'insert into FNT_RECEPT_DETAIL_OPD('+
          'FN_CD, REF_REC_NO, OP_HN, OP_VT_NO, '+
          'OP_VT_DATE, OP_ASGN_NO, OP_ASGN_DATE, FN_DOC_NO, '+
          'FN_PAY, PB_CMP_CD, FN_DOC_TYPE, DR_CD, DF_CD, DF_AMT, DR_CMP_CD)values(';

{$R *.dfm}

{ TfrmAutoFinance }

function TfrmAutoFinance.GetDocumentNumber(TypeOfDocument: string): string;
var
  V: OleVariant;
begin
  if TypeOfDocument='001' then
  begin
    V := cds_document.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_RECEIVE_CALL, DefaultGEN.GEN_DOC_FN_RECEIVE]));
  end
  else
  if TypeOfDocument='002' then
  begin
    V := cds_document.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_INVT_CALL, DefaultGEN.GEN_DOC_FN_INVT]));
  end
  else
  if TypeOfDocument='003' then
  begin
    V := cds_document.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_DOC_FN_EXPENSES_CALL, DefaultGEN.GEN_DOC_FN_EXPENSES]));
  end;
  result := trim(VarToStr(V[0]));
end;

procedure TfrmAutoFinance.Generatedocument(DocumentOption: TFinanceOption; User: string);
var
  DocumentNumber: string;
  AutoFinanceRow: TList<TAutoFinanceRow>;
  pp: TAutoFinanceRow;
  b: TBookmark;
  DT: TDateTime;
  value: string;
  //v, _Detail, _DetailOpd: TStringBuilder;
  VInsert: OleVariant;
  Str: TStringList;
  i: integer;
begin
  AutoFinanceRow := TList<TAutoFinanceRow>.Create;
  b := cds_auto_finance.Bookmark;
  try
    cds_auto_finance.DisableControls;
    cds_auto_finance.First;
    while not cds_auto_finance.Eof do
    begin
      pp := TAutoFinanceRow.Create;
      pp.CompanyCode := cds_auto_finance.FieldByName('pb_cmp_cd').AsString;
      pp.HospitalNumber := cds_auto_finance.FieldByName('op_hn').AsString;
      pp.VisitNumber := cds_auto_finance.FieldByName('op_vt_no').AsInteger;
      pp.VisitDate := cds_auto_finance.FieldByName('op_vt_date').AsDateTime;
      pp.AssignNumber := cds_auto_finance.FieldByName('op_asgn_no').AsInteger;
      pp.AssignDate := cds_auto_finance.FieldByName('op_asgn_date').AsDateTime;
      pp.Amount := cds_auto_finance.FieldByName('Amount').AsFloat;
      pp.ARCode := cds_auto_finance.FieldByName('ARCode').AsString;
      pp.PayCode := cds_auto_finance.FieldByName('PayCode').AsString;
      pp.UserName := User;
      AutoFinanceRow.Add(pp);
      cds_auto_finance.Next;
    end;
  finally
    cds_auto_finance.EnableControls;
    cds_auto_finance.GotoBookmark(B);
  end;
  pp := nil;
  //v := TStringBuilder.Create;
  FrmDisplayProgress := TFrmDisplayProgress.Create(self);
  FrmDisplayProgress.Show;
  FrmDisplayProgress.pbProgress.Position := 0;
  FrmDisplayProgress.pbProgress.Max := AutoFinanceRow.Count;
  try
    Str := TStringList.Create;
    for pp in AutoFinanceRow do
    begin
      Str.Clear;
      cds_select.Close;
      cds_select.CommandText := 'select idx_hno from fnt_recept_head where pb_cmp_cd='+
            QtdStr(CompanyCode, ' and op_hn=')+
            QtdStr(pp.HospitalNumber, ' and op_vt_date=')+
            QtdBDMY_WO_TIME(pp.VisitDate, ' and op_vt_no=')+
            QtdStr(pp.VisitNumber, ' and op_asgn_date=')+
            QtdBDMY_WO_TIME(pp.VisitDate, ' and op_asgn_no=')+
            QtdStr(pp.AssignNumber, ' and fn_pay_sts<>''CANCEL''');
      cds_select.Open;
      try
        if cds_select.IsEmpty then
        begin
          Application.ProcessMessages;
          //v.Clear;
          DocumentNumber := GetDocumentNumber(DocumentOption.DocumentType);
          pp.DocumentNumber := DocumentNumber;
          pp.DocumentDate := dm_master.GetDateTime;
          pp.DocumentType := DocumentOption.DocumentType;
          Str.Add(GenereatHead(pp));
          GenereatDetail(pp, Str);
          GenereatDetailOpd(pp, Str);
          VarClear(VInsert);
          if DocumentOption.AutoCloseFinance then
          begin
            value := 'update opt_assign set op_asgn_fn_sts=''LOCKED'' where pb_cmp_cd='+
                QtdStr(CompanyCode, ' and op_hn=')+
                QtdStr(pp.HospitalNumber, ' and op_vt_date=')+
                QtdBDMY_WO_TIME(pp.VisitDate, ' and op_vt_no=')+
                QtdStr(pp.VisitNumber, ' and op_asgn_date=')+
                QtdBDMY_WO_TIME(pp.VisitDate, ' and op_asgn_no=')+
                QtdStr(pp.AssignNumber, ' and op_asgn_fn_sts=''''');
            Str.Add(value);
          end;
          Application.ProcessMessages;
          VInsert := VarArrayCreate([0, Str.Count-1], varVariant);
          for i := 0 to STR.count-1 do
          begin
            VInsert[i] := STR[i];
          end;
          cds_insert.DataRequest(VInsert);
          VarClear(VInsert);
          FrmDisplayProgress.pbProgress.Position := FrmDisplayProgress.pbProgress.Position+1;
          Application.ProcessMessages;
        end;
      finally
        cds_select.Close;
      end;
    end;
  finally
    ShowMessage('ทำการเรียบร้อยแล้ว');
    FreeAndNil(Str);
    FreeAndNil(FrmDisplayProgress);
  end;
end;

procedure TfrmAutoFinance.GenereatDetail(
  AutoFinance: TAutoFinanceRow; Str: TStringList);
var
  value: string;
begin
  cds_select.Close;
  cds_select.CommandText := 'select pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, '+
    'op_asgn_no, op_hn, fn_cd, sum(fn_amt) as fn_amt from fnt_op_keep '+
    'where pb_cmp_cd='+QtdStr(CompanyCode, ' and op_hn=')+
    QtdStr(AutoFinance.HospitalNumber, ' and op_vt_date=')+
    QtdBDMY_WO_TIME(AutoFinance.VisitDate, ' and op_vt_no=')+
    QtdStr(AutoFinance.VisitNumber, ' and op_asgn_date=')+
    QtdBDMY_WO_TIME(AutoFinance.AssignDate, ' and op_asgn_no=')+
    QtdStr(AutoFinance.AssignNumber, ' group by pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, op_hn, fn_cd ')+
    'order by pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, op_hn, fn_cd ';
  cds_select.Open;
  while not cds_select.Eof do
  begin
    value := Detail+
      QtdStr(cds_select.FieldByName('PB_CMP_CD'))+
      QtdBDMY_WO_TIME(AutoFinance.DocumentDate)+
      QtdStr(AutoFinance.DocumentNumber)+
      QtdStr(AutoFinance.DocumentType)+

      QtdStr(cds_select.FieldByName('fn_cd'))+
      QtdStr(cds_select.FieldByName('fn_amt'))+
      QtdStr(AutoFinance.UserName)+
      QtdStr(AutoFinance.UserName)+
      QtdStr(AutoFinance.UserName, ')');
    Str.Add(value);
    cds_select.Next;
  end;
  cds_select.Close;
end;

procedure TfrmAutoFinance.GenereatDetailOpd(
  AutoFinance: TAutoFinanceRow; Str: TStringList);
var
  value: string;
begin
  cds_select.Close;
  cds_select.CommandText := 'select RECNO, pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, '+
    'op_asgn_no, op_hn, fn_cd, fn_amt, DR_CD, DF_CD, DF_AMT, DR_CMP_CD from fnt_op_keep '+
    'where pb_cmp_cd='+QtdStr(CompanyCode, ' and op_hn=')+
    QtdStr(AutoFinance.HospitalNumber, ' and op_vt_date=')+
    QtdBDMY_WO_TIME(AutoFinance.VisitDate, ' and op_vt_no=')+
    QtdStr(AutoFinance.VisitNumber, ' and op_asgn_date=')+
    QtdBDMY_WO_TIME(AutoFinance.AssignDate, ' and op_asgn_no=')+
    QtdStr(AutoFinance.AssignNumber, ' order by pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, op_hn, fn_cd ');
  cds_select.Open;
  while not cds_select.Eof do
  begin
    //      'FN_CD, REF_REC_NO, OP_HN, OP_VT_NO, '+
    //      'OP_VT_DATE, OP_ASGN_NO, OP_ASGN_DATE, FN_DOC_NO, '+
    //      'FN_PAY, PB_CMP_CD, FN_DOC_TYPE)values(';
    {value := DetailOpd+
      QtdStr(cds_select.FieldByName('fn_cd'))+
      QtdStr(cds_select.FieldByName('RECNO'))+
      QtdStr(AutoFinance.HospitalNumber)+
      QtdStr(AutoFinance.VisitNumber)+

      QtdBDMY_WO_TIME(AutoFinance.VisitDate)+
      QtdStr(AutoFinance.AssignNumber)+
      QtdBDMY_WO_TIME(AutoFinance.AssignDate)+
      QtdStr(AutoFinance.DocumentNumber)+

      QtdStr(cds_select.FieldByName('fn_amt').AsFloat, 12, 2)+
      QtdStr(AutoFinance.CompanyCode)+
      QtdStr(AutoFinance.DocumentType, ')');}
    value := DetailOpd+
      QtdStr(cds_select.FieldByName('fn_cd'))+
      QtdStr(cds_select.FieldByName('RECNO'))+
      QtdStr(AutoFinance.HospitalNumber)+
      QtdStr(AutoFinance.VisitNumber)+

      QtdBDMY_WO_TIME(AutoFinance.VisitDate)+
      QtdStr(AutoFinance.AssignNumber)+
      QtdBDMY_WO_TIME(AutoFinance.AssignDate)+
      QtdStr(AutoFinance.DocumentNumber)+

      QtdStr(cds_select.FieldByName('fn_amt').AsFloat, 12, 2)+
      QtdStr(AutoFinance.CompanyCode)+
      QtdStr(AutoFinance.DocumentType)+
      QtdStr(cds_select.FieldByName('DR_CD').AsString)+
      QtdStr(cds_select.FieldByName('DF_CD').AsString)+
      QtdStr(cds_select.FieldByName('DF_AMT').AsFloat, 12, 2)+
      QtdStr(cds_select.FieldByName('DR_CMP_CD').AsString, ')');
    Str.Add(value);
    cds_select.Next;
  end;
  cds_select.Close;
end;

function TfrmAutoFinance.GenereatHead(
  AutoFinance: TAutoFinanceRow): string;
begin
  result := Head+
       QtdStr(AutoFinance.CompanyCode)+
       QtdBDMY_WO_TIME(AutoFinance.DocumentDate)+
       QtdStr(AutoFinance.DocumentNumber)+
       QtdStr(AutoFinance.DocumentType)+

       QtdStr(AutoFinance.HospitalNumber)+
       QtdBDMY_WO_TIME(AutoFinance.VisitDate)+
       QtdStr(AutoFinance.VisitNumber)+
       QtdBDMY_WO_TIME(AutoFinance.AssignDate)+

       QtdStr(AutoFinance.AssignNumber)+
       QtdStr('PAY')+
       QtdStr(AutoFinance.ARCode)+
       QtdStr(AutoFinance.PayCode)+

       QtdStr(AutoFinance.UserName)+
       QtdStr(AutoFinance.UserName)+
       QtdStr(AutoFinance.UserName, ')');
end;

procedure AutoFinance(AOwner: TComponent; CompanyCode: string);
begin
  frmAutoFinance := TfrmAutoFinance.Create(AOwner, CompanyCode);
  try
    frmAutoFinance.ShowModal;
  finally
    FreeAndNil(frmAutoFinance);
  end;
end;

procedure TfrmAutoFinance.AddItems;
var
  P: TList<TAutoFinance>;
  pp: TAutoFinance;
begin
  P := AddAutoFinance(self, CompanyCode);
  try
    cds_auto_finance.DisableControls;
    if P<>nil then
    begin
      for pp in P do
      begin
        cds_auto_finance.Append;
        cds_auto_finance.FieldByName('pb_cmp_cd').AsString := pp.CompanyCode;
        cds_auto_finance.FieldByName('op_hn').AsString := pp.HospitalNumber;
        cds_auto_finance.FieldByName('op_hn_local').AsString := pp.HospitalLocalNumber;
        cds_auto_finance.FieldByName('op_vt_no').AsInteger := pp.VisitNumber;
        cds_auto_finance.FieldByName('op_vt_date').AsDateTime := pp.VisitDate;
        cds_auto_finance.FieldByName('op_asgn_no').AsInteger := pp.AssignNumber;
        cds_auto_finance.FieldByName('op_asgn_date').AsDateTime := pp.AssignDate;
        cds_auto_finance.FieldByName('ptname').AsString := pp.Name;
        cds_auto_finance.FieldByName('Amount').AsFloat := pp.Amount;
        cds_auto_finance.FieldByName('ARCode').AsString := pp.ARCode;
        cds_auto_finance.FieldByName('PayCode').AsString := pp.PayCode;
        cds_auto_finance.FieldByName('ARDes').AsString := pp.ARDescription;
        cds_auto_finance.FieldByName('fn_pay_des').AsString := pp.PayDescription;
        cds_auto_finance.FieldByName('doctor').AsString := pp.Doctor;
        cds_auto_finance.Post;
      end;
      FreeAndNil(P);
    end;
  finally
    cds_auto_finance.EnableControls;
  end;
end;

procedure TfrmAutoFinance.bAddClick(Sender: TObject);
begin
  AddItems;
end;

procedure TfrmAutoFinance.bAutoFinanceClick(Sender: TObject);
var
  //TypeOfDocument: string;
  FinanceOption: TFinanceOption;
  PR: TPasswordResult;
  retuser: string;
begin
  if not cds_auto_finance.Active then
  begin
    ShowMessage('ไม่มีข้อมูล');
    exit;
  end;

  if cds_auto_finance.RecordCount=0 then
  begin
    ShowMessage('ไม่มีข้อมูล');
    exit;
  end;

  FinanceOption := AutoFinanceShow;
  try
    if FinanceOption.DocumentType='' then
    begin
      exit;
    end;
    PR := ExecPassword(self, bAutoFinance, retuser);
    if PR=pwrNotOK then
    begin
      ShowMessage('Access Denied');
      Exit;
    end
    else if PR=pwrNone then
    begin
      Exit;
    end;
    Generatedocument(FinanceOption, retuser);
  finally
    FreeAndNil(FinanceOption);
  end;
end;

procedure TfrmAutoFinance.bDeleteAllClick(Sender: TObject);
begin
  if MessageDlg('คุณต้องการจะลบข้อมูลทั้งหมดหรือไม่',
      mtConfirmation, [mbOK, mbCancel], 0)=id_cancel then
  begin
    exit;
  end;
  cxLabel3.Caption := '';
  cds_auto_finance.Close;
  cds_auto_finance.CreateDataSet;
  cds_auto_finance.Open;
end;

procedure TfrmAutoFinance.bDeleteClick(Sender: TObject);
begin
  //
end;

procedure TfrmAutoFinance.cds_auto_financeAfterPost(DataSet: TDataSet);
begin
  cxLabel3.Caption := 'ทั้งหมด : '+ FormatCurr('#,##0', cds_auto_finance.RecordCount)+' คน';
end;

constructor TfrmAutoFinance.Create(AOwner: TComponent; CompanyCode: string);
begin
  inherited Create(AOwner);
  self.CompanyCode := CompanyCode;
  cxLabel3.Caption := '';
end;

procedure TfrmAutoFinance.FormCreate(Sender: TObject);
begin
  cds_auto_finance.Close;
  cds_auto_finance.CreateDataSet;
  cds_auto_finance.Open;
end;

procedure TfrmAutoFinance.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

end.
