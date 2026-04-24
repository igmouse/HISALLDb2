unit PDFViewerUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxPCdxBarPopupMenu, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Menus, ComCtrls,
  dxCore, cxDateUtils, ModelUnit, xPDFViewerUnit, ActnList, ImgList,
  xButtonViewerUnit, cxScrollBox, WPViewPDF3, StdCtrls, ToolWin, Buttons,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxButtons, cxLabel, cxTextEdit, cxPC;

type
  TfrmPDFViewer = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    eLHN: TcxTextEdit;
    cxLabel1: TcxLabel;
    bSearch: TcxButton;
    bClear: TcxButton;
    lptName: TcxLabel;
    cxPageControl4: TcxPageControl;
    cxTabSheet4: TcxTabSheet;
    bZoonOut: TcxButton;
    bZoomin: TcxButton;
    bRotate: TcxButton;
    bPrint: TcxButton;
    bShowOne: TcxButton;
    bShowTwo: TcxButton;
    bShowForth: TcxButton;
    bShowEight: TcxButton;
    cxPageControl3: TcxPageControl;
    cxTabSheet3: TcxTabSheet;
    cxPageControl5: TcxPageControl;
    cxTabSheet5: TcxTabSheet;
    bFirst: TcxButton;
    bLast: TcxButton;
    bNext: TcxButton;
    bPrev: TcxButton;
    lStatus: TcxLabel;
    deVisitDate: TcxDateEdit;
    cxButton5: TcxButton;
    cxButton10: TcxButton;
    cxPageControl6: TcxPageControl;
    cxTabSheet7: TcxTabSheet;
    SpeedButton1: TSpeedButton;
    grpPageButtons: TToolBar;
    btnFirstPage: TToolButton;
    btnPrevPage: TToolButton;
    PageNumber: TEdit;
    NumPages: TLabel;
    btnNextPage: TToolButton;
    btnLastPage: TToolButton;
    PdfView: TWPViewPDF;
    eFindText: TcxTextEdit;
    ButtonViewer: TxButtonViewer;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pdfViewer: TxPDFViewer;
    procedure FormCreate(Sender: TObject);
    procedure bSearchClick(Sender: TObject);
    procedure Init;
  private
    FURI: string;
    FGlobleHospitalNumber: string;
    FCompanyCode: string;
    procedure SetURI(const Value: string);
    procedure SetCompanyCode(const Value: string);
    procedure SetGlobleHospitalNumber(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    property URI: string read FURI write SetURI;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property GlobleHospitalNumber: string read FGlobleHospitalNumber write SetGlobleHospitalNumber;
    procedure GetButton;
  end;

implementation

{$R *.dfm}

procedure TfrmPDFViewer.bSearchClick(Sender: TObject);
begin
  if trim(FURI)<>'' then
    exit;
  if trim(FCompanyCode)<>'' then
    exit;
  pdfViewer.Profile.GHN := pdfViewer.GetGHN(eLHN.Text);
end;

procedure TfrmPDFViewer.FormCreate(Sender: TObject);
begin
  Init;
end;

procedure TfrmPDFViewer.GetButton;
begin
  ButtonViewer.SetButton;
end;

procedure TfrmPDFViewer.Init;
begin
  pdfViewer.ButtonViewer.FirstButton := bFirst;
  pdfViewer.ButtonViewer.PreviousButton := bPrev;
  pdfViewer.ButtonViewer.NextButton := bNext;
  pdfViewer.ButtonViewer.LastButton := bLast;
  pdfViewer.PdfView := PdfView;
  pdfViewer.Status.SelectDateTime := lStatus;
end;

procedure TfrmPDFViewer.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TfrmPDFViewer.SetGlobleHospitalNumber(const Value: string);
begin
  FGlobleHospitalNumber := Value;
  if trim(FURI)<>'' then
    exit;
  if trim(FCompanyCode)<>'' then
    exit;
  if trim(FGlobleHospitalNumber)<>'' then
    exit;
  pdfViewer.Profile.URI := FURI;
  pdfViewer.Profile.CompanyCode := FCompanyCode;
  pdfViewer.Profile.GHN := FGlobleHospitalNumber;
end;

procedure TfrmPDFViewer.SetURI(const Value: string);
begin
  FURI := Value;
end;

end.
