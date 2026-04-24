unit Unit9;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBClient, DB, MConnect, SConnect;

type
  TForm9 = class(TForm)
    Button1: TButton;
    socket_conn: TSocketConnection;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
  end;

var
  Form9: TForm9;

implementation

//uses dmMasterUnit;

{$R *.dfm}

procedure TForm9.Button1Click(Sender: TObject);
Type
  TShowPrintQrCodeIPD = function(connect: TSocketConnection;  pPath, pType, pb_cmp_cd, pAN: olevariant): olevariant; stdcall;
var
  ShowPrintQrCodeIPD: TShowPrintQrCodeIPD;
  LibHandle: THandle;
  dlldata: OleVariant;
begin
  socket_conn.Connected := true;
  LibHandle := LoadLibrary(pchar(ExtractFilePath(ParamStr(0))+'PrintQRCodeIPD.dll'));
  try
    if LibHandle = 0 then
       messagedlg('Unable to Load PrintQRCodeIPD.dll',mterror,[mbok],0);
    @ShowPrintQrCodeIPD := GetProcAddress(LibHandle, 'ShowPrintQrCodeIPD');
    if not (@ShowPrintQrCodeIPD = nil) then
       dlldata := ShowPrintQrCodeIPD(socket_conn,
                               olevariant('043'),
                               olevariant('043'),
                               olevariant('2019010521'),
                               olevariant('01'));
  finally
    FreeLibrary(LibHandle);
  end;
end;

end.
