unit AppAR_TLB;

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

// $Rev: 17244 $
// File generated on 14/10/2015 16:31:32 from Type Library described below.

// ************************************************************************  //
// Type Lib: C:\Projects\HIS\KNT NEW D14\Broker2015\AppAR\AppAR (1)
// LIBID: {D792371F-E1B7-465D-A998-94282308F459}
// LCID: 0
// Helpfile:
// HelpString:
// DepndLst:
//   (1) v2.0 stdole, (C:\Windows\SysWOW64\stdole2.tlb)
//   (2) v1.0 Midas, (C:\Program Files (x86)\Embarcadero\Studio\15.0\bin64\midas.dll)
//   (3) v4.0 StdVCL, (C:\Windows\SysWOW64\stdvcl40.dll)
// ************************************************************************ //
{$TYPEDADDRESS OFF} // Unit must be compiled without type-checked pointers.
{$WARN SYMBOL_PLATFORM OFF}
{$WRITEABLECONST ON}
{$VARPROPSETTER ON}
{$ALIGN 4}
interface

uses Windows, ActiveX, Classes, Graphics, Midas, OleServer, StdVCL, Variants;



// *********************************************************************//
// GUIDS declared in the TypeLibrary. Following prefixes are used:
//   Type Libraries     : LIBID_xxxx
//   CoClasses          : CLASS_xxxx
//   DISPInterfaces     : DIID_xxxx
//   Non-DISP interfaces: IID_xxxx
// *********************************************************************//
const
  // TypeLibrary Major and minor versions
  AppARMajorVersion = 1;
  AppARMinorVersion = 0;

  LIBID_AppAR: TGUID = '{D792371F-E1B7-465D-A998-94282308F459}';

  IID_IData: TGUID = '{1D9E5EA3-BAE6-4E5E-9F8C-D1FB18A12B65}';
  CLASS_Data: TGUID = '{4CA6FCEB-5A30-4FD2-9660-B7553C93D4D5}';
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
// GUID:      {1D9E5EA3-BAE6-4E5E-9F8C-D1FB18A12B65}
// *********************************************************************//
  IData = interface(IAppServer)
    ['{1D9E5EA3-BAE6-4E5E-9F8C-D1FB18A12B65}']
    function Login(const IP: WideString; const Database: WideString; const UserName: WideString;
                   const OwerIP: WideString; const DatabaseUserName: WideString;
                   const DatabasePassword: WideString): WordBool; stdcall;
  end;

// *********************************************************************//
// DispIntf:  IDataDisp
// Flags:     (4416) Dual OleAutomation Dispatchable
// GUID:      {1D9E5EA3-BAE6-4E5E-9F8C-D1FB18A12B65}
// *********************************************************************//
  IDataDisp = dispinterface
    ['{1D9E5EA3-BAE6-4E5E-9F8C-D1FB18A12B65}']
    function Login(const IP: WideString; const Database: WideString; const UserName: WideString;
                   const OwerIP: WideString; const DatabaseUserName: WideString;
                   const DatabasePassword: WideString): WordBool; dispid 301;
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

