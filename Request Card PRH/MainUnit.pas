unit MainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxCheckBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, ExtCtrls, DBClient, MConnect,
  SConnect, Inifiles, CommonKHS, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter;

type
  TFrmSearchResult = class(TForm)
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cxGridDBTableView1Column5: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    ClientDataSet2: TClientDataSet;
    DataSource2: TDataSource;
    Timer1: TTimer;
    SocketConnection1: TSocketConnection;
    cds_update: TClientDataSet;
    procedure FormCreate(Sender: TObject);
    procedure cxGridDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure Timer1Timer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Command1: string;
  end;

var
  FrmSearchResult: TFrmSearchResult;

implementation

{$R *.dfm}

procedure TFrmSearchResult.FormCreate(Sender: TObject);
var
  F: TIniFile;
  S: String;
begin
  path := ExtractFilePath(paramstr(0));
  if FileExists(path+'Khsconfig.ini') then
  begin
    F := TIniFile.Create(path+'Khsconfig.ini');
    try
      SocketConnection1.Close;
      S := F.ReadString('SERVER', 'MAIN', 'MAIN');
      SocketConnection1.Host := F.ReadString(S, 'Server', '200.1.1.2');
      SocketConnection1.ServerName := F.ReadString(S, 'ServerName', 'AppRegistrationXCServ.Data');
      SocketConnection1.Port := F.ReadInteger(S, 'port', 5555);
      user.pb_cmp := PChar(F.ReadString('DEFAULT_HN', 'cmp_cd', '1'));
      Timer1.Interval := F.ReadInteger(S, 'TimerInterval', 1000);
      SocketConnection1.Open;
    finally
      F.Free;
    end;  
  end;

  Command1 := 'select a.rec_no, a.op_hn, a.op_local_hn, a.pb_user_create, a.OP_REQ_DATE, a.op_req_time, a.op_date, a.op_time, (case when a.op_time is null then null else (a.op_time-a.op_req_time) end) as op_difftime, a.OP_RIGTH, '+
             '(case when a.OP_DISEASE_STS='''' then '''' when a.OP_DISEASE_STS=''T'' then ''‚√§‰µ'' when a.OP_DISEASE_STS=''D'' then ''‚√§‡√◊ÈÕ√—ß'' end) as OP_DISEASE_STS, '+
             '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname '+
             'from opt_request a left join opm_pt b on(a.op_hn=b.op_hn) where a.pb_cmp_cd='+QtdStr(user.pb_cmp, ' and a.op_sender=''T'' order by rec_no desc');
  ClientDataSet2.Data := ClientDataSet2.DataRequest(Command1);

  Timer1.Enabled := true;
end;


procedure TFrmSearchResult.cxGridDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  S: string;  
begin
  Timer1.Enabled := false;
  S := 'update opt_request set OP_SENDER=''C'' where rec_no='+QtdStr(ClientDataSet2.FieldByName('rec_no'), '');
  cds_update.Close;
  cds_update.CommandText := S;
  cds_update.Execute;
  //ClientDataSet1.Data := ClientDataSet1.DataRequest(Command);
  ClientDataSet2.Data := ClientDataSet2.DataRequest(Command1);
  Timer1.Enabled := true;
end;

procedure TFrmSearchResult.Timer1Timer(Sender: TObject);
begin
  ClientDataSet2.Data := ClientDataSet2.DataRequest(Command1);
end;

procedure TFrmSearchResult.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Timer1.Enabled := false;
end;

procedure TFrmSearchResult.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

end.
