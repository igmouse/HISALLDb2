program AppAR;

uses
  Forms,
  MainUnit in 'MainUnit.pas' {frmAppAR},
  AppAR_TLB in 'AppAR_TLB.pas',
  DataUnit in 'DataUnit.pas' {Data: TRemoteDataModule} {Data: CoClass};

{$R *.TLB}

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmAppAR, frmAppAR);
  Application.Run;
end.
