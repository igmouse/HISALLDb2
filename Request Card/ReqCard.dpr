program ReqCard;

uses
  Forms,
  MainUnit in 'MainUnit.pas' {FrmSearchResult},
  CommonKHS in '..\..\KHS Common\CommonKHS.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'ขอบัตร';
  Application.CreateForm(TFrmSearchResult, FrmSearchResult);
  Application.Run;
end.
