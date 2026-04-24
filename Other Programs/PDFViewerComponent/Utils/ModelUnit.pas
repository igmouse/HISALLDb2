unit ModelUnit;

interface

uses classes, SysUtils, cxButtons, Menus, WPViewPDF3,
  Generics.Collections, cxLabel;

type
  TMaxCount = record
    MaxCount: integer;
  end;

  TStatusButton = record
    First, Prov, Next, Last: boolean;
  end;

  TPDFNotifyEvent = procedure(APDF: TMemoryStream; ActiveDate: TDateTime;
    First, Prov, Next, Last: boolean; MaxCount: integer) of object;
  TcxButtonNotifyEvent = procedure(Button: TcxButton) of object;

  TFX = (fxFirst, fxIntervole, fxLast, fxNone);

  TPDFModel = record
    Id: integer;
    PDFBytes: string;
  end;

  TWTypeId = record
    Id, OrderNumber: integer;
    Description, Description1, Status: string;
  end;

  TWTypeIdList = array of TWTypeId;

  TVisit = record

  end;

  TVisitDateData = record
    DateTime: String;
    StringDateTime: String;
  end;

  TLocalHospitalNumber = record
    Id: integer;
    LHospitalNumber: String;
  end;

  TGlobalHospitalNumber = record
    Id: integer;
    GHospitalNumber: String;
  end;

  TPatient = record
    Id: integer;
    PatientInfo: String;
  end;

  TVisitDateDataList = array of TVisitDateData;

  {TTypeId = class
  public
    property OrderNumber: integer read FOrderNumber write SetOrderNumber;
    property Description: integer read FDescription write SetDescription;
    property Description1: integer read FDescription1 write SetDescription1;
    property Status: integer read FStatus write SetStatus;
  end;}

  TStatus = class
  private
    FSelectDateTime: TcxLabel;
    FMaxPageCount: TcxLabel;
    procedure SetSelectDateTime(const Value: TcxLabel);
    procedure SetMaxPageCount(const Value: TcxLabel);
  published
    property SelectDateTime
      : TcxLabel read FSelectDateTime write SetSelectDateTime;
    property MaxPageCount
      : TcxLabel read FMaxPageCount write SetMaxPageCount;
  end;

  TProfile = class
  private
    FGHN: string;
    FCompanyCode: string;
    FURI: string;
    FPageCount: integer;
    FOnPageCountActivate: TNotifyEvent;
    FInformation: string;
    FLocalHospitalNumber: string;
    FOnNotifyActivate: TNotifyEvent;
    procedure SetCompanyCode(const Value: string);
    procedure SetGHN(const Value: string);
    procedure SetURI(const Value: string);
    procedure SetPageCount(const Value: integer);
    procedure SetLocalHospitalNumber(const Value: string);
    procedure SetInformation(const Value: string);
  public
    constructor Create;
    Destructor Destroy; override;
  published
    property URI: string read FURI write SetURI;
    property GHN: string read FGHN write SetGHN;
    property PageCount: integer read FPageCount write SetPageCount default 5;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property Information: string read FInformation write SetInformation;
    property LocalHospitalNumber: string read FLocalHospitalNumber write SetLocalHospitalNumber;
    property OnPageCountActivate: TNotifyEvent read FOnPageCountActivate write FOnPageCountActivate;
    property OnNotifyActivate: TNotifyEvent read FOnNotifyActivate write FOnNotifyActivate;
  end;

  TButtonViewer = class
  private
    FNextButton: TcxButton;
    FLastButton: TcxButton;
    FPreviousButton: TcxButton;
    FFirstButton: TcxButton;
    FOnFirstActivate: TcxButtonNotifyEvent;
    FOnNextActivate: TcxButtonNotifyEvent;
    FOnLastActivate: TcxButtonNotifyEvent;
    FOnProvActivate: TcxButtonNotifyEvent;
    procedure SetFirstButton(const Value: TcxButton);
    procedure SetLastButton(const Value: TcxButton);
    procedure SetNextButton(const Value: TcxButton);
    procedure SetPreviousButton(const Value: TcxButton);
  published
    property FirstButton: TcxButton read FFirstButton write SetFirstButton;
    property PreviousButton: TcxButton read FPreviousButton write
      SetPreviousButton;
    property NextButton: TcxButton read FNextButton write SetNextButton;
    property LastButton: TcxButton read FLastButton write SetLastButton;
    property OnFirstActivate: TcxButtonNotifyEvent read FOnFirstActivate write FOnFirstActivate;
    property OnProvActivate: TcxButtonNotifyEvent read FOnProvActivate write FOnProvActivate;
    property OnNextActivate: TcxButtonNotifyEvent read FOnNextActivate write FOnNextActivate;
    property OnLastActivate: TcxButtonNotifyEvent read FOnLastActivate write FOnLastActivate;
  end;

implementation

{ TProfile }

constructor TProfile.Create;
begin
  PageCount := 5;
end;

destructor TProfile.Destroy;
begin

  inherited;
end;

procedure TProfile.SetLocalHospitalNumber(const Value: string);
begin
  FLocalHospitalNumber := Value;
  if Assigned(OnNotifyActivate) then
    OnNotifyActivate(self)
end;

procedure TProfile.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TProfile.SetGHN(const Value: string);
begin
  FGHN := Value;
end;

procedure TProfile.SetInformation(const Value: string);
begin
  FInformation := Value;
  if Assigned(OnNotifyActivate) then
    OnNotifyActivate(self)
end;

procedure TProfile.SetPageCount(const Value: integer);
begin
  FPageCount := Value;
  if Assigned(FOnPageCountActivate) then
    FOnPageCountActivate(self);
end;

procedure TProfile.SetURI(const Value: string);
begin
  FURI := Value;
end;

{ TButtonViewer }

procedure TButtonViewer.SetFirstButton(const Value: TcxButton);
begin
  FFirstButton := Value;
  if Assigned(FOnFirstActivate) then
    FOnFirstActivate(FFirstButton);
end;

procedure TButtonViewer.SetLastButton(const Value: TcxButton);
begin
  FLastButton := Value;
  if Assigned(FOnLastActivate) then
    FOnLastActivate(FLastButton);
end;

procedure TButtonViewer.SetNextButton(const Value: TcxButton);
begin
  FNextButton := Value;
  if Assigned(FOnNextActivate) then
    FOnNextActivate(FNextButton);
end;

procedure TButtonViewer.SetPreviousButton(const Value: TcxButton);
begin
  FPreviousButton := Value;
  if Assigned(FOnProvActivate) then
    FOnProvActivate(FPreviousButton);
end;

{ TStatus }

procedure TStatus.SetMaxPageCount(const Value: TcxLabel);
begin
  FMaxPageCount := Value;
end;

procedure TStatus.SetSelectDateTime(const Value: TcxLabel);
begin
  if FSelectDateTime = Value then
    exit;
  FSelectDateTime := Value;
end;

end.
