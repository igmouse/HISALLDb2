unit TestDetachUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type
  TForm2 = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

function showmss: integer; stdcall; external 'Detach.dll';

implementation

{$R *.dfm}

procedure TForm2.BitBtn1Click(Sender: TObject);
begin
  showmss;
end;

procedure TForm2.BitBtn2Click(Sender: TObject);
type
  tshowmss = function(): integer;
var
  H: THandle;
  sshowmss: tshowmss;
begin
  H := LoadLibrary(pchar('Detach.dll'));
  @sshowmss := GetProcAddress(H, 'showmss');
  sshowmss;
  FreeLibrary(H);
end;

end.
