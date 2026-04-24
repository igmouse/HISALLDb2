unit MasterARUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxLookAndFeelPainters, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, cxButtons, ExtCtrls,
  DBClient, commonkhs, MConnect, SConnect, cxDBLookupComboBox, Grids,
  DBGrids, Menus, siComp, cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxNavigator;

type
  TMasterARFrame = class(TFrame)
    Panel1: TPanel;
    fb_save: TcxButton;
    fb_undolastchange: TcxButton;
    fb_undo: TcxButton;
    fb_del: TcxButton;
    fg_master: TcxGrid;
    fg_masterLevel1: TcxGridLevel;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cds_datachange: TClientDataSet;
    cds_prov: TClientDataSet;
    ds_prov: TDataSource;
    ds_ctry: TDataSource;
    cds_ctry: TClientDataSet;
    cds: TClientDataSet;
    ds: TDataSource;
    cds_ampr: TClientDataSet;
    ds_ampr: TDataSource;
    cds_dist: TClientDataSet;
    ds_dist: TDataSource;
    fg_masterDBTableView1: TcxGridDBTableView;
    fg_masterDBTableView1DBColumn1: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn2: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn3: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn4: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn5: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn6: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn7: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn8: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn9: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn10: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn11: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn12: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn13: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn14: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn15: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn16: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn17: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn18: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn19: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn20: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn21: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn22: TcxGridDBColumn;
    fg_masterDBTableView1DBColumn23: TcxGridDBColumn;
    b_insert: TcxButton;
    siLang1: TsiLang;
    procedure fb_undolastchangeClick(Sender: TObject);
    procedure fb_undoClick(Sender: TObject);
    procedure fb_delClick(Sender: TObject);
    procedure fb_saveClick(Sender: TObject);
    procedure cdsBeforePost(DataSet: TDataSet);
    procedure dsUpdateData(Sender: TObject);
    procedure b_insertClick(Sender: TObject);
    procedure dsDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
    //cds: TClientDataSet;
    //ds : TDataSource;
    conn: TSocketConnection;
    Ower: TComponent;
    Table, Key: string;
    Tab: integer;
    procedure DoSave;
    procedure cds_BeforePost(DataSet: TDataSet);
    procedure ds_UpdateData(Sender: TObject);
    procedure ds_DataChange(Sender: TObject; Field: TField);
  public
    { Public declarations }
  end;

function GetCompanyFrame(self: TComponent): TMasterARFrame;

implementation

uses
  dmRegUnit, dmMasterUnit;

{$R *.dfm}

procedure TMasterARFrame.DoSave;
var
  Delta: TClientDataSet;
  i, WF: integer;
  str, str1: string;
begin
//  if cds.Modified then
  if cds.State<>dsBrowse then
    cds.Post;
  if cds.ChangeCount<=0 then
    exit;   
  begin
    Delta := TClientDataSet.Create(Ower);
    //DataSource1.DataSet :=Delta;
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
                    end;
                  end;
                  str := str + Delta.Fields[i].FieldName+') values (';
                  str := str + str1 + QtdStr(Delta.Fields[i], ')');
                  cds_datachange.CommandText := str;
                  cds_datachange.Execute;
                end;
          usDeleted :
                begin
                  str := 'delete from '+Table+' where '+key+'='+inttostr(Delta.fieldbyname(key).AsInteger);
                  cds_datachange.CommandText := str;
                  cds_datachange.Execute;
                end;
        end;
        delta.Next;
      end;
    finally    
      Delta.free;
      cds.close;
      cds.Open;
      ds_UpdateData(nil);
    end;
  end;
end;

procedure TMasterARFrame.fb_undolastchangeClick(Sender: TObject);
begin
  cds.UndoLastChange(true);
  ds_UpdateData(nil);
end;

procedure TMasterARFrame.fb_undoClick(Sender: TObject);
begin
  cds.CancelUpdates;
  ds_UpdateData(nil);
end;

procedure TMasterARFrame.fb_delClick(Sender: TObject);
begin
  if cds.RecNo>0 then
    cds.Delete;
end;

procedure TMasterARFrame.fb_saveClick(Sender: TObject);
begin
  DoSave;
  messagedlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
end;

procedure TMasterARFrame.cds_BeforePost(DataSet: TDataSet);
begin
end;

function GetCompanyFrame(self: TComponent): TMasterARFrame;
var
  MF: TMasterARFrame;
begin
  MF := TMasterARFrame.Create(self);
  try
     with MF do
     begin
       Key := 'pb_rec_no';
       Table := 'AR';
       //cds_ctry.CommandText := 'select * from pbm_ctry order by pb_rec_no';
       //cds_prov.CommandText := 'select * from pbm_prov order by pb_rec_no';
       //cds_ampr.CommandText := 'select * from pbm_ampr order by pb_rec_no';
       //cds_dist.CommandText := 'select * from pbm_dist order by pb_rec_no';
       //cds_ctry.Open;
       //cds_prov.Open;
       //cds_ampr.Open;
       //cds_dist.Open;
       cds.CommandText := 'select * from bcar order by pb_rec_no';
       cds.Open;
       //ds.OnDataChange := ds_DataChange;
       ds_UpdateData(nil)
     end;
  finally
    result := MF;
  end;
end;

procedure TMasterARFrame.ds_UpdateData(Sender: TObject);
begin
end;

procedure TMasterARFrame.cdsBeforePost(DataSet: TDataSet);
begin
  case DataSet.State of
    dsEdit: begin
              if trim(DataSet.fieldbyname('PB_USER_LAST').AsString)<>'' then
              begin
                DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_CREATE').AsString;
                DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user_cd;
              end
              else
              begin
                DataSet.fieldbyname('PB_USER_LAST').AsString := DataSet.fieldbyname('PB_USER_NOW').AsString;
                DataSet.fieldbyname('PB_USER_NOW').AsString  := user.pb_user_cd;
              end;
            end;
    dsInsert:
            begin
              DataSet.fieldbyname('PB_USER_CREATE').AsString  := user.pb_user_cd;
              DataSet.fieldbyname('PB_REC_NO').asinteger  := 1;
            end;
  end;
end;

procedure TMasterARFrame.dsUpdateData(Sender: TObject);
begin
  fb_save.Enabled := cds.Modified=true;
  if not cds.Active then
    exit;
  fb_del.Enabled := cds.RecNo>-1;
end;

procedure TMasterARFrame.b_insertClick(Sender: TObject);
begin
  cds.Append;
end;

procedure TMasterARFrame.ds_DataChange(Sender: TObject; Field: TField);
begin
end;

procedure TMasterARFrame.dsDataChange(Sender: TObject; Field: TField);
begin
  fb_save.Enabled := cds.ChangeCount>0;
end;

end.
