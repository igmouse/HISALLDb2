unit DMFinOPDUnit;

interface

uses
  SysUtils, Classes, ppBands, ppCache, ppClass, ppProd, ppReport, ppComm,
  ppRelatv, ppDB, ppDBPipe, DB, DBClient, ActnList, ppPrnabl, ppCtrls, commonkhs,
  ppModule, {raCodMod,} ppStrtch, ppSubRpt, ppParameter, ppDesignLayer;

type
  Tdm_finopd = class(TDataModule)
    cds_report_d: TClientDataSet;
    pl_report_d: TppDBPipeline;
    rp_report: TppReport;
    al_finopd: TActionList;
    at_opddocprint: TAction;
    ds_report_d: TDataSource;
    cds_report_h: TClientDataSet;
    ds_report_h: TDataSource;
    pl_report_h: TppDBPipeline;
    cds_report: TClientDataSet;
    ds_report: TDataSource;
    ppl_report: TppDBPipeline;
    ppParameterList1: TppParameterList;
    ppHeaderBand1: TppHeaderBand;
    ppLabel1: TppLabel;
    ppDBText2: TppDBText;
    ppLabel2: TppLabel;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppLabel3: TppLabel;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLine3: TppLine;
    ppLabel11: TppLabel;
    ppLine4: TppLine;
    ppLabel7: TppLabel;
    ppPageStyle1: TppPageStyle;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppSubReport1: TppSubReport;
    ppChildReport1: TppChildReport;
    procedure ppLabel7GetText(Sender: TObject; var Text: String);
    procedure ppGroupHeaderBand1BeforePrint(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure OPDDocPrint(fn_doc_no, fn_doc_type: TStringList);
  end;

var
  dm_finopd: Tdm_finopd;

implementation

uses dmMasterUnit;

{$R *.dfm}

{ Tdm_finopd }

procedure Tdm_finopd.OPDDocPrint(fn_doc_no, fn_doc_type: TStringList);
var
  i: integer;
  s: string;
begin
  s := '';
  i:=0;
  for i:=0 to fn_doc_no.Count-2 do
  begin
    s := s+'(a.fn_doc_no=' +QtdStr(fn_doc_no[i], ' and a.fn_doc_type=')+QtdStr(fn_doc_type[i], ') or ');
  end;
  s := s+'(a.fn_doc_no=' +QtdStr(fn_doc_no[fn_doc_no.Count-1], ' and a.fn_doc_type=')+QtdStr(fn_doc_type[fn_doc_type.Count-1], ') ');
  //s := s+' a.fn_doc_no=' +QtdStr(fn_doc_no[fn_doc_no.Count-1], '');
  cds_report_h.Close;
  cds_report_d.Close;
  cds_report.Close;
  //pl_report_d.MasterFieldLinks := 'fn_doc_no;fn_doc_type';
  cds_report.CommandText := 'select a.fn_doc_no, a.fn_doc_type, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as pt_name, c.op_vt_date, c.op_vt_time, '+
    '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as dr_name, d.op_asgn_no, c.op_vt_no, (h.firstname||'' ''||h.name1) as ar, '+
    'k.fn_pay_des, s.pb_cmp_des, (s.pb_cmp_addr1||'' ''||s.pb_cmp_addr2) as pb_cmp_addr '+
    'from fnt_recept_head a '+
    'left join opm_pt b on(b.op_hn=a.op_hn) '+
    'left join opt_visit c on(c.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and c.op_hn=a.op_hn ')+'and c.op_vt_no=a.op_vt_no and c.op_vt_date=a.op_vt_date ) '+
    'left join opt_assign d on(d.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and d.op_hn=a.op_hn ')+'and d.op_vt_no=a.op_vt_no and d.op_vt_date=a.op_vt_date and d.op_asgn_no=a.op_asgn_no and d.op_asgn_date=a.op_asgn_date) '+
    'left join emm_employee f on(f.em_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and f.em_cd=a.pb_user_now) ')+
    'left join bcar h on(h.code=d.ar_code) '+
    'left join fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd) ' +
    'left join pbm_cmp s on(s.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ') ')+
    'where '+s+' order by a.fn_doc_type';
  cds_report.Data := cds_report.DataRequest(cds_report.CommandText);

  {cds_report_d.CommandText :=
    'select a.fn_doc_type, a.fn_doc_no, c.fn_cd_des, c.fn_desthi, (b.fn_paid_amt+b.fn_servchr_amt-b.fn_disc_amt) as fn_pay_amt '+
    'from fnt_recept_head a '+
    'left join fnt_recept_detail b on (b.pb_cmp_cd=a.pb_cmp_cd and b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type) '+
    'left join fnm_code c on (c.fn_cd=b.fn_cd) '+
    'where '+s+' order by a.fn_doc_type';
  cds_report_d.Data := cds_report_d.DataRequest(cds_report_d.CommandText);}


  //cds_report_d.MasterFields := 'fn_doc_no';
  rp_report.PrintReport;
  //Form2 := TForm2.Create(application);
  //Form2.ShowModal;

end;

procedure Tdm_finopd.ppLabel7GetText(Sender: TObject; var Text: String);
//var
  //c: Double;
begin
//  c := ppDBCalc1.Value;
//  Text := trim(FormatFloat('#,##0.00', c));
end;

procedure Tdm_finopd.ppGroupHeaderBand1BeforePrint(Sender: TObject);
begin
  cds_report_d.CommandText :=
    'select a.fn_doc_type, a.fn_doc_no, c.fn_cd_des, c.fn_desthi, (b.fn_paid_amt+b.fn_servchr_amt-b.fn_disc_amt) as fn_pay_amt '+
    'from fnt_recept_head a '+
    'left join fnt_recept_detail b on (b.pb_cmp_cd=a.pb_cmp_cd and b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type) '+
    'left join fnm_code c on (c.fn_cd=b.fn_cd) '+
    'where a.fn_doc_no='''+cds_report.FieldByName('fn_doc_no').AsString+''' and a.fn_doc_type='''+cds_report.FieldByName('fn_doc_type').AsString+''' order by a.fn_doc_type';
  cds_report_d.Data := cds_report_d.DataRequest(cds_report_d.CommandText);
end;

end.
