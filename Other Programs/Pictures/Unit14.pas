unit Unit14;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  PForm = ^TForm;

  TForm14 = class(TForm)
    Button1: TButton;
    Edit1: TEdit;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form14: TForm14;

  // procedure ShowSearchOPDCardPicture(Form: TForm; HN: PAnsiChar); external 'OPDCardPicture.dll'
  // procedure ShowSearchOPDCardPicture(OPDCardPictureServer: PAnsiChar; Title: PAnsiChar; HN: PAnsiChar; Pages: integer); external 'OPDCardPicture.dll';
procedure ShowSearchOPDCardPicture(OPDCardPictureServer, TypeId, DefaultTypeId, Title, CompanyCode,
  HN: PAnsiChar; Counts: Integer); external 'OPDCardPicture.dll';

implementation

{$R *.dfm}

procedure TForm14.Button1Click(Sender: TObject);
var
  uri, Title, CompanyCode, HN, DefaultTypeId: array [1 .. 255] of AnsiChar;
  typeId: array [1..1024] of AnsiChar;

begin
  StrCopy(@uri, PAnsiChar('http://172.16.16.80'));
  StrCopy(@Title, PAnsiChar('CHANA'));
  StrCopy(@CompanyCode, '1');
  StrCopy(@HN, PAnsiChar(AnsiString(edit1.Text)));
  StrCopy(@typeId, PAnsiChar('{"1":"OPD Card" , "2":"Ц╨бр","3":"Phar", "4":"Xray", "5":"Lab"}'));
  StrCopy(@DefaultTypeId, PAnsiChar(''));
  ShowSearchOPDCardPicture(@uri, @typeId, @DefaultTypeId, @Title, @CompanyCode, @HN, 5);
end;

end.
