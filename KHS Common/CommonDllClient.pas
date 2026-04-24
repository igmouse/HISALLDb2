unit CommonDllClient;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics,
  Controls, Forms, Dialogs, SConnect, MConnect, DB, DBClient, commonkhs, CommonDll;

type
  TReqCardExec = function(RC: TReturnCard): boolean; stdcall;
  TChangeOPDCardExec = function (RC: TRecordCard): boolean; stdcall;
  TGetICD910Exec = function (ICD10: TICD10Exec): boolean; stdcall;
  TDepositExec = function(Dep: TDeposit): boolean; stdcall;
  THISExtraExec = function(Extra: TExtraExec): boolean; stdcall;
  TMarketingExec = function(Marketing: TMarketing): boolean; stdcall;
  //TCheckContentExec = function(CheckContent: TCheckContent): boolean; stdcall;

implementation

end.
 