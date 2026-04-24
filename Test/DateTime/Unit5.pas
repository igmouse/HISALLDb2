unit Unit5;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, DBClient, MConnect, SConnect, Grids, DBGrids;

type
  TForm5 = class(TForm)
    ClientDataSet1: TClientDataSet;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    SocketConnection1: TSocketConnection;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    Label1: TLabel;
    Button1: TButton;
    procedure FormCreate(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form5: TForm5;


function Calldll: PCHAR; Stdcall; external 'DllTest' name 'Calldll';

implementation

{$R *.dfm}

procedure TForm5.FormCreate(Sender: TObject);
var
  FormatSettings: TFormatSettings;
  i: integer;
begin
  GetLocaleFormatSettings(0, FormatSettings);
  for i:=1 to 12 do
  begin
    ComboBox1.items.Add(FormatSettings.LongMonthNames[i]);
  end;
  Label1.Caption := inttostr(FormatSettings.TwoDigitYearCenturyWindow);
end;

procedure TForm5.ComboBox1Change(Sender: TObject);
var
  S: string;
begin
  if ComboBox1.ItemIndex=-1 then
    exit;
  S := 'select * from scm_user where date(pb_now) between '''+ComboBox2.Text+'-'+
       inttostr(ComboBox1.ItemIndex+1)+'-01 00:00:00'' and '''+ComboBox2.Text+'-'+
       inttostr(ComboBox1.ItemIndex+1)+'-31 00:00:00''';       
  ClientDataSet1.Data := ClientDataSet1.DataRequest(S);     
end;

procedure TForm5.Button1Click(Sender: TObject);
var
  P, P1: PChar;
begin
  P := Calldll;
  Label1.Caption := StrPas(P);
  //dispose(p);
end;

end.
