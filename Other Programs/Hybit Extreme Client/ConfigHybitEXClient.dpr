program ConfigHybitEXClient;

uses
  Forms,
  ConfigHybitEXClientUnit in 'ConfigHybitEXClientUnit.pas' {FrmConfigHybitEXClient};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Config Hybit Xtreme Client';
  Application.CreateForm(TFrmConfigHybitEXClient, FrmConfigHybitEXClient);
  Application.Run;
end.
