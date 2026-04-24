unit MasterTypeUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, MasterUnit, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, Menus,
  cxLookAndFeelPainters, StdCtrls, cxButtons, ExtCtrls, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxPC, cxContainer, cxTextEdit,
  ActnList, DBClient, cxDBEdit, cxLookAndFeels, commonkhs, siComp;

type
  TfraMasterType = class(TfraMaster)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    cds_MasterType: TClientDataSet;
    ds_MasterType: TDataSource;
    edb_cd: TcxDBTextEdit;
    edb_description: TcxDBTextEdit;
    g_masterDBTableView1Column1: TcxGridDBColumn;
    g_masterDBTableView1Column2: TcxGridDBColumn;
    g_masterDBTableView1Column3: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    Label3: TLabel;
    edb_description_eng: TcxDBTextEdit;
    siLang1: TsiLang;
    procedure at_addExecute(Sender: TObject);
    procedure at_editExecute(Sender: TObject);
    procedure b_deleteClick(Sender: TObject);
    procedure at_postExecute(Sender: TObject);
    procedure at_saveExecute(Sender: TObject);
    procedure cds_MasterTypeBeforePost(DataSet: TDataSet);
    procedure at_cancelExecute(Sender: TObject);
    procedure cds_MasterTypeAfterScroll(DataSet: TDataSet);
    procedure edb_cdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edb_description_engKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure init;
    procedure Selected;
    procedure SaveXML;
    procedure DoSave(cds: TClientDataSet; Table, key, DeleteSts: string);    
  end;


var
  fraMasterType: TfraMasterType;

implementation

uses DMMarketingUnit;

{$R *.dfm}

procedure TfraMasterType.at_addExecute(Sender: TObject);
begin
  EnableControl(Panel1, 1);
  cds_MasterType.Insert;
  edb_cd.SetFocus;
  inherited;
end;

procedure TfraMasterType.at_editExecute(Sender: TObject);
begin
  EnableControl(Panel1, 1);
  cds_MasterType.Edit;
  edb_cd.SetFocus;
  inherited;
end;

procedure TfraMasterType.b_deleteClick(Sender: TObject);
begin
  cds_MasterType.Delete;
  inherited;
  at_save.Enabled := cds_MasterType.ChangeCount>0;
end;

procedure TfraMasterType.at_postExecute(Sender: TObject);
begin
  cds_MasterType.Post;
  DisableControl(Panel1, 1);  
  inherited;
  at_save.Enabled := cds_MasterType.ChangeCount>0;
  b_insert.SetFocus;
end;

procedure TfraMasterType.at_saveExecute(Sender: TObject);
begin
  DoSave(cds_MasterType, 'mkm_type', 'mk_rec_no', 'mk_sts');
  Selected;
  dm_marketing.cds_mastertype.CloneCursor(cds_MasterType, true);
  DisableControl(Panel1, 1);
  inherited;
end;

procedure TfraMasterType.init;
begin

end;

procedure TfraMasterType.Selected;
begin
  cds_MasterType.CommandText := 'select * from mkm_type where mk_sts=''D'' order by mk_type_cd';
  cds_MasterType.Data := cds_MasterType.DataRequest(cds_MasterType.CommandText);
end;

procedure TfraMasterType.DoSave(cds: TClientDataSet; Table, key, DeleteSts: string);
var
  Delta, cds_datachange: TClientDataSet;
  i, WF: integer;
  str, str1: string;
begin

  if cds.State<>dsBrowse then
    cds.Post;
  if cds.ChangeCount<=0 then
    exit;
  cds_datachange := TClientDataSet.Create(application);
  cds_datachange.RemoteServer := cds.RemoteServer;
  cds_datachange.ProviderName := 'dsp_cmd';
  Delta := TClientDataSet.Create(Application);
  try
    Delta.Data := cds.Delta;
    Delta.First;
    while not Delta.Eof do
    begin
      case Delta.UpdateStatus of
        usUnmodified :
              begin
                WF := Delta.fieldbyname(key).AsInteger;
                delta.Next;
                str := 'update '+Table+' set ';
                for i:=0 to Delta.FieldCount-1 do
                begin
                  str := str + SQLUpdate(Delta.Fields[i]);
                end;
                Str := AQtdStr(str);
                str := str + ' where '+key+'='+inttostr(WF);
                cds_datachange.CommandText := str;
                cds_datachange.Execute;
              end;
        usInserted :
              begin
                str := 'insert into '+Table+' (';
                str1 := '';
                for i:=0 to Delta.FieldCount-2 do
                begin
                  if uppercase(Delta.Fields[i].FieldName)<>uppercase(Key) then
                  begin
                    str := str + Delta.Fields[i].FieldName+',';
                    str1 := str1 + QtdStr(Delta.Fields[i]);
                  end
                end;
                str := str + Delta.Fields[i].FieldName+') values (';
                str := str + str1 + QtdStr(Delta.Fields[i], ')');
                cds_datachange.CommandText := str;
                cds_datachange.Execute;
              end;
        usDeleted :
              begin                
                str := 'update '+Table+' set '+DeleteSts+'=''C'' where '+key+'='+QtdStr(Delta.fieldbyname(key).AsInteger, '');
                cds_datachange.CommandText := str;
                cds_datachange.Execute;
              end;
      end;
      delta.Next;
    end;
  finally
    Delta.free;
    cds_datachange.free;
  end;

end;

procedure TfraMasterType.cds_MasterTypeBeforePost(DataSet: TDataSet);
begin
  inherited;
  case DataSet.State of
    dsEdit: begin
              if trim(DataSet.fieldbyname('PB_USER_LAST').AsString)<>'' then
              begin
                DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_CREATE').AsString;
                DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user;              
              end
              else
              begin
                DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_NOW').AsString;
                DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user;
              end;
            end;
    dsInsert:
            begin
              DataSet.fieldbyname('PB_USER_CREATE').AsString  := user.pb_user;
              DataSet.fieldbyname('MK_STS').AsString  := 'D';
              //DataSet.fieldbyname('MK_REC_NO').asinteger  := 1;
            end;
  end;

end;

procedure TfraMasterType.at_cancelExecute(Sender: TObject);
begin
  cds_MasterType.Cancel;
  inherited;
  at_save.Enabled := cds_MasterType.ChangeCount>0;
end;

procedure TfraMasterType.cds_MasterTypeAfterScroll(DataSet: TDataSet);
begin
  inherited;
  at_delete.Enabled := cds_MasterType.RecordCount>0;
end;

procedure TfraMasterType.edb_cdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  NextKeyEnter(FForm.Handle, Key, Shift);
end;

procedure TfraMasterType.edb_description_engKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key=vk_return then
    b_post.SetFocus;
end;

procedure TfraMasterType.SaveXML;
begin

end;

end.
