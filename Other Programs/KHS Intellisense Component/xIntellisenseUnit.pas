unit xIntellisenseUnit;

interface

uses Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  frmxIntellisenseUnit, StdCtrls, DB, DBClient;

type
  TxChangeNotify = procedure(Sender: TObject; var Value: string) of object;
  TxIntellisense = class(TComponent)
  private
    FMemo: TMemo;
    FOnPopUpKeyChange: TxChangeNotify;
    FDataSet: TDataSet;
    FSelectColor: TColor;
    FUnselectColor: TColor;
    FPopupHeight: integer;
    FPopupWidth: integer;
    FBackgroundColor: TColor;
    FxOwner: TComponent;
    procedure SetMemo(const Value: TMemo);
    procedure OnMemoKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure OnMemoKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    function GetHiegth(font: TFont): integer;
    function CopyText(AStr: string): integer;

    procedure OnDeactivate(Sender: TObject);
    procedure SetOnPopUpKeyChange(const Value: TxChangeNotify);
    procedure SetDataSet(const Value: TDataSet);
    procedure SetSelectColor(const Value: TColor);
    procedure SetUnselectColor(const Value: TColor);
    procedure SetPopupHeight(const Value: integer);
    procedure SetPopupWidth(const Value: integer);
    procedure SetBackgroundColor(const Value: TColor);
    procedure SetxOwner(const Value: TComponent);
  published
    property Memo: TMemo read FMemo write SetMemo;
    property SelectColor: TColor read FSelectColor write SetSelectColor;
    property BackgroundColor: TColor read FBackgroundColor write SetBackgroundColor default clInfoBk;
    property PopupWidth: integer read FPopupWidth write SetPopupWidth;
    property PopupHeight: integer read FPopupHeight write SetPopupHeight;
    property UnselectColor: TColor read FUnselectColor write SetUnselectColor;
    property DataSet: TDataSet read FDataSet write SetDataSet;
    property OnPopUpKeyChange: TxChangeNotify read FOnPopUpKeyChange write SetOnPopUpKeyChange;
    property xOwner: TComponent read FxOwner write SetxOwner;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Loaded; override;
    procedure SetDataValueChange(AStr: string);
    function CopyTextA(ACurrent: integer): integer;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('HISKHS', [TxIntellisense]);
end;

{ TxIntellisense }

function TxIntellisense.CopyText(AStr: string): integer;
var
  i, j: integer;
begin
  for I := Length(AStr) downto 1 do
  begin
    if AStr[i]=' ' then
    begin
      result := i;
      exit;
    end;
  end;
end;

function TxIntellisense.CopyTextA(ACurrent: integer): integer;
var
  s: string;
  i, j, start, length: integer;
begin
  Memo.Lines.BeginUpdate;
  try
    start := Memo.SelStart;
    length := Memo.SelLength;
    repeat
      Memo.SelStart := Memo.SelStart-1;
      Memo.SelLength := 1;
      s := Memo.SelText;
    until (s=' ') or (s=#$A) or (Memo.SelStart=0);
    result := Memo.SelStart+1;
    Memo.SelStart := start;
    Memo.SelLength := length-1;
  finally
    Memo.Lines.EndUpdate;
  end;
end;

constructor TxIntellisense.Create(AOwner: TComponent);
var
  a: TComponent;
begin
  xOwner := AOwner;
  inherited Create(AOwner);
  //xOwner := TWinControl(xOwner).Parent;

  //FrmxIntellisense.Parent := TWinControl(self).Parent;
  //FrmxIntellisense.FormStyle := fsStayOnTop;
  Application.OnDeactivate := OnDeactivate;
  SelectColor := clBlue;
  UnselectColor := clBlack;
  BackgroundColor := clInfoBk;
  PopupWidth := 617;
  PopupHeight := 220;
end;

destructor TxIntellisense.Destroy;
begin
  if Memo<>nil then
  begin
    Memo.OnKeyDown := nil;
    Memo.OnKeyUp := nil;
    Memo := nil;
  end;
  Application.OnDeactivate := nil;
  FrmxIntellisense.Free;
  inherited;
end;

function TxIntellisense.GetHiegth(font: TFont): integer;
var
  B: TBitmap;
begin
  B := TBitmap.Create;
  try
    B.Canvas.Font := font;
    result := B.Canvas.TextHeight('A');
  finally
    B.Free;
  end;
end;

procedure TxIntellisense.Loaded;
begin
  inherited;
  //xOwner := TWinControl(Self).Parent;
  FrmxIntellisense := TFrmxIntellisense.Create(self);
  //FrmxIntellisense.Parent := TWinControl(Self).Parent.parent.parent.parent.parent.parent.parent;
end;

procedure TxIntellisense.OnDeactivate(Sender: TObject);
begin
  FrmxIntellisense.Hide;
end;

procedure TxIntellisense.OnMemoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  P, PS: TPoint;
  h: integer;
  j, i, Max, Current, len, len1, Start: integer;
  s, e: string;
begin
  //if Memo=nil then
  //  exit;

  Memo.OnKeyDown := nil;
  Memo.Lines.BeginUpdate;
  try
    if Shift=[ssCtrl, ssShift] then
    begin
      Memo.HideSelection := true;
      FrmxIntellisense.Width := PopupWidth;
      FrmxIntellisense.Height := PopupHeight;
      FrmxIntellisense.lbSense.Style.Font := Memo.Font;
      FrmxIntellisense.lbSense.ItemHeight := GetHiegth(Memo.Font);
      FrmxIntellisense.lbSense.Style.Color := BackgroundColor;
      try
        GetCaretPos(P) ;
        H := GetHiegth(Memo.Font)+5;
        P := Memo.ClientToScreen(P);
        if Screen.DesktopHeight > P.Y+h+FrmxIntellisense.Height then
        begin
          FrmxIntellisense.Top := P.Y+h;
        end
        else
        begin
          FrmxIntellisense.Top := P.Y-FrmxIntellisense.Height;
        end;
        if Screen.DesktopWidth > P.X+FrmxIntellisense.Width then
        begin
          FrmxIntellisense.Left := P.X;
        end
        else
        begin
          FrmxIntellisense.Left := P.X-FrmxIntellisense.Width;
        end;
        key := 0;
        i := Memo.SelStart;
        j := CopyTextA(i);
        Memo.SelStart := 0;
        Memo.SelLength := i;
        ///j := CopyTextA(Memo.SelText);

        Memo.SelStart := j;
        Memo.SelLength := i-j;
        s := Memo.SelText;
        FrmxIntellisense.lStatus.Caption := s;
        SetDataValueChange(s);
        if FrmxIntellisense.lbSense.ItemIndex=-1 then
        begin
          if FrmxIntellisense.lbSense.Count>=1 then
            FrmxIntellisense.lbSense.ItemIndex := 0;
        end;
        
        //FrmxIntellisense.lbSense.Refresh;
        if Assigned(FOnPopUpKeyChange) then
        begin
          FOnPopUpKeyChange(self, s);
        end;
        Memo.SelStart := i;
        Memo.SelLength := 0;
        FrmxIntellisense.Show;
        Memo.SetFocus;
      finally
        Memo.HideSelection := false;
      end;
      //FrmxIntellisense.lbSense.SetFocus;
    end
    else
    begin
      if FrmxIntellisense.Visible then
      begin
        if Shift=[] then
        begin
          if Key=VK_DOWN then
          begin
            if FrmxIntellisense.lbSense.ItemIndex<=FrmxIntellisense.lbSense.Items.Count then
            begin
              FrmxIntellisense.lbSense.ItemIndex := FrmxIntellisense.lbSense.ItemIndex+1;
            end;
            Key := 0;
            exit;
          end;
          if Key=VK_UP then
          begin
            if FrmxIntellisense.lbSense.ItemIndex<>0 then
            begin
              FrmxIntellisense.lbSense.ItemIndex := FrmxIntellisense.lbSense.ItemIndex-1;
            end;
            Key := 0;
            exit;
          end;
          if Key=VK_RETURN then
          begin
            if FrmxIntellisense.lbSense.ItemIndex=-1 then
              exit;
            Memo.HideSelection := true;
            try
              Memo.WantReturns := false;
              Start := 0;
              Current := Memo.SelStart;
              max := length(Memo.Text);
              len := max-Current;

              //Memo.SelStart := 0;
              //Memo.SelLength := Current;
              //s := Memo.SelText;
              //Memo.SelStart := 0;
              //Memo.SelLength := Current;
              //s := Memo.SelText;
              len1 := Current;
              Current := CopyTextA(Current);
              Memo.SelStart := 0;
              Memo.SelLength := Current;
              s := Memo.SelText;

              Memo.SelStart := len1;
              Memo.SelLength := len;
              e := Memo.SelText;

              Memo.Text := s+FrmxIntellisense.lbSense.Items[FrmxIntellisense.lbSense.ItemIndex]+e;
              i := length(FrmxIntellisense.lbSense.Items[FrmxIntellisense.lbSense.ItemIndex]);
              Memo.SelStart := Current+i;

              FrmxIntellisense.Hide;
              Key := 0;
              //Memo.WantReturns := true;
              exit;
            finally
              Memo.HideSelection := false;
            end;
          end;
          if Key=VK_ESCAPE then
          begin
            //Memo.Properties.HideSelection := true;
            //Memo.SelLength := 0;
            FrmxIntellisense.Hide;
            //Memo.Properties.HideSelection := false;
            //exit;
          end;
          if (Key=VK_LEFT) then
          begin
            Memo.HideSelection := true;
            try
              i := Memo.SelStart;
              j := CopyTextA(i);
              Memo.SelStart := 0;
              Memo.SelLength := i;

              Memo.SelStart := j;
              Memo.SelLength := i-j-1;
              s := Memo.SelText;
              FrmxIntellisense.lStatus.Caption := s;
              SetDataValueChange(s);
              //FrmxIntellisense.lbSense.Refresh;
              if Assigned(FOnPopUpKeyChange) then
              begin
                FOnPopUpKeyChange(self, s);
              end;
              Memo.SelStart := i;
              Memo.SelLength := 0;
              exit;
            finally
              Memo.HideSelection := false;
            end;
          end;
          if (Key=VK_RIGHT) then
          begin
            Memo.HideSelection := true;
            try
              i := Memo.SelStart;
              j := CopyTextA(i);
              Memo.SelStart := 0;
              Memo.SelLength := i;

              Memo.SelStart := j;
              Memo.SelLength := i-j+1;
              s := Memo.SelText;
              FrmxIntellisense.lStatus.Caption := s;
              SetDataValueChange(s);
              //FrmxIntellisense.lbSense.Refresh;
              if Assigned(FOnPopUpKeyChange) then
              begin
                FOnPopUpKeyChange(self, s);
              end;
              Memo.SelStart := i;
              Memo.SelLength := 0;
              exit;
            finally
              Memo.HideSelection := false;
            end;
          end;
        end;
      end;
    end;
  finally
    Memo.Lines.EndUpdate;
    Memo.OnKeyDown := OnMemoKeyDown;
  end;
end;

procedure TxIntellisense.OnMemoKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  j, i, Max, Current, len, Start: integer;
  s, e: string;
begin
  Memo.WantReturns := true;
  if FrmxIntellisense.Visible then
  begin
    if (Key=VK_DOWN) or (Key=VK_UP) then
      exit;
    Memo.Lines.BeginUpdate;
    Memo.HideSelection := true;
    try
      i := Memo.SelStart;
      j := CopyTextA(i);
      Memo.SelStart := 0;
      Memo.SelLength := i;
      Memo.SelStart := j;
      Memo.SelLength := i-j;
      s := Memo.SelText;
      FrmxIntellisense.lStatus.Caption := s;
      SetDataValueChange(s);
      //FrmxIntellisense.lbSense.Refresh;
      if Assigned(FOnPopUpKeyChange) then
      begin
        FOnPopUpKeyChange(self, s);
      end;
      Memo.SelStart := i;
      Memo.SelLength := 0;
    finally
      Memo.HideSelection := false;
      Memo.Lines.EndUpdate;
    end;
  end;
end;

procedure TxIntellisense.SetBackgroundColor(const Value: TColor);
begin
  FBackgroundColor := Value;

  //if FrmxIntellisense=nil then
  //  exit;
  //FrmxIntellisense.lbSense.Style.Color := FBackgroundColor;
end;

procedure TxIntellisense.SetDataSet(const Value: TDataSet);
begin
  FDataSet := Value;
end;

procedure TxIntellisense.SetDataValueChange(AStr: string);
var
  i: integer;
  str: string;
begin
  FrmxIntellisense.lbSense.Items.BeginUpdate;
  try
    DataSet.DisableControls;
    FrmxIntellisense.lbSense.Clear;
    str := DataSet.Fields[0].DisplayName;
    if trim(AStr)='' then
    begin
      DataSet.Filtered := false;
    end
    else
    begin
      DataSet.Filter := str+' like ''%'+trim(AStr)+'%''';
      DataSet.Filtered := true;
    end;
    DataSet.First;
    while not DataSet.Eof do
    begin
      FrmxIntellisense.lbSense.Items.Add(DataSet.Fields[0].AsString);
      DataSet.Next;
    end;
  finally
    DataSet.Filtered := false;
    DataSet.EnableControls;
    FrmxIntellisense.lbSense.Items.EndUpdate;
    FrmxIntellisense.lbSense.Refresh;
  end;
end;

procedure TxIntellisense.SetMemo(const Value: TMemo);
begin
  if Value=nil then
  begin
    FMemo.OnKeyDown := nil;
    FMemo.OnKeyUp := nil;
    FMemo := nil;
    exit;
  end;
  FMemo := Value;
  FMemo.OnKeyDown := OnMemoKeyDown;
  FMemo.OnKeyUp := OnMemoKeyUp;
end;

procedure TxIntellisense.SetOnPopUpKeyChange(const Value: TxChangeNotify);
begin
  FOnPopUpKeyChange := Value;
end;

procedure TxIntellisense.SetPopupHeight(const Value: integer);
begin
  if Value<20 then
    exit;
  FPopupHeight := Value;
  //FrmxIntellisense.Height := FPopupHeight;
end;

procedure TxIntellisense.SetPopupWidth(const Value: integer);
begin
  if Value<20 then
    exit;
  FPopupWidth := Value;
  //FrmxIntellisense.Width := FPopupWidth;
end;

procedure TxIntellisense.SetSelectColor(const Value: TColor);
begin
  FSelectColor := Value;
end;

procedure TxIntellisense.SetUnselectColor(const Value: TColor);
begin
  FUnselectColor := Value;
end;

procedure TxIntellisense.SetxOwner(const Value: TComponent);
begin
  FxOwner := Value;
end;

end.
