unit TestUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus, StdCtrls,
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinsForm, PDFViewerCallingUnit;

type
  TForm24 = class(TForm)
    cxButton1: TcxButton;
    dxSkinController1: TdxSkinController;
    procedure cxButton1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form24: TForm24;

//procedure PDFViewExec(AHandle: THandle; CompanyCode: PChar; HN: PChar; ATypeId: integer);
//  stdcall; external 'Bin\PDFViewer.dll'

//procedure PDFViewExecute(ACompanyCode: string; AHN: string; ATypeId: integer);

implementation

{$R *.dfm}

{procedure PDFViewExecute(ACompanyCode: string; AHN: string; ATypeId: integer);
  var
  CompanyCode, HN: PChar;
begin
  GetMem(CompanyCode, length(ACompanyCode)*SizeOf(Char));
  GetMem(HN, length(AHN)*SizeOf(Char));
  StrCopy(CompanyCode, Pchar(ACompanyCode));
  StrCopy(HN, Pchar(AHN));
  try
    PDFViewExec(Application.Handle, CompanyCode, HN, ATypeId);
  finally
    FreeMem(CompanyCode);
    FreeMem(HN);
  end;
end;        }

procedure TForm24.cxButton1Click(Sender: TObject);
begin
  PDFViewExecute('1', '2006041587', 1);
end;

procedure TForm24.FormCreate(Sender: TObject);
var
  Config: string;
begin
  Config := 'C:\Projects\HIS\KNT NEW D14\Other Programs\PDFViewer1\Test\KHSConfig.ini';
  PDFViewInitialization(Application.Handle, Config);
end;

procedure TForm24.FormDestroy(Sender: TObject);
begin
  PDFViewFinalization;
end;

end.
