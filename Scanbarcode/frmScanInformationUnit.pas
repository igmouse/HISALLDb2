unit frmScanInformationUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, cxLabel, cxTextEdit, Menus, StdCtrls, cxButtons;

type
  TfrmScanInformation = class(TForm)
    eHN: TcxTextEdit;
    eAN: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    bOk: TcxButton;
    bCancel: TcxButton;
  private
    FAdminsionNumber: string;
    FHospitalNumber: string;
    procedure SetAdminsionNumber(const Value: string);
    procedure SetHospitalNumber(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    property HospitalNumber: string read FHospitalNumber write SetHospitalNumber;
    property AdminsionNumber: string read FAdminsionNumber write SetAdminsionNumber;
  end;

var
  frmScanInformation: TfrmScanInformation;

function CreateScanInformation(var HospitalNumber, AdminsionNumber: string): boolean;

implementation

{$R *.dfm}

function CreateScanInformation(var HospitalNumber, AdminsionNumber: string): boolean;
begin
  frmScanInformation := TfrmScanInformation.Create(application);
  try
    frmScanInformation.HospitalNumber := HospitalNumber;
    frmScanInformation.AdminsionNumber := AdminsionNumber;
    if (frmScanInformation.ShowModal=id_ok) then
    begin
      HospitalNumber := frmScanInformation.HospitalNumber;
      AdminsionNumber := frmScanInformation.AdminsionNumber;
      result := true;
    end
    else
      result := false;
  finally
    frmScanInformation.Free;
  end;
end;

{ TfrmScanInformation }

procedure TfrmScanInformation.SetAdminsionNumber(const Value: string);
begin
  FAdminsionNumber := Value;
  eAN.Text := Value;
end;

procedure TfrmScanInformation.SetHospitalNumber(const Value: string);
begin
  FHospitalNumber := Value;
  eHN.Text := Value;
end;

end.
