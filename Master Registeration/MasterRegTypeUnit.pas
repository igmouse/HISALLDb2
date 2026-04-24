unit MasterRegTypeUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxLookAndFeelPainters, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, cxButtons, ExtCtrls,
  DBClient, commonkhs, MConnect, SConnect, cxDBLookupComboBox, Grids,
  DBGrids, Menus, siComp, cxLookAndFeels, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator;

type
  TMasterTypeFrame = class(TFrame)
    Panel1: TPanel;
    fb_save: TcxButton;
    fb_undolastchange: TcxButton;
    fb_undo: TcxButton;
    fb_del: TcxButton;
    fg_master: TcxGrid;
    fg_masterDBTableView1: TcxGridDBTableView;
    fg_masterLevel1: TcxGridLevel;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cds_datachange: TClientDataSet;
    cds_prov: TClientDataSet;
    ds_prov: TDataSource;
    fg_masterDBTableView1DBProv: TcxGridDBColumn;
    fg_masterDBTableView1DBProv_cd: TcxGridDBColumn;
    fg_masterLevel2: TcxGridLevel;
    fg_masterDBTableView2: TcxGridDBTableView;
    fg_masterLevel3: TcxGridLevel;
    fg_masterDBTableView3: TcxGridDBTableView;
    fg_masterLevel4: TcxGridLevel;
    fg_masterDBTableView4: TcxGridDBTableView;
    fg_masterDBTableView2DBPB_CTRY_CD: TcxGridDBColumn;
    fg_masterDBTableView2DBPB_CTRY_DES: TcxGridDBColumn;
    ds_ctry: TDataSource;
    cds_ctry: TClientDataSet;
    cds: TClientDataSet;
    ds: TDataSource;
    cds_ampr: TClientDataSet;
    ds_ampr: TDataSource;
    cds_dist: TClientDataSet;
    ds_dist: TDataSource;
    fg_masterDBTableView3DBColumn3: TcxGridDBColumn;
    fg_masterDBTableView3DBColumn4: TcxGridDBColumn;
    fg_masterDBTableView4DBColumn1: TcxGridDBColumn;
    fg_masterDBTableView4DBColumn2: TcxGridDBColumn;
    fg_masterDBTableView3DBColumn1: TcxGridDBColumn;
    siLang1: TsiLang;
    Label1: TLabel;
    Label2: TLabel;
    procedure fb_undolastchangeClick(Sender: TObject);
    procedure fb_undoClick(Sender: TObject);
    procedure fb_delClick(Sender: TObject);
    procedure fb_saveClick(Sender: TObject);
    procedure cdsBeforePost(DataSet: TDataSet);
    procedure dsUpdateData(Sender: TObject);
    procedure fg_masterActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure cds_distAfterInsert(DataSet: TDataSet);
    procedure cds_amprAfterInsert(DataSet: TDataSet);
    procedure cds_provAfterInsert(DataSet: TDataSet);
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
  public
    { Public declarations }
    OpenSTS: boolean;
    procedure CommandExec(socket_conn: TSocketConnection);
  end;

implementation

uses
  dmRegUnit, dmMasterUnit;

{$R *.dfm}

procedure TMasterTypeFrame.DoSave;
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

procedure TMasterTypeFrame.fb_undolastchangeClick(Sender: TObject);
begin
  cds.UndoLastChange(true);
  ds_UpdateData(nil);
end;

procedure TMasterTypeFrame.fb_undoClick(Sender: TObject);
begin
  cds.CancelUpdates;
  ds_UpdateData(nil);
end;

procedure TMasterTypeFrame.fb_delClick(Sender: TObject);
begin
  if cds_prov.RecNo>0 then
    cds_prov.Delete;
end;

procedure TMasterTypeFrame.fb_saveClick(Sender: TObject);
begin
  table := 'pbm_ctry';
  key   := 'pb_rec_no';
  cds :=  cds_ctry;
  DoSave;
  table := 'pbm_prov';
  cds :=  cds_prov;
  DoSave;
  table := 'pbm_ampr';
  cds :=  cds_ampr;
  DoSave;
  table := 'pbm_dist';
  cds :=  cds_dist;
  DoSave;
  messagedlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
end;

procedure TMasterTypeFrame.cds_BeforePost(DataSet: TDataSet);
begin
end;

procedure TMasterTypeFrame.CommandExec(socket_conn: TSocketConnection);
begin
  Key := 'pb_rec_no';
  Table := 'pbm_prov';
  cds_datachange.RemoteServer := socket_conn;
  cds_ctry.RemoteServer := socket_conn;
  cds_prov.RemoteServer := socket_conn;
  cds_ampr.RemoteServer := socket_conn;
  cds_dist.RemoteServer := socket_conn;
  cds_ctry.CommandText := 'select * from pbm_ctry order by pb_rec_no';
  cds_prov.CommandText := 'select * from pbm_prov order by pb_rec_no';
  cds_ampr.CommandText := 'select * from pbm_ampr order by pb_rec_no';
  cds_dist.CommandText := 'select * from pbm_dist order by pb_rec_no';
  cds_ctry.Open;
  cds_prov.Open;
  cds_ampr.Open;
  cds_dist.Open;
  cds := cds_ctry;
  ds_UpdateData(nil);
  OpenSTS := true; 
end;

procedure TMasterTypeFrame.ds_UpdateData(Sender: TObject);
begin
end;

procedure TMasterTypeFrame.cdsBeforePost(DataSet: TDataSet);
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
              case DataSet.Tag of
                1: begin  //cds_ctry

                   end;
                2: begin  //cds_prov
                     DataSet.FieldByName('PB_CTRY_CD').AsString := cds_ctry.fieldbyname('PB_CTRY_CD').AsString;
                   end;
                3: begin  //cds_ampr
                     DataSet.FieldByName('PB_CTRY_CD').AsString := cds_ctry.fieldbyname('PB_CTRY_CD').AsString;
                     DataSet.FieldByName('PB_PROV_CD').AsString := cds_prov.fieldbyname('PB_PROV_CD').AsString;
                   end;
                4: begin  //cds_dist
                     DataSet.FieldByName('PB_CTRY_CD').AsString := cds_ctry.fieldbyname('PB_CTRY_CD').AsString;
                     DataSet.FieldByName('PB_PROV_CD').AsString := cds_prov.fieldbyname('PB_PROV_CD').AsString;
                     DataSet.FieldByName('PB_AMPR_CD').AsString := cds_ampr.fieldbyname('PB_AMPR_CD').AsString;
                   end;      
              end; 
              DataSet.fieldbyname('PB_USER_CREATE').AsString  := user.pb_user_cd;
              //DataSet.fieldbyname('PB_REC_NO').asinteger  := 1;
            end;
  end;
end;

procedure TMasterTypeFrame.dsUpdateData(Sender: TObject);
begin
  fb_save.Enabled := cds.Modified=true;
  if not cds.Active then
    exit;
  fb_del.Enabled := cds.RecNo>-1;
end;

procedure TMasterTypeFrame.fg_masterActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  try
    case ALevel.Tag of
      1: begin

         end;
      2: begin
           if tab>ALevel.Tag then
             exit;
           cds_prov.Filtered := false;
           cds_prov.Filter := 'pb_ctry_cd='+QtdStr(cds_ctry.Fieldbyname('pb_ctry_cd').AsString, '');
           cds_prov.Filtered := true;
         end;
      3: begin
           if tab>ALevel.Tag then
             exit;
           cds_ampr.Filtered := false;
           cds_ampr.Filter := 'pb_ctry_cd='+QtdStr(cds_ctry.Fieldbyname('pb_ctry_cd').AsString, ' and pb_prov_cd=')+QtdStr(cds_prov.Fieldbyname('pb_prov_cd').AsString, '');
           cds_ampr.Filtered := true;
         end;
      4: begin
           if tab>ALevel.Tag then
             exit;
           cds_dist.Filtered := false;
           cds_dist.Filter := 'pb_ctry_cd='+QtdStr(cds_ctry.Fieldbyname('pb_ctry_cd').AsString, ' and pb_prov_cd=')+QtdStr(cds_prov.Fieldbyname('pb_prov_cd').AsString, ' and pb_ampr_cd=')+QtdStr(cds_ampr.Fieldbyname('pb_ampr_cd').AsString, '');
           cds_dist.Filtered := true;
         end;
    end;
  finally
    Tab := ALevel.Tag;
  end;
end;

procedure TMasterTypeFrame.cds_distAfterInsert(DataSet: TDataSet);
begin
  //DataSet.FieldByName('PB_REC_NO').AsInteger := 1;
  DataSet.FieldByName('PB_CTRY_CD').AsString := cds_ctry.fieldbyname('PB_CTRY_CD').AsString;
  DataSet.FieldByName('PB_PROV_CD').AsString := cds_prov.fieldbyname('PB_PROV_CD').AsString;
  DataSet.FieldByName('PB_AMPR_CD').AsString := cds_ampr.fieldbyname('PB_AMPR_CD').AsString;
end;

procedure TMasterTypeFrame.cds_amprAfterInsert(DataSet: TDataSet);
begin
  //DataSet.FieldByName('PB_REC_NO').AsInteger := 1;
  DataSet.FieldByName('PB_CTRY_CD').AsString := cds_ctry.fieldbyname('PB_CTRY_CD').AsString;
  DataSet.FieldByName('PB_PROV_CD').AsString := cds_prov.fieldbyname('PB_PROV_CD').AsString;
end;

procedure TMasterTypeFrame.cds_provAfterInsert(DataSet: TDataSet);
begin
  //DataSet.FieldByName('PB_REC_NO').AsInteger := 1;
  DataSet.FieldByName('PB_CTRY_CD').AsString := cds_ctry.fieldbyname('PB_CTRY_CD').AsString;
end;

end.
