unit UtilsUnit;

interface
uses SysUtils, superobject, msxml, Variants, classes, IdCoderMIME; //IdCoder, IdGlobal, ModelUnit;

type
  
  TUtil = class
  public
    class function JsonStringToDateTime(ADateTimeString: string): TDateTime;
    class function GetServiceToObject<T>(AURL: string): T;
    class function GetJSONToMemoryStream(AJSON: string): TMemoryStream;
    //class function ConvertMIME(encode: string): string;
  end;

implementation

{ TUtil }

{class function TUtil.ConvertMIME(encode: string): string;
var
  LDecoder: TIdDecoder;
  LStream: TMemoryStream;
begin
  LStream := TMemoryStream.Create;
  try
    LDecoder := TIdDecoder.Create(nil);
    try
      LDecoder.DecodeBegin(LStream);
      try
        LDecoder.Decode(encode);
      finally
        LDecoder.DecodeEnd;
      end;
      LStream.Position := 0;
      Result := IdGlobal.ReadStringFromStream(LStream, -1, Indy8BitEncoding);
    finally
      FreeAndNil(LDecoder);
    end;
  finally
    FreeAndNil(LStream);
  end;
end;
}
class function TUtil.GetJSONToMemoryStream(AJSON: string): TMemoryStream;
var
  i: integer;
  s: string;
  bp: array of Byte;
  C: Char;
  Decoder: TIdDecoderMIME;
begin
  Decoder := TIdDecoderMIME.Create;
  try
    S := Decoder.DecodeString(AJSON);
    SetLength(bp, Length(s));
    i := 0;
    for C in s do
    begin
      bp[i] := Byte(C);
      i := i + 1;
    end;
    result := TMemoryStream.Create;
    result.Clear;
    result.Position := 0;
    result.Write(bp[0], Length(s));
    result.Position := 0;
  finally
    Decoder.Free;
  end;
end;

class function TUtil.GetServiceToObject<T>(AURL: string): T;
var
  i: integer;
  ctx: TSuperRttiContext;
  Obj: ISuperObject;
  req: IXMLHttpRequest;
begin
  req := CoXMLHTTP.Create;
  req.open('GET', AURL, false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  ctx := TSuperRttiContext.Create;
  Obj := SO(req.responseText);
  try
    result := ctx.AsType<T>(Obj);
  finally
    ctx.Free;
  end;
end;

class function TUtil.JsonStringToDateTime(ADateTimeString: string): TDateTime;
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

end.
