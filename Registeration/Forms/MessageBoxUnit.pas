unit MessageBoxUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  cxButtons, cxControls, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue, cxTextEdit,
  cxMemo, Generics.Collections, WPatientUnit;

type
  TfrmMessageBox = class(TForm)
    bClose: TcxButton;
    mmDetail: TcxMemo;
    procedure bCloseClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMessageBox: TfrmMessageBox;

procedure AMessageBoxEX(Messages: TList<TWPatient>);

implementation

{$R *.dfm}

procedure AMessageBoxEX(Messages: TList<TWPatient>);
var
  s: string;
  w: TWPatient;
begin
  frmMessageBox := TfrmMessageBox.Create(application);
  try
    for w in Messages do
    begin
      if w.Error then
      begin
        for s in w.ErrorMessages do
        begin
          frmMessageBox.mmDetail.Lines.Add(s);
        end;
      end;
    end;
    frmMessageBox.ShowModal;
  finally
    frmMessageBox.Free;
  end;
end;

procedure TfrmMessageBox.bCloseClick(Sender: TObject);
begin
  Close;
end;

end.
