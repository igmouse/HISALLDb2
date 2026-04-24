unit PrintServerUnit;

interface

uses
  SysUtils, Classes, DB, DBClient, ppComm, ppRelatv, ppDB, ppDBPipe,
  ppProd, ppClass, ppReport, ppBands, ppCache, MConnect, SConnect,
  CommonKHS, CommonDll, ppCtrls, ppParameter, ppModule, raCodMod, ppPrnabl,
  ppStrtch, ppSubRpt;

type
  Tdm_printsever = class(TDataModule)
    cds_h1: TClientDataSet;
    cds_d1: TClientDataSet;
    pl_h1: TppDBPipeline;
    ds_h1: TDataSource;
    ds_d1: TDataSource;
    rp1: TppReport;
    pl_d1: TppDBPipeline;
    ppParameterList1: TppParameterList;
    ppHeaderBand1: TppHeaderBand;
    ppLabel1: TppLabel;
    ppDBText2: TppDBText;
    ppLabel2: TppLabel;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppLabel3: TppLabel;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppDBText7: TppDBText;
    ppDBText9: TppDBText;
    ppDBText11: TppDBText;
    ppLabel6: TppLabel;
    ppDBText10: TppDBText;
    ppDBText12: TppDBText;
    ppDetailBand1: TppDetailBand;
    ppSubReport1: TppSubReport;
    ppChildReport1: TppChildReport;
    ppTitleBand1: TppTitleBand;
    ppDBText8: TppDBText;
    ppDetailBand2: TppDetailBand;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppDBText1: TppDBText;
    ppSummaryBand1: TppSummaryBand;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppFooterBand1: TppFooterBand;
    ppLabel10: TppLabel;
    ppLine3: TppLine;
    ppLabel11: TppLabel;
    ppLine4: TppLine;
    ppPageStyle1: TppPageStyle;
    raCodeModule2: TraCodeModule;
    rp: TppReport;
    ppLabel9: TppLabel;
    ppDBCalc1: TppDBCalc;
    ppParameterList2: TppParameterList;
    ppHeaderBand2: TppHeaderBand;
    ppLabel7: TppLabel;
    ppDBText21: TppDBText;
    ppDBText22: TppDBText;
    ppLabel15: TppLabel;
    ppDetailBand3: TppDetailBand;
    ppSubReport2: TppSubReport;
    ppChildReport2: TppChildReport;
    ppTitleBand2: TppTitleBand;
    ppDBText23: TppDBText;
    ppDetailBand4: TppDetailBand;
    ppDBText24: TppDBText;
    ppDBText25: TppDBText;
    ppDBText26: TppDBText;
    ppSummaryBand2: TppSummaryBand;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppFooterBand2: TppFooterBand;
    ppPageStyle2: TppPageStyle;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppLabel17: TppLabel;
    ppLine1: TppLine;
    ppLabel18: TppLabel;
    ppLine2: TppLine;
    ppLabel16: TppLabel;
    ppDBCalc2: TppDBCalc;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

//var
  //dm_printsever: Tdm_printsever;

function NestPrintServer(MICS: TMISC; PRT: TPRT): boolean; stdcall;

implementation

{$R *.dfm}

function NestPrintServer(MICS: TMISC; PRT: TPRT): boolean; stdcall;
var
  //acompany, aaddress: TppLabel;
  dm_printsever: Tdm_printsever;
begin
  dm_printsever := Tdm_printsever.Create(nil);
  try
    with dm_printsever do
    begin
      cds_h1.RemoteServer := MICS.RemoteServer;
      cds_h1.ProviderName := 'dsp_nest';
      if (trim(StrPas(PRT.command_str1)) <> '') then
      begin
        cds_h1.CommandText := StrPas(PRT.command_str1);
        cds_h1.Data := cds_h1.DataRequest(cds_h1.CommandText);
        cds_d1.DataSetField := TDataSetField(cds_h1.Fields[cds_h1.Fields.Count-1]);
        rp.Template.FileName := StrPas(PRT.AFile);
        rp.Template.LoadFromFile;
        rp.DeviceType := StrPas(PRT.DeviceType);
        rp.PrintReport;
      end;
    end;
  finally
    result := true;
    dm_printsever.Free;
  end;
end;

end.
