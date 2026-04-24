unit frmProgressUnit;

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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxContainer, cxEdit,
  dxLayoutcxEditAdapters, dxLayoutLookAndFeels, dxLayoutControl, cxProgressBar,
  cxLabel, dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  dxLayoutContainer;

type
  TfrmProgress = class(TForm)
    dxLayoutControl1Group_Root: TdxLayoutGroup;
    dxLayoutControl1: TdxLayoutControl;
    dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList;
    dxLayoutSkinLookAndFeel1: TdxLayoutSkinLookAndFeel;
    dxLayoutControl1Item1: TdxLayoutItem;
    pbProgress: TcxProgressBar;
    lProgress: TcxLabel;
    dxLayoutControl1Item2: TdxLayoutItem;
    procedure FormCreate(Sender: TObject);
  private
    FProgressText: string;
    FProgress: integer;
    procedure SetProgress(const Value: integer);
    procedure SetProgressText(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    property Progress: integer read FProgress write SetProgress;
    property ProgressText: string read FProgressText write SetProgressText;
  end;

var
  frmProgress: TfrmProgress;

implementation

{$R *.dfm}

{ TfrmProgress }

procedure TfrmProgress.FormCreate(Sender: TObject);
begin
  Progress := 0;
  pbProgress.Position := 0;
end;

procedure TfrmProgress.SetProgress(const Value: integer);
begin
  FProgress := Value;
  pbProgress.Position := Value;
  Application.ProcessMessages;
end;

procedure TfrmProgress.SetProgressText(const Value: string);
begin
  FProgressText := Value;
  lProgress.Caption := Value;
  Application.ProcessMessages;
end;

end.
