unit CreateView_TLB;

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
// File generated on 22/07/2010 11:41:53 from Type Library described below.

// ************************************************************************  //
// Type Lib: E:\Projects\HIS\KNT NEW\Other Programs\CreateView\CreateView.tlb (1)
// LIBID: {7B35E53D-D7B8-4173-9B77-54000CA6FB58}
// LCID: 0
// Helpfile: 
// HelpString: CreateView Library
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
  CreateViewMajorVersion = 1;
  CreateViewMinorVersion = 0;

  LIBID_CreateView: TGUID = '{7B35E53D-D7B8-4173-9B77-54000CA6FB58}';

  IID_IData: TGUID = '{7B37780A-3F6A-478F-B46F-40A8462C4055}';
  CLASS_Data: TGUID = '{01741BB0-4E20-4405-8FDD-34DCD40480F1}';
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
// Interface: IData
// Flags:     (4416) Dual OleAutomation Dispatchable
// GUID:      {7B37780A-3F6A-478F-B46F-40A8462C4055}
// *********************************************************************//
  IData = interface(IAppServer)
    ['{7B37780A-3F6A-478F-B46F-40A8462C4055}']
  end;

// *********************************************************************//
// DispIntf:  IDataDisp
// Flags:     (4416) Dual OleAutomation Dispatchable
// GUID:      {7B37780A-3F6A-478F-B46F-40A8462C4055}
// *********************************************************************//
  IDataDisp = dispinterface
    ['{7B37780A-3F6A-478F-B46F-40A8462C4055}']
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
