unit TestUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, PDFViewerCallingUnit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue, cxTextEdit,
  cxMaskEdit, cxSpinEdit, dxGDIPlusAPI;

type
  TForm24 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Edit1: TEdit;
    cxSpinEdit1: TcxSpinEdit;
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form24: TForm24;

{procedure PDFViewIni(AConfig: PChar);
  stdcall; external 'Bin\PDFViewer.dll'
procedure PDFViewExec(CompanyCode: PChar; HN: PChar; ATypeId: integer);
  stdcall; external 'Bin\PDFViewer.dll'
procedure PDFViewExecByVisitDate(CompanyCode: PChar; HN: PChar; ATypeId: integer; VisitDate: TDateTime);
  stdcall; external 'Bin\PDFViewer.dll'
procedure PDFViewDestroy;
  stdcall; external 'Bin\PDFViewer.dll'

procedure PDFViewExecuteByVisitDate(ACompanyCode: string; AHN: string; ATypeId: integer; AVitsitDate: TDateTime);
procedure PDFViewExecute(ACompanyCode: string; AHN: string; ATypeId: integer);
procedure PDFViewInitialization(AConfig: string);
procedure PDFViewFinalization;}

implementation
{$R *.dfm}

{procedure PDFViewExecuteByVisitDate(ACompanyCode: string; AHN: string; ATypeId: integer; AVitsitDate: TDateTime);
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

procedure PDFViewInitialization(AConfig: string);
var
  Config: PChar;
  str: string;
begin
  //Str := ExtractFilePath(ParamStr(0))+'KHSConfig.ini';
  Getmem(Config, length(AConfig)*Sizeof(Char));
  StrCopy(Config, Pchar(AConfig));
  try
    PDFViewIni(Config);
  finally
    FreeMem(Config);
  end;
end;

procedure PDFViewFinalization;
begin
  PDFViewDestroy;
end;    }

procedure TForm24.Button1Click(Sender: TObject);
begin
  PDFViewExecuteByVisitDate('1', Edit1.Text, cxSpinEdit1.Value, StrToDateTime('03/01/2014'));
end;

procedure TForm24.Button2Click(Sender: TObject);
begin
  PDFViewExecute('1', Edit1.Text, cxSpinEdit1.Value);
end;

procedure TForm24.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  PDFViewFinalization;
  //PDFViewerCallingUnit.dxFinalizeGDIPlus;
end;

procedure TForm24.FormCreate(Sender: TObject);
var
  str: string;
begin
  //PDFViewerCallingUnit.dxInitializeGDIPlus;
  Str := ExtractFilePath(ParamStr(0))+'KHSConfig.ini';
  PDFViewInitialization(Application.Handle, Str);
end;

//initialization
  //dxFinalizeGDIPlus;
  //dxInitializeGDIPlus;
//finalization
  //dxFinalizeGDIPlus;

end.
