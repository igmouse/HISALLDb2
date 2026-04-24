unit AccountAPGLAppSQL_TLB;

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
// File generated on 20/03/2008 21:08:45 from Type Library described below.

// ************************************************************************  //
// Type Lib: E:\broker\Broker2006\BackOffice Version 7.SQL\AccountAPGLAppSQL.d7\AccountAPGLAppSQL.tlb (1)
// LIBID: {05E2DFA9-0795-49D9-BFA9-8171E0B524D3}
// LCID: 0
// Helpfile: 
// HelpString: AccountAPGLAppSQL Library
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
  AccountAPGLAppSQLMajorVersion = 1;
  AccountAPGLAppSQLMinorVersion = 0;

  LIBID_AccountAPGLAppSQL: TGUID = '{05E2DFA9-0795-49D9-BFA9-8171E0B524D3}';

  IID_Idata: TGUID = '{5CB3D055-9919-4B35-8139-0E966EB07297}';
  CLASS_data: TGUID = '{30E7C01D-D9D7-4AD6-9A89-FEC25C0FB104}';
type

// *********************************************************************//
// Forward declaration of types defined in TypeLibrary                    
// *********************************************************************//
  Idata = interface;
  IdataDisp = dispinterface;

// *********************************************************************//
// Declaration of CoClasses defined in Type Library                       
// (NOTE: Here we map each CoClass to its Default Interface)              
// *********************************************************************//
  data = Idata;


// *********************************************************************//
// Interface: Idata
// Flags:     (4416) Dual OleAutomation Dispatchable
// GUID:      {5CB3D055-9919-4B35-8139-0E966EB07297}
// *********************************************************************//
  Idata = interface(IAppServer)
    ['{5CB3D055-9919-4B35-8139-0E966EB07297}']
  end;

// *********************************************************************//
// DispIntf:  IdataDisp
// Flags:     (4416) Dual OleAutomation Dispatchable
// GUID:      {5CB3D055-9919-4B35-8139-0E966EB07297}
// *********************************************************************//
  IdataDisp = dispinterface
    ['{5CB3D055-9919-4B35-8139-0E966EB07297}']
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
// The Class Codata provides a Create and CreateRemote method to          
// create instances of the default interface Idata exposed by              
// the CoClass data. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  Codata = class
    class function Create: Idata;
    class function CreateRemote(const MachineName: string): Idata;
  end;

implementation

uses ComObj;

class function Codata.Create: Idata;
begin
  Result := CreateComObject(CLASS_data) as Idata;
end;

class function Codata.CreateRemote(const MachineName: string): Idata;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_data) as Idata;
end;

end.
