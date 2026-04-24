// ************************************************************************ //
// The types declared in this file were generated from data read from the
// WSDL File described below:
// WSDL     : http://172.16.16.135/Services/ImageRegService.svc?wsdl
//  >Import : http://172.16.16.135/Services/ImageRegService.svc?wsdl>0
//  >Import : http://172.16.16.135/Services/ImageRegService.svc?xsd=xsd0
//  >Import : http://172.16.16.135/Services/ImageRegService.svc?xsd=xsd1
// Encoding : utf-8
// Version  : 1.0
// (28/03/2012 16:37:06 - - $Rev: 25127 $)
// ************************************************************************ //

unit ImageRegService;

interface

uses InvokeRegistry, SOAPHTTPClient, Types, XSBuiltIns, CommonKHS;

const
  IS_OPTN = $0001;
  IS_NLBL = $0004;
  IS_REF  = $0080;


type

  // ************************************************************************ //
  // The following types, referred to in the WSDL document are not being represented
  // in this file. They are either aliases[@] of other types represented or were referred
  // to but never[!] declared in the document. The types from the latter category
  // typically map to predefined/known XML or Embarcadero types; however, they could also 
  // indicate incorrect WSDL documents that failed to declare or import a schema type.
  // ************************************************************************ //
  // !:string          - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:int             - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:base64Binary    - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:long            - "http://www.w3.org/2001/XMLSchema"[Gbl]



  // ************************************************************************ //
  // Namespace : http://tempuri.org/
  // soapAction: http://tempuri.org/IImageRegService/%operationName%
  // transport : http://schemas.xmlsoap.org/soap/http
  // style     : document
  // binding   : BasicHttpBinding_IImageRegService
  // service   : ImageRegService
  // port      : BasicHttpBinding_IImageRegService
  // URL       : http://172.16.16.135/Services/ImageRegService.svc
  // ************************************************************************ //
  IImageRegService = interface(IInvokable)
  ['{196EB0AD-918B-A703-2725-CB12D53705B1}']
    function  GetFacePartImage(const HN: string; const StartPosition: Integer; const Length: Integer): TByteDynArray; stdcall;
    function  GetFaceImageSize(const HN: string): Int64; stdcall;
    function  SaveFaceFilePart(const ImageBytes: TByteDynArray; const StartPosition: Int64; const Length: Int64; const FileSize: Int64; const HN: string): Integer; stdcall;
    function  GetBackIDPartImage(const HN: string; const StartPosition: Integer; const Length: Integer): TByteDynArray; stdcall;
    function  GetBackIDImageSize(const HN: string): Int64; stdcall;
    function  SaveBackIDFilePart(const ImageBytes: TByteDynArray; const StartPosition: Int64; const Length: Int64; const FileSize: Int64; const HN: string): Integer; stdcall;
    function  GetFrontIDPartImage(const HN: string; const StartPosition: Integer; const Length: Integer): TByteDynArray; stdcall;
    function  SaveFrontIDFilePart(const ImageBytes: TByteDynArray; const StartPosition: Int64; const Length: Int64; const FileSize: Int64; const HN: string): Integer; stdcall;
    function  GetFrontIDImageSize(const HN: string): Int64; stdcall;
  end;

function GetIImageRegService(UseWSDL: Boolean=System.False; Addr: string=''; HTTPRIO: THTTPRIO = nil): IImageRegService;


implementation
  uses SysUtils;

function GetIImageRegService(UseWSDL: Boolean; Addr: string; HTTPRIO: THTTPRIO): IImageRegService;
var
  RIO: THTTPRIO;
begin
  Result := nil;
  try
    if (Addr = '') then
    begin
      if UseWSDL then
        Addr := ImageRegURL.defWSDL
      else
        Addr := ImageRegURL.defURL;
    end;
    if HTTPRIO = nil then
      RIO := THTTPRIO.Create(nil)
    else
      RIO := HTTPRIO;
    Result := (RIO as IImageRegService);
    if UseWSDL then
    begin
      RIO.WSDLLocation := Addr;
      RIO.Service := ImageRegURL.defSvc;
      RIO.Port := ImageRegURL.defPrt;
    end else
      RIO.URL := Addr;
  finally
    if (Result = nil) and (HTTPRIO = nil) then
      RIO.Free;
  end;
end;

initialization
  InvRegistry.RegisterInterface(TypeInfo(IImageRegService), 'http://tempuri.org/', 'utf-8');
  InvRegistry.RegisterDefaultSOAPAction(TypeInfo(IImageRegService), 'http://tempuri.org/IImageRegService/%operationName%');
  InvRegistry.RegisterInvokeOptions(TypeInfo(IImageRegService), ioDocument);

end.