unit Unit7;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, CommonKHS, CommonDll, StdCtrls;

type
  TForm7 = class(TForm)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form7: TForm7;

//function DoCheckup: PCHAR; stdcall; external 'Project5.dll';// name 'DoCheckup';

function DoCheckup: PCHAR; stdcall; external 'HISCommons.dll';// name 'DoCheckup';

implementation

{$R *.dfm}

procedure TForm7.Button1Click(Sender: TObject);
var
  MISC: TMISC;
  HNData: THNData;
  DOC: TDOC;
begin
  DoCheckup;
end;

end.
