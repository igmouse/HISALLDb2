unit dmRegUnit;

interface

uses
  SysUtils, Classes, DB, DBClient, CommonKHS, ImgList, Controls, ppComm,
  ppRelatv, ppProd, ppClass, ppReport, ppDB, ppDBPipe, ppPrnabl, ppCtrls,
  ppBands, ppCache, ppParameter, Variants, ppDesignLayer;

type
  Tdm_reg = class(TDataModule)
    cds_search: TClientDataSet;
    cds_reg: TClientDataSet;
    ds_reg: TDataSource;
    cds_datachange: TClientDataSet;
    cds_genno: TClientDataSet;
    cds_old_search: TClientDataSet;
    ds_old_search: TDataSource;
    cds_old_searchcal_order: TIntegerField;
    cds_old_searchop_hn: TStringField;
    cds_old_searchop_id_no: TStringField;
    cds_old_searchpb_dep_des: TStringField;
    cds_old_searchop_card_sts: TStringField;
    cds_old_searchfn_pay_des: TStringField;
    cds_old_searchad_sts: TStringField;
    cds_old_searchptname: TStringField;
    cds_old_searchdisease_sts: TStringField;
    cds_old_searchcal_age_yr: TStringField;
    cds_old_searchAddress: TStringField;
    cds_old_searchop_birth: TDateTimeField;
    cds_old_searchpb_now: TDateTimeField;
    cds_utility: TClientDataSet;
    cds_old_searchop_hn_local: TStringField;
    imgl_reg: TImageList;
    cds_old_searchop_name: TStringField;
    cds_old_searchop_sname: TStringField;
    cds_old_searchop_passport_no: TStringField;
    cds_old_searchpb_dep_cd: TStringField;
    rp_opd_card: TppReport;
    dbpl_opd_card: TppDBPipeline;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppl_hos_name: TppLabel;
    ppl_hn: TppLabel;
    ppLabel1: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    ppLabel29: TppLabel;
    ppLabel2: TppLabel;
    ppLabel30: TppLabel;
    ppLabel31: TppLabel;
    ppLabel32: TppLabel;
    ppLabel33: TppLabel;
    ppLabel34: TppLabel;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppLabel37: TppLabel;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppLabel40: TppLabel;
    ppLabel41: TppLabel;
    ppLabel42: TppLabel;
    ppLabel43: TppLabel;
    ppLabel44: TppLabel;
    ppLabel45: TppLabel;
    ppLabel46: TppLabel;
    ppLabel47: TppLabel;
    ppLabel48: TppLabel;
    ppLabel49: TppLabel;
    ppLabel50: TppLabel;
    ppLabel51: TppLabel;
    ppLabel52: TppLabel;
    ppLabel53: TppLabel;
    ppLabel54: TppLabel;
    ppLabel55: TppLabel;
    ppLabel56: TppLabel;
    cds_old_searchop_opd_card_datetime: TDateTimeField;
    cds_old_searchop_gen_id: TLargeintField;
    cds_old_searchop_vt_date: TDateField;
    cds_old_searchop_vt_no: TIntegerField;
    cds_reg_edit: TClientDataSet;
    DataSource1: TDataSource;
    cds_finkeep: TClientDataSet;
    cds_finkeeprecno: TLargeintField;
    cds_finkeepop_hn: TStringField;
    cds_finkeepfn_cd: TStringField;
    cds_finkeepfn_desthi: TStringField;
    cds_finkeepfn_amt: TCurrencyField;
    cds_finkeepfn_disc_amt: TCurrencyField;
    cds_finkeepfn_disc_type: TStringField;
    cds_finkeepfn_servchr_amt: TCurrencyField;
    cds_finkeepfn_servchr_type: TStringField;
    cds_finkeeppb_dep_des: TStringField;
    cds_finkeeppb_dep_cd: TStringField;
    cds_finkeepcal_fn_disc_amt: TCurrencyField;
    cds_finkeepcal_fn_servchr_amt: TCurrencyField;
    cds_finkeepcal_fn_disc_total: TCurrencyField;
    cds_finkeepop_asgn_no: TIntegerField;
    cds_finkeepop_vt_no: TIntegerField;
    cds_finkeepdr_cd: TStringField;
    cds_finkeepdr_des: TStringField;
    cds_finkeepdf_cd: TStringField;
    cds_finkeepdf_des: TStringField;
    cds_finkeepfn_paid: TCurrencyField;
    cds_finkeepdr_cmp_cd: TStringField;
    cds_finkeepdr_wrk_type: TStringField;
    cds_finkeepdf_amt: TFloatField;
    cds_finkeepop_vt_date: TDateField;
    cds_finkeepop_asgn_date: TDateField;
    cds_finkeepfn_trn_date: TDateField;
    cds_finkeeppb_now: TDateTimeField;
    procedure cds_old_searchCalcFields(DataSet: TDataSet);
    procedure cds_old_searchAfterOpen(DataSet: TDataSet);
    procedure cds_old_searchAfterScroll(DataSet: TDataSet);
    procedure ds_old_searchDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
    function GenerateHN: string;
    function GenerateLocalHN: string;
    function GenerateVisitNumber: integer;
    function GenerateAssignNumber: integer;
  end;

var
  dm_reg: Tdm_reg;

implementation

uses dmMasterUnit, RegDailyUnit, MainUnit, SearchRegDailyUnit;

{$R *.dfm}

procedure Tdm_reg.cds_old_searchCalcFields(DataSet: TDataSet);
var
  S: string;
begin
  DataSet.FieldByName('cal_order').AsInteger := DataSet.RecNo;
  if not DataSet.FieldByName('op_birth').IsNull then
  begin
    S := Ages(DataSet.FieldByName('op_birth').AsDateTime, now);
    DataSet.FieldByName('cal_age_yr').AsString := S;
  end;  
end;

function Tdm_reg.GenerateAssignNumber: integer;
var
  S: integer;
label
  X;

  function GenAssignNumber: integer;
  var
    V: OleVariant;
  begin
    V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, 'ASSIGN', '']));
    result := strtoint(Trim(V[0]));
  end;

begin
X:
  dm_master.GetDateTime;
  S := GenAssignNumber;
  result := S;
end;

function Tdm_reg.GenerateHN: string;
var
  S: string;
label
  X;

  function GenHN: string;
  var
    V: OleVariant;
  begin
    V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', '1', DefaultGEN.GEN_HN_CALL, DefaultGEN.GEN_HN]));
    result := Trim(VarToStr(V[0]));
  end;
begin
X:
  S := GenHN;
  //try
    cds_search.Close;
    cds_search.CommandText := 'select op_hn from OPM_PT where op_hn='+QtdStr(S, '');
    cds_search.Open;
    if not cds_search.IsEmpty then
    begin
      goto X;
    end;
  //finally
  cds_search.Close;
  //end;
  result := S;
end;

function Tdm_reg.GenerateLocalHN: string;
var
  S: string;
label
  X;

  function GenLHN: string;
  var
    V: OleVariant;
  begin
    V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, DefaultGEN.GEN_HN_LOCAL_CALL, DefaultGEN.GEN_HN_LOCAL]));
    result := Trim(VarToStr(V[0]));
  end;
begin
X:
  S := GenLHN;
  //try
    cds_search.Close;
    cds_search.CommandText := 'select op_hn_local from OPM_PT_LOCAL where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and op_hn_local=')+QtdStr(S, '');
    cds_search.Open;
    if not cds_search.IsEmpty then
    begin
      goto X;
    end;
  //finally
    cds_search.Close;
  //end;
  result := S;
end;

function Tdm_reg.GenerateVisitNumber: integer;
var
  S: integer;
label
  X;

  function GenVisitNumber: integer;
  var
    V: OleVariant;
  begin
    V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, 'VISIT', '']));
    result := strtoint(Trim(V[0]));
  end;

begin
X:
  dm_master.GetDateTime;
  S := GenVisitNumber;
  result := S;
end;

procedure Tdm_reg.cds_old_searchAfterOpen(DataSet: TDataSet);
begin
  {if DataSet.IsEmpty then
  begin
    TRegDailyFrm(MainFrm.FindForm('TRegDailyFrm')).at_old_hn_tranfer.Enabled := false;
    TRegDailyFrm(MainFrm.FindForm('TRegDailyFrm')).at_old_hn_edit.Enabled := false;
    //TRegDailyFrm(FindClass('TRegDailyFrm')).at_tranfer.Enabled := false;
  end
  else
  begin
    DataSet.First;
    TRegDailyFrm(MainFrm.FindForm('TRegDailyFrm')).at_old_hn_tranfer.Enabled := true;
    TRegDailyFrm(MainFrm.FindForm('TRegDailyFrm')).at_old_hn_edit.Enabled := true;
  end;}
end;

procedure Tdm_reg.cds_old_searchAfterScroll(DataSet: TDataSet);
//var
  //RegDaily: TRegDailyFrm;
begin
  {if DataSet.FieldByName('op_card_sts').IsNull then
    exit;
  RegDaily := TRegDailyFrm(MainFrm.FindForm('TRegDailyFrm'));
  if RegDaily=nil then
    exit;

  if DataSet.IsEmpty then
    RegDaily.at_old_hn_icd910.Enabled := false
  else
    RegDaily.at_old_hn_icd910.Enabled := true;

  RegDaily. at_old_hn_returndep.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)='1';
  RegDaily.at_old_hn_tranfer.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)='0';
  RegDaily.at_old_hn_req_card.Enabled := at_old_hn_tranfer.Enabled;
  RegDaily.at_old_hn_return_card.Enabled := not at_old_hn_tranfer.Enabled;
  RegDaily.at_old_hn_cancel.Enabled := at_old_hn_tranfer.Enabled;
  RegDaily.at_old_hn_do_cancel.Enabled := not cds_old_search.IsEmpty;
  RegDaily.at_old_hn_save.Enabled := cds_old_search.ChangeCount>0;
  RegDaily.at_old_hn_dead.Enabled := trim(DataSet.FieldByName('op_card_sts').AsString)<>'D';
  RegDaily.at_lod_hn_moving_opd_card.Enabled := cds_old_search.RecordCount>0;
  with RegDaily do
  begin
    //e_old_bydate.Date := DataSet.Fieldbyname('op_vt_date').AsDateTime;
    e_old_hn.Text := DataSet.Fieldbyname('op_hn').AsString;
    e_local_hn.Text  := DataSet.Fieldbyname('op_hn_local').AsString;
    e_old_name.Text := DataSet.Fieldbyname('op_name').AsString;
    e_old_surname.Text := DataSet.Fieldbyname('op_sname').AsString;
    e_old_id.Text := DataSet.Fieldbyname('op_id_no').AsString;
    e_old_passport_no.Text := DataSet.Fieldbyname('op_passport_no').AsString;
    e_old_dep.Text := DataSet.Fieldbyname('pb_dep_cd').AsString;
    e_old_dep_des.Text := DataSet.Fieldbyname('pb_dep_des').AsString;

  end;

  //TRegDailyFrm(MainFrm.FindForm('TRegDailyFrm')).at_old_hn_returndep.Enabled := DataSet.FieldByName('op_card_sts').AsInteger<>0;
  //TRegDailyFrm(MainFrm.FindForm('TRegDailyFrm')).at_old_hn_tranfer.Enabled := DataSet.FieldByName('op_card_sts').AsInteger=0;
  }
end;

procedure Tdm_reg.ds_old_searchDataChange(Sender: TObject; Field: TField);
var
  RegDaily: TRegDailyFrm;
begin
  RegDaily := TRegDailyFrm(MainFrm.FindForm('TRegDailyFrm'));
  if RegDaily=nil then
    exit;
  with RegDaily do
  begin
    //at_old_hn_cancel.
  end;  
end;

end.
