unit SearchUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBClient, MConnect, SConnect, dbcgrids, StdCtrls, DBCtrls,
  Mask, ExtCtrls, RzPanel, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, cxDBData, dxStatusBar, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxPC, cxContainer, cxTextEdit,
  Menus, cxLookAndFeelPainters, cxButtons, commonkhs, cxMaskEdit,
  cxDropDownEdit, cxCalendar;

type
  TfrmSeach = class(TForm)
    g_mainsearchDBTableView1: TcxGridDBTableView;
    g_mainsearchLevel1: TcxGridLevel;
    g_mainsearch: TcxGrid;
    dxStatusBar1: TdxStatusBar;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    e_op_hn_local: TcxTextEdit;
    Label1: TLabel;
    e_name: TcxTextEdit;
    Label2: TLabel;
    e_sname: TcxTextEdit;
    Label3: TLabel;
    e_id_cd: TcxTextEdit;
    b_seach: TcxButton;
    b_clear: TcxButton;
    g_mainsearchDBTableView1Column1: TcxGridDBColumn;
    g_mainsearchDBTableView1Column2: TcxGridDBColumn;
    g_mainsearchDBTableView1Column3: TcxGridDBColumn;
    g_mainsearchDBTableView1Column4: TcxGridDBColumn;
    cds_search: TClientDataSet;
    ds_search: TDataSource;
    de_op_vt_date: TcxDateEdit;
    Label4: TLabel;
    g_mainsearchDBTableView1Column5: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxButton1: TcxButton;
    b_cancel: TcxButton;
    procedure e_op_hn_localKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure b_seachClick(Sender: TObject);
    procedure cxTabSheet1Show(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSeach: TfrmSeach;

implementation

uses ReferUnit;

{$R *.dfm}

procedure TfrmSeach.e_op_hn_localKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift) then
      begin
        case key of
          VK_RETURN: begin
                       sendmessage(handle, WM_NEXTDLGCTL, 0, 0);
                     end;
        end;
      end
      else if (ssCtrl in Shift) then
      begin
        case key of
          VK_RETURN: begin
                       b_seachClick(nil);
                     end;
          VK_DELETE: begin
                       e_op_hn_local.Text := '';
                       e_name.Text := '';
                       e_sname.Text := '';
                       e_id_cd.Text := '';
                     end;            
        end;
      end;
end;

procedure TfrmSeach.FormCreate(Sender: TObject);
begin
  //
  cds_search.RemoteServer := FrmRefer.cds_datatimeserver.RemoteServer;
  de_op_vt_date.Date := FrmRefer.cds_datatimeserver.DataRequest('');
end;

procedure TfrmSeach.b_seachClick(Sender: TObject);
var
  s: string;
begin
  if trim(de_op_vt_date.Text)<>'' then
  begin
    s := 'select * from v_refer_search where op_vt_date='+QtdBDMY_WO_TIME(de_op_vt_date.Date, ' and pb_cmp_cd=''')+user.pb_cmp_cd+'''';
    if trim(e_op_hn_local.Text)<>'' then
    begin
      s := s+'and op_hn_local='+QtdStr(e_op_hn_local.Text,' ');
    end;  
    if trim(e_name.Text)<>'' then
    begin
      s := s+'and op_name like '+QtdStr(trim(e_name.Text)+'%',' ');
      if trim(e_sname.Text)<>'' then
      begin
        s := s+'and op_sname like '+QtdStr(trim(e_sname.Text)+'%',' ');
      end;
    end;
    if trim(e_id_cd.Text)<>'' then
    begin
      s := s+'and OP_ID_NO='+QtdStr(e_id_cd.Text,' ');
    end;
    cds_search.Close;
    cds_search.CommandText := s;
    cds_search.Open;
    if cds_search.IsEmpty then
      MessageDlg('ไม่มีข้อมูล', mtWarning, [mbOK], 0)
    else
      dxStatusBar1.Panels[0].Text := FormatFloat('Record Count:  #,##0', cds_search.RecordCount);
  end
  else
  begin
    MessageDlg('กรุณาคีย์วันที่ก่อน', mtError, [mbOK], 0);
  end;
end;

procedure TfrmSeach.cxTabSheet1Show(Sender: TObject);
begin
  e_op_hn_local.SetFocus;
end;

end.
