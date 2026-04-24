unit PDFHNViewer_TLB;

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
// File generated on 20/2/2014 13:37:13 from Type Library described below.

// ************************************************************************  //
// Type Lib: C:\Projects\HIS\KNT NEW D14\Other Programs\PDF HN viewer\PDFHNViewer (1)
// LIBID: {A2A2017A-956A-4DC3-9DF5-D7F68A8926BA}
// LCID: 0
// Helpfile:
// HelpString:
// DepndLst:
//   (1) v2.0 stdole, (C:\Windows\SysWOW64\stdole2.tlb)
//   (2) v4.0 StdVCL, (stdvcl40.dll)
// ************************************************************************ //
{$TYPEDADDRESS OFF} // Unit must be compiled without type-checked pointers.
{$WARN SYMBOL_PLATFORM OFF}
{$WRITEABLECONST ON}
{$VARPROPSETTER ON}
{$ALIGN 4}
interface

uses Windows, ActiveX, Classes, Graphics, OleServer, StdVCL, Variants;


// *********************************************************************//
// GUIDS declared in the TypeLibrary. Following prefixes are used:
//   Type Libraries     : LIBID_xxxx
//   CoClasses          : CLASS_xxxx
//   DISPInterfaces     : DIID_xxxx
//   Non-DISP interfaces: IID_xxxx
// *********************************************************************//
const
  // TypeLibrary Major and minor versions
  PDFHNViewerMajorVersion = 1;
  PDFHNViewerMinorVersion = 0;

  LIBID_PDFHNViewer: TGUID = '{A2A2017A-956A-4DC3-9DF5-D7F68A8926BA}';

  IID_ICoPDFHNViewer: TGUID = '{ECD0E051-40C5-4CD8-A578-BE95675B0642}';
  CLASS_CoPDFHNViewer: TGUID = '{3B54058A-149F-41DF-AEEE-35505B418123}';
type

// *********************************************************************//
// Forward declaration of types defined in TypeLibrary
// *********************************************************************//
  ICoPDFHNViewer = interface;
  ICoPDFHNViewerDisp = dispinterface;

// *********************************************************************//
// Declaration of CoClasses defined in Type Library
// (NOTE: Here we map each CoClass to its Default Interface)
// *********************************************************************//
  CoPDFHNViewer = ICoPDFHNViewer;


// *********************************************************************//
// Interface: ICoPDFHNViewer
// Flags:     (4416) Dual OleAutomation Dispatchable
// GUID:      {ECD0E051-40C5-4CD8-A578-BE95675B0642}
// *********************************************************************//
  ICoPDFHNViewer = interface(IDispatch)
    ['{ECD0E051-40C5-4CD8-A578-BE95675B0642}']
    procedure Exec(CompanyCode: PChar; HN: PChar; VisitDate: TDateTime); safecall;
  end;

// *********************************************************************//
// DispIntf:  ICoPDFHNViewerDisp
// Flags:     (4416) Dual OleAutomation Dispatchable
// GUID:      {ECD0E051-40C5-4CD8-A578-BE95675B0642}
// *********************************************************************//
  ICoPDFHNViewerDisp = dispinterface
    ['{ECD0E051-40C5-4CD8-A578-BE95675B0642}']
    procedure Exec(CompanyCode: {??PChar}OleVariant; HN: {??PChar}OleVariant; VisitDate: TDateTime); dispid 201;
  end;

// *********************************************************************//
// The Class CoCoPDFHNViewer provides a Create and CreateRemote method to
// create instances of the default interface ICoPDFHNViewer exposed by
// the CoClass CoPDFHNViewer. The functions are intended to be used by
// clients wishing to automate the CoClass objects exposed by the
// server of this typelibrary.
// *********************************************************************//
  CoCoPDFHNViewer = class
    class function Create: ICoPDFHNViewer;
    class function CreateRemote(const MachineName: string): ICoPDFHNViewer;
  end;

implementation

uses ComObj;

class function CoCoPDFHNViewer.Create: ICoPDFHNViewer;
begin
  Result := CreateComObject(CLASS_CoPDFHNViewer) as ICoPDFHNViewer;
end;

class function CoCoPDFHNViewer.CreateRemote(const MachineName: string): ICoPDFHNViewer;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_CoPDFHNViewer) as ICoPDFHNViewer;
end;

end.

