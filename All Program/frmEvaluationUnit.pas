unit frmEvaluationUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvOfficeButtons, StdCtrls, AdvEdit, AdvMoneyEdit, ExtCtrls,
  ToolPanels, HISScrollBox, AdvGlassButton, PrefixUpdateUnit, SConnect,
  DBClient, CommonKHS2, Generics.Collections, CommonKHS, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, Menus, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxButtons, cxPC;
  //dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver;

type
  TfrmEvaluation = class(TForm)
    sbMain: THISScrollBox;
    AdvToolPanel1: TAdvToolPanel;
    lbWeight: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    ckCheck_body: TAdvOfficeCheckBox;
    edWeight: TAdvMoneyEdit;
    edHeight: TAdvMoneyEdit;
    btClick_Evaluation: TButton;
    edWeight_for_age: TAdvEdit;
    edHeight_for_age: TAdvEdit;
    edWeight_for_height: TAdvEdit;
    AdvToolPanel2: TAdvToolPanel;
    ckProvide_advice: TAdvOfficeCheckBox;
    ckBreast_milk_first_6_months: TAdvOfficeCheckBox;
    ckFood: TAdvOfficeCheckBox;
    ckExercise: TAdvOfficeCheckBox;
    rdIn_the_unit: TAdvOfficeRadioButton;
    rdOutside_the_unit: TAdvOfficeRadioButton;
    ckDoctor_referrals: TAdvOfficeCheckBox;
    AdvToolPanel3: TAdvToolPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    rdGovernment: TAdvOfficeRadioButton;
    rdOutside_government: TAdvOfficeRadioButton;
    rdRegular_basis: TAdvOfficeRadioButton;
    rdShould_development: TAdvOfficeRadioButton;
    AdvToolPanel4: TAdvToolPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    ckMuscle: TAdvOfficeCheckBox;
    ckMain_muscles: TAdvOfficeCheckBox;
    ckLanguage: TAdvOfficeCheckBox;
    ckSociety: TAdvOfficeCheckBox;
    ckBehavior_modification: TAdvOfficeCheckBox;
    ckProvide_knowledge: TAdvOfficeCheckBox;
    ckOther: TAdvOfficeCheckBox;
    edSpecify: TAdvEdit;
    edPeriod_Service: TAdvMoneyEdit;
    AdvToolPanel12: TAdvToolPanel;
    Label90: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    rdNot_request: TAdvOfficeRadioButton;
    rdRequest: TAdvOfficeRadioButton;
    AdvGlassButton13: TAdvGlassButton;
    edCharges: TAdvMoneyEdit;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label12: TLabel;
    bSave: TcxButton;
    deVisitDate: TcxDateEdit;
    bClose: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure bCloseClick(Sender: TObject);
    procedure ClearClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bSaveClick(Sender: TObject);
  private
    { Private declarations }
    FCDataSet: TClientDataSet;
    FPrefix: TPrefixUpdate;
    FSocketConnection: TSocketConnection;
    function DoGetSave(F: string): boolean;
    procedure DoClear(Sender: TObject);
    procedure DoClearAll;
    function DoSaveSQL: TList<string>; virtual;
    function DoUpdateSQL: TList<string>; virtual;
    procedure SetCDataSet(const Value: TClientDataSet);
    procedure SetPrefix(const Value: TPrefixUpdate);
    procedure SetSocketConnection(const Value: TSocketConnection);

    function DoGetppt_dEvaluation1: boolean;
    function DoGetppt_dEvaluation2: boolean;
    function DoGetppt_dEvaluation3: boolean;
    function DoGetppt_dEvaluation4: boolean;
    function DoGetppt_drequest_Evaluation: boolean;

    function DoSaveppt_dEvaluation1: string;
    function DoSaveppt_dEvaluation2: string;
    function DoSaveppt_dEvaluation3: string;
    function DoSaveppt_dEvaluation4: string;
    function DoSaveppt_drequest_Evaluation: string;

    function DoEditppt_dEvaluation1: string;
    function DoEditppt_dEvaluation2: string;
    function DoEditppt_dEvaluation3: string;
    function DoEditppt_dEvaluation4: string;
    function DoEditppt_drequest_Evaluation: string;

    function DoGetSaveppt_dEvaluation1: boolean;
    function DoGetSaveppt_dEvaluation2: boolean;
    function DoGetSaveppt_dEvaluation3: boolean;
    function DoGetSaveppt_dEvaluation4: boolean;
    function DoGetSaveppt_drequest_Evaluation: boolean;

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

implementation

{$R *.dfm}
uses dmMasterUnit, frmPPItemizedUnit;

function TfrmEvaluation.DoSaveHeader: string;
const
  Insert = 'insert into ppt_hEvaluation($#$#$)values(';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_hEvaluation('+Prefix.PrefixInsertSQL+')values(';
    S := S+Prefix.StringInsertSQL+');';
    result := S;
  finally

  end;
end;

procedure TfrmEvaluation.bCloseClick(Sender: TObject);
begin
  close;
end;

procedure TfrmEvaluation.bSaveClick(Sender: TObject);
begin
  if trim(deVisitDate.Text) = '' then
  begin
    ShowMessage('ไม่มีวันที่');
    exit;
  end;
  if MessageDlg('คุณต้องการบันทึกหรือไม่', mtConfirmation, [mbYes, mbCancel],
    0) = ID_YES then
  begin
    Prefix.OutVisitDate := deVisitDate.Date;
    Save;
    close;
  end;
end;

procedure TfrmEvaluation.ClearClick(Sender: TObject);
begin
  DoClear(TWinControl(Sender).Parent);
end;

procedure TfrmEvaluation.DoClear(Sender: TObject);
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

procedure TfrmEvaluation.DoClearAll;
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

function TfrmEvaluation.DoGetSave(F: string): boolean;
begin
  CDataSet.CommandText := F + ' ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
  finally
    CDataSet.close;
  end;
end;

function TfrmEvaluation.DoGetSaveHeader: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_hEvaluation');
end;

function TfrmEvaluation.DoGetSaveppt_dEvaluation1: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dEvaluation1');
end;

function TfrmEvaluation.DoGetSaveppt_dEvaluation2: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dEvaluation2');
end;

function TfrmEvaluation.DoGetSaveppt_dEvaluation3: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dEvaluation3');
end;

function TfrmEvaluation.DoGetSaveppt_dEvaluation4: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dEvaluation4');
end;

function TfrmEvaluation.DoGetSaveppt_drequest_Evaluation: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_drequest_Evaluation');
end;

function TfrmEvaluation.DoSaveSQL: TList<string>;
begin

end;

function TfrmEvaluation.DoUpdateSQL: TList<string>;
begin

end;

class function TfrmEvaluation.Edit(Prefix: TPrefixUpdate): boolean;
var
  frm: TfrmEvaluation;
begin
  frm := TfrmEvaluation.Create(nil);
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

procedure TfrmEvaluation.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // Prefix := nil;
  CDataSet.close;
  CDataSet.Free;
  // SocketConnection := nil;
end;

procedure TfrmEvaluation.FormCreate(Sender: TObject);
begin
  CDataSet := TClientDataSet.Create(self);
  AdvToolPanel1.TabOrder := 1;
  AdvToolPanel2.TabOrder := 2;
end;

procedure TfrmEvaluation.Get;
begin
  DoClearAll;
  DoGetppt_dEvaluation1;
  DoGetppt_dEvaluation2;
  DoGetppt_dEvaluation3;
  DoGetppt_dEvaluation4;
  DoGetppt_drequest_Evaluation;
end;

procedure TfrmEvaluation.GetDefault;
begin
  rdRequest.Checked := true;
  ckCheck_body.Checked := true;
  edCharges.Value := 70;
end;

class function TfrmEvaluation.Insert(Prefix: TPrefixUpdate): boolean;
var
  frm: TfrmEvaluation;
begin
  frm := TfrmEvaluation.Create(nil);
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

procedure TfrmEvaluation.Save;
begin
  if not DoGetSaveHeader then
  begin
    CDataSet.CommandText := DoSaveHeader;
    CDataSet.Execute;
  end;

  if DoGetSaveppt_dEvaluation1 then
    CDataSet.CommandText := DoEditppt_dEvaluation1
  else
    CDataSet.CommandText := DoSaveppt_dEvaluation1;
  CDataSet.Execute;

  if DoGetSaveppt_dEvaluation2 then
    CDataSet.CommandText := DoEditppt_dEvaluation2
  else
    CDataSet.CommandText := DoSaveppt_dEvaluation2;
  CDataSet.Execute;

  if DoGetSaveppt_dEvaluation3 then
    CDataSet.CommandText := DoEditppt_dEvaluation3
  else
    CDataSet.CommandText := DoSaveppt_dEvaluation3;
  CDataSet.Execute;

  if DoGetSaveppt_dEvaluation4 then
    CDataSet.CommandText := DoEditppt_dEvaluation4
  else
    CDataSet.CommandText := DoSaveppt_dEvaluation4;
  CDataSet.Execute;

  if DoGetSaveppt_drequest_Evaluation then
    CDataSet.CommandText := DoEditppt_drequest_Evaluation
  else
    CDataSet.CommandText := DoSaveppt_drequest_Evaluation;
  CDataSet.Execute;
end;

procedure TfrmEvaluation.SetCDataSet(const Value: TClientDataSet);
begin
  FCDataSet := Value;
end;

procedure TfrmEvaluation.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

procedure TfrmEvaluation.SetSocketConnection(const Value: TSocketConnection);
begin
  FSocketConnection := Value;
  CDataSet.RemoteServer := Value;
  CDataSet.ProviderName := 'dsp_cmd';
end;

function TfrmEvaluation.DoGetppt_dEvaluation1: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dEvaluation1 ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckCheck_body);
    GetValue(CDataSet.FieldByName('AText11'), edWeight);
    GetValue(CDataSet.FieldByName('AText12'), edHeight);
    GetValue(CDataSet.FieldByName('AText2'), edWeight_for_age);
    GetValue(CDataSet.FieldByName('AText3'), edHeight_for_age);
    GetValue(CDataSet.FieldByName('AText4'), edWeight_for_height);
  finally
    CDataSet.close;
  end;
end;

function TfrmEvaluation.DoGetppt_dEvaluation2: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dEvaluation2 ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckProvide_advice);
    GetValue(CDataSet.FieldByName('A11'), ckBreast_milk_first_6_months);
    GetValue(CDataSet.FieldByName('A12'), ckFood);
    GetValue(CDataSet.FieldByName('A13'), ckExercise);
    GetValue(CDataSet.FieldByName('A2'), ckDoctor_referrals);
    GetValue(CDataSet.FieldByName('A21'), [rdIn_the_unit, rdOutside_the_unit]);
  finally
    CDataSet.close;
  end;
end;

function TfrmEvaluation.DoGetppt_dEvaluation3: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dEvaluation3 ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdRegular_basis, rdShould_development]);
    GetValue(CDataSet.FieldByName('A2'), [rdGovernment, rdOutside_government]);
  finally
    CDataSet.close;
  end;
end;

function TfrmEvaluation.DoGetppt_dEvaluation4: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dEvaluation4 ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckMuscle);
    GetValue(CDataSet.FieldByName('A2'), ckMain_muscles);
    GetValue(CDataSet.FieldByName('A3'), ckLanguage);
    GetValue(CDataSet.FieldByName('A4'), ckSociety);
    GetValue(CDataSet.FieldByName('A5'), ckBehavior_modification);
    GetValue(CDataSet.FieldByName('A6'), ckProvide_knowledge);
    GetValue(CDataSet.FieldByName('A7'), ckOther);
    GetValue(CDataSet.FieldByName('AText71'), edSpecify);
    GetValue(CDataSet.FieldByName('AText8'), edPeriod_Service);
  finally
    CDataSet.close;
  end;
end;

function TfrmEvaluation.DoGetppt_drequest_Evaluation: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_drequest_Evaluation ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdRequest, rdNot_request]);
    GetValue(CDataSet.FieldByName('AText11'), edCharges);
  finally
    CDataSet.close;
  end;
end;

function TfrmEvaluation.DoSaveppt_dEvaluation1: string;
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_dEvaluation1('+
      Prefix.PrefixInsertSQL+', A1, AText11, AText12, AText2, AText3, AText4)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + CheckBox(ckCheck_body);
    S := S + TextBox(edWeight);
    S := S + TextBox(edHeight);
    S := S + TextBox(edWeight_for_age);
    S := S + TextBox(edHeight_for_age);
    S := S + TextBox(edWeight_for_height, ');');
    result := S;
  finally

  end;
end;

function TfrmEvaluation.DoSaveppt_dEvaluation2: string;
//const
//  Insert =
//    'insert into ppt_dEvaluation2($#$#$, A1, A11, A12, A13, A2, A21)values(';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_dEvaluation2('+
      Prefix.PrefixInsertSQL+', A1, A11, A12, A13, A2, A21)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + CheckBox(ckProvide_advice);
    S := S + CheckBox(ckBreast_milk_first_6_months);
    S := S + CheckBox(ckFood);
    S := S + CheckBox(ckExercise);
    S := S + CheckBox(ckDoctor_referrals);
    S := S + RadioBox([rdIn_the_unit, rdOutside_the_unit], ');');
    result := S;
  finally
  end;
end;

function TfrmEvaluation.DoSaveppt_dEvaluation3: string;
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_dEvaluation3('+
      Prefix.PrefixInsertSQL+', A1, A2)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + RadioBox([rdRegular_basis, rdShould_development]);
    S := S + RadioBox([rdGovernment, rdOutside_government], ');');
  finally

  end;
end;

function TfrmEvaluation.DoSaveppt_dEvaluation4: string;
//const
//  Insert =
//    'insert into ppt_dEvaluation4($#$#$, A1, A2, A3, A4, A5, A6, A7, AText71, AText8)values(';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_dEvaluation4('+
      Prefix.PrefixInsertSQL+', A1, A2, A3, A4, A5, A6, A7, AText71, AText8)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + CheckBox(ckMuscle);
    S := S + CheckBox(ckMain_muscles);
    S := S + CheckBox(ckLanguage);
    S := S + CheckBox(ckSociety);
    S := S + CheckBox(ckBehavior_modification);
    S := S + CheckBox(ckProvide_knowledge);
    S := S + CheckBox(ckOther);
    S := S + TextBox(edSpecify);
    S := S + TextBox(edPeriod_Service, ');');
    result := S;
  finally

  end;
end;

function TfrmEvaluation.DoSaveppt_drequest_Evaluation: string;
//const
//  Insert = 'insert into ppt_drequest_Evaluation ' +
//    '($#$#$, A1, AText11)values(';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_drequest_Evaluation('+
      Prefix.PrefixInsertSQL+', A1, AText11)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + RadioBox([rdRequest, rdNot_request]);
    S := S + TextBox(edCharges, ');');
    result := S;
  finally
  end;
end;

function TfrmEvaluation.DoEditppt_dEvaluation1: string;
//const
//  Update = 'update ppt_dEvaluation1 set $#$#$ ';
var
  //SB, SB1: TStringBuilder;
  S : string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'update ppt_dEvaluation1 set ';
    S := S + CheckBox('A1', ckCheck_body);
    S := S + TextBox('AText11', edWeight);
    S := S + TextBox('AText12', edHeight);
    S := S + TextBox('AText2', edWeight_for_age);
    S := S + TextBox('AText3', edHeight_for_age);
    S := S + TextBox('AText4', edWeight_for_height, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

function TfrmEvaluation.DoEditppt_dEvaluation2: string;
//const
//  Update = 'update ppt_dEvaluation2 set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'update ppt_dEvaluation2 set ';
    S := S + CheckBox('A1', ckProvide_advice);
    S := S + CheckBox('A11', ckBreast_milk_first_6_months);
    S := S + CheckBox('A12', ckFood);
    S := S + CheckBox('A13', ckExercise);
    S := S + CheckBox('A2', ckDoctor_referrals);
    S := S + RadioBox('A21', [rdIn_the_unit, rdOutside_the_unit], '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

function TfrmEvaluation.DoEditppt_dEvaluation3: string;
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'update ppt_dEvaluation3 set ';
    S := S + RadioBox('A1', [rdRegular_basis, rdShould_development]);
    S := S + RadioBox('A2', [rdGovernment, rdOutside_government], '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

function TfrmEvaluation.DoEditppt_dEvaluation4: string;
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'update ppt_dEvaluation4 set ';
    S := S + CheckBox('A1', ckMuscle);
    S := S + CheckBox('A2', ckMain_muscles);
    S := S + CheckBox('A3', ckLanguage);
    S := S + CheckBox('A4', ckSociety);
    S := S + CheckBox('A5', ckBehavior_modification);
    S := S + CheckBox('A6', ckProvide_knowledge);
    S := S + CheckBox('A7', ckOther);
    S := S + TextBox('AText71', edSpecify);
    S := S + TextBox('AText8', edPeriod_Service, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

function TfrmEvaluation.DoEditppt_drequest_Evaluation: string;
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'update ppt_drequest_Evaluation set ';
    S := S + RadioBox('A1', [rdRequest, rdNot_request]);
    S := S + TextBox('AText11', edCharges, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

end.
