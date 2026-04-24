unit MainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Menus, ExtCtrls, AppEvnts;

type
  TfrmAppAR = class(TForm)
    lv_connect: TListView;
    ApplicationEvents1: TApplicationEvents;
    ti_tray: TTrayIcon;
    t_main: TTimer;
    ppm_main: TPopupMenu;
    Open1: TMenuItem;
    mi_exit: TMenuItem;
    sb_main: TStatusBar;
    procedure FormCreate(Sender: TObject);
    procedure ApplicationEvents1Minimize(Sender: TObject);
    procedure ApplicationEvents1Restore(Sender: TObject);
    procedure Open1Click(Sender: TObject);
    procedure mi_exitClick(Sender: TObject);
    procedure t_mainTimer(Sender: TObject);
    procedure ti_trayDblClick(Sender: TObject);
  private
    FLoginCount: integer;
    FClientCount: integer;
    procedure SetLoginCount(const Value: integer);
    procedure SetClientCount(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    //function GetLogin(IP, Database, UserName, Password, OwerIP: string): integer;
    function GetLogin(IP, Database, UserName, Password, OwerIP: string): integer;
    procedure Disconnect(Id: integer);
    property LoginCount: integer read FLoginCount write SetLoginCount;
    property ClientCount: integer read FClientCount write SetClientCount;
  end;

var
  frmAppAR: TfrmAppAR;

implementation

{$R *.dfm}

{ TfrmAppAR }

procedure TfrmAppAR.ApplicationEvents1Minimize(Sender: TObject);
begin
  ti_tray.Visible := true;
  Visible := false;
end;

procedure TfrmAppAR.ApplicationEvents1Restore(Sender: TObject);
begin
  ti_tray.Visible := false;
  Visible := true;
end;

procedure TfrmAppAR.Disconnect(Id: integer);
var
  li: TListItem;
begin
  for li in lv_connect.Items do
  begin
    if strtoint(li.Caption) =  Id then
    begin
      lv_connect.Items.Delete(li.Index);
      exit;
    end;
  end;
end;

procedure TfrmAppAR.FormCreate(Sender: TObject);
begin
  LoginCount := 1;
  ClientCount := 0;
end;

//function TfrmAppAR.GetLogin(IP, Database, UserName, Password, OwerIP, ClassID, ProgID: string): integer;
function TfrmAppAR.GetLogin(IP, Database, UserName, Password, OwerIP: string): integer;
var
  li: TListItem;
begin
  li := lv_connect.Items.Add;
  li.Caption := inttostr(LoginCount);
  li.SubItems.Add(UserName);
  li.SubItems.Add(Database);
  li.SubItems.Add(IP);
  li.SubItems.Add(OwerIP);
  result := LoginCount;
  LoginCount := LoginCount+1;
end;

procedure TfrmAppAR.mi_exitClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmAppAR.Open1Click(Sender: TObject);
begin
  ti_tray.Visible := false;
  Visible := true;
  WindowState := wsNormal;
end;

procedure TfrmAppAR.SetClientCount(const Value: integer);
begin
  FClientCount := Value;
end;

procedure TfrmAppAR.SetLoginCount(const Value: integer);
begin
  FLoginCount := Value;
end;

procedure TfrmAppAR.ti_trayDblClick(Sender: TObject);
begin
  Open1Click(nil);
end;

procedure TfrmAppAR.t_mainTimer(Sender: TObject);
var
  HS : TheapStatus;
begin
  HS := GetHeapstatus;
  sb_main.Panels[1].Text := 'Allocate Memory '+floattostrF(HS.TotalAllocated, ffnumber, 10, 0)+' Bytes';
  if ClientCount=0 then
  begin
    sb_main.Panels[0].Text := 'Client not connection';
  end
  else
  if ClientCount=1 then
  begin
    sb_main.Panels[0].Text := 'Client '+inttostr(ClientCount)+' connected';
  end
  else
  if ClientCount>1 then
  begin
    sb_main.Panels[0].Text := 'Clients '+inttostr(ClientCount)+' connected';
  end;
end;

end.
