unit mainf;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls;

const
  UM_CONNECT = WM_USER + 101;
  
type
  Tmain = class(TForm)
    Image1: TImage;
    Label2: TLabel;
    MinSpeedBtn: TSpeedButton;
    CloseSpeedBtn: TSpeedButton;
    Label3: TLabel;
    Timer1: TTimer;
    Label1: TLabel;
    procedure updateclientcount(incr:integer);
    procedure CloseSpeedBtnClick(Sender: TObject);
    procedure MinSpeedBtnClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Image1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);

  private
    { Private declarations }
    fclientcount:integer;
    procedure UMConnect(var Msg: Tmessage); message UM_CONNECT;
  public
    { Public declarations }
  end;

var
  main: Tmain;

implementation

{$R *.dfm}   

procedure TMain.UMConnect(var Msg: Tmessage);
begin
 Inc(fclientcount, msg.WParam);
 label2.caption := inttostr(fclientcount)+ ' client connecting ...';
end;

procedure TMain.updateclientcount(incr:integer);
begin
 fclientcount   := fclientcount + incr;
 label2.caption := inttostr(fclientcount)+ ' client connecting ...';
end;


procedure Tmain.CloseSpeedBtnClick(Sender: TObject);
begin
 if messagedlg('คุณแน่ใจที่จะปิดโปรแกรมนี้หรือไม่ ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    application.Terminate;
end;

procedure Tmain.MinSpeedBtnClick(Sender: TObject);
begin
 application.Minimize
end;

procedure Tmain.Timer1Timer(Sender: TObject);
var HS : TheapStatus;
begin
  HS := GetHeapstatus;
  label1.Caption := floattostrF(HS.TotalAllocated, ffnumber,10,0)+' bytes';
end;

procedure Tmain.Image1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  ReleaseCapture; 
  SendMessage(main.Handle, wm_SysCommand,$f012,0);
end;

end.
