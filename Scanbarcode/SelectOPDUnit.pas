unit SelectOPDUnit;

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
  dxSkinXmas2008Blue, cxEditRepositoryItems, cxTextEdit, cxLabel,
  cxExtEditRepositoryItems, cxMaskEdit, cxDropDownEdit, frmOPDCardScanPictureUnit,
  cxDBEditRepository, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, DB,
  DBClient, cxDBEdit, cxSpinEdit, cxCalendar, Menus, StdCtrls, cxButtons,
  cxCheckBox, cxButtonEdit, HisComboBox, Grids, DBGrids, cxMemo,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  ComCtrls, dxCore, cxDateUtils;

type
  TfrmSelectOPD = class(TForm)
    cxEditRepository1: TcxEditRepository;
    HN: TcxLabel;
    cxLabel1: TcxLabel;
    cxEditRepository1Label1: TcxEditRepositoryLabel;
    cxEditRepository1LookupComboBoxItemTypeId: TcxEditRepositoryLookupComboBoxItem;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    deVisitDate: TcxDateEdit;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    deAssignDate: TcxDateEdit;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    eHn: TcxTextEdit;
    cds_pictures: TClientDataSet;
    seVisitNumber: TcxSpinEdit;
    seAssignNumber: TcxSpinEdit;
    cbAll: TcxCheckBox;
    eTypeId: THisButtonEdit;
    e_typedes: TcxTextEdit;
    cbCheckNone: TcxCheckBox;
    cxLabel6: TcxLabel;
    e_hospital_cd: THisButtonEdit;
    e_hospital: TcxTextEdit;
    mm_memo: TcxMemo;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    e_Reqtype: TcxTextEdit;
    e_labno: TcxTextEdit;
    cxLabel9: TcxLabel;
    e_labAdditional: TcxTextEdit;
    cxLabel10: TcxLabel;
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSelectOPD: TfrmSelectOPD;

implementation

{$R *.dfm}

procedure TfrmSelectOPD.cxButton1Click(Sender: TObject);
begin
  if trim(e_hospital_cd.Text)='' then
  begin
    ShowMessage('ไม่มี Company');
    exit;
  end;
  if trim(eHn.Text)='' then
  begin
    ShowMessage('ไม่มี HN');
    exit;
  end;

  if trim(eTypeId.Text)='' then
  begin
    ShowMessage('ไม่มี Type');
    exit;
  end;

  frmOPDCardScanPicture.cds_CheckTypeId.Locate('TypeId', eTypeId.Text, []);
  if frmOPDCardScanPicture.cds_CheckTypeId.FieldByName('status').AsString<>'T' then
  begin
    if seVisitNumber.Value = 0 then
    begin
      ShowMessage('ไม่มี Visit Number');
      exit;
    end;

    if FormatDateTime('yyyy', deVisitDate.Date) = '0000' then
    begin
      ShowMessage('ไม่มี Visit date');
      exit;
    end;

    if seAssignNumber.Value = 0 then
    begin
      ShowMessage('ไม่มี Assign Number');
      exit;
    end;

    if FormatDateTime('yyyy', deAssignDate.Date) = '0000' then
    begin
      ShowMessage('ไม่มี Assign date');
      exit;
    end;
  end;
  ModalResult := id_ok;
end;

end.
