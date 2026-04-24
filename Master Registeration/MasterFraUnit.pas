unit MasterFraUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxLookAndFeelPainters, StdCtrls,
  cxButtons, ExtCtrls, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, DBClient, commonkhs, MConnect, SConnect, Menus,
  siComp, cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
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
  TMasterTypeFra = class(TFrame)
    g_master: TcxGrid;
    g_masterDBTableView1: TcxGridDBTableView;
    g_masterLevel1: TcxGridLevel;
    Panel1: TPanel;
    b_save: TcxButton;
    b_undolastchange: TcxButton;
    b_undo: TcxButton;
    b_del: TcxButton;
    b_insert: TcxButton;
    cds: TClientDataSet;
    ds: TDataSource;
    cds_datachange: TClientDataSet;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    siLang1: TsiLang;
    Label1: TLabel; 
    Label2: TLabel;
    procedure b_saveClick(Sender: TObject);
    procedure b_insertClick(Sender: TObject);
    procedure b_delClick(Sender: TObject);
    procedure b_undoClick(Sender: TObject);
    procedure b_undolastchangeClick(Sender: TObject);
    procedure dsDataChange(Sender: TObject; Field: TField);
    procedure dsUpdateData(Sender: TObject);
    procedure cdsBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    ATable, AKey: string;
    procedure DoSave(cds: TClientDataSet); virtual;
  end;

implementation

uses dmMasterUnit;
{$R *.dfm}

{ TMasterFra }

procedure TMasterTypeFra.DoSave(cds: TClientDataSet);
var
  Delta: TClientDataSet;
  i, WF: integer;
  str, str1: string;
begin
  if cds.State<>dsBrowse then
    cds.Post;
  if cds.ChangeCount<=0 then
    exit;
  Delta := TClientDataSet.Create(self);
  cds_datachange.RemoteServer := cds.RemoteServer;
  cds_datachange.ProviderName := cds.ProviderName;
  try
    cds.DisableControls;
    Delta.Data := cds.Delta;
    Delta.First;
    while not Delta.Eof do
    begin
      case Delta.UpdateStatus of
        usUnmodified :
              begin
                WF := Delta.fieldbyname(Akey).AsInteger;
                delta.Next;
                str := 'update '+ATable+' set ';
                for i:=0 to Delta.FieldCount-1 do
                begin
                  str := str + SQLUpdate(Delta.Fields[i]);
                end;
                Str := AQtdStr(str);
                str := str + ' where '+akey+'='+inttostr(WF);
                cds_datachange.CommandText := str;
                cds_datachange.Execute;
              end;
        usInserted :
              begin
                str := 'insert into '+aTable+' (';
                str1 := '';
                for i:=0 to Delta.FieldCount-2 do
                begin
                  if uppercase(Delta.Fields[i].FieldName)<>uppercase(aKey) then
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
                if uppercase(atable)<>'FNM_PAY' then
                  str := 'delete from '+aTable+' where '+akey+'='+inttostr(Delta.fieldbyname(akey).AsInteger);
                //else
                  //str := 'update '+aTable+' set fn_pay_sts=''CANCEL'' where '+akey+'='+QtdStr(Delta.fieldbyname(akey).AsInteger, '');
                //str := 'update from '+aTable+' where '+akey+'='+inttostr(Delta.fieldbyname(akey).AsInteger);
                cds_datachange.CommandText := str;
                cds_datachange.Execute;
              end;
      end;
      delta.Next;
    end;
  finally
    cds.EnableControls;
    Delta.free;
    cds.close;
    cds.Open;
    dsUpdateData(nil);
  end;
end;

procedure TMasterTypeFra.b_saveClick(Sender: TObject);
var
  formxl : string;
begin
  formxl := self.ClassName;
  if dm_master.Authorized(user.pb_cmp_cd, formxl, 'b_save', User.pb_user_cd) then
  begin
    DoSave(cds);
    messagedlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
  end
  else
  begin
    messagedlg('ไม่มีสิทธิ์', mtInformation, [mbOK], 0);
  end;
//  DoSave(cds);
//  messagedlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
end;

procedure TMasterTypeFra.b_insertClick(Sender: TObject);
begin
  if cds.Active then
  begin
    cds.Append;
    g_master.SetFocus;
  end;  
end;

procedure TMasterTypeFra.b_delClick(Sender: TObject);
begin
  if cds.Active then
    if not cds.IsEmpty then
      cds.Delete;
end;

procedure TMasterTypeFra.b_undoClick(Sender: TObject);
begin
  cds.CancelUpdates;
  dsUpdateData(nil);
end;

procedure TMasterTypeFra.b_undolastchangeClick(Sender: TObject);
begin
  cds.UndoLastChange(true);
  dsUpdateData(nil);
end;

procedure TMasterTypeFra.dsDataChange(Sender: TObject; Field: TField);
begin
  b_save.Enabled := cds.ChangeCount>0;
end;

procedure TMasterTypeFra.dsUpdateData(Sender: TObject);
begin
  b_save.Enabled := cds.ChangeCount>0;
end;

procedure TMasterTypeFra.cdsBeforePost(DataSet: TDataSet);
begin
  case DataSet.State of
    dsEdit: begin
              if uppercase(atable)='BCAR' then
                exit;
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
              if uppercase(atable)='BCAR' then
                exit;

              DataSet.fieldbyname('PB_USER_CREATE').AsString  := user.pb_user_cd;

              if uppercase(atable)='FNM_PAY' then
              begin
                DataSet.fieldbyname('FN_PAY_STS').AsString  := 'COMPLETE';
              //DataSet.fieldbyname('PB_REC_NO').asinteger  := 1;

                if DataSet.fieldbyname('FN_PAY_DESENG').AsString = '' then
                  DataSet.fieldbyname('FN_PAY_DESENG').AsString := '';
              end;
            end;
  end;
end;

end.
