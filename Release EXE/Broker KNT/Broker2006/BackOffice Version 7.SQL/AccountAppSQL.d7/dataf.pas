unit dataf;

{$WARN SYMBOL_PLATFORM OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, ComServ, ComObj, VCLCom, DataBkr,
  DBClient, AccountAppSQL_TLB, StdVcl,Variants,Registry,DateUtils,
  Provider, DB, DBTables;

type
  Tdata = class(TRemoteDataModule, Idata)
    Database1: TDatabase;
    dbx_genno: TQuery;
    dbx_gennoPB_VT_CD: TStringField;
    dbx_gennoPB_RUN_CD: TStringField;
    dbx_gennoPB_RUN_DES: TStringField;
    dbx_gennoPB_RUN_NO: TIntegerField;
    dbx_gennoPB_RUN_YR: TSmallintField;
    dbx_gennoPB_RUN_DATE: TDateTimeField;
    dbx_gennoPB_UPDATE_STS: TStringField;
    dbx_sqlcmd: TQuery;
    sqlcmd: TDataSetProvider;
    genno: TDataSetProvider;
    systemdate: TDataSetProvider;
    function sqlcmdDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function gennoDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    function systemdateDataRequest(Sender: TObject;
      Input: OleVariant): OleVariant;
    procedure Database1BeforeConnect(Sender: TObject);
  private
    { Private declarations }
    tempDes,inputtext,log,log1,tmpstr,effdate:string;
    d1,m1,y1,D2,M2,Y2:word;
    mydate:tdatetime;
    runno,runyr,incyearno:integer;
    function GetRegistryValue(KeyName,Stringval: string): string;

  protected
    class procedure UpdateRegistry(Register: Boolean; const ClassID, ProgID: string); override;
  public
    { Public declarations }
  end;

implementation

{$R *.DFM}

class procedure Tdata.UpdateRegistry(Register: Boolean; const ClassID, ProgID: string);
begin
  if Register then
  begin
    inherited UpdateRegistry(Register, ClassID, ProgID);
    EnableSocketTransport(ClassID);
    EnableWebTransport(ClassID);
  end else
  begin
    DisableSocketTransport(ClassID);
    DisableWebTransport(ClassID);
    inherited UpdateRegistry(Register, ClassID, ProgID);
  end;
end;

function Tdata.sqlcmdDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
begin
  with (Sender as TDataSetProvider) do
  begin
    with (dataset as TQuery) do
    begin
     (dataset as TQuery).close;
     (dataset as TQuery).sql.clear;
     (dataset as TQuery).sql.add(input);
     if uppercase(copy(trim(input),1,1)) = 'S' then
     begin
       (dataset as TQuery).open;
       Result := Data;
     end
       else
         begin
           execsql;
           Result := null;
         end;
     close;
    end;
  end;
end;

function Tdata.gennoDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
label l0;
begin
l0:
if log<>'' then
   goto l0
else
   begin
   runno:=0;runyr:=0;
   log:='T';
   inputtext:=copy(input,1,6);
   DBX_Genno.close;
   DBX_Genno.sql.Clear;
   DBX_Genno.sql.Add('SELECT * FROM pbm_ctrl where pb_run_cd='''+inputtext+'''');
   DBX_Genno.open;

   mydate := IncYear(now,IncYearNo);

   if formatdatetime('ddmm',mydate) <> effdate then mydate := IncYear(mydate,-1);

   DecodeDate(mydate,Y1,M1,D1);

   DecodeDate(DBX_GennoPB_RUN_DATE.asdatetime,Y2,M2,D2);

   if DBX_GennoPB_UPDATE_STS.Value='Y' then
      begin
      if y1>y2 then
         begin
         runno:=1;
         runyr:=y1;
         DBX_Genno.close;
         DBX_Genno.sql.Clear;
         DBX_Genno.sql.Add('update pbm_ctrl set pb_run_no=2,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_run_cd='''+inputtext+'''');
         DBX_Genno.execsql;
         end
      else
         begin
         runno:=DBX_GennoPB_RUN_NO.Value;
         runyr:=DBX_GennoPB_RUN_yr.Value;
         DBX_Genno.close;
         DBX_Genno.sql.Clear;
         DBX_Genno.sql.Add('update pbm_ctrl set pb_run_no=pb_run_no+1,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_run_cd='''+inputtext+'''');
         DBX_Genno.execsql;
         end;
      end
   else
   if DBX_GennoPB_UPDATE_STS.Value='D' then
      begin
      if y1>y2 then
         begin
         runno:=1;
         runyr:=y1;
         DBX_Genno.close;
         DBX_Genno.sql.Clear;
         DBX_Genno.sql.Add('update pbm_ctrl set pb_run_no=2,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_run_cd='''+inputtext+'''');
         DBX_Genno.execsql;
         end
      else
         begin
         if m1>m2 then
            begin
            runno:=1;
            runyr:=y1;
            DBX_Genno.close;
            DBX_Genno.sql.Clear;
            DBX_Genno.sql.Add('update pbm_ctrl set pb_run_no=2,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_run_cd='''+inputtext+'''');
            DBX_Genno.execsql;
            end
         else
            begin
            if d1>d2 then
               begin
               runno:=1;
               runyr:=y1;
               DBX_Genno.close;
               DBX_Genno.sql.Clear;
               DBX_Genno.sql.Add('update pbm_ctrl set pb_run_no=2,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_run_cd='''+inputtext+'''');
               DBX_Genno.execsql;
               end
            else
            if d1=d2 then
               begin
               runno:=DBX_GennoPB_RUN_NO.Value;
               runyr:=DBX_GennoPB_RUN_yr.Value;
               DBX_Genno.close;
               DBX_Genno.sql.Clear;
               DBX_Genno.sql.Add('update pbm_ctrl set pb_run_no=pb_run_no+1,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_run_cd='''+inputtext+'''');
               DBX_Genno.execsql;
               end;
            end;
         end;
     end
   else
     begin
     runno:=DBX_GennoPB_RUN_NO.Value;
     runyr:=DBX_GennoPB_RUN_yr.Value;
     DBX_Genno.close;
     DBX_Genno.sql.Clear;
     DBX_Genno.sql.Add('update pbm_ctrl set pb_run_no=pb_run_no+1,pb_run_yr='+inttostr(runyr)+',pb_run_date='''+formatdatetime('yyyy-mm-dd HH:MM:SS',mydate)+'''  where pb_run_cd='''+inputtext+'''');
     DBX_Genno.execsql;
     end;
   log:='';
   result := inttostr(runyr)+inttostr(runno);
   end;
end;

function Tdata.systemdateDataRequest(Sender: TObject;
  Input: OleVariant): OleVariant;
begin
   result := now;
end;

function Tdata.GetRegistryValue(KeyName,Stringval: string): string;
var
  Registry: TRegistry;
begin
  Registry := TRegistry.Create(KEY_READ);
  try
    Registry.RootKey := HKEY_LOCAL_MACHINE;
    // False because we do not want to create it if it doesn't exist
    Registry.OpenKey(KeyName, False);
    Result := Registry.ReadString(Stringval);
  finally
    Registry.Free;
  end;
end;


procedure Tdata.Database1BeforeConnect(Sender: TObject);
begin
{  database1.Params.Values['PASSWORD'] := GetRegistryValue('Software\Connect','Word');
  Effdate := GetRegistryValue('Software\Connect','DDMMEffect');
  Incyearno := strtoint(GetRegistryValue('Software\Connect','IncYearNo'));}
end;

initialization
  TComponentFactory.Create(ComServer, Tdata,
    Class_data, ciMultiInstance, tmApartment);
end.
