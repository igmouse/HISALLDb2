program AccountAppSQL;

uses
  Forms,
  mainf in 'mainf.pas' {main},
  AccountAppSQL_TLB in 'AccountAppSQL_TLB.pas',
  dataf in 'dataf.pas' {data: TRemoteDataModule} {data: CoClass};

{$R *.TLB}

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(Tmain, main);
  Application.Run;
end.
