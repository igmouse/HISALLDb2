unit AppWebServiceUnit;

interface
uses classes, sysutils, Dialogs, SuperObject, IdHttp, msxml, IdURI, EmployeeDTOUnit;

function GetService(const AURL, AJson: string): TEmployeeDTO;

implementation

function GetService(const AURL, AJson: string): TEmployeeDTO;
var
  i: integer;
  //ctx: TSuperRttiContext;
  Obj, ss: ISuperObject;
  req: IXMLHttpRequest;
  IdHTTP: TIdHTTP;
  jsonToSend: TStringStream;
  s: string;
  sd: TSuperRttiContext;
  EMP: TEmployeeDTO;
begin
  IdHTTP := TIdHTTP.Create(nil);
  jsonToSend := TStringStream.Create();
  try
    try
      IdHTTP.Get(TIdURI.URLEncode(AURL), jsonToSend);
      s := TEncoding.UTF8.GetString(jsonToSend.Bytes);
      s := string(s);
      ss := SO(s);
      sd := TSuperRttiContext.Create;
      EMP := sd.AsType<TEmployeeDTO>(ss);
      result := EMP;
    except
      ShowMessage('มีความผิดพลาดเกิดขึ้น');
    end;
  finally
    jsonToSend.Free;
    IdHTTP.Free;
  end;
end;


end.
