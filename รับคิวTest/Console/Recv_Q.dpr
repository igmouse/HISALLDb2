program Recv_Q;

{$APPTYPE CONSOLE}

uses
  SysUtils,
  Variants,
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  StdCtrls,
  ShellApi,
  MPlayer,
  ExtCtrls,
  MMSystem,
  Windows;

var
  b: integer;
  sList: TStringList;
  MediaPlayer: TMediaPlayer;
//  Timer1: TTimer;

//const
  sPath, sSound: string;

 function GetConsoleWindow: HWND; stdcall; external kernel32;


procedure MediaPlayerNotify;
var
  s: string;
begin
//  if b < sList.Count then
//  begin
//    Timer1.Enabled := true;
//  end
//  else
//  begin
//    Timer1.Enabled := false;
//  end;
end;

procedure Timer1Timer;
//var
  //s: string;
begin
  //b := false;
  try
//  Timer1 := TTimer.Create(nil);
//  Timer1.Enabled := false;
  //s := sound+'/5.mp3';
  {MediaPlayer.Close;
  MediaPlayer.FileName := sPath+sList[b]+'.mp3';
  MediaPlayer.Open;
  MediaPlayer.Play; }
  shellexecute(0,'open',
      {player location}  {C:\Program Files\Windows Media Player\}'wmplayer.exe',
      {MP3 file location} pchar('"'+sPath+sList[b]+'.mp3'+'"'),nil,
                         sw_hide);
  inc(b);
      { TODO -oUser -cConsole Main : Insert code here }
    except
      on E: Exception do
        Writeln(E.ClassName, ': ', E.Message);

    end;
    ReadLn;
  //if b<=sList.Count-1 then
   // Timer1.Enabled := true;
end;

procedure PlaysoundQ;
var
  s: string;
  sList: TStringList;
  i: Integer;
begin
  s := sSound;
  sList := TStringList.Create;
//  sList.DelimitedText := s;
//  sList.Delimiter := '|';
//  sList.QuoteChar := '|';
  sList.Delimiter := '|';        // Each list item will be blank separated
  //sList.QuoteChar := '|';        // And each item will be quoted with |'s
  //sList.DelimitedText := '|Honda Jazz| |Ford Mondeo| |Jaguar "E-type"|';
  sList.DelimitedText := s;
//  sList.Add(sound+'/ห้องตรวจที่.mp3');
//  sList.Add(sound+'/u.mp3');
//  sList.Add(sound+'/9.mp3');
//  sList.Add(sound+'/2.mp3');
//  sList.Add(sound+'/5.mp3');
//  sList.Add(sound+'/6.mp3');
//  sList.Add(sound+'/8.mp3');
//  sList.Add(sound+'/7.mp3');
//  sList.Add(sound+'/2.mp3');
//  sList.Add(sound+'/ห้องตรวจที่.mp3');
//  sList.Add(sound+'/4.mp3');
  //s := sound+'/ห้องตรวจที่.mp3';

//  PlaySound(pchar(sPath+sList[0]+'.mp3'), 0, SND_ASYNC);
  for i := 0 to sList.Count - 1 do
  begin
  shellexecute(0,'open',
      {player location}  {C:\Program Files\Windows Media Player\}'wmplayer.exe',
      {MP3 file location} pchar('"'+sPath+sList[i]+'.mp3'+'"'),nil,
                         sw_hide);
                         //if (i = 2) or (i = 1) then
                         if sList[i] = 'ห้องตรวจที่' then
                           Sleep(2000)
                         else
                           Sleep(1000);
  end;
//  MediaPlayerNotify;

//  if b < sList.Count then
//    Timer1Timer;
//  MediaPlayer := TMediaPlayer.Create(nil);
//  MediaPlayer.Close;
//  MediaPlayer.FileName := sPath+sList[0]+'.mp3';
//  MediaPlayer.Open;
//  MediaPlayer.Play;
  b := 1;

//  s := sound+'/5.mp3';
//  MediaPlayer1.Close;
//  MediaPlayer1.FileName := s;
//  MediaPlayer1.Open;
//  MediaPlayer1.Play;
//  while MediaPlayer1.Mode = mpPlaying do
//    Sleep(50);
end;

begin
  ShowWindow(GetConsoleWindow, SW_HIDE);
  sPath := ExtractFileDir(ParamStr(0))+'\sound\';
  sSound := ParamStr(1);
  PlaysoundQ;

//  Timer1Timer;

//  MediaPlayer := TMediaPlayer.Create(nil);
////  MediaPlayer.Parent := Self;
//
//  with MediaPlayer do
//  begin
//    Filename := 'C:Program FilesNorton UtilitiesSearch.avi'; //specify video file
//    DeviceType := dtAVIVideo; //set Device compatibility to AVI
//    Open;
//    Play;
//
//    WriteLn('Program ConsoleTest is running.');
//    WriteLn('Press the ENTER key to stop');

    try
      { TODO -oUser -cConsole Main : Insert code here }
    except
      on E: Exception do
        Writeln(E.ClassName, ': ', E.Message);

    end;
//    ReadLn;
//  end;

end.
