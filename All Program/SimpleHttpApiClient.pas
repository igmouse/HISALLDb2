unit SimpleHttpApiClient;

interface

uses
  Classes, SysUtils, IdHTTP, IdSSLOpenSSL;

type
  TDRGResponse = record
    MDC: string;
    DRG: string;
    DrgName: string;
    AdjRW: Double;
    OT: Integer;
    RW: Double;
    WTLOS: Double;
    Warn: Integer;
    Error: Integer;
  end;

  TSimpleHttpApiClient = class
  private
    FHttpClient: TIdHTTP;
    FSSLHandler: TIdSSLIOHandlerSocketOpenSSL;
    function BuildJsonRequest(const Age, Sex, AgeDays, Dist, Adw, Losd, Pdx: string;
                             const Sdx, Proc: TStringList): string;
    function ParseJsonResponse(const JsonResponse: string): TDRGResponse;
    function ExtractJsonValue(const JsonStr, Key: string): string;
    function JsonEscape(const Str: string): string;
  public
    constructor Create;
    destructor Destroy; override;
    function CallDRGApi(const Age, Sex, AgeDays, Dist, Adw, Losd, Pdx: string;
                       const Sdx, Proc: TStringList): TDRGResponse;
  end;

implementation

constructor TSimpleHttpApiClient.Create;
begin
  inherited Create;
  FHttpClient := TIdHTTP.Create(nil);
  FSSLHandler := TIdSSLIOHandlerSocketOpenSSL.Create(nil);

  FHttpClient.IOHandler := FSSLHandler;
  FHttpClient.Request.ContentType := 'application/json';
  FHttpClient.Request.Accept := 'application/json';
  FHttpClient.ConnectTimeout := 30000;
  FHttpClient.ReadTimeout := 30000;
end;

destructor TSimpleHttpApiClient.Destroy;
begin
  FHttpClient.Free;
  FSSLHandler.Free;
  inherited Destroy;
end;

function TSimpleHttpApiClient.JsonEscape(const Str: string): string;
begin
  Result := StringReplace(Str, '\', '\\', [rfReplaceAll]);
  Result := StringReplace(Result, '"', '\"', [rfReplaceAll]);
  Result := StringReplace(Result, #13, '\r', [rfReplaceAll]);
  Result := StringReplace(Result, #10, '\n', [rfReplaceAll]);
  Result := StringReplace(Result, #9, '\t', [rfReplaceAll]);
end;

function TSimpleHttpApiClient.BuildJsonRequest(const Age, Sex, AgeDays, Dist, Adw, Losd, Pdx: string;
                                              const Sdx, Proc: TStringList): string;
var
  SdxStr, ProcStr: string;
  i: Integer;
begin
  // Build SDX array string
  SdxStr := '';
  for i := 0 to Sdx.Count - 1 do
  begin
    if i > 0 then SdxStr := SdxStr + ',';
    SdxStr := SdxStr + '"' + JsonEscape(Sdx[i]) + '"';
  end;

  // Build PROC array string
  ProcStr := '';
  for i := 0 to Proc.Count - 1 do
  begin
    if i > 0 then ProcStr := ProcStr + ',';
    ProcStr := ProcStr + '"' + JsonEscape(Proc[i]) + '"';
  end;

  // Build complete JSON string
  Result := Format(
    '{"age":"%s","sex":"%s","ageday":"%s","dist":"%s","adw":"%s","losd":"%s","pdx":"%s","sdx":[%s],"proc":[%s]}',
    [JsonEscape(Age), JsonEscape(Sex), JsonEscape(AgeDays), JsonEscape(Dist),
     JsonEscape(Adw), JsonEscape(Losd), JsonEscape(Pdx), SdxStr, ProcStr]
  );
end;

function TSimpleHttpApiClient.ExtractJsonValue(const JsonStr, Key: string): string;
var
  StartPos, EndPos: Integer;
  SearchStr: string;
begin
  Result := '';
  SearchStr := '"' + Key + '":';
  StartPos := Pos(SearchStr, JsonStr);

  if StartPos > 0 then
  begin
    StartPos := StartPos + Length(SearchStr);

    // Skip whitespace
    while (StartPos <= Length(JsonStr)) and (JsonStr[StartPos] = ' ') do
      Inc(StartPos);

    if StartPos <= Length(JsonStr) then
    begin
      if JsonStr[StartPos] = '"' then
      begin
        // String value
        Inc(StartPos); // Skip opening quote
        EndPos := StartPos;
        while (EndPos <= Length(JsonStr)) and (JsonStr[EndPos] <> '"') do
          Inc(EndPos);
        if EndPos <= Length(JsonStr) then
          Result := Copy(JsonStr, StartPos, EndPos - StartPos);
      end
      else
      begin
        // Number or boolean value
        EndPos := StartPos;
        while (EndPos <= Length(JsonStr)) and
              (JsonStr[EndPos] <> ',') and
              (JsonStr[EndPos] <> '}') and
              (JsonStr[EndPos] <> ']') do
          Inc(EndPos);
        Result := Trim(Copy(JsonStr, StartPos, EndPos - StartPos));
      end;
    end;
  end;
end;

function TSimpleHttpApiClient.ParseJsonResponse(const JsonResponse: string): TDRGResponse;
begin
  // Initialize result
  FillChar(Result, SizeOf(Result), 0);

  try
    Result.MDC := ExtractJsonValue(JsonResponse, 'MDC');
    Result.DRG := ExtractJsonValue(JsonResponse, 'DRG');
    Result.DrgName := ExtractJsonValue(JsonResponse, 'Drgname');
    Result.AdjRW := StrToFloatDef(ExtractJsonValue(JsonResponse, 'AdjRW'), 0);
    Result.OT := StrToIntDef(ExtractJsonValue(JsonResponse, 'OT'), 0);
    Result.RW := StrToFloatDef(ExtractJsonValue(JsonResponse, 'RW'), 0);
    Result.WTLOS := StrToFloatDef(ExtractJsonValue(JsonResponse, 'WTLOS'), 0);
    Result.Warn := StrToIntDef(ExtractJsonValue(JsonResponse, 'Warn'), 0);
    Result.Error := StrToIntDef(ExtractJsonValue(JsonResponse, 'Error'), 0);
  except
    on E: Exception do
    begin
      Result.Error := 1;
    end;
  end;
end;

function TSimpleHttpApiClient.CallDRGApi(const Age, Sex, AgeDays, Dist, Adw, Losd, Pdx: string;
                                        const Sdx, Proc: TStringList): TDRGResponse;
var
  JsonRequest: string;
  ResponseStr: string;
  jList: TStringList;
begin
  // Initialize result
  FillChar(Result, SizeOf(Result), 0);

  try
    // Build JSON request string
    JsonRequest := BuildJsonRequest(Age, Sex, AgeDays, Dist, Adw, Losd, Pdx, Sdx, Proc);
    jList := TStringList.Create;
    jList.Add(JsonRequest);
    // Make the HTTP request
    ResponseStr := FHttpClient.Post('http://192.168.200.27:15022/api/run', jList);
    ///FHttpClient.Post('http://192.168.200.27:15022/api/run');

    // Parse response
    Result := ParseJsonResponse(ResponseStr);

  except
    on E: Exception do
    begin
      Result.Error := 1;
      // You might want to log the exception here
      raise Exception.Create('API call failed: ' + E.Message);
    end;
  end;
end;

// Usage example
//procedure TForm1.Button1Click(Sender: TObject);
//var
//  ApiClient: TSimpleHttpApiClient;
//  SdxList, ProcList: TStringList;
//  Response: TDRGResponse;
//begin
//  ApiClient := TSimpleHttpApiClient.Create;
//  SdxList := TStringList.Create;
//  ProcList := TStringList.Create;
//  try
//    // Set up the data
//    SdxList.Add('Z370');
//    ProcList.Add('7359');
//
//    // Make the API call
//    Response := ApiClient.CallDRGApi('24', '2', '', '1', '', '2', 'O800', SdxList, ProcList);
//
//    // Display results
//    Memo1.Lines.Add('MDC: ' + Response.MDC);
//    Memo1.Lines.Add('DRG: ' + Response.DRG);
//    Memo1.Lines.Add('Name: ' + Response.DrgName);
//    Memo1.Lines.Add('RW: ' + FloatToStr(Response.RW));
//    Memo1.Lines.Add('Error: ' + IntToStr(Response.Error));
//
//  finally
//    ApiClient.Free;
//    SdxList.Free;
//    ProcList.Free;
//  end;
//end;

end.
