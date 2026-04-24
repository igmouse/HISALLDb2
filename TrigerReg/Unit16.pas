unit Unit16;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, IdBaseComponent, IdComponent, IdTCPConnection,
  IdTCPClient, Buttons, DB, DBClient, MConnect, SConnect;

type
  TForm1 = class(TForm)
    IdTCPClient1: TIdTCPClient;
    Button1: TButton;
    BitBtn1: TBitBtn;
    SocketConnection1: TSocketConnection;
    cds_update: TClientDataSet;
    procedure Button1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
  cds_update.CommandText := 'insert into opt_request (op_cmp_cd, op_hn, op_local_hn, op_user_create) '+
                            'values(''1'', ''677'', ''sdfgsdfg'', ''54444'') ';
  cds_update.Execute;
  IdTCPClient1.Connect;
  IdTCPClient1.Disconnect;
end;

procedure TForm1.BitBtn1Click(Sender: TObject);
begin
  IdTCPClient1.Disconnect;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  SocketConnection1.Open;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  SocketConnection1.Close;
end;

end.
