unit UntMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, StrUtils, jpeg,ShellApi, TlHelp32,
  ComCtrls, MMSystem, cxGraphics, cxControls, EnJpgGr, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxProgressBar;

type
  TForm1 = class(TForm)
    Timer1: TTimer;
    BitBtn1: TBitBtn;
    Image1: TImage;
    Timer2: TTimer;
    Label1: TLabel;
    Label2: TLabel;
    ProgressBar1: TProgressBar;
    Timer3: TTimer;
    cxProgressBar1: TcxProgressBar;
    Panel1: TPanel;
    procedure BitBtn1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Timer3Timer(Sender: TObject);
  private
    procedure CopyFileWithProgressBar1(Source, Destination: string);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  UPDATE1:BOOLEAN;
  i: Integer=20;
  FileLo: String;
  reNameExeTo: string;
implementation

{$R *.dfm}

procedure TForm1.CopyFileWithProgressBar1(Source, Destination: string);
var
  FromF, ToF: file of byte;
  Buffer: array[0..4096] of char;
  NumRead: integer;
  FileLength: longint;
  t1, t2: DWORD;
  maxi: integer;
begin
  AssignFile(FromF, Source);
  reset(FromF);
  AssignFile(ToF, Destination);
  rewrite(ToF);
  FileLength := FileSize(FromF);
  with cxProgressBar1 do
  begin
    Properties.Min  := 0;
    Properties.Max  := FileLength;
    t1   := TimeGetTime;
//    maxi := Max div 4096;
    while FileLength > 0 do
    begin
      BlockRead(FromF, Buffer[0], SizeOf(Buffer), NumRead);
      FileLength := FileLength - NumRead;
      BlockWrite(ToF, Buffer[0], NumRead);
      t2  := TimeGetTime;
      Properties.Min := Properties.Min + 1;
      // Show the time in Label1
//      label1.Caption := FormatFloat('0.00', ((t2 - t1) / Properties.min * maxi - t2 + t1) / 100);
      Application.ProcessMessages;
      Position := Position + NumRead;
    end;
    CloseFile(FromF);
    CloseFile(ToF);
  end;

  {with ProgressBar1 do
  begin
    Min  := 0;
    Max  := FileLength;
    t1   := TimeGetTime;
    maxi := Max div 4096;
    while FileLength > 0 do
    begin
      BlockRead(FromF, Buffer[0], SizeOf(Buffer), NumRead);
      FileLength := FileLength - NumRead;
      BlockWrite(ToF, Buffer[0], NumRead);
      t2  := TimeGetTime;
      Min := Min + 1;
      // Show the time in Label1
      label1.Caption := FormatFloat('0.00', ((t2 - t1) / min * maxi - t2 + t1) / 100);
      Application.ProcessMessages;
      Position := Position + NumRead;
    end;
    CloseFile(FromF);
    CloseFile(ToF);
  end;}
  close;
end;

function KillTask(ExeFileName: string): Integer;
const
  PROCESS_TERMINATE = $0001;
var
  ContinueLoop: BOOL;
  FSnapshotHandle: THandle;
  FProcessEntry32: TProcessEntry32;
begin
  Result := 0;
  FSnapshotHandle := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
  FProcessEntry32.dwSize := SizeOf(FProcessEntry32);
  ContinueLoop := Process32First(FSnapshotHandle, FProcessEntry32);

  while Integer(ContinueLoop) <> 0 do
  begin
    if ((UpperCase(ExtractFileName(FProcessEntry32.szExeFile)) =
      UpperCase(ExeFileName)) or (UpperCase(FProcessEntry32.szExeFile) =
      UpperCase(ExeFileName))) then
      Result := Integer(TerminateProcess(
                        OpenProcess(PROCESS_TERMINATE,
                                    BOOL(0),
                                    FProcessEntry32.th32ProcessID),
                                    0));
     ContinueLoop := Process32Next(FSnapshotHandle, FProcessEntry32);
  end;
  CloseHandle(FSnapshotHandle);
end;

function GetVersion(sFileName: string): string;
var
  VerInfoSize: DWORD;
  VerInfo: Pointer;
  VerValueSize: DWORD;
  VerValue: PVSFixedFileInfo;
  Dummy: DWORD;
begin
  VerInfoSize := GetFileVersionInfoSize(PChar(sFileName), Dummy);
  GetMem(VerInfo, VerInfoSize);
  GetFileVersionInfo(PChar(sFileName), 0, VerInfoSize, VerInfo);
  VerQueryValue(VerInfo, '\', Pointer(VerValue), VerValueSize);
  with VerValue^ do
  begin
    Result := IntToStr(dwFileVersionMS shr 16);
    Result := Result + '.' + IntToStr(dwFileVersionMS and $FFFF);
    Result := Result + '.' + IntToStr(dwFileVersionLS shr 16);
    Result := Result + '.' + IntToStr(dwFileVersionLS and $FFFF);
  end;
  FreeMem(VerInfo, VerInfoSize);
end;

procedure TForm1.BitBtn1Click(Sender: TObject);
begin
  reNameExeTo := '';
  if FileExists('HISAll_NEW.exe') then
  begin
    reNameExeTo := 'HISAll_NEW.exe-V.'+GetVersion(filelo+'\HISAll_NEW.exe')+'-'+FormatDateTime('YYYY-MM-DD HHMMSS',Now)+'.exe';
    RenameFile('HISAll_NEW.exe', reNameExeTo);
  end;
//    RenameFile('Nurse_Station.exe','Nurse_Station-'+FormatDateTime('YYYY-MM-DD HHMMSS',Now)+'.exe');

//  CopyFileW('\\192.168.200.51\his2012\01 EXE 2018\EXE Nurse station\Nurse_Station.exe','Nurse_Station.exe',True);
//  UPDATE1 := True;

//  UPDATE1 := True;
  try
    CopyFileWithProgressBar1('\\192.168.200.51\his2012\01 EXE 2018\EXE\Release EXE\HISAll_NEW.exe','HISAll_NEW.exe');
  except
    ShowMessage('ไม่สามารถปรับปรุง Version ได้'+sLineBreak+' การใช้งานเป็น Version เก่า');
    RenameFile(reNameExeTo, 'HISAll_NEW.exe');
    close;
  end;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
Begin
  ShellExecute(handle, 'open', PCHAR(filelo+'\HISAll_NEW.exe'), NIL, NIL, SW_SHOWNORMAL);
End;

procedure TForm1.FormCreate(Sender: TObject);
begin
  KillTask('HISAll_NEW.exe');
end;

procedure TForm1.FormShow(Sender: TObject);
Begin
  FileLo:=Copy(ParamStr(0),1,length(ParamStr(0))-Pos('\',ReverseString(ParamStr(0))));
End;

procedure TForm1.Timer1Timer(Sender: TObject);
begin
  if not UPDATE1 then
  begin
    BitBtn1Click(Sender);
    Timer1.Enabled := false;
  end
  else
    Close;
end;

procedure TForm1.Timer2Timer(Sender: TObject);
begin
  i := i-1;
  Label1.Caption := 'ใช้เวลา : '+IntToStr(i) +' วินาที';
end;

procedure TForm1.Timer3Timer(Sender: TObject);
begin
  Timer3.Enabled := false;
  BitBtn1.Click;
end;

end.
