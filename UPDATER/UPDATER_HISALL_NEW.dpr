program UPDATER_HISALL_NEW;

uses
  Forms,
  UntMain in 'UntMain.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Auto_Update';
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
