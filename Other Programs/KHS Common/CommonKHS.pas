unit CommonKHS;

interface

uses Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, SqlTimSt,
     DB, IniFiles, Variants, DBClient, MConnect, SConnect, ADODB, ExtCtrls, cxTextEdit,
     cxEdit, Dialogs, ActnList, cxGridDBTableView;

type
  TCallback = procedure;   

  TUserInfo = record
    dep_cd, user_name, password, IP: string;
  end;

  TConectionServ = record
    DriverName, HostName, DataBase, User_Name, Password: string;
    
  end;

  TCheckState = (cstAdd, cstEdit, cstCancel, cstDelete,
                cstDisable, cstEnable, cstPost, cstFill1,
                cstFill2, cstSave, cstCancelAll, cstAddAll, cstPost2, cstPost3, cstEditAll, cstErr);
  TStateDP = (sdpDelivery, sdpProduct, sdpMaterial);
  TStateAE = (sEdit, sAdd);

  TActType = (act_insert, act_edit, act_none, act_view);

  TCustomer = record
    code,
    name,
    address,
    fax,
    remark,
    tel:string;
  end;

  PCommonSearch = ^TCommonSearch;

  TCommonSearch = record
    code,
    description: string;
  end;

  TCommonSearchA = record
    code,
    description: OleVariant;
  end;

  TGeneralHN = record
    HN, LocalHN: string;
  end;

  TAccess = record
    
  end;

  TScm_acc=array[0..43] of integer;

  PUserInfomation = ^TUserInfomation;

  TUserInfomation = packed record
    pb_cmp,
    pb_cmp_des,
    pb_emp_cmp_cd,
    pb_user,
    pb_user_des,
    pb_dep_cd,
    pb_dep_des,
    pb_emp,
    pb_user_pwd: PCHAR;
    scm_acc: TScm_acc;
  end;

  TAges = record
    Ages, Month, day: string;
  end;

  TFN_Assign = record
    asgns_no: TStringList;
    asgns_date: TStringList;
    asgns_rigth: TStringList;
    
  end;

  TcxFrameControl = class(TWinControl)
  private
    FFramedControl: TControl;
  protected
    procedure AdjustFrameRgn;
    procedure Resize; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure FrameControl(AControl: TControl);
    procedure UpdateFrameControlPos;
  end;
procedure ActionDisableControl(From: TWinControl; Tag: integer=0);
procedure ActionEnableControl(From: TWinControl; Tag: integer=0);
procedure DisableControl(From: TWinControl; Tag: integer=0);
procedure EnableControl(From: TWinControl; Tag: integer=0);
function QtdStr(str: String; c: string=','): string; overload;
function QtdStr(int: integer; c: string=','): string; overload;
function QtdStr(Field: TField; c: string=','): string; overload;
//function QtdStr(TextEdit: TcxTextEdit; c: string=','): string;
function QtdStr(Curr: Currency; width: integer=12; prec: integer=2; c: string=','): string; overload;
function QtdStrNull(str: String; c: string=','): string;
function QtdStrIsOldValue(Field: TField; c: string=','): string;
function DateQtdStr(Field: TField; c: string=','): string;
function WQtdStr(Field: TField; c: string=','): string; overload;
function QtdBDMY(Date_ : TDateTime; c: string=','): string; overload; //D=Date, B=Buddhist Era, M=Month, Y= Year
function QtdBDMYA(Date_ : TDateTime; c: string=','): string; //D=Date, B=Buddhist Era, M=Month, Y= Year
function QtdBDMY(Date_ : TDateTime; Time:string; c: string=','): string; overload; //D=Date, B=Buddhist Era, M=Month, Y= Year
function QtdBDMY_WO_TIME(Date_ : TDateTime; c: string=','): string; overload;
function QtdBDMY_WO_TIME(Field: TField; c: string=','): string; overload;
function QtdBDMY_WO_DATE(Date_ : TDateTime; c: string=','): string; overload;
function QtdBDMY_WO_DATE(Field: TField; c: string=','): string; overload;
function QtdBDMY(StrDate : string; c: string=','): String; overload;
function QtdBDMYDB2(Date_ : TDateTime; c: string=','): string;
function QtdBDMY(D, M, Y: string; S: string='/'; c: string=','): string; overload;//D=Date, B=Buddhist Era, M=Month, Y= Year
function QtdBDMY(Field: TField; c: string=','): string; overload; //D=Date, B=Buddhist Era, M=Month, Y= Year
function IsDataEmtry(Command: TADOQuery; SQLCommand: string): boolean;
function SQLUpdate(Field: TField; ByField:string = ''; C: string = ','): string;
function SQLInsert(Field: TField; ByField:string = ''; C: string = ','): string;
function GenerateSONO(id:integer): string;
function Generate(id, number0:integer): string; overload;
procedure FormatSO(so: string;var Y, Run: integer);
function AQtdStr(A:String): string;
function ACQtdStr(A:String; C: integer=2): string;
function CutOffQtdStr(A: string): string;
function PrimarySONOQtdStr(Field: TField): string;
function PrimaryQtdStr(Field: TField): integer;
// 15-07-2005 create
function Generate(S, placeby:string; number0: integer): string; overload;
function QtdDateTimeDB2(Field: TField; c: string=','): string;

function EncodeText(Buffer: string; Key: char='A'): string;
function DecodeText(Buffer: string; Key: char='A'): string;
function GetDateTimeFromServer(connect: TSocketConnection): TDateTime;
procedure SetPanalTextDef(Panel: TPanel; tag: integer); overload;
procedure SetPanalTextDef(WinControl: TWinControl; tag: integer); overload;
function GetAges(BirthDay:TDatetime): TAges;
function Search(cds_search: TClientDataSet; TextForSearch, return: string): TCommonSearch;
function SearchPartial(cds_searchx:TClientDataSet; SQLSearch, Return: string): TStringList;
procedure NextKeyEnter(Handle: THandle; Key: Word; Shift: TShiftState);
function Ages(D: TDateTime; fnow: TDateTime; non_birth: boolean=false): string;
procedure SetEnable(DBTableView: TcxGridDBTableView);
procedure SetDisable(DBTableView: TcxGridDBTableView);
function GeneratePrimaryKey(S: string; lan: integer): string;
Function BathStrThai(xx : Real): string;

//procedure SetButtonDataSet 

//function Search(TextForSearch, return: string): TCommonSearch;

//function SQLInsert(Value: string; Field: TField): string;

var
  Conserv: TConectionServ;
  User: TUserInfomation;
  Path,ss: string;
  Config: string;
  F: TIniFile;
  T: TFormatSettings;
  TypeDateTime: String;
  GETSONO: string;
  XPrint: boolean; // SO ที่สาทร หรือ โรงงาน
  DateTimeFromServer,
  StartDateTimeFromServer: TDateTime;
  Search_key_press: boolean=true;
  //sql_spec: string='select * from ';

  // 22-09-2004

const
  SONODEF='XX-XXXXXX';
  ConfigFile = 'KHSConfig.ini';
  scm_count = 43;
  fn_type_amount = '฿,0.00;-฿,0.00';
  fn_type_percent = '%,0.00;-%,0.00';
  c_scm_user_sts: array[0..scm_count] of string=
  (
    'PB_ADMIT_STS',          //0
    'PB_AP_STS',             //1
    'PB_APPOINT_STS',        //2
    'PB_AR_STS',             //3
    'PB_CHECKUP_STS',        //4
    'PB_CONSTOCK_STS',       //5
    'PB_CONSTOCK_STS',  //6
    'PB_CTSCAN_STS',         //7
    'PB_DENTAL_STS',         //8
    'PB_DOCTORFEE_STS',      //9
    'PB_DOCTOR_STS',         //10
    'PB_EMERGENCY_STS',      //11
    'PB_EXTERNAL_STS',       //12
    'PB_FINOPD_STS',         //13
    'PB_FINIPD_STS',         //14
    'PB_GL_STS',             //15
    'PB_HEART_STS',          //16
    'PB_HEMO_STS',           //17
    'PB_HOUSE_STS',          //18
    'PB_ICU_STS',            //19
    'PB_LAB_STS',            //20
    'PB_LABOR_STS',          //21
    'PB_MARKET_STS',         //22
    'PB_MIS_STS',            //23
    'PB_MAINTAIN_STS',       //24
    'PB_MEDTOOL_STS',    //25
    'PB_REG_STS',      //26
    'PB_NUTRI_STS',      //27
    'PB_OUTPATIENT_STS',     //28
    'PB_OPERATING_STS',      //29
    'PB_PAYROLL_STS',        //30
    'PB_PHARMACY_STS',       //31
    'PB_PHARMACY_STS',  //32
    'PB_PHYSICAL_STS',       //33
    'PB_PUBRELATION_STS',    //34
    'PB_PURCHASE_STS',       //35
    'PB_PURCHASE_STS',  //36
    'PB_SECURE_STS',         //37
    'PB_STOCK_STS',          //38
    'PB_STOCK_STS',     //39
    'PB_STRETCHER_STS',      //40
    'PB_SCHEDULE_STS',   //41
    'PB_ULTRA_STS',     //42
    'PB_WARD_STS');          //43


implementation

uses DateUtils, cxGridCustomTableView;


function Ages(D: TDateTime; fnow: TDateTime; non_birth: boolean=false): string;
var
  Years, Days, Y, M: integer;
  Year1, Month1, Day1: Word;
  Year2, Month2, Day2: Word;
begin
  if D>fnow then
  begin
    result := 'Error';
    exit;
  end;
  
  if non_birth then
  begin
    fNow := StartOfTheYear(fnow);
  end;

  Years := YearsBetween(fnow, D);
  Y := YearOf(fnow);
  result := inttostr(Years)+' ปี ';
  decodedate(fNow, Year1, Month1, Day1);
  decodedate(D, Year2, Month2, Day2);
  D := IncYear(D, Years);
  M := MonthsBetween(fnow, D);
  if M<>0 then
    result := result+inttostr(M)+' เดือน ';
  Days := Abs(Day2-Day1);
  if Days<>0 then
    result := result+inttostr(Days)+' วัน ';
end;

function EncodeText(Buffer: string; Key: char='A'): string;
var
  pBuf, pEnc: string;
  I, EncVal: Integer;
begin
  pBuf := Buffer;
  pEnc := '';
  for I := 1 to system.Length(pBuf) do
  begin
    EncVal := (Ord(pBuf[I]) + Ord(Key)) mod 256;
    pEnc := pEnc+Chr(EncVal);
  end;
  Result := pEnc;
end;

function GeneratePrimaryKey(S: string; lan: integer): string;
var
  year, count: integer;
begin
  year  := strtoint(copy(s, 1, 4));
  count := strtoint(copy(s, 5, length(s)));
  result := inttostr(year)+Generate(count, lan);
end;

function DecodeText(Buffer: string; Key: char='A'): string;
var
  pBuf, pEnc: string;
  I, CountRead, EncVal: Integer;
begin
  pBuf := Buffer;
  pEnc := '';
  for I := 1 to system.Length(pBuf) do
  begin
    EncVal := (Ord(pBuf[I])-Ord(Key)) mod 256;
    pEnc := pEnc+Chr(EncVal);
  end;
  Result := pEnc;
end;

function GetDateTimeFromServer(connect: TSocketConnection): TDateTime;
var
  cds_date: TClientDataSet;
begin
  cds_date := TClientDataSet.Create(nil);
  cds_date.RemoteServer := connect;
  cds_date.ProviderName := 'dsp_getdatetime';
  try  
    result := TDateTime(cds_date.DataRequest(''));
  finally
    cds_date.Free; 
  end;
end;

function GenerateSONO(id:integer): string;
var
  i: integer;
begin
  result := '';
  for i := length(inttostr(ID)) to 14 do
  begin
    result := result+'0';
  end;
  result := result+inttostr(ID);
end;

function Generate(id, number0:integer): string;
var
  i: integer;
begin
  result := '';
  for i := length(inttostr(ID)) to number0-1 do
  begin
    result := result+'0';
  end;
  result := result+inttostr(ID);
end;

// 15-07-2005 create
function Generate(S, placeby:string; number0: integer): string;
var
  i: integer;
begin
  result := '';
  S := Trim(S);
  for i := length(S) to number0-1 do
  begin
    result := result+placeby;
  end;
  result := S+result;
end;

procedure EnableControl(From: TWinControl; Tag: integer=0);
var
  i: integer;
begin
  for i := 0 to From.ControlCount-1 do
  begin
    if From.Controls[i].Tag=Tag then
    begin
      From.Controls[i].Enabled := True;
    end;
  end;
end;

procedure ActionEnableControl(From: TWinControl; Tag: integer=0);
var
  i: integer;
begin
  for i := 0 to From.ComponentCount -1 do
  begin
    if From.Components[i] is TAction then
      if From.Components[i].Tag=Tag then
      begin
        TAction(From.Components[i]).Enabled := true;
      end;
  end;
end;


procedure ActionDisableControl(From: TWinControl; Tag: integer=0);
var
  i: integer;
begin
  for i := 0 to From.ComponentCount -1 do
  begin
    if From.Components[i] is TAction then
      if From.Components[i].Tag=Tag then
      begin
        TAction(From.Components[i]).Enabled := False;
      end;
  end;
end;

procedure DisableControl(From: TWinControl; Tag: integer=0);
var
  i: integer;
begin
  for i := 0 to From.ControlCount-1 do
  begin
    if From.Controls[i].Tag=Tag then
    begin
      From.Controls[i].Enabled := False;
    end;
  end;
end;

function QtdStr(str: String; c: string=','): string; overload;
begin
  result := quotedstr(str)+c;
end;

function QtdStr(int: integer; c: string=','): string; overload;
begin
  result := inttostr(int)+c;
end;

function QtdStr(Curr: Currency; width: integer=12; prec: integer=2; c: string=','): string; overload;
begin
  result := trim(format('%'+inttostr(width)+'.'+inttostr(prec)+'f', [Curr]))+c;
end;

function QtdStrNull(str: String; c: string=','): string;
begin
  if trim(str)='' then
  begin
    result := 'null'+c
  end
  else
    result := quotedstr(str)+c
end;

function QtdBDMY(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd hh:mm:ss', Date_))+c;
end;

function QtdBDMYA(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd hh:mm:ss', Date_))+c;
end;

function QtdBDMY(Date_ : TDateTime; Time:string; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd ', Date_)+time)+c;
end;

function QtdBDMY_WO_TIME(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd 00:00:00', Date_))+c;
end;

function QtdBDMY_WO_TIME(Field: TField; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('yyyy-mm-dd 00:00:00', Field.AsDateTime))+c;
end;

function QtdBDMY_WO_DATE(Date_ : TDateTime; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('hh:mm:ss', Date_))+c;
end;

function QtdBDMY_WO_DATE(Field: TField; c: string=','): string;
begin
  result := quotedstr(Formatdatetime('hh:mm:ss', Field.AsDateTime))+c;
end;

function QtdBDMYDB2(Date_ : TDateTime; c: string=','): string;
var
  S: TSQLTimeStamp;
begin
  S := DateTimeToSQLTimeStamp(Date_);
  //result := quotedstr(IntToStr(S.Year)+'-'+IntToStr(S.Month)+'-'+IntToStr(S.Day))+c;
  result := quotedstr(IntToStr(S.Day)+'/'+IntToStr(S.Month)+'/'+IntToStr(S.Year+543))+c;
end;


function QtdBDMY(D, M, Y: string; S: string='/'; c: string=','): string;
begin
  result := quotedstr(Y+S+M+S+D)+ C;
end;

function QtdBDMY(StrDate : string; c: string=','): string;
var
  D: TDateTime;
  dd, mm, yy: word;
begin
  T.ShortDateFormat := 'dd/mm/yyyy';
  D := StrToDate(StrDate, T);
  DecodeDate(D, yy, mm, dd);
  //yy := yy-543;
  D := EncodeDate(yy, mm, dd);
  //T.ShortDateFormat := 'dd/mm/yyyy';
  //D := StrToDate(StrDate, T);
  T.ShortDateFormat := 'yyyy/mm/dd';
  result := QtdStr(DateToStr(D, T), c);
end;

function IsDataEmtry(Command: TADOQuery; SQLCommand: string): boolean;
begin
  result := true;
  Command.Close;
  Command.SQL.Text := SQLCommand;
  Command.Open;
  if not Command.IsEmpty then
  begin
    result := false;
  end;
  Command.Close;
end;

function SQLUpdate(Field: TField; ByField:string=''; C: string = ','): string;
var
  S: string;
  FieldName: string;
begin
  result := '';
  if trim(ByField)='' then
    FieldName := Field.FieldName
  else
    FieldName := ByField;

  if VarType(Field.Value)<>varNull then
  begin
    result := '';
    case Field.DataType of
      ftBoolean:begin
                  if Field.AsBoolean then
                  begin
                    result := FieldName+'=1'+C
                  end
                  else
                  begin
                    result := FieldName+'=0'+C
                  end;
                end;
      ftString, ftWord, ftMemo, ftFmtMemo, ftWideString
                : begin
                  S := Field.NewValue;
                  result := FieldName+'='+QtdStr(S, C);
                end;
      ftInteger,
      ftSmallint,
      ftLargeint
              :   begin
                    result := FieldName+'='+floattostr(Field.NewValue)+C;
                  end;
      ftFloat,
      ftCurrency,
      ftBCD,
      ftFMTBcd
                : begin
                    //result := format('%f', [Field.NewValue]);
                    result := FieldName+'='+floattostr(Field.NewValue)+C;
                  end;
      ftDate:     begin
                    result := FieldName+'='+QtdStr(FormatDateTime('yyyy-mm-dd', Field.NewValue), C);
                  end;
      ftTime:     begin
                    result := FieldName+'='+QtdStr(FormatDateTime('hh:mm:ss', Field.NewValue), C);
                  end;            
      ftDateTime,
      ftTimeStamp:begin
                    result := FieldName+'='+QtdStr(FormatDateTime('yyyy-mm-dd hh:mm:ss', Field.NewValue), C);
                  end;
    end;
  end;
end;

function SQLInsert(Field: TField; ByField:string = ''; C: string = ','): string;
var
  S: string;
  FieldName: string;
begin
  result := '';
  if trim(ByField)='' then
    FieldName := Field.FieldName
  else
    FieldName := ByField;

  if (VarType(Field.Value)<>varNull) AND (VarType(Field.Value)<>varEmpty) then
  begin
    case Field.DataType of
      ftBoolean:begin
                  if Field.AsBoolean then
                  begin
                    result := FieldName+C;
                    ss     := ss+'1'+C;
                  end
                  else
                  begin
                    result := FieldName+C;
                    ss     := ss+'0'+C;
                  end;
                end;
      ftString: begin
                  S      := Field.NewValue;
                  result := FieldName+C;
                  ss     := ss+QtdStr(S, C);
                end;
      ftInteger,
      ftCurrency,
      ftFloat,
      ftSmallint,
      ftBCD,
      ftFMTBcd:   begin
                    result := FieldName+C;
                    ss     := ss+floattostr(Field.NewValue)+C;
                  end;
      ftDateTime,
      ftDate,
      ftTime,
      ftTimeStamp:begin
                    result := FieldName+C;
                    ss     := ss+QtdStr(FormatDateTime('yyyy-mm-dd hh:mm:ss', Field.NewValue), C);
                  end;
    end;
  end;
end;

function QtdBDMY(Field: TField; c: string=','): string; overload; //D=Date, B=Buddhist Era, M=Month, Y= Year
var
  S: TSQLTimeStamp;
begin
  if Field.IsNull then
  begin
    result := 'null'+c;
    exit;
  end;
  S := DateTimeToSQLTimeStamp(Field.AsDateTime);
  result := quotedstr(IntToStr(S.Year)+'-'+IntToStr(S.Month)+'-'+IntToStr(S.Day))+c;
  //result := quotedstr(IntToStr(S.Day)+'/'+IntToStr(S.Month)+'/'+IntToStr(S.Year))+c;
end;

function QtdDateTimeDB2(Field: TField; c: string=','): string;
begin
  result := quotedstr(FormatDateTime('yyyy-mm-dd hh:mm:ss', Field.AsDateTime))+c;
end;

function DateQtdStr(Field: TField; c: string=','): string;
begin
  if Field.IsNull then
  begin
    result := 'null'+c;
    exit;
  end;
  case Field.DataType of
    ftTimeStamp:begin
                  T.ShortDateFormat := TypeDateTime;
                  result := QtdStr(DateToStr(Field.AsDateTime, T), C);
                end;
  end;
end;

function QtdStr(Field: TField; c: string=','): string; overload;
begin
  if Field.IsNull then
  begin
    result := 'null'+c;
    exit;
  end;
  case Field.DataType of
    ftBoolean	: begin
                if Field.AsBoolean then
                    result := '1'+C
                  else
                    result := '0'+C;
                end;
    ftString, ftWord, ftMemo, ftFmtMemo, ftWideString:
              begin
                result := quotedstr(Field.AsString)+c;
              end;
    ftInteger,
    ftCurrency,
    ftFloat,
    ftSmallint,
    ftBCD,
    ftFMTBcd,
    ftLargeint
            : begin
                {if LowerCase(Field.FieldName)='group' then
                  result := Field.AsString'+c;
                else
                  result := Field.FieldName+'='+QtdStr(Field.NewValue, C);}
                result := Field.AsString+c;
              end;
    ftDate:     begin
                  result := QtdStr(FormatDateTime('yyyy-mm-dd', Field.Value), C);
                end;
    ftTime:     begin
                  result := QtdStr(FormatDateTime('hh:mm:ss', Field.Value), C);
                end;
    ftDateTime,
    ftTimeStamp:begin
                  result := QtdStr(FormatDateTime('yyyy-mm-dd hh:mm:ss', Field.Value), C);
                end;
  end;
end;

function QtdStrIsOldValue(Field: TField; c: string=','): string;
var
  S: TSQLTimeStamp;
  Str: string;
begin
  if VarType(Field.OldValue)=varNull then
  begin
    result := 'null'+c;
    exit;
  end;
  case Field.DataType of
    ftString: begin
                result := quotedstr(Field.OldValue)+c;
              end;
    ftInteger,
    ftCurrency,
    ftFloat,
    ftSmallint,
    ftBCD,
    ftFMTBcd
            : begin
                Str := Field.OldValue;
                if trim(Str)='' then
                begin
                  result := 'null'+ c;
                  exit;
                end;
                result := Str+c;
              end;
    {ftDateTime,
    ftDate,
    ftTimeStamp:begin
    
                  S := DateTimeToSQLTimeStamp(Field.OldValue);
                  result := quotedstr(IntToStr(S.Year)+'/'+IntToStr(S.Month)+'/'+IntToStr(S.Day))+c;
                end;}
  end;
end;

function AQtdStr(A:String): string;
var
  i: integer;
begin
  Result := '';
  for i:=1 to length(A)-2 do
  begin
    result := result+A[i];
  end;
end;

function ACQtdStr(A:String; C: integer=2): string;
var
  i: integer;
begin
  Result := '';
  for i:=1 to length(A)-C do
  begin
    result := result+A[i];
  end;
end;

function CutOffQtdStr(A: string): string;
var
  i: integer;
  C: char;
begin
  A := trim(A);
  result := A;
  i := Length(A);
  if A[i]=',' then
  begin
    A[i] := ' ';
    result := trim(A);
  end
end;

function WQtdStr(Field: TField; c: string=','): string; overload;
begin
  //result := quotedstr(Field.OldValue)+c;
  //if Field.OldValue>0 then
  //begin
  case Field.DataType of
    ftString: begin
                result := quotedstr(Field.OldValue)+c;
              end;
    ftInteger,
    ftCurrency,
    ftFloat,
    ftSmallint,
    ftBCD,
    ftFMTBcd
            : begin
                result := Field.OldValue+c;
              end;
  end;
  //end;
end;

procedure FormatSO(so: string;var Y, Run: integer);
var
  i: integer;
  S: string;
begin
  s := '';
  for i:=1 to 2 do
  begin
    s := s + so[i]
  end;
  Y := strtoint(s);
  
  s := '';
  for i:=4 to 9 do
  begin
    s := s + so[i]
  end;
  Run := strtoint(s);
  
end;

function PrimarySONOQtdStr(Field: TField): string;
var
  S: string;
begin
  result := '';
  if Field.IsNull then
    exit;
  S := Field.NewValue;
  if uppercase(S)='XX-XXXXXX' then
    exit;
  if trim(S)='' then
    exit;
  result := S;
end;

function PrimaryQtdStr(Field: TField): integer;
var
  i: integer;
begin
  result := 0;
  if not Field.IsNull then
    exit;
  i := Field.NewValue;
  if i>0 then
    exit;
end;

procedure SetPanalTextDef(Panel: TPanel; tag: integer);
var
  i: integer;
begin
  for i := 0 to Panel.ControlCount-1 do
  begin
    if Panel.Controls[i] is TcxTextEdit then
    begin
      if (Panel.Controls[i] as TcxTextEdit).Tag=tag then
      begin
        TcxTextEdit(Panel.Controls[i]).Text := '';
        //TcxTextEdit(Panel.Controls[i]).Repaint;
      end;
    end;
  end;
end;

procedure SetPanalTextDef(WinControl: TWinControl; tag: integer);
var
  i: integer;
begin
  for i := 0 to WinControl.ControlCount-1 do
  begin
    if WinControl.Controls[i] is TcxCustomTextEdit then
    begin
      if (WinControl.Controls[i] as TcxCustomTextEdit).Tag=tag then
      begin
        TcxCustomTextEdit(WinControl.Controls[i]).Text := '';
        //TcxTextEdit(Panel.Controls[i]).Repaint;
      end;
    end;
  end;
end;

function GetAges(BirthDay: TDatetime): TAges;
var
  y,m,d,yn,mn,dn : word;
  mysysdate,bdate,sysdate : Tdate;
  str,S : string;
begin
  sysdate := DateTimeFromServer+now;
  S := FormatDateTime('dd/mm/yyyy', BirthDay);
  if (S <> '  /  /    ')then
  begin
    decodedate(sysdate,y,m,d);
    if ((strtoint(copy(S,7,4))) mod 4) = 0 then
    begin
      if copy(S,1,5) = '29/02' then
      begin
        S := '28/02/'+copy(S,7,4);
        bdate := strtodate(S);
        decodedate(bdate,yn,mn,dn);
        bdate := encodedate(yn,mn,dn);
        S := '29/02/'+copy(S,7,4);
      end
      else
      begin
        bdate := strtodate(S);
        decodedate(bdate,yn,mn,dn);
        bdate := encodedate(yn,mn,dn);
      end
    end
    else
    begin
      //Messagedlg('ใส่วันที่ไม่ถูกต้อง',mtwarning,[mbok],0);
      if copy(S,1,5) = '29/02' then
      begin
        S := '28/02/'+copy(S,7,4);
        bdate := strtodate(S);
        decodedate(bdate,yn,mn,dn);
        bdate := encodedate(yn,mn,dn);
        S := '28/02/'+copy(S,7,4);
      end
      else
      begin
        bdate := strtodate(S);
        decodedate(bdate,yn,mn,dn);
        bdate := encodedate(yn,mn,dn);
      end;
    end;

    mysysdate := encodedate(y,m,d);
    if mysysdate >= bdate then
      begin
        decodedate(bdate,yn,mn,dn);
        m := (12-mn)+m;
        if m >= 12 then
          m := m - 12;
        Result.Month := floattostr(m);
        str := floattostr(trunc((mysysdate - bdate)/365));
        Result.Ages := str;
      end
    else
      begin
        messagedlg('กรุณาใส่วันเกิดให้ถูกต้องด้วย',mterror,[mbyes],0);
        Result.Ages := '';
        Result.Month := '';
      end;
  end;
end;

function Search(cds_search: TClientDataSet; TextForSearch, return: string): TCommonSearch;
var
  S: TStringList;
begin
  S := SearchPartial(cds_search, TextForSearch, return);
  Result.code := '';
  Result.description := '';
  if S<>nil then
  begin
    Result.code := S[0];
    Result.description := S[1];
    s.Free;
  end;
end;

function SearchPartial(cds_searchx:TClientDataSet; SQLSearch, Return: string): TStringList;
var
  S: TStringList;
  i: integer;
begin
  cds_searchx.Close;
  cds_searchx.CommandText := SQLSearch;
  cds_searchx.Open;
  result := nil;
  if cds_searchx.IsEmpty then
    exit;
  Result := TStringList.Create;
  S := TStringList.Create;
  S.Delimiter := ';';
  S.DelimitedText := Return;
  try
    for i:=0 to S.Count-1 do
    begin
      result.Add(cds_searchx.fieldbyname(S[i]).asstring);
    end
  finally
    S.Free;
    cds_searchx.Close;
  end;
end;

{function Search(TextForSearch, return: string): TCommonSearch;
var
  S: TStringList;
  i: integer;
begin
  with dm_reg do
  begin
    S := SearchPartial(cds_search, TextForSearch, return);
    Result.code := '';
    Result.description := '';
    if S<>nil then
    begin
      Result.code := S[0];
      Result.description := S[1];
      s.Free;
    end;
  end;
end;}


{TcxFrameControl}

procedure TcxFrameControl.AdjustFrameRgn;
const AElipsWidth = 4;
var
  ARgn1,ARgn2: HRGN;
  ARect: TRect;
begin
  if Parent <> nil then
  begin
    ARect := Rect(0, 0, Width, Height);
    ARgn1 := CreateRoundRectRgn(ARect.Left, ARect.Top, ARect.Right, ARect.Bottom, AElipsWidth, AElipsWidth);
    InflateRect(ARect, -2, -2);
    ARgn2 := CreateRoundRectRgn(ARect.Left, ARect.Top, ARect.Right, ARect.Bottom, AElipsWidth, AElipsWidth);
    CombineRgn(ARgn1, ARgn2, ARgn1, RGN_XOR);
    SetWindowRgn(Handle, ARgn1, True);
    DeleteObject(ARgn1);
    DeleteObject(ARgn2);
  end;
end;

constructor TcxFrameControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Color := clRed;
end;

procedure TcxFrameControl.FrameControl(AControl: TControl);
begin
  FFramedControl := AControl;
  UpdateFrameControlPos;
end;

procedure TcxFrameControl.Resize;
begin
  AdjustFrameRgn;
  inherited;
end;

procedure TcxFrameControl.UpdateFrameControlPos;
var
  ARect, ADestRect: TRect;
begin
  if not Assigned(FFramedControl) then Exit;
  ARect := FFramedControl.Parent.ClientRect;
  if FFramedControl.Left < 0 then
    ADestRect.Left := 0
  else
    ADestRect.Left := FFramedControl.Left;
  if FFramedControl.Top < 0 then
    ADestRect.Top := 0
  else
    ADestRect.Top := FFramedControl.Top;
  if (FFramedControl.Left +  FFramedControl.Width) >= ARect.Right then
    ADestRect.Right := ARect.Right - ADestRect.Left
  else
    ADestRect.Right := FFramedControl.Width;
  if (FFramedControl.Top + FFramedControl.Height) >= ARect.Bottom then
    ADestRect.Bottom := ARect.Bottom - ADestRect.Top
  else
    ADestRect.Bottom := FFramedControl.Height;
  ADestRect.TopLeft := FFramedControl.Parent.ClientToScreen(ADestRect.TopLeft);
  ADestRect.TopLeft := Parent.ScreenToClient(ADestRect.TopLeft);
  ADestRect.Right := ADestRect.Right + ADestRect.Left;
  ADestRect.Bottom := ADestRect.Bottom + ADestRect.Top;
  BoundsRect := ADestRect;
  BringToFront;
end;

procedure NextKeyEnter(Handle: THandle; Key: Word; Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       sendmessage(handle, WM_NEXTDLGCTL, 0, 0);
                     end;
        end;
end;

procedure SetEnable(DBTableView: TcxGridDBTableView);
begin
  with DBTableView.OptionsData do
  begin
    Appending := true;
    Deleting  := true;
    DeletingConfirmation := true;
    Editing := true;
    Inserting := true;
  end;
end;

procedure SetDisable(DBTableView: TcxGridDBTableView);
begin
  with DBTableView.OptionsData do
  begin
    Appending := false;
    Deleting  := false;
    DeletingConfirmation := false;
    Editing := false;
    Inserting := false;
  end;
end;

Function BathStrThai(xx : Real): string;
var x,x1 : single;
    sumamount : real;
    L3,L6,L7,L8,L9,str : string;
const
    bth = 'บาท';
    Netbth = 'บาทถ้วน';
    fit = 'สตางค์';
    mil = 'ล้าน';
    a : array[0..9] of string = ('','เอ็ด','สอง','สาม','สี่','ห้า','หก','เจ็ด','แปด','เก้า');
    b : array[0..9] of string = ('','สิบ','ยี่สิบ','สามสิบ','สี่สิบ','ห้าสิบ','หกสิบ','เจ็ดสิบ','แปดสิบ','เก้าสิบ');
    c : array[0..9] of string = ('','หนึ่งร้อย','สองร้อย','สามร้อย','สี่ร้อย','ห้าร้อย','หกร้อย','เจ็ดร้อย','แปดร้อย','เก้าร้อย');
    z : array[0..9] of string = ('','หนึ่งพัน','สองพัน','สามพัน','สี่พัน','ห้าพัน','หกพัน','เจ็ดพัน','แปดพัน','เก้าพัน');
    e : array[0..9] of string = ('','หนึ่งหมื่น','สองหมื่น','สามหมื่น','สี่หมื่น','ห้าหมื่น','หกหมื่น','เจ็ดหมื่น','แปดหมื่น','เก้าหมื่น');
    f : array[0..9] of string = ('','หนึ่งแสน','สองแสน','สามแสน','สี่แสน','ห้าแสน','หกแสน','เจ็ดแสน','แปดแสน','เก้าแสน');
    g : array[0..9] of string = ('','หนึ่งล้าน','สองล้าน','สามล้าน','สี่ล้าน','ห้าล้าน','หกล้าน','เจ็ดล้าน','แปดล้าน','เก้าล้าน');
begin
  sumamount := xx;//ค่าเลขจำนวนเต็ม
  L3 := floattostr(int(sumamount));
  x := (sumamount - int(sumamount)) * 100;
  if Length(floattostr(x)) > 2 then
    begin
      x := strtofloat(copy(floattostr((sumamount - int(sumamount))*1000),1,2));
      x1 := strtofloat(copy(floattostr((sumamount - int(sumamount)) * 1000),3,1));
      if x1 >= 5 then
        L6 := floattostr(x+1)
      else
        L6 := floattostr(x);
    end
  else
    L6 := floattostr(x);

  if L6 = '0' then
    Case Length(L3) of
       1 : begin
             if L3[1] = '0' then
               str := 'ศูนย์'+NetBth
             else
             if L3[1] = '1' then
               str := 'หนึ่ง'+NetBth
             else str := a[strtoint(L3[1])]+NetBth
           end;
       2 : str := b[strtoint(L3[1])]+a[strtoint(L3[2])]+NetBth;
       3 : str := c[strtoint(L3[1])]+b[strtoint(L3[2])]+a[strtoint(L3[3])]+NetBth;
       4 : str := z[strtoint(L3[1])]+c[strtoint(L3[2])]+b[strtoint(L3[3])]+a[strtoint(L3[4])]+NetBth;
       5 : str := e[strtoint(L3[1])]+z[strtoint(L3[2])]+c[strtoint(L3[3])]+b[strtoint(L3[4])]+a[strtoint(L3[5])]+NetBth;
       6 : str := f[strtoint(L3[1])]+e[strtoint(L3[2])]+z[strtoint(L3[3])]+c[strtoint(L3[4])]+b[strtoint(L3[5])]+a[strtoint(L3[6])]+NetBth;
       7 : str := g[strtoint(L3[1])]+f[strtoint(L3[2])]+e[strtoint(L3[3])]+z[strtoint(L3[4])]+c[strtoint(L3[5])]+b[strtoint(L3[6])]+a[strtoint(L3[7])]+NetBth;
       8 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,2))));
             L8 := copy(L3,3,6);
             str := b[strtoint(L7[1])]+a[strtoint(L7[2])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
       9 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,3))));
             L8 := copy(L3,4,7);
             str := c[strtoint(L7[1])]+b[strtoint(L7[2])]+a[strtoint(L7[3])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
      10 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,4))));
             L8 := copy(L3,5,8);
             str := z[strtoint(L7[1])]+c[strtoint(L7[2])]+b[strtoint(L7[3])]+a[strtoint(L7[4])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
      11 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,5))));
             L8 := copy(L3,6,9);
             str := e[strtoint(L7[1])]+z[strtoint(L7[2])]+c[strtoint(L7[3])]+b[strtoint(L7[4])]+a[strtoint(L7[5])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
      12 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,6))));
             L8 := copy(L3,7,10);
             str := f[strtoint(L7[1])]+e[strtoint(L7[2])]+z[strtoint(L7[3])]+c[strtoint(L7[4])]+b[strtoint(L7[5])]+a[strtoint(L7[6])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
      13 : begin
             L7 := floattostr(int(strtofloat(copy(L3,1,7))));
             L8 := copy(L3,8,11);
             str := g[strtoint(L7[1])]+f[strtoint(L7[2])]+e[strtoint(L7[3])]+z[strtoint(L7[4])]+c[strtoint(L7[5])]+b[strtoint(L7[6])]+a[strtoint(L7[7])]+mil;
             str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+NetBth;
           end;
    end
  else
    begin
      case Length(L3) of
         1 : begin
               if L3[1] = '0' then
                 str := ''
               else
               if L3[1] = '1' then
                 str := 'หนึ่ง'+Bth
               else str := a[strtoint(L3[1])]+Bth;
             end;
         2 : str := b[strtoint(L3[1])]+a[strtoint(L3[2])]+Bth;
         3 : str := c[strtoint(L3[1])]+b[strtoint(L3[2])]+a[strtoint(L3[3])]+Bth;
         4 : str := z[strtoint(L3[1])]+c[strtoint(L3[2])]+b[strtoint(L3[3])]+a[strtoint(L3[4])]+Bth;
         5 : str := e[strtoint(L3[1])]+z[strtoint(L3[2])]+c[strtoint(L3[3])]+b[strtoint(L3[4])]+a[strtoint(L3[5])]+Bth;
         6 : str := f[strtoint(L3[1])]+e[strtoint(L3[2])]+z[strtoint(L3[3])]+c[strtoint(L3[4])]+b[strtoint(L3[5])]+a[strtoint(L3[6])]+Bth;
         7 : str := g[strtoint(L3[1])]+f[strtoint(L3[2])]+e[strtoint(L3[3])]+z[strtoint(L3[4])]+c[strtoint(L3[5])]+b[strtoint(L3[6])]+a[strtoint(L3[7])]+Bth;
         8 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,2))));
               L8 := copy(L3,3,6);
               str := b[strtoint(L7[1])]+a[strtoint(L7[2])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
         9 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,3))));
               L8 := copy(L3,4,7);
               str := c[strtoint(L7[1])]+b[strtoint(L7[2])]+a[strtoint(L7[3])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
        10 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,4))));
               L8 := copy(L3,5,8);
               str := z[strtoint(L7[1])]+c[strtoint(L7[2])]+b[strtoint(L7[3])]+a[strtoint(L7[4])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
        11 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,5))));
               L8 := copy(L3,6,9);
               str := e[strtoint(L7[1])]+z[strtoint(L7[2])]+c[strtoint(L7[3])]+b[strtoint(L7[4])]+a[strtoint(L7[5])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
        12 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,6))));
               L8 := copy(L3,7,10);
               str := f[strtoint(L7[1])]+e[strtoint(L7[2])]+z[strtoint(L7[3])]+c[strtoint(L7[4])]+b[strtoint(L7[5])]+a[strtoint(L7[6])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
        13 : begin
               L7 := floattostr(int(strtofloat(copy(L3,1,7))));
               L8 := copy(L3,8,11);
               str := g[strtoint(L7[1])]+f[strtoint(L7[2])]+e[strtoint(L7[3])]+z[strtoint(L7[4])]+c[strtoint(L7[5])]+b[strtoint(L7[6])]+a[strtoint(L7[7])]+mil;
               str := str + f[strtoint(L8[1])]+e[strtoint(L8[2])]+z[strtoint(L8[3])]+c[strtoint(L8[4])]+b[strtoint(L8[5])]+a[strtoint(L8[6])]+Bth;
             end;
      end;
      case Length(L6) of
         1 : begin
               if L6[1] = '1' then
                 str := str+'หนึ่ง'+fit
               else
                 str := str+a[strtoint(L6[1])]+fit;
             end;
         2 : str := str + b[strtoint(L6[1])]+a[strtoint(L6[2])]+fit;
      end;
    end;
  L9 := '- '+str+' -';
  Result := L9;
end;



initialization
  GetLocaleFormatSettings(LOCALE_SYSTEM_DEFAULT, T);
  T.ShortDateFormat := 'yyyy/mm/dd';

end.

