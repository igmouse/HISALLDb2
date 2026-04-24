unit frameAuthenUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  DB, cxDBData, ExtCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxContainer, ComCtrls, dxCore, cxDateUtils, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, Menus, StdCtrls, cxButtons, dmMasterUnit, DBClient,
  cxLabel, cxDBLabel, CommonKHS;

type
  TFrameAuthor = class(TFrame)
    gtv: TcxGridDBTableView;
    g_authenLevel1: TcxGridLevel;
    g_authen: TcxGrid;
    Panel1: TPanel;
    tv_hn: TcxGridDBColumn;
    tv_ptname: TcxGridDBColumn;
    tv_vt_date: TcxGridDBColumn;
    tv_vt_no: TcxGridDBColumn;
    tv_ref_hcode: TcxGridDBColumn;
    tv_ref_code: TcxGridDBColumn;
    tv_author: TcxGridDBColumn;
    Panel2: TPanel;
    de_search: TcxDateEdit;
    b_search: TcxButton;
    cds_search: TClientDataSet;
    ds_search: TDataSource;
    cds_update: TClientDataSet;
    cxDBLabel1: TcxDBLabel;
    cxLabel1: TcxLabel;
    cxDBLabel2: TcxDBLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxDBLabel3: TcxDBLabel;
    cxDBLabel4: TcxDBLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    e_hcode: TcxTextEdit;
    cxLabel6: TcxLabel;
    e_code: TcxTextEdit;
    cxLabel7: TcxLabel;
    e_author: TcxTextEdit;
    b_save: TcxButton;
    tv_id: TcxGridDBColumn;
    procedure b_searchClick(Sender: TObject);
    procedure cds_searchAfterScroll(DataSet: TDataSet);
    procedure b_saveClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    hcode: string;
    code: string;
    authori: string;
    procedure Author(d: TDateTime);
    procedure Save;
    procedure Init;
  end;

implementation

{$R *.dfm}

procedure TFrameAuthor.Author(d: TDateTime);
var
  s: string;
begin
  s := 'SELECT * FROM v_search_date WHERE pb_cmp_cd='''+user.pb_cmp_cd+''' AND op_vt_date='+QtdBDMY_WO_TIME(d, '');
  cds_search.Close;
  cds_search.CommandText := s;
  cds_search.Open;
end;

procedure TFrameAuthor.b_saveClick(Sender: TObject);
begin
  Save;
end;

procedure TFrameAuthor.b_searchClick(Sender: TObject);
begin
  Author(de_search.Date);

  //s := 'SELECT * FROM v_search_date WHERE pb_cmp_cd='''+user.pb_cmp_cd+''' AND op_vt_date='2025-03-05'';
end;

procedure TFrameAuthor.cds_searchAfterScroll(DataSet: TDataSet);
begin
  e_hcode.Text := DataSet.FieldByName('REFER_HCODE').AsString;
  e_code.Text := DataSet.FieldByName('REFER_CODE').AsString;
  e_author.Text := DataSet.FieldByName('author').AsString;
  hcode := DataSet.FieldByName('REFER_HCODE').AsString;
  code  := DataSet.FieldByName('REFER_CODE').AsString;
  authori := DataSet.FieldByName('author').AsString;
end;

procedure TFrameAuthor.Init;
begin
  hcode := '';
  code := '';
  authori := '';
end;

procedure TFrameAuthor.Save;
var
  hcode_bool: boolean;
  b: TBytes;
begin
  try
    hcode_bool := false;
    if hcode<>trim(e_hcode.Text) then
    begin
      hcode_bool := true;
    end;
    if code<>trim(e_code.Text) then
    begin
      hcode_bool := true;
    end;
    if hcode_bool then
    begin
      //cds_update.Close;
      cds_update.CommandText := 'update opt_visit set REFER_HCODE='+QtdStr(trim(e_hcode.Text), '')+
        ', REFER_CODE='+QtdStr(trim(e_code.Text), '')+' where pb_cmp_cd='''+
        user.pb_cmp_cd+''' AND op_vt_date='+
        QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date').AsDateTime, ' and op_hn=')+
        QtdStr(cds_search.FieldByName('op_hn').AsString, ' and op_vt_no=')+
        QtdStr(cds_search.FieldByName('op_vt_no').AsInteger, '');
      cds_update.Execute;
    end;
    if (authori<>trim(e_author.Text)) then
    begin
      cds_update.Close;
      cds_update.CommandText := 'select * from opt_visit_uc where pb_cmp_cd='''+
        user.pb_cmp_cd+''' AND op_vt_date='+
        QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date').AsDateTime, ' and op_hn=')+
        QtdStr(cds_search.FieldByName('op_hn').AsString, ' and op_vt_no=')+
        QtdStr(cds_search.FieldByName('op_vt_no').AsInteger, '');
      cds_update.Open;
      if not cds_update.IsEmpty then
      begin
        cds_update.Close;
        cds_update.CommandText := 'update opt_visit_uc set UC_AUTHORIZED='+QtdStr(trim(e_author.Text), '')+' where pb_cmp_cd='''+
          user.pb_cmp_cd+''' AND op_vt_date='+
          QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date').AsDateTime, ' and op_hn=')+
          QtdStr(cds_search.FieldByName('op_hn').AsString, ' and op_vt_no=')+
          QtdStr(cds_search.FieldByName('op_vt_no').AsInteger, '');
        cds_update.Execute;
      end
      else
      begin
        cds_update.Close;
        cds_update.CommandText := 'insert into opt_visit_uc (pb_cmp_cd, op_hn, op_vt_date, op_vt_no, UC_AUTHORIZED)values('''+
          user.pb_cmp_cd+''', ' +
          QtdStr(cds_search.FieldByName('op_hn').AsString, ', ')+
          QtdBDMY_WO_TIME(cds_search.FieldByName('op_vt_date').AsDateTime, ', ')+
          QtdStr(cds_search.FieldByName('op_vt_no').AsInteger, ', ')+
          QtdStr(trim(e_author.Text), ' )');
        cds_update.Execute;
      end;
    end;
    b := cds_search.Bookmark;
    Author(de_search.Date);
  finally
    cds_search.GotoBookmark(b);
  end;
end;

end.
