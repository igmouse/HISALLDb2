library Project5;

{ Important note about DLL memory management: ShareMem must be the
  first unit in your library's USES clause AND your project's (select
  Project-View Source) USES clause if your DLL exports any procedures or
  functions that pass strings as parameters or function results. This
  applies to all strings passed to and from your DLL--even those that
  are nested in records and classes. ShareMem is the interface unit to
  the BORLNDMM.DLL shared memory manager, which must be deployed along
  with your DLL. To avoid using BORLNDMM.DLL, pass string information
  using PChar or ShortString parameters. }

uses
  Windows,
  Classes,
  DB,
  DBClient,
  SConnect,
  MConnect,
  Messages,
  SysUtils,
  Variants,
  Graphics,
  Controls,
  CommonDll in '..\..\KHS Common\CommonDll.pas',
  CommonKHS in '..\..\KHS Common\CommonKHS.pas';

//CommonDll in 'C:\Program Files\Borland\Delphi7\Projects\CommonDll.pas',
  //CommonKHS in 'C:\Program Files\Borland\Delphi7\Projects\CommonKHS.pas',
  //DMCommonUnit in 'C:\Program Files\Borland\Delphi7\Projects\DMCommonUnit.pas' {dm_common: TDataModule};

{$R *.res}

//var
  //dm_common: Tdm_common;

//function DoCheckup(MISC: TMISC; HNData: THNData; DOC: TDOC): PChar; stdcall;
function DoCheckup: PChar; stdcall;
var

  Str: string;
begin
   Str := 'AA';
   GetMem(result, length(str)+1);
   StrCopy(result, PChar(str));
end;
  
{
function DoCheckup(MISC: TMISC; HNData: THNData; DOC: TDOC): PChar; stdcall;
var
  V, XRAY, LAB, PE, SERVICE, Str: string;
  Grp, cds_cmd: TStringList;
  Sum : Double;
  j: integer;

  function ReqXRAY: string;
  var
    i: integer;
  begin
    result := ' null ';
    with dm_common, dm_common.cds_mkm_pack_d do
    begin

      if cds_mkm_pack_d.RecordCount=0 then
        exit;

      result := ' ''T'' ';  

      Grp.Clear;
      while Not Eof do
      begin
        Grp.Add(FieldByName('pb_run_cd').AsString);
        next;
      end;

      for i:=0 to Grp.Count-1 do
      begin
        Filter := 'pb_run_cd='+QtdStr(Grp[i], '');
        Filtered := true;

        Sum := 0;
        First;
        while Not Eof do
        begin
          Sum := FieldByName('item_price').AsFloat+Sum;
          next;
        end;

        // pb_run_cd  EKG, XRAY, CT
        V := cds_genno.DataRequest(User.pb_cmp+';'+FieldByName('pb_run_cd').AsString);
        V := GeneratePrimaryKey(V, 6);

        //XRAY := strtoint(V);
        //cds_change.CommandText :=
        Str := 'insert into xrt_head (MK_PACK_CD, PB_CMP_CD, XR_REQ_NO, XR_REQ_TYPE, XR_REQ_DATE, XR_REQ_TIME, OP_VT_DATE, OP_VT_NO, '+
           'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, IP_AN, IP_CMP_CD, DR_CD, DR_CMP_CD, PB_DEP_CD,'+
           'XR_TOT_PRI, dep_cd, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, pb_dep_cmp_cd)values('+
                  QtdStr(HNData.pack_cd)+
                  QtdStr(User.pb_cmp)+
                  QtdStr(V)+
                  QtdStr(FieldByName('pb_run_cd'))+
                  QtdStr(FormatDateTime('yyyy-mm-dd', HNData.DatetimeA))+
                  QtdStr(FormatDateTime('hh:mm:ss', HNData.DatetimeA))+
                  QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.vt_date))+
                  QtdStr(HNData.VT.vt_no)+

                  QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.asgn_date))+
                  QtdStr(HNData.VT.asgn_no)+
                  QtdStr(HNData.HN)+
                  QtdStr(HNData.IP_AN)+
                  QtdStr(HNData.ip_an)+
                  QtdStr(DOC.em_cd)+
                  QtdStr(DOC.em_cmp_cd)+
                  QtdStr(DOC.pb_dep_cd)+

                  QtdStr(Sum)+
                  QtdStr('')+
                  QtdStr(User.pb_user)+
                  QtdStr(User.pb_user)+
                  QtdStr(User.pb_user)+
                  QtdStr(DOC.pb_dep_cmp_cd, ')');
        cds_cmd.Add(Str);
        //cds_change.Execute;
        // Debug
        //Memo1.Lines.Add(cds_change.CommandText);
        First;
        while Not Eof do
        begin
          //cds_change.CommandText :=
          Str := 'insert into xrt_detail (PB_CMP_CD, xr_REQ_NO, XR_REQ_TYPE, '+
                                  'xr_CD, xr_GRP, xr_PRI, '+
                                  'FN_CD, pb_rec_cd, pb_user_create, '+
                                  'PB_USER_LAST, PB_USER_NOW) values ('+
                                   QtdStr(User.pb_cmp)+
                                   QtdStr(V)+
                                   QtdStr(FieldByName('pb_run_cd'))+

                                   QtdStr(FieldByName('item_cd'))+
                                   QtdStr(FieldByName('xr_grp'))+
                                   QtdStr(FieldByName('item_price'))+

                                   QtdStr(FieldByName('fn_cdopd'))+
                                   QtdStr('')+
                                   QtdStr(User.pb_user)+

                                   QtdStr(User.pb_user)+
                                   QtdStr(User.pb_user, ')');
          // Debug
          //cds_change.Execute;
          //Memo1.Lines.Add(cds_change.CommandText);
          //Classes
          cds_cmd.Add(Str);

          //cds_change.CommandText :=
          Str := 'insert into fnt_op_keep('+
               'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
               'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
               'FN_CD, FN_AMT, '+
               'PB_USER_CREATE, PB_USER_NOW) values ('+
               QtdStr(User.pb_cmp)+
               QtdBDMY_WO_TIME(HNData.DatetimeA)+
               QtdBDMY_WO_DATE(HNData.DatetimeA)+
               QtdBDMY_WO_TIME(HNData.VT.vt_date)+
               QtdStr(HNData.VT.vt_no)+

               QtdBDMY_WO_TIME(HNData.VT.asgn_date)+
               QtdStr(HNData.VT.asgn_no)+
               QtdStr(HNData.HN)+
               QtdStr(User.PB_DEP_CD)+
               QtdStr(User.PB_DEP_CD)+

               QtdStr(FieldByName('fn_cdopd'))+
               QtdStr(FieldByName('item_price'))+

               QtdStr(User.pb_user)+
               QtdStr(User.pb_user, ')');

          cds_cmd.Add(Str);
          //cds_change.Execute;
          next;
        end;
      end;
      Filtered := false;
    end;
  end;

  function ReqLAB: string;
  var
    i: integer;
  begin
    result := ' null ';
    with dm_common, dm_common.cds_mkm_pack_d do
    begin

      if cds_mkm_pack_d.RecordCount=0 then
        exit;

      result := ' ''T'' ';

      Grp.Clear;
      while Not Eof do
      begin
        Grp.Add(FieldByName('pb_run_cd').AsString);
        next;
      end;
      Filtered := true;
      for i:=0 to Grp.Count-1 do
      begin
        Filter := 'pb_run_cd='+QtdStr(Grp[i], '');

        Sum := 0;
        First;
        while Not Eof do
        begin
          Sum := FieldByName('item_price').AsFloat+Sum;
          next;
        end;

        V := cds_genno.DataRequest(User.pb_cmp+';'+trim(cds_mkm_pack_d.FieldByName('pb_run_cd').AsString));
        //V := cds_genno.DataRequest(User.pb_cmp+';Grp');
        V := GeneratePrimaryKey(V, 6);

        //XRAY := strtoint(V);
        //cds_change.CommandText :=
        Str := 'insert into lbt_head (MK_PACK_CD, PB_CMP_CD, LB_REQ_NO, LB_REQ_TYPE, LB_REQ_DATE, LB_REQ_TIME, OP_VT_DATE, OP_VT_NO, '+
           'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, IP_AN, IP_CMP_CD, DR_CD, DR_CMP_CD, PB_DEP_CD,'+
           'LB_TOT_PRI, dep_cd, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, pb_dep_cmp_cd)values('+
                  QtdStr(HNData.pack_cd)+
                  QtdStr(User.pb_cmp)+
                  QtdStr(V)+

                  QtdStr(FieldByName('pb_run_cd'))+
                  QtdStr(FormatDateTime('yyyy-mm-dd', HNData.DatetimeA))+
                  QtdStr(FormatDateTime('hh:mm:ss', HNData.DatetimeA))+

                  QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.vt_date))+
                  QtdStr(HNData.VT.vt_no)+

                  QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.asgn_date))+
                  QtdStr(HNData.VT.asgn_no)+
                  QtdStr(HNData.HN)+
                  QtdStr(HNData.IP_AN)+
                  QtdStr(HNData.ip_an)+
                  QtdStr(DOC.em_cd)+
                  QtdStr(DOC.em_cmp_cd)+
                  QtdStr(DOC.pb_dep_cd)+

                  QtdStr(Sum)+
                  QtdStr('')+
                  QtdStr(User.pb_user)+
                  QtdStr(User.pb_user)+
                  QtdStr(User.pb_user)+
                  QtdStr(DOC.pb_dep_cmp_cd, ')');
        cds_cmd.Add(Str);
        //cds_change.Execute;
        First;
        while Not Eof do
        begin
          //cds_change.CommandText :=
          Str := 'insert into lbt_detail (PB_CMP_CD, LB_REQ_NO, LB_REQ_TYPE, '+
                                  'LB_CD, LB_GRP, LB_PRI, '+
                                  'FN_CD, pb_rec_cd, pb_user_create, '+
                                  'PB_USER_LAST, PB_USER_NOW) values ('+
                                   QtdStr(User.pb_cmp)+
                                   QtdStr(V)+
                                   QtdStr(FieldByName('pb_run_cd'))+

                                   QtdStr(FieldByName('item_cd'))+
                                   QtdStr(FieldByName('lb_grp'))+
                                   QtdStr(FieldByName('item_price'))+

                                   QtdStr(FieldByName('fn_cdopd'))+
                                   QtdStr('')+
                                   QtdStr(User.pb_user)+

                                   QtdStr(User.pb_user)+
                                   QtdStr(User.pb_user, ')');
          cds_cmd.Add(Str);
          //cds_change.Execute;

          //cds_change.CommandText :=
          Str := 'insert into fnt_op_keep('+
               'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
               'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
               'FN_CD, FN_AMT, '+
               'PB_USER_CREATE, PB_USER_NOW) values ('+
               QtdStr(User.pb_cmp)+
               QtdBDMY_WO_TIME(HNData.DatetimeA)+
               QtdBDMY_WO_DATE(HNData.DatetimeA)+
               QtdBDMY_WO_TIME(HNData.VT.vt_date)+
               QtdStr(HNData.VT.vt_no)+

               QtdBDMY_WO_TIME(HNData.VT.asgn_date)+
               QtdStr(HNData.VT.asgn_no)+
               QtdStr(HNData.HN)+
               QtdStr(User.PB_DEP_CD)+
               QtdStr(User.pb_dep_cd)+
               
               QtdStr(FieldByName('fn_cdopd'))+
               QtdStr(FieldByName('item_price'))+

               QtdStr(User.pb_user)+
               QtdStr(User.pb_user, ')');
               
          cds_cmd.Add(Str);
          //cds_change.Execute;

          next;
        end;
      end;
      Filtered := false;
    end;
  end;

  function DF: string;
  begin
    result := ' null ';
    with dm_common, dm_common.cds_mkm_pack_d do
    begin
      while not Eof do
      begin
        result := ' ''T'' ';
        //cds_change.CommandText := 'insert into fnt_op_keep('+
        Str := 'insert into fnt_op_keep('+
                   'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
                   'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
                   'FN_CD, FN_AMT, '+
                   'PB_USER_CREATE, PB_USER_NOW) values ('+
                   QtdStr(User.pb_cmp)+
                   QtdBDMY_WO_TIME(HNData.DatetimeA)+
                   QtdBDMY_WO_DATE(HNData.DatetimeA)+
                   QtdBDMY_WO_TIME(HNData.VT.vt_date)+
                   QtdStr(HNData.VT.vt_no)+

                   QtdBDMY_WO_TIME(HNData.VT.asgn_date)+
                   QtdStr(HNData.VT.asgn_no)+
                   QtdStr(HNData.HN)+
                   QtdStr(User.PB_DEP_CD)+
                   QtdStr(User.PB_DEP_CD)+

                   QtdStr(FieldByName('fn_cd'))+
                   QtdStr(FieldByName('item_price'))+

                   QtdStr(User.pb_user)+
                   QtdStr(User.pb_user, ')');
        cds_cmd.Add(Str);
        //cds_change.Execute;
        next;
      end;
    end;
  end;

  function ReqSERVICE: string;
  begin
    result := ' null ';
    with dm_common, dm_common.cds_mkm_pack_d do
    begin

      if cds_mkm_pack_d.RecordCount=0 then
        exit;

      result := ' ''T'' ';

      First;
      while Not Eof do
      begin
        Sum := FieldByName('item_price').AsFloat+Sum;
        next;
      end;

      V := cds_genno.DataRequest(User.pb_cmp+';MISC');
      V := GeneratePrimaryKey(V, 6);

      //cds_change.CommandText :=
      Str := 'insert into svt_head (MK_PACK_CD, PB_CMP_CD, SV_REQ_NO, SV_REQ_DATE, SV_REQ_TIME, OP_VT_DATE, OP_VT_NO, '+
         'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, IP_AN, IP_CMP_CD, DR_CD, DR_CMP_CD, PB_DEP_CD,'+
         'SV_TOT_PRI, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, pb_dep_cmp_cd)values('+
                QtdStr(HNData.pack_cd)+
                QtdStr(User.pb_cmp)+
                QtdStr(V)+

                QtdStr(FormatDateTime('yyyy-mm-dd', HNData.DatetimeA))+
                QtdStr(FormatDateTime('hh:mm:ss', HNData.DatetimeA))+

                QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.vt_date))+
                QtdStr(HNData.VT.vt_no)+

                QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', HNData.VT.asgn_date))+
                QtdStr(HNData.VT.asgn_no)+
                QtdStr(HNData.HN)+
                QtdStr(HNData.IP_AN)+
                QtdStr(HNData.ip_an)+
                QtdStr(DOC.em_cd)+
                QtdStr(DOC.em_cmp_cd)+
                QtdStr(DOC.pb_dep_cd)+

                QtdStr(Sum)+
                //QtdStr('')+
                QtdStr(User.pb_user)+
                QtdStr(User.pb_user)+
                QtdStr(User.pb_user)+
                QtdStr(DOC.pb_dep_cmp_cd, ')');
      cds_cmd.Add(Str);
      //cds_change.Execute;
      First;
      while Not Eof do
      begin
        //cds_change.CommandText :=
        Str := 'insert into svt_detail (PB_CMP_CD, SV_REQ_NO, '+
                                'SV_CD, SV_GRP_CD, SV_PRI, '+
                                'FN_CD, pb_rec_cd, pb_user_create, '+
                                'PB_USER_LAST, PB_USER_NOW) values ('+
                                 QtdStr(User.pb_cmp)+
                                 QtdStr(V)+

                                 QtdStr(FieldByName('item_cd'))+
                                 QtdStr(FieldByName('sv_grp_cd'))+
                                 QtdStr(FieldByName('item_price'))+

                                 QtdStr(FieldByName('fn_cdopd'))+
                                 QtdStr('')+
                                 QtdStr(User.pb_user)+

                                 QtdStr(User.pb_user)+
                                 QtdStr(User.pb_user, ')');
        cds_cmd.Add(Str);
        //cds_change.Execute;
        //Memo1.Lines.Add(cds_change.CommandText);
        //cds_change.CommandText :=
        Str := 'insert into fnt_op_keep('+
             'PB_CMP_CD, FN_TRN_DATE, FN_TRN_TIME, OP_VT_DATE, OP_VT_NO, '+
             'OP_ASGN_DATE, OP_ASGN_NO, OP_HN, PB_DEP_CD, PB_DEP_CMP_CD, '+
             'FN_CD, FN_AMT, '+
             'PB_USER_CREATE, PB_USER_NOW) values ('+
             QtdStr(User.pb_cmp)+
             QtdBDMY_WO_TIME(HNData.DatetimeA)+
             QtdBDMY_WO_DATE(HNData.DatetimeA)+
             QtdBDMY_WO_TIME(HNData.VT.vt_date)+
             QtdStr(HNData.VT.vt_no)+

             QtdBDMY_WO_TIME(HNData.VT.asgn_date)+
             QtdStr(HNData.VT.asgn_no)+
             QtdStr(HNData.HN)+
             QtdStr(User.PB_DEP_CD)+
             QtdStr(User.PB_DEP_CD)+

             QtdStr(FieldByName('fn_cdopd'))+
             QtdStr(FieldByName('item_price'))+

             QtdStr(User.pb_user)+
             QtdStr(User.pb_user, ')');

        //cds_change.Execute;
        cds_cmd.Add(Str);
        next;
      end;
      //Filtered := false;
      // Debug
      //Memo1.Lines.SaveToFile('C:\A.txt');
    end;
  end;

begin
  //frmCommons := TfrmCommons.Create(MISC.App);
  User := MISC.User;
  dm_common := Tdm_common.Create(nil);
  cds_cmd := TStringList.Create;
  with dm_common do
  begin
    try
      with cds_mkm_pack_d do
      begin
        RemoteServer := MISC.RemoteServer;
        cds_genno.RemoteServer := MISC.RemoteServer;
        cds_genno.ProviderName := 'dsp_genno';
        ProviderName := 'dsp_cmd';
        Grp := TStringList.Create;
        Grp.Sorted := true;
        Grp.Duplicates := dupIgnore;


        CommandText :=  'select a.*, d.xr_type_cd, d.pb_run_cd, b.xr_grp, '+
                        'b.fn_cdopd from mkm_pack_d a '+
                        'left join xrm_code b on (a.item_cd=b.xr_cd) '+
                        'left join xrm_grp c on (c.xr_grp=b.xr_grp) '+
                        'left join xrm_type d on (d.xr_type_cd=c.xr_type_cd) '+
                        'where a.mk_cmp_cd='+QtdStr(User.pb_cmp, ' ')+' and a.pack_cd='+QtdStr(HNData.Pack_cd, ' and a.item_type=''XRAY'' and a.pack_d_sts<>''CANCEL'' order by d.pb_run_cd');
        Data := DataRequest(CommandText);
        XRAY := ReqXRAY;

        CommandText :=  'select a.*, d.lb_type_cd, d.pb_run_cd, b.lb_grp, b.fn_cdopd from mkm_pack_d a '+
                        'left join lbm_code b on (a.item_cd=b.lb_cd) '+
                        'left join lbm_grp c on (c.lb_grp=b.lb_grp) '+
                        'left join lbm_type d on (d.lb_type_cd=c.lb_type_cd) '+
                        'where a.mk_cmp_cd='+QtdStr(User.pb_cmp, ' ')+' and a.pack_cd='+QtdStr(HNData.Pack_cd, ' and a.item_type=''LAB'' and a.pack_d_sts<>''CANCEL'' order by d.pb_run_cd');
        Data := DataRequest(CommandText);
        LAB := ReqLAB;

        CommandText :=  'select a.*, b.fn_cd from mkm_pack_d a '+
                        'left join dfm_code b on (a.item_cd =b.df_cd) '+
                        'where a.mk_cmp_cd='+QtdStr(User.pb_cmp, ' ')+' and a.pack_cd='+QtdStr(HNData.Pack_cd, ' and a.item_type=''DF'' and a.pack_d_sts<>''CANCEL'' ');
        Data := DataRequest(CommandText);
        PE := DF;


        CommandText :=  'select a.*, b.fn_cdopd, b.sv_grp_cd from mkm_pack_d a '+
                        'left join svm_code b on (a.item_cd =b.sv_cd) '+
                        'where a.mk_cmp_cd='+QtdStr(User.pb_cmp, ' ')+' and a.pack_cd='+QtdStr(HNData.Pack_cd, ' and a.item_type=''SERVICE'' and a.pack_d_sts<>''CANCEL'' ');
        Data := DataRequest(CommandText);
        SERVICE := ReqSERVICE;

        Str := 'update opt_assign set xr_sts='+XRAY+', lb_sts='+LAB+', df_sts='+PE+
                   ', othr_sts='+SERVICE+
                   ' where OP_VT_DATE='+QtdBDMY_WO_TIME(HNData.VT.vt_date, ' and OP_VT_NO=')+
                   QtdStr(HNData.VT.vt_no, ' and OP_ASGN_DATE=')+
                   QtdBDMY_WO_TIME(HNData.VT.asgn_date, ' and OP_ASGN_NO=')+
                   QtdStr(HNData.VT.asgn_no, ' and OP_HN=')+
                   QtdStr(HNData.HN, '');

        cds_cmd.Add(Str);
        Str := '';
        for j := 0 to cds_cmd.Count-1 do
        begin
          str := str+'"'+cds_cmd[j]+'";';
        end;
        GetMem(result, length(str)+1);
        StrCopy(result, PChar(str));
      end;
    finally
      //Freeandnil(frmCommons);
      dm_common.Free;
    end;
  end;  
end;

function TranferOPD2IPD(HN: PCHAR; VT: TVT; ARemote: TCustomRemoteServer): boolean; stdcall;
var
  cds_tranfer: TClientDataSet;
begin
  dm_common := Tdm_common.Create(nil);
  cds_tranfer := TClientDataSet.Create(dm_common);
  result := false;
  with dm_common do
  begin
    try
      cds_tranfer.RemoteServer := ARemote;
      cds_tranfer.ProviderName := 'dsp_cmd';
      cds.RemoteServer := ARemote;
      cds.ProviderName := 'dsp_cmd';
      cds.CommandText := 'select op_hn from ipt_visit where op_hn='+
                         QtdStr(StrPas(HN), ' and op_vt_no=')+QtdStr(VT.vt_no, ' and op_vt_date=')+
                         QtdBDMY_WO_TIME(VT.vt_date, ' and op_asgn_no=')+
                         QtdStr(VT.asgn_no, ' and op_asgn_date=')+
                         QtdBDMY_WO_TIME(VT.asgn_date, ' ');
      cds.Data := cds.DataRequest(cds.CommandText);
      if cds.IsEmpty then
      begin
        exit;
      end;  

      cds_tranfer.CommandText := 'select FN_CD_SOURCE, FN_CD_TARGET from fnm_tranfer';
      cds_tranfer.Data := cds_tranfer.DataRequest(cds.CommandText);

      //cds := 'select * from fn_op_keep where';
      // VT.vt_no;

    finally
      dm_common.Free;
    end;
  end;
end;

function NestPrintServer(MICS: TMISC; PRT: TPRT): boolean; stdcall;
begin
  dm_common := Tdm_common.Create(nil);
  try
    with dm_common do
    begin
      cds_h1.RemoteServer := MICS.RemoteServer;
      cds_h1.ProviderName := 'dsp_nest';
      if (trim(StrPas(PRT.command_str1)) <> '') then
      begin
        cds_h1.CommandText := StrPas(PRT.command_str1);
        cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
        cds_d1.DataSetField := TDataSetField(cds_h1.Fields[cds_h1.Fields.Count-1]);
        rp.Template.FileName := StrPas(PRT.AFile);
        rp.Template.LoadFromFile;
        rp.DeviceType := StrPas(PRT.DeviceType);
        rp.PrintReport;
      end;
    end;
  finally
    result := true;
    dm_common.Free;
  end;
end;
}
  //NestPrintServer;

exports
  DoCheckup;

begin
end.
 