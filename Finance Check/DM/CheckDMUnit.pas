unit CheckDMUnit;

interface

uses
  SysUtils, Classes, DB, DBClient;

type
  Tdm_check = class(TDataModule)
    cds_lab_h: TClientDataSet;
    ds_lab_h: TDataSource;
    cds_lab_d: TClientDataSet;
    ds_lab_d: TDataSource;
    cds_xray_h: TClientDataSet;
    ds_xray_h: TDataSource;
    cds_xray_d: TClientDataSet;
    ds_xray_d: TDataSource;
    cds_ph_h: TClientDataSet;
    ds_ph_h: TDataSource;
    cds_ph_d: TClientDataSet;
    ds_ph_d: TDataSource;
    cds_dental_h: TClientDataSet;
    ds_dental_h: TDataSource;
    cds_dental_d: TClientDataSet;
    ds_dental_d: TDataSource;
    cds_sv_h: TClientDataSet;
    ds_sv_h: TDataSource;
    cds_sv_d: TClientDataSet;
    ds_sv_d: TDataSource;
    cds_or_h: TClientDataSet;
    ds_or_h: TDataSource;
    cds_or_d: TClientDataSet;
    ds_or_d: TDataSource;
    cds_py_h: TClientDataSet;
    ds_py_h: TDataSource;
    cds_py_d: TClientDataSet;
    ds_py_d: TDataSource;
    cds_ky_h: TClientDataSet;
    ds_ky_h: TDataSource;
    cds_ky_d: TClientDataSet;
    ds_ky_d: TDataSource;
    cds_ph_orh: TClientDataSet;
    ds_ph_orh: TDataSource;
    cds_ph_ord: TClientDataSet;
    ds_ph_ord: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dm_check: Tdm_check;

implementation

uses dmMasterUnit;

{$R *.dfm}

end.
