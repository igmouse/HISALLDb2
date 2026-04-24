unit FraHNSODetailUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxLabel, Menus, StdCtrls,
  cxButtons, cxButtonEdit, HisComboBox, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxCheckBox, dxSkinsDefaultPainters;

type
  TfraNHSODetail = class(TForm)
    de_date: TcxDateEdit;
    de_todate: TcxDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    bOK: TcxButton;
    bCancel: TcxButton;
    cxLabel3: TcxLabel;
    cb_rigth: THisButtonEdit;
    e_rigth: TcxTextEdit;
    Label3: TLabel;
    cb_doc_type: THisButtonEdit;
    cxTextEdit1: TcxTextEdit;
    cb_ar: THisButtonEdit;
    Label2: TLabel;
    e_ar: TcxTextEdit;
    cb_state: TcxCheckBox;
    e_ar_cd: TcxTextEdit;
    e_rigth_cd: TcxTextEdit;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cbPrintExcel: TcxCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure de_dateExit(Sender: TObject);
    procedure bOKClick(Sender: TObject);
    procedure cb_stateClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fraNHSODetail: TfraNHSODetail;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TfraNHSODetail.bOKClick(Sender: TObject);
begin
  if trim(de_date.Text)='' then
  begin
    ShowMessage('ต้องระบุ วันที่เริ่มต้น');
    de_date.SetFocus;
    Exit;
  end;

  if trim(de_todate.Text)='' then
  begin
    ShowMessage('ต้องระบุ วันที่สิ้นสุด');
    de_todate.SetFocus;
    Exit;
  end;

  if trim(cb_doc_type.Text)='' then
  begin
    ShowMessage('ต้องระบุ สิทธิ์');
    cb_doc_type.SetFocus;
    Exit;
  end;

  if cb_state.Checked then
  begin
    if (trim(e_rigth_cd.Text)='') and (trim(e_ar_cd.Text)='') then
    begin
      ShowMessage('การค้นหาต้องต้องระบุ ประเภทเอกสารหรือบริษัทลูกหนี้');
      e_rigth_cd.SetFocus;
      Exit;
    end;
  end
  else
  begin
    {if (trim(e_rigth.Text)='') and (trim(cb_ar.Text)='') then
    begin
      ShowMessage('การค้นหาต้องต้องระบุ ประเภทเอกสารหรือบริษัทลูกหนี้');
      e_rigth.SetFocus;
      Exit;
    end;}
  end;
  ModalResult := mrOk;
end;

procedure TfraNHSODetail.cb_stateClick(Sender: TObject);
begin
  if cb_state.Checked then
  begin
    e_ar_cd.Visible := true;
    cb_ar.Visible := false;
    e_ar.Visible := false;
    e_rigth_cd.Visible := true;
    e_rigth.Visible := false;
    cxLabel4.Visible := true;
    cxLabel5.Visible := true;
  end
  else
  begin
    e_ar_cd.Visible := false;
    cb_ar.Visible := true;
    e_ar.Visible := true;
    e_rigth_cd.Visible := false;
    e_rigth.Visible := true;
    cxLabel4.Visible := false;
    cxLabel5.Visible := false;
  end;
end;

procedure TfraNHSODetail.de_dateExit(Sender: TObject);
begin
  de_todate.Date := de_date.Date;
end;

procedure TfraNHSODetail.FormCreate(Sender: TObject);
begin
  de_date.Date := dm_master.GetDateTime;
  de_todate.Date := de_date.Date;
  cb_rigth.Text := '';
end;

end.
