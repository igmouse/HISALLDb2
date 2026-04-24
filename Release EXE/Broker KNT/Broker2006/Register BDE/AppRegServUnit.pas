unit AppRegServUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, ComCtrls, StdCtrls, cxControls, cxContainer,
  cxListView, Menus, cxEdit, cxTextEdit, cxMemo, CommonKHS;

type
  TAppRegServFrm = class(TForm)
    t_main: TTimer;
    sb_main: TStatusBar;
    lv_connect: TcxListView;
    ppm_main: TPopupMenu;
    mi_item: TMenuItem;
    m_systeminfo: TcxMemo;
    procedure t_mainTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure mi_itemClick(Sender: TObject);
  private
    { Private declarations }
    //FQueryCount: Integer;
    FClientCount: Integer;
  public
    { Public declarations }
    procedure UpdateClientCount(value: Integer);
  end;  

var
  AppRegServFrm: TAppRegServFrm;

implementation

uses
  DataUnit;

{$R *.dfm}

{ TAppRegServFrm }
procedure TAppRegServFrm.UpdateClientCount(value: Integer);
begin
  FClientCount := FClientCount + value;
  sb_main.Panels[0].Text := 'Client : '+IntToStr(FClientCount);
end;

procedure TAppRegServFrm.t_mainTimer(Sender: TObject);
  var HS : TheapStatus;
begin
  HS := GetHeapstatus;
  lv_connect.Items.BeginUpdate;
  sb_main.Panels[0].Text := 'Client : '+inttostr(lv_connect.Items.Count);
  sb_main.Panels[1].Text := 'Allocate Memory : '+floattostrF(HS.TotalAllocated, ffnumber,10,0)+' Bytes';
  lv_connect.Items.EndUpdate;
end;

procedure TAppRegServFrm.FormCreate(Sender: TObject);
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
end;

procedure TAppRegServFrm.mi_itemClick(Sender: TObject);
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

end.
