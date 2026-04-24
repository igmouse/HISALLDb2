unit CommonRef;

interface

uses Forms, DBClient, Controls;

Type
  TConfigUser = Record
    user,
    use_cmp_cd,
    em_cmp_cd,
    em_cd,
    dft_cmp_cd,
    dft_dep_cd,
    user_type: string;
  end;

  TConfigParm = Record
    sndrcv,
    who,
    whocode,
    lang ,
    user,
    usecmp,
    emp,
    dftdep,
    usertype,
    an,
    asgnno: OleVariant;
    asgndate : TDate;
  end;

  TDllUser = Record
    dll_RemoteServer : TCustomRemoteServer;
    dll_user,
    dll_use_cmp_cd,
    dll_em_cmp_cd,
    dll_em_cd,
    dll_dft_cmp_cd,
    dll_dft_dep_cd,
    dll_pat_dep_cd,
    dll_pat_pay_cd,
    dll_user_type,
    dll_dr_cmp_cd,
    dll_dr_cd,
    dll_ar_cd,
    dll_hn,
    dll_an,
    dll_table,
    dll_opdipd : string;
    dll_visit_no,
    dll_asgn_no,
    dll_lang,
    dll_top,
    dll_left : Integer;
    dll_visit_date,
    dll_asgn_date : TDate;
  end;
  
  TUserAccess = Record
    RemoteServer : TCustomRemoteServer;
    cmpcd,
    usercd,
    programcd,
    programtitle,
    formcd,
    formdes,
    itemcd,
    itemdes: String;
  end;

  TConServer = Record
    port,
    Address,
    ServerNAME: OleVariant;
  end;

var
  UserAccess: TUserAccess;
  ConfigUser: TConfigUser;
  DllUser: TDllUser;
  ConfigParm: TConfigParm;
  ConServer: TConServer;

implementation


end.
 