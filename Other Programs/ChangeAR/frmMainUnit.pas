unit frmMainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, StdCtrls, cxContainer,
  cxTextEdit, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxMaskEdit, cxDropDownEdit, Menus, cxLookAndFeelPainters, cxButtons,
  cxButtonEdit, HisComboBox, DBClient, MConnect, SConnect, IniFiles, commonkhs,
  cxLookAndFeels;

type
  TfrmChangeAR = class(TForm)
    g_searchDBTableView1: TcxGridDBTableView;
    g_searchLevel1: TcxGridLevel;
    g_search: TcxGrid;
    e_doc_no: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    cb_type: TcxComboBox;
    b_search: TcxButton;
    b_edit: TcxButton;
    b_save: TcxButton;
    e_doc_no1: TcxTextEdit;
    Label3: TLabel;
    e_ar: TcxTextEdit;
    Label4: TLabel;
    g_searchDBTableView1Column1: TcxGridDBColumn;
    cds_search: TClientDataSet;
    SC: TSocketConnection;
    cds_update: TClientDataSet;
    cds_ar: TClientDataSet;
    Label5: TLabel;
    e_op_hn: TcxTextEdit;
    Label6: TLabel;
    hbe_hospital: THisButtonEdit;
    e_hos: TcxTextEdit;
    cds_hospital: TClientDataSet;
    g_searchDBTableView1Column2: TcxGridDBColumn;
    g_searchDBTableView1Column3: TcxGridDBColumn;
    g_searchDBTableView1Column4: TcxGridDBColumn;
    g_searchDBTableView1Column5: TcxGridDBColumn;
    g_searchDBTableView1Column6: TcxGridDBColumn;
    ds_search: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    g_searchDBTableView1Column7: TcxGridDBColumn;
    ds_hospital: TDataSource;
    ds_ar: TDataSource;
    hbe_ar: THisButtonEdit;
    e_ptname: TcxTextEdit;
    g_searchDBTableView1Column8: TcxGridDBColumn;
    b_cancel: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure b_searchClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cds_searchAfterScroll(DataSet: TDataSet);
    procedure b_editClick(Sender: TObject);
    procedure e_op_hnKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure b_saveClick(Sender: TObject);
    procedure b_cancelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmChangeAR: TfrmChangeAR;

implementation

{$R *.dfm}

procedure TfrmChangeAR.FormCreate(Sender: TObject);
var
  F: TIniFile;
begin
  Path := ExtractFilePath(ParamStr(0));
  F := TIniFile.Create(path + 'KHSConfig.ini');
  SC.Host := F.ReadString('SERVER-REG', 'Server', '127.0.0.1');
  SC.ServerName := F.ReadString('SERVER-REG', 'ServerName', 'AppFinOPDHybitLoadBalanceBDEServIII7.Data');
  SC.Open;
  cds_hospital.CommandText := 'select pb_cmp_id, pb_cmp_cd, pb_cmp_des from pbm_cmp order by pb_cmp_id';
  cds_hospital.Open;
  cds_ar.CommandText := 'select code, name1 from bcar order by name1';
  cds_ar.Open;
  hbe_hospital.Text := '1';
end;

procedure TfrmChangeAR.b_searchClick(Sender: TObject);
var
  s: string;
begin
  case cb_type.ItemIndex of
    0: s := '001';
    1: s := '002';
    2: s := '003';
  end;
  cds_search.Close;
  cds_search.CommandText := 'select * from v_changear where pb_cmp_cd='''+hbe_hospital.Text+''' and fn_doc_type='''+s+''' and fn_doc_no='''+e_doc_no.Text+'''';
  cds_search.Open;
end;

procedure TfrmChangeAR.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  cds_hospital.Close;
  cds_ar.Close;
end;

procedure TfrmChangeAR.cds_searchAfterScroll(DataSet: TDataSet);
begin
  e_op_hn.Text := cds_search.FieldByName('op_hn_local').AsString;
  e_ptname.Text := cds_search.FieldByName('pt_name').AsString;
  e_doc_no1.Text := cds_search.FieldByName('fn_doc_no').AsString;
  hbe_ar.Text := cds_search.FieldByName('AR_CD').AsString;
  hbe_ar.ExitControl;
end;

procedure TfrmChangeAR.b_editClick(Sender: TObject);
begin
  //e_doc_no1.Enabled := true;
  hbe_ar.Enabled := true;
  b_edit.Enabled := false;
  b_save.Enabled := true;
  b_cancel.Enabled := true;
end;

procedure TfrmChangeAR.e_op_hnKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(handle, key, Shift);
end;

procedure TfrmChangeAR.b_saveClick(Sender: TObject);
begin
  cds_update.CommandText := 'update fnt_recept_head set ar_cd='''+hbe_ar.Text+
    ''' where pb_cmp_cd='''+cds_search.FieldByName('pb_cmp_cd').AsString+''' and op_hn='''+
    cds_search.FieldByName('op_hn').AsString+''' and op_asgn_date='''+
    FormatDateTime('yyyy-mm-dd 00:00:00', cds_search.FieldByName('op_asgn_date').AsDateTime)+''' and op_asgn_no='+
    cds_search.FieldByName('op_asgn_no').AsString;
  cds_update.Execute;
  //e_doc_no1.Enabled := false;
  hbe_ar.Enabled := false;
  b_edit.Enabled := true;
  b_save.Enabled := false;
  b_cancel.Enabled := false;
end;

procedure TfrmChangeAR.b_cancelClick(Sender: TObject);
begin
  //e_doc_no1.Enabled := false;
  b_cancel.Enabled := false;
  hbe_ar.Enabled := false;
  b_edit.Enabled := true;
  b_save.Enabled := false;
  e_op_hn.Text := cds_search.FieldByName('op_hn_local').AsString;
  e_ptname.Text := cds_search.FieldByName('pt_name').AsString;
  e_doc_no1.Text := cds_search.FieldByName('fn_doc_no').AsString;
  hbe_ar.Text := cds_search.FieldByName('AR_CD').AsString;
  hbe_ar.ExitControl;
end;

end.
