program Project1;

uses
  Forms,
  Unit1 in 'Unit1.pas' {Datapumb},
  Unit2 in 'Unit2.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TDatapumb, Datapumb);
  Application.Run;
end.
