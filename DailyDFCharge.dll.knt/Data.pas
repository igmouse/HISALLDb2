unit Data;

interface

uses
  SysUtils, Classes, DB, DBClient, MConnect, SConnect, Forms, ExtCtrls,Windows,
  StdCtrls, Dialogs, Variants, cxStyles, cxClasses, cxVGrid, siComp;
type
  TDllUser = Record
    dll_user,
    dll_use_cmp_cd,
    dll_em_cmp_cd,
    dll_em_cd ,
    dll_dft_cmp_cd,
    dll_dft_dep_cd,
    dll_user_type,
    dll_mode,
    dll_asgn_no,
    dll_an,
    dll_table,
    dll_dr_cd,
    dll_dr_cmp_cd    : string;
    dll_asgn_date : TDateTime; 
    dll_RemoteServer : TCustomRemoteServer;
  end;
  TDMDFFIN = class(TDataModule)
    global: TClientDataSet;
    pb_message: TClientDataSet;
    sysdate: TClientDataSet;
    delta: TClientDataSet;
    delta1: TClientDataSet;
    delta2: TClientDataSet;
    pbm_cmp: TClientDataSet;
    dpbm_cmp: TDataSource;
    genno: TClientDataSet;
    delta3: TClientDataSet;
    pbm_depart: TClientDataSet;
    dpbm_depart: TDataSource;
    dfm_agree: TClientDataSet;
    ddfm_agree: TDataSource;
    siLangDispatcher1: TsiLangDispatcher;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function checkaccess(compid,userid,emcd,emcmpcd,programcd,programtitle,formcd,formdes,itemcd,itemdes:variant): bool;
  end;

var
  DMDFFIN: TDMDFFIN;
  DllUser: TDllUser;
  tag:integer;
  serverdate:tdatetime;
  primin,primax:double;
  fld1,fld2,fld3,fld4,fld5,key_fld1,key_fld2,key_fld3,key_fld4,key_fld5,user_last:string;
  s,s1,dlldata,runno,pickchief,paysts:string;
  temp,GrpChk,val_code,getmode,fin,pri,qnty,code,grp,df,Tunit,Tqty,tasgndate,tasgnno,tophn,ptname,tcomp,tpaid,moderef: string;
  PageIdx,x,j,len,len1,len2,len3,len4,reqno,reqyear,lg1,lg2 : integer;
  filemode : (nor,add, edt, del, und, sav);

implementation

uses CommonKHS;


{$R *.dfm}


function TDMDFFIN.checkaccess(compid,userid,emcd,emcmpcd,programcd,programtitle,formcd,formdes,itemcd,itemdes:variant) : bool;
type
  TCheckAccessItem = function(compid,userid,emcd,emcmpcd,programcd,programtitle,formcd,formdes,itemcd,itemdes:variant): bool; StdCall;
var
  LibHandle: THandle;
  CheckAccessItem :TCheckAccessItem;
begin
  result := false;
  LibHandle := LoadLibrary('bin\CheckAccess.DLL');
  try

    if LibHandle = 0 then
       messagedlg('Unable to Load CheckAccess.DLL',mterror,[mbok],0);

    @CheckAccessItem := GetProcAddress(LibHandle, 'CheckAccessItem');

    if not (@CheckAccessItem = nil) then
       if CheckAccessItem(compid,userid,emcd,emcmpcd,'HISFINIPD',programtitle,formcd,formdes,itemcd,itemdes) then result := true;

  finally
    FreeLibrary(LibHandle);
  end;
end;


procedure TDMDFFIN.DataModuleCreate(Sender: TObject);
var i:integer;
begin
  siLangDispatcher1.FileName := ExtractFilePath(ParamStr(0))+'Lang\Languages.sil';
  for i:= 0 to componentcount-1 do
     if components[i] is TClientDataset then
     begin
        if copy(TClientDataset(components[i]).ProviderName,1,3) = 'dsp' then
           TClientDataset(components[i]).RemoteServer :=  dlluser.dll_RemoteServer;
     end;
end;

end.
