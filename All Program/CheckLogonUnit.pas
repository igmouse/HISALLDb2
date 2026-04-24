unit CheckLogonUnit;

interface

uses DB, DBClient, windows, SysUtils, commonkhs, Classes, Forms;

type
  TShowForm = function(fappname,fmodule:OleVariant): OleVariant; StdCall;
  EDLLLoadError = class(Exception);

var
  dlldata, dll_user,dll_use_cmp_cd ,dll_em_cmp_cd ,dll_em_cd, dll_dft_cmp_cd, dll_dft_dep_cd, dll_user_type :string;
  LibHandle: THandle;
  ShowForm: TShowForm;
  l,posstr,posend,poscopy:integer;
  cmp_str: string;
  user_list: TStringList;
  Exit_Program: boolean;
  
procedure CheckAccess(cds: TClientDataSet);
procedure UserLogin;

implementation

uses dmMasterUnit;

procedure CheckAccess(cds: TClientDataSet);
var
  em_cmp_cd, em_cd, cmp_str: string;
begin
  cmp_str := 'select em_cmp_cd, em_cmp_cd from scm_user_detail where pb_user='+QtdStr(user.pb_user_cd, ' and ')+
             'pb_cmp_cd='+QtdStr(dll_use_cmp_cd, ' and ')+
             'em_cmp_cd='+QtdStr(dll_em_cmp_cd, ' ');
             //'dft_cmp_cd='+QtdStr(dll_em_cmp_cd, ' and ')+
             //'dft_dep_cd='+QtdStr(dll_dft_dep_cd, '');

  //cds.CommandText :=  cmp_str;
  //cds.Open;
  cds.Data := cds.DataRequest(cmp_str);
  {xuser.scm_acc[0] := cds.FieldByName('PB_ADMIT_STS').AsInteger;
  xuser.scm_acc[1] := cds.FieldByName('PB_AP_STS').AsInteger;
  xuser.scm_acc[2] := cds.FieldByName('PB_APPOINT_STS').AsInteger;
  xuser.scm_acc[3] := cds.FieldByName('PB_AR_STS').AsInteger;
  xuser.scm_acc[4] := cds.FieldByName('PB_CHECKUP_STS').AsInteger;
  xuser.scm_acc[5] := cds.FieldByName('PB_CONSTOCK_STS').AsInteger;
  xuser.scm_acc[6] := cds.FieldByName('PB_CTSCAN_STS').AsInteger;
  xuser.scm_acc[7] := cds.FieldByName('PB_DENTAL_STS').AsInteger;
  xuser.scm_acc[8] := cds.FieldByName('PB_DOCTORFEE_STS').AsInteger;
  xuser.scm_acc[9] := cds.FieldByName('PB_DOCTOR_STS').AsInteger;
  xuser.scm_acc[10] := cds.FieldByName('PB_EMERGENCY_STS').AsInteger;
  xuser.scm_acc[11] := cds.FieldByName('PB_EXTERNAL_STS').AsInteger;
  xuser.scm_acc[12] := cds.FieldByName('PB_FINOPD_STS').AsInteger;
  xuser.scm_acc[13] := cds.FieldByName('PB_FINIPD_STS').AsInteger;
  xuser.scm_acc[14] := cds.FieldByName('PB_GL_STS').AsInteger;
  xuser.scm_acc[15] := cds.FieldByName('PB_HEART_STS').AsInteger;
  xuser.scm_acc[16] := cds.FieldByName('PB_HEMO_STS').AsInteger;
  xuser.scm_acc[17] := cds.FieldByName('PB_HOUSE_STS').AsInteger;
  xuser.scm_acc[18] := cds.FieldByName('PB_ICU_STS').AsInteger;
  xuser.scm_acc[19] := cds.FieldByName('PB_LAB_STS').AsInteger;
  xuser.scm_acc[20] := cds.FieldByName('PB_LABOR_STS').AsInteger;
  xuser.scm_acc[21] := cds.FieldByName('PB_MARKET_STS').AsInteger;
  xuser.scm_acc[22] := cds.FieldByName('PB_MIS_STS').AsInteger;
  xuser.scm_acc[23] := cds.FieldByName('PB_MAINTAIN_STS').AsInteger;
  xuser.scm_acc[24] := cds.FieldByName('PB_MEDTOOL_STS').AsInteger;
  xuser.scm_acc[25] := cds.FieldByName('PB_REG_STS').AsInteger;
  xuser.scm_acc[26] := cds.FieldByName('PB_NUTRI_STS').AsInteger;
  xuser.scm_acc[27] := cds.FieldByName('PB_OUTPATIENT_STS').AsInteger;
  xuser.scm_acc[28] := cds.FieldByName('PB_OPERATING_STS').AsInteger;
  xuser.scm_acc[29] := cds.FieldByName('PB_PATHO_STS').AsInteger;
  xuser.scm_acc[30] := cds.FieldByName('PB_PAYROLL_STS').AsInteger;
  xuser.scm_acc[31] := cds.FieldByName('PB_PHARMACY_STS').AsInteger;
  xuser.scm_acc[32] := cds.FieldByName('PB_PHYSICAL_STS').AsInteger;
  xuser.scm_acc[33] := cds.FieldByName('PB_PUBRELATION_STS').AsInteger;
  xuser.scm_acc[34] := cds.FieldByName('PB_PURCHASE_STS').AsInteger;
  xuser.scm_acc[35] := cds.FieldByName('PB_SCHEDULE_STS').AsInteger;
  xuser.scm_acc[36] := cds.FieldByName('PB_SECURE_STS').AsInteger;
  xuser.scm_acc[37] := cds.FieldByName('PB_STOCK_STS').AsInteger;
  xuser.scm_acc[38] := cds.FieldByName('PB_STRETCHER_STS').AsInteger;
  xuser.scm_acc[39] := cds.FieldByName('PB_ULTRA_STS').AsInteger;
  xuser.scm_acc[40] := cds.FieldByName('PB_WARD_STS').AsInteger;
  xuser.scm_acc[41] := cds.FieldByName('PB_XRAY_STS').AsInteger;}
  em_cmp_cd := cds.FieldByName('em_cmp_cd').AsString;
  em_cd     := cds.FieldByName('em_cd').AsString;

  cmp_str := 'select (pb_pfx_des ||'' ''|| em_name ||'' ''|| em_sname) as employee_name from emm_employee where '+
             'em_cmp_cd='+QtdStr(em_cmp_cd, ' and ')+
             'em_cd='+QtdStr(em_cd, '');

  cds.CommandText :=  cmp_str;
  cds.Open;
  user.pb_user_des := PChar(cds.FieldByName('employee_name').AsString);
  cds.Close;
end;

procedure UserLogin;
begin
  {Exit_Program := false;
  LibHandle := LoadLibrary(PChar(Path+'bin\logon.DLL'));
  try
    if LibHandle = HINSTANCE_ERROR then
      raise EDLLLoadError.Create('Unable to Load DLL');

    @ShowForm := GetProcAddress(LibHandle, 'ShowForm');
    if not (@ShowForm = nil) then
       dlldata := ShowForm('MISSIONMEDIRECORD','pb_reg_sts');

  finally
    if LibHandle>0 then
      FreeLibrary(LibHandle);
    if dlldata = '' then
    begin
      Exit_Program := true;
      Application.Terminate;
    end
    else
    begin
       user_list := TStringList.Create;
       user_list.Delimiter := '@';
       user_list.DelimitedText := dlldata;
       dll_user       := user_list[0];
       dll_use_cmp_cd := user_list[1];
       dll_em_cmp_cd  := user_list[2];
       dll_em_cd      := user_list[3];
       dll_dft_cmp_cd := user_list[4];
       dll_dft_dep_cd := user_list[5];
       dll_user_type  := user_list[6];
       xuser.pb_user := PChar(dll_user);
       xuser.pb_cmp := PChar(dll_use_cmp_cd);
       xuser.pb_emp := PChar(dll_em_cmp_cd);
       xuser.pb_dep_cd := PChar(dll_dft_dep_cd);
    end;
  end;

  if not Exit_Program then
  begin
    if not FileExists(Config) then
      exit;
    with dm_master do
    begin
      try
        CheckAccess(cds_utility);

        cds_utility.Data := cds_utility.DataRequest('select pb_user_pwd from scm_user where pb_user='+
                                   QtdStr(xuser.pb_user, ' and em_cmp_cd=')+
                                   QtdStr(xuser.pb_emp, ''));

        if not cds_utility.IsEmpty then
          xuser.pb_user_pwd := PChar(cds_utility.fieldbyname('pb_user_pwd').AsString);

        cds_utility.Data := cds_utility.DataRequest('select pb_cmp_des from pbm_cmp where pb_cmp_cd='+QtdStr(xuser.pb_cmp, ''));

        xuser.pb_cmp_des := PChar(cds_utility.fieldbyname('pb_cmp_des').AsString);
        cds_utility.Close;
        cds_utility.Data := cds_utility.DataRequest('select pb_dep_des from pbm_depart where pb_dep_cmp_cd='+
            QtdStr(xuser.pb_cmp, ' and pb_dep_cd=')+QtdStr(xuser.pb_dep_cd, ''));

        xuser.pb_dep_des := PChar(cds_utility.fieldbyname('pb_dep_des').AsString);

      except
        exit;
      end;
    end;
  end;}
end;


end.
