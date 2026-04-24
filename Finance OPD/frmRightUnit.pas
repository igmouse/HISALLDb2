unit frmRightUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, StdCtrls, Menus, cxLookAndFeelPainters, cxButtons,
  cxPC, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxNavigator,
  cxDBNavigator, ActnList, dxmdaset, Grids, DBGrids, cxLookAndFeels,
  cxDBEdit, cxButtonEdit, HisComboBox, cxDBExtLookupComboBox, siComp,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, DBClient;

type
  TfrmRight = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    g_split_order: TcxGrid;
    g_split_orderDBTableView1: TcxGridDBTableView;
    g_split_orderDBTableView1Column1: TcxGridDBColumn;
    g_split_orderDBTableView1Column2: TcxGridDBColumn;
    g_split_orderLevel1: TcxGridLevel;
    b_add: TcxButton;
    b_edit: TcxButton;
    al_main: TActionList;
    at_add: TAction;
    at_edit: TAction;
    b_exit: TcxButton;
    at_exit: TAction;
    at_save: TAction;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    at_cancel: TAction;
    g_split_orderDBTableView1Column4: TcxGridDBColumn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cb_doc_type: TcxDBLookupComboBox;
    cb_rigth: THisDBButtonEdit;
    e_rigth: TcxTextEdit;
    e_ar: TcxTextEdit;
    cb_ar: THisDBButtonEdit;
    g_split_orderDBTableView2: TcxGridDBTableView;
    g_split_orderDBTableView2Column1: TcxGridDBColumn;
    g_split_orderDBTableView2Column2: TcxGridDBColumn;
    g_split_orderDBTableView3: TcxGridDBTableView;
    g_split_orderDBTableView3Column1: TcxGridDBColumn;
    g_split_orderDBTableView3Column2: TcxGridDBColumn;
    g_split_orderDBTableView3Column3: TcxGridDBColumn;
    siLang1: TsiLang;
    cds_update: TClientDataSet;
    procedure at_addExecute(Sender: TObject);
    procedure at_editExecute(Sender: TObject);
    procedure at_saveExecute(Sender: TObject);
    procedure at_cancelExecute(Sender: TObject);
    procedure b_exitClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cb_rigthPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    md_rigth: TdxMemData;    
  end;

//procedure frmRightExec()

implementation

uses FinOrderRigthUnit, dmMasterUnit;

{$R *.dfm}


procedure TfrmRight.at_addExecute(Sender: TObject);
begin
  at_cancel.Enabled := true;
  at_save.Enabled := true;
  at_edit.Enabled := false;
  at_add.Enabled  := false;
  md_rigth.Append;
  g_split_order.Enabled := false;
  if self.Showing then
  begin
    //g_split_order.SetFocus;
    //cb_rigth.se
  end;  
end;

procedure TfrmRight.at_editExecute(Sender: TObject);
begin
  at_cancel.Enabled := true;
  at_save.Enabled := true;
  at_edit.Enabled := false;
  at_add.Enabled  := false;
  md_rigth.Edit;
  g_split_order.Enabled := true;
  if self.Showing then
  begin
    g_split_order.SetFocus;
  end;
end;

procedure TfrmRight.at_saveExecute(Sender: TObject);
begin
  cds_update.Close;
  cds_update.CommandText := 'select fn_pay_cd1 from fnm_pay where fn_pay_cd='''+md_rigth.FieldByName('fn_pay_cd').AsString+'''';
  cds_update.Open;
  if trim(cds_update.FieldByName('fn_pay_cd1').AsString)<>'001' then  
  begin
    if trim(md_rigth.FieldByName('fn_ar_cd').AsString)='' then
    begin
      MessageDlg('ไม่มีบริษัทลูกหนี้', mtError, [mbOK], 0);
      cds_update.Close;
      exit;
    end;
  end;
  cds_update.Close;

  at_cancel.Enabled := false;
  at_save.Enabled := false;
  at_edit.Enabled := true;
  at_add.Enabled  := true;
  g_split_order.Enabled := true;
  md_rigth.Post;
end;

procedure TfrmRight.at_cancelExecute(Sender: TObject);
begin
  at_cancel.Enabled := false;
  at_save.Enabled := false;
  at_edit.Enabled := true;
  at_add.Enabled  := true;
  g_split_order.Enabled := true;
  md_rigth.Cancel;
end;

procedure TfrmRight.b_exitClick(Sender: TObject);
begin
  close;
end;

procedure TfrmRight.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
  M: TModalResult;
begin
  if FinOrderRigthFrm.md_rigth.State<>dsBrowse then
  begin
    M := MessageDlg('คุณต้องการจะบันทึกหรือใม่', mtWarning, [mbYes, mbNo, mbCancel], 0);
    if M = mrYes then
    begin
      FinOrderRigthFrm.md_rigth.Post;
      CanClose := true;
    end
    else
    if M = mrNo then
    begin
      FinOrderRigthFrm.md_rigth.Cancel;
      CanClose := true;
    end
    else
    begin
      CanClose := false;
    end;
    
  end;
end;

procedure TfrmRight.cb_rigthPropertiesChange(Sender: TObject);
begin
  if (FinOrderRigthFrm.md_rigth.State = dsEdit)	or (FinOrderRigthFrm.md_rigth.State = dsInsert) then
  begin
    //FinOrderRigthFrm.md_rigth.Edit;
    FinOrderRigthFrm.md_rigth.FieldByName('fn_doc_type').AsString := FinOrderRigthFrm.cds_rigth.FieldByName('fn_pay_cd1').AsString;
    //FinOrderRigthFrm.md_rigth.Post;
  end;
  if (FinOrderRigthFrm.md_rigth.State = dsBrowse) then
  begin
    FinOrderRigthFrm.md_rigth.Edit;
    FinOrderRigthFrm.md_rigth.FieldByName('fn_doc_type').AsString := FinOrderRigthFrm.cds_rigth.FieldByName('fn_pay_cd1').AsString;
  end; 

end;

end.
