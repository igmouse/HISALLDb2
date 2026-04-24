program Test;



uses
  Forms,
  TestUnit in 'TestUnit.pas' {Form32},
  Unit1 in 'Unit1.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm32, Form32);
  //Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
