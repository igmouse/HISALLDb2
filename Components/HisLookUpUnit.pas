unit HisLookUpUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, ActnList, XPStyleActnCtrls, ActnMan,
  StdCtrls, cxContainer, cxTextEdit, ToolWin, ActnCtrls, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxPC, DBClient, Menus,
  cxLookAndFeelPainters, cxButtons, ExtCtrls, cxMaskEdit, cxDropDownEdit,
  dxStatusBar, cxNavigator, cxLookAndFeels, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxStatusBarPainter;

type
  //THisComboBox = class;

  THisLookupFrm = class(TForm)
    Panel1: TPanel;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    g_searchDBTableView1: TcxGridDBTableView;
    g_searchLevel1: TcxGridLevel;
    g_search: TcxGrid;
    l_search: TLabel;
    cb_serach_by: TcxComboBox;
    l_search_by: TLabel;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    dxStatusBar1: TdxStatusBar;
    Timer1: TTimer;
    cxLookAndFeelController1: TcxLookAndFeelController;
    e_search: TcxTextEdit;
    g_searchDBTableView1Column1: TcxGridDBColumn;
    procedure FormDeactivate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FSpaceFrom: boolean;
    FStoreList: TStringList;
    FSearchBy: string;
    FSearchDef: string;
    FSearchValue: TStringList;
    procedure SetSpaceFrom(const Value: boolean);
    //function GetSearechBy: string;
    procedure SetSearchDef(const value: string);
  public
    FValueList: TStringList;
    FSearchOldValue: string;
    FSearchOldIndex: integer;
    property SpaceFrom: boolean read FSpaceFrom write SetSpaceFrom;
    property SearchDef: string read FSearchDef write SetSearchDef;
  end;

implementation

{$R *.dfm}
uses CommonKhs;

{ THisLookupFrm }

procedure THisLookupFrm.FormDeactivate(Sender: TObject);
var
  i: integer;
begin
  if g_searchDBTableView1.DataController.DataSource=nil then
  begin
    hide;
  end;
  FSearchOldValue := e_search.Text;
  FSearchOldIndex := cb_serach_by.ItemIndex;
  hide;  
end;

procedure THisLookupFrm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  i: integer;
  Str: string;
begin
  if (Key=VK_F1) or (Key=VK_F2) or (Key=VK_F3) or (Key=VK_F4) or
     (Key=VK_F5) or (Key=VK_F6) or (Key=VK_F7) then
  for i:=0 to g_searchDBTableView1.ColumnCount-1 do
  begin
    g_searchDBTableView1.Columns[i].SortOrder := cxCustomData.soNone;
    //g_searchDBTableView1.Columns[i].GroupIndex := -1;
    //g_searchDBTableView1.Columns[i].SortIndex := -1;
  end;
  case Key of
    VK_F1 : begin
              if cb_serach_by.Properties.Items.Count>-1 then
              begin
                cb_serach_by.ItemIndex := 0;
                g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortOrder := soAscending;
                //Str := FValueList[cb_serach_by.ItemIndex];
                //TClientDataSet(g_searchDBTableView1.DataController.DataSource.DataSet).IndexFieldNames := Str;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].GroupIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //Search;
              end
            end;
    VK_F2 : begin
              if cb_serach_by.Properties.Items.Count>0 then
              begin
                cb_serach_by.ItemIndex := 1;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //Search;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].GroupIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortOrder := soAscending;
                //Str := FValueList[cb_serach_by.ItemIndex];
                //TClientDataSet(g_searchDBTableView1.DataController.DataSource.DataSet).IndexFieldNames := Str;
              end
            end;
    VK_F3 : begin
              if cb_serach_by.Properties.Items.Count>1 then
              begin
                cb_serach_by.ItemIndex := 2;
                g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortOrder := soAscending;
                //Str := FValueList[cb_serach_by.ItemIndex];
                //TClientDataSet(g_searchDBTableView1.DataController.DataSource.DataSet).IndexFieldNames := Str;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].GroupIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //Search;
              end
            end;
    VK_F4 : begin
              if cb_serach_by.Properties.Items.Count>2 then
              begin
                cb_serach_by.ItemIndex := 3;
                g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortOrder := soAscending;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].GroupIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //Search;
              end
            end;
    VK_F5 : begin
              if cb_serach_by.Properties.Items.Count>3 then
              begin
                cb_serach_by.ItemIndex := 4;
                g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortOrder := soAscending;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].GroupIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //Search;
              end
            end;
    VK_F6 : begin
              if cb_serach_by.Properties.Items.Count>4 then
              begin
                cb_serach_by.ItemIndex := 5;
                g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortOrder := soAscending;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].GroupIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //Search;
              end
            end;
    VK_F7 : begin
              if cb_serach_by.Properties.Items.Count>5 then
              begin
                cb_serach_by.ItemIndex := 6;
                g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortOrder := soAscending;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].GroupIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //g_searchDBTableView1.Columns[cb_serach_by.ItemIndex].SortIndex := 0;
                //Search;
              end
            end;
    VK_ESCAPE: begin
                 hide;
               end;
  end;
end;

procedure THisLookupFrm.SetSpaceFrom(const Value: boolean);
begin
  if FSpaceFrom<>Value then
  begin
    FSpaceFrom := Value;
    if FSpaceFrom then
    begin
      //FInteval := 10;
      AlphaBlendValue := 255;
      Timer1.Enabled := true;
    end;
  end;
end;

procedure THisLookupFrm.Timer1Timer(Sender: TObject);
begin
  if AlphaBlendValue>=255 then
  begin
    //FInteval := 10;
    Timer1.Enabled := false;
    SpaceFrom := false;
    AlphaBlendValue := 255;
    exit;
  end;
  //FInteval := FInteval+10;
  AlphaBlendValue := AlphaBlendValue + 5;
end;

procedure THisLookupFrm.FormCreate(Sender: TObject);
begin
  AlphaBlendValue := 100;
  SpaceFrom := false;
  FSearchOldValue := '';
  FSearchOldIndex := -1;
  //FSearchValue := TStringList.Create;
  //FStoreList := TStringList.Create;
end;

procedure THisLookupFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  //FSearchValue.Free;
  //FStoreList.Free;
end;

procedure THisLookupFrm.SetSearchDef(const value: string);
begin
  if FSearchDef<>value then
  begin
    FSearchDef := value;
  end;
end;

end.
