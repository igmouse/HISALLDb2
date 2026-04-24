unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, InvokeRegistry, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, DB, cxDBData, DBClient,
  MemDS, DBAccess, Uni, StdCtrls, ExtCtrls, Provider, UniProvider,
  ODBCUniProvider, DB2UniProvider, dxmdaset, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Rio, SOAPHTTPClient, Gauges, cxGridExportLink;

type
  TFrmMain = class(TForm)
    HTTPRIO1: THTTPRIO;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    dxMemData1: TdxMemData;
    UniConnection1: TUniConnection;
    DB2UniProvider1: TDB2UniProvider;
    Ds1: TDataSource;
    Dsp1: TDataSetProvider;
    Panel1: TPanel;
    Button1: TButton;
    UniQM: TUniQuery;
    UniQ1: TClientDataSet;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    Gauge1: TGauge;
    Button2: TButton;
    SaveDialog1: TSaveDialog;
    UniQMID_NEW: TStringField;
    UniQMID_OLD: TStringField;
    UniQMNAME: TStringField;
    UniQMCHKNAME: TStringField;
    Button3: TButton;
    Label1: TLabel;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    UniQMCHKNAME2: TStringField;
    UniQM2: TUniQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    Dsp2: TDataSetProvider;
    UniWhiteLine: TClientDataSet;
    Ds2: TDataSource;
    UniRedLine: TClientDataSet;
    Ds3: TDataSource;
    Dsp3: TDataSetProvider;
    UniQM3: TUniQuery;
    StringField6: TStringField;
    StringField7: TStringField;
    StringField8: TStringField;
    StringField9: TStringField;
    StringField10: TStringField;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button3Click(Sender: TObject);
    procedure cxGrid1DBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
  private
    TokenPid: string;
    procedure GetToken(FTokenFile: string);
    procedure chkID_Old;
    procedure RedLine;
    procedure WhiteLine;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMain: TFrmMain;

  TxtPid, TxtToken: string;
  DrawCellFalse: boolean;
  Different: integer;

implementation

{$R *.dfm}

uses UCWSTokenP11;

procedure TFrmMain.GetToken(FTokenFile: string);
var
  TokenFile: String;
  s: TStringList;
  x: string;
begin
  TokenPid := '';
  TokenFile := FTokenFile;
  if FileExists(TokenFile) then
  begin
    s := TStringList.Create;
    try
      s.Loadfromfile(TokenFile);
      x := s.Text;
      x := StringReplace(x, '#', ',', [rfReplaceAll]);
      s.CommaText := x;
      TokenPid := s[0];
      TxtPid := Copy(s[0], 1, length(s[0]) - 3) + 'XXX';
      TxtToken := s[1];
    finally
      s.Free;
    end;
  end
  else
  begin
    ShowMessage('ระบบไม่สามารถใช้งานได้' + sLineBreak +
        'ไม่พบไฟล์ nhso_token.txt ที่  Path: c:\NHSOAuthen\');
//    Application.Terminate;
  end;
end;

procedure TFrmMain.WhiteLine;
begin

end;

procedure TFrmMain.RedLine;
begin

end;

procedure TFrmMain.chkID_Old;
var
  nhsoD: nhsoDataSetC1;
  SearchCID: String;
begin
  try
//    cxGrid1DBTableView1CustomDrawCell := nil;
//    Different := 0;
    DrawCellFalse := False;
    Gauge1.Progress := 0;
    Gauge1.MaxValue := UniQ1.RecordCount;
    UniQ1.First;
    UniQ1.DisableControls;

//    UniQ1.First;
//    UniWhiteLine.DisableControls;
//
//    UniRedLine.DisableControls;
    while not UniQ1.Eof do
    begin
      SearchCID := '';
    //  SearchCID := StringReplace({TxtSearchCID.Text}'', '-', '', [rfReplaceAll]);
      SearchCID := StringReplace(UniQ1.FieldByName('id_old').AsString, '-', '', [rfReplaceAll]);
                                                   //1102001998870
      try
        nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID(TokenPid,
          TxtToken, SearchCID);
      Except
        raise Exception.Create(
          'Internet อาจมีปัญหา ไม่สามารถตรวจสอบได้ในขณะนี้ กรุณาลองใหม่');
      end;
      // ShowMessage(nhsoD.ws_status);
      if (nhsoD.ws_status = 'NHSO-00003') then
      begin
        ShowMessage('ไม่มีสิทธิเข้าใช้งาน' + #13 +
            'กรุณา Login ใหม่ด้วยโปรแกรมของ สปสช. ');
        exit;
      end
      else
      begin
        UniQ1.Edit;
        UniQ1.FieldByName('chkname2').AsString := nhsoD.title_name+' '+nhsoD.fname+'  '+nhsoD.lname;

        if copy(UniQ1.FieldByName('name').AsString, pos(' ',UniQ1.FieldByName('name').AsString)+1, length(UniQ1.FieldByName('name').AsString))
          <> copy(UniQ1.FieldByName('chkname').AsString, pos(' ',UniQ1.FieldByName('chkname').AsString)+1, length(UniQ1.FieldByName('chkname').AsString)) then
        begin
          UniRedLine.Append;
          UniRedLine.FieldByName('ID_NEW').AsString := UniQ1.FieldByName('ID_NEW').AsString;
          UniRedLine.FieldByName('ID_OLD').AsString := UniQ1.FieldByName('ID_OLD').AsString;
          UniRedLine.FieldByName('NAME').AsString := UniQ1.FieldByName('NAME').AsString;
          UniRedLine.FieldByName('CHKNAME').AsString := UniQ1.FieldByName('CHKNAME').AsString;
          UniRedLine.FieldByName('CHKNAME2').AsString := UniQ1.FieldByName('CHKNAME2').AsString;
          UniRedLine.Post;
        end
        else
        begin
          UniWhiteLine.Append;
          UniWhiteLine.FieldByName('ID_NEW').AsString := UniQ1.FieldByName('ID_NEW').AsString;
          UniWhiteLine.FieldByName('ID_OLD').AsString := UniQ1.FieldByName('ID_OLD').AsString;
          UniWhiteLine.FieldByName('NAME').AsString := UniQ1.FieldByName('NAME').AsString;
          UniWhiteLine.FieldByName('CHKNAME').AsString := UniQ1.FieldByName('CHKNAME').AsString;
          UniWhiteLine.FieldByName('CHKNAME2').AsString := UniQ1.FieldByName('CHKNAME2').AsString;
          UniWhiteLine.Post;
        end;
      end;
      UniQ1.Next;
      Gauge1.Progress := Gauge1.Progress + 1;
      Application.ProcessMessages;
    end;
  finally
    UniQ1.EnableControls;
    UniQ1.First;
//    UniWhiteLine.DisableControls;
//    UniWhiteLine.First;
//    UniRedLine.DisableControls;
//    UniRedLine.First;
    DrawCellFalse := True;
//    Label1.Caption := 'Different : ' +IntToStr(Different)+' ชื่อ';
  end;
end;

procedure TFrmMain.Button1Click(Sender: TObject);
var
  nhsoD: nhsoDataSetC1;
  SearchCID: String;
begin
  try
//    cxGrid1DBTableView1CustomDrawCell := nil;
    Different := 0;
    DrawCellFalse := False;
    Gauge1.Progress := 0;
    Gauge1.MaxValue := UniQ1.RecordCount;
    UniQ1.First;
    UniQ1.DisableControls;
    while not UniQ1.Eof do
    begin
      SearchCID := '';
    //  SearchCID := StringReplace({TxtSearchCID.Text}'', '-', '', [rfReplaceAll]);
      SearchCID := StringReplace(UniQ1.FieldByName('id_new').AsString, '-', '', [rfReplaceAll]);
                                                   //1102001998870
      try
        nhsoD := (HTTPRIO1 as UCWSTokenP1).searchCurrentByPID(TokenPid,
          TxtToken, SearchCID);
      Except
        raise Exception.Create(
          'Internet อาจมีปัญหา ไม่สามารถตรวจสอบได้ในขณะนี้ กรุณาลองใหม่');
      end;
      // ShowMessage(nhsoD.ws_status);
      if (nhsoD.ws_status = 'NHSO-00003') then
      begin
        ShowMessage('ไม่มีสิทธิเข้าใช้งาน' + #13 +
            'กรุณา Login ใหม่ด้วยโปรแกรมของ สปสช. ');
        exit;
      end
      else
      begin
        UniQ1.Edit;
        UniQ1.FieldByName('chkname').AsString := nhsoD.title_name+' '+nhsoD.fname+'  '+nhsoD.lname;

        if copy(UniQ1.FieldByName('name').AsString, pos(' ',UniQ1.FieldByName('name').AsString)+1, length(UniQ1.FieldByName('name').AsString))
          <> copy(UniQ1.FieldByName('chkname').AsString, pos(' ',UniQ1.FieldByName('chkname').AsString)+1, length(UniQ1.FieldByName('chkname').AsString)) then
             Different := Different+1;
        {begin
          Different := Different+1;
          UniRedLine.Append;
          UniRedLine.FieldByName('ID_NEW').AsString := UniQ1.FieldByName('ID_NEW').AsString;
          UniRedLine.FieldByName('ID_OLD').AsString := UniQ1.FieldByName('ID_OLD').AsString;
          UniRedLine.FieldByName('NAME').AsString := UniQ1.FieldByName('NAME').AsString;
          UniRedLine.FieldByName('CHKNAME').AsString := UniQ1.FieldByName('CHKNAME').AsString;
          UniRedLine.FieldByName('CHKNAME2').AsString := UniQ1.FieldByName('CHKNAME2').AsString;
          UniRedLine.Post;
        end
        else
        begin
          UniRedLine.Append;
          UniWhiteLine.FieldByName('ID_NEW').AsString := UniQ1.FieldByName('ID_NEW').AsString;
          UniWhiteLine.FieldByName('ID_OLD').AsString := UniQ1.FieldByName('ID_OLD').AsString;
          UniWhiteLine.FieldByName('NAME').AsString := UniQ1.FieldByName('NAME').AsString;
          UniWhiteLine.FieldByName('CHKNAME').AsString := UniQ1.FieldByName('CHKNAME').AsString;
          UniWhiteLine.FieldByName('CHKNAME2').AsString := UniQ1.FieldByName('CHKNAME2').AsString;
          UniWhiteLine.Post;
        end;}

      end;
      UniQ1.Next;
      Gauge1.Progress := Gauge1.Progress + 1;
      Application.ProcessMessages;
    end;
  finally
    UniQ1.EnableControls;
    UniQ1.First;
    DrawCellFalse := True;
    Label1.Caption := 'Different : ' +IntToStr(Different)+' ชื่อ';
    chkID_Old;
  end;
end;

procedure TFrmMain.Button2Click(Sender: TObject);
begin
  if UniQ1.IsEmpty then
    exit;

  Different := 0;

//  if SaveDialog1.Execute then
//  begin

    ExportGridToXLSX(ExtractFileDir(ParamStr(0))+'\Original', cxGrid1, false, true, true, 'xlsx');
    ExportGridToXLSX(ExtractFileDir(ParamStr(0))+'\WhiteLine', cxGrid2, false, true, true, 'xlsx');
    ExportGridToXLSX(ExtractFileDir(ParamStr(0))+'\RedLine', cxGrid3, false, true, true, 'xlsx');
//    ExportGridToExcel(SaveDialog1.FileName+'.xlsx', cxGrid1);

//    ExportGridToXLSX(SaveDialog1.FileName, cxGrid1, false, true, true, 'xlsx');
//    ExportGridToXLSX(SaveDialog1.FileName, cxGrid2, false, true, true, 'xlsx');
//    ExportGridToXLSX(SaveDialog1.FileName, cxGrid3, false, true, true, 'xlsx');

//    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, false, true, true, 'xls');

    ShowMessage('Export to excel complete');
//  end;
end;

procedure TFrmMain.Button3Click(Sender: TObject);
begin
  if not UniQ1.Active then
    UniQ1.Active := true;

  if not UniWhiteLine.Active then
    UniWhiteLine.Active := true;

  if not UniRedLine.Active then
    UniRedLine.Active := true;

  Different := 0;
end;

procedure TFrmMain.cxGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
 s, s2 : string;
 x, x2 : string;
begin
  if DrawCellFalse = False then
    exit;

  s := upperCase(AViewInfo.GridRecord.DisplayTexts[2]);
  s2 := upperCase(AViewInfo.GridRecord.DisplayTexts[3]);
//  'นาย จักรกฤษณ์  ศรีงาม'
//  'นาย จักรกฤษณ์ ศรีงาม'
//
// if AViewInfo.GridRecord.DisplayTexts[TcxGridDBColumn(FindComponent('name')).Index] <> s2 then
//  begin
//    ACanvas.Canvas.Font.Color := clGreen; // clGradientInactiveCaption;
//  end;

// if trim(AViewInfo.GridRecord.DisplayTexts[2]) <> trim(AViewInfo.GridRecord.DisplayTexts[3]) then
  x  := copy(s, pos(' ',s)+1, length(s));
  x2 := copy(s2, pos(' ',s2)+1, length(s2));

  if copy(s, pos(' ',s)+1, length(s)) <> copy(s2, pos(' ',s2)+1, length(s2)) then
    Begin
    ACanvas.Brush.Color:= clRed;
    ACanvas.Font.Color:= clYellow;
    End;
//    if (trim(AViewInfo.GridRecord.DisplayTexts[16]) <> '')  then
//    Begin
//         ACanvas.Brush.Color := $00B9B9FF;
//    End;
//
// if (trim(AViewInfo.GridRecord.DisplayTexts[12]) = 'G1')
//      or
//      (trim(AViewInfo.GridRecord.DisplayTexts[12]) = 'G2') then
//    Begin
//         ACanvas.Canvas.Font.Color  := Clblue;
//    End;

//  if (AViewInfo.GridRecord.Values[2] <> s2) then
//  begin
////    ACanvas.Brush.Color := clSkyBlue;
//    ACanvas.Brush.Color:= clRed;
//    ACanvas.Font.Color:= clYellow;
////    ADone := True;
//  end
//  else
////  if (trim(AViewInfo.GridRecord.Values[4]) = '') and (AViewInfo.GridRecord.Values[0] = 'O') then
//  begin
//    ACanvas.Brush.Color:= clWhite;
//    ACanvas.Font.Color := clBlack;
////    ADone := False;
//  end;



  {if trim(s) <> trim(s2) then
  begin
   ACanvas.Brush.Color:= clRed;
   ACanvas.Font.Color:= clYellow;
  end
  else
  begin
   ACanvas.Brush.Color:= clWhite;
   ACanvas.Font.Color := clBlack
  end;}


  {if pos('PDF', s) < 1 then begin
    if pos('NOTE:',s) > 0 then
      begin
       ACanvas.Brush.Color:= clRed;
       ACanvas.Font.Color:= clYellow;
      end
   else if pos('ERROR',s) > 0  then
     begin
       ACanvas.Brush.Color:= clBlue;
       ACanvas.Font.Color:= clBlack;
     end
   else if pos('CALC',s) > 0  then
     begin
       ACanvas.Brush.Color:= clGreen;
       ACanvas.Font.Color:= clBlack;
     end;
  end;   }

end;

procedure TFrmMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  UniQ1.Close;
  UniConnection1.Connected := False;
  Application.Terminate;
end;

procedure TFrmMain.FormCreate(Sender: TObject);
begin
  Gauge1.Progress := 0;
  GetToken('c:\NHSOAuthen\nhso_token.txt');
end;

end.
