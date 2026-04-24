unit PDFPageItemIndexUnit;

interface

uses Classes, msxml, DBXJSON, SysUtils, IdCoderMIME, Variants;

type
  TPDFPageItemIndex = class(TObject)
  private
    FMsPdf: TMemoryStream;
    FItemIndex: word;
    FSize: integer;
    FPage: integer;
    FGHN: string;
    FVisitActive: boolean;
    FVisitDate: TDateTime;
    FTypeId: integer;
    FCounts: integer;
    FCompanyCode: string;
    procedure SetMsPdf(const Value: TMemoryStream);
    procedure SetPage(const Value: integer);
    procedure SetSize(const Value: integer);
    procedure SetGHN(const Value: string);
    procedure SetVisitActive(const Value: boolean);
    procedure SetVisitDate(const Value: TDateTime);
    procedure SetTypeId(const Value: integer);
    procedure SetCounts(const Value: integer);
    procedure SetCompanyCode(const Value: string);
  published
  public
    property MsPdf: TMemoryStream read FMsPdf write SetMsPdf;
    property Page: integer read FPage write SetPage;
    property Size: integer read FSize write SetSize;
    property TypeId: integer read FTypeId write SetTypeId;
    property Counts: integer read FCounts write SetCounts;
    property ItemIndex: word read FItemIndex;
    property GHN: string read FGHN write SetGHN;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property VisitDate: TDateTime read FVisitDate write SetVisitDate;
    property VisitActive: boolean read FVisitActive write SetVisitActive;
    procedure SelectIndex(index: integer);
    //function LoadNext: TMemoryStream; overload;
    function LoadNext: TMemoryStream;
    constructor Create(ItemIndex: word);
    Destructor Destroy; override;
  end;

function JSONToStream(json: string): TMemoryStream;
function LoadServicePDFX(index: integer; CompayCode: string; HN: string; TypeId: integer; Page: integer; Counts: integer): string;

implementation

function JSONToStream(json: string): TMemoryStream;
var
  req: IXMLHttpRequest;
  s: String;
  bp: array of Byte;
  us: TMemoryStream;
  mime: string;
  p: TJSONPair;
  C: Char;
  RootValue: TJSONValue;
  ii, jj: integer;
  DecoderMIME: TIdDecoderMIME;
begin
  DecoderMIME := TIdDecoderMIME.Create;
  try
    result := TMemoryStream.Create;
    RootValue := TJSONObject.ParseJSONValue(BytesOf('{"CHANA":' + json + '}'), 0);
    p := TJSONObject(RootValue).Get(0);
    s := DecoderMIME.DecodeString(p.JsonValue.Value);
    ii := Length(s);
    jj := ii;
    SetLength(bp, ii);
    ii := 0;
    for C in s do
    begin
      bp[ii] := Byte(C);
      ii := ii + 1;
    end;
    result.Clear;
    result.Position := 0;
    result.Write(bp[0], jj);
    result.Position := 0;
  finally
    DecoderMIME.Free;
  end;
end;

function LoadServicePDFX(index: integer; CompayCode: string; HN: string; TypeId: integer; Page: integer; Counts: integer): string;
var
  req: IXMLHttpRequest;
  URL: string;
begin
  req := CoXMLHTTP.Create;
  URL := 'http://172.16.16.80' +
      '/DocumentService/api/Document/GetFetchRecordPage?companyCode='
      +trim(CompayCode)
      +'&hospitalNumber=' + trim(HN)
      +'&TypeId=' + Inttostr(index)
      +'&page=' + Inttostr(Page)
      +'&counts='+Inttostr(Counts);
  req.open('GET', URL, false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  result := req.responseText;
end;

{ TPDFPageItemIndex }

constructor TPDFPageItemIndex.Create(ItemIndex: word);
begin
  MsPdf := TMemoryStream.Create;
  MsPdf.Position := 0;
  FItemIndex := ItemIndex;
  Page := 1;
end;

destructor TPDFPageItemIndex.Destroy;
begin
  if MsPdf<>nil then
  begin
    MsPdf.Clear;
    MsPdf.Free;
  end;
  inherited;
end;

{function TPDFPageItemIndex.LoadNext: TMemoryStream;
var
  json: string;
  MS: TMemoryStream;
begin
  json := LoadServicePDFX(ItemIndex,  GHN, TypeId, Page, Counts);
  result := JSONToStream(json);
  Page := Page + 1;
end;}

function TPDFPageItemIndex.LoadNext: TMemoryStream;
var
  json: string;
  MS: TMemoryStream;
begin
  json := LoadServicePDFX(ItemIndex, CompanyCode, GHN, TypeId, Page, Counts);
  if json='""' then
  begin
    result := nil;
    exit;
  end;
  result := JSONToStream(json);
  Page := Page + 1;
end;

procedure TPDFPageItemIndex.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TPDFPageItemIndex.SetCounts(const Value: integer);
begin
  FCounts := Value;
end;

procedure TPDFPageItemIndex.SetGHN(const Value: string);
begin
  FGHN := Value;
end;

procedure TPDFPageItemIndex.SetMsPdf(const Value: TMemoryStream);
begin
  FMsPdf := Value;
end;

procedure TPDFPageItemIndex.SetPage(const Value: integer);
begin
  FPage := Value;
end;

procedure TPDFPageItemIndex.SetSize(const Value: integer);
begin
  FSize := Value;
end;

procedure TPDFPageItemIndex.SetTypeId(const Value: integer);
begin
  FTypeId := Value;
end;

procedure TPDFPageItemIndex.SetVisitActive(const Value: boolean);
begin
  FVisitActive := Value;
end;

procedure TPDFPageItemIndex.SetVisitDate(const Value: TDateTime);
begin
  FVisitDate := Value;
end;

procedure TPDFPageItemIndex.SelectIndex(index: integer);
begin
end;

end.
