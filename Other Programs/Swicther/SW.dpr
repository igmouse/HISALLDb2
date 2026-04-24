program SW;

uses
  Forms,
  Unit1 in 'C:\Program Files\Borland\Delphi7\Projects\Unit1.pas' {FrmSwicther};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFrmSwicther, FrmSwicther);
  Application.Run;
end.
