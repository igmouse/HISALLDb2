unit PDFViewerCallingUnit;

interface

uses Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

procedure PDFViewIni(AHandle: THandle; AConfig: PChar);
  stdcall; external 'Bin\PDFViewer.dll'
procedure PDFViewExec(CompanyCode: PChar; HN: PChar; ATypeId: integer);
  stdcall; external 'Bin\PDFViewer.dll'
procedure PDFViewExecByVisitDate(CompanyCode: PChar; HN: PChar; ATypeId: integer; VisitDate: TDateTime);
  stdcall; external 'Bin\PDFViewer.dll'
procedure PDFViewDestroy;
  stdcall; external 'Bin\PDFViewer.dll'
procedure dxInitializeGDIPlus;
  stdcall; external 'Bin\PDFViewer.dll'
procedure dxFinalizeGDIPlus;
  stdcall; external 'Bin\PDFViewer.dll'

{type
  TPDFViewIni = procedure(AHandle: THandle; AConfig: PChar); stdcall;
  TPDFViewExec = procedure(CompanyCode: PChar; HN: PChar; ATypeId: integer); stdcall;
  TPDFViewExecByVisitDate = procedure(CompanyCode: PChar; HN: PChar; ATypeId: integer; VisitDate: TDateTime); stdcall;
  TPDFViewDestroy = procedure ;stdcall;
  TGDIPLUSPROC = procedure; stdcall;}

var
  Path: string;
  {LibHandle: THandle;
  PDFViewIni: TPDFViewIni;
  PDFViewExec: TPDFViewExec;
  PDFViewExecByVisitDate: TPDFViewExecByVisitDate;
  PDFViewDestroy: TPDFViewDestroy;
  InitializeGDIPlus, FinalizeGDIPlus: TGDIPLUSPROC;}


{procedure LoadPDFViewLibrary;}
procedure PDFViewExecuteByVisitDate(ACompanyCode: string; AHN: string; ATypeId: integer; AVitsitDate: TDateTime);
procedure PDFViewExecute(ACompanyCode: string; AHN: string; ATypeId: integer);
procedure PDFViewInitialization(AHandle: THandle; AConfig: string);
procedure PDFViewFinalization;
//procedure LoadPDFViewLibrary;

implementation

uses
  dxgdiplusapi;

{procedure LoadPDFViewLibrary;
begin
  LibHandle := LoadLibrary(PChar(Path+'Bin\PDFViewer.dll'));
  try
    if LibHandle = 0 then
      Exception.Create('ERROR');
    InitializeGDIPlus := GetProcAddress(LibHandle, 'dxInitializeGDIPlus');
    FinalizeGDIPlus := GetProcAddress(LibHandle, 'dxFinalizeGDIPlus');
    InitializeGDIPlus;
    @PDFViewIni := GetProcAddress(LibHandle, 'PDFViewIni');
    @PDFViewExec := GetProcAddress(LibHandle, 'PDFViewExec');
    @PDFViewExecByVisitDate := GetProcAddress(LibHandle, 'PDFViewExecByVisitDate');
    @PDFViewDestroy := GetProcAddress(LibHandle, 'PDFViewDestroy');
  finally
  end;
end;}

procedure PDFViewExecuteByVisitDate(ACompanyCode: string; AHN: string; ATypeId: integer; AVitsitDate: TDateTime);
var
  CompanyCode, HN: PChar;
begin
  GetMem(CompanyCode, length(ACompanyCode)*SizeOf(Char));
  GetMem(HN, length(AHN)*SizeOf(Char));
  StrCopy(CompanyCode, Pchar(ACompanyCode));
  StrCopy(HN, Pchar(AHN));
  try
    PDFViewExecByVisitDate(CompanyCode, HN, ATypeId, AVitsitDate);
  finally
    FreeMem(CompanyCode);
    FreeMem(HN);
  end;
end;

procedure PDFViewExecute(ACompanyCode: string; AHN: string; ATypeId: integer);
var
  CompanyCode, HN: PChar;
begin
  GetMem(CompanyCode, length(ACompanyCode)*SizeOf(Char));
  GetMem(HN, length(AHN)*SizeOf(Char));
  StrCopy(CompanyCode, Pchar(ACompanyCode));
  StrCopy(HN, Pchar(AHN));
  try
    PDFViewExec(CompanyCode, HN, ATypeId);
  finally
    FreeMem(CompanyCode);
    FreeMem(HN);
  end;
end;

procedure PDFViewInitialization(AHandle: THandle; AConfig: string);
var
  Config: PChar;
  str: string;
begin
  Getmem(Config, length(AConfig)*Sizeof(Char));
  StrCopy(Config, Pchar(AConfig));
  try
    PDFViewIni(AHandle, Config);
  finally
    FreeMem(Config);
  end;
end;

procedure PDFViewFinalization;
begin
  PDFViewDestroy;
  //FinalizeGDIPlus;
  //FreeLibrary(LibHandle);
end;

end.
