unit PrintAs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBClient, MConnect, SConnect, StdCtrls, Grids, DBGrids,
  ppPrnabl, ppClass, ppCtrls, ppBands, ppCache, ppProd, ppReport, ppComm,
  ppRelatv, ppDB, ppDBPipe, ppFormWrapper, ppRptExp, ppStrtch, ppSubRpt;

type
  TForm4 = class(TForm)
    ClientDataSet1: TClientDataSet;
    DataSource1: TDataSource;
    ClientDataSet2: TClientDataSet;
    DataSource2: TDataSource;
    SocketConnection1: TSocketConnection;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    Button1: TButton;
    ppDBPipeline1: TppDBPipeline;
    ppDBPipeline2: TppDBPipeline;
    ppReport1: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppSubReport1: TppSubReport;
    ppChildReport1: TppChildReport;
    ppTitleBand1: TppTitleBand;
    ppDetailBand2: TppDetailBand;
    ppSummaryBand1: TppSummaryBand;
    ppDBText6: TppDBText;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText7: TppDBText;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation

{$R *.dfm}

procedure TForm4.Button1Click(Sender: TObject);
var
  Str1, Str2: string;
begin
  SocketConnection1.Open;
  Str1 := '"select * from fnt_recept_head where pb_cmp_cd=''1'' and ((fn_doc_no=''2006000001'' and fn_doc_type=''001'') or (fn_doc_no=''2006000001'' and fn_doc_type=''003'')) "';
  Str2 := ';"select * from fnt_recept_detail where pb_cmp_cd=:pb_cmp_cd and fn_doc_no=:fn_doc_no and fn_doc_type=:fn_doc_type "';
  ////str2 := '';
  ClientDataSet1.Data := ClientDataSet1.DataRequest(Olevariant(str1+str2));
  ClientDataSet2.DataSetField := TDataSetField(ClientDataSet1.Fields[ClientDataSet1.Fields.Count-1]);
  ppReport1.Print;
  SocketConnection1.close;
end;

end.
