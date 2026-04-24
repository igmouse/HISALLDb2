unit InformationAssignUnit;

interface

uses
  EnImgScr, Generics.Collections, EnTifGr, SysUtils, EnJpgGr, Graphics,
  EnDiGrph, Buttons;

type
  TInformationAssign = class
  private
    FAssignDate: TDate;
    FId: integer;
    FMimeType: string;
    FAssignNo: integer;
    FVisitDate: TDate;
    FVisitNo: integer;
    FPictureShow: TDibGraphic;
    FThumbnail: TJpegGraphic;
    procedure SetAssignDate(const Value: TDate);
    procedure SetAssignNo(const Value: integer);
    procedure SetId(const Value: integer);
    procedure SetMimeType(const Value: string);
    procedure SetPictureShow(const Value: TDibGraphic);
    procedure SetThumbnail(const Value: TJpegGraphic);
    procedure SetVisitDate(const Value: TDate);
    procedure SetVisitNo(const Value: integer);
  public
    procedure SetPicture(Picture: TDibGraphic);
    Constructor Create; virtual;
    property Id: integer read FId write SetId;
    property Thumbnail: TJpegGraphic read FThumbnail write SetThumbnail;
    property AssignDate: TDate read FAssignDate write SetAssignDate;
    property AssignNo: integer read FAssignNo write SetAssignNo;
    property VisitDate: TDate read FVisitDate write SetVisitDate;
    property VisitNo: integer read FVisitNo write SetVisitNo;
    property MimeType: string read FMimeType write SetMimeType;
    property PictureShow: TDibGraphic read FPictureShow write SetPictureShow;
  end;


function JsonStringToDateTime(DateTimeString: string): TDateTime;

implementation

{ TInformationAssign }

constructor TInformationAssign.Create;
begin
  Thumbnail := TJpegGraphic.Create;
end;

function JsonStringToDateTime(DateTimeString: string): TDateTime;
var
  S: string;
  DD, MM, YYYY: string;
  h, m, st: string;
begin
  DD := Copy(DateTimeString, 9, 2);
  MM := Copy(DateTimeString, 6, 2);
  YYYY := Copy(DateTimeString, 1, 4);
  if trim(YYYY)<>'' then
    if (strtoint(YYYY)-543)>2000 then
    begin
      YYYY := inttostr(strtoint(YYYY)-543);
    end;
  h := Copy(DateTimeString, 12, 2);
  m := Copy(DateTimeString, 15, 2);
  st := Copy(DateTimeString, 18, 2);
  S := DD + '/' + MM + '/' + YYYY + ' ' + h + ':' + m + ':' + st;
  Result := StrToDateTime(S);
end;

procedure TInformationAssign.SetAssignDate(const Value: TDate);
begin
  FAssignDate := Value;
end;

procedure TInformationAssign.SetAssignNo(const Value: integer);
begin
  FAssignNo := Value;
end;

procedure TInformationAssign.SetId(const Value: integer);
begin
  FId := Value;
end;

procedure TInformationAssign.SetMimeType(const Value: string);
begin
  FMimeType := Value;
end;

procedure TInformationAssign.SetPicture(Picture: TDibGraphic);
begin
  PictureShow.Assign(Picture);
end;

procedure TInformationAssign.SetPictureShow(const Value: TDibGraphic);
begin
  FPictureShow := Value;
end;

procedure TInformationAssign.SetThumbnail(const Value: TJpegGraphic);
begin
  FThumbnail := Value;
end;

procedure TInformationAssign.SetVisitDate(const Value: TDate);
begin
  FVisitDate := Value;
end;

procedure TInformationAssign.SetVisitNo(const Value: integer);
begin
  FVisitNo := Value;
end;

end.
