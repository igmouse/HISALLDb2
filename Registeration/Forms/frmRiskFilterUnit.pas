unit frmRiskFilterUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxPC, Menus, StdCtrls, cxButtons,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  PrefixUpdateUnit, frmRiskFilterUnit1, frameRiskFilterUnit;

type
  TfrmRiskFilter = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    bSave: TcxButton;
    deVisitDate: TcxDateEdit;
    Label1: TLabel;
    frameRiskFilter1: TframeRiskFilter;
    procedure bSaveClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

  end;

var
  frmRiskFilter: TfrmRiskFilter;

function EditRiskFilter(Prefix: TPrefixUpdate): boolean;
function InsertRiskFilter(Prefix: TPrefixUpdate): boolean;

implementation
uses dmMasterUnit;

{$R *.dfm}

function EditRiskFilter(Prefix: TPrefixUpdate): boolean;
begin
  frmRiskFilter := TfrmRiskFilter.Create(nil);
  try
    frmRiskFilter.frameRiskFilter1.SocketConnection := dm_master.socket_conn;
    frmRiskFilter.frameRiskFilter1.Get;
    frmRiskFilter.ShowModal;
  finally
    frmRiskFilter.Free;
  end;
end;

function InsertRiskFilter(Prefix: TPrefixUpdate): boolean;
begin
  frmRiskFilter1 := TfrmRiskFilter1.Create(nil);
  try
    frmRiskFilter1.SocketConnection := dm_master.socket_conn;
    frmRiskFilter1.ShowModal;
  finally
    frmRiskFilter.Free;
  end;
end;

procedure TfrmRiskFilter.bSaveClick(Sender: TObject);
begin
  frmRiskFilter.frameRiskFilter1.Prefix.OutVisitDate := deVisitDate.Date;
  frmRiskFilter.frameRiskFilter1.Save;
  Close;
end;

procedure TfrmRiskFilter.FormCreate(Sender: TObject);
begin
  deVisitDate.Date := dm_master.GetDateTime;
end;

end.


