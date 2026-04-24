unit Unit3;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBClient, MConnect, SConnect, StdCtrls, ExtCtrls, Grids,
  DBGrids;

type
  TForm3 = class(TForm)
    sd_connect: TSocketConnection;
    cds_user: TClientDataSet;
    ds_user: TDataSource;
    cds_clone: TClientDataSet;
    ds_clone: TDataSource;
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    Button1: TButton;
    DBGrid2: TDBGrid;
    Button2: TButton;
    Label1: TLabel;
    Button3: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form3: TForm3;

implementation

{$R *.dfm}

procedure TForm3.Button1Click(Sender: TObject);
begin
  sd_connect.Open;
  cdS_user.Data := cds_user.DataRequest('select * from scm_user');
  cds_clone.CloneCursor(cdS_user, true);
  label1.Caption := inttostr(cds_clone.RecordCount);
  sd_connect.Close;
end;

procedure TForm3.Button2Click(Sender: TObject);
begin
  sd_connect.Open;
  cdS_user.Data := cds_user.DataRequest('select * from scm_user');
  cds_clone.CloneCursor(cdS_user, false);
  label1.Caption := inttostr(cds_clone.RecordCount);
  sd_connect.Close;
end;

procedure TForm3.Button3Click(Sender: TObject);
begin
  sd_connect.Open;
  cdS_user.Data := cds_user.DataRequest('select * from scm_user');
  cds_clone := TClientDataSet(cds_user.CloneSource);
  label1.Caption := inttostr(cds_clone.RecordCount);
  sd_connect.Close;
end;

end.
