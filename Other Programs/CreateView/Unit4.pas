unit Unit4;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, StdCtrls;

type
  TfrmLoadCreator = class(TForm)
    conn_source: TADOConnection;
    b_view: TButton;
    b_save: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Button1: TButton;
    e_source: TEdit;
    Button2: TButton;
    ADOQuery1: TADOQuery;
    SaveDialog1: TSaveDialog;
    b_function: TButton;
    Label3: TLabel;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure b_viewClick(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure b_functionClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    FString: TStringList;
    count: integer;
  end;

var
  frmLoadCreator: TfrmLoadCreator;

implementation

{$R *.dfm}

procedure TfrmLoadCreator.Button2Click(Sender: TObject);
begin
  e_source.Text := PromptDataSource(handle, conn_source.ConnectionString);
end;

procedure TfrmLoadCreator.FormCreate(Sender: TObject);
begin
  FString := TStringList.Create;
end;

procedure TfrmLoadCreator.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  FString.Free;
end;

procedure TfrmLoadCreator.b_viewClick(Sender: TObject);
begin
  ADOQuery1.SQL.Text := 'select viewname, text from syscat.views where viewschema=''DB2ADMIN'' ';
  ADOQuery1.Open;
  FString.Clear;
  ADOQuery1.First;
  count := ADOQuery1.RecordCount-1;
  Label1.Caption := FormatCurr('#,###', count);
  FString.Add('-- '+FormatCurr('#,###', count));
  while not ADOQuery1.Eof do
  begin
    FString.Add('drop view '+ADOQuery1.FieldByName('viewname').AsString+';');
    ADOQuery1.Next;
  end;
  FString.add('------------------------------------------');
  ADOQuery1.First;
  while not ADOQuery1.Eof do
  begin
    FString.Add(ADOQuery1.FieldByName('text').AsString+';');
    FString.Add('------------------------------------------');
    ADOQuery1.Next;
  end;
  ADOQuery1.Close;
  conn_source.Close;
end;

procedure TfrmLoadCreator.b_saveClick(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    FString.SaveToFile(SaveDialog1.FileName);
  end;
end;

procedure TfrmLoadCreator.Button1Click(Sender: TObject);
begin
  ADOQuery1.SQL.Text := 'select procname, text from syscat.procedures where procschema=''DB2ADMIN'' ';
  ADOQuery1.Open;
  FString.Clear;
  ADOQuery1.First;
  count := ADOQuery1.RecordCount-1;
  Label2.Caption := FormatCurr('#,###', count);
  FString.Add('-- '+FormatCurr('#,###', count));
  while not ADOQuery1.Eof do
  begin
    FString.Add('drop procedure '+ADOQuery1.FieldByName('procname').AsString+';');
    ADOQuery1.Next;
  end;
  FString.add('------------------------------------------');
  ADOQuery1.First;
  while not ADOQuery1.Eof do
  begin
    FString.Add(ADOQuery1.FieldByName('text').AsString+';');
    FString.Add('------------------------------------------');
    ADOQuery1.Next;
  end;
  ADOQuery1.Close;
  conn_source.Close;
end;

procedure TfrmLoadCreator.b_functionClick(Sender: TObject);
begin
  ADOQuery1.SQL.Text := 'select funcname, body from syscat.functions where funcschema=''DB2ADMIN'' ';
  ADOQuery1.Open;
  FString.Clear;
  ADOQuery1.First;
  count := ADOQuery1.RecordCount-1;
  Label3.Caption := FormatCurr('#,###', count);
  FString.Add('-- '+FormatCurr('#,###', count));
  while not ADOQuery1.Eof do
  begin
    FString.Add('drop function '+ADOQuery1.FieldByName('funcname').AsString+';');
    ADOQuery1.Next;
  end;
  FString.add('------------------------------------------');
  ADOQuery1.First;
  while not ADOQuery1.Eof do
  begin
    FString.Add(ADOQuery1.FieldByName('body').AsString+';');
    FString.Add('------------------------------------------');
    ADOQuery1.Next;
  end;
  ADOQuery1.Close;
  conn_source.Close;
end;

end.
