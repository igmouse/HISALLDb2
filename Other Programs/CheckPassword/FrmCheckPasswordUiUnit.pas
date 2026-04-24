unit FrmCheckPasswordUiUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus, cxControls,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, cxLabel, cxTextEdit, StdCtrls, cxButtons, DB, DBClient,
  MConnect, SConnect;

type
  TFrmCheckPasswordUi = class(TForm)
    bOk: TcxButton;
    eOldPassword: TcxTextEdit;
    cxLabel1: TcxLabel;
    eNewPassword: TcxTextEdit;
    cxLabel2: TcxLabel;
    eRepeatNewPassword: TcxTextEdit;
    cxLabel3: TcxLabel;
    bCancel: TcxButton;
    SocketConnection1: TSocketConnection;
    ClientDataSet1: TClientDataSet;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCheckPasswordUi: TFrmCheckPasswordUi;

implementation

{$R *.dfm}

end.
