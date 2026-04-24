unit frmGetSummaryReportUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxPC, cxSSheet, Menus, StdCtrls,
  cxButtons, tmsAdvGridExcel, Grids, AdvObj, BaseGrid, AdvGrid, AdvGridWorkbook,
  cxContainer, cxEdit, cxLabel, cxSSTypes, cxSSStyles, WPatientUnit,
  Generics.Collections, MessageBoxUnit, Generics.Defaults, cxCheckBox, DB,
  DBClient, commonkhs, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, cxTextEdit, cxMaskEdit, cxSpinEdit, CommonDll, dmPrintUnit, MainUnit,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxPCdxBarPopupMenu, ComCtrls, dxCore, cxDateUtils, cxDropDownEdit, cxCalendar;

type
  TfrmGetSummaryReport = class(TForm)
    Label1: TLabel;
    de_start: TcxDateEdit;
    Label2: TLabel;
    de_end: TcxDateEdit;
    b_cancel: TcxButton;
    b_ok: TcxButton;
    cds_An: TClientDataSet;
    cds_search: TClientDataSet;
    cb_preview: TcxCheckBox;
    cxCheckBox1: TcxCheckBox;
    procedure b_okClick(Sender: TObject);

  private
    procedure PrintSummaryMidYear(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime);
  end;

var
  frmGetSummaryReport: TfrmGetSummaryReport;

procedure LoadPatientSummaryReport;

implementation

uses dmMasterUnit, dmRegUnit;
{$R *.dfm}

procedure LoadPatientSummaryReport;
begin
  frmGetSummaryReport := TfrmGetSummaryReport.Create(application);
  try
    frmGetSummaryReport.ShowModal;
  finally
    frmGetSummaryReport.Free;
  end;
end;

procedure TfrmGetSummaryReport.b_okClick(Sender: TObject);
var
  s: string;
  i: integer;
begin
  cds_search.Close;
  s := 'select a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no '
    +'from table(f_chonic_jci('''+user.pb_cmp_cd+''', date('''+FormatDateTime('yyyy-mm-dd',de_start.Date)+'''), date('''+FormatDateTime('yyyy-mm-dd',de_end.Date)+'''))) a ';

  if cxCheckBox1.Checked then
    s := s+' inner join ipt_visit b on a.op_hn = b.OP_HN '
      +'where  b.ip_adm_date between '''+FormatDateTime('yyyy-mm-dd',de_start.Date)+''' and '''+FormatDateTime('yyyy-mm-dd',de_end.Date)+''' ';

  cds_search.CommandText := s;
  cds_search.Open;
  PrintDate := de_end.Date+1;
  try
    cds_search.First;
    cds_search.DisableControls;
//    i := 1;
    while not cds_search.Eof do
    begin
      PrintSummaryMidYear(cds_search.FieldByName('pb_cmp_cd').AsString, cds_search.FieldByName('op_hn').AsString,
        cds_search.FieldByName('op_vt_no').AsInteger, cds_search.FieldByName('op_vt_date').AsDateTime,
        cds_search.FieldByName('op_asgn_no').AsInteger, cds_search.FieldByName('op_asgn_date').AsDateTime);
//      if i = 2 then
//        exit
//      else
//      begin
//        i := i+1;
        cds_search.Next;
//      end;
    end;

  finally
    cds_search.EnableControls;
  end;
end;

procedure TfrmGetSummaryReport.PrintSummaryMidYear(CompanyCode, GHN: string;
  VisitNo: integer; VisitDate: TDateTime; AssignNo: integer;
  AssignDate: TDateTime);
var
  print_dep: string;
begin

//  print_dep := 'reg_CurrentSummary_' + User.pb_cmp_cd + '_' + '346'+//dep +
//    '.rtm';

  print_dep := 'reg_CurrentSummary_' + User.pb_cmp_cd + '.rtm';

  if FileExists(path + F_REPORT_PATH + print_dep) then
  begin
    dm_prinserver.PrintOpdCurrentSummaryForm(CompanyCode, GHN, VisitNo, VisitDate, AssignNo, AssignDate, print_dep,
      cb_preview.Checked{True}, {False}MainFrm.bb_option.Down);
  end;
end;

end.
