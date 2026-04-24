unit FrmCheckInUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, StdCtrls, cxButtons, cxTextEdit,
  cxCheckBox, cxDropDownEdit, cxCalendar, cxControls, cxContainer, cxEdit,
  cxMaskEdit, siComp, cxGraphics, cxLookAndFeels, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue;

type
  TFrmCheckIn = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    me_starttime: TcxMaskEdit;
    me_endtime: TcxMaskEdit;
    de_start_date: TcxDateEdit;
    de_end_date: TcxDateEdit;
    cb_checktime: TcxCheckBox;
    e_hn: TcxTextEdit;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    siLang1: TsiLang;
    procedure b_okClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCheckIn: TFrmCheckIn;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TFrmCheckIn.b_okClick(Sender: TObject);
begin
  if trim(de_start_date.Text)='' then
  begin
    MessageDlg('ต้องใส่วันที่ก่อน', mtWarning, [mbOK], 0);
    de_start_date.SetFocus;
    exit;
  end;

  if trim(de_end_date.Text)='' then
  begin
    MessageDlg('ต้องใส่วันที่ก่อน', mtWarning, [mbOK], 0);
    de_end_date.SetFocus;
    exit;
  end;
  
  ModalResult := id_ok;
end;

end.
