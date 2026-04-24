program CreateView;

uses
  Forms,
  Unit4 in 'Unit4.pas' {frmLoadCreator},
  CreateView_TLB in 'CreateView_TLB.pas',
  Unit2 in 'Unit2.pas' {Data: TRemoteDataModule} {Data: CoClass};

{$R *.TLB}

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfrmLoadCreator, frmLoadCreator);
  Application.Run;
end.
