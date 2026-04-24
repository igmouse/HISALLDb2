unit FinanceModel;

interface

uses superobject, SysUtils, msxml, Variants;

type
  TFinanceDetail = record
  recordNumber: integer;
  financeCode: string;
  doctorCode: string;
  doctorFeeCode: string;
  doctorWorkType: string;
  doctorPay: integer;
  pay: Double;
end;

TFinance = record
  orderBy: integer;
  financeCode: string;
  financeDescription: string;
  pay: Double;
  financeDetails: array of TFinanceDetail;
end;

TFinances = array of TFinance;

function ToDateString(d: TDate): string;
function GetFinanceGroup(companyCode: string; visitDate: TDate; visitNumber: integer;  hospitalnumber: string): TFinances;

implementation

function ToDateString(d: TDate): string;
begin
  result := FormatDateTime('yyyy-mm-dd', d);
end;

function GetFinanceGroup(companyCode: string; visitDate: TDate; visitNumber: integer;  hospitalnumber: string): TFinances;
var
  req: IXMLHttpRequest;
  i, j: integer;
  fin: TFinances;
  ctx: TSuperRttiContext;
  Obj: ISuperObject;
begin
  try
    req := CoXMLHTTP.Create;
    req.open('GET', 'http://172.16.16.82:6011/api/v1/FinanceGroup?companyCode='+companyCode+'&visitDate='+ToDateString(visitDate)+'&visitNumber='+IntTostr(visitNumber)+'&hospitalnumber='+hospitalnumber, false, EmptyParam, EmptyParam);
    req.send(EmptyParam);
    if (req.responseText <> '') then
    begin
      try
        ctx := TSuperRttiContext.Create;
        Obj := SO(req.responseText);
        fin := ctx.AsType<TFinances>(Obj);
        result := fin;
      finally
        ctx.Free;
      end;
    end;
  finally

  end;
end;


end.
