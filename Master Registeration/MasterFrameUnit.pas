unit MasterFrameUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxLookAndFeelPainters, StdCtrls,
  cxButtons, ExtCtrls, cxGridLevel, cxClasses, cxControls, commonkhs, DBClient,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, MConnect, SConnect, Grids, DBGrids, Menus,
  siComp, cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxNavigator;

type
  TMasterFrame = class(TFrame)
    fg_masterDBTableView1: TcxGridDBTableView;
    fg_masterLevel1: TcxGridLevel;
    fg_master: TcxGrid;
    Panel1: TPanel;
    fb_save: TcxButton;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cds_datachange: TClientDataSet;
    fb_undolastchange: TcxButton;
    fb_undo: TcxButton;
    fb_del: TcxButton;
    b_insert: TcxButton;
    siLang1: TsiLang;
    procedure fb_insertClick(Sender: TObject);
    procedure fb_editClick(Sender: TObject);
    procedure fb_saveClick(Sender: TObject);
    procedure fb_undolastchangeClick(Sender: TObject);
    procedure fb_undoClick(Sender: TObject);
    procedure fb_delClick(Sender: TObject);
    procedure b_insertClick(Sender: TObject);
  private
    { Private declarations }
    procedure DoSave;
  public
    { Public declarations }
    cds: TClientDataSet;
    ds : TDataSource;
    conn: TSocketConnection;
    Ower: TComponent;
    Table, Key: string;
    //Delta: TClientDataSet;
    procedure cds_cdsBeforePost(DataSet: TDataSet);
    procedure ds_UpdateData(Sender: TObject);
    procedure ds_DataChange(Sender: TObject; Field: TField);
  end;

function GetMasterFrame(self: TComponent; socket_conn: TSocketConnection; SQLCommand, DefColumn, ATable, AKey, ShowColumn: string): TMasterFrame;

implementation

uses
  dmMasterUnit;

{$R *.dfm}


{function GetCtryFrame(self: TComponent; socket_conn: TSocketConnection; SQLCommand, DefColumn, ATable, AKey, ShowColumn: string;cds_ctry: TClientDataSet): TMasterFrame;
var
  MF: TMasterFrame;
  LS, SH: TStringList;
  i: integer;
  C: TcxGridDBColumn;
begin
  MF := TMasterFrame.Create(self);
  try
     with MF do
     begin
       cds := TClientDataSet.Create(MF);
       ds := TDataSource.Create(MF);
       ds.DataSet := cds;
       ds.OnUpdateData := MF.ds_UpdateData;
       ds_UpdateData(nil);
       conn := socket_conn;
       Ower := self;
       Table := ATable;
       Key := AKey;
       cds.RemoteServer := socket_conn;
       cds.ProviderName := 'dsp_cmd';
       cds.CommandText := SQLCommand;
       cds.Open;
       fg_masterDBTableView1.ClearItems;
       fg_masterDBTableView1.DataController.DataSource := ds;
       cds.BeforePost := cds_cdsBeforePost;
       try
         LS := TStringList.Create;
         LS.Delimiter := ';';
         LS.DelimitedText := DefColumn;
         SH := TStringList.Create;
         SH.Delimiter := ';';
         SH.DelimitedText := ShowColumn;
         for i := 0 to LS.Count-1 do
         begin
           C := fg_masterDBTableView1.CreateColumn;
           C.DataBinding.FieldName := LS[i];
           C.Caption := SH[i];
         end;
       finally
         LS.Free;
         SH.Free;
       end;
     end;
  finally
    result := MF;
  end;
end;}


function GetMasterFrame(self: TComponent; socket_conn: TSocketConnection; SQLCommand, DefColumn, ATable, AKey, ShowColumn: string): TMasterFrame;
var
  MF: TMasterFrame;
  LS, SH: TStringList;
  i: integer;
  C: TcxGridDBColumn;
begin
  MF := TMasterFrame.Create(self);
  try
     with MF do
     begin
       cds := TClientDataSet.Create(MF);
       ds := TDataSource.Create(MF);
       ds.DataSet := cds;
       ds.OnUpdateData := MF.ds_UpdateData;
       ds.OnDataChange := MF.ds_DataChange;
       ds_UpdateData(nil);
       conn := socket_conn;
       Ower := self;
       Table := ATable;
       Key := AKey;
       cds.RemoteServer := socket_conn;
       cds.ProviderName := 'dsp_cmd';
       cds.CommandText := SQLCommand;
       cds.Open;
       fg_masterDBTableView1.ClearItems;
       fg_masterDBTableView1.DataController.DataSource := ds;
       cds.BeforePost := cds_cdsBeforePost;
       try
         LS := TStringList.Create;
         LS.Delimiter := ';';
         LS.DelimitedText := DefColumn;
         SH := TStringList.Create;
         SH.Delimiter := ';';
         SH.DelimitedText := ShowColumn;
         for i := 0 to LS.Count-1 do
         begin
           C := fg_masterDBTableView1.CreateColumn;
           C.DataBinding.FieldName := LS[i];
           C.Caption := SH[i];
         end;
       finally
         LS.Free;
         SH.Free;
       end;
     end;
  finally
    result := MF;
  end;
end;

procedure TMasterFrame.fb_insertClick(Sender: TObject);
begin
  cds.Append;
  fg_masterDBTableView1.OptionsData.Appending := true;
  fg_masterDBTableView1.OptionsData.CancelOnExit := false;
  fg_masterDBTableView1.OptionsData.Deleting := false;
  fg_masterDBTableView1.OptionsData.DeletingConfirmation := false;
  fg_masterDBTableView1.OptionsData.Editing := true;
  fg_masterDBTableView1.OptionsData.Inserting := true;
end;

procedure TMasterFrame.fb_editClick(Sender: TObject);
begin
  cds.Edit;
  fg_masterDBTableView1.OptionsData.Appending := false;
  fg_masterDBTableView1.OptionsData.CancelOnExit := false;
  fg_masterDBTableView1.OptionsData.Deleting := false;
  fg_masterDBTableView1.OptionsData.DeletingConfirmation := false;
  fg_masterDBTableView1.OptionsData.Editing := true;
  fg_masterDBTableView1.OptionsData.Inserting := false;
end;

procedure TMasterFrame.DoSave;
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
                    //if uppercase(Delta.Fields[i].FieldName)<>'FN_PAY_SYS' then
                      if uppercase(Delta.Fields[i].FieldName)<>uppercase(Key) then
                      begin
                        str := str + Delta.Fields[i].FieldName+',';
                        str1 := str1 + QtdStr(Delta.Fields[i]);
                      end
                    //else
                    //begin
                    //  str := str + Delta.Fields[i].FieldName+',';
                    //  str1 := str1 + QtdStr('COMPLETE');
                    //end;
                  end;
                  str := str + Delta.Fields[i].FieldName+') values (';
                  str := str + str1 + QtdStr(Delta.Fields[i], ')');
                  cds_datachange.CommandText := str;
                  cds_datachange.Execute;
                end;
          usDeleted :
                begin
                  if uppercase(table)<>'FNM_PAY' then
                    str := 'delete from '+Table+' where '+key+'='+inttostr(Delta.fieldbyname(key).AsInteger)
                  else
                    str := 'update '+Table+' set fn_pay_sts=''CANCEL'' where '+key+'='+QtdStr(Delta.fieldbyname(key).AsInteger, '');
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

procedure TMasterFrame.fb_saveClick(Sender: TObject);
begin
  DoSave;
  messagedlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
end;

procedure TMasterFrame.cds_cdsBeforePost(DataSet: TDataSet);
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
              if uppercase(table)='FNM_PAY' then
                DataSet.fieldbyname('FN_PAY_STS').AsString  := 'COMPLETE';
              DataSet.fieldbyname('PB_REC_NO').asinteger  := 1;
            end;
  end;
end;

procedure TMasterFrame.ds_UpdateData(Sender: TObject);
begin
  //fb_save.Enabled := cds.Modified=true;
  fb_save.Enabled := cds.ChangeCount>0;
  if not cds.Active then
    exit;
  fb_del.Enabled := cds.RecNo>-1;
  //fb_undolastchange.Enabled := cds.Modified;
  //cxButton1.Enabled := cds.Modified;
end;

procedure TMasterFrame.fb_undolastchangeClick(Sender: TObject);
begin
  cds.UndoLastChange(true);
  ds_UpdateData(nil);
end;

procedure TMasterFrame.fb_undoClick(Sender: TObject);
begin
  cds.CancelUpdates;  
  ds_UpdateData(nil);
end;

procedure TMasterFrame.fb_delClick(Sender: TObject);
begin
  if cds.RecNo>0 then
    cds.Delete;
end;

procedure TMasterFrame.b_insertClick(Sender: TObject);
begin
  cds.Append;
end;

procedure TMasterFrame.ds_DataChange(Sender: TObject; Field: TField);
begin
  fb_save.Enabled := cds.ChangeCount>0;
end;

end.
