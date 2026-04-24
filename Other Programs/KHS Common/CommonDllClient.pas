unit CommonDllClient;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics,
  Controls, Forms, Dialogs, SConnect, MConnect, DB, DBClient, commonkhs, CommonDll;

  type
    //TReqCardExec = function(App: TApplication; U: PUserInfomation; Search: TClientDataSet; HN, Local_hn, op_name: OleVariant): boolean; stdcall;
    TReqCardExec = function(App: TApplication; U: PUserInfomation; Search: TClientDataSet; HN, Local_hn, op_an, op_name: OleVariant): boolean; stdcall;
    TChangeOPDCardExec = function(APP: TApplication; CDS: TClientDataSet; U: PUserInfomation; HN, LOCAL_HN: OleVariant; DATE_TIME: TDateTime; GEN: integer): boolean; stdcall;
    TGetICD910Exec = function (ICD10: TICD10Exec): boolean; stdcall;

procedure SearchInitialA(App: TApplication; UserA: PUserInfomation); {stdcall;} external 'bin\SearchReg.dll' name 'SearchInitial';
procedure SearchCMP(UserA :PUserInfomation); {stdcall;}  external 'bin\SearchReg.dll' name 'SearchCMP';
function SearchtitileA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'Searchtitile';
function SearchCreedA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchCreed';
function SearchNationA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchNation';
function SearchRaceA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dlll' name 'SearchRace';
function SearchOccupA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchOccup';
function SearchProvinceA(cds_searchx:TClientDataSet; CTRY: OleVariant): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchProvince';
function SearchAmphurA(cds_searchx:TClientDataSet; CTRY, PROV: OleVariant): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchAmphur';
function SearchSubDivisionA(cds_searchx:TClientDataSet; CTRY, PROV, AMPHUR: OleVariant): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchSubDivision';
function SearchCountryA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchCountry';
function SearchRegDepA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchRegDep';
function SearchCompanyA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchCompany';
function SearchRightA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchRight';
function SearchStreetA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchStreet';
function SearchChiefA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchChief';
function SearchDoctorA(cds_searchx:TClientDataSet; Cap: OleVariant): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchDoctor';
function SearchEmployeeA(cds_searchx:TClientDataSet): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchEmployee';
function SearchDoctorFeeCodeA(cds_searchx:TClientDataSet; Cap: OleVariant): TCommonSearchA; {stdcall;} external 'bin\SearchReg.dll' name 'SearchDoctorFeeCode';

implementation

end.
 