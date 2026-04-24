unit CommonDll;

interface

uses
  Forms, windows, DB, DBClient, MConnect, SConnect, CommonKHS, siComp,
  cxLookAndFeels, Controls;
  
type
  PCallBackDll = ^TCallBackDll;
  TCallBackDll = procedure (V:OleVariant);
  
  TVT = packed record
    vt_date, asgn_date: TDateTime;
    vt_no, asgn_no: integer
  end;

  THNData = packed record
    DatetimeA: TDateTime;
    pack_cd,
    HN,
    IP_AN,
    DR_CD,
    dr_cmp_cd,
    PB_DEP_CD,
    pb_dep_cmp_cd: PChar;
    cds_genno: TClientDataSet;
    XUser: TUserInfomation;
    VT: TVT;
  end;

  TGeneral = packed record
    HN,
    LocalHN,
    PTNAME,
    AN,
    Address: PChar;
  end;

  TMISC = packed record
    App: TApplication;
    Self: TControl;
    User: TUserInfomation;
    RemoteServer: TCustomRemoteServer;
    LangDispatcher: TsiLangDispatcher;
    LookAndFeelController: TcxLookAndFeelController;
  end;

  TDOC = packed record
    pb_sec_cmp_cd,
    pb_sec_cd,
    pb_dep_cd,
    pb_dep_cmp_cd,
    em_cd,
    em_cmp_cd: PChar;
  end;

  PPRT = ^TPRT;
  TPRT = packed record
    command_str1,
    command_str2,
    Company,
    caption,
    Address,
    AFile,
    PRT,
    DeviceType: PChar;    
  end;

  TDeposit = packed record
    MICS: TMISC;
    General: TGeneral;
    User: TUserInfomation;
  end;

  TExtraExec = packed record
    MICS: TMISC;
    PATH: PChar;
    cds_fn_code: TClientDataSet;
    User: TUserInfomation;
  end;

  TICD10Exec = packed record
    ADate: TDateTime;
    MISC: TMISC;
    VT: TVT;
    Genaral: TGeneral;
    AddICD10: boolean;
    User: TUserInfomation;
  end;

  TVISITExec = packed record
    App: TApplication;
    vt_date: TDateTime;
    vt_no: integer;
    User: PUserInfomation;
  end;

  TMarketing = packed record
    MICS: TMISC;
    cds_ar, cds_lab_code,
    cds_df_code, cds_xray_code,
    cds_service_code, cds_ctry,
    cds_dist, cds_prov,
    cds_ampr: TClientDataSet;
  end;

  TMaterReturnCard = packed record
    cds_dep,
    cds_emp: TClientDataSet;
  end;

  TReturnCard = packed record
    MISC: TMISC;
    General: TGeneral;
    Master: TMaterReturnCard;
    cmp_rev: PChar;
    //User: TUserInfomation;
  end;

  TCheckContent = packed record
    MISC: TMISC;
    General: TGeneral;
    Assign: PChar;
    vt_date: TDateTime;
    vt_no: integer;
    asgn_date: TDateTime;
    asgn_no: integer;
  end;

  TRecordCard= packed record
    MISC: TMISC;
    General: TGeneral;
    GEN: integer;
  end;

  TTRANFER = packed record
    HOSPITAL_CD,
    HOSPITAL_DES,
    OP_HN,
    OP_LOCAL_HN,
    OP_NAME,
    OP_AGES,
    DEFAULT_DEP,
    DEFAULT_DOC,
    DEFAULT_PAY,
    DEFAULT_AR,
    DEFAULT_PTCompany,
    NEW: String;
  end;       

implementation

end.
 