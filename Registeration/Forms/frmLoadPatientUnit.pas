unit frmLoadPatientUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxPC, cxSSheet, Menus, StdCtrls,
  cxButtons, tmsAdvGridExcel, Grids, AdvObj, BaseGrid, AdvGrid, AdvGridWorkbook,
  cxContainer, cxEdit, cxLabel, cxSSTypes, cxSSStyles, WPatientUnit,
  Generics.Collections, MessageBoxUnit, Generics.Defaults, cxCheckBox, DB,
  DBClient, commonkhs, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, cxTextEdit, cxMaskEdit, cxSpinEdit, CommonDll, dmPrintUnit, MainUnit,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxPCdxBarPopupMenu;

type
  // TWordA2Z = ['A', 'B'];
  TfrmLoadPatient = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    bLoadFile: TcxButton;
    ssLoadXLS: TcxSpreadSheet;
    odLoad: TOpenDialog;
    bImport: TcxButton;
    cxCheckBox1: TcxCheckBox;
    cxButton1: TcxButton;
    cdsTemp: TClientDataSet;
    cdsTemp1: TClientDataSet;
    sePrintStickerCount: TcxSpinEdit;
    Label1: TLabel;
    cbCheckPrintSticker: TcxCheckBox;
    seHNCount: TcxSpinEdit;
    Label2: TLabel;
    procedure bLoadFileClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure bImportClick(Sender: TObject);
  private
    FPatients: TList<TWPatient>;
    { Private declarations }
    procedure SetBolder(R: TRect; ABolder: integer);
    procedure SetBackgroundColor(aCol, aRow: integer;
      ABackgroundColor: TcxSSColor);
    procedure SetRectBackgroundColor(R: TRect; ABackgroundColor: TcxSSColor);
    procedure SetText(aCol, aRow: integer; AText: string);
    procedure SetRectFont(R: TRect; AFontName: string; AFontSize: integer;
      AHorzTextAlign, AVertTextAlign: integer; AFontStyle: TFontStyles = []);
    procedure SetFont(aCol, aRow: integer; AFontName: string;
      AFontSize: integer; AHorzTextAlign, AVertTextAlign: integer;
      AFontStyle: TFontStyles = []);
    // procedure SetFontAlign(aCol, aRow: integer; Align: TAlign);
    function ExcelLastRow(aCol: integer): integer;
    procedure SetPatients(const Value: TList<TWPatient>);
    procedure DoLoad(AFile: string);
    function GetText(aCol, aRow: integer): string;
    function GetDate(aCol, aRow: integer): TDateTime;
    function GetInteger(aCol, aRow: integer): integer;
    function GetRows(aRow: integer): TWPatient;
    function FindError(Patients: TList<TWPatient>): boolean;
    procedure SetFromExcel;
    procedure DoSave;
    function DoADDSave(Patent: TWPatient): string;
    //procedure PrintSticker(HN: string; PrintCount: integer);
    function CheckPrefix(prefix: string): boolean;
    function CheckSex(sex: string): integer;
    { Public declarations }
    function Load: boolean;
    property Patients: TList<TWPatient>read FPatients write SetPatients;
  end;

var
  frmLoadPatient: TfrmLoadPatient;

procedure LoadPatient;

implementation

uses dmMasterUnit, dmRegUnit;
{$R *.dfm}

procedure LoadPatient;
begin
  frmLoadPatient := TfrmLoadPatient.Create(application);
  try
    frmLoadPatient.ShowModal;
  finally
    frmLoadPatient.Free;
  end;
end;

procedure TfrmLoadPatient.SetFont(aCol, aRow: integer; AFontName: string;
  AFontSize: integer; AHorzTextAlign, AVertTextAlign: integer;
  AFontStyle: TFontStyles = []);
var
  s: TcxSSDataType;
  d: TDateTime;
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      Style.Font.Name := AFontName;
      Style.Font.Size := AFontSize;
      Style.Font.Style := AFontStyle;
      Style.VertTextAlign := TcxVertTextAlign(AVertTextAlign);
      Style.HorzTextAlign := TcxHorzTextAlign(AHorzTextAlign);
      if aCol = 0 then
        Style.Format := 1;
    finally
      Free;
    end;
end;

procedure TfrmLoadPatient.SetFromExcel;
var
  i, j: integer;
begin
  ssLoadXLS.Sheet.Cols.Size[0] := 150;
  ssLoadXLS.Sheet.Cols.Size[1] := 50;
  ssLoadXLS.Sheet.Cols.Size[2] := 80;
  ssLoadXLS.Sheet.Cols.Size[3] := 150;
  ssLoadXLS.Sheet.Cols.Size[4] := 150;
  ssLoadXLS.Sheet.Cols.Size[5] := 80;
  ssLoadXLS.Sheet.Cols.Size[6] := 80;
  ssLoadXLS.Sheet.Cols.Size[7] := 80;
  SetRectFont(Rect(0, 0, 7, 0), 'AngsanaUPC', 16,
    integer(TcxHorzTextAlign.haCENTER), integer(TcxVertTextAlign.vaCENTER),
    [fsBold]);
  SetRectBackgroundColor(Rect(0, 0, 7, 0), 45);
  i := ExcelLastRow(0);
  SetRectBackgroundColor(Rect(1, 0, 7, i - 1), 39);
  SetRectFont(Rect(1, 0, 7, i - 1), 'AngsanaUPC', 17,
    integer(TcxHorzTextAlign.haLEFT), integer(TcxVertTextAlign.vaCENTER));
  SetBolder(Rect(0, 0, 7, i - 1), 11);
  for j := 1 to i - 1 do
  begin
    SetBolder(Rect(0, j, 7, j - 1), 3);
  end;
  SetBolder(Rect(0, 0, 7, 0), 7);
  SetBolder(Rect(0, 0, 7, 0), 11);
end;

procedure TfrmLoadPatient.SetPatients(const Value: TList<TWPatient>);
begin
  FPatients := Value;
end;

procedure TfrmLoadPatient.SetRectFont(R: TRect; AFontName: string;
  AFontSize: integer; AHorzTextAlign, AVertTextAlign: integer;
  AFontStyle: TFontStyles = []);
var
  i, j: integer;
begin
  for i := R.Top to R.Right do
  begin
    for j := R.Left to R.Bottom do
    begin
      SetFont(i, j, AFontName, AFontSize, AHorzTextAlign, AVertTextAlign,
        AFontStyle);
    end;
  end;
end;

procedure TfrmLoadPatient.DoLoad(AFile: string);
var
  i1, i: integer;
  i2: integer;
  i3: integer;
  i4: integer;
  WPatient: TWPatient;
begin
  try
    ssLoadXLS.BeginUpdate;
    ssLoadXLS.LoadFromFile(AFile);
    Patients.Clear;
    for i := 1 to ExcelLastRow(0) - 1 do
    begin
      WPatient := GetRows(i);
      Patients.Add(WPatient);
    end;
  finally
     ssLoadXLS.EndUpdate;
  end;
end;

function TfrmLoadPatient.ExcelLastRow(aCol: integer): integer;
var
  i: integer;
  s: string;
begin
  i := 1;
  repeat
    with ssLoadXLS.Sheet.GetCellObject(aCol, i) do
    begin
      s := Text;
    end;
    inc(i);
  until s = '';
  result := i - 1;
end;

function TfrmLoadPatient.FindError(Patients: TList<TWPatient>): boolean;
var
  Patient: TWPatient;
  s: string;
begin
  result := false;
  for Patient in Patients do
  begin
    if Patient.Error then
    begin
      result := true;
    end;
  end;
end;

procedure TfrmLoadPatient.FormCreate(Sender: TObject);
begin
  Patients := TList<TWPatient>.Create;
  cdsTemp1.Close;
  cdsTemp1.CommandText := 'select pb_pfx_des from pbm_pfx order by pb_pfx_des';
  cdsTemp1.Open;
end;

procedure TfrmLoadPatient.FormDestroy(Sender: TObject);
begin
  cdsTemp1.Close;
  Patients.Clear;
  Patients.Free;
end;

function TfrmLoadPatient.GetRows(aRow: integer): TWPatient;
var
  sex: integer;
  temp: Int64;
  b: TStringBuilder;
  s: string;
  C: char;
begin
  result := TWPatient.Create;
  result.Error := false;
  result.IDCard := GetText(0, aRow);
  {
    b := TStringBuilder.Create;
    b.Append(result.IDCard);
    b.Replace(result.IDCard, '-', '');
    }
  if not TryStrToInt64(result.IDCard, temp) then
  begin
    result.Error := true;
    if result.ErrorMessages.Count = 0 then
      result.ErrorMessages.Add('[' + char($40 + 1) + ', ' + inttostr(aRow + 1)
          + ']');
    result.ErrorMessages.Add('ID Card ไม่ถูกต้อง');
  end;

  if length(result.IDCard) <> 13 then
  begin
    result.Error := true;
    if result.ErrorMessages.Count = 0 then
      result.ErrorMessages.Add('[' + char($40 + 1) + ', ' + inttostr(aRow + 1)
          + ']');
    result.ErrorMessages.Add('ID Card ไม่เท่ากับ 13 ตัว');
  end;

  if TryStrToInt(GetText(1, aRow), sex) then
    result.sex := sex
  else
  begin
    result.sex := CheckSex(GetText(1, aRow));
  end;

  result.prefix := GetText(2, aRow);

  if CheckPrefix(result.prefix) then
  begin
    if result.ErrorMessages.Count = 0 then
      result.ErrorMessages.Add('[' + char($40 + 3) + ', ' + inttostr(aRow + 1)
          + ']');
    result.ErrorMessages.Add('คำนำหน้าไม่ตรงกับฐานข้อมูลที่มีอยู่');
    result.Error := true;
  end;

  result.FirstName := GetText(3, aRow);
  result.LastName := GetText(4, aRow);
  result.Ages := GetInteger(5, aRow);
  result.School := GetText(6, aRow);
  result.AClass := GetText(7, aRow);

  if (result.sex = 0) or (result.sex > 2) then
  begin
    if result.ErrorMessages.Count = 0 then
      result.ErrorMessages.Add('[' + char($40 + 2) + ', ' + inttostr(aRow + 1)
          + ']');
    result.ErrorMessages.Add('ไม่มี เพศ');
    result.Error := true;
  end;

  if result.IDCard = '' then
  begin
    if result.ErrorMessages.Count = 0 then
      result.ErrorMessages.Add('[' + char($40 + 1) + ', ' + inttostr(aRow + 1)
          + ']');
    result.ErrorMessages.Add('ไม่มี ID Card');
    result.Error := true;
  end;

  if result.prefix = '' then
  begin
    if result.ErrorMessages.Count = 0 then
      result.ErrorMessages.Add('[' + char($40 + 3) + ', ' + inttostr(aRow + 1)
          + ']');
    result.ErrorMessages.Add('ไม่มี คำนำหน้า');
    result.Error := true;
  end;

  if result.FirstName = '' then
  begin
    if result.ErrorMessages.Count = 0 then
      result.ErrorMessages.Add('[' + char($40 + 4) + ', ' + inttostr(aRow + 1)
          + ']');
    result.ErrorMessages.Add('ไม่มี ชื่อ');
    result.Error := true;
  end;

  if result.LastName = '' then
  begin
    if result.ErrorMessages.Count = 0 then
      result.ErrorMessages.Add('[' + char($40 + 5) + ', ' + inttostr(aRow + 1)
          + ']');
    result.ErrorMessages.Add('ไม่มี นามสกุล');
    result.Error := true;
  end;

  if result.Ages = 0 then
  begin
    if result.ErrorMessages.Count = 0 then
      result.ErrorMessages.Add('[' + char($40 + 6) + ', ' + inttostr(aRow + 1)
          + ']');
    result.ErrorMessages.Add('ไม่มีอายุหรืออายุผิดพลาด');
    result.Error := true;
  end;

  if result.BirthDay = EncodeDate(1899, 12, 30) then
  begin
    if result.ErrorMessages.Count = 0 then
      result.ErrorMessages.Add('[' + char($40 + 6) + ', ' + inttostr(aRow + 1)
          + ']');
    result.ErrorMessages.Add('ไม่มีอายุ');
    result.Error := true;
  end;
end;

function TfrmLoadPatient.GetText(aCol, aRow: integer): string;
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      result := trim(Text);
    finally
      Free;
    end;
end;

function TfrmLoadPatient.GetDate(aCol, aRow: integer): TDateTime;
var
  d: TDateTime;
begin
  // ssLoadXLS.Sheet.GetCellObject(aCol, aRow).CellValue
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      try
        result := CellValue;
      except
        result := EncodeDate(1899, 12, 30);
      end;
    finally
      Free;
    end;
end;

function TfrmLoadPatient.GetInteger(aCol, aRow: integer): integer;
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      try
        result := CellValue;
      except
        result := 0;
      end;
    finally
      Free;
    end;
end;

function TfrmLoadPatient.Load: boolean;
var
  s: string;
begin
  result := false;
  if odLoad.Execute then
  begin
    DoLoad(odLoad.FileName);
    SetFromExcel;
    if FindError(Patients) then
    begin
      // ShowMessage('มีข้อมูลบ้างส่วนที่ผิดผลาด');
      AMessageBoxEX(Patients);
      result := true;
      exit;
    end;
  end;
end;

function TfrmLoadPatient.DoADDSave(Patent: TWPatient): string;
var
  s: string;
  Thai_sts: string;
  op_disease_sts: string;
  sex, HN, LocalHN: string;
  DT: TDateTime;
  VisitNumber, AssignNumber: integer;
  //DD: TDictionary<TKey,TValue>;
  // SL: TStringList;
  // i: integer;
  Commands: TList<string>;
begin
  HN := dm_reg.GenerateHN;
  LocalHN := dm_reg.GenerateLocalHN;
  Commands := TList<string>.Create;

  op_disease_sts := '';

  case Patent.sex of
    1:
      sex := 'ชาย';
    2:
      sex := 'หญิง';
  end;

  Thai_sts := 'THAI';

  s :=
    'insert into opm_pt(pb_race_cd,op_hn,pb_pfx_des,op_name,op_sname,op_name_eng, '
    +
    'op_sname_eng,op_alias_name,op_nick_name, op_bld_grp, '
    +
    'op_bld_rh,op_id_no,op_ssn_no,op_id30_no,op_passport_no, '
    +
    'op_car_licence_no,op_other_no,op_other_no1,op_birth,op_sex, '
    +
    'op_mry_sts,pb_natl_cd,pb_reli_cd,pb_occp_cd,op_addr, '
    +
    'pb_dist_cd,pb_ampr_cd,pb_prov_cd,pb_ctry_cd,pb_post_cd, '
    + 'op_tel, op_ref_name, op_ref_addr1, ' +
    'op_ref_addr2, op_ref_tel, '
    + 'ar_code,op_allergy, ' +
    'op_food, ' + 'op_sounddex,op_thai_sts,fn_pay_cd,fn_pay_cd2, ' +
    'fn_pay_cd3, pb_user_create, pb_street_des, op_email, ' +
    'op_addr1, ' +
    'pb_dist_cd1,pb_ampr_cd1,pb_prov_cd1,pb_ctry_cd1,pb_post_cd1, '
    + 'op_tel1,op_father_name,op_mother_name,op_id_home,op_id_home1,pb_street_des1, op_disease_sts, '
    + 'pb_user_last, pb_user_now '
    + ')values('
    + QtdStrNull(DefaultHN.RACE)
    + QtdStrNull(HN)
    + QtdStrNull(Patent.prefix)
    + QtdStrNull(Patent.FirstName) + QtdStrNull(Patent.LastName) + QtdStrNull('') +

    QtdStrNull('') + QtdStrNull('') + QtdStrNull('') + QtdStrNull('.') +

    QtdStrNull(',') + QtdStrNull(Patent.IDCard) + QtdStrNull(Patent.IDCard)
    + QtdStrNull(Patent.IDCard) + QtdStrNull('') +

    QtdStrNull('') + QtdStrNull('') + QtdStrNull('') + QtdBDMY_WO_TIME
    (Patent.BirthDay) + QtdStrNull(sex) +

    QtdStrNull('โสด') + QtdStrNull(DefaultHN.NATION) + QtdStrNull
    (DefaultHN.RELI) + QtdStrNull(DefaultHN.OCCP) + QtdStrNull('') +

    QtdStrNull(DefaultHN.dist) + QtdStrNull(DefaultHN.ampr) + QtdStrNull
    (DefaultHN.prov) + QtdStrNull(DefaultHN.ctry) + QtdStrNull(DefaultHN.post,
    ', ') +

    QtdStrNull('') + QtdStrNull(Patent.School) + QtdStrNull(Patent.AClass) +

    QtdStrNull('') + QtdStrNull('') +

    QtdStrNull(DefaultHN.AR_CD) + QtdStrNull('') +

    QtdStrNull('') +
  // '''0'', '+

    QtdStrNull('') + QtdStrNull(Thai_sts) + QtdStrNull(DefaultHN.rigth)
    + QtdStrNull(DefaultHN.rigth, ', ') +

    QtdStrNull(DefaultHN.rigth) + QtdStrNull(user.pb_user_cd) + QtdStrNull('.')
    + QtdStrNull('') +

    QtdStrNull('') +

    QtdStrNull('') + QtdStrNull('') + QtdStrNull('') + QtdStrNull('')
    + QtdStrNull('') +

    QtdStrNull('') + QtdStrNull('') + QtdStrNull('') + QtdStrNull('')
    + QtdStrNull('') + QtdStrNull('') +

    QtdStrNull(op_disease_sts) + QtdStrNull(user.pb_user_cd) + QtdStrNull
    (user.pb_user_cd, ')');
    //+QtdStrNull(Patent.School)+
    //QtdStrNull(Patent.AClass, ')');
  Commands.Add(s);
  // cdsTemp.CommandText := s;
  // memo1.Lines.Add(s);
  // cdsTemp.Execute;

  s :=
    'insert into opm_pt_local(OP_HN, PB_CMP_CD, OP_HN_LOCAL, OP_CARD_STS, OP_NEW_STS, '+
    'OP_DEP_CD, OP_CARD_DATE, OP_HIS_DEP_CD, PB_RIGHT_CD, ' + 'PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values(' +
    QtdStrNull(HN) + QtdStrNull(user.pb_cmp_cd) + QtdStrNull(LocalHN) + QtdStrNull('SENDTO') + QtdStrNull('NEW') +

    QtdStrNull(user.pb_dep_cd) + QtdBDMY_WO_TIME(dm_master.GetDateTime)
    + QtdStrNull(user.pb_dep_cd) + QtdStrNull(DefaultHN.rigth) +

    QtdStrNull(user.pb_user_cd) + QtdStrNull(user.pb_user_cd) + QtdStrNull
    (user.pb_user_cd, ')');
  // cdsTemp.CommandText := s;
  // memo1.Lines.Add(s);
  // cdsTemp.Execute;
  Commands.Add(s);

  {DT := dm_master.GetDateTime;}
  {VisitNumber := dm_reg.GenerateVisitNumber;
  AssignNumber := dm_reg.GenerateAssignNumber;}
  {s :=
    'insert into opt_visit(pb_cmp_cd, op_hn, op_hn_local, op_vt_date, op_vt_no,' + 'op_vt_time, pb_user_create, ' +
  // op_new_sts, '+
    'pb_user_last, pb_user_now' + ')values(' + QtdStr(user.pb_cmp_cd) + QtdStr
    (HN) + QtdStr(LocalHN) + QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', DT))
    + QtdStr(VisitNumber) + QtdStr(Formatdatetime('hh:mm:ss', DT)) + QtdStr
    (user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd,
    ')');
  // cdsTemp.CommandText := s;
  // memo1.Lines.Add(s);
  // cdsTemp.Execute;
  Commands.Add(s);
  }
  {s :=
    'insert into opt_assign(pb_cmp_cd, op_hn,op_hn_local,op_vt_date, op_vt_no,'
    +
    'op_asgn_date, op_asgn_no, op_asgn_time, '
    + 'OP_CHIEF, PB_DEP_CD, PB_DEP_CMP_CD, ' +
    'DR_CD, DR_CMP_CD, OP_SEND_STS, ' +
    'OP_SPECIFY_DR_STS, AR_CODE, fn_pay_cd,' +
    'MK_PACK_CD, pb_sec_cmp_cd, pb_sec_cd, ' +
    'pb_user_create, pb_user_last, pb_user_now' + ')values(' + QtdStr
    (user.pb_cmp_cd) + QtdStr(HN) + QtdStr(LocalHN) + QtdStr
    (Formatdatetime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(VisitNumber) +

    QtdStr(Formatdatetime('yyyy-mm-dd 00:00:00', DT)) + QtdStr(AssignNumber)
    + QtdStr(Formatdatetime('hh:mm:ss', DT)) +

    QtdStr('') + QtdStr(user.pb_dep_cd) + QtdStr(user.pb_cmp_cd) +

    QtdStr(DefaultHN.doctor) + QtdStr(user.pb_cmp_cd) + QtdStr('ASGNSENDSTS0') +

    QtdStr('ASGNSPECIFYDR0') + QtdStr('') + QtdStr(DefaultHN.FN_PAY_CD) +

    QtdStr('') + QtdStr(user.pb_cmp_cd) + QtdStr(user.pb_dep_cd) + QtdStr
    (user.pb_user_cd) + QtdStr(user.pb_user_cd) + QtdStr(user.pb_user_cd, ')');

  // cdsTemp.CommandText := s;
  // memo1.Lines.Add(s);
  // cdsTemp.Execute;
  Commands.Add(s);}
  try
    for s in Commands do
    begin
      try
        cdsTemp.CommandText := s;
        cdsTemp.Execute;
      except

      end;
    end;
  finally
    Commands.Clear;
    Commands.Free;
  end;
  result := HN;
end;

{procedure TfrmLoadPatient.PrintSticker(HN: string; PrintCount: integer);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  s1 :=
        'select * from v_Sticker_ppitem where pb_cmp_cd=''' +
        user.pb_cmp_cd + ''' and op_hn=''' + HN + '''';
  PRT.DeviceType := PChar('Screen');
  MISC.RemoteServer := dm_master.socket_conn;
  PRT.command_str1 := PChar(s1);
  PRT.Caption := PChar(Path + F_REPORT_PATH + '');
  if FileExists(Path + F_REPORT_PATH + 'Sticker_ppitem.rtm') then
    PRT.AFile := PChar(Path + F_REPORT_PATH + 'Sticker_ppitem.rtm')
  else
    PRT.AFile := PChar('');
  PRT.Caption := PChar(PRT.AFile);
  PRT.PRT := PChar('REG01_PRT');
  PRT.DeviceType := PChar('Printer');
  dm_prinserver.PrintServerPPItemized(MISC, PRT, PrintCount,
    MainFrm.bb_option.Down, false);
end;}

procedure TfrmLoadPatient.DoSave;
var
  s: string;
  Patient: TWPatient;
  HN: string;
  HNs: TList<string>;
  count: integer;
begin
  HNs := TList<string>.Create;
  try
    for Patient in Patients do
    begin
      HN := DoADDSave(Patient);
      HNs.Add(HN);
    end;
    if cbCheckPrintSticker.checked then
    begin
      count := 1;
      for HN in HNs do
      begin
        dm_prinserver.PrintSticker(HN,
          sePrintStickerCount.value, MainFrm.bb_option.Down);
        if count=seHNCount.Value then
        begin
          ShowMessage('Continue ...');
          count := 1;
        end
        else
        begin
          count := count+1;
        end;
      end;
    end;
  finally
    HNs.Clear;
    HNs.Free;
  end;
end;

procedure TfrmLoadPatient.SetBackgroundColor(aCol, aRow: integer;
  ABackgroundColor: TcxSSColor);
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      Style.Brush.BackgroundColor := ABackgroundColor;
    finally
      Free;
    end;
end;

procedure TfrmLoadPatient.SetText(aCol, aRow: integer; AText: string);
begin
  with ssLoadXLS.Sheet.GetCellObject(aCol, aRow) do
    try
      Text := AText;
    finally
      Free;
    end;
end;

procedure TfrmLoadPatient.SetRectBackgroundColor(R: TRect;
  ABackgroundColor: TcxSSColor);
var
  i, j: integer;
begin
  for i := R.Top to R.Right do
  begin
    for j := R.Left to R.Bottom do
    begin
      SetBackgroundColor(i, j, ABackgroundColor);
    end;
  end;
end;

procedure TfrmLoadPatient.SetBolder(R: TRect; ABolder: integer);
var
  ARect: TRect;
  AKey, i: integer;
  xfont: TcxSSFont;
const
  AOutBorders: array [0 .. 11, TcxSSEdgeBorder] of TcxSSEdgeLineStyle =
    ((lsDefault, lsDefault, lsDefault, lsDefault), (lsNone, lsNone, lsNone,
      lsDouble), (lsNone, lsThin, lsNone, lsThick), (lsNone, lsNone, lsNone,
      lsThin), (lsNone, lsNone, lsNone, lsThick), (lsThin, lsThin, lsThin,
      lsThin), (lsThin, lsNone, lsNone, lsNone), (lsNone, lsThin, lsNone,
      lsThin), (lsThin, lsThin, lsThin, lsThin), (lsNone, lsNone, lsThin,
      lsNone), (lsNone, lsThin, lsNone, lsDouble), (lsThick, lsThick, lsThick,
      lsThick));

  AInBorders: array [boolean] of TcxSSEdgeLineStyle = (lsDefault, lsThin);

  procedure SetHorzStyle(aRow: integer; AStyle: TcxSSEdgeLineStyle);
  var
    i: integer;
  begin
    if AStyle <> lsNone then
    begin
      for i := ARect.Left to ARect.Right do
      begin
        with ssLoadXLS.Sheet.GetCellObject(i, aRow) do
          try
            if (AKey = 0) or (AStyle <> lsDefault) then
              Style.Borders[eTop].Style := AStyle;
            // Style.Brush.BackgroundColor := ABackgroundColor;
          finally
            Free;
          end;
      end;
    end;
  end;

  procedure SetVertStyle(aCol: integer; AStyle: TcxSSEdgeLineStyle);
  var
    i: integer;
  begin
    if AStyle <> lsNone then
    begin
      for i := ARect.Top to ARect.Bottom do
      begin
        with ssLoadXLS.Sheet.GetCellObject(aCol, i) do
          try
            if (AKey = 0) or (AStyle <> lsDefault) then
              Style.Borders[eLeft].Style := AStyle;
            // Style.Brush.BackgroundColor := ABackgroundColor;
          finally
            Free;
          end;
      end;
    end;
  end;

begin
  ssLoadXLS.BeginUpdate;
  try
    ARect := R;
    AKey := ABolder;
    SetVertStyle(ARect.Left, AOutBorders[AKey, eLeft]);
    SetHorzStyle(ARect.Top, AOutBorders[AKey, eTop]);
    SetVertStyle(ARect.Right + 1, AOutBorders[AKey, eRight]);
    SetHorzStyle(ARect.Bottom + 1, AOutBorders[AKey, eBottom]);
    for i := ARect.Top + 1 to ARect.Bottom do
      SetHorzStyle(i, AInBorders[AKey = 5]);
    for i := ARect.Left + 1 to ARect.Right do
      SetVertStyle(i, AInBorders[AKey = 5]);
  finally
    ssLoadXLS.EndUpdate;
    ssLoadXLS.UpdateControl;
  end;
end;

procedure TfrmLoadPatient.bImportClick(Sender: TObject);
begin
  if MessageDlg( 'ต้องการ นำเข้า ข้อมูลหรือไม่', mtConfirmation, [mbOK, mbCancel], 0)=IDOK then
  begin
    DoSave;
    ShowMessage('นำเข้าเรียบร้อย');
  end;
end;

procedure TfrmLoadPatient.bLoadFileClick(Sender: TObject);
var
  SS: TcxSSCellObject;
  i: integer;
  xfont: TcxSSFont;
begin
  bImport.Enabled := not Load;
  if bImport.Enabled then
    ShowMessage('ตรวจสอบข้อมูลเรียบร้อย');
  

  // ssLoadXLS.LoadFromFile('C:\DC\A.xls');

  { ssLoadXLS.Sheet.Cols.Size[0] := 150;
    ssLoadXLS.Sheet.Cols.Size[1] := 80;
    ssLoadXLS.Sheet.Cols.Size[2] := 150;
    ssLoadXLS.Sheet.Cols.Size[3] := 150;
    cxLabel1.Caption := inttostr(ExcelLastRow(0));
    cxLabel1.Caption := cxLabel1.Caption + ', ' + inttostr(ExcelLastRow(1));
    cxLabel1.Caption := cxLabel1.Caption + ', ' + inttostr(ExcelLastRow(2));
    for i := 0 to 255 do
    begin
    SetBackgroundColor(0, i, 45)
    end;

    SetRectFont(Rect(0, 0, 3, 0), 'AngsanaUPC', 16,
    integer(TcxHorzTextAlign.haCENTER), integer(TcxVertTextAlign.vaCENTER));
    SetRectBackgroundColor(Rect(0, 0, 3, 0), 45);
    SetBolder(Rect(0, 0, 3, 0), 5);
    SetRectFont(Rect(0, 1, 0, 5), 'AngsanaUPC', 16,
    integer(TcxHorzTextAlign.haCENTER), integer(TcxVertTextAlign.vaCENTER)); }
  { for i := 0 to 10 do
    begin
    ssLoadXLS.Sheet.GetCellObject(0, i).Text := '1121554545232455';
    ssLoadXLS.Sheet.GetCellObject(0, i).Style.Format := 1;
    end; }

  // for I := 0 to 255 do
  // SetBackgroundColor(0, i, i);
  // ssLoadXLS.Sheet.SelectionRect := Rect(0, 0, 4, 0);
  // SS := ssLoadXLS.Sheet.GetCellObject(0, 0);
  // cxlabel1.caption := ss.Text;
end;

function TfrmLoadPatient.CheckPrefix(prefix: string): boolean;
begin
  result := false;
  if not cdsTemp1.Locate('pb_pfx_des', prefix, [loCaseInsensitive]) then
  begin
    result := true;
  end;
end;

function TfrmLoadPatient.CheckSex(sex: string): integer;
begin
  result := 0;
  if trim(sex)='ชาย' then
    result := 1
  else
  if trim(sex)='หญิง' then
    result := 2;
end;

end.
