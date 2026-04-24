unit RequestCardUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, IdBaseComponent, IdComponent, IdTCPServer, StdCtrls,
  IdResourceStrings, IdStack, IdGlobal, IdSocketHandle, Grids, DBGrids, DB,
  DBClient, MConnect, SConnect, ExtCtrls, Menus, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGrid, cxButtons, cxCheckBox, cxPC, cxLookAndFeels, Inifiles, CommonKHS, MMSystem,
  MPlayer, dxBar, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter;

type
  TxOption = record
    T1, T2, T3: TTime;
    Wav1, Wav2, Wav3: string;
  end;
  
  TfrmRequest = class(TForm)
    SocketConnection1: TSocketConnection;
    ClientDataSet1: TClientDataSet;
    DataSource1: TDataSource;
    Timer1: TTimer;
    cds_update: TClientDataSet;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxLookAndFeelController1: TcxLookAndFeelController;
    ClientDataSet2: TClientDataSet;
    DataSource2: TDataSource;
    Timer2: TTimer;
    MediaPlayer1: TMediaPlayer;
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    Panel1: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1OP_REC_NO: TcxGridDBColumn;
    cxGrid1DBTableView1OP_CMP_CD: TcxGridDBColumn;
    cxGrid1DBTableView1OP_HN: TcxGridDBColumn;
    cxGrid1DBTableView1OP_LOCAL_HN: TcxGridDBColumn;
    cxGrid1DBTableView1pt_name: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1OP_USER_CREATE: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column6: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    bb_option: TdxBarButton;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxGrid1DBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxGridDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure bb_optionClick(Sender: TObject);
    procedure ClientDataSet1AfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    Command, Command1: string;
    Rec_no, XREC_NO: integer;
    path: string;
    wav1: string;
    wav2: string;
    wav3: string;
    D1, D2, D3: TTime;
  end;

var
  frmRequest: TfrmRequest;

implementation

uses OptionUnit;

{$R *.dfm}


procedure TfrmRequest.FormCreate(Sender: TObject);
var
  A: TIdSocketHandle;
  F: TIniFile;
  S: String;
begin
  //Rec_no := 0;
  path := ExtractFilePath(paramstr(0));
  if FileExists(path+'Khsconfig.ini') then
  begin
    F := TIniFile.Create(path+'Khsconfig.ini');
    try
      SocketConnection1.Close;
      S := F.ReadString('SERVER', 'MAIN', 'MAIN');
      SocketConnection1.Host := F.ReadString(S, 'Server', '200.1.1.11');
      SocketConnection1.ServerName := F.ReadString(S, 'ServerName', 'AppRegistrationXCServ.Data');
      SocketConnection1.Port := F.ReadInteger(S, 'port', 5555);
      wav1 := F.ReadString(S, 'Wav1', '');
      wav2 := F.ReadString(S, 'Wav2', '');
      wav3 := F.ReadString(S, 'Wav3', '');
      user.pb_cmp_cd := PChar(F.ReadString('DEFAULT_HN', 'cmp_cd', '1'));
      Application.Title := F.ReadString(S, 'ReqCard1', '');
      Caption := Application.Title; 
      Timer1.Interval := F.ReadInteger(S, 'TimerInterval', 1000);
      D1 := F.ReadTime(S, 'D1', now);
      D2 := F.ReadTime(S, 'D2', now);
      D3 := F.ReadTime(S, 'D3', now);
      SocketConnection1.Open;
    finally
      F.Free;
    end;  
  end;
   
  {Command := 'select a.rec_no, a.op_hn, a.op_local_hn, a.pb_user_create, date(a.OP_REQ_DT) as op_req_date, time(a.OP_REQ_DT) as op_req_time, a.OP_RIGTH, a.op_sts, '+
             '(case when a.OP_DISEASE_STS='''' then '''' when a.OP_DISEASE_STS=''T'' then ''âÃ¤äµ'' when a.OP_DISEASE_STS=''D'' then ''âÃ¤àÃ×éÍÃÑ§'' end) as OP_DISEASE_STS, '+
             '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname '+
             'from opt_request_opd a left join opm_pt b on(a.op_hn=b.op_hn) where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_sender=''T'' order by rec_no desc');

  ClientDataSet1.Data := ClientDataSet1.DataRequest(Command);

  Command1 := 'select a.rec_no, a.op_hn, a.op_local_hn, a.pb_user_create, date(a.OP_REQ_DT) as op_req_date, time(a.OP_REQ_DT) as op_req_time, '+
              'date(a.OP_sREQ_DT) as op_sreq_date, time(a.OP_sREQ_DT) as op_sreq_time, '+
              '(case when a.op_sreq_dt is null then null else '+
              'ltrim(rtrim(char(timestampdiff(8, char(a.op_sreq_dt-a.OP_REQ_DT)))))'+
              '||'':''||ltrim(rtrim(char(timestampdiff(4, char(a.op_sreq_dt-a.OP_REQ_DT))))) end) '+
              'as op_difftime, a.OP_RIGTH, a.op_sts, '+
              '(case when a.OP_DISEASE_STS='''' then '''' when a.OP_DISEASE_STS=''T'' then ''âÃ¤äµ'' when a.OP_DISEASE_STS=''D'' then ''âÃ¤àÃ×éÍÃÑ§'' end) as OP_DISEASE_STS, '+
              '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname '+
              'from opt_request_opd a left join opm_pt b on(a.op_hn=b.op_hn) where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_sender=''F'' order by rec_no desc');
  }
  Command := 'select a.rec_no, a.op_hn, a.op_local_hn, a.pb_user_create, '+
             'a.OP_REQ_DT as op_req_datetime, a.OP_RIGTH, a.op_sts, '+
             '(e.em_name||''/''||a.pb_user_create) as em_name, d.PB_DEP_DES, '+
             //'(case when a.OP_DISEASE_STS='''' then '''' when a.OP_DISEASE_STS=''T'' '+
             //'then ''âÃ¤äµ'' when a.OP_DISEASE_STS=''D'' then ''âÃ¤àÃ×éÍÃÑ§'' end) as OP_DISEASE_STS, '+
             'a.OP_DISEASE_STS, '+
             '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, ''¢ÍºÑµÃ'' as sts '+
             'from opt_request_opd a '+
             'left join opm_pt b on(a.op_hn=b.op_hn) '+
             'left join SCM_USER_DETAIL c on (c.PB_USER=a.pb_user_create and c.pb_cmp_cd=a.pb_cmp_cd) '+
             'left join PBM_DEPART d on (d.PB_DEP_CD=c.DFT_DEP_CD and d.PB_DEP_CMP_CD=a.pb_cmp_cd) '+
             'left join EMM_EMPLOYEE e on (e.EM_CD=c.EM_CD and e.EM_CMP_CD=c.em_cmp_cd) '+
             'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_sender=''T'' order by rec_no desc');

  Command1 := 'select a.rec_no, a.op_hn, a.op_local_hn, a.OP_REQ_DT as op_req_datetime, d.PB_DEP_DES, '+
              'a.OP_sREQ_DT as op_sreq_datetime, (e.em_name||''/''||a.pb_user_create) as em_name, '+
              '(case when a.op_sreq_dt is null then null else '+
              'ltrim(rtrim(char(timestampdiff(8, char(a.op_sreq_dt-a.OP_REQ_DT)))))'+
              '||'':''||ltrim(rtrim(char(timestampdiff(4, char(a.op_sreq_dt-a.OP_REQ_DT))))) end) '+
              'as op_difftime, a.OP_RIGTH, a.op_sts, '+
              //'(case when a.OP_DISEASE_STS='''' then '''' when a.OP_DISEASE_STS=''T'' then ''âÃ¤äµ'' when a.OP_DISEASE_STS=''D'' then ''âÃ¤àÃ×éÍÃÑ§'' end) as OP_DISEASE_STS, '+
              'a.OP_DISEASE_STS, '+
              '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname '+
              'from opt_request_opd a '+
              'left join opm_pt b on(a.op_hn=b.op_hn) '+
              'left join SCM_USER_DETAIL c on (c.PB_USER=a.pb_user_create and c.pb_cmp_cd=a.pb_cmp_cd) '+
              'left join PBM_DEPART d on (d.PB_DEP_CD=c.DFT_DEP_CD and d.PB_DEP_CMP_CD=a.pb_cmp_cd) '+
              'left join EMM_EMPLOYEE e on (e.EM_CD=c.EM_CD and e.EM_CMP_CD=c.em_cmp_cd) '+
              'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_sender=''F'' order by rec_no desc');
  ClientDataSet1.DisableControls;
  ClientDataSet2.DisableControls;
  ClientDataSet1.Data := ClientDataSet1.DataRequest(Command);
  ClientDataSet2.Data := ClientDataSet2.DataRequest(Command1);
  ClientDataSet1.EnableControls;
  ClientDataSet2.EnableControls;
  Rec_no := ClientDataSet1.RecordCount;
  Timer1.Enabled := true;
end;

procedure TfrmRequest.FormDestroy(Sender: TObject);
begin
  Timer1.Enabled := false;
end;

procedure TfrmRequest.Timer1Timer(Sender: TObject);
var
  DT: TTime;
begin
  Timer1.Enabled := false;
  ClientDataSet1.DisableControls;
  ClientDataSet2.DisableControls;

  ClientDataSet1.AfterScroll := nil;
  ClientDataSet1.Data := ClientDataSet1.DataRequest(Command);
  ClientDataSet2.Data := ClientDataSet2.DataRequest(Command1);
  if XREC_NO>0 then
    ClientDataSet1.Locate('REC_NO', XREC_NO, []);
  ClientDataSet1.AfterScroll := ClientDataSet1AfterScroll;
  ClientDataSet1.EnableControls;
  ClientDataSet2.EnableControls;
  if Rec_no<ClientDataSet1.RecordCount then
  begin
    //MediaPlayer1.
    //sndPlaySound(pchar(wav1), SND_NOWAIT);
    MediaPlayer1.Close;
    //MediaPlayer1.AutoEnable := false;
    //MediaPlayer1.AutoOpen := false;
    //MediaPlayer1.AutoEnable := false;
    DT := time;
    if (DT>=D1) and (DT<D2) then
    begin
      if FileExists(wav1) then
      begin
        MediaPlayer1.FileName := wav1;
        if MediaPlayer1.FileName <> '' then
          MediaPlayer1.Open;
        MediaPlayer1.Play;
      end;
    end
    else
    if (DT>=D2) and (DT<D3) then
    begin
      if FileExists(wav2) then
      begin
        MediaPlayer1.FileName := wav2;
        if MediaPlayer1.FileName <> '' then
          MediaPlayer1.Open;
        MediaPlayer1.Play;
      end;  
    end
    else
    //if (DT>=D3) and (DT<D1) then
    begin
      if FileExists(wav3) then
      begin
        MediaPlayer1.FileName := wav3;
        if MediaPlayer1.FileName <> '' then
          MediaPlayer1.Open;
        MediaPlayer1.Play;
      end;
    end;  
      
    MediaPlayer1.AutoEnable := true;
    MediaPlayer1.AutoOpen := true;
    MediaPlayer1.AutoEnable := true;

  end;
  Rec_no:=ClientDataSet1.RecordCount;
  Timer1.Enabled := true;
end;

procedure TfrmRequest.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TfrmRequest.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  S: string;
begin
  Timer1.Enabled := false;
  S := 'update opt_request_opd set OP_SENDER=''F'', op_sreq_dt=current timestamp where rec_no='+
       QtdStr(ClientDataSet1.FieldByName('rec_no'), '');
  cds_update.Close;
  cds_update.CommandText := S;
  cds_update.Execute;
  ClientDataSet1.DisableControls;
  ClientDataSet2.DisableControls;
  ClientDataSet1.Data := ClientDataSet1.DataRequest(Command);
  ClientDataSet2.Data := ClientDataSet2.DataRequest(Command1);
  ClientDataSet1.EnableControls;
  ClientDataSet2.EnableControls;
  Timer1.Enabled := true;
end;

procedure TfrmRequest.cxGridDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  S: string;
begin
  {Timer1.Enabled := false;
  S := 'update opt_request set OP_SENDER=''C'', =current date, op_time=current time where rec_no='+QtdStr(ClientDataSet2.FieldByName('rec_no'), '');
  cds_update.Close;
  cds_update.CommandText := S;
  cds_update.Execute;
  ClientDataSet1.Data := ClientDataSet1.DataRequest(Command);
  ClientDataSet2.Data := ClientDataSet2.DataRequest(Command1);
  Timer1.Enabled := true;}
end;

procedure TfrmRequest.bb_optionClick(Sender: TObject);
var
  opt: TxOption;
begin
  opt.T1 := D1;
  opt.T2 := D2;
  opt.T3 := D3;
  opt.Wav1 := wav1;
  opt.Wav2 := wav2;
  opt.Wav3 := wav3;
  opt := Option(opt);
  if Trim(opt.Wav1)<>'' then
  begin
    D1 := opt.T1;
    D2 := opt.T2;
    D3 := opt.T3;
    Wav1 := opt.Wav1;
    Wav2 := opt.Wav2;
    Wav3 := opt.Wav3;
  end;
end;

procedure TfrmRequest.ClientDataSet1AfterScroll(DataSet: TDataSet);
begin
  XREC_NO := DataSet.FieldByName('REC_NO').AsInteger;
end;

end.
