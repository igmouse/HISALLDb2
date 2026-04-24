unit frmDentalUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, AdvEdit, AdvMoneyEdit, AdvOfficeButtons, AdvGlassButton,
  ExtCtrls, ToolPanels, HISScrollBox, PrefixUpdateUnit, SConnect, DBClient,
  CommonKHS2, Generics.Collections, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, Menus, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxButtons, cxPC;
  //dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver;

type
  TfrmDental = class(TForm)
    sbMain: THISScrollBox;
    Adv2: TAdvToolPanel;
    ckCheck: TAdvOfficeCheckBox;
    ckAdvice_dental: TAdvOfficeCheckBox;
    AdvGlassButton1: TAdvGlassButton;
    Adv3: TAdvToolPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    Label14: TLabel;
    rdNo_tooth_decay: TAdvOfficeRadioButton;
    rdTooth_decay: TAdvOfficeRadioButton;
    edNumber_tooth: TAdvMoneyEdit;
    ckCaries: TAdvOfficeCheckBox;
    ckEmpty: TAdvOfficeCheckBox;
    ckFill_teeth: TAdvOfficeCheckBox;
    edEndodontics_number: TAdvMoneyEdit;
    edExtract_tooth_number: TAdvMoneyEdit;
    ckEndodontics: TAdvOfficeCheckBox;
    ckExtract_tooth: TAdvOfficeCheckBox;
    ckDenture: TAdvOfficeCheckBox;
    edDenture_number: TAdvMoneyEdit;
    edckIngrown_tooth_number: TAdvMoneyEdit;
    ckIngrown_tooth: TAdvOfficeCheckBox;
    AdvGlassButton3: TAdvGlassButton;
    edFill_teeth_number: TAdvMoneyEdit;
    Adv4: TAdvToolPanel;
    Label17: TLabel;
    Label20: TLabel;
    rdNormal_gums: TAdvOfficeRadioButton;
    rdGingivitis: TAdvOfficeRadioButton;
    edOther_check: TAdvEdit;
    ckSaliva_stones: TAdvOfficeCheckBox;
    ckScraping_stone_saliva: TAdvOfficeCheckBox;
    ckWhittle_root: TAdvOfficeCheckBox;
    ckPeriodontal_inflammation: TAdvOfficeCheckBox;
    ckOther_check: TAdvOfficeCheckBox;
    edOther_Treat: TAdvEdit;
    ckOther_Treat: TAdvOfficeCheckBox;
    AdvGlassButton4: TAdvGlassButton;
    Adv5: TAdvToolPanel;
    rdCare_unit: TAdvOfficeRadioButton;
    rdOther_services: TAdvOfficeRadioButton;
    AdvGlassButton5: TAdvGlassButton;
    Adv6: TAdvToolPanel;
    ckScrape_plaque_and_clean: TAdvOfficeCheckBox;
    AdvGlassButton6: TAdvGlassButton;
    Adv7: TAdvToolPanel;
    Label90: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    rdNot_request: TAdvOfficeRadioButton;
    rdRequest: TAdvOfficeRadioButton;
    AdvGlassButton13: TAdvGlassButton;
    edCharges: TAdvMoneyEdit;
    AdvToolPanel1: TAdvToolPanel;
    Label2: TLabel;
    edLicense_number: TAdvEdit;
    AdvGlassButton2: TAdvGlassButton;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label6: TLabel;
    bSave: TcxButton;
    deVisitDate: TcxDateEdit;
    bClose: TcxButton;
    procedure ClearClick(Sender: TObject);
    procedure bCloseClick(Sender: TObject);
    procedure bSaveClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FCDataSet: TClientDataSet;
    FPrefix: TPrefixUpdate;
    FSocketConnection: TSocketConnection;
    procedure SetCDataSet(const Value: TClientDataSet);
    procedure SetPrefix(const Value: TPrefixUpdate);
    procedure SetSocketConnection(const Value: TSocketConnection);
    function DoGetppt_ddental_licent_no: boolean;
    function DoGetppt_ddental_knowledge: boolean;
    function DoGetppt_ddental_condition: boolean;
    function DoGetppt_dperiodontal_condition: boolean;
    function DoGetppt_dscrape_plaque_pregnancy_patient: boolean;
    function DoGetppt_dscrape_plaque_pregnancy_activity: boolean;
    function DoGetppt_drequest_compensation_dental: boolean;

    function DoSaveppt_ddental_licent_no: string;
    function DoSaveppt_ddental_knowledge: string;
    function DoSaveppt_ddental_condition: string;
    function DoSaveppt_dperiodontal_condition: string;
    function DoSaveppt_dscrape_plaque_pregnancy_patient: string;
    function DoSaveppt_dscrape_plaque_pregnancy_activity: string;
    function DoSaveppt_drequest_compensation_dental: string;

    function DoEditppt_ddental_licent_no: string;
    function DoEditppt_ddental_knowledge: string;
    function DoEditppt_ddental_condition: string;
    function DoEditppt_dperiodontal_condition: string;
    function DoEditppt_dscrape_plaque_pregnancy_patient: string;
    function DoEditppt_dscrape_plaque_pregnancy_activity: string;
    function DoEditppt_drequest_compensation_dental: string;

    function DoGetSaveppt_ddental_licent_no: boolean;
    function DoGetSaveppt_ddental_knowledge: boolean;
    function DoGetSaveppt_ddental_condition: boolean;
    function DoGetSaveppt_dperiodontal_condition: boolean;
    function DoGetSaveppt_dscrape_plaque_pregnancy_patient: boolean;
    function DoGetSaveppt_dscrape_plaque_pregnancy_activity: boolean;
    function DoGetSaveppt_drequest_compensation_dental: boolean;

    function DoGetSave(F: string): boolean;
    procedure DoClear(Sender: TObject);
    procedure DoClearAll;
    function DoSaveSQL: TList<string>; virtual;
    function DoUpdateSQL: TList<string>; virtual;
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
//  frmDental: TfrmDental;

implementation
uses dmMasterUnit, frmPPItemizedUnit;
{$R *.dfm}

class function TfrmDental.Edit(Prefix: TPrefixUpdate): boolean;
var
  frm: TfrmDental;
begin
  frm := TfrmDental.Create(nil);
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

procedure TfrmDental.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  //Prefix := nil;
  CDataSet.Close;
  CDataSet.Free;
  //SocketConnection := nil;
end;

procedure TfrmDental.FormCreate(Sender: TObject);
begin
  CDataSet := TClientDataSet.Create(self);
  //AdvX1.TabOrder := 0;
  Adv2.TabOrder := 1;
  Adv3.TabOrder := 2;
  Adv4.TabOrder := 3;
  Adv5.TabOrder := 4;
  Adv6.TabOrder := 5;
  Adv7.TabOrder := 6;
end;

function TfrmDental.DoGetSaveHeader: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_hdental');
end;

class function TfrmDental.Insert(Prefix: TPrefixUpdate): boolean;
var
  frm: TfrmDental;
begin
  frm := TfrmDental.Create(nil);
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

procedure TfrmDental.bCloseClick(Sender: TObject);
begin
  close;
end;

procedure TfrmDental.bSaveClick(Sender: TObject);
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

procedure TfrmDental.ClearClick(Sender: TObject);
begin
  DoClear(TWinControl(Sender).Parent);
end;

procedure TfrmDental.DoClear(Sender: TObject);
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

procedure TfrmDental.DoClearAll;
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

function TfrmDental.DoEditppt_ddental_condition: string;
//const
//  Update = 'update ppt_ddental_condition set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;

  try
    S := 'update ppt_ddental_condition set ';
    S := S + RadioBox('A1', [rdNo_tooth_decay, rdTooth_decay]);
    S := S + TextBox('AText11', edNumber_tooth);
    S := S + CheckBox('A3', ckCaries);
    S := S + CheckBox('A4', ckEmpty);
    S := S + CheckBox('A5', ckFill_teeth);
    S := S + TextBox('AText51', edFill_teeth_number);
    S := S + CheckBox('A6', ckExtract_tooth);
    S := S + TextBox('AText61', edExtract_tooth_number);
    S := S + CheckBox('A7', ckEndodontics);
    S := S + TextBox('AText71', edEndodontics_number);
    S := S + CheckBox('A8', ckIngrown_tooth);
    S := S + TextBox('AText81', edckIngrown_tooth_number);
    S := S + CheckBox('A9', ckDenture);
    S := S + TextBox('AText91', edDenture_number, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally

  end;
end;

function TfrmDental.DoEditppt_ddental_knowledge: string;
//const
//  Update = 'update ppt_ddental_knowledge set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'update ppt_ddental_knowledge set ';
    S := S + CheckBox('A1', ckCheck);
    S := S + CheckBox('A2', ckAdvice_dental, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

function TfrmDental.DoEditppt_ddental_licent_no: string;
//const
//  Update = 'update ppt_ddental_licent_no set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'update ppt_ddental_licent_no set ';
    S := S + TextBox('AText1', edLicense_number, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

function TfrmDental.DoEditppt_dperiodontal_condition: string;
//const
//  Update = 'update ppt_dperiodontal_condition set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;

  try
    // A1, A2, A3, A4, AText41, A5, A6, A7, AText71
    S := 'update ppt_dperiodontal_condition set ';
    S := S + RadioBox('A1', [rdNormal_gums, rdGingivitis]);
    S := S + CheckBox('A2', ckSaliva_stones);
    S := S + CheckBox('A3', ckPeriodontal_inflammation);
    S := S + CheckBox('A4', ckOther_check);
    S := S + TextBox('AText41', edOther_check);
    S := S + CheckBox('A5', ckScraping_stone_saliva);
    S := S + CheckBox('A6', ckWhittle_root);
    S := S + CheckBox('A7', ckOther_Treat);
    S := S + TextBox('AText71', edOther_Treat, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

function TfrmDental.DoEditppt_drequest_compensation_dental: string;
//const
  //Update = 'update ppt_drequest_compensation_dental set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'update ppt_drequest_compensation_dental set ';
    S := S + RadioBox('A1', [rdRequest, rdNot_request]);
    S := S + TextBox('AText11', edCharges, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

function TfrmDental.DoEditppt_dscrape_plaque_pregnancy_activity: string;
//const
  //Update = 'update ppt_dscrape_plaque_pregnancy_activity set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;

  try
    S := 'update ppt_dscrape_plaque_pregnancy_activity set ';
    S := S + CheckBox('A1', ckScrape_plaque_and_clean, '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

function TfrmDental.DoEditppt_dscrape_plaque_pregnancy_patient: string;
//const
  //Update = 'update ppt_dscrape_plaque_pregnancy_patient set $#$#$ ';
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;

  try
    S := 'update ppt_dscrape_plaque_pregnancy_patient set ';
    S := S + RadioBox('A1', [rdCare_unit, rdOther_services], '');
    S := S + Prefix.PrefixUpdateSQL;
    result := S;
  finally
  end;
end;

function TfrmDental.DoGetppt_ddental_condition: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_ddental_condition ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdNo_tooth_decay, rdTooth_decay]);
    GetValue(CDataSet.FieldByName('AText11'), edNumber_tooth);
    GetValue(CDataSet.FieldByName('A3'), ckCaries);
    GetValue(CDataSet.FieldByName('A4'), ckEmpty);
    GetValue(CDataSet.FieldByName('A5'), ckFill_teeth);
    GetValue(CDataSet.FieldByName('AText51'), edFill_teeth_number);
    GetValue(CDataSet.FieldByName('A6'), ckExtract_tooth);
    GetValue(CDataSet.FieldByName('AText61'), edExtract_tooth_number);
    GetValue(CDataSet.FieldByName('A7'), ckEndodontics);
    GetValue(CDataSet.FieldByName('AText71'), edEndodontics_number);
    GetValue(CDataSet.FieldByName('A8'), ckIngrown_tooth);
    GetValue(CDataSet.FieldByName('AText81'), edckIngrown_tooth_number);
    GetValue(CDataSet.FieldByName('A9'), ckDenture);
    GetValue(CDataSet.FieldByName('AText91'), edDenture_number);
  finally
    CDataSet.Close;
  end;
end;

function TfrmDental.DoGetppt_ddental_knowledge: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_ddental_knowledge ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckCheck);
    GetValue(CDataSet.FieldByName('A2'), ckAdvice_dental);
  finally
    CDataSet.Close;
  end;
end;

function TfrmDental.DoGetppt_ddental_licent_no: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_ddental_licent_no ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('AText1'), edLicense_number);
  finally
    CDataSet.Close;
  end;
end;

function TfrmDental.DoGetppt_dperiodontal_condition: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dperiodontal_condition ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdNormal_gums, rdGingivitis]);
    GetValue(CDataSet.FieldByName('A2'), ckSaliva_stones);
    GetValue(CDataSet.FieldByName('A3'), ckPeriodontal_inflammation);
    GetValue(CDataSet.FieldByName('A4'), ckOther_check);
    GetValue(CDataSet.FieldByName('AText41'), edOther_check);
    GetValue(CDataSet.FieldByName('A5'), ckScraping_stone_saliva);
    GetValue(CDataSet.FieldByName('A6'), ckWhittle_root);
    GetValue(CDataSet.FieldByName('A7'), ckOther_Treat);
    GetValue(CDataSet.FieldByName('AText71'), edOther_Treat);
  finally
    CDataSet.Close;
  end;

end;

function TfrmDental.DoGetppt_drequest_compensation_dental: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_drequest_compensation_dental ' + Prefix.PrefixUpdateSQL;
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

function TfrmDental.DoGetppt_dscrape_plaque_pregnancy_activity: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dscrape_plaque_pregnancy_activity ' + Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), ckScrape_plaque_and_clean);
  finally
    CDataSet.Close;
  end;
end;

function TfrmDental.DoGetppt_dscrape_plaque_pregnancy_patient: boolean;
begin
  if SocketConnection = nil then
    exit;
  if CDataSet.RemoteServer = nil then
    CDataSet.RemoteServer := SocketConnection;
  CDataSet.CommandText :=
    'select * from ppt_dscrape_plaque_pregnancy_patient ' +
    Prefix.PrefixUpdateSQL;
  CDataSet.Open;
  try
    result := not CDataSet.IsEmpty;
    if not result then
      exit;
    Prefix.OutVisitDate := CDataSet.FieldByName('OUT_VT_DATE').AsDateTime;
    GetValue(CDataSet.FieldByName('A1'), [rdCare_unit, rdOther_services]);
  finally
    CDataSet.Close;
  end;
end;

function TfrmDental.DoGetSave(F: string): boolean;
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

function TfrmDental.DoGetSaveppt_ddental_condition: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_ddental_condition');
end;

function TfrmDental.DoGetSaveppt_ddental_knowledge: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_ddental_knowledge');
end;

function TfrmDental.DoGetSaveppt_ddental_licent_no: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_ddental_licent_no');
end;

function TfrmDental.DoGetSaveppt_dperiodontal_condition: boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dperiodontal_condition');
end;

function TfrmDental.DoGetSaveppt_drequest_compensation_dental
  : boolean;
begin
  result := DoGetSave('select OP_HN from ppt_drequest_compensation_dental');
end;

function TfrmDental.DoGetSaveppt_dscrape_plaque_pregnancy_activity
  : boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dscrape_plaque_pregnancy_activity');
end;

function TfrmDental.DoGetSaveppt_dscrape_plaque_pregnancy_patient
  : boolean;
begin
  result := DoGetSave('select OP_HN from ppt_dscrape_plaque_pregnancy_patient');
end;

function TfrmDental.DoSaveppt_ddental_condition: string;
//const
//  insert =
//    'insert into ppt_ddental_condition($#$#$, A1, AText11, A3, A4, A5, AText51, A6, AText61, A7, AText71, A8, AText81, A9, AText91)values(';
var

  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_ddental_condition('+
      Prefix.PrefixInsertSQL+', A1, AText11, A3, A4, A5, AText51, A6, AText61, A7, AText71, A8, AText81, A9, AText91)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + RadioBox([rdNo_tooth_decay, rdTooth_decay]);
    S := S + TextBox(edNumber_tooth);
    S := S + CheckBox(ckCaries);
    S := S + CheckBox(ckEmpty);
    S := S + CheckBox(ckFill_teeth);
    S := S + TextBox(edFill_teeth_number);
    S := S + CheckBox(ckExtract_tooth);
    S := S + TextBox(edExtract_tooth_number);
    S := S + CheckBox(ckEndodontics);
    S := S + TextBox(edEndodontics_number);
    S := S + CheckBox(ckIngrown_tooth);
    S := S + TextBox(edckIngrown_tooth_number);
    S := S + CheckBox(ckDenture);
    S := S + TextBox(edDenture_number, ');');
    result := S;
  finally

  end;
end;

function TfrmDental.DoSaveppt_ddental_knowledge: string;
//const
//  insert = 'insert into ppt_ddental_knowledge($#$#$, A1, A2)values(';
var

  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_ddental_knowledge('+
      Prefix.PrefixInsertSQL+', A1, A2)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + CheckBox(ckCheck);
    S := S + CheckBox(ckAdvice_dental, ');');
    result := S;
  finally

  end;
end;

function TfrmDental.DoSaveppt_ddental_licent_no: string;
//const
//  insert = 'insert into ppt_ddental_licent_no($#$#$, AText1)values(';
var

  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_ddental_licent_no('+
      Prefix.PrefixInsertSQL+', AText1)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + TextBox(edLicense_number, ');');
    result := S;
  finally

  end;
end;

function TfrmDental.DoSaveppt_dperiodontal_condition: string;
//const
//  insert =
//    'insert into ppt_dperiodontal_condition($#$#$, A1, A2, A3, A4, AText41, A5, A6, A7, AText71)values(';
var

  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_dperiodontal_condition('+
      Prefix.PrefixInsertSQL+', A1, A2, A3, A4, AText41, A5, A6, A7, AText71)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + RadioBox([rdNormal_gums, rdGingivitis]);
    S := S + CheckBox(ckSaliva_stones);
    S := S + CheckBox(ckPeriodontal_inflammation);
    S := S + CheckBox(ckOther_check);
    S := S + TextBox(edOther_check);
    S := S + CheckBox(ckScraping_stone_saliva);
    S := S + CheckBox(ckWhittle_root);
    S := S + CheckBox(ckOther_Treat);
    S := S + TextBox(edOther_Treat, ');');
    result := S;
  finally

  end;
end;

function TfrmDental.DoSaveppt_drequest_compensation_dental
  : string;
//const
//  insert = 'insert into ppt_drequest_compensation_dental ' +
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
    S := 'insert into ppt_drequest_compensation_dental('+
      Prefix.PrefixInsertSQL+', A1, AText11)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + RadioBox([rdRequest, rdNot_request]);
    S := S + TextBox(edCharges, ');');
    result := S;
  finally

  end;
end;

function TfrmDental.DoSaveppt_dscrape_plaque_pregnancy_activity: string;
var
  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_dscrape_plaque_pregnancy_activity('+
      Prefix.PrefixInsertSQL+', A1)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + CheckBox(ckScrape_plaque_and_clean, ');');
    result := S;
  finally

  end;
end;

function TfrmDental.DoSaveppt_dscrape_plaque_pregnancy_patient
  : string;
//const
//  insert = 'insert into ppt_dscrape_plaque_pregnancy_patient ' +
//    '($#$#$, A1)values(';
var

  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_dscrape_plaque_pregnancy_patient('+
      Prefix.PrefixInsertSQL+', A1)values('+
      Prefix.StringInsertSQL + ', ';
    S := S + RadioBox([rdNormal_gums, rdGingivitis], ');');
    result := S;
  finally

  end;
end;

function TfrmDental.DoSaveSQL: TList<string>;
var
  S: string;
  i: integer;
begin
  result := TList<string>.Create;
  try
    result.Add(DoSaveppt_ddental_licent_no);
    result.Add(DoSaveppt_ddental_knowledge);
    result.Add(DoSaveppt_ddental_condition);
    result.Add(DoSaveppt_dperiodontal_condition);
    result.Add(DoSaveppt_dscrape_plaque_pregnancy_patient);
    result.Add(DoSaveppt_dscrape_plaque_pregnancy_activity);
    result.Add(DoSaveppt_drequest_compensation_dental);
  finally
  end;
end;

function TfrmDental.DoUpdateSQL: TList<string>;
var
  S: string;
  i: integer;
begin
  result := TList<string>.Create;
  try
    result.Add(DoEditppt_ddental_licent_no);
    result.Add(DoEditppt_ddental_knowledge);
    result.Add(DoEditppt_ddental_condition);
    result.Add(DoEditppt_dperiodontal_condition);
    result.Add(DoEditppt_dscrape_plaque_pregnancy_patient);
    result.Add(DoEditppt_dscrape_plaque_pregnancy_activity);
    result.Add(DoEditppt_drequest_compensation_dental);
  finally
  end;
end;

procedure TfrmDental.Get;
begin
  DoClearAll;
  DoGetppt_ddental_licent_no;
  DoGetppt_ddental_knowledge;
  DoGetppt_ddental_condition;
  DoGetppt_dperiodontal_condition;
  DoGetppt_dscrape_plaque_pregnancy_patient;
  DoGetppt_dscrape_plaque_pregnancy_activity;
  DoGetppt_drequest_compensation_dental;
end;

procedure TfrmDental.GetDefault;
begin

end;

function TfrmDental.DoSaveHeader: string;
var

  S: string;
begin
  if Prefix.HN = '' then
  begin
    result := '';
    exit;
  end;
  try
    S := 'insert into ppt_hdental('+Prefix.PrefixInsertSQL+')values(';
    S := S+Prefix.StringInsertSQL+');';
    result := S;
  finally

  end;
end;

procedure TfrmDental.Save;
begin
  if not DoGetSaveHeader then
  begin
    CDataSet.CommandText := DoSaveHeader;
    CDataSet.Execute;
  end;

  if DoGetSaveppt_ddental_licent_no then
    CDataSet.CommandText := DoEditppt_ddental_licent_no
  else
    CDataSet.CommandText := DoSaveppt_ddental_licent_no;
  CDataSet.Execute;

  if DoGetSaveppt_ddental_knowledge then
    CDataSet.CommandText := DoEditppt_ddental_knowledge
  else
    CDataSet.CommandText := DoSaveppt_ddental_knowledge;
  CDataSet.Execute;

  if DoGetSaveppt_ddental_condition then
    CDataSet.CommandText := DoEditppt_ddental_condition
  else
    CDataSet.CommandText := DoSaveppt_ddental_condition;
  CDataSet.Execute;

  if DoGetSaveppt_dperiodontal_condition then
    CDataSet.CommandText := DoEditppt_dperiodontal_condition
  else
    CDataSet.CommandText := DoSaveppt_dperiodontal_condition;
  CDataSet.Execute;

  if DoGetSaveppt_dscrape_plaque_pregnancy_patient then
    CDataSet.CommandText := DoEditppt_dscrape_plaque_pregnancy_patient
  else
    CDataSet.CommandText := DoSaveppt_dscrape_plaque_pregnancy_patient;
  CDataSet.Execute;

  if DoGetSaveppt_dscrape_plaque_pregnancy_activity then
    CDataSet.CommandText := DoEditppt_dscrape_plaque_pregnancy_activity
  else
    CDataSet.CommandText := DoSaveppt_dscrape_plaque_pregnancy_activity;
  CDataSet.Execute;

  if DoGetSaveppt_drequest_compensation_dental then
    CDataSet.CommandText := DoEditppt_drequest_compensation_dental
  else
    CDataSet.CommandText := DoSaveppt_drequest_compensation_dental;
  CDataSet.Execute;
end;

procedure TfrmDental.SetCDataSet(const Value: TClientDataSet);
begin
  FCDataSet := Value;
end;

procedure TfrmDental.SetPrefix(const Value: TPrefixUpdate);
begin
  FPrefix := Value;
end;

procedure TfrmDental.SetSocketConnection
  (const Value: TSocketConnection);
begin
  FSocketConnection := Value;
  CDataSet.RemoteServer := Value;
  CDataSet.ProviderName := 'dsp_cmd';
end;


end.
