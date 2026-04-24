unit SearchHNExtraUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxControls, cxContainer, cxEdit, cxTextEdit, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, Menus,
  cxLookAndFeelPainters, cxButtons, commonkhs, cxCheckBox, cxLookAndFeels,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter;

type
  TfrmSearchHNExtra = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    g_searchDBTableView1: TcxGridDBTableView;
    g_searchLevel1: TcxGridLevel;
    g_search: TcxGrid;
    e_hn: TcxTextEdit;
    Label1: TLabel;
    e_name: TcxTextEdit;
    Label2: TLabel;
    cxButton1: TcxButton;
    g_searchDBTableView1Column1: TcxGridDBColumn;
    g_searchDBTableView1Column2: TcxGridDBColumn;
    g_searchDBTableView1Column3: TcxGridDBColumn;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    g_searchDBTableView1Column4: TcxGridDBColumn;
    procedure cxButton1Click(Sender: TObject);
    procedure g_searchDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSearchHNExtra: TfrmSearchHNExtra;

implementation

uses ExtraUnit;

{$R *.dfm}

procedure TfrmSearchHNExtra.cxButton1Click(Sender: TObject);
var
  S1, S2: string;
begin
  if (trim(e_hn.Text)='') and (trim(e_name.Text)='') then
  begin
    frmExtra.cds_search.CommandText := 'select op_hn, op_name from fnm_extra where pb_cmp_cd='''+user.pb_cmp_cd+''' order by op_hn';
    frmExtra.cds_search.Data := frmExtra.cds_search.DataRequest(frmExtra.cds_search.CommandText);
    exit;
  end;

  if (trim(e_hn.Text)<>'') then
  begin
    if (trim(e_hn.Text)='') then
    begin
      e_hn.SetFocus;
      exit;
    end;  
    frmExtra.cds_search.CommandText := 'select op_hn, op_name from fnm_extra where '+
                              'op_hn='+QtdStr(e_hn.Text, ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' order by op_hn');
    frmExtra.cds_search.Data := frmExtra.cds_search.DataRequest(frmExtra.cds_search.CommandText);
  end
  else
  begin
    if (trim(e_name.Text)='') then
    begin
      if trim(e_name.Text)='' then
        e_name.SetFocus;
      exit;
    end;

    frmExtra.cds_search.CommandText := 'select op_hn, op_name from fnm_extra where op_name like '+
                              QtdStr('%'+e_name.Text+'%', ' ')+
                              ' and pb_cmp_cd='''+user.pb_cmp_cd+''' order by op_hn';
    frmExtra.cds_search.Data := frmExtra.cds_search.DataRequest(frmExtra.cds_search.CommandText);
  end;
end;

procedure TfrmSearchHNExtra.g_searchDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  ModalResult := id_ok;
end;

end.
