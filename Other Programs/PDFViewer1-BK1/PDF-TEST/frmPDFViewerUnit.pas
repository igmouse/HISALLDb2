unit frmPDFViewerUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxContainer, cxEdit, Menus, StdCtrls,
  cxButtons, cxLabel, cxTextEdit, cxPC, cxMaskEdit, cxDropDownEdit, cxCalendar,
  WPViewPDF3, ComCtrls, ToolWin, ExtCtrls, dxSkinsForm, DB, DBClient, ImgList,
  ActnList;

type
  TfrmPDFViewer = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    eLHN: TcxTextEdit;
    cxLabel1: TcxLabel;
    bSearch1: TcxButton;
    bClear: TcxButton;
    lptName: TcxLabel;
    cxPageControl4: TcxPageControl;
    cxTabSheet4: TcxTabSheet;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    bAll: TcxButton;
    bOpdCard: TcxButton;
    bAssign: TcxButton;
    bPhar: TcxButton;
    bXray: TcxButton;
    bLab: TcxButton;
    Panel1: TPanel;
    Panel4: TPanel;
    Bevel2: TBevel;
    grpPageButtons: TToolBar;
    btnFirstPage: TToolButton;
    btnPrevPage: TToolButton;
    PageNumber: TEdit;
    NumPages: TLabel;
    btnNextPage: TToolButton;
    btnLastPage: TToolButton;
    ToolButton6: TToolButton;
    ToolBar2: TToolBar;
    ToolButton14: TToolButton;
    ToolButton8: TToolButton;
    PercentLabel: TLabel;
    ToolButton10: TToolButton;
    ToolButton9: TToolButton;
    ToolButton11: TToolButton;
    ToolButton12: TToolButton;
    ToolButton13: TToolButton;
    ToolButton15: TToolButton;
    ProgressBar1: TProgressBar;
    PdfView: TWPViewPDF;
    cxPageControl5: TcxPageControl;
    cxTabSheet5: TcxTabSheet;
    bFirst: TcxButton;
    bLast: TcxButton;
    bNext: TcxButton;
    bPrev: TcxButton;
    lStatus: TcxLabel;
    deVisitDate: TcxDateEdit;
    cxButton5: TcxButton;
    ActionList1: TActionList;
    aAll: TAction;
    aOPDCard: TAction;
    aAssign: TAction;
    aPhar: TAction;
    aXray: TAction;
    aLab: TAction;
    ImageList1: TImageList;
    cds_cmp: TClientDataSet;
    ds_cmp: TDataSource;
    dxSkinController1: TdxSkinController;
    TBImageList1: TImageList;
    ilMain: TImageList;
    alHeaderMain: TActionList;
    aFirst: TAction;
    aPrevious: TAction;
    aNext: TAction;
    aLast: TAction;
    aSearch: TAction;
    aPrint: TAction;
    aZoomin: TAction;
    aZoomOut: TAction;
    aRotate: TAction;
    aClear: TAction;
    aLocalSearch: TAction;
    pmSelectDates: TPopupMenu;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPDFViewer: TfrmPDFViewer;

implementation

{$R *.dfm}

end.
