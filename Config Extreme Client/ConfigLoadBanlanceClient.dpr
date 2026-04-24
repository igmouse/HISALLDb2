program ConfigLoadBanlanceClient;

uses
  Forms,
  ConfigEXClientUnit in 'ConfigEXClientUnit.pas' {FrmConfigEXClient};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Config Xtreme Client';
  Application.CreateForm(TFrmConfigEXClient, FrmConfigEXClient);
  Application.Run;
end.
