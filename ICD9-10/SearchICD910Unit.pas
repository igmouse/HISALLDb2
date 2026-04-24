unit SearchICD910Unit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxControls, StdCtrls, cxContainer, cxEdit, cxTextEdit,
  Menus, cxLookAndFeelPainters, cxButtons, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxMaskEdit, cxDropDownEdit, DBClient, dmMasterUnit, commonkhs,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  Ttmp= record
    cd,
    des: string;
  end; 
  TFrmSearchICQ109 = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    e_search: TcxTextEdit;
    Label1: TLabel;
    b_search: TcxButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cb_select: TcxComboBox;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cds_icd: TClientDataSet;
    ds_icd: TDataSource;
    procedure cxGrid1DBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure e_searchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure b_searchClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    ICD: boolean;
    procedure ICD10;
    procedure ICD9;
  end;

var
  FrmSearchICQ109: TFrmSearchICQ109;

function SearchICD(Search: string; ICDx: boolean=true): Ttmp;

implementation

{$R *.dfm}

{ TFrmSearchICQ109 }

function SearchICD(Search: string; ICDx: boolean=true): Ttmp;
var
  S: string;
begin
  if FrmSearchICQ109=nil then
    FrmSearchICQ109 := TFrmSearchICQ109.Create(application);
  FrmSearchICQ109.ICD := ICDx;
  Result.cd := '';
  Result.des := '';
  FrmSearchICQ109.e_search.Text := Search;
  //if Search<>'' then
  //begin
    if FrmSearchICQ109.ICD then
    begin
      FrmSearchICQ109.Caption := 'ค้นหาข้อมูล ICD 10';
      S := 'select pb_icd10_cd as pb_icd_cd, pb_icd10_des as pb_icd_des from pbm_icd10 where pb_icd10_cd='''+Search+'''';
    end
    else
    begin
      S := 'select pb_icd9_cd as pb_icd_cd, pb_icd9_des as pb_icd_des from pbm_icd9 where pb_icd9_cd='''+Search+'''';
      FrmSearchICQ109.Caption := 'ค้นหาข้อมูล ICD 9';
    end;
  //end;
  //else
  {begin
    if FrmSearchICQ109.ICD then
    begin
      FrmSearchICQ109.Caption := 'ค้นหาข้อมูล ICD 10';
      S := 'select pb_icd10_cd as pb_icd_cd, pb_icd10_des as pb_icd_des from pbm_icd10';
    end
    else
    begin
      S := 'select pb_icd9_cd as pb_icd_cd, pb_icd9_des as pb_icd_des from pbm_icd9';
      FrmSearchICQ109.Caption := 'ค้นหาข้อมูล ICD 9';
    end;
  end;}
  FrmSearchICQ109.cds_icd.Data := FrmSearchICQ109.cds_icd.DataRequest(S);
  if FrmSearchICQ109.ShowModal=mrOk then
  begin
    if FrmSearchICQ109.cds_icd.Active then
    begin
      Result.cd := FrmSearchICQ109.cds_icd.FieldByName('pb_icd_cd').AsString;
      Result.des := FrmSearchICQ109.cds_icd.FieldByName('pb_icd_des').AsString;
    end;  
  end;
end;

procedure TFrmSearchICQ109.ICD10;
var
  S: string;
begin
  if cb_select.ItemIndex=0 then
  begin
    S := 'select pb_icd10_cd as pb_icd_cd, pb_icd10_des as pb_icd_des from pbm_icd10 '; 
    if trim(e_search.Text)<>'' then
      S := S+'where pb_icd10_cd like '''+e_search.Text+'%''';
    cds_icd.Data := cds_icd.DataRequest(S);
  end
  else
  if cb_select.ItemIndex=1 then
  begin
    S := 'select pb_icd10_cd as pb_icd_cd, pb_icd10_des as pb_icd_des from pbm_icd10 ';
    if trim(e_search.Text)<>'' then
      S := S+'where pb_icd10_des like '''+e_search.Text+'%''';
    cds_icd.Data := cds_icd.DataRequest(S);
  end;
end;

procedure TFrmSearchICQ109.ICD9;
var
  S: string;
begin
  if cb_select.ItemIndex=0 then
  begin
    S := 'select pb_icd9_cd as pb_icd_cd, pb_icd9_des as pb_icd_des from pbm_icd9 ';
    if trim(e_search.Text)<>'' then
      S := S+'where pb_icd9_cd like '''+e_search.Text+'%''';
    cds_icd.Data := cds_icd.DataRequest(S);
  end
  else
  if cb_select.ItemIndex=1 then
  begin
    S := 'select pb_icd9_cd as pb_icd_cd, pb_icd9_des as pb_icd_des from pbm_icd9 ';
    if trim(e_search.Text)<>'' then
      S := S+'where pb_icd9_des like '''+e_search.Text+'%''';
    cds_icd.Data := cds_icd.DataRequest(S);
  end;
end;

procedure TFrmSearchICQ109.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  if cds_icd.Active then
  begin
    ModalResult := mrOk;
  end;
end;

procedure TFrmSearchICQ109.e_searchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       if ICD then
                         ICD10
                       else
                         ICD9;
                     end;
          VK_UP: begin
                   if cds_icd.Active then
                     cds_icd.Prior;
                 end;
          VK_DOWN: begin
                   if cds_icd.Active then
                     cds_icd.Next;
                 end;
        end;
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       if cds_icd.Active then
                         ModalResult := mrOk;   
                     end; 
        end;         

                 
end;

procedure TFrmSearchICQ109.b_searchClick(Sender: TObject);
begin
  if ICD then
    ICD10
  else
    ICD9;
end;

procedure TFrmSearchICQ109.FormShow(Sender: TObject);
begin
  e_search.SetFocus;
end;

procedure TFrmSearchICQ109.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_ESCAPE: begin
                       ModalResult := mrCancel;
                     end;
        end;
end;

end.
