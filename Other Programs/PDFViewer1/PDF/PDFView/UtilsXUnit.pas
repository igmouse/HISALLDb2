unit UtilsXUnit;

interface
uses SysUtils, msxml, Variants, Classes, DBClient,Generics.Collections, Generics.Defaults,
  DB, TypInfo, {IdBaseComponent, IdComponent,} IdHTTP, Dialogs, IdURI;

//{$M+}
type
  TUtilX<T> = record
  public
    class function JsonStringToDateTime(const ADateTimeString: string): TDateTime; static;
    class function GetService(const AURL: string): TMemoryStream; static;
    class function GetServiceToObject(const AURL: string): T; static;
    class function GetJSONToMemoryStream(const AJSON: string): TMemoryStream; static;

    //procedure AppendRecordToClientDataSet<T>(ARecords: array of T; AClientDataSet: TClientDataSet);
    //procedure InsertRecordToClientDataSet<T>(ARecords: array of T; AClientDataSet: TClientDataSet);
    //procedure CreateRecordToClientDataSet<T>(AClientDataSet: TClientDataSet; open_sts: boolean=true);
    class function PostJsonService(const AURL, AJson: string): boolean; static;
    class function SaveRecordToJson(ARecord: T): string; static;
  end;
//var
  //Util: TUtilX;

implementation

uses RTTI, AttrUnit, superobject, EncdDecd;

{ TUtil }

{procedure TUtilX.AppendRecordToClientDataSet<T>(ARecords: array of T;
  AClientDataSet: TClientDataSet);
begin
  CreateRecordToClientDataSet<T>(AClientDataSet);
  InsertRecordToClientDataSet<T>(ARecords, AClientDataSet);
end;

procedure TUtilX.CreateRecordToClientDataSet<T>(
  AClientDataSet: TClientDataSet; open_sts: boolean);
var
  i, J: Integer;
  RttiContext: TRttiContext;
  RTTIType: TRttiType;
  Fields: TArray<TRTTIField>;
  CustomAttributes: TArray<TCustomAttribute>;
  CustomAttribute: TCustomAttribute;
  Value: TValue;
  s: string;
  FieldDefs: TFieldDefs;
  FieldDef: TFieldDef;
begin
  try
    FieldDefs := AClientDataSet.FieldDefs;
    FieldDefs.Clear;
    RTTIType := RttiContext.GetType(TypeInfo(T));
    Fields := RTTIType.GetFields;
    s := '';
    for i := Low(Fields) to High(Fields) do
    begin
      CustomAttributes := Fields[i].GetAttributes;
      for CustomAttribute in CustomAttributes do
      begin
        if LowerCase(Fields[i].Name)='id' then
        begin
          FieldDefs.Add(Fields[i].Name, ftInteger, 0, true);
        end
        else
        if Fields[i].FieldType.TypeKind = tkUString then
        begin
          FieldDefs.Add(Fields[i].Name, ftString, (CustomAttribute as TAttr).Size, false);
        end
        else
        if Fields[i].FieldType.TypeKind = tkInteger then
        begin
          FieldDefs.Add(Fields[i].Name, ftInteger, 0, false);
        end
      end;
    end;
    AClientDataSet.CreateDataSet;
    if open_sts then
    begin
      AClientDataSet.Open;
    end;
  except
  end;
end;       }

class function TUtilX<T>.GetJSONToMemoryStream(const AJSON: string): TMemoryStream;
var
  bytess: TBytes;
begin
  result := TMemoryStream.Create;
  bytess := DecodeBase64(AJSON);
  result.Clear;
  result.Position := 0;
  result.Write(bytess[0], High(bytess) - Low(bytess));
  result.Position := 0;
end;

class function TUtilX<T>.PostJsonService(const AURL, AJson: string): boolean;
var
  i: integer;
  //ctx: TSuperRttiContext;
  Obj: ISuperObject;
  req: IXMLHttpRequest;
  IdHTTP: TIdHTTP;
  jsonToSend: TStringStream;
  s: string;
begin
  IdHTTP := TIdHTTP.Create(nil);
  jsonToSend := TStringStream.Create(UTF8Encode(AJson));
  try
    try
      jsonToSend.Position := 0;
      IdHTTP.Request.Accept := 'text/javascript';
      IdHTTP.Request.ContentType := 'application/json';
      IdHTTP.Request.ContentEncoding := 'utf-8';
      result := false;
      s := IdHTTP.Post(TIdURI.URLEncode(AURL), jsonToSend);
      result := s='true';
    except
      ShowMessage('มีความผิดพลาดเกิดขึ้น');
    end;
  finally
    jsonToSend.Free;
    IdHTTP.Free;
  end;
end;

class function TUtilX<T>.SaveRecordToJson(ARecord: T): string;
var
  RttiContext: TRttiContext;
  RTTIType: TRttiType;
  RTTIFields: TArray<TRTTIField>;
  I: Integer;
  S: string;
  value: TValue;
begin
  RTTIType := RttiContext.GetType(TypeInfo(T));
  RTTIFields := RTTIType.GetFields;
  S := '{';
  try
    for i := Low(RTTIFields) to high(RTTIFields) do
    begin
      value := RTTIFields[i].GetValue(@ARecord);
      if RTTIFields[i].FieldType.TypeKind=tkUString then
      begin
        S := S + Format('"%s": "%s" ,', [RTTIFields[i].Name, value.ToString]);
      end
      else
      if RTTIFields[i].FieldType.TypeKind=tkInteger then
      begin
        S := S + Format('"%s": %s ,', [RTTIFields[i].Name, value.AsVariant]);
      end;
    end;
    S[Length(S)] := '}';
    result := S;
  finally
    RTTIType.Free;
  end;
end;

class function TUtilX<T>.GetServiceToObject(const AURL: string): T;
var
  ctx: TSuperRttiContext;
  Obj: ISuperObject;
  IdHTTP: TIdHTTP;
  s: string;
begin
  IdHTTP := TIdHTTP.Create(nil);
  try
    s := IdHTTP.Get(AURL);
    if (copy(s, 1, 8)='{Message') or (s='400') then
    begin
      exit;
    end;
    Obj := SO(s);
    ctx := TSuperRttiContext.Create();
    try
      result := ctx.AsType<T>(Obj);
    finally
      Obj := nil;
      ctx.Free;
    end;
  finally
    IdHTTP.Free;
  end;
end;

class function TUtilX<T>.GetService(const AURL: string): TMemoryStream;
var
  i: integer;
  ctx: TSuperObject;
  Obj: ISuperObject;
  req: IXMLHttpRequest;
begin
  req := CoXMLHTTP.Create;
  req.open('GET', AURL, false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  result := GetJSONToMemoryStream(req.responseText);
end;

class function TUtilX<T>.JsonStringToDateTime(const ADateTimeString: string): TDateTime;
var
  s: string;
  DD, MM, YYYY: string;
  h, m, st: string;
begin
  DD := Copy(ADateTimeString, 9, 2);
  MM := Copy(ADateTimeString, 6, 2);
  YYYY := Copy(ADateTimeString, 1, 4);
  if trim(YYYY) <> '' then
    if (strtoint(YYYY) - 543) > 2000 then
    begin
      YYYY := inttostr(strtoint(YYYY) - 543);
    end;
  h := Copy(ADateTimeString, 12, 2);
  m := Copy(ADateTimeString, 15, 2);
  st := Copy(ADateTimeString, 18, 2);
  s := DD + '/' + MM + '/' + YYYY + ' ' + h + ':' + m + ':' + st;
  result := StrToDateTime(s);
end;
//{$M-}

end.
