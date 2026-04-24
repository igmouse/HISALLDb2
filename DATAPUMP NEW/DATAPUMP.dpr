program DATAPUMP;

uses
  Forms,
  Unit1 in 'Unit1.pas' {MainFrm},
  Unit6 in 'Unit6.pas' {Form6};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainFrm, MainFrm);
  Application.CreateForm(TForm6, Form6);
  Application.Run;
end.
