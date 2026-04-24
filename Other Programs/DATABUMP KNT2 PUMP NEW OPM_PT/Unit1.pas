unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, StdCtrls, Buttons, AdvMemo, AdvmSQLS, Grids, DBGrids, Unit2;

type
  TDatapumb = class(TForm)
    e_source: TEdit;
    BitBtn1: TBitBtn;
    conn_source: TADOConnection;
    e_dist: TEdit;
    BitBtn2: TBitBtn;
    conn_dist: TADOConnection;
    AdvMemo1: TAdvMemo;
    AdvSQLMemoStyler1: TAdvSQLMemoStyler;
    DBGrid1: TDBGrid;
    ado_source: TADOQuery;
    Button1: TButton;
    ds_source: TDataSource;
    Button2: TButton;
    Label1: TLabel;
    Label2: TLabel;
    adosto_dist: TADOStoredProc;
    e_filltable: TEdit;
    Button3: TButton;
    ado_dist: TADOQuery;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    TS: Thread1;
  end;

var
  Datapumb: TDatapumb;

implementation

{$R *.dfm}

procedure TDatapumb.BitBtn1Click(Sender: TObject);
begin
  conn_source.Close;
  e_source.Text := PromptDataSource(handle, conn_source.ConnectionString);
  conn_source.ConnectionString := e_source.Text;
end;

procedure TDatapumb.FormCreate(Sender: TObject);
begin
  e_source.Text := conn_source.ConnectionString;
  e_dist.Text := conn_source.ConnectionString;
  TS := Thread1.Create(true);
end;

procedure TDatapumb.BitBtn2Click(Sender: TObject);
begin
  conn_dist.close;
  e_dist.Text := PromptDataSource(handle, conn_dist.ConnectionString);
  conn_dist.ConnectionString := e_dist.Text;
end;

procedure TDatapumb.Button1Click(Sender: TObject);
begin
  //
  ado_source.close;
  ado_source.SQL := TStrings(AdvMemo1.Lines);
  ado_source.Open;
  Label1.Caption := FormatCurr('Source count #,##0 records', ado_source.RecordCount);
end;

procedure TDatapumb.Button2Click(Sender: TObject);
begin
  TS.Resume;
end;

procedure TDatapumb.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  TS.Terminate;
  TS.free;
end;

procedure TDatapumb.Button3Click(Sender: TObject);
begin
  TS.Suspend;
end;

end.
