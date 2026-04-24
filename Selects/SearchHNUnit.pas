unit SearchHNUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxPC, cxLookAndFeels, Menus,
  cxLookAndFeelPainters, StdCtrls, cxButtons, cxContainer, cxTextEdit,
  ActnList, DBClient, CommonKHS, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  cxNavigator;

type
  TfrmSearchHN = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    g_head: TcxGrid;
    g_headDBTableView1: TcxGridDBTableView;
    g_headLevel1: TcxGridLevel;
    Label1: TLabel;
    e_hn_local: TcxTextEdit;
    b_searchhn: TcxButton;
    Label2: TLabel;
    e_name: TcxTextEdit;
    e_sname: TcxTextEdit;
    g_headDBTableView1Column1: TcxGridDBColumn;
    g_headDBTableView1Column2: TcxGridDBColumn;
    al_client: TActionList;
    at_searchhn: TAction;
    cds_searchhn: TClientDataSet;
    ds_searchhn: TDataSource;
    at_ok: TAction;
    cxButton1: TcxButton;
    procedure at_searchhnExecute(Sender: TObject);
    procedure e_hn_localKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure at_okExecute(Sender: TObject);
    procedure g_headDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    FLHN: string;
    procedure GetLHN(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    property LHN: string read FLHN write GetLHN; 
  end;

var
  frmSearchHN: TfrmSearchHN;

procedure SearchHNExec(var op_hn_local, ptname: string);

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure SearchHNExec(var op_hn_local, ptname: string);
begin
  frmSearchHN := TfrmSearchHN.Create(application);
  try
    if frmSearchHN.ShowModal=id_ok then
    begin
      op_hn_local := frmSearchHN.cds_searchhn.FieldByName('op_hn_local').AsString;
      ptname := frmSearchHN.cds_searchhn.FieldByName('ptname').AsString;
     // frmSearchHN.
    end;
  finally
    FreeAndNil(frmSearchHN);
  end;  
end;

procedure TfrmSearchHN.at_searchhnExecute(Sender: TObject);
var
  S: string;
begin
  S := 'select distinct c.op_hn_local, (b.PB_PFX_DES||'' ''||b.op_name||'' ''||b.OP_SNAME) as ptname '+
         'from FNT_DEPOSIT_H a '+
         'left join opm_pt b on(b.op_hn=a.op_hn) '+
         'left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd) ';
  try
    if trim(e_hn_local.Text)<>'' then
    begin
      S := S + 'where c.op_hn_local='+QtdStr(e_hn_local.Text, ' ');
      exit;
    end;
    if (trim(e_name.Text)<>'') or (trim(e_sname.Text)<>'') then
    begin
      S := S + 'where b.op_name like '+QtdStr(e_name.Text+'%', ' b.op_sname like ')+
           QtdStr(e_sname.Text+'%', ' ');
    end;
  finally
    S := S+'order by c.op_hn_local';
    cds_searchhn.CommandText := S;
    cds_searchhn.Data := cds_searchhn.DataRequest(S);

  end;
end;

procedure TfrmSearchHN.GetLHN(const Value: string);
begin
  FLHN := Value;
end;

procedure TfrmSearchHN.e_hn_localKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //
  NextKeyEnter(handle, key, shift);
end;

procedure TfrmSearchHN.at_okExecute(Sender: TObject);
begin
  if not cds_searchhn.Active then
    exit;
  if cds_searchhn.IsEmpty then
    exit;
  ModalResult := id_ok;
end;

procedure TfrmSearchHN.g_headDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  at_okExecute(nil);
end;

end.
