unit HisComboBox;

interface

uses
  windows, SysUtils, Variants, Classes, Graphics, Controls, Types, Forms, Messages,
  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, ActnList, XPStyleActnCtrls, ActnMan,
  StdCtrls, cxContainer, cxTextEdit, ToolWin, ActnCtrls, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxPC, DBClient,
  cxDropDownEdit, HisLookUpUnit, DBCtrls, cxButtonEdit, cxDBEdit, siComp;

type
  THISStoreProperties = class(TPersistent)
  private
    FFieldStr: string;
    procedure SetFieldStr(const Value: string);
  protected
    constructor Create;
    destructor Destroy; override;
  public
    property FieldStr: string read FFieldStr write SetFieldStr;
  published
  end;

  THISProperties = class(TPersistent)
  private
    FDataLink: TDataLink;
    FLookup: TcxTextEdit;
    FsiLangLink: TsiLang;
    FFieldsName, FFieldsCaption: string;
    FDropDownWidth, FDropDownHeight: integer;
    FPrimaryKeyValue: OleVariant;
    FPrimaryKey: string;
    FReturnValue: string;
    FFieldsHeaderWidth: string;
    FCommandDef: string;
    FNextEnter: boolean;
    FLookupField: string;
    FFieldsEngCaption: string;
    FDefaultSearch: integer;
    FFilterStr: string;
    function GetDataSource: TDataSource;
    procedure SetDataSource(Value: TDataSource);
    procedure SetLookup(Value: TcxTextEdit);
    procedure SetFieldsCaption(const Value: string);
    procedure SetFieldsName(const Value: string);
    procedure SetReturnValue(const Value: string);
    procedure SetFieldsHeaderWidth(const Value: string);
    procedure SetCommandDef(const Value: string);
    procedure SetDropDownWidth(const Value: integer);
    procedure SetDropDownHeight(const Value: integer);
    procedure SetPrimaryKeyValue(const Value: OleVariant);
    procedure SetPrimaryKey(const Value: string);
    procedure SetNextEnter(const Value: boolean);
    procedure SetLookupField(const Value: string);
    procedure SetFieldsEngCaption(const Value: string);
    procedure SetsiLangLink(Value: TsiLang);
    procedure SetDefaultSearch(const Value: integer);
    procedure SetFilterStr(const Value: string);
  protected

  public
    constructor Create;
    destructor Destroy; override;
  published
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property Lookup: TcxTextEdit read FLookup write SetLookup;
    property siLangLink: TsiLang read FsiLangLink write SetsiLangLink;
    property FieldsName: string read FFieldsName write SetFieldsName;
    property FieldsCaption: string read FFieldsCaption write SetFieldsCaption;
    property FieldsEngCaption: string read FFieldsEngCaption write SetFieldsEngCaption;
    property ReturnValue: string read FReturnValue write SetReturnValue;
    property FieldsHeaderWidth: string read FFieldsHeaderWidth write SetFieldsHeaderWidth;
    property DropDownWidth: integer read FDropDownWidth write SetDropDownWidth;
    property DropDownHeight: integer read FDropDownHeight write SetDropDownHeight;
    property CommandDef: string read FCommandDef write SetCommandDef;
    property PrimaryKeyValue: OleVariant read FPrimaryKeyValue write SetPrimaryKeyValue;
    property PrimaryKey: string read FPrimaryKey write SetPrimaryKey;
    property NextEnter: boolean read FNextEnter write SetNextEnter;
    property LookupField: string read FLookupField write SetLookupField;
    property DefaultSearch: integer read FDefaultSearch write SetDefaultSearch;
    property FilterStr: string read FFilterStr write SetFilterStr;
  end;

  TCustomHisButtonEdit = class(TcxCustomButtonEdit)
  private
    { Private declarations }
    SelfOwner: TComponent;
    FOwnerForm: TForm;
    FLoopupCmp: string;
    FLookup: TcxTextEdit;
    FHisLookupFrm: THisLookupFrm;
    FHISProperties: THisProperties;
    FValueList: TStringList;
    FStoreValue: string;
    //FStoreValue: string;
    procedure DropDown;
    procedure HisComboBoxPropertiesChange(Sender: TObject);
    procedure e_searchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SetDatabaseText; virtual;
    procedure g_searchDBTableView1DblClick(Sender: TObject);
    procedure g_searchDBTableView1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure HisButtonEditPropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure HisButtonEditPropertiesChange(Sender: TObject);
    procedure GetFieldName;
    procedure ShowLookup(R: TRect);
    procedure SetStoreValue(const Value: string);
  protected
    { Protected declarations }

    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure DoExit; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure Loaded; override;
  public
    { Public declarations }
    procedure ExitControl;
    property HISProperties: THisProperties read FHisProperties write FHisProperties;
    property StoreValue: string read FStoreValue write SetStoreValue;
  published
  end;

  THisButtonEdit = class(TCustomHisButtonEdit)
  private
    FAreButtonsLoaded: Boolean;
    function GetActiveProperties: TcxButtonEditProperties;
    function GetProperties: TcxButtonEditProperties;
    procedure SetProperties(Value: TcxButtonEditProperties);
  protected
    procedure ReadState(Reader: TReader); override;
  public
    class function GetPropertiesClass: TcxCustomEditPropertiesClass; override;
    property ActiveProperties: TcxButtonEditProperties read GetActiveProperties;
  published
    property HISProperties;
    property Anchors;
    property AutoSize;
    property BeepOnEnter;
    property Constraints;
    property DragMode;
    property Enabled;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property Properties: TcxButtonEditProperties read GetProperties
      write SetProperties;
    property ShowHint;
    property Style;
    property StyleDisabled;
    property StyleFocused;
    property StyleHot;
    property TabOrder;
    property TabStop;
    property Text;
    property Visible;
{$IFDEF VCL}
    property DragCursor;
    property DragKind;
    property ImeMode;
    property ImeName;
{$ENDIF}
    property OnClick;
{$IFDEF DELPHI5}
    property OnContextPopup;
{$ENDIF}
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEditing;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
{$IFDEF VCL}
    property OnEndDock;
    property OnStartDock;
{$ENDIF}
  end;

  THisDBButtonEdit = class(TCustomHisButtonEdit)
  private
    function GetActiveProperties: TcxButtonEditProperties;
    function GetDataBinding: TcxDBTextEditDataBinding;
    function GetProperties: TcxButtonEditProperties;
    procedure SetDataBinding(Value: TcxDBTextEditDataBinding);
    procedure SetProperties(Value: TcxButtonEditProperties);
    procedure CMGetDataLink(var Message: TMessage); message CM_GETDATALINK;
  protected
    class function GetDataBindingClass: TcxEditDataBindingClass; override;
    procedure DoExit; override;
    procedure SetDatabaseText; override;
  public
    class function GetPropertiesClass: TcxCustomEditPropertiesClass; override;
    property ActiveProperties: TcxButtonEditProperties read GetActiveProperties;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property HISProperties;
    property Anchors;
    property AutoSize;
    property BeepOnEnter;
    property Constraints;
    property DataBinding: TcxDBTextEditDataBinding read GetDataBinding
      write SetDataBinding;
    property DragCursor;
    property DragKind;
    property DragMode;
    property Enabled;
    property ImeMode;
    property ImeName;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property Properties: TcxButtonEditProperties read GetProperties
      write SetProperties;
    property ShowHint;
    property Style;
    property StyleDisabled;
    property StyleFocused;
    property StyleHot;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnClick;
 {$IFDEF DELPHI5}
    property OnContextPopup;
 {$ENDIF}
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEditing;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
    property OnEndDock;
    property OnStartDock;
  end;

  {THISEditTextDB=class(TcxTextEdit)
  private


  protected
    HISStoreProperties: THISStoreProperties;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  public

  published

  end;
  }

procedure Register;

implementation

uses cxMaskEdit, Dialogs;

procedure TCustomHisButtonEdit.ShowLookup(R: TRect);
begin
  if (Screen.WorkAreaHeight-R.Top-FHisLookupFrm.Height)>=0 then
  begin
    FHisLookupFrm.Top := R.Bottom;
  end
  else
  begin
    FHisLookupFrm.Top := R.Top-FHisLookupFrm.Height;
  end;

  if (Screen.WorkAreaWidth-R.Left-FHisLookupFrm.Width)>=0 then
  begin
    FHisLookupFrm.Left := R.Left;
  end
  else
  begin
    FHisLookupFrm.Left := R.Right-FHisLookupFrm.Width;
  end;

  if R.Left<0 then
    FHisLookupFrm.Left := 1;
  FHisLookupFrm.Show;
  FHisLookupFrm.SpaceFrom := true;
end;

constructor TCustomHisButtonEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FHisProperties := THisProperties.Create;
  SelfOwner := AOwner;
  FValueList := TStringList.Create;
  Properties.OnButtonClick := HisButtonEditPropertiesButtonClick;
  Properties.OnChange := HisButtonEditPropertiesChange;
end;

destructor TCustomHisButtonEdit.Destroy;
begin
  FValueList.Free;
  FHisProperties.Free;
  Properties.OnButtonClick := nil;
  if Assigned(FHisLookupFrm) then
  begin
    FHisLookupFrm.e_search.Properties.OnChange := nil;
    FHisLookupFrm.e_search.OnKeyDown := nil;
    FHisLookupFrm.g_searchDBTableView1.OnDblClick := nil;
    FHisLookupFrm.g_searchDBTableView1.OnKeyDown := nil;
    FHisLookupFrm.Free;
  end;
  inherited;
end;

procedure TCustomHisButtonEdit.DropDown;
var
  R: TRect;
  Str: string;
  //WinAttribute: HWnd;
begin
  if not Assigned(FHisLookupFrm) then
  begin
    FHisLookupFrm := THisLookupFrm.Create(self);
    FHisLookupFrm.e_search.Properties.OnChange := HisComboBoxPropertiesChange;
    FHisLookupFrm.e_search.OnKeyDown := e_searchKeyDown;
    //FHisLookupFrm.cb_serach_by.Properties.OnChange := cb_serach_byPropertiesChange;
    FHisLookupFrm.g_searchDBTableView1.OnDblClick := g_searchDBTableView1DblClick;
    FHisLookupFrm.g_searchDBTableView1.OnKeyDown := g_searchDBTableView1KeyDown;
  end;
  try
    windows.GetWindowRect(TWinControl(self).Handle, R);
    GetFieldName;
    FHisLookupFrm.Top := R.Bottom;
    FHisLookupFrm.Left := R.Left;
    //FHisLookupFrm.e_search.Text := self.Text;
    FHisLookupFrm.e_search.Properties.CharCase := self.Properties.CharCase;

    //if trim(self.Text)='' then
    //begin
    //if FHISProperties.DefaultSearch<>0 then
    //begin
    FHisLookupFrm.FValueList := FValueList;
    FHisLookupFrm.cb_serach_by.ItemIndex := FHISProperties.DefaultSearch;
    //Str := FValueList[FHisLookupFrm.cb_serach_by.ItemIndex];
    //TClientDataSet(FHisLookupFrm.g_searchDBTableView1.DataController.DataSource.DataSet).IndexFieldNames := Str;
    FHisLookupFrm.g_searchDBTableView1.Columns[FHisLookupFrm.cb_serach_by.ItemIndex].SortOrder := soAscending;
    //end;
    //end
    //else
    //begin
    //  FHisLookupFrm.cb_serach_by.ItemIndex := 0;
    //  FHisLookupFrm.g_searchDBTableView1.Columns[FHisLookupFrm.cb_serach_by.ItemIndex].SortOrder := soAscending;
    //end;

    ShowLookup(R);
    FHisLookupFrm.e_search.SetFocus;
  finally

  end;
end;

procedure TCustomHisButtonEdit.HisComboBoxPropertiesChange(Sender: TObject);
var
  Str: string;
begin
  if FHISProperties.DataSource=nil then
    exit;
  Str := FValueList[FHisLookupFrm.cb_serach_by.ItemIndex];
  if FHISProperties.DataSource.DataSet.Locate(Str, TcxTextEdit(Sender).Text, [loPartialKey]) then
  begin
    FHisLookupFrm.e_search.Style.Font.Color := clBlack;
  end
  else
  begin
    FHisLookupFrm.e_search.Style.Font.Color := clRed;
  end;
  {if FHISProperties.DataSource.DataSet.Locate(Str, TcxTextEdit(Sender).Text, [loPartialKey]) then
  begin
    MessageDlg('DDD', mtWarning, [mbOK], 0);
  end;}
end;

procedure TCustomHisButtonEdit.GetFieldName;
var
  FList1, FList2: TStringList;
  i, AWidth : integer;
  F: TcxGridDBColumn;
  cmp, Str: string;
  StrText: string;
begin
  if (trim(FHISProperties.FieldsCaption)='') or (trim(FHISProperties.FieldsName)='') then
    exit;

  if FHISProperties.DataSource=nil then
    exit;


  StrText := Self.Text;

  try
    FList1 := TStringList.Create;
    FList1.Delimiter := ';';
    FList1.DelimitedText := FHISProperties.FieldsName;

    FList2 := TStringList.Create;
    FList2.Delimiter := ';';

    FHisLookupFrm.l_search.Caption := 'ค้นหา :';
    FHisLookupFrm.l_search_by.Caption := 'ค้นหาตาม :';
    if FHISProperties.siLangLink<>nil then
    begin
      case FHISProperties.siLangLink.ActiveLanguage of
        1 : begin
              FList2.DelimitedText := FHISProperties.FieldsCaption;
            end;
        2 : begin
              FList2.DelimitedText := FHISProperties.FieldsEngCaption;
              FHisLookupFrm.l_search.Caption := 'Search :';
              FHisLookupFrm.l_search_by.Caption := 'Search By :';
            end;
      end;
    end
    else
    begin
      FList2.DelimitedText := FHISProperties.FieldsCaption;
    end;

    if FList1.Count = -1 then
      exit;

    if FList2.Count = -1 then
      exit;

    if FList2.Count <> FList1.Count then
      exit;


    FHisLookupFrm.cxLookAndFeelController1.Kind := self.Style.LookAndFeel.Kind;

    FHisLookupFrm.g_searchDBTableView1.ClearItems;
    FHisLookupFrm.cb_serach_by.Properties.Items.Clear;
    FHisLookupFrm.cb_serach_by.Properties.Items.BeginUpdate;
    for i:=0 to FList1.Count-1 do
    begin
      F := FHisLookupFrm.g_searchDBTableView1.CreateColumn;
      F.DataBinding.FieldName := FList1[i];
      //F.SortOrder := cxCustomData.soNone;
      F.Caption := FList2[i]+' [F'+inttostr(i+1)+']';
      FHisLookupFrm.cb_serach_by.Properties.Items.Add(FList2[i]);
    end;

    FValueList.Assign(FList1);

    FList1.DelimitedText := FHISProperties.FieldsHeaderWidth;
    if FList1.Count>-1 then
    begin
      if FHisLookupFrm.g_searchDBTableView1.ColumnCount<=FList1.Count then
      begin
        for i:=0 to FHisLookupFrm.g_searchDBTableView1.ColumnCount-1 do
          if TryStrToInt(FList1[i], AWidth) then
            FHisLookupFrm.g_searchDBTableView1.Columns[i].Width := AWidth;
      end
      else
      begin
        for i:=0 to FList1.Count-1 do
          if TryStrToInt(FList1[i], AWidth) then
            FHisLookupFrm.g_searchDBTableView1.Columns[i].Width := AWidth;
      end;
    end;

    FHisLookupFrm.g_searchDBTableView1.DataController.DataSource := FHISProperties.DataSource;

    FHisLookupFrm.Width := FHISProperties.DropDownWidth;
    FHisLookupFrm.Height := FHISProperties.DropDownHeight;
    FHisLookupFrm.SearchDef := FHISProperties.CommandDef;
    FHisLookupFrm.cb_serach_by.ItemIndex := 0;
    FHisLookupFrm.e_search.Text := StrText;

    if trim(FHisLookupFrm.SearchDef)<>'' then
    begin
      FHISProperties.DataSource.DataSet.Filter := FHisLookupFrm.SearchDef;
      FHISProperties.DataSource.DataSet.Filtered := true;
    end;

    Str := FValueList[FHisLookupFrm.cb_serach_by.ItemIndex];
    if FHISProperties.DataSource.DataSet.Locate(Str, StrText, [loPartialKey]) then
    begin
      FHisLookupFrm.e_search.Style.Font.Color := clBlack;
    end
    else
    begin
      FHisLookupFrm.e_search.Style.Font.Color := clRed;
    end;

  finally
    FHisLookupFrm.cb_serach_by.Properties.Items.EndUpdate;
    FList2.Free;
    FList1.Free;
  end;
end;

procedure TCustomHisButtonEdit.e_searchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_UP     : begin
                  //FHisLookupFrm.
                  //FHISProperties.DataSource.DataSet.Prior;
                  if (ssCtrl in Shift) then
                  begin
                    FHisLookupFrm.g_searchDBTableView1.NavigatorButtons.First.Click;
                  end
                  else
                  begin
                    FHisLookupFrm.g_searchDBTableView1.NavigatorButtons.Prior.Click;
                  end;
                end;
    VK_DOWN   : begin
                  //FHisLookupFrm.g_searchDBTableView1.DataController.DataSource.DataSet.Next;
                  //FHISProperties.DataSource.DataSet.Next;
                  
                  if (ssCtrl in Shift) then
                  begin
                    FHisLookupFrm.g_searchDBTableView1.NavigatorButtons.Last.Click;
                  end
                  else
                  begin
                    FHisLookupFrm.g_searchDBTableView1.NavigatorButtons.Next.Click;
                  end;
                end;
    VK_RETURN : begin
                  if trim(FHISProperties.ReturnValue)<>'' then
                  begin
                    SetDatabaseText;
                    //Self.Text := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.ReturnValue).AsString;

                    {if trim(FPrimaryKey)<>'' then
                    begin
                      FPrimaryKeyValue := FDataLink.DataSource.DataSet.FieldByName(FPrimaryKey).AsVariant;
                    end;}
                  end;
                  sendmessage(FOwnerForm.Handle, WM_NEXTDLGCTL, 0, 0);
                  FHisLookupFrm.hide;
                end;
  end;
end;

procedure TCustomHisButtonEdit.g_searchDBTableView1DblClick(Sender: TObject);
begin
  if FHISProperties.DataSource.DataSet.RecordCount=0 then
    exit;
  if trim(FHISProperties.ReturnValue)<>'' then
  begin
    Self.Text := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.ReturnValue).AsString;
    //Self.Text := FHisLookupFrm.g_searchDBTableView1.Columns[0].GridView.Items[0].v
    //Self.Text := FHisLookupFrm.g_searchDBTableView1.Columns[0].Properties;
    Self.EditModified := true;
  end;
  FHisLookupFrm.hide;
end;

procedure TCustomHisButtonEdit.g_searchDBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_RETURN : begin
                  if FHISProperties.DataSource.DataSet.RecordCount=0 then
                    exit;
                  if trim(FHISProperties.ReturnValue)<>'' then
                  begin
                    Self.Text := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.ReturnValue).AsString;
                    Self.EditModified := true;
                  end;
                  FHisLookupFrm.hide;
                end;
  end;
end;

procedure TCustomHisButtonEdit.HisButtonEditPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  if FHISProperties.DataSource=nil then
    exit;
  DropDown;
end;

procedure TCustomHisButtonEdit.DoExit;
begin
  if FHISProperties.DataSource=nil then
    exit;
  //if trim(self.Text)<>'' then
  //if trim(InnerEdit.EditValue)<>'' then
  if trim(EditText)<>'' then
  begin
    if trim(FHISProperties.PrimaryKey)<>'' then
    begin
      //FHISProperties.DataSource.DataSet.Filtered := false;
      if trim(FHISProperties.CommandDef)<>'' then
      begin
        FHISProperties.DataSource.DataSet.Filtered := false;
        FHISProperties.DataSource.DataSet.Filter := FHISProperties.CommandDef;
        FHISProperties.DataSource.DataSet.Filtered := True;
      end
      else
      begin
        FHISProperties.DataSource.DataSet.Filtered := false;
      end;

      if FHISProperties.DataSource.DataSet.Locate(FHISProperties.ReturnValue, self.Text, [loPartialKey]) then
      begin
        FHISProperties.PrimaryKeyValue := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.PrimaryKey).AsVariant;
        EditText := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.ReturnValue).AsString;
        //InnerEdit.EditValue := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.ReturnValue).AsString;
        //Self.Text := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.ReturnValue).AsString;
        if Assigned(FHISProperties.FLookup) then
        begin
          if trim(FHISProperties.LookupField)<>'' then
            FHISProperties.FLookup.Text :=  FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.LookupField).AsString;
        end;
      end
      else
        //Self.Text := '';
        //InnerEdit.EditValue := '';
        EditText := '';
    end
    else
      //Self.Text := '';
      //InnerEdit.EditValue := '';
      EditText := '';
  end
  else
    if Assigned(FHISProperties.FLookup) then
    begin
      if trim(FHISProperties.LookupField)<>'' then
        FHISProperties.FLookup.Text := '';
    end;
  
  inherited DoExit;
end;

procedure TCustomHisButtonEdit.KeyDown(var Key: Word; Shift: TShiftState);
begin
  if not (ssShift in Shift) then
    if not (ssAlt in Shift) then
      if not (ssCtrl in Shift) then
      begin
        case Key of
          VK_RETURN : begin
                        if FHISProperties.NextEnter then
                          if FOwnerForm<>nil then
                            case key of
                              VK_RETURN: begin
                                           sendmessage(FOwnerForm.Handle, WM_NEXTDLGCTL, 0, 0);
                                         end;
                            end;
                      end;

        end;
  end;
  inherited KeyDown(Key, Shift);
end;

procedure TCustomHisButtonEdit.Loaded;
var
  C: TWinControl;
begin
  inherited Loaded;
  if (SelfOwner is TForm) then
  begin
    FOwnerForm := TForm(SelfOwner);
  end;

  if (SelfOwner is TFrame) then
  begin
    C := TWinControl(TFrame(SelfOwner).Parent);
    while not (C is TForm) do
    begin
      C := TWinControl(C.Parent);
    end;
    FOwnerForm := TForm(C);
  end;
end;

{ THisProperty }

constructor THisProperties.Create;
begin
  inherited Create;
  FDataLink := TDataLink.Create;
  FDropDownWidth := 395;
  FDropDownHeight := 195;
  FNextEnter := true;
  DefaultSearch := 1;
end;

destructor THisProperties.Destroy;
begin
  FDataLink.Free;
  inherited;
end;

function THisProperties.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure THisProperties.SetCommandDef(const Value: string);
begin
  if FCommandDef<>Value then
  begin
    FCommandDef := Value;
  end;
end;

procedure THisProperties.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
end;

procedure THISProperties.SetDefaultSearch(const Value: integer);
begin
  FDefaultSearch := Value;
end;

procedure THisProperties.SetDropDownHeight(const Value: integer);
begin
  if FDropDownHeight<>Value then
  begin
    FDropDownHeight := Value;
  end;
end;

procedure THisProperties.SetDropDownWidth(const Value: integer);
begin
  if FDropDownWidth<>Value then
  begin
    FDropDownWidth := Value;
  end;
end;

procedure THisProperties.SetFieldsCaption(const Value: string);
begin
  if FFieldsCaption<>Value then
  begin
    FFieldsCaption := Value;
  end;
end;

procedure THISProperties.SetFieldsEngCaption(const Value: string);
begin
  FFieldsEngCaption := Value;
end;

procedure THisProperties.SetFieldsHeaderWidth(const Value: string);
begin
  if FFieldsHeaderWidth<>Value then
  begin
    FFieldsHeaderWidth := Value;
  end;
end;

procedure THisProperties.SetFieldsName(const Value: string);
begin
  if FFieldsName<>Value then
  begin
    FFieldsName := Value;
  end;
end;

procedure THISProperties.SetFilterStr(const Value: string);
begin
  if FFilterStr <> Value then 
    FFilterStr := Value;
end;

procedure THisProperties.SetLookup(Value: TcxTextEdit);
begin
  FLookup := Value;
end;

procedure THISProperties.SetLookupField(const Value: string);
begin
  if FLookupField<>Value then
  begin
    FLookupField := Value;
  end;
end;

procedure THisProperties.SetNextEnter(const Value: boolean);
begin
  if FNextEnter<>Value then
  begin
    FNextEnter := Value;
  end;
end;

procedure THisProperties.SetPrimaryKey(const Value: string);
begin
  if FPrimaryKey<>Value then
  begin
    FPrimaryKey := Value;
  end;
end;

procedure THisProperties.SetPrimaryKeyValue(const Value: OleVariant);
begin
  if FPrimaryKeyValue<>Value then
  begin
    FPrimaryKeyValue := Value;
  end;
end;

procedure THisProperties.SetReturnValue(const Value: string);
begin
  if FReturnValue<>Value then
  begin
    FReturnValue := Value;
  end;
end;

procedure TCustomHisButtonEdit.ExitControl;
begin
  DoExit;
end;

{THisButtonEdit}

class function THisButtonEdit.GetPropertiesClass: TcxCustomEditPropertiesClass;
begin
  Result := TcxButtonEditProperties;
end;

procedure THisButtonEdit.ReadState(Reader: TReader);
begin
  if not FAreButtonsLoaded then
  begin
    Properties.Buttons.Clear;
    ActiveProperties.Buttons.Clear;
    FAreButtonsLoaded := True;
  end;
  inherited ReadState(Reader);
end;

function THisButtonEdit.GetActiveProperties: TcxButtonEditProperties;
begin
  Result := TcxButtonEditProperties(InternalGetActiveProperties);
end;

function THisButtonEdit.GetProperties: TcxButtonEditProperties;
begin
  Result := TcxButtonEditProperties(FProperties);
end;

procedure THisButtonEdit.SetProperties(Value: TcxButtonEditProperties);
begin
  FProperties.Assign(Value);
end;

{THisDBButtonEdit}

class function THisDBButtonEdit.GetPropertiesClass: TcxCustomEditPropertiesClass;
begin
  Result := TcxButtonEditProperties;
end;

class function THisDBButtonEdit.GetDataBindingClass: TcxEditDataBindingClass;
begin
  Result := TcxDBTextEditDataBinding;
end;

function THisDBButtonEdit.GetActiveProperties: TcxButtonEditProperties;
begin
  Result := TcxButtonEditProperties(InternalGetActiveProperties);
end;

function THisDBButtonEdit.GetDataBinding: TcxDBTextEditDataBinding;
begin
  Result := FDataBinding as TcxDBTextEditDataBinding;
end;

function THisDBButtonEdit.GetProperties: TcxButtonEditProperties;
begin
  Result := TcxButtonEditProperties(FProperties);
end;

procedure THisDBButtonEdit.SetDataBinding(Value: TcxDBTextEditDataBinding);
begin
  FDataBinding.Assign(Value);
end;

procedure THisDBButtonEdit.SetProperties(Value: TcxButtonEditProperties);
begin
  FProperties.Assign(Value);
end;

procedure THisDBButtonEdit.CMGetDataLink(var Message: TMessage);
begin
  Message.Result := Integer(GetcxDBEditDataLink(Self));
end;

procedure Register;
begin
  RegisterComponents('HISKHS', [THisDBButtonEdit, THisButtonEdit]);
end;

procedure THISProperties.SetsiLangLink(Value: TsiLang);
begin
  FsiLangLink := Value;
end;

procedure THisDBButtonEdit.DoExit;
var
  Ins: string;
begin
  if FHISProperties.DataSource=nil then
    exit;

  if DataBinding.DataSource=nil then
  begin
    EditingText := '';
  end;

  //Inherited DoExit;

  if trim(self.Text)<>'' then
  begin
    if trim(FHISProperties.PrimaryKey)<>'' then
    begin
      //FHISProperties.DataSource.DataSet.Filtered := false;
      if trim(FHISProperties.CommandDef)<>'' then
      begin
        FHISProperties.DataSource.DataSet.Filter := FHISProperties.CommandDef;
        FHISProperties.DataSource.DataSet.Filtered := True;
      end;

      if FHISProperties.DataSource.DataSet.Locate(FHISProperties.ReturnValue, self.Text, [loPartialKey]) then
      begin

        //DataBinding.DataSource.DataSet.FieldByName(DataBinding.DataField).Value := self.Text;
        {Ins := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.PrimaryKey).AsString;
        FHISProperties.PrimaryKeyValue := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.PrimaryKey).AsString;
        DataBinding.DataSource.DataSet.FieldByName(DataBinding.DataField).Value
         := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.ReturnValue).Value;}
        SetDatabaseText;

        if Assigned(FHISProperties.FLookup) then
        begin
          Ins := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.LookupField).AsString;
          if trim(FHISProperties.LookupField)<>'' then
            FHISProperties.FLookup.Text :=  FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.LookupField).AsString;
        end;
      end
      else
      begin
        //DataBinding.DataSource.DataSet.FieldByName(DataBinding.DataField).Value := '';
        Text := '';
        SetDatabaseText;
      end;  
    end
    else
    begin
      //DataBinding.DataSource.DataSet.FieldByName(DataBinding.DataField).Value := '';
      Text := '';
      SetDatabaseText;
    end;  
  end
  else
  if Assigned(FHISProperties.FLookup) then
  begin
    if trim(FHISProperties.LookupField)<>'' then
      FHISProperties.FLookup.Text := '';
  end;
end;

procedure TCustomHisButtonEdit.SetDatabaseText;
begin
  Self.Text := FHISProperties.DataSource.DataSet.FieldByName(FHISProperties.ReturnValue).AsString;
  Self.EditModified := true;
end;

procedure THisDBButtonEdit.SetDatabaseText;
begin
  inherited;
  if DataBinding.DataSource<>nil then
  begin
    //DataBinding.DataSource.DataSet.Edit;
    if DataBinding.DataSource.DataSet.State=dsBrowse then
    begin
      DataBinding.DataSource.DataSet.Edit;
    end;
    DataBinding.DataSource.DataSet.FieldByName(DataBinding.DataField).AsString := Text;
    {if DataBinding.DataSource.DataSet.State=dsEdit then
    begin
      DataBinding.DataSource.DataSet.Post;
    end;}
  end;
end;

constructor THisDBButtonEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  //DataBinding.
  //FDataBinding.
  //DataBinding.DataLink
end;

destructor THisDBButtonEdit.Destroy;
begin

  inherited;
end;

procedure TCustomHisButtonEdit.SetStoreValue(const Value: string);
begin
  if FStoreValue <> Value then
    FStoreValue := Value;
end;

{ THISStoreProperties }

constructor THISStoreProperties.Create;
begin
  inherited Create;
end;

destructor THISStoreProperties.Destroy;
begin
  inherited;
end;

procedure THISStoreProperties.SetFieldStr(const Value: string);
begin
  if FFieldStr <> Value then
    FFieldStr := Value;
end;

procedure TCustomHisButtonEdit.HisButtonEditPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if HISProperties.FLookup=nil then
    exit;
    
  if HISProperties.DataSource=nil then
    exit;

  if Self.Text='' then
    exit;

  if HISProperties.DataSource.DataSet.Locate(HISProperties.FReturnValue, Self.Text, []) then
  begin
    Self.Font.Color := clBlack;
    HISProperties.FLookup.Text := HISProperties.DataSource.DataSet.FieldByName(HISProperties.LookupField).AsString;
  end
  else
  begin
    Self.Font.Color := clRed;
    HISProperties.FLookup.Text := '';
  end;
end;

end.
