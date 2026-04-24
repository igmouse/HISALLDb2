unit SHNExtraAccUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxPC, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxContainer, cxTextEdit, StdCtrls, Menus,
  cxButtons, DBClient;

type
  TfrmSerachExtra = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    e_op_hn: TcxTextEdit;
    Label7: TLabel;
    Label1: TLabel;
    e_op_name: TcxTextEdit;
    Label2: TLabel;
    e_op_sname: TcxTextEdit;
    b_search: TcxButton;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cds_search: TClientDataSet;
    ds_search: TDataSource;
    b_close: TcxButton;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    b_ok: TcxButton;
    procedure b_searchClick(Sender: TObject);
    procedure e_op_hnKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxGrid1DBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure b_okClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSerachExtra: TfrmSerachExtra;

implementation

uses dmMasterUnit, commonkhs;

{$R *.dfm}

procedure TfrmSerachExtra.b_searchClick(Sender: TObject);
var
  s: string;
begin
  if (trim(e_op_hn.Text)='') and ((trim(e_op_name.Text)='') and (trim(e_op_sname.Text)='')) then
  begin
    e_op_hn.SetFocus;
    exit;
  end;

  s := 'select op_hn, op_hn_local, op_name, op_sname, ptname from search_old_hn_mtc3 where '
    +'pb_cmp_cd='''+user.pb_cmp_cd+''' ';
  if trim(e_op_hn.Text)<>'' then
  begin
    s := s+'and op_hn_local like '+QtdStr(e_op_hn.Text+'%', ' ');
  end
  else
  begin
    if trim(e_op_name.Text)<>'' then
    begin
      s := s+'and op_name like '+QtdStr(e_op_name.Text+'%', ' ');
    end;

    if trim(e_op_sname.Text)<>'' then
    begin
      s := s+'and op_sname like '+QtdStr(e_op_sname.Text+'%', ' ');
    end;
  end;

  cds_search.Close;
  cds_search.CommandText := s;
  cds_search.Open;
end;

procedure TfrmSerachExtra.e_op_hnKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  NextKeyEnter(handle, Key, Shift);  
end;

procedure TfrmSerachExtra.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  ModalResult := ID_OK;
end;

procedure TfrmSerachExtra.b_okClick(Sender: TObject);
begin
  if cds_search.Active then
  begin
    MessageDlg('ไม่มี HN', mtWarning, [mbOK], 0);
    exit;
  end;
  if cds_search.RecordCount=-1 then
  begin
    MessageDlg('ไม่มี HN', mtWarning, [mbOK], 0);
    exit;
  end;

  ModalResult := ID_OK;
end;

end.
