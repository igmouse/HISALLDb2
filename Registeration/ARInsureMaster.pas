unit ARInsureMaster;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ExtCtrls, cxContainer, StdCtrls,
  cxTextEdit, cxMaskEdit, cxButtonEdit, HisComboBox, Menus, DBClient, cxButtons,
  cxDropDownEdit, MConnect, SConnect, ComCtrls, dxCore, cxDateUtils, cxCalendar;

type
  TFrmARInsureMaster = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    Label33: TLabel;
    e_old_search: TcxButton;
    e_ar_cd: THisButtonEdit;
    e_ar_des: TcxTextEdit;
    cds_insure999: TClientDataSet;
    ds_insure999: TDataSource;
    b_save: TcxButton;
    cds: TClientDataSet;
    ds: TDataSource;
    cds_datachange: TClientDataSet;
    b_insert: TcxButton;
    Label1: TLabel;
    e_insure_cd: THisButtonEdit;
    cxTextEdit1: TcxTextEdit;
    start_date: TcxMaskEdit;
    e_start: TcxDateEdit;
    e_end: TcxDateEdit;
    end_date: TcxMaskEdit;
    Label2: TLabel;
    Label3: TLabel;
    cdschk: TClientDataSet;
    procedure FormShow(Sender: TObject);
    procedure e_old_searchClick(Sender: TObject);
    procedure e_insure_cdEnter(Sender: TObject);
    procedure cds_insure999BeforePost(DataSet: TDataSet);
    procedure b_saveClick(Sender: TObject);
    procedure dsDataChange(Sender: TObject; Field: TField);
    procedure dsUpdateData(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure b_insertClick(Sender: TObject);
    procedure start_dateExit(Sender: TObject);
    procedure start_dateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure end_dateExit(Sender: TObject);
    procedure end_dateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure HisButtonEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure e_birthPropertiesChange(Sender: TObject);
    procedure cxDateEdit1PropertiesChange(Sender: TObject);
    procedure cxGrid1DBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxGrid1DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    S: string;

    conn: TSocketConnection;
    Ower: TComponent;
    Table, Key: string;
    Tab: integer;

    procedure search(arcode: string);
    procedure DoSave;
    procedure ds_UpdateData(Sender: TObject);
    function DoIns: boolean;

    { Private declarations }
  public
    sCode: string;
    procedure DoRefresh;
    { Public declarations }
  end;

var
  FrmARInsureMaster: TFrmARInsureMaster;

implementation

{$R *.dfm}

uses dmMasterUnit, CommonKHS, PasswordUnit, OldPTReferUnit;

procedure TFrmARInsureMaster.DoRefresh;
begin
  S := 'select ar_cd,ar_insur_cd as INSUR_CODE, ar_insur_des, ar_start_date, ar_end_date '
      +'from bcar_insure '
      +'order by ar_end_date asc ';
  dm_master.GetLookup(S , XMLPath+'cds_insure.xml', dm_master.cds_insure);
end;

function TFrmARInsureMaster.DoIns: boolean;
begin
   result := false;
   S := 'Select count(*)no FROM BCAR_INSURE WHERE AR_CD='''+e_ar_cd.Text+''' and  AR_INSUR_CD = '''+e_insure_cd.text+'''  ';
   cdschk.Data := cdschk.DataRequest(s);
   if  cdschk.Fieldbyname('no').Value> 0 then
   begin
     showmessage('รหัสบริษัทซ้ำ !');
     exit;
   end;

   s:='insert into BCAR_INSURE (AR_CD,AR_INSUR_CD,AR_INSUR_DES'
   +',AR_START_DATE,AR_END_DATE'
   +',PB_USER_CREATE,PB_USER_LAST)'
   +'values ('''+e_ar_cd.Text+''','''+e_insure_cd.Text+''','''+cxTextEdit1.Text+''' '
   +','+QtdBDMY_WO_TIME(e_start.Date)+''+QtdBDMY_WO_TIME(e_end.Date)+' '
   +''''+frmLogin.e_user.Text+''','''+frmLogin.e_user.Text+''')';
  try
  cds_datachange.CommandText := s;
  cds_datachange.Execute;
  result := true;
  except
    result := false;
  end;

end;

procedure TFrmARInsureMaster.DoSave;
var
  Delta: TClientDataSet;
  i, WF: integer;
  str, str1: string;
begin
//  if cds.Modified then
  if cds_insure999.State<>dsBrowse then
    cds_insure999.Post;
  if cds_insure999.ChangeCount<=0 then
    exit;
  begin
    Delta := TClientDataSet.Create(Ower);
    //DataSource1.DataSet :=Delta;
    try
      Delta.Data := cds_insure999.Delta;
      Delta.First;
      while not Delta.Eof do
      begin
        case Delta.UpdateStatus of
          usUnmodified :
                begin
                  WF := Delta.fieldbyname(key).AsInteger;
                  delta.Next;
                  str := 'update BCAR_INSURE set ';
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
                  str := 'insert into BCAR_INSURE (';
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
//          usDeleted :
//                begin
//                  str := 'delete from '+Table+' where '+key+'='+inttostr(Delta.fieldbyname(key).AsInteger);
//                  cds_datachange.CommandText := str;
//                  cds_datachange.Execute;
//                end;
        end;
        delta.Next;
      end;
    finally
      Delta.free;
      cds_insure999.close;
      search(e_ar_cd.Text);
      ds_UpdateData(nil);
    end;
  end;
end;

procedure TFrmARInsureMaster.dsDataChange(Sender: TObject; Field: TField);
begin
  b_save.Enabled := cds_insure999.ChangeCount>0;
end;

procedure TFrmARInsureMaster.dsUpdateData(Sender: TObject);
begin
  b_save.Enabled := cds_insure999.Modified = true;
end;

procedure TFrmARInsureMaster.ds_UpdateData(Sender: TObject);
begin
end;

procedure TFrmARInsureMaster.search(arcode: string);
begin
  S := 'Select * FROM BCAR_INSURE WHERE AR_CD='''+arcode+''' ';
  cds_insure999.Data := cds_insure999.DataRequest(S);
end;

procedure TFrmARInsureMaster.b_insertClick(Sender: TObject);
begin
  Panel2.Visible := true;
  e_insure_cd.Text := '';
  e_insure_cd.ExitControl;
  start_date.Clear;
  end_date.Clear;
//  e_start.Date := now;
//  e_end.Date := now;
//  cds_insure999.Insert;
end;

procedure TFrmARInsureMaster.b_saveClick(Sender: TObject);
begin
  if Panel2.Visible = true then
  begin
    e_start.Text := start_date.text;
    e_end.Text := end_date.Text;
    try
      if DoIns = false then
        exit;

      Panel2.Visible := False;
      search(e_ar_cd.Text);
      messagedlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
    except
      messagedlg('error', mtError, [mbOK], 0);
    end;
  end
  else
  begin
    DoSave;
    messagedlg('บันทึกเรียบร้อยแล้ว', mtInformation, [mbOK], 0);
  end;
end;

procedure TFrmARInsureMaster.cds_insure999BeforePost(DataSet: TDataSet);
begin
  case cds_insure999.State of
    dsEdit: begin
              if trim(cds_insure999.fieldbyname('PB_USER_LAST').AsString)<>'' then
              begin
                cds_insure999.fieldbyname('PB_USER_LAST').AsString := cds_insure999.fieldbyname('PB_USER_CREATE').AsString;
                cds_insure999.fieldbyname('PB_USER_NOW').AsString  := user.pb_user_cd;
              end
              else
              begin
                cds_insure999.fieldbyname('PB_USER_LAST').AsString := cds_insure999.fieldbyname('PB_USER_NOW').AsString;
                cds_insure999.fieldbyname('PB_USER_NOW').AsString  := user.pb_user_cd;
              end;
            end;
    dsInsert:
            begin
              cds_insure999.fieldbyname('PB_USER_CREATE').AsString  := user.pb_user_cd;
              cds_insure999.fieldbyname('PB_REC_NO').asinteger  := 1;
            end;
  end;  //cds_insure999.Edit;

end;

procedure TFrmARInsureMaster.cxDateEdit1PropertiesChange(Sender: TObject);
begin
  end_date.Text := e_end.Text;
  if end_date.CanFocus then
    end_date.SetFocus;
end;

procedure TFrmARInsureMaster.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  close;
  ModalResult := mrok;
end;

procedure TFrmARInsureMaster.cxGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Sdate, Endate: tdatetime;
begin
  if StrToDate(FormatDateTime('dd/mm/yyyy',AViewInfo.GridRecord.Values[2])) = 0 then
    exit;

  Sdate := StrToDate(FormatDateTime('dd/mm/yyyy',AViewInfo.GridRecord.Values[2]));
  endate := StrToDate(FormatDateTime('dd/mm/yyyy',AViewInfo.GridRecord.Values[3]));

  if (endate < dm_master.GetDateTime) then
    begin
      ACanvas.Font.Color :=  clRed;
    end;

    ACanvas.Canvas.FillRect(AViewInfo.Bounds);

end;

procedure TFrmARInsureMaster.end_dateExit(Sender: TObject);
var
  d, m, y: word;
  dd: TDatetime;
  x: char;
  xx: string;
  i: integer;
begin
  if trim(end_date.Text)<>'' then
  begin
    i := 1;
    X := end_date.Text[i];
    xx := '';
    while x<>'/' do
    begin
      xx := xx + x;
      inc(i);
      X := end_date.Text[i];
    end;
    d := strtoint(xx);
    inc(i);
    X := end_date.Text[i];
    xx := '';
    while x<>'/' do
    begin
      xx := xx + x;
      inc(i);
      X := end_date.Text[i];
    end;
    m := strtoint(xx);
    inc(i);
    X := end_date.Text[i];
    xx := '';
    while i<>Length(end_date.Text)+1 do
    begin
      xx := xx + x;
      inc(i);
      X := end_date.Text[i];
    end;
    y := strtoint(xx);
    y := y-543;
    DD := EncodeDate(y, m, d);
//    mm_ages.Text := Ages(DD, dm_master.GetDateTime, cb_select_ages.ItemIndex = 1);
  end;
//  e_birth.Text := me_date.Text;

end;

procedure TFrmARInsureMaster.end_dateKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(FrmARInsureMaster.Handle, Key, Shift);
  if Sender is TcxComboBox then
  begin

  end;
end;

procedure TFrmARInsureMaster.e_birthPropertiesChange(Sender: TObject);
begin
  start_date.Text := e_start.Text;
  if start_date.CanFocus then
    start_date.SetFocus;
end;

procedure TFrmARInsureMaster.e_insure_cdEnter(Sender: TObject);
begin
//  e_ar_cd.HISProperties.CommandDef := 'AR_CD=' + QtdStr(sCode, '');
end;

procedure TFrmARInsureMaster.e_old_searchClick(Sender: TObject);
begin
  search(e_ar_cd.Text);
end;

procedure TFrmARInsureMaster.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 if cds_insure999.Modified then
 begin
   Action := caNone;
   ShowMessage('มีการแก้ไขข้อมูล กดบันทึกก่อน');
   exit;
 end;

end;

procedure TFrmARInsureMaster.FormCreate(Sender: TObject);
begin
  key := 'ID';
end;

procedure TFrmARInsureMaster.FormShow(Sender: TObject);
begin
//  e_insure_cd.Text := sCode;
//  e_ar_des.Text := '';
  search(sCode);
//  e_ar_cd.SetFocus;
end;

procedure TFrmARInsureMaster.HisButtonEdit1PropertiesEditValueChanged(
  Sender: TObject);
begin
  start_date.SetFocus;
end;

procedure TFrmARInsureMaster.start_dateExit(Sender: TObject);
var
  d, m, y: word;
  dd: TDatetime;
  x: char;
  xx: string;
  i: integer;
begin
  if trim(start_date.Text)<>'' then
  begin
    i := 1;
    X := start_date.Text[i];
    xx := '';
    while x<>'/' do
    begin
      xx := xx + x;
      inc(i);
      X := start_date.Text[i];
    end;
    d := strtoint(xx);
    inc(i);
    X := start_date.Text[i];
    xx := '';
    while x<>'/' do
    begin
      xx := xx + x;
      inc(i);
      X := start_date.Text[i];
    end;
    m := strtoint(xx);
    inc(i);
    X := start_date.Text[i];
    xx := '';
    while i<>Length(start_date.Text)+1 do
    begin
      xx := xx + x;
      inc(i);
      X := start_date.Text[i];
    end;
    y := strtoint(xx);
    y := y-543;
    DD := EncodeDate(y, m, d);
//    mm_ages.Text := Ages(DD, dm_master.GetDateTime, cb_select_ages.ItemIndex = 1);
  end;
//  e_birth.Text := me_date.Text;

end;

procedure TFrmARInsureMaster.start_dateKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(FrmARInsureMaster.Handle, Key, Shift);
  if Sender is TcxComboBox then
  begin

  end;
end;

end.
