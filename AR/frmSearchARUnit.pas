unit frmSearchARUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxContainer, cxLabel, cxTextEdit, cxPC, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Menus, StdCtrls, cxButtons, DBClient, CommonKHS, siComp;

type
  TfrmSearchAR = class(TForm)
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    pc_control: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    e_name: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    e_code: TcxTextEdit;
    cxLabel2: TcxLabel;
    b_search: TcxButton;
    cds_search: TClientDataSet;
    ds_search: TDataSource;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    siLang1: TsiLang;
    procedure b_searchClick(Sender: TObject);
    procedure e_codeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure b_okClick(Sender: TObject);
    procedure cxGrid1DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSearchAR: TfrmSearchAR;

function SearchAR: string;

implementation

uses dmMasterUnit;

{$R *.dfm}

function SearchAR: string;
begin
  frmSearchAR := TfrmSearchAR.Create(application);
  result := '';
  try
    if frmSearchAR.ShowModal=mrOk then
    begin
      result := frmSearchAR.cds_search.FieldByName('code').AsString;
      frmSearchAR.cds_search.Close;
    end;
  finally
    frmSearchAR.Free;
  end;
end;

procedure TfrmSearchAR.b_okClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmSearchAR.b_searchClick(Sender: TObject);
var
  s: string;
begin
  cds_search.Close;
  S := '';
  if trim(e_code.Text)<>'' then
  begin
    S := ' and (code like '+QtdStr(e_code.Text+'%', '')+')';
  end;

  if trim(e_name.Text)<>'' then
  begin
    S := ' and (name1 like '+QtdStr(e_name.Text+'%', '')+')';
  end;

  cds_search.CommandText := 'select code, name1 from bcar where 1=1'+S;
  cds_search.Open;
end;

procedure TfrmSearchAR.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  ModalResult := mrOk;
end;

procedure TfrmSearchAR.e_codeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(self.Handle, key, Shift);
end;

end.
