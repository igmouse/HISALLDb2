unit AppRegServ_TLB;

// ************************************************************************ //
// WARNING                                                                    
// -------                                                                    
// The types declared in this file were generated from data read from a       
// Type Library. If this type library is explicitly or indirectly (via        
// another type library referring to this type library) re-imported, or the   
// 'Refresh' command of the Type Library Editor activated while editing the   
// Type Library, the contents of this file will be regenerated and all        
// manual modifications will be lost.                                         
// ************************************************************************ //

// PASTLWTR : 1.2
// File generated on 08/01/2007 15:01:08 from Type Library described below.

// ************************************************************************  //
// Type Lib: D:\Broker\Broker 2006\Register BDE\AppRegServ.tlb (1)
// LIBID: {FA3D6E21-D4DF-4666-9118-87D85115A25D}
// LCID: 0
// Helpfile: 
// HelpString: AppRegServ Library
// DepndLst: 
//   (1) v1.0 Midas, (C:\WINDOWS\system32\midas.dll)
//   (2) v2.0 stdole, (C:\WINDOWS\system32\stdole2.tlb)
// ************************************************************************ //
{$TYPEDADDRESS OFF} // Unit must be compiled without type-checked pointers. 
{$WARN SYMBOL_PLATFORM OFF}
{$WRITEABLECONST ON}
{$VARPROPSETTER ON}
interface

uses Windows, ActiveX, Classes, Graphics, Midas, StdVCL, Variants;
  

// *********************************************************************//
// GUIDS declared in the TypeLibrary. Following prefixes are used:        
//   Type Libraries     : LIBID_xxxx                                      
//   CoClasses          : CLASS_xxxx                                      
//   DISPInterfaces     : DIID_xxxx                                       
//   Non-DISP interfaces: IID_xxxx                                        
// *********************************************************************//
const
  // TypeLibrary Major and minor versions
  AppRegServMajorVersion = 1;
  AppRegServMinorVersion = 0;

  LIBID_AppRegServ: TGUID = '{FA3D6E21-D4DF-4666-9118-87D85115A25D}';

  IID_IData: TGUID = '{F87779CD-3C5C-402B-997A-41181C666AA1}';
  CLASS_Data: TGUID = '{9DCA27BD-67CA-4D4D-A609-576310C4F2F1}';
type

// *********************************************************************//
// Forward declaration of types defined in TypeLibrary                    
// *********************************************************************//
  IData = interface;
  IDataDisp = dispinterface;

// *********************************************************************//
// Declaration of CoClasses defined in Type Library                       
// (NOTE: Here we map each CoClass to its Default Interface)              
// *********************************************************************//
  Data = IData;


// *********************************************************************//
// Declaration of structures, unions and aliases.                         
// *********************************************************************//
  PWideString1 = ^WideString; {*}


// *********************************************************************//
// Interface: IData
// Flags:     (4416) Dual OleAutomation Dispatchable
// GUID:      {F87779CD-3C5C-402B-997A-41181C666AA1}
// *********************************************************************//
  IData = interface(IAppServer)
    ['{F87779CD-3C5C-402B-997A-41181C666AA1}']
    procedure Login(var dep_cd: WideString; var user_name: WideString; var password: WideString; 
                    var IP: WideString); safecall;
    procedure Commit; safecall;
    procedure Rollback; safecall;
    procedure BeginTran; safecall;
    function GetPrimaryKey(const Table: WideString): WideString; safecall;
  end;

// *********************************************************************//
// DispIntf:  IDataDisp
// Flags:     (4416) Dual OleAutomation Dispatchable
// GUID:      {F87779CD-3C5C-402B-997A-41181C666AA1}
// *********************************************************************//
  IDataDisp = dispinterface
    ['{F87779CD-3C5C-402B-997A-41181C666AA1}']
    procedure Login(var dep_cd: WideString; var user_name: WideString; var password: WideString; 
                    var IP: WideString); dispid 301;
    procedure Commit; dispid 302;
    procedure Rollback; dispid 303;
    procedure BeginTran; dispid 304;
    function GetPrimaryKey(const Table: WideString): WideString; dispid 305;
    function AS_ApplyUpdates(const ProviderName: WideString; Delta: OleVariant; MaxErrors: Integer; 
                             out ErrorCount: Integer; var OwnerData: OleVariant): OleVariant; dispid 20000000;
    function AS_GetRecords(const ProviderName: WideString; Count: Integer; out RecsOut: Integer; 
                           Options: Integer; const CommandText: WideString; var Params: OleVariant; 
                           var OwnerData: OleVariant): OleVariant; dispid 20000001;
    function AS_DataRequest(const ProviderName: WideString; Data: OleVariant): OleVariant; dispid 20000002;
    function AS_GetProviderNames: OleVariant; dispid 20000003;
    function AS_GetParams(const ProviderName: WideString; var OwnerData: OleVariant): OleVariant; dispid 20000004;
    function AS_RowRequest(const ProviderName: WideString; Row: OleVariant; RequestType: Integer; 
                           var OwnerData: OleVariant): OleVariant; dispid 20000005;
    procedure AS_Execute(const ProviderName: WideString; const CommandText: WideString; 
                         var Params: OleVariant; var OwnerData: OleVariant); dispid 20000006;
  end;

// *********************************************************************//
// The Class CoData provides a Create and CreateRemote method to          
// create instances of the default interface IData exposed by              
// the CoClass Data. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoData = class
    class function Create: IData;
    class function CreateRemote(const MachineName: string): IData;
  end;

implementation

uses ComObj;

class function CoData.Create: IData;
begin
  Result := CreateComObject(CLASS_Data) as IData;
end;

class function CoData.CreateRemote(const MachineName: string): IData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Data) as IData;
end;

end.
