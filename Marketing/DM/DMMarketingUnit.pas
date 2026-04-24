unit DMMarketingUnit;

interface

uses
  SysUtils, Classes, DB, DBClient;

type
  Tdm_marketing = class(TDataModule)
    ds_ampr: TDataSource;
    cds_ampr: TClientDataSet;
    cds_prov: TClientDataSet;
    ds_prov: TDataSource;
    cds_dist: TClientDataSet;
    ds_dist: TDataSource;
    ds_ctry: TDataSource;
    cds_ctry: TClientDataSet;
    ds_ar: TDataSource;
    cds_ar: TClientDataSet;
    cds_update: TClientDataSet;
    cds_mastertype: TClientDataSet;
    ds_mastertype: TDataSource;
    Qcount: TClientDataSet;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dm_marketing: Tdm_marketing;  
implementation

{$R *.dfm}

end.
