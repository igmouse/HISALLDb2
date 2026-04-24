unit PictureUnit;

interface
uses Jpeg;

type
  TRecordStatus = class
  private
    FIdx: integer;
    FDesception1: string;
    FImageFile: string;
    FRecordStatus: string;
    FImage: TJpegImage;
    FUserCreate: string;
    FUserNow: string;
    FUserLast: string;
    FSizeImage: int64;
    FSizeTrueImage: int64;
    FImageFilePermanent: string;
    FRecordStatusPermanent: string;
    FNow: TDateTime;
    FUser: string;
    procedure SetDesception1(const Value: string);
    procedure SetIdx(const Value: integer);
    procedure SetImageFile(const Value: string);
    procedure SetImage(const Value: TJpegImage);
    procedure SetRecordStatus(const Value: string);
    procedure SetUserCreate(const Value: string);
    procedure SetUserLast(const Value: string);
    procedure SetUserNow(const Value: string);
    procedure SetSizeImage(const Value: int64);
    procedure SetSizeTrueImage(const Value: int64);
    procedure SetImageFilePermanent(const Value: string);
    procedure SetRecordStatusPermanent(const Value: string);
    procedure SetNow(const Value: TDateTime);
    procedure SetUser(const Value: string);
  published
  public
    constructor Create;
    destructor Destroy;
    property idx: integer read FIdx write SetIdx;
    property Desception1: string read FDesception1 write SetDesception1;
    property ImageFile: string read FImageFile write SetImageFile;
    property ImageFilePermanent: string read FImageFilePermanent write
      SetImageFilePermanent;
    property Image: TJpegImage read FImage write SetImage;
    property SizeImage: int64 read FSizeImage write SetSizeImage;
    property SizeTrueImage: int64 read FSizeTrueImage write SetSizeTrueImage;
    property RecordStatus: string read FRecordStatus write SetRecordStatus;
    property RecordStatusPermanent: string read FRecordStatusPermanent write SetRecordStatusPermanent;
    property UserCreate: string read FUserCreate write SetUserCreate;
    property UserLast: string read FUserLast write SetUserLast;
    property UserNow: string read FUserNow write SetUserNow;
    property Now: TDateTime read FNow write SetNow;
    property User: string read FUser write SetUser;
  end;

  TRecordSTS = record
    index: integer;
    Desception1: string;
    ImageFile: string;
    SizeImage: int64;
    RecordStatus: string;
    UserCreate: string;
    UserLast: string;
    UserNow: string;
    Now: TDateTime;
  end;

implementation

{ TRecordStatus }

constructor TRecordStatus.Create;
begin
  //inherited;
  Image := TJpegImage.Create;
end;

destructor TRecordStatus.Destroy;
begin
  Image.Free;
  //inherited;
end;

procedure TRecordStatus.SetDesception1(const Value: string);
begin
  FDesception1 := Value;
end;

procedure TRecordStatus.SetIdx(const Value: integer);
begin
  FIdx := Value;
end;

procedure TRecordStatus.SetImage(const Value: TJpegImage);
begin
  FImage := Value;
end;

procedure TRecordStatus.SetImageFile(const Value: string);
begin
  FImageFile := Value;
end;

procedure TRecordStatus.SetImageFilePermanent(const Value: string);
begin
  FImageFilePermanent := Value;
end;

procedure TRecordStatus.SetNow(const Value: TDateTime);
begin
  FNow := Value;
end;

procedure TRecordStatus.SetRecordStatus(const Value: string);
begin
  FRecordStatus := Value;
end;

procedure TRecordStatus.SetRecordStatusPermanent(const Value: string);
begin
  FRecordStatusPermanent := Value;
end;

procedure TRecordStatus.SetSizeImage(const Value: int64);
begin
  FSizeImage := Value;
end;

procedure TRecordStatus.SetSizeTrueImage(const Value: int64);
begin
  FSizeTrueImage := Value;
end;

procedure TRecordStatus.SetUser(const Value: string);
begin
  FUser := Value;
end;

procedure TRecordStatus.SetUserCreate(const Value: string);
begin
  FUserCreate := Value;
end;

procedure TRecordStatus.SetUserLast(const Value: string);
begin
  FUserLast := Value;
end;

procedure TRecordStatus.SetUserNow(const Value: string);
begin
  FUserNow := Value;
end;

end.
