unit PDFViewerCallingUnit;

interface

uses Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CommonKHS;

{procedure PDFViewIni(AHandle: THandle; AConfig: PChar);
  stdcall; external 'Bin\PDFViewer.dll'
procedure PDFViewExec(CompanyCode: PChar; HN: PChar; ATypeId: integer);
  stdcall; external 'Bin\PDFViewer.dll'
procedure PDFViewExecByVisitDate(CompanyCode: PChar; HN: PChar; ATypeId: integer; VisitDate: TDateTime);
  stdcall; external 'Bin\PDFViewer.dll'
procedure PDFViewDestroy;
  stdcall; external 'Bin\PDFViewer.dll'
{procedure dxInitializeGDIPlus;
  stdcall; external 'Bin\PDFViewer.dll'
procedure dxFinalizeGDIPlus;
  stdcall; external 'Bin\PDFViewer.dll'}

type
  TPDFViewIni = procedure(AHandle: THandle; AConfig: PChar); stdcall;
  TPDFViewExec = procedure(CompanyCode: PChar; HN: PChar; ATypeId: integer); stdcall;
  TPDFViewExec1 = procedure(AHandle: THandle; AConfig: PChar; CompanyCode: PChar; HN: PChar; ATypeId: integer); stdcall;
  TPDFViewExecByVisitDate = procedure(CompanyCode: PChar; HN: PChar; ATypeId: integer; VisitDate: TDateTime); stdcall;
  TPDFViewDestroy = procedure ;stdcall;
  TGDIPLUSPROC = procedure; stdcall;

var
  PDFLibHandle: THandle;
  PDFViewIni: TPDFViewIni;
  PDFViewExec: TPDFViewExec;
  PDFViewExec1: TPDFViewExec1;
  PDFViewExecByVisitDate: TPDFViewExecByVisitDate;
  PDFViewDestroy: TPDFViewDestroy;
  InitializeGDIPlus, FinalizeGDIPlus: TGDIPLUSPROC;

procedure PDFViewExecuteByVisitDate(ACompanyCode: string; AHN: string; ATypeId: integer; AVitsitDate: TDateTime);
procedure PDFViewExecute(ACompanyCode: string; AHN: string; ATypeId: integer);
procedure PDFViewInitialization(AHandle: THandle; AConfig: string);
procedure PDFViewFinalization;
procedure LoadPDFViewLibrary;
procedure PDFViewExecute1(AHandle: THandle; AConfig: string; ACompanyCode: string; AHN: string; ATypeId: integer);

implementation

uses
  dxgdiplusapi;

procedure PDFViewExecute1(AHandle: THandle; AConfig: string; ACompanyCode: string; AHN: string; ATypeId: integer);
var
  LibHandle: THandle;
  CompanyCode, HN, config: PChar;
begin
  LibHandle := 0;
  LibHandle := LoadLibrary(PChar(Path+'Bin\PDFViewer.dll'));
  if LibHandle = 0 then
  begin
    Exception.Create('ERROR');
    exit;
  end;
  try
    @PDFViewExec1 := GetProcAddress(LibHandle, 'PDFViewExec1');
    @InitializeGDIPlus := GetProcAddress(LibHandle, 'dxInitializeGDIPlus');
    @FinalizeGDIPlus := GetProcAddress(LibHandle, 'dxFinalizeGDIPlus');
    if Assigned(PDFViewExec1) then
    begin
      try
        GetMem(CompanyCode, length(ACompanyCode)*SizeOf(Char));
        GetMem(HN, length(AHN)*SizeOf(Char));
        GetMem(Config, length(AConfig)*SizeOf(Char));
        StrCopy(CompanyCode, Pchar(ACompanyCode));
        StrCopy(HN, Pchar(AHN));
        StrCopy(Config, Pchar(AConfig));
        InitializeGDIPlus;
        PDFViewExec1(AHandle, Config, CompanyCode, HN, ATypeId);
        FinalizeGDIPlus;
      finally
        FreeMem(CompanyCode);
        FreeMem(HN);
      end;
    end;
  finally
    FreeLibrary(LibHandle);
  end;
end;

procedure LoadPDFViewLibrary;
begin
  PDFLibHandle := 0;
  PDFLibHandle := LoadLibrary(PChar(Path+'Bin\PDFViewer.dll'));
  try
    if PDFLibHandle = 0 then
      Exception.Create('ERROR');
    @InitializeGDIPlus := GetProcAddress(PDFLibHandle, 'dxInitializeGDIPlus');
    @FinalizeGDIPlus := GetProcAddress(PDFLibHandle, 'dxFinalizeGDIPlus');
    if Assigned(InitializeGDIPlus) then
      InitializeGDIPlus;
    @PDFViewIni := GetProcAddress(PDFLibHandle, 'PDFViewIni');
    @PDFViewExec := GetProcAddress(PDFLibHandle, 'PDFViewExec');
    @PDFViewExecByVisitDate := GetProcAddress(PDFLibHandle, 'PDFViewExecByVisitDate');
    @PDFViewDestroy := GetProcAddress(PDFLibHandle, 'PDFViewDestroy');
  finally
  end;
end;

procedure PDFViewExecuteByVisitDate(ACompanyCode: string; AHN: string; ATypeId: integer; AVitsitDate: TDateTime);
var
  CompanyCode, HN: PChar;
begin
  GetMem(CompanyCode, length(ACompanyCode)*SizeOf(Char));
  GetMem(HN, length(AHN)*SizeOf(Char));
  StrCopy(CompanyCode, Pchar(ACompanyCode));
  StrCopy(HN, Pchar(AHN));
  try
    if Assigned(PDFViewExecByVisitDate) then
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
    if Assigned(PDFViewExec) then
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
    if Assigned(PDFViewIni) then
      PDFViewIni(AHandle, Config);
  finally
    FreeMem(Config);
  end;
end;

procedure PDFViewFinalization;
begin
  if Assigned(PDFViewDestroy) then
    PDFViewDestroy;
  FreeLibrary(PDFLibHandle);
end;

end.
