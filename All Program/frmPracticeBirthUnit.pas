unit frmPracticeBirthUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvOfficeButtons, AdvGlassButton, StdCtrls, AdvEdit, AdvMoneyEdit,
  ExtCtrls, ToolPanels, HISScrollBox,
  PrefixUpdateUnit, SConnect, DBClient, CommonKHS2, Generics.Collections,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, Menus, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxButtons, cxPC, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  ComCtrls, dxCore, cxDateUtils;//, dxSkinOffice2010Black,
  //dxSkinOffice2010Blue, dxSkinOffice2010Silver;

type
  TfrmPracticeBirth = class(TForm)
    sbMain: THISScrollBox;
    AdvToolPanel2: TAdvToolPanel;
    Label90: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    rdNot_request: TAdvOfficeRadioButton;
    rdRequest: TAdvOfficeRadioButton;
    edCharges: TAdvMoneyEdit;
    AdvGlassButton1: TAdvGlassButton;
    AdvToolPanel1: TAdvToolPanel;
    ckContraceptive_pills: TAdvOfficeCheckBox;
    ckInjection: TAdvOfficeCheckBox;
    ckIUD: TAdvOfficeCheckBox;
    ckNorplant: TAdvOfficeCheckBox;
    ckFemale_sterilization: TAdvOfficeCheckBox;
    AdvGlassButton2: TAdvGlassButton;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label6: TLabel;
    bSave: TcxButton;
    deVisitDate: TcxDateEdit;
    bClose: TcxButton;
    eContraceptive_pills: TAdvMoneyEdit;
    Label1: TLabel;
    Label2: TLabel;
    procedure ClearClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bCloseClick(Sender: TObject);
    procedure bSaveClick(Sender: TObject);
  private
    FCDataSet: TClientDataSet;
    FPrefix: TPrefixUpdate;
    FSocketConnection: TSocketConnection;
    { Private declarations }
    function DoGetSave(F: string): boolean;
    procedure DoClear(Sender: TObject);
    procedure DoClearAll;
    function DoSaveSQL: TList<string>; virtual;
    function DoUpdateSQL: TList<string>; virtual;
    procedure SetCDataSet(const Value: TClientDataSet);
    procedure SetPrefix(const Value: TPrefixUpdate);
    procedure SetSocketConnection(const Value: TSocketConnection);

    function DoGetppt_dpractice_birth_control: boolean;
    function DoGetppt_drequest_compensation_practice_birth_control: boolean;

    function DoSaveppt_dpractice_birth_control: string;
    function DoSaveppt_drequest_compensation_practice_birth_control: string;

    function DoEditppt_dpractice_birth_control: string;
    function DoEditppt_drequest_compensation_practice_birth_control: string;

    function DoGetSaveppt_dpractice_birth_control: boolean;
    function DoGetSaveppt_drequest_compensation_practice_birth_control: boolean;

    function DoSaveHeader: string;
    function DoGetSaveHeader: boolean;
  public
    { Public declarations }
    procedure Get;
    procedure GetDefault;
    procedure Save;
    property Prefix: TPrefixUpdate read FPrefix write SetPrefix;
    property CDataSet: TClientDataSet read FCDataSet write SetCDataSet;
    property SocketConnection: TSocketConnection read FSocketConnection write
      SetSocketConnection;
    class function Edit(Prefix: TPrefixUpdate): boolean;
    class function Insert(Prefix: TPrefixUpdate): boolean;
  end;

//var
  //frmPracticeBirth: TfrmPracticeBirth;

implementation

uses dmMasterUnit, frmPPItemizedUnit;

{$R *.dfm}

function TfrmPracticeBirth.DoSaveHeader: string;
const
  insert =
    'insert into ppt_hpracticebirth($#$#$)values(';
var
  SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    SB := TStringBuilder.Create;
    SB.Append(insert);
    SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    SB.Append(Prefix.StringInsertSQL+');');
    result := SB.ToString;
  finally
    SB.Free;
  end;
end;


procedure TfrmPracticeBirth.bCloseClick(Sender: TObject);
begin
  close;
end;

procedure TfrmPracticeBirth.bSaveClick(Sender: TObject);
begin
  if trim(deVisitDate.Text)='' then
  begin
    ShowMessage('ไม่มีวันที่');
    Exit;
  end;
  if MessageDlg('คุณต้องการบันทึกหรือไม่',
    mtConfirmation, [mbYes, mbCancel], 0)=ID_YES then
  begin
    Prefix.OutVisitDate := deVisitDate.Date;
    Save;
    close;
  end;
end;

procedure TfrmPracticeBirth.ClearClick(Sender: TObject);
begin
  DoClear(TWinControl(Sender).Parent);
end;

procedure TfrmPracticeBirth.DoClear(Sender: TObject);
var
  i: integer;
  B: TWinControl;
begin
  B := TWinControl(Sender);
  for i := 0 to B.ControlCount - 1 do
  begin
    if B.Controls[i] is TAdvOfficeCheckBox then
    begin
      TAdvOfficeCheckBox(B.Controls[i]).Checked := false;
    end
    else if B.Controls[i] is TAdvEdit then
    begin
      TAdvEdit(B.Controls[i]).Text := '';
    end
    else if B.Controls[i] is TEdit then
    begin
      TEdit(B.Controls[i]).Text := '';
    end
    else if B.Controls[i] is TAdvOfficeRadioButton then
    begin
      if TAdvOfficeRadioButton(B.Controls[i]).Tag = 1 then
        TAdvOfficeRadioButton(B.Controls[i]).Checked := true
      else
        TAdvOfficeRadioButton(B.Controls[i]).Checked := false;
    end
    else if B.Controls[i] is TAdvOfficeCheckBox then
    begin
      TAdvOfficeCheckBox(B.Controls[i]).Checked := false;
    end
    else if B.Controls[i] is TAdvMoneyEdit then
    begin
      TAdvMoneyEdit(B.Controls[i]).Text := '0';
    end;
  end;
end;

procedure TfrmPracticeBirth.DoClearAll;
var
  i: integer;
begin
  for i := 0 to sbMain.ControlCount - 1 do
  begin
    if sbMain.Controls[i] is TAdvToolPanel then
    begin
      DoClear(sbMain.Controls[i] as TAdvToolPanel);
    end;
  end;
end;

function TfrmPracticeBirth.DoGetSave(F: string): boolean;
begin
  CDataSet.CommandText := F + ' ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
  finally
    CDataSet.Close;
  end;
end;

function TfrmPracticeBirth.DoGetSaveHeader: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_hpracticebirth');
end;

function TfrmPracticeBirth.DoGetSaveppt_dpractice_birth_control: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dpractice_birth_control');
end;

function TfrmPracticeBirth.DoGetSaveppt_drequest_compensation_practice_birth_control: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_drequest_compensation_practice_birth_control');
end;

function TfrmPracticeBirth.DoSaveSQL: TList<string>;
begin

end;

function TfrmPracticeBirth.DoUpdateSQL: TList<string>;
begin

end;

class function TfrmPracticeBirth.Edit(Prefix: TPrefixUpdate): boolean;
var
  frm: TfrmPracticeBirth;
begin
  frm := TfrmPracticeBirth.Create(nil);
  try
    frm.Top := Screen.WorkAreaTop;
    frm.Left := frmPPItemized.Width;
    frm.Height := Screen.WorkAreaHeight;
    frm.SocketConnection := dm_master.socket_conn;
    frm.Prefix := Prefix;
    frm.Get;
    frm.deVisitDate.Date := Prefix.OutVisitDate;
    frm.deVisitDate.Enabled := false;
    frm.ShowModal;
  finally
    frm.Free;
  end;
end;

procedure TfrmPracticeBirth.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  //Prefix := nil;
  CDataSet.Close;
  CDataSet.Free;
  //SocketConnection := nil;
end;

procedure TfrmPracticeBirth.FormCreate(Sender: TObject);
begin
  CDataSet := TClientDataSet.Create(self);
  AdvToolPanel1.TabOrder := 1;
  AdvToolPanel2.TabOrder := 2;
end;

procedure TfrmPracticeBirth.Get;
begin
  DoClearAll;
  DoGetppt_dpractice_birth_control;
  DoGetppt_drequest_compensation_practice_birth_control;
end;

procedure TfrmPracticeBirth.GetDefault;
begin
  ckContraceptive_pills.Checked := true;
  eContraceptive_pills.Value := 3;
  rdRequest.Checked := true;
  edCharges.Value := 120;
end;

class function TfrmPracticeBirth.Insert(Prefix: TPrefixUpdate): boolean;
var
  frm: TfrmPracticeBirth;
begin
  frm := TfrmPracticeBirth.Create(nil);
  try
    frm.Top := Screen.WorkAreaTop;
    frm.Left := frmPPItemized.Width;
    frm.Height := Screen.WorkAreaHeight;
    frm.SocketConnection := dm_master.socket_conn;
    //frm.deVisitDate.Date := dm_master.GetDateTime;
    frm.Prefix := Prefix;
    frm.DoClearAll;
    frm.GetDefault;
    frm.ShowModal;
  finally
    frm.Free;
  end;
end;

procedure TfrmPracticeBirth.Save;
begin
  if not DoGetSaveHeader then
  begin
    CDataSet.CommandText := DoSaveHeader;
    CDataSet.Execute;
  end;

  if DoGetSaveppt_dpractice_birth_control then
    CDataSet.CommandText := DoEditppt_dpractice_birth_control
  else
    CDataSet.CommandText := DoSaveppt_dpractice_birth_control;
  CDataSet.Execute;

  if DoGetSaveppt_drequest_compensation_practice_birth_control then
    CDataSet.CommandText := DoEditppt_drequest_compensation_practice_birth_control
  else
    CDataSet.CommandText := DoSaveppt_drequest_compensation_practice_birth_control;
  CDataSet.Execute;
end;

procedure TfrmPracticeBirth.SetCDataSet(const Value: TClientDataSet);
begin
  FCDataSet := Value;
end;

procedure TfrmPracticeBirth.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

procedure TfrmPracticeBirth.SetSocketConnection(
  const Value: TSocketConnection);
begin
  FSocketConnection := Value;
  CDataSet.RemoteServer := Value;
  CDataSet.ProviderName := 'dsp_cmd';
end;

function TfrmPracticeBirth.DoGetppt_dpractice_birth_control: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dpractice_birth_control ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckContraceptive_pills);
    GetValue(CDataSet.FieldByName('AText11'), eContraceptive_pills);
    GetValue(CDataSet.FieldByName('A2'), ckInjection);
    GetValue(CDataSet.FieldByName('A3'), ckIUD);
    GetValue(CDataSet.FieldByName('A4'), ckNorplant);
    GetValue(CDataSet.FieldByName('A5'), ckFemale_sterilization);
  finally
    CDataSet.Close;
  end;
end;

function TfrmPracticeBirth.DoGetppt_drequest_compensation_practice_birth_control: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_drequest_compensation_practice_birth_control ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdRequest, rdNot_request]);
    GetValue(CDataSet.FieldByName('AText11'), edCharges);
  finally
    CDataSet.Close;
  end;
end;

function TfrmPracticeBirth.DoSaveppt_dpractice_birth_control: string;
//const
//  insert = 'insert into ppt_dpractice_birth_control($#$#$, A1, AText11, A2, A3, A4, A5)values(';
var
  //SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'insert into ppt_dpractice_birth_control('+
      Prefix.PrefixInsertSQL+', A1, AText11, A2, A3, A4, A5)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + CheckBox(ckContraceptive_pills);
    S := S + TextBox(eContraceptive_pills);
    S := S + CheckBox(ckInjection);
    S := S + CheckBox(ckIUD);
    S := S + CheckBox(ckNorplant);
    S := S + CheckBox(ckFemale_sterilization, ');');

    result := S;
  finally
    //SB.Free;
  end;
end;

function TfrmPracticeBirth.DoSaveppt_drequest_compensation_practice_birth_control: string;
//const
//insert = 'insert into ppt_drequest_compensation_practice_birth_control ' +
//    '($#$#$, A1, AText11)values(';
var
  //SB: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB.Append(insert);
    //SB.Replace('$#$#$', Prefix.PrefixInsertSQL);
    //SB.Append(Prefix.StringInsertSQL + ', ');
    S := 'insert into ppt_drequest_compensation_practice_birth_control('+
      Prefix.PrefixInsertSQL+', A1, AText11)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + RadioBox([rdRequest, rdNot_request]);
    S := S + TextBox(edCharges, ');');

    result := S;
  finally
  end;
end;

function TfrmPracticeBirth.DoEditppt_dpractice_birth_control: string;
//const
//  Update = 'update ppt_dpractice_birth_control set $#$#$ ';
var
  //SB, SB1: TStringBuilder;
  S: String;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_dpractice_birth_control set ';
    S := S + CheckBox('A1', ckContraceptive_pills);
    S := S + TextBox('AText11', eContraceptive_pills);
    S := S + CheckBox('A2', ckInjection);
    S := S + CheckBox('A3', ckIUD);
    S := S + CheckBox('A4', ckNorplant);
    S := S + CheckBox('A5', ckFemale_sterilization, '');
    //SB.Replace('$#$#$', SB1.ToString);
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

function TfrmPracticeBirth.DoEditppt_drequest_compensation_practice_birth_control: string;
const
  Update = 'update ppt_drequest_compensation_practice_birth_control set $#$#$ ';
var
  //SB, SB1: TStringBuilder;
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    //SB := TStringBuilder.Create;
    //SB1 := TStringBuilder.Create;
    //SB.Append(Update);
    S := 'update ppt_drequest_compensation_practice_birth_control set ';
    S := S + RadioBox('A1', [rdRequest, rdNot_request]);
    S := S + TextBox('AText11', edCharges, '');
    //SB.Replace('$#$#$', SB1.ToString);
    S := S + Prefix.PrefixUpdateSQL;
    Result := S;
    //result := SB.ToString;
  finally
    //SB.Free;
    //SB1.Free;
  end;
end;

end.
