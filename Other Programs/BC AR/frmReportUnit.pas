unit frmReportUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxCheckBox, cxDropDownEdit, cxCalendar, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, StdCtrls, Menus,
  cxLookAndFeelPainters, cxButtons, cxLookAndFeels, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue;

type
  TfrmReport = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cb_select_show: TcxComboBox;
    de_start: TcxDateEdit;
    de_end: TcxDateEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    cb_design: TcxCheckBox;
    cb_type: TcxComboBox;
    Label4: TLabel;
    procedure de_startPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmReport: TfrmReport;

implementation

{$R *.dfm}

procedure TfrmReport.de_startPropertiesChange(Sender: TObject);
begin
  de_end.Date := de_start.Date;  
end;

end.
