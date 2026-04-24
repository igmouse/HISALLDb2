unit FinanceModelUnit;

interface

uses superobject, SysUtils, msxml, Variants, CommonKHS;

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

TRigthFinance = record
  orderBy: integer;
  financeCode: string;
  financeDescription: string;
  pay: Double;
  tempPay: Double;
  insurancePay: Double;
  ssoPay: Double;
  invoicePay: Double;
end;

TRigthFinances = array of TRigthFinance;

TFinances = array of TFinance;
TFinanceModel = class
  private
    FHospitalNumber: string;
    FCompanyCode: string;
    FVisitNumber: integer;
    FAssignDate: TDate;
    FVisitDate: TDate;
    FAssignNumber: integer;
    procedure SetHospitalNumber(const Value: string);
    procedure SetCompanyCode(const Value: string);
    procedure SetVisitNumber(const Value: integer);
    procedure SetAssignDate(const Value: TDate);
    procedure SetAssignNumber(const Value: integer);
    procedure SetVisitDate(const Value: TDate);
  public
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property HospitalNumber: string read FHospitalNumber write SetHospitalNumber;
    property VisitNumber: integer read FVisitNumber write SetVisitNumber;
    property VisitDate: TDate read FVisitDate write SetVisitDate;
    property AssignNumber: integer read FAssignNumber write SetAssignNumber;
    property AssignDate: TDate read FAssignDate write SetAssignDate;
end;

function ToDateString(d: TDate): string;
function GetFinanceGroup(companyCode: string; visitDate: TDate; visitNumber: integer;  hospitalnumber: string): TFinances;
function GetFinanceRigthWithInvoid(companyCode: string; visitDate: TDate; visitNumber: integer;  hospitalnumber: string): TRigthFinances;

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
    req.open('GET', FinanceXPDURL.URL+'v1/FinanceGroup?companyCode='+companyCode+'&visitDate='+ToDateString(visitDate)+'&visitNumber='+IntTostr(visitNumber)+'&hospitalnumber='+hospitalnumber, false, EmptyParam, EmptyParam);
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


function GetFinanceRigthWithInvoid(companyCode: string; visitDate: TDate; visitNumber: integer;  hospitalnumber: string): TRigthFinances;
var
  req: IXMLHttpRequest;
  i, j: integer;
  fin: TRigthFinances;
  ctx: TSuperRttiContext;
  Obj: ISuperObject;
begin
  try
    req := CoXMLHTTP.Create;
    req.open('GET', FinanceXPDURL.URL+'v1/FinanceRigthWithInvoid?companyCode='+companyCode+'&visitDate='+ToDateString(visitDate)+'&visitNumber='+IntTostr(visitNumber)+'&hospitalnumber='+hospitalnumber, false, EmptyParam, EmptyParam);
    req.send(EmptyParam);
    if (req.responseText <> '') then
    begin
      try
        ctx := TSuperRttiContext.Create;
        Obj := SO(req.responseText);
        fin := ctx.AsType<TRigthFinances>(Obj);
        result := fin;
      finally
        ctx.Free;
      end;
    end;
  finally

  end;
end;


{ TFinanceModel }

procedure TFinanceModel.SetAssignDate(const Value: TDate);
begin
  FAssignDate := Value;
end;

procedure TFinanceModel.SetAssignNumber(const Value: integer);
begin
  FAssignNumber := Value;
end;

procedure TFinanceModel.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TFinanceModel.SetHospitalNumber(const Value: string);
begin
  FHospitalNumber := Value;
end;

procedure TFinanceModel.SetVisitDate(const Value: TDate);
begin
  FVisitDate := Value;
end;

procedure TFinanceModel.SetVisitNumber(const Value: integer);
begin
  FVisitNumber := Value;
end;

end.
