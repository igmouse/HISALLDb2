unit MasterUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ExtCtrls, cxPC, StdCtrls, cxContainer, commonkhs, 
  cxTextEdit, cxDBEdit, Menus, cxLookAndFeelPainters, cxButtons, ActnList;

type
  TfraMaster = class(TFrame)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    g_masterDBTableView1: TcxGridDBTableView;
    g_masterLevel1: TcxGridLevel;
    g_master: TcxGrid;
    Panel2: TPanel;
    b_save: TcxButton;
    b_delete: TcxButton;
    b_edit: TcxButton;
    b_insert: TcxButton;
    b_post: TcxButton;
    al_master: TActionList;
    at_add: TAction;
    at_delete: TAction;
    at_cancel: TAction;
    at_post: TAction;
    at_save: TAction;
    at_edit: TAction;
    b_cancel: TcxButton;
    procedure at_addExecute(Sender: TObject);
    procedure at_editExecute(Sender: TObject);
    procedure at_cancelExecute(Sender: TObject);
    procedure at_postExecute(Sender: TObject);
    procedure at_saveExecute(Sender: TObject);
  private
    { Private declarations }
    FNevigator: TNevigator;
    FOwner: TComponent;
    procedure SetNevigator(const Value: TNevigator);
  public
    { Public declarations }
    FForm: TForm;
    constructor Create(AOwner: TComponent); override;
    procedure Loaded; override;
    property Nevigator: TNevigator read FNevigator write SetNevigator;
  end;

implementation

{$R *.dfm}

constructor TfraMaster.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FOwner := AOwner;
  FNevigator := ntNone;
end;

procedure TfraMaster.Loaded;
begin
  FForm := TForm(FOwner);
  inherited Loaded;
end;

procedure TfraMaster.at_addExecute(Sender: TObject);
begin
  at_add.Enabled := false;
  at_edit.Enabled := false;
  //at_delete.Enabled := false;
  at_post.Enabled := true;
  at_save.Enabled := true;
  at_cancel.Enabled := true;
  g_master.Enabled := false;
  Nevigator := ntAdd;
end;

procedure TfraMaster.at_editExecute(Sender: TObject);
begin
  at_add.Enabled := false;
  at_edit.Enabled := false;
  //at_delete.Enabled := false;
  at_post.Enabled := true;
  at_save.Enabled := true;
  at_cancel.Enabled := true;
  g_master.Enabled := false;
  Nevigator := ntEdit;
end;

procedure TfraMaster.at_cancelExecute(Sender: TObject);
begin
  at_add.Enabled := true;
  at_edit.Enabled := true;
  //at_delete.Enabled := true;
  at_post.Enabled := false;
  at_save.Enabled := false;
  at_cancel.Enabled := false;
  g_master.Enabled := true;
end;

procedure TfraMaster.at_postExecute(Sender: TObject);
begin
  at_add.Enabled := true;
  at_edit.Enabled := true;
  //at_delete.Enabled := true;
  at_post.Enabled := false;
  at_save.Enabled := false;
  at_cancel.Enabled := false;
  g_master.Enabled := true;
end;

procedure TfraMaster.at_saveExecute(Sender: TObject);
begin
  at_save.Enabled := false;
  Nevigator := ntNone;
end;

procedure TfraMaster.SetNevigator(const Value: TNevigator);
begin
  if Value<>FNevigator then
    FNevigator := Value;       
end;

end.
