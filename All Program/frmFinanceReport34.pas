unit frmFinanceReport34;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, ComCtrls, dxCore, cxDateUtils, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Menus, cxCheckBox, StdCtrls, cxButtons,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxButtonEdit, HisComboBox,
  CommonKHS;

type
  TFrmFinanceReport341 = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    de_date: TcxDateEdit;
    de_dateto: TcxDateEdit;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    cb_checkdischange: TcxCheckBox;
    e_doctor_cd: THisButtonEdit;
    Label3: TLabel;
    e_doctor_des: TcxTextEdit;
    cb_type: TcxComboBox;
    Label4: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure b_okClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFinanceReport341: TFrmFinanceReport341;

implementation

{$R *.dfm}

procedure TFrmFinanceReport341.b_okClick(Sender: TObject);
begin
  if (trim(de_date.Text)='') then
  begin
    ShowMessage('ต้องใส่ค่าก่อน');
    de_date.SetFocus;
    exit;
  end;
  if (trim(de_dateto.Text)='') then
  begin
    ShowMessage('ต้องใส่ค่าก่อน');
    de_dateto.SetFocus;
    exit;
  end;
  ModalResult := id_ok;
end;

procedure TFrmFinanceReport341.FormCreate(Sender: TObject);
begin
  de_date.Date := now;
  e_doctor_cd.HISProperties.CommandDef := 'em_cmp_cd='''+user.pb_cmp_cd+'''';
  de_dateto.Date := de_date.Date;
end;

end.
