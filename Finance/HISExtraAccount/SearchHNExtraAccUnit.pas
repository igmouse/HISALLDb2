unit SearchHNExtraAccUnit;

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
  dxSkinscxPCPainter, cxRadioGroup, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver;

type
  TfrmSearchHNExtraAcc = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    g_searchDBTableView1: TcxGridDBTableView;
    g_searchLevel1: TcxGridLevel;
    g_search: TcxGrid;
    e_hn_local: TcxTextEdit;
    Label1: TLabel;
    e_name: TcxTextEdit;
    Label2: TLabel;
    cxButton1: TcxButton;
    g_searchDBTableView1Column1: TcxGridDBColumn;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    rb_nohn: TcxRadioButton;
    rb_hn: TcxRadioButton;
    g_searchDBTableView1Column2: TcxGridDBColumn;
    procedure cxButton1Click(Sender: TObject);
    procedure g_searchDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure e_hn_localKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure e_nameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSearchHNExtraAcc: TfrmSearchHNExtraAcc;

implementation

uses frmExtraAccountUnit;

{$R *.dfm}

procedure TfrmSearchHNExtraAcc.cxButton1Click(Sender: TObject);
var
  S1, S2: string;
  INOUT: string;
begin
  if rb_hn.Checked then
    INOUT := 'I'
  else
    INOUT := 'O';
  if (trim(e_hn_local.Text)='') and (trim(e_name.Text)='') then
  begin
    frmExtraAcc.cds_search.Close;
    //frmExtraAcc.cds_search.CommandText := 'select op_hn, op_name from fnm_extraacc where pb_cmp_cd='''+user.pb_cmp_cd+''' order by op_hn';
    {frmExtraAcc.cds_search.CommandText := 'select * from FNM_EXTRAACC '+
    'where pb_cmp_cd='''+user.pb_cmp_cd+''' and PB_INOUT='''+INOUT+''' order by op_hn';}
    frmExtraAcc.cds_search.CommandText := 'select * from FNM_EXTRAACC a left join opm_pt_local b'+
      'where pb_cmp_cd='''+user.pb_cmp_cd+''' and PB_INOUT='''+INOUT+''' order by op_hn';
    frmExtraAcc.cds_search.Open;
    exit;
  end;

  if (trim(e_hn_local.Text)<>'') then
  begin
    if (trim(e_hn_local.Text)='') then
    begin
      e_hn_local.SetFocus;
      exit;
    end;
    frmExtraAcc.cds_search.Close;
    {frmExtraAcc.cds_search.CommandText := 'select * from v_extraacc where '+
                              'op_hn='+QtdStr(e_hn.Text, ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' order by op_vt_date, op_hn');}
    frmExtraAcc.cds_search.CommandText := 'select * from FNM_EXTRAACC where '+
                              'op_hn_local='+QtdStr(e_hn_local.Text, ' and pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, ' ')+' and PB_INOUT='''+INOUT+''' order by op_hn';                          
    frmExtraAcc.cds_search.open;
  end
  else
  begin
    if (trim(e_name.Text)='') then
    begin
      if trim(e_name.Text)='' then
        e_name.SetFocus;
      exit;
    end;

    frmExtraAcc.cds_search.Close;
    frmExtraAcc.cds_search.CommandText := 'select * from FNM_EXTRAACC where op_name like '+
                              QtdStr('%'+e_name.Text+'%', ' ')+
                              ' and pb_cmp_cd='''+user.pb_cmp_cd+''' and PB_INOUT='''+INOUT+''' order by op_hn';
    frmExtraAcc.cds_search.Open;
  end;
end;

procedure TfrmSearchHNExtraAcc.g_searchDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  ModalResult := id_ok;
end;

procedure TfrmSearchHNExtraAcc.e_hn_localKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key=VK_RETURN then
    e_name.SetFocus;
end;

procedure TfrmSearchHNExtraAcc.e_nameKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if key=VK_RETURN then
    cxButton1Click(nil);
end;

end.
