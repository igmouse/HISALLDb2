unit FMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, ComCtrls, StdCtrls, cxControls, cxContainer,
  cxListView, Menus, cxEdit, cxTextEdit, cxMemo, CommonKHS, ImgList, shellapi;

type
  TfrmMain = class(TForm)
    t_main: TTimer;
    sb_main: TStatusBar;
    lv_connect: TcxListView;
    ppm_main: TPopupMenu;
    mi_item: TMenuItem;
    m_systeminfo: TcxMemo;
    PopupMenu1: TPopupMenu;
    Open1: TMenuItem;
    Exit1: TMenuItem;
    Stop1: TMenuItem;
    Stop2: TMenuItem;
    ImageList1: TImageList;
    procedure t_mainTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure mi_itemClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Open1Click(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure Stop2Click(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    //FQueryCount: Integer;
    FClientCount, iconcount : Integer;
    procedure IconCallBackMessage( var Mess : TMessage ); message WM_USER+100;
  public
    { Public declarations }
    procedure UpdateClientCount(value: Integer);
  end;  

var
  frmMain: TfrmMain;
  nid : TNotifyIconData;
  icon1:Boolean;

implementation

uses
  UData;

{$R *.dfm}

procedure TfrmMain.IconCallBackMessage( var Mess : TMessage );
var
  sEventLog : String;
  MausPos : TPoint;
begin
  case Mess.lParam of
  // ตรวจสอบ user ว่าทำอะไรกับ icon
  WM_LBUTTONDBLCLK  : begin
                        sEventLog := 'Left Double Click';
                        application.Restore;
                      end;
  WM_LBUTTONDOWN    : sEventLog := 'Left Down';
  WM_LBUTTONUP      : sEventLog := 'Left Up';
  WM_MBUTTONDBLCLK  : sEventLog := 'M Dbl';
  WM_MBUTTONDOWN    : sEventLog := 'M D';
  WM_MBUTTONUP      : sEventLog := 'M U';
  WM_MOUSEMOVE      : sEventLog := 'movement';
  WM_MOUSEWHEEL     : sEventLog := 'Wheel';
  WM_RBUTTONDBLCLK  : sEventLog := 'r dbl';
  WM_RBUTTONDOWN    : begin
                        sEventLog := 'r down';
                        GetCursorPos(MausPos);
                        Popupmenu1.Popup((MausPos.x)-60,(MausPos.y));
                      end;
  WM_RBUTTONUP      : sEventLog := 'r up';
  end;
end;

procedure TfrmMain.UpdateClientCount(value: Integer);
begin
  FClientCount := FClientCount + value;
  sb_main.Panels[0].Text := 'Client : '+IntToStr(FClientCount);
end;

procedure TfrmMain.t_mainTimer(Sender: TObject);
  var HS : TheapStatus;
begin
  HS := GetHeapstatus;
  lv_connect.Items.BeginUpdate;
  sb_main.Panels[0].Text := 'Client : '+inttostr(lv_connect.Items.Count);
  sb_main.Panels[1].Text := 'Allocate Memory : '+floattostrF(HS.TotalAllocated, ffnumber,10,0)+' Bytes';
  lv_connect.Items.EndUpdate;
  if iconcount = 3 then iconcount :=0;
  ImageList1.GetIcon(iconcount,Application.icon);
  nid.hIcon := Application.Icon.Handle;
  Shell_NotifyIcon( NIM_MODIFY, @nid );
  inc(iconcount);
end;

procedure TfrmMain.FormCreate(Sender: TObject);
const
  TRANSLATION_INFO = '\\VarFileInfo\\Translation';
  InfoNum = 10;
  InfoStr: array[1..InfoNum] of string = ('CompanyName', 'FileDescription',
            'InternalName', 'LegalCopyright', 'LegalTradeMarks','OriginalFileName',
            'ProductName', 'ProductVersion','FileVersion','Comments');
var
  FVersionInfo     : PChar;
  VersionNumber    : PChar;
  FVersionInfoSize : integer;
  ResultLen        : UInt;
  lpdwhandle       : DWord;
  dwHandle         : integer;
  PTranslationTable: pointer;
  stranslationkey  : string;
  n, Len, i: DWORD;
  Buf: PChar;
  Value: PChar;
begin
  FClientCount := 0;
  m_systeminfo.Clear;
  m_systeminfo.Lines.Add('--------- System info ---------');
  m_systeminfo.Lines.Add('DriverName : '+ Conserv.DriverName);
  m_systeminfo.Lines.Add('HostName : '+ Conserv.HostName);
  m_systeminfo.Lines.Add('DataBase : '+ Conserv.DataBase);
  m_systeminfo.Lines.Add('User_Name : '+ Conserv.User_Name);
  m_systeminfo.Lines.Add('Password : '+ Conserv.Password);
  m_systeminfo.Lines.Add('-------------------------------');

  FVersionInfoSize := GetFileVersionInfoSize(PChar(Application.ExeName), lpdwhandle);
  if FVersionInfoSize = 0 then
  begin
    FVersionInfo := nil;
    m_systeminfo.Lines.Add('No version information found');
  end
  else
  begin
    GetMem(FVersionInfo, FVersionInfoSize+1);
    GetFileVersionInfo(PChar(Application.ExeName), dwHandle, FVersionInfoSize, FVersionInfo);
    VerQueryValue(FVersionInfo, pchar(TRANSLATION_INFO), pTranslationTable,ResultLen);
    sTranslationKey := '\\StringFileInfo\\'+
                      IntToHex(LoWord(LongInt(pTranslationTable^)),4)+
                      IntToHex(HiWord(LongInt(pTranslationTable^)),4)+
                      '\\';
    n := GetFileVersionInfoSize(PChar(Application.ExeName), n);
    if n > 0 then
    begin
       Buf := AllocMem(n);
       m_systeminfo.Lines.Add('VersionInfoSize = ' + IntToStr(n));
       GetFileVersionInfo(PChar(Application.ExeName), 0, n, Buf);
       for i := 1 to InfoNum do
          if VerQueryValue(Buf, PChar(sTranslationKey + InfoStr[i]), Pointer(Value), Len) then
             m_systeminfo.Lines.Add(InfoStr[i] + ' = ' + Value);
       m_systeminfo.Lines.Add('Created : '+ DateTimeToStr(FileDateToDateTime(Fileage(Application.ExeName))));
       FreeMem(Buf, n);
    end;
  end;
  //
  iconcount := 0;
  with nid do
  begin
     cbSize := SizeOf( TNotifyIconData );
     Wnd := frmmain.Handle;
     uID := 1;
     uFlags := NIF_ICON or NIF_MESSAGE or NIF_TIP;
     uCallbackMessage := WM_USER + 100;
     hIcon := Application.Icon.Handle;
     szTip := 'Doctor.SERVER';
  end;

  // เติม icon ลงใน Taskbar เมื่อเริ่มโปรแกรม
  Shell_NotifyIcon( NIM_ADD, @nid );
  //
  Application.OnDeactivate := FormDeactivate;
end;

procedure TfrmMain.mi_itemClick(Sender: TObject);
var
  LIX: TListItem;
  Data: TData;
begin
  //
  LIX := lv_connect.ItemFocused;
  Data := TData(LIX.SubItems.Objects[3]);
  if Data<>nil then
  begin
    Data.Destroying;
    Data.Destroy;
  end;
end;

procedure TfrmMain.FormDestroy(Sender: TObject);
begin
  if messagedlg('คุณแน่ใจที่จะปิดโปรแกรมนี้หรือไม่ ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    shell_notifyicon( NIM_DELETE, @nid);
    Application.Terminate;
  end;  
end;

procedure TfrmMain.Open1Click(Sender: TObject);
begin
  application.Restore;
end;

procedure TfrmMain.Exit1Click(Sender: TObject);
begin
  Exit;
end;

procedure TfrmMain.Stop2Click(Sender: TObject);
begin
  FormDestroy(Sender);  
end;

procedure TfrmMain.FormDeactivate(Sender: TObject);
begin
  application.Minimize;
  ShowWindow( Application.Handle, sw_Hide );  
end;

procedure TfrmMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  shell_notifyicon( NIM_DELETE, @nid);
  Application.Terminate;
end;

end.
