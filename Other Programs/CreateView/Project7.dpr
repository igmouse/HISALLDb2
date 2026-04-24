program Project7;

uses
  Forms,
  Unit4 in 'Unit4.pas' {frmLoadCreator};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfrmLoadCreator, frmLoadCreator);
  Application.Run;
end.
