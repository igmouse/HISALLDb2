unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ShellApi, MPlayer, ExtCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    MediaPlayer1: TMediaPlayer;
    Label1: TLabel;
    Timer1: TTimer;
    Edit1: TEdit;
    procedure Button1Click(Sender: TObject);
    procedure MediaPlayer1Notify(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    b: integer;
    sList: TStringList;
  end;

var
  Form1: TForm1;
const
  sound='E:\HIS\KNT\D2011\Q_ClientServer\HISQueueServer\sound';

implementation



{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);

  var
  s: string;
begin
  s := Edit1.Text;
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
  MediaPlayer1.Close;
  MediaPlayer1.FileName := sound+'\'+sList[0]+'.mp3';
  MediaPlayer1.Open;
  MediaPlayer1.Play;
  b := 1;

//  s := sound+'/5.mp3';
//  MediaPlayer1.Close;
//  MediaPlayer1.FileName := s;
//  MediaPlayer1.Open;
//  MediaPlayer1.Play;
//  while MediaPlayer1.Mode = mpPlaying do
//    Sleep(50);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  //b := false;

end;

procedure TForm1.MediaPlayer1Notify(Sender: TObject);
var
  s: string;
begin
  if b < sList.Count then
  begin
    Timer1.Enabled := true;
  end
  else
  begin
    Timer1.Enabled := false;
  end;
end;

procedure TForm1.Timer1Timer(Sender: TObject);
//var
  //s: string;
begin
  //b := false;
  Timer1.Enabled := false;
  //s := sound+'/5.mp3';
  MediaPlayer1.Close;
  MediaPlayer1.FileName := sound+'\'+sList[b]+'.mp3';
  MediaPlayer1.Open;
  MediaPlayer1.Play;
  inc(b);
  //if b<=sList.Count-1 then
   // Timer1.Enabled := true;
end;

end.
