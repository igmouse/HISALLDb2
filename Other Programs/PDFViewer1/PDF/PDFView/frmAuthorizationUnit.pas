unit frmAuthorizationUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxLabel, cxTextEdit, Menus, StdCtrls,
  cxButtons, msxml, UtilsXUnit, AuthorizationUserUnit;

type
  TfrmAuthorization = class(TForm)
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    e_username: TcxTextEdit;
    e_password: TcxTextEdit;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    procedure b_okClick(Sender: TObject);
  private
    FURL: string;
    FCompanyCode: string;
    FAuthorizationUser: TAuthorizationUser;
    procedure SetURL(const Value: string);
    procedure SetCompanyCode(const Value: string);
    procedure SetAuthorizationUser(const Value: TAuthorizationUser);
    { Private declarations }
  public
    { Public declarations }
    property URL: string read FURL write SetURL;
    property CompanyCode: string read FCompanyCode write SetCompanyCode;
    property AuthorizationUser: TAuthorizationUser read FAuthorizationUser write SetAuthorizationUser;
  end;

var
  frmAuthorization: TfrmAuthorization;

implementation


{$R *.dfm}

{ TfrmAuthorization }

procedure TfrmAuthorization.b_okClick(Sender: TObject);
var
  req: IXMLHttpRequest;
  reqString: string;
  res: TAuthorizationUser;
begin
  try
    reqString := URL
            + 'GetAuthorizationUser?companyCode='+CompanyCode
            + '&userName=' + e_username.Text+'&password='
            + e_password.Text;
    res := TUtilX<TAuthorizationUser>.GetServiceToObject(reqString);
    if Trim(UpperCase(res.UserName))<>'' then
    begin
      AuthorizationUser := res;
      ModalResult := id_ok;
    end
    else
    begin
      ShowMessage('User name and password mismatch');
    end;
  except
    ShowMessage('User name and password mismatch');
  end;
end;

procedure TfrmAuthorization.SetAuthorizationUser(
  const Value: TAuthorizationUser);
begin
  FAuthorizationUser := Value;
end;

procedure TfrmAuthorization.SetCompanyCode(const Value: string);
begin
  FCompanyCode := Value;
end;

procedure TfrmAuthorization.SetURL(const Value: string);
begin
  FURL := Value;
end;

end.
