unit PrintQRCodeIPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
  cxControls, cxContainer, cxEdit, ppBands, ppCache, ppClass, ppDesignLayer,
  ppParameter, ppViewr, ppComm, ppRelatv, ppProd, ppReport, cxMaskEdit,
  cxDropDownEdit, cxTextEdit, cxCheckBox, StdCtrls, cxButtons, ExtCtrls,
  ppPrnabl, ppCtrls, ppBarCode2D, ppBarCod, CommonKHS, DB, DBClient, Printers,
  ppEndUsr, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFPrintQRCodeIPD = class(TForm)
    Panel1: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    cb_checkalltype: TcxCheckBox;
    e_an: TcxTextEdit;
    cb_type: TcxComboBox;
    cxButton1: TcxButton;
    ppReport1: TppReport;
    ppParameterList1: TppParameterList;
    ppDesignLayers1: TppDesignLayers;
    ppDesignLayer1: TppDesignLayer;
    ppDetailBand1: TppDetailBand;
    ppHeaderBand1: TppHeaderBand;
    pp2DBarCode1: Tpp2DBarCode;
    ppQRCode: TppLabel;
    Label1: TLabel;
    ed_ptname: TcxTextEdit;
    ppPTname: TppLabel;
    ds_searchhn: TDataSource;
    cds_searchhn: TClientDataSet;
    Label2: TLabel;
    Combobox1: TcxComboBox;
    ppAN: TppLabel;
    ppType: TppLabel;
    ppDesigner1: TppDesigner;
    MainMenu1: TMainMenu;
    P1: TMenuItem;
    Printer1: TMenuItem;
    Design1: TMenuItem;
    cxButton2: TcxButton;
    procedure cb_checkalltypeClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure b_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure e_anKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cxButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    xType: double;
    xPathReport: string;
    { Public declarations }
  end;

var
  FPrintQRCodeIPD: TFPrintQRCodeIPD;


implementation

//uses MainUnit;

{$R *.dfm}

procedure TFPrintQRCodeIPD.b_okClick(Sender: TObject);
var
  S: string;
begin
  S := 'select distinct c.op_hn_local, (b.PB_PFX_DES||'' ''||b.op_name||'' ''||b.OP_SNAME) as ptname '+
         'from ipt_visit a '+
         'left join opm_pt b on(b.op_hn=a.op_hn) '+
         'left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.ip_cmp_cd) '+
         'where a.ip_an='+QtdStr(e_an.Text, ' and a.ip_cmp_cd = '''+User.pb_cmp_cd+''' ');
  cds_searchhn.CommandText := S;
  cds_searchhn.Data := cds_searchhn.DataRequest(S);
  if not cds_searchhn.IsEmpty then
    ed_ptname.Text := cds_searchhn.FieldByName('ptname').AsString
  else
  begin
    ShowMessage('‰¡Ëæ∫¢ÈÕ¡Ÿ≈');
    ed_ptname.Text := '';
    e_an.SetFocus;
  end;
end;

procedure TFPrintQRCodeIPD.cb_checkalltypeClick(Sender: TObject);
begin
  cb_type.Enabled := not cb_checkalltype.Checked;
end;

procedure TFPrintQRCodeIPD.cxButton1Click(Sender: TObject);
var
  i: integer;
  FTyep: double;
  AFile: string;
begin
  if cds_searchhn.IsEmpty then
    exit;

  if FileExists(xPathReport+'QRcodePharIPD.rtm') then
  begin
    ppReport1.Template.FileName := xPathReport+'QRcodePharIPD.rtm';
    ppReport1.Template.LoadFromFile;
  end
  else
  begin
    ppReport1.Template.New;
  end;


//  if Printer1.Checked = true then
    ppReport1.DeviceType := 'Printer' ;
//  else
//    ppReport1.DeviceType := 'Design';

  ppReport1.PrinterSetup.PrinterName := 'QRCODE01_PRT';//Combobox1.Properties.Items[Combobox1.ItemIndex];
  ppReport1.ShowPrintDialog := False;
  ppReport1.ShowCancelDialog := False;
  ppReport1.AllowPrintToFile := true;

  if cb_checkalltype.Checked then
  begin
    for i := 0 to cb_type.Properties.Items.Count-1 do
    begin
      FTyep := i+29;
//      pp2DBarCode1.Data := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+cb_type.Properties.Items[i]+e_an.Text;
      pp2DBarCode1.Data := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+FormatFloat('000',FTyep)+e_an.Text;
//      ppQRCode.Text := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+cb_type.Properties.Items[i]+e_an.Text;
      ppQRCode.Text := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+FormatFloat('000',FTyep)+e_an.Text;
      ppPTname.Text := ed_ptname.Text;
      ppAN.Caption := 'AN: '+e_an.Text;
      ppType.Caption := '·øÈ¡∑’Ë: '+IntToStr(StrToInt(cb_type.Properties.Items[i]));

//      if Printer1.Checked = true then
//        ppDesigner1.ShowModal
//      else
        ppReport1.PrintReport;
//      ppReport1.Print;
    end;
  end
  else
  begin
    FTyep := StrToInt(cb_type.Text)+28;
//    pp2DBarCode1.Data := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+cb_type.Text+e_an.Text;
    pp2DBarCode1.Data := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+FormatFloat('000',xType)+e_an.Text;
//    ppQRCode.Text := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+cb_type.Text+e_an.Text;
    ppQRCode.Text := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+FormatFloat('000',xType)+e_an.Text;
    ppPTname.Text := ed_ptname.Text;
    ppAN.Caption := 'AN: '+e_an.Text;
    ppType.Caption := '·øÈ¡∑’Ë: '+FormatFloat('000',xType);

//    if Printer1.Checked = true then
//      ppDesigner1.ShowModal
//    else
      ppReport1.PrintReport;
//    ppReport1.Print;
  end;


//  if MainFrm.bb_option.Down = true then
//    ppDesigner1.ShowModal
//  else
//    ppReport1.PrintReport;
end;

procedure TFPrintQRCodeIPD.cxButton2Click(Sender: TObject);
var
  i: integer;
  FTyep: double;
  AFile: string;
begin
  if cds_searchhn.IsEmpty then
    exit;

  if FileExists(xPathReport+'QRcodePharIPD.rtm') then
  begin
    ppReport1.Template.FileName := xPathReport+'QRcodePharIPD.rtm';
    ppReport1.Template.LoadFromFile;
  end
  else
  begin
    ppReport1.Template.New;
  end;


//  if Printer1.Checked = true then
//    ppReport1.DeviceType := 'Printer' ;
//  else
    ppReport1.DeviceType := 'Design';

  ppReport1.PrinterSetup.PrinterName := 'QRCODE01_PRT';//Combobox1.Properties.Items[Combobox1.ItemIndex];
  ppReport1.ShowPrintDialog := False;
  ppReport1.ShowCancelDialog := False;
  ppReport1.AllowPrintToFile := true;

  if cb_checkalltype.Checked then
  begin
    for i := 0 to cb_type.Properties.Items.Count-1 do
    begin
      FTyep := i+29;
//      pp2DBarCode1.Data := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+cb_type.Properties.Items[i]+e_an.Text;
      pp2DBarCode1.Data := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+FormatFloat('000',xType)+e_an.Text;
//      ppQRCode.Text := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+cb_type.Properties.Items[i]+e_an.Text;
      ppQRCode.Text := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+FormatFloat('000',FTyep)+e_an.Text;
      ppPTname.Text := ed_ptname.Text;
      ppAN.Caption := 'AN: '+e_an.Text;
      ppType.Caption := '·øÈ¡∑’Ë: '+IntToStr(StrToInt(cb_type.Properties.Items[i]));

      if Printer1.Checked = true then
        ppDesigner1.ShowModal
      else
        ppReport1.PrintReport;
//      ppReport1.Print;
    end;
  end
  else
  begin
    FTyep := StrToInt(cb_type.Text)+28;
//    pp2DBarCode1.Data := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+cb_type.Text+e_an.Text;
    pp2DBarCode1.Data := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+FormatFloat('000',xType)+e_an.Text;
//    ppQRCode.Text := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+cb_type.Text+e_an.Text;
    ppQRCode.Text := FormatFloat('00',StrToFloat(user.pb_cmp_cd))+FormatFloat('000',xType)+e_an.Text;
    ppPTname.Text := ed_ptname.Text;
    ppAN.Caption := 'AN: '+e_an.Text;
    ppType.Caption := '·øÈ¡∑’Ë: '+FormatFloat('000',xType);

//    if Printer1.Checked = true then
      ppDesigner1.ShowModal;
//    else
//      ppReport1.PrintReport;
//    ppReport1.Print;
  end;


//  if MainFrm.bb_option.Down = true then
//    ppDesigner1.ShowModal
//  else
//    ppReport1.PrintReport;

end;

procedure TFPrintQRCodeIPD.e_anKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    b_okClick(Sender);
end;

procedure TFPrintQRCodeIPD.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #116 then
    FormShow(Sender);
end;

procedure TFPrintQRCodeIPD.FormShow(Sender: TObject);
begin
//  Combobox1.Properties.Items.Clear;
//  Combobox1.Properties.Items.AddStrings(Printer.Printers);
//  Combobox1.ItemIndex := 0;
  if trim(e_an.Text) <> '' then
    b_okClick(Sender);

  e_an.SetFocus;
end;

end.
