unit TestUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, xPDFViewerUnit, StdCtrls, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxButtons, WPViewPDF3, cxControls,
  cxContainer, cxEdit, cxLabel, ModelUnit, ExtCtrls, WPDF_ViewCommands,
  xButtonViewerUnit, AdvScrollBox, cxScrollBox;

type
  TForm32 = class(TForm)
    Panel1: TPanel;
    Button1: TButton;
    bFirst: TcxButton;
    bPrev: TcxButton;
    bNext: TcxButton;
    bLast: TcxButton;
    cxLabel1: TcxLabel;
    Button2: TButton;
    Label1: TLabel;
    cxLabel2: TcxLabel;
    PdfView: TWPViewPDF;
    PopupMenu1: TPopupMenu;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    Button7: TButton;
    cxLookAndFeelController1: TcxLookAndFeelController;
    Label2: TLabel;
    xButtonViewer1: TxButtonViewer;
    xPDFViewer1: TxPDFViewer;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure WPViewPDF1ChangeViewPage(Sender: TObject; const PageNr: Integer);
    procedure FormCreate(Sender: TObject);
    procedure cxLabel1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form32: TForm32;

implementation

{$R *.dfm}

procedure TForm32.Button1Click(Sender: TObject);
begin
  xPDFViewer1.SelectViewItem(5);
end;

procedure TForm32.Button2Click(Sender: TObject);
var
  lPoint: TPoint;
begin
  lPoint := Panel1.ClientToScreen(Point(0,0));
  Label1.Caption := Format('Screen: %d, %d', [lPoint.X, lPoint.Y]);
end;

procedure TForm32.Button3Click(Sender: TObject);
begin
  xPDFViewer1.Clear;
end;

procedure TForm32.Button4Click(Sender: TObject);
begin
  xPDFViewer1.SelectViewItem(1);
end;

procedure TForm32.Button5Click(Sender: TObject);
begin
  xPDFViewer1.SelectViewItem(2);
end;

procedure TForm32.Button6Click(Sender: TObject);
begin
  xPDFViewer1.SelectViewItem(3);
end;

procedure TForm32.Button7Click(Sender: TObject);
begin
  xPDFViewer1.SelectViewItem(0);
end;

procedure TForm32.cxLabel1Click(Sender: TObject);
var
  P: TPoint;
begin
  P := cxLabel1.ClientToScreen(Point(0, 0));
  label2.Caption := inttostr(PopupMenu1.Items.Count);
  TPopupMenu(cxLabel1.PopupMenu).Popup(P.X, p.Y+label2.Height+5);
end;

procedure TForm32.FormCreate(Sender: TObject);
begin
  PdfView.CommandEx(COMPDF_ShowNavigation, 2);
  PdfView.Command(COMPDF_ZoomFullPage);
  xPDFViewer1.ButtonViewer.FirstButton := bFirst;
  xPDFViewer1.ButtonViewer.PreviousButton := bPrev;
  xPDFViewer1.ButtonViewer.NextButton := bNext;
  xPDFViewer1.ButtonViewer.LastButton := bLast;
  xPDFViewer1.Profile.CompanyCode := '1';
  xPDFViewer1.Profile.GHN := '2007030434';
  //xPDFViewer1.Profile.URI := 'http://172.16.16.80/DocumentService/api/Document/';
  xPDFViewer1.Profile.URI := 'http://172.16.18.106/Service1/api/Document/';
  xPDFViewer1.Status.SelectDateTime := cxLabel1;
  xPDFViewer1.Status.MaxPageCount := cxLabel2;
  xPDFViewer1.MenuSelectDates := PopupMenu1;
  xPDFViewer1.PdfView := PdfView;
  xButtonViewer1.PDFViewer := xPDFViewer1;
  xButtonViewer1.SetButton;
end;

procedure TForm32.WPViewPDF1ChangeViewPage(Sender: TObject;
  const PageNr: Integer);
begin
  Label1.Caption := FormatCurr('#,##0', PdfView.Page)+'/'+FormatCurr('#,##0', PdfView.PageCount);
end;

end.
