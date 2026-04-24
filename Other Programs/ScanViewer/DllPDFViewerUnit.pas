unit DllPDFViewerUnit;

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
  TPDFViewIni = procedure(AHandle: THandle; AURL: PChar); stdcall;
  TPDFViewExec = procedure(CompanyCode: PChar; HN: PChar; ATypeId: integer); stdcall;
  TPDFViewExecSkin = procedure(CompanyCode: PChar; HN: PChar; ATypeId: integer; ASkin: PChar); stdcall;
  TPDFViewLoadExecSkin = procedure(CompanyCode: PChar; ASkin: PChar); stdcall;
  TPDFViewExec1 = procedure(AHandle: THandle; AURL: PChar; CompanyCode: PChar; HN: PChar; ATypeId: integer); stdcall;
  TPDFViewExecByVisitDate = procedure(CompanyCode: PChar; HN: PChar; ATypeId: integer; VisitDate: TDateTime); stdcall;
  TPDFViewDestroy = procedure ;stdcall;
  TGDIPLUSPROC = procedure; stdcall;

var
  PDFLibHandle: THandle;
  PDFViewIni: TPDFViewIni;
  PDFViewExec: TPDFViewExec;
  PDFViewExecSkin: TPDFViewExecSkin;
  PDFViewLoadExecSkin: TPDFViewLoadExecSkin;
  PDFViewExec1: TPDFViewExec1;
  PDFViewExecByVisitDate: TPDFViewExecByVisitDate;
  PDFViewDestroy: TPDFViewDestroy;
  InitializeGDIPlus, FinalizeGDIPlus: TGDIPLUSPROC;

procedure PDFViewExecuteByVisitDate(ACompanyCode: string; AHN: string; ATypeId: integer; AVitsitDate: TDateTime);
procedure PDFViewExecute(ACompanyCode: string; AHN: string; ATypeId: integer);
procedure PDFViewExecuteSkin(ACompanyCode: string; AHN: string; ATypeId: integer; ASkin: string);
procedure PDFViewLoadExecuteSkin(ACompanyCode:string; ASkin: string);
procedure PDFViewInitialization(AHandle: THandle; AURL: string);
procedure PDFViewFinalization;
procedure LoadPDFViewLibrary;
procedure PDFViewExecute1(AHandle: THandle; AURL: string; ACompanyCode: string; AHN: string; ATypeId: integer);

implementation

uses
  dxgdiplusapi;

procedure PDFViewExecute1(AHandle: THandle; AURL: string; ACompanyCode: string; AHN: string; ATypeId: integer);
var
  LibHandle: THandle;
begin
  LibHandle := 0;
  LibHandle := LoadLibrary(PChar(Path+'Bin\PDFViewer.dll'));
  if LibHandle = 0 then
  begin
    Exception.Create('ERROR');
    exit;
  end;
  try
    //@PDFViewExec1 := GetProcAddress(LibHandle, 'PDFViewExec1');
    @PDFViewExecSkin := GetProcAddress(LibHandle, 'PDFViewExecSkin');
    @InitializeGDIPlus := GetProcAddress(LibHandle, 'dxInitializeGDIPlus');
    @FinalizeGDIPlus := GetProcAddress(LibHandle, 'dxFinalizeGDIPlus');
    if Assigned(PDFViewExec1) then
    begin
      try
        InitializeGDIPlus;
        PDFViewExec1(AHandle, PChar(AURL), PChar(ACompanyCode), PChar(AHN), ATypeId);
        FinalizeGDIPlus;
      finally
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
    //ShowMessage('LoadPDFViewLibrary1');
    if Assigned(InitializeGDIPlus) then
    begin
      //ShowMessage('LoadPDFViewLibrary2');
      InitializeGDIPlus;
    end;
    @PDFViewIni := GetProcAddress(PDFLibHandle, 'PDFViewIni');
    @PDFViewExec := GetProcAddress(PDFLibHandle, 'PDFViewExec');
    @PDFViewExecSkin := GetProcAddress(PDFLibHandle, 'PDFViewExecSkin');
    @PDFViewLoadExecSkin := GetProcAddress(PDFLibHandle, 'PDFViewLoadExecSkin');
    //@PDFViewExecByVisitDate := GetProcAddress(PDFLibHandle, 'PDFViewExecByVisitDate');
    @PDFViewDestroy := GetProcAddress(PDFLibHandle, 'PDFViewDestroy');
    //ShowMessage('LoadPDFViewLibrary3');
  finally
  end;
end;

procedure PDFViewExecuteByVisitDate(ACompanyCode: string; AHN: string; ATypeId: integer; AVitsitDate: TDateTime);
begin
  try
    if Assigned(PDFViewExecByVisitDate) then
      PDFViewExecByVisitDate(PChar(ACompanyCode), PChar(AHN), ATypeId, AVitsitDate);
  finally
  end;
end;

procedure PDFViewExecute(ACompanyCode: string; AHN: string; ATypeId: integer);
var
  CompanyCode, HN: PChar;
begin
  try
    if Assigned(PDFViewExec) then
      PDFViewExec(PChar(ACompanyCode), Pchar(AHN), ATypeId);
  finally
  end;
end;

procedure PDFViewExecuteSkin(ACompanyCode: string; AHN: string; ATypeId: integer; ASkin: string);
var
  CompanyCode, HN: PChar;
begin
  try
    if Assigned(PDFViewExecSkin) then
      PDFViewExecSkin(PChar(ACompanyCode), Pchar(AHN), ATypeId, Pchar(ASkin));
  finally
  end;
end;

procedure PDFViewLoadExecuteSkin(ACompanyCode:string; ASkin: string);
begin
  try
    if Assigned(PDFViewLoadExecSkin) then
      PDFViewLoadExecSkin(PChar(ACompanyCode), Pchar(ASkin));
  finally
  end;
end;

procedure PDFViewInitialization(AHandle: THandle; AURL: string);
begin
  try
    if Assigned(PDFViewIni) then
      PDFViewIni(AHandle, PChar(AURL));
  finally
  end;
end;

procedure PDFViewFinalization;
begin
  if Assigned(PDFViewDestroy) then
    PDFViewDestroy;
  if Assigned(FinalizeGDIPlus) then
    FinalizeGDIPlus;
  FreeLibrary(PDFLibHandle);
end;

end.
