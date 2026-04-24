unit frmMainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, IniFiles;

type
  TfrmMain = class(TForm)
    lb_ip: TListBox;
    b_save: TButton;
    procedure FormCreate(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
  private
    Fpath: string;
    procedure SetPath(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    property Path: string read FPath write SetPath;
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

procedure TfrmMain.b_saveClick(Sender: TObject);
var
  F: TIniFile;
begin
  Path := ExtractFilePath(ParamStr(0));
  if FileExists(Path+'KHSConfig.ini') then
  begin
    F := TIniFile.Create(Path+'KHSConfig.ini');
    try
       F.WriteString('SERVER', 'server', lb_ip.Items[lb_ip.ItemIndex]);
       F.WriteString('SERVER', 'ServerReport', lb_ip.Items[lb_ip.ItemIndex]);
       F.WriteString('SERVER-REG', 'server', lb_ip.Items[lb_ip.ItemIndex]);
    finally
      F.Free;
    end;
  end;
end;

procedure TfrmMain.FormCreate(Sender: TObject);
var
  F: TIniFile;
  I: Integer;
  T: TStringList;
begin
  Path := ExtractFilePath(ParamStr(0));
  if FileExists(Path+'Change.ini') then
  begin
    F := TIniFile.Create(Path+'Change.ini');
    T := TStringList.Create;
    try
      F.ReadSection('IP', T);
      lb_ip.Items.BeginUpdate;
      for I := 0 to T.Count-1 do
      begin
        lb_ip.Items.Add(F.ReadString( 'IP', T[i], ''));
      end;
      lb_ip.Items.EndUpdate;
    finally
      F.Free;
    end;
  end;
end;

procedure TfrmMain.SetPath(const Value: string);
begin
  FPath := Value;
end;

end.
