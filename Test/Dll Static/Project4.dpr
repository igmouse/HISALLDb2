program Project4;

uses
  Forms,
  Unit7 in 'Unit7.pas' {Form7},
  CommonKHS in '..\..\KHS Common\CommonKHS.pas',
  CommonDll in '..\..\KHS Common\CommonDll.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm7, Form7);
  Application.Run;
end.
