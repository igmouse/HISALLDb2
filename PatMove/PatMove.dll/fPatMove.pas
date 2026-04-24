unit fPatMove;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, winsock,
  cxGridDBTableView, cxGrid, AdvGlowButton, cxPC, DBClient, CommonRef,
  cxImageComboBox, ImgList, cxCheckBox, ExtCtrls, RzPanel,DateUtils,
  cxContainer, cxTextEdit, cxDBEdit, cxLabel, cxDBLabel, AdvPanel,
  cxMaskEdit, cxButtonEdit, cxDropDownEdit, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  TfrmPatMove = class(TForm)
    sndtowho: TClientDataSet;
    dsndtowho: TDataSource;
    pbt_patient_move: TClientDataSet;
    dpbt_patient_move: TDataSource;
    global: TClientDataSet;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxImageList1: TcxImageList;
    cxStyle2: TcxStyle;
    getdatetime: TClientDataSet;
    visit: TClientDataSet;
    svisit: TDataSource;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2DBTableView1PB_FRM_TYPE: TcxGridDBColumn;
    cxGrid2DBTableView1PB_FRM_STAMP: TcxGridDBColumn;
    cxGrid2DBTableView1FRMNAME: TcxGridDBColumn;
    cxGrid2DBTableView1GOTO: TcxGridDBColumn;
    cxGrid2DBTableView1PB_NOW_TYPE: TcxGridDBColumn;
    cxGrid2DBTableView1PB_NOW_STAMP: TcxGridDBColumn;
    cxGrid2DBTableView1NOWNAME: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1SEL: TcxGridDBColumn;
    cxGrid1DBTableView1WHO: TcxGridDBColumn;
    cxGrid1DBTableView1CODE: TcxGridDBColumn;
    cxGrid1DBTableView1NAME: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    AdvPanel1: TAdvPanel;
    cxDBLabel1: TcxDBLabel;
    cxLabel1: TcxLabel;
    AdvPanel3: TAdvPanel;
    btnConfirm: TAdvGlowButton;
    btnClose: TAdvGlowButton;
    AdvPanel4: TAdvPanel;
    cxLabel2: TcxLabel;
    edtItemSearch: TcxButtonEdit;
    cxComboBox1: TcxComboBox;
    cxLabel3: TcxLabel;
    procedure FormCreate(Sender: TObject);
    procedure btnConfirmClick(Sender: TObject);
    procedure edtItemSearchKeyPress(Sender: TObject; var Key: Char);
    procedure cxComboBox1PropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  function ShowPatMove(MainApp: TApplication; Remote: TCustomRemoteServer;
    sndrcv,
    who,
    lang ,
    user,
    usecmp,
    emp,
    dftdep,
    usertype,
    an,
    asgnno: OleVariant;
    asgndate: TDate): bool; StdCall;

var
  frmPatMove: TfrmPatMove;
  Form1: TfrmPatMove;
  RemoteCall: TCustomRemoteServer;
  nowdate : TDatetime;
  s,localip,comname:string;
  
implementation

{$R *.dfm}

function ShowPatMove(MainApp: TApplication; Remote: TCustomRemoteServer;
    sndrcv,
    who,
    lang ,
    user,
    usecmp,
    emp,
    dftdep,
    usertype,
    an,
    asgnno: OleVariant;
    asgndate: TDate): bool; StdCall;
type
    TaPInAddr = array [0..10] of PInAddr;
    PaPInAddr = ^TaPInAddr;
var
    phe  : PHostEnt;
    pptr : PaPInAddr;
    Buffer : array [0..63] of char;
    i    : Integer;
    GInitData      : TWSADATA;
    frmdatetime : TDatetime;
  {  function GetComputerName : string;
    var
      buffer:array[0..MAX_COMPUTERNAME_LENGTH+1] of Char;
      length:Cardinal;
    begin
      length:=MAX_COMPUTERNAME_LENGTH+1;
      GetComputerName (buffer,length);
      result := buffer;
    end;  }
begin
  // get localip
  WSAStartup($101, GInitData);
  localip := '';
  GetHostName(Buffer, SizeOf(Buffer));
  phe :=GetHostByName(buffer);
  if phe = nil then Exit;
  pptr := PaPInAddr(Phe^.h_addr_list);
  i := 0;
  while pptr^[i] <> nil do begin
    localip:=StrPas(inet_ntoa(pptr^[i]^));
    Inc(i);
  end;
  WSACleanup;
  // end
  // get computername
  comname := StrPas(phe.h_name);
  // end
  Application         :=  MainApp;
  RemoteCall          :=  Remote;
  ConfigParm.sndrcv   :=  sndrcv;  {SEND , RECEIVE}
  ConfigParm.who      :=  who;     {DEPART , DOCTOR}
  ConfigParm.lang     :=  lang;
  ConfigParm.user     :=  user;
  ConfigParm.usecmp   :=  usecmp;
  ConfigParm.emp      :=  emp;
  ConfigParm.dftdep   :=  dftdep;
  ConfigParm.usertype :=  usertype;
  ConfigParm.asgnno   :=  asgnno;
  ConfigParm.asgndate :=  asgndate;
  ConfigParm.an       :=  an;
  result := false;
  try
    Form1 := TfrmPatMove.Create(Application);
    if Configparm.who = 'DEPART' then
      ConfigParm.whocode := ConfigParm.dftdep
    else
      ConfigParm.whocode := ConfigParm.emp;

    if sndrcv = 'SEND' then
    begin
      if (trim(form1.visit.fieldbyname('PB_NOW_COMNAME').asstring) <> '') and
         (trim(form1.visit.fieldbyname('PB_NOW_COMNAME').asstring) = comname) and
         (trim(ConfigParm.dftdep) = trim(form1.visit.fieldbyname('PB_NOW_CD').asstring)) then
      begin
        if Form1.ShowModal = mrok then
          result := true;
      end else
        messagedlg('ไม่สามารถส่งผู้ป่วยไป ต่างแผนก หรือ ต่างแพทย์ได้',mterror,[mbAbort],0)
    end else
    if sndrcv = 'RECEIVE' then
    begin
      if (trim(form1.visit.fieldbyname('PB_NOW_COMNAME').asstring) = '') then
      begin
        if (trim(ConfigParm.dftdep) = trim(form1.visit.fieldbyname('PB_FRM_CD').asstring)) or
           (trim(ConfigParm.dftdep) = trim(form1.visit.fieldbyname('PB_NOW_CD').asstring)) then
        begin
          nowdate := form1.getdatetime.DataRequest('');

          if trim(ConfigParm.an) = '' then
            s:='UPDATE OPT_ASSIGN '
          else
            s:='UPDATE IPT_VISIT ';

          s:=s+' SET'
              +' PB_NOW_TYPE    = '+QuotedStr(ConfigParm.who)
              +',PB_NOW_CD      = '+QuotedStr(ConfigParm.whocode)
              +',PB_NOW_STAMP   = '+QuotedStr(formatdatetime('yyyy-mm-dd hh:nn:ss',nowdate))
              +',PB_NOW_IP      = '+QuotedStr(localip)
              +',PB_NOW_COMNAME = '+QuotedStr(comname);

          if trim(ConfigParm.an) = '' then
            s:=s+' WHERE OP_ASGN_DATE = '+QuotedStr(formatdatetime('yyyy-mm-dd',ConfigParm.asgndate))
                +' AND OP_ASGN_NO = '+ConfigParm.asgnno
                +' AND PB_CMP_CD  = '+QuotedStr(ConfigParm.usecmp)
          else
            s:=s+' WHERE IP_AN   = '+QuotedStr(ConfigParm.an)
                +' AND IP_CMP_CD = '+QuotedStr(ConfigParm.usecmp);
          form1.global.DataRequest(s);
          try
            frmdatetime := IncSecond(form1.visit.fieldbyname('PB_FRM_STAMP').value,2);
            s:='UPDATE PBT_PATIENT_MOVE SET '
              +'PB_NOW_STAMP = '+QuotedStr(formatdatetime('yyyy-mm-dd hh:nn:ss',nowdate))
              +' WHERE OP_ASGN_DATE = '+QuotedStr(formatdatetime('yyyy-mm-dd',ConfigParm.asgndate))
              +' AND OP_ASGN_NO = '+ConfigParm.asgnno
              +' AND PB_CMP_CD  = '+QuotedStr(ConfigParm.usecmp)
              +' AND PB_FRM_STAMP BETWEEN '+QuotedStr(formatdatetime('yyyy-mm-dd hh:nn:ss',form1.visit.fieldbyname('PB_FRM_STAMP').value))
              +' AND '+QuotedStr(formatdatetime('yyyy-mm-dd hh:nn:ss',frmdatetime));
            form1.global.DataRequest(s);
          finally
            result := true;
          end;
        end else
          messagedlg('ไม่สามารถรับผู้ป่วยไป ต่างแผนก หรือ ต่างแพทย์ได',mterror,[mbAbort],0);
      end else
        messagedlg('มีการรับผู้ป่วยแล้วไม่สามารถรับซ้ำได้',mterror,[mbAbort],0);
    end else
    begin
      if (trim(form1.visit.fieldbyname('PB_NOW_COMNAME').asstring) <> '') and
         (trim(form1.visit.fieldbyname('PB_NOW_CD').asstring) = ConfigParm.whocode) then {สามารถยกเลิกการปลด lock ในแผนกเดียวกันได้}
         //(trim(form1.visit.fieldbyname('PB_NOW_COMNAME').asstring) = comname) then
      begin
        nowdate := form1.getdatetime.DataRequest('');

        if trim(ConfigParm.an) = '' then
          s:='UPDATE OPT_ASSIGN '
        else
          s:='UPDATE IPT_VISIT ';

        s:=s+' SET'
            +' PB_NOW_STAMP = NULL '
            +',PB_NOW_IP    = '''' '
            +',PB_NOW_COMNAME = '''' ';

        if trim(ConfigParm.an) = '' then
          s:=s+' WHERE OP_ASGN_DATE = '+QuotedStr(formatdatetime('yyyy-mm-dd',ConfigParm.asgndate))
              +' AND OP_ASGN_NO = '+ConfigParm.asgnno
              +' AND PB_CMP_CD  = '+QuotedStr(ConfigParm.usecmp)
        else
          s:=s+'WHERE IP_AN = '+QuotedStr(ConfigParm.an)
              +' AND IP_CMP_CD = '+QuotedStr(ConfigParm.usecmp);
        form1.global.DataRequest(s);

        result := true;
      end else
        messagedlg('ไม่สามารถทำการปลดล็อคได้',mterror,[mbAbort],0);;
    end;
  finally
    Form1.Free;
  end;
end;

procedure TfrmPatMove.FormCreate(Sender: TObject);
var sel: string;
begin
  pbt_patient_move.RemoteServer := RemoteCall;
  getdatetime.RemoteServer      := RemoteCall;
  sndtowho.RemoteServer         := RemoteCall;
  visit.RemoteServer            := RemoteCall;
  global.RemoteServer           := RemoteCall;

  if trim(ConfigParm.an) = '' then
  begin
    sel := 'OPT_ASSIGN.';
    s:='SELECT ';
  end else
  begin
    sel := 'IPT_VISIT.';
    s:='SELECT IPT_VISIT.IP_AN,';
  end;
  s:=s+'(OPM_PT.PB_PFX_DES||'' ''||OPM_PT.OP_NAME||'' ''||OPM_PT.OP_SNAME) PT_NAME,'
     +sel+'OP_VT_DATE,'
     +sel+'OP_VT_NO,'
     +sel+'OP_ASGN_DATE,'
     +sel+'OP_ASGN_NO,'
     +sel+'PB_FRM_TYPE,'
     +sel+'PB_FRM_CD,'
     +sel+'PB_FRM_STAMP,'
     +sel+'PB_NOW_TYPE,'
     +sel+'PB_NOW_CD,'
     +sel+'PB_NOW_STAMP,'
     +sel+'PB_NOW_IP,'
     +sel+'PB_NOW_COMNAME ';
  if trim(ConfigParm.an) = '' then
    s:=s+'FROM OPT_ASSIGN '
        +'INNER JOIN OPM_PT ON ( OPT_ASSIGN.OP_HN =  OPM_PT.OP_HN )'
        +'INNER JOIN OPM_PT_LOCAL ON ( OPT_ASSIGN.OP_HN = OPM_PT_LOCAL.OP_HN ) AND ( OPT_ASSIGN.PB_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD )'
        +'WHERE OPT_ASSIGN.OP_ASGN_DATE = '+QuotedStr(formatdatetime('yyyy-mm-dd',ConfigParm.asgndate))
        +' AND OPT_ASSIGN.OP_ASGN_NO = '+ConfigParm.asgnno
        +' AND OPT_ASSIGN.PB_CMP_CD  = '+QuotedStr(ConfigParm.usecmp)
  else
    s:=s+'FROM IPT_VISIT '
        +'INNER JOIN OPM_PT ON ( IPT_VISIT.OP_HN =  OPM_PT.OP_HN )'
        +'INNER JOIN OPM_PT_LOCAL ON ( IPT_VISIT.OP_HN = OPM_PT_LOCAL.OP_HN ) AND ( IPT_VISIT.IP_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD )'
        +'WHERE IPT_VISIT.IP_AN    = '+QuotedStr(ConfigParm.an)
        +' AND IPT_VISIT.IP_CMP_CD = '+QuotedStr(ConfigParm.usecmp);
  visit.Data := visit.DataRequest(s);

  if Configparm.sndrcv = 'SEND' then
  begin
    s:='SELECT PBT_PATIENT_MOVE.RECNO,PBT_PATIENT_MOVE.PB_FRM_TYPE,PBT_PATIENT_MOVE.PB_FRM_CD,PBT_PATIENT_MOVE.PB_FRM_STAMP, ''TO'' GOTO, '
      +'PBT_PATIENT_MOVE.PB_NOW_TYPE, PBT_PATIENT_MOVE.PB_NOW_CD, PBT_PATIENT_MOVE.PB_NOW_STAMP,'
      +'CASE WHEN PBT_PATIENT_MOVE.PB_FRM_TYPE = ''DEPART'' '
      +'          THEN (SELECT PBM_DEPART.PB_DEP_DES FROM PBM_DEPART WHERE PBM_DEPART.PB_DEP_CD = PBT_PATIENT_MOVE.PB_FRM_CD AND PBM_DEPART.PB_DEP_CMP_CD = '+QuotedStr(ConfigParm.usecmp)+') '
      +'          ELSE (SELECT (EMM_EMPLOYEE.PB_PFX_DES||'' ''||EMM_EMPLOYEE.EM_NAME||'' ''||EMM_EMPLOYEE.EM_SNAME) FROM EMM_EMPLOYEE WHERE EMM_EMPLOYEE.EM_CD = PBT_PATIENT_MOVE.PB_FRM_CD AND EMM_EMPLOYEE.EM_CMP_CD = '+QuotedStr(ConfigParm.usecmp)+') '
      +'END AS FRMNAME, '
      +'CASE WHEN PBT_PATIENT_MOVE.PB_NOW_TYPE = ''DEPART'' '
      +'          THEN (SELECT PBM_DEPART.PB_DEP_DES FROM PBM_DEPART WHERE PBM_DEPART.PB_DEP_CD = PBT_PATIENT_MOVE.PB_NOW_CD AND PBM_DEPART.PB_DEP_CMP_CD = '+QuotedStr(ConfigParm.usecmp)+') '
      +'          ELSE (SELECT (EMM_EMPLOYEE.PB_PFX_DES||'' ''||EMM_EMPLOYEE.EM_NAME||'' ''||EMM_EMPLOYEE.EM_SNAME) FROM EMM_EMPLOYEE WHERE EMM_EMPLOYEE.EM_CD = PBT_PATIENT_MOVE.PB_NOW_CD AND EMM_EMPLOYEE.EM_CMP_CD = '+QuotedStr(ConfigParm.usecmp)+') '
      +'END AS NOWNAME '  
      +'FROM PBT_PATIENT_MOVE WHERE OP_ASGN_DATE = '+QuotedStr(formatdatetime('yyyy-mm-dd',ConfigParm.asgndate))+' and OP_ASGN_NO = '+ConfigParm.asgnno+' and PB_CMP_CD = '+QuotedStr(ConfigParm.usecmp)+' ';
    pbt_patient_move.data := pbt_patient_move.datarequest(s);

    s:='SELECT '' '' SEL, ''DEPART'' WHO, PB_DEP_CD CODE, PB_DEP_DES NAME FROM PBM_DEPART WHERE PB_DEP_CMP_CD = '+QuotedStr(ConfigParm.usecmp)+' '
      +' UNION '
      +'SELECT '' '' SEL, ''DOCTOR'' WHO, EM_CD CODE    , (PB_PFX_DES||'' ''||EM_NAME||'' ''||EM_SNAME) NAME FROM EMM_EMPLOYEE WHERE EM_CMP_CD = '+QuotedStr(ConfigParm.usecmp)+' AND EM_TYPE = ''D'' '
      +' ORDER BY WHO, NAME ';
    sndtowho.data := sndtowho.datarequest(s);
  end;  
end;

procedure TfrmPatMove.btnConfirmClick(Sender: TObject);
var who:string;
begin
  if sndtowho.fieldbyname('WHO').value = 'DOCTOR' then
  begin
    s:='SELECT PB_SEC_CD '
      +'FROM  EMM_EMPLOYEE '
      +'WHERE EM_CMP_CD = '+QuotedStr(dlluser.dll_use_cmp_cd)
      +'AND   EM_CD = '+QuotedStr(sndtowho.fieldbyname('CODE').value);
    global.Data := global.DataRequest(s);
  end;
  nowdate := getdatetime.DataRequest('');

  if trim(ConfigParm.an) = '' then
  begin
    s:='UPDATE OPT_ASSIGN SET ';
    if sndtowho.fieldbyname('WHO').value = 'DOCTOR' then
      s:=s+' DR_CD = '+QuotedStr(sndtowho.fieldbyname('CODE').value)+',';
       //   +',PB_SEC_CD = '+QuotedStr(global.fieldbyname('PB_SEC_CD').asstring)+',';
  end
  else
    s:='UPDATE IPT_VISIT SET';

  s:=s+' PB_FRM_TYPE  = '+QuotedStr(Configparm.who)
      +',PB_FRM_CD    = '+QuotedStr(ConfigParm.whocode)
      +',PB_FRM_STAMP = '+QuotedStr(formatdatetime('yyyy-mm-dd hh:nn:ss',nowdate))
      +',PB_NOW_TYPE  = '+QuotedStr(sndtowho.fieldbyname('WHO').value)
      +',PB_NOW_CD    = '+QuotedStr(sndtowho.fieldbyname('CODE').value)
      +',PB_NOW_STAMP = NULL'
      +',PB_NOW_IP    = '''''
      +',PB_NOW_COMNAME = '''' ';

  if trim(ConfigParm.an) = '' then
    s:=s+'WHERE OP_ASGN_DATE = '+QuotedStr(formatdatetime('yyyy-mm-dd',ConfigParm.asgndate))
        +' AND OP_ASGN_NO = '+ConfigParm.asgnno
        +' AND PB_CMP_CD  = '+QuotedStr(ConfigParm.usecmp)
  else
    s:=s+'WHERE IP_AN = '+QuotedStr(ConfigParm.an)
       +' AND IP_CMP_CD = '+QuotedStr(ConfigParm.usecmp);

  global.DataRequest(s);

  s:='INSERT INTO PBT_PATIENT_MOVE('
    +'PB_CMP_CD,'
    +'OP_VT_DATE,'
    +'OP_VT_NO,'
    +'OP_ASGN_DATE,'
    +'OP_ASGN_NO,'
    +'IP_AN,'
    +'PB_FRM_TYPE,'
    +'PB_FRM_CD,'
    +'PB_FRM_STAMP,'
    +'PB_NOW_TYPE,'
    +'PB_NOW_CD) VALUES('
    +QuotedStr(Configparm.usecmp)+','
    +QuotedStr(formatdatetime('yyyy-mm-dd',visit.fieldbyname('OP_VT_DATE').value))+','
    +visit.fieldbyname('OP_VT_NO').asstring+','
    +QuotedStr(formatdatetime('yyyy-mm-dd',visit.fieldbyname('OP_ASGN_DATE').value))+','
    +visit.fieldbyname('OP_ASGN_NO').asstring+','
    +QuotedStr(Configparm.an)+','
    +QuotedStr(Configparm.who)+','
    +QuotedStr(ConfigParm.whocode)+','
    +QuotedStr(formatdatetime('yyyy-mm-dd hh:nn:ss',nowdate))+','
    +QuotedStr(sndtowho.fieldbyname('WHO').value)+','
    +QuotedStr(sndtowho.fieldbyname('CODE').value)+')';
  global.DataRequest(s);
end;

procedure TfrmPatMove.edtItemSearchKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then
  begin
    case cxComboBox1.ItemIndex of
    0: s := 'SELECT '' '' SEL, ''DEPART'' WHO, PB_DEP_CD CODE, PB_DEP_DES NAME FROM PBM_DEPART '
           +'WHERE PB_DEP_CMP_CD = '+QuotedStr(ConfigParm.usecmp)+' '
           +'AND PB_DEP_DES LIKE '+QuotedStr(edtItemSearch.Text+'%')
           +' UNION '
           +'SELECT '' '' SEL, ''DOCTOR'' WHO, EM_CD CODE    , (PB_PFX_DES||'' ''||EM_NAME||'' ''||EM_SNAME) NAME '
           +'FROM EMM_EMPLOYEE WHERE EM_CMP_CD = '+QuotedStr(ConfigParm.usecmp)+' AND EM_TYPE = ''D'' '
           +'AND EM_NAME LIKE '+QuotedStr(edtItemSearch.Text+'%')
           +' ORDER BY WHO, NAME ';
    1: s := 'SELECT '' '' SEL, ''DEPART'' WHO, PB_DEP_CD CODE, PB_DEP_DES NAME FROM PBM_DEPART '
           +'WHERE PB_DEP_CMP_CD = '+QuotedStr(ConfigParm.usecmp)+' '
           +'AND PB_DEP_DES LIKE '+QuotedStr(edtItemSearch.Text+'%')
           +' ORDER BY WHO, NAME ';
    2: s := 'SELECT '' '' SEL, ''DOCTOR'' WHO, EM_CD CODE    , (PB_PFX_DES||'' ''||EM_NAME||'' ''||EM_SNAME) NAME '
           +'FROM EMM_EMPLOYEE WHERE EM_CMP_CD = '+QuotedStr(ConfigParm.usecmp)+' AND EM_TYPE = ''D'' '
           +'AND EM_NAME LIKE '+QuotedStr(edtItemSearch.Text+'%')
           +' ORDER BY WHO, NAME ';
    end;       
    sndtowho.data := sndtowho.datarequest(s);
  end;
end;

procedure TfrmPatMove.cxComboBox1PropertiesChange(Sender: TObject);
var
  key: char;
begin
  key := #13;
  edtItemSearchKeyPress(Sender, key);
end;

end.
