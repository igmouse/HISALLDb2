{unit CommonDll;

interface

uses
  Forms, windows, DB, DBClient, MConnect, SConnect, CommonKHS;
  
type
  PCallBackDll = ^TCallBackDll;
  TCallBackDll = procedure (V:OleVariant);
  
  TVT = record
    vt_date, asgn_date: TDateTime;
    vt_no, asgn_no: integer
  end;

  TGeneral = record
    HN, LocalHN, PTNAME, AN: string;
  end;
    
  TICD10Exec = record
    App: TApplication;
    ADate: TDateTime;
    RemoteServer: TCustomRemoteServer;
    VT: TVT;
    Genaral: TGeneral;
    AddICD10: boolean;
    User: TUserInfomation;
  end;

  TVISITExec = record
    App: TApplication;
    vt_date: TDateTime;
    vt_no: integer;
    User: PUserInfomation;
  end; 

var
  DllApplication: TApplication;
  
procedure DLLUnloadProc(Reason: Integer); register;

implementation

procedure DLLUnloadProc(Reason: Integer); register;
begin
  case Reason of
    DLL_PROCESS_DETACH: Application := DllApplication;
    DLL_PROCESS_ATTACH: begin end;
    DLL_THREAD_ATTACH: begin end;
    DLL_THREAD_DETACH: Application := DllApplication;
  end; 
end;

end.            }

unit CommonDll;

interface

uses
  Forms, windows, DB, DBClient, MConnect, SConnect, CommonKHS, siComp,
  cxLookAndFeels, Controls;
  
type
  PCallBackDll = ^TCallBackDll;
  TCallBackDll = procedure (V:OleVariant);
  
  TVT = record
    vt_date, asgn_date: TDateTime;
    vt_no, asgn_no: integer
  end;

  THNData = packed record
    DatetimeA: TDateTime;
    ar_code,
    pack_cd,
    HN,
    IP_AN,
    FN_PAY_CD,
    DR_CD,
    dr_cmp_cd,
    PB_DEP_CD,
    pb_dep_cmp_cd: PCHAR;
    cds_genno: TClientDataSet;
    XUser: TUserInfomation;
    VT: TVT;
  end;

  TGeneral = packed record
    HN, LocalHN, PTNAME, AN, Address: PCHAR;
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
    em_cmp_cd: PCHAR;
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

  TMaterReturnCard = packed record
    cds_dep,
    cds_emp: TClientDataSet;
  end;

  TReturnCard = packed record
    MISC: TMISC;
    General: TGeneral;
    Master: TMaterReturnCard;
    cmp_rev: PCHAR;
    //User: TUserInfomation;
  end;

  TRecordCard= packed record
    MISC: TMISC;
    General: TGeneral;
    GEN: integer;
  end;

  TTRANFER= packed record
    HOSPITAL_CD,
    HOSPITAL_DES,
    OP_HN,
    OP_LOCAL_HN,
    OP_NAME,
    DEFAULT_DEP,
    DEFAULT_DOC,
    DEFAULT_PAY,
    DEFAULT_AR: PCHAR;
  end;       

//var
  //DllApplication: TApplication;

//procedure DLLUnloadProc(Reason: Integer); register;

implementation

{procedure DLLUnloadProc(Reason: Integer); register;
begin
  case Reason of
    DLL_PROCESS_DETACH: Application := DllApplication;
    DLL_PROCESS_ATTACH: begin end;
    DLL_THREAD_ATTACH: begin end;
    DLL_THREAD_DETACH: Application := DllApplication;
  end;
end;}

end.

 