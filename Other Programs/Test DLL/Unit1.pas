unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

procedure ShowSearchOPDCardPicture(OPDCardPictureServer,
  Title, CompanyCode, HN: PAnsiChar; Counts: Integer); external 'OPDCardPicture.dll';

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
//var
//  P: PAnsiChar;
//  OPDCardPictureServer: PAnsiChar;

begin
 // P := StrNew(PAnsiChar('CHANA'));
  //form1 := PForm(self);
  ShowSearchOPDCardPicture(PAnsiChar('http://172.16.16.80'), PAnsiChar('CHANA'), '1', PAnsiChar('2013000001'), 5);
end;

end.
