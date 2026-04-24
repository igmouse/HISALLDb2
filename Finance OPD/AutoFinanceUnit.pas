unit AutoFinanceUnit;

interface


type
TAutoFinance = class
private
  FName: string;
  FVisitNumber: integer;
  FAssignDate: TDateTime;
  FSurName: string;
  FCompanyCode: string;
  FVisitDate: TDateTime;
  FHospitalLocalNumber: string;
  FHospitalNumber: string;
  FAssignNumber: integer;
  FAmount: Double;
  FARCode: string;
  FPayCode: string;
    FARDescription: string;
    FPayDescription: string;
    FDFAmount: string;
    FDRCode: string;
    FDRCompanyCode: string;
    FDFCode: string;
    FDoctor: string;
  procedure SetAssignDate(const Value: TDateTime);
  procedure SetAssignNumber(const Value: integer);
  procedure SetCompanyCode(const Value: string);
  procedure SetHospitalLocalNumber(const Value: string);
  procedure SetHospitalNumber(const Value: string);
  procedure SetName(const Value: string);
  //procedure SetSurName(const Value: string);
  procedure SetVisitDate(const Value: TDateTime);
  procedure SetVisitNumber(const Value: integer);
  procedure SetAmount(const Value: Double);
  procedure SetARCode(const Value: string);
  procedure SetPayCode(const Value: string);
    procedure SetARDescription(const Value: string);
    procedure SetPayDescription(const Value: string);
    procedure SetDoctor(const Value: string);
    //procedure SetDFAmount(const Value: string);
    //procedure SetDFCode(const Value: string);
    //procedure SetDRCode(const Value: string);
    //procedure SetDRCompanyCode(const Value: string);
  published
public
  property CompanyCode: string read FCompanyCode write SetCompanyCode;
  property HospitalNumber: string read FHospitalNumber write SetHospitalNumber;
  property HospitalLocalNumber: string read FHospitalLocalNumber write SetHospitalLocalNumber;
  property VisitNumber: integer read FVisitNumber write SetVisitNumber;
  property VisitDate: TDateTime read FVisitDate write SetVisitDate;
  property AssignNumber: integer read FAssignNumber write SetAssignNumber;
  property AssignDate: TDateTime read FAssignDate write SetAssignDate;
  property Name: string read FName write SetName;
  property Amount: Double read FAmount write SetAmount;
  property PayCode: string read FPayCode write SetPayCode;
  property ARCode: string read FARCode write SetARCode;
  //property DRCompanyCode: string read FDRCompanyCode write SetDRCompanyCode;
  //property DRCode: string read FDRCode write SetDRCode;
  //property DFCode: string read FDFCode write SetDFCode;
  //property DFAmount: string read FDFAmount write SetDFAmount;
  property ARDescription: string read FARDescription write SetARDescription;
  property PayDescription: string read FPayDescription write SetPayDescription;
  property Doctor: string read FDoctor write SetDoctor;
  //property SurName: string read FSurName write SetSurName;
  //function PatientName: string;
end;

TAutoFinanceRow = class(TAutoFinance)
  private
    FDocumentType: string;
    FDocumentDate: TDateTime;
    FDocumentNumber: string;
    FUserName: string;
    procedure SetDocumentDate(const Value: TDateTime);
    procedure SetDocumentNumber(const Value: string);
    procedure SetDocumentType(const Value: string);
    procedure SetUserName(const Value: string);
  published
public
  property DocumentNumber: string read FDocumentNumber write SetDocumentNumber;
  property DocumentType: string read FDocumentType write SetDocumentType;
  property DocumentDate: TDateTime read FDocumentDate write SetDocumentDate;
  property UserName: string read FUserName write SetUserName;
end;

implementation

{ TAutoFinance }

//function TAutoFinance.PatientName: string;
//begin
//  result := Name+'  '+SurName;
//end;

procedure TAutoFinance.SetAmount(const Value: Double);
begin
  FAmount := Value;
end;

procedure TAutoFinance.SetARCode(const Value: string);
begin
  FARCode := Value;
end;

procedure TAutoFinance.SetARDescription(const Value: string);
begin
  FARDescription := Value;
end;

procedure TAutoFinance.SetAssignDate(const Value: TDateTime);
begin
  FAssignDate := Value;
end;

procedure TAutoFinance.SetAssignNumber(const Value: integer);
begin
  FAssignNumber := Value;
end;

procedure TAutoFinance.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;
procedure TAutoFinance.SetDoctor(const Value: string);
begin
  FDoctor := Value;
end;

{
procedure TAutoFinance.SetDFAmount(const Value: string);
begin
  FDFAmount := Value;
end;

procedure TAutoFinance.SetDFCode(const Value: string);
begin
  FDFCode := Value;
end;

procedure TAutoFinance.SetDRCode(const Value: string);
begin
  FDRCode := Value;
end;

procedure TAutoFinance.SetDRCompanyCode(const Value: string);
begin
  FDRCompanyCode := Value;
end;            }

procedure TAutoFinance.SetHospitalLocalNumber(const Value: string);
begin
  FHospitalLocalNumber := Value;
end;

procedure TAutoFinance.SetHospitalNumber(const Value: string);
begin
  FHospitalNumber := Value;
end;

procedure TAutoFinance.SetName(const Value: string);
begin
  FName := Value;
end;

procedure TAutoFinance.SetPayCode(const Value: string);
begin
  FPayCode := Value;
end;

procedure TAutoFinance.SetPayDescription(const Value: string);
begin
  FPayDescription := Value;
end;

//procedure TAutoFinance.SetSurName(const Value: string);
//begin
//  FSurName := Value;
//end;

procedure TAutoFinance.SetVisitDate(const Value: TDateTime);
begin
  FVisitDate := Value;
end;

procedure TAutoFinance.SetVisitNumber(const Value: integer);
begin
  FVisitNumber := Value;
end;

{ TAutoFinanceRow }

procedure TAutoFinanceRow.SetDocumentDate(const Value: TDateTime);
begin
  FDocumentDate := Value;
end;

procedure TAutoFinanceRow.SetDocumentNumber(const Value: string);
begin
  FDocumentNumber := Value;
end;

procedure TAutoFinanceRow.SetDocumentType(const Value: string);
begin
  FDocumentType := Value;
end;

procedure TAutoFinanceRow.SetUserName(const Value: string);
begin
  FUserName := Value;
end;

end.
