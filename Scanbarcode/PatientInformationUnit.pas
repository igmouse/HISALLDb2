unit PatientInformationUnit;

interface

type
  TPatientInformation = class
  private
    FVisitNumber: integer;
    FAssignDate: TDateTime;
    FCompanyCode: string;
    FAdmisionNumber: string;
    FVisitDate: TDateTime;
    FHospitalNumber: string;
    FAssignNumber: integer;
    FTypeId: integer;
    FHospitalLocalNumber: string;
    FOLabNum: string;
    FOLabType: string;
    FOLabCode: string;
    procedure SetAdmisionNumber(const Value: string);
    procedure SetAssignDate(const Value: TDateTime);
    procedure SetAssignNumber(const Value: integer);
    procedure SetCompanyCode(const Value: string);
    procedure SetHospitalNumber(const Value: string);
    procedure SetVisitDate(const Value: TDateTime);
    procedure SetVisitNumber(const Value: integer);
    procedure SetTypeId(const Value: integer);
    procedure SetHospitalLocalNumber(const Value: string);
    procedure SetOLabNum(const Value: string);
    procedure SetOLabType(const Value: string);
    procedure SetOLabCode(const Value: string);
  published
  public
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property TypeId: integer read FTypeId write SetTypeId;
    property HospitalNumber
      : string read FHospitalNumber write SetHospitalNumber;
    property HospitalLocalNumber
      : string read FHospitalLocalNumber write SetHospitalLocalNumber;
    property AdmisionNumber
      : string read FAdmisionNumber write SetAdmisionNumber;
    property VisitNumber: integer read FVisitNumber write SetVisitNumber;
    property VisitDate: TDateTime read FVisitDate write SetVisitDate;
    property AssignNumber: integer read FAssignNumber write SetAssignNumber;
    property AssignDate: TDateTime read FAssignDate write SetAssignDate;
    //art add
    property OLabType: string read FOLabType write SetOLabType;
    property OLabNum: string read FOLabNum write SetOLabNum;
    property OLabCode: string read FOLabCode write SetOLabCode;
    // end art add
  end;

implementation

{ TPatientInformation }

procedure TPatientInformation.SetAdmisionNumber(const Value: string);
begin
  FAdmisionNumber := Value;
end;

procedure TPatientInformation.SetAssignDate(const Value: TDateTime);
begin
  FAssignDate := Value;
end;

procedure TPatientInformation.SetAssignNumber(const Value: integer);
begin
  FAssignNumber := Value;
end;

procedure TPatientInformation.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TPatientInformation.SetHospitalLocalNumber(const Value: string);
begin
  FHospitalLocalNumber := Value;
end;

procedure TPatientInformation.SetHospitalNumber(const Value: string);
begin
  FHospitalNumber := Value;
end;

procedure TPatientInformation.SetOLabCode(const Value: string);
begin
  FOLabCode := Value;
end;

procedure TPatientInformation.SetOLabNum(const Value: string);
begin
  FOLabNum := Value;
end;

procedure TPatientInformation.SetOLabType(const Value: string);
begin
  FOLabType := Value;
end;

procedure TPatientInformation.SetTypeId(const Value: integer);
begin
  FTypeId := Value;
end;

procedure TPatientInformation.SetVisitDate(const Value: TDateTime);
begin
  FVisitDate := Value;
end;

procedure TPatientInformation.SetVisitNumber(const Value: integer);
begin
  FVisitNumber := Value;
end;

end.
