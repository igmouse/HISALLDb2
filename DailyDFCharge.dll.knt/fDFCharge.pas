unit fDFCharge;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, StdCtrls, Buttons, ComCtrls, ExtCtrls, Db, DBClient,
  DBCtrls, cxContainer, cxEdit, cxLabel, cxControls, cxPC, Menus,
  cxLookAndFeelPainters, cxCheckBox, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, IniFiles,
  cxGridDBTableView, cxGrid, cxButtonEdit, cxDBEdit, cxGroupBox,
  cxRadioGroup, cxCurrencyEdit, cxSpinEdit, cxTimeEdit, dxmdaset,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, variants, RzButton,
  siComp, dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter,
  cxLookAndFeels, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, ImgList, AdvGlowButton,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxPCdxBarPopupMenu, cxNavigator, dxcore;

type
  TfrmDFCharge = class(TForm)
    cxTabControl2: TcxTabControl;
    btnClose: TAdvGlowButton;
    btnSave: TAdvGlowButton;
    btnUndo: TAdvGlowButton;
    btnDelete: TAdvGlowButton;
    btnEdit: TAdvGlowButton;
    btnAdd: TAdvGlowButton;
    cxTabControl3: TcxTabControl;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1DF_TRN_DATE: TcxGridDBColumn;
    cxGrid1DBTableView1DF_TRN_TIME: TcxGridDBColumn;
    cxGrid1DBTableView1CDR_NAME: TcxGridDBColumn;
    cxGrid1DBTableView1DF_CD: TcxGridDBColumn;
    cxGrid1DBTableView1DF_DES: TcxGridDBColumn;
    cxGrid1DBTableView1DF_TYPE: TcxGridDBColumn;
    cxGrid1DBTableView1DF_AMT: TcxGridDBColumn;
    cxGrid1DBTableView1PB_REC_DES: TcxGridDBColumn;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    cxDBButtonEdit1: TcxDBButtonEdit;
    cxDBButtonEdit2: TcxDBButtonEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    ddft_data: TDataSource;
    dft_data: TClientDataSet;
    cxLabel13: TcxLabel;
    cxLabel14: TcxLabel;
    btnRefresh: TAdvGlowButton;
    cxDBTimeEdit1: TcxDBTimeEdit;
    cSearch: TClientDataSet;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxLabel1: TcxLabel;
    cxLabel4: TcxLabel;
    cxTextEdit4: TcxTextEdit;
    cxTextEdit1: TcxTextEdit;
    cxLabel2: TcxLabel;
    cxLabel5: TcxLabel;
    cxTextEdit5: TcxTextEdit;
    cxTextEdit2: TcxTextEdit;
    cxLabel6: TcxLabel;
    cxLabel3: TcxLabel;
    cxTextEdit6: TcxTextEdit;
    cxTextEdit3: TcxTextEdit;
    cxTextEdit7: TcxTextEdit;
    cxTabSheet2: TcxTabSheet;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    cxTextEdit8: TcxTextEdit;
    cxTextEdit9: TcxTextEdit;
    cxLabel17: TcxLabel;
    cxLabel18: TcxLabel;
    cxTextEdit10: TcxTextEdit;
    cxTextEdit11: TcxTextEdit;
    cxLabel19: TcxLabel;
    cxLabel20: TcxLabel;
    cxTextEdit12: TcxTextEdit;
    cxTextEdit13: TcxTextEdit;
    cxTextEdit14: TcxTextEdit;
    cxTextEdit15: TcxTextEdit;
    cxLabel21: TcxLabel;
    cxLabel22: TcxLabel;
    cxTextEdit16: TcxTextEdit;
    cxTextEdit17: TcxTextEdit;
    emm_work_type: TClientDataSet;
    Demm_work_type: TDataSource;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxTextEdit18: TcxTextEdit;
    cxTextEdit19: TcxTextEdit;
    cxGrid1DBTableView1CHECK: TcxGridDBColumn;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxLabel23: TcxLabel;
    cxLabel24: TcxLabel;
    cxLabel25: TcxLabel;
    cxTextEdit20: TcxTextEdit;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    cxTabControl1: TcxTabControl;
    RzMenuButton1: TRzMenuButton;
    RzMenuButton2: TRzMenuButton;
    cxTextEdit21: TcxTextEdit;
    cxTextEdit22: TcxTextEdit;
    cxTextEdit23: TcxTextEdit;
    siLang1: TsiLang;
    cxTextEdit24: TcxTextEdit;
    cxTextEdit25: TcxTextEdit;
    cxLabel26: TcxLabel;
    cxLabel27: TcxLabel;
    cxLabel28: TcxLabel;
    cxLabel29: TcxLabel;
    cxLabel30: TcxLabel;
    cxSpinEdit1: TcxSpinEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    ImageList1: TImageList;
    procedure Edit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Edit3KeyPress(Sender: TObject; var Key: Char);
    procedure Edit7KeyPress(Sender: TObject; var Key: Char);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
    procedure btnCancelAllClick(Sender: TObject);
    procedure btnConfirmAllClick(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnEditClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dft_dataBeforePost(DataSet: TDataSet);
    procedure cxDBRadioGroup1Enter(Sender: TObject);
    procedure cxDBButtonEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBButtonEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBDateEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBDateEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBComboBox1KeyPress(Sender: TObject; var Key: Char);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure cxDBTimeEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cxDBButtonEdit2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnUndoClick(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure RzMenuButton1DropDown(Sender: TObject);
    procedure RzMenuButton2DropDown(Sender: TObject);
    procedure cxDBLookupComboBox1KeyPress(Sender: TObject; var Key: Char);
    procedure dft_dataAfterScroll(DataSet: TDataSet);
    procedure cxSpinEdit1PropertiesChange(Sender: TObject);
    procedure cxDBTextEdit1KeyPress(Sender: TObject; var Key: Char);

  private
    { Private declarations }
    function  RefreshDataState: boolean;
  public
    { Public declarations }
    procedure SearchData(sender: TObject);
    procedure Normalstate;
    procedure AbNormalstate;
    procedure insertfntipkeep(sender: Tobject);
  end;

  function ShowDFCharge(MainApp: TApplication; fdm: TCustomRemoteServer; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype,fmode , fan, fasgn_no :OleVariant ; fasgn_date: Tdate): OleVariant; StdCall;
  function ShowSearch(fdm: TCustomRemoteServer; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, fdr_cmp_cd, fdr_cd , far_cd, ftable :OleVariant ; R :TRect): TclientDataset; StdCall; External 'SearchData.dll';

var
  frmDFCharge: TfrmDFCharge;
  form1: TfrmDFCharge;
  asgndate,visitdate: TDate;
  asgnno,visitno,calc_type,dfminmax: string;
  err:bool;
  stdpri: Double;
  R :TRect;
  FileIni :TIniFile;

implementation

uses Data, CommonKHS;

{$R *.DFM}
                                                                                                                                                                                        
function ShowDFCharge(MainApp: TApplication; fdm: TCustomRemoteServer; flang , fuser, fuse_cmp, femp_cmp, femp, fdftcmp, fdftdep, fusertype, fmode, fan, Fasgn_no :OleVariant ; fasgn_date : Tdate): OleVariant; StdCall;
begin
  Application              := MainApp;
  dlluser.dll_user         := fuser;
  dlluser.dll_use_cmp_cd   := fuse_cmp;
  dlluser.dll_em_cmp_cd    := femp_cmp;
  dlluser.dll_em_cd        := femp;
  dlluser.dll_dft_cmp_cd   := fdftcmp;
  dlluser.dll_dft_dep_cd   := fdftdep;
  dlluser.dll_user_type    := fusertype;
  if fasgn_date <> null then
     dlluser.dll_asgn_date    := fasgn_date;
  dlluser.dll_asgn_no      := fasgn_no;
  dlluser.dll_an           := fan;
  dlluser.dll_mode         := fmode;
  dlluser.dll_RemoteServer := fdm;
  try
    DMDFFIN := TDMDFFIN.Create(Application);
    DMDFFIN.siLangDispatcher1.ActiveLanguage := StrToInt(flang);
    Form1 := TfrmDFCharge.Create(Application);
    Form1.Showmodal;
  finally
    DMDFFIN.free;
    form1.free;
  end;
end;

function TfrmDFCharge.RefreshDataState: boolean;
begin
  result := false;
  case cxpagecontrol1.ActivePageIndex of
  0:begin
      s:='SELECT OP_VT_STS '
        +'FROM OPT_VISIT '
        +'WHERE PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND OP_VT_DATE = '''+formatdatetime('YYYY-MM-DD',visitdate)+''' '
        +'AND OP_VT_NO = '+visitno+' ';
      dmdffin.global.Data := dmdffin.global.DataRequest(s);
      if not dmdffin.global.IsEmpty then
      begin
        if copy(dmdffin.global.fieldbyname('OP_VT_STS').asstring,1,4) = 'ADMIT' then
        begin
          messagedlg('ผู้ป่วยได้มีการส่งเข้าระบบผู้ป่วยในแล้ว',mtinformation,[mbok],0);
          exit;
        end;
      end;
      s:='SELECT OP_ASGN_STS, OP_ASGN_FN_STS '
        +'FROM OPT_ASSIGN '
        +'WHERE PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND OP_ASGN_DATE = '''+formatdatetime('YYYY-MM-DD',asgndate)+''' '
        +'AND OP_ASGN_NO = '+asgnno+' ';
      dmdffin.global.Data := dmdffin.global.DataRequest(s);
      if not dmdffin.global.IsEmpty then
      begin
        if dmdffin.global.fieldbyname('OP_ASGN_STS').asstring = 'CANCEL' then
        begin
          messagedlg('ใบยาได้มีการยกเลิกแล้ว ไม่สามารถทำการใดๆได้ ?',mtinformation,[mbok],0);
          exit;
        end;
        if dmdffin.global.FieldByName('OP_ASGN_FN_STS').AsString <> '' then
        begin
          messagedlg('การเงินได้ทำการเก็บเงินครบแล้ว ไม่สามารถทำการใดๆได้ ?',mtinformation,[mbok],0);
          exit;
        end;
      end;
    end;
  1:begin
      s:='SELECT IP_DISCHR_TYPE_CD '
        +'FROM IPT_VISIT '
        +'WHERE IP_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND IP_AN = '''+cxTextEdit9.text+''' ';
      dmdffin.global.Data := dmdffin.global.DataRequest(s);
      if not dmdffin.global.IsEmpty then
      begin
        if dmdffin.global.fieldbyname('IP_DISCHR_TYPE_CD').asstring <> '' then
        begin
          if paysts = 'N' then
          begin
            messagedlg('ได้มีการจำหน่ายและเก็บเงินผู้ป่วยครบแล้วไม่สามารถบันทึกได้',mterror,[mbok],0);
            exit;
          end;
          s:='SELECT PB_DFT_FNODEP, PB_DFT_FNIDEP '
            +'FROM PBM_CMP '
            +'WHERE PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+'''';
          DMDFFIN.global.Data := DMDFFIN.global.datarequest(s);
          if (DMDFFIN.global.fieldbyname('PB_DFT_FNODEP').AsString <> dlluser.dll_dft_dep_cd) and
             (DMDFFIN.global.fieldbyname('PB_DFT_FNIDEP').AsString <> dlluser.dll_dft_dep_cd) then
          begin
            messagedlg('มีการเตรียมจำหน่ายผู้ป่วย ไม่สามารถทำการใดๆได้ ?',mtinformation,[mbok],0);
            exit;
          end;  
        end;
      end;
    end;
  end;
  result := true;      
end;

procedure TfrmDFCharge.Normalstate;
begin
  cxGrid1.Enabled   := true;
  btnAdd.Enabled    := true;
  btnEdit.Enabled   := true;
  btnUndo.Enabled   := false;
  btnDelete.Enabled := false;
  btnSave.Enabled   := false;
  cxDBButtonEdit1.Enabled     := false;
  cxDBButtonEdit2.Enabled     := false;
  cxDBTextEdit1.Enabled       := false;
  cxDBDateEdit1.Enabled       := false;
  cxDBTimeEdit1.Enabled       := false;
  cxDBLookupComboBox1.Enabled := false;
end;

procedure TfrmDFCharge.AbNormalstate;
begin
  btnAdd.Enabled              := true;
  btnEdit.Enabled             := false;
  btnUndo.Enabled             := true;
  btnDelete.Enabled           := true;
  btnSave.Enabled             := true;
  cxDBButtonEdit1.Enabled     := true;
  cxDBButtonEdit2.Enabled     := true;
  cxDBTextEdit1.Enabled       := true;
  cxDBDateEdit1.Enabled       := true;
  cxDBTimeEdit1.Enabled       := true;
  cxDBLookupComboBox1.Enabled := true;
  cxDBButtonEdit2.SetFocus;
end;

procedure TfrmDFCharge.insertfntipkeep(sender: Tobject);
var dfamt,fnamt,sts :string;
begin
  if (sender = n1) or (sender = n2) then
  begin
     fnamt := floattostr(dft_data.FieldByName('FN_AMT').value);
     dfamt := floattostr(dft_data.FieldByName('DF_AMT').value);
     sts := 'CONFIRM';
  end else
  begin
     fnamt := floattostr((dft_data.FieldByName('FN_AMT').value) * -1);
     dfamt := floattostr((dft_data.FieldByName('DF_AMT').value) * -1);
     sts := '';
  end;
  s := 'INSERT INTO FNT_IP_KEEP('
      +'PB_CMP_CD,'
      +'FN_TRN_DATE,'
      +'FN_TRN_TIME,'
      +'IP_AN,'
      +'OP_HN,'
      +'PB_DEP_CD,'
      +'PB_DEP_CMP_CD,'
      +'FN_CD,'
      +'FN_AMT,'
      +'DR_CMP_CD,'
      +'DR_CD,'
      +'DR_WRK_TYPE,'
      +'DF_REF_RECNO,'
      +'DF_CD,'
      +'DF_AMT,'
      +'PB_USER_CREATE,'
      +'PB_USER_LAST,'
      +'PB_USER_NOW) VALUES('
      +''''+dft_data.FieldByName('IP_CMP_CD').value+''','
      +''''+formatdatetime('yyyy-mm-dd',dft_data.FieldByName('DF_TRN_DATE').value)+''','
      +''''+formatdatetime('hh:nn:ss',dft_data.FieldByName('DF_TRN_TIME').value)+''','
      +''''+dft_data.FieldByName('IP_AN').value+''','
      +''''+dft_data.FieldByName('OP_HN').value+''','
      +''''+dft_data.FieldByName('PB_DEP_CD').value+''','
      +''''+dft_data.FieldByName('PB_DEP_CMP_CD').value+''','
      +''''+dft_data.FieldByName('FN_CD').value+''','
      +''+fnamt+','
      +''''+dft_data.FieldByName('DR_CMP_CD').value+''','
      +''''+dft_data.FieldByName('DR_CD').value+''','
      +''''+dft_data.FieldByName('DR_WRK_TYPE').value+''','
      +''+dft_data.fieldbyname('RECNO').asstring+','
      +''''+dft_data.FieldByName('DF_CD').value+''','
      +''+dfamt+','
      +''''+dlluser.dll_user+''','
      +''''+dlluser.dll_user+''','
      +''''+dlluser.dll_user+''')';
  DMDFFIN.global.datarequest(s);
  s := 'UPDATE DFT_IPD SET '
      +'FN_STS = '''+sts+''' '
      +'WHERE RECNO = '+dft_data.fieldbyname('RECNO').asstring+'';
  DMDFFIN.global.datarequest(s);
end;

procedure TfrmDFCharge.SearchData(sender: TObject);
var c: TclientDataset;
begin
  windows.GetWindowRect(Twincontrol(sender).Handle, R);
  try
    c := ShowSearch(dlluser.dll_RemoteServer,
                    olevariant(DMDFFIN.siLangDispatcher1.ActiveLanguage),
                    olevariant(dlluser.dll_user),
                    olevariant(dlluser.dll_use_cmp_cd),
                    olevariant(dlluser.dll_em_cmp_cd),
                    olevariant(dlluser.dll_em_cd ),
                    olevariant(dlluser.dll_dft_cmp_cd),
                    olevariant(dlluser.dll_dft_dep_cd),
                    olevariant(dlluser.dll_user_type),
                    olevariant(dlluser.dll_dr_cmp_cd),
                    olevariant(dlluser.dll_dr_cd),
                    olevariant(''),
                    olevariant(dlluser.dll_table),
                    R);
    if c<>nil then
       cSearch.CloneCursor(c, false)
    else
      cSearch.close;
  finally
    if c<>nil then
       c.Free;
  end;
end;

procedure TfrmDFCharge.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key=13 then
  begin
     s:= 'SELECT * FROM emp_employee '
        +'where EM_type = ''D'' '
        +'and EM_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'and EM_cd ='''+cxDBButtonEdit1.text+''' '
        +'and em_sts not between ''04'' and ''06''';
     DMDFFIN.global.Data :=DMDFFIN.global.datarequest(s);
     if DMDFFIN.global.IsEmpty then
     begin
        showmessage('  รหัสแพทย์ไม่ถูกต้อง  ');
        exit;
     end;
  end;
end;

procedure TfrmDFCharge.Edit3KeyPress(Sender: TObject; var Key: Char);
begin
if not(key in ['0'..'9',#8]) then
    key := #0;

end;

procedure TfrmDFCharge.Edit7KeyPress(Sender: TObject; var Key: Char);
begin
if not(key in ['0'..'9',#8]) then
    key := #0;

end;

procedure TfrmDFCharge.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
if not(key in ['0'..'9','.',#8]) then
    key := #0;

end;

procedure TfrmDFCharge.btnCancelAllClick(Sender: TObject);
var s:string;
CountLength,newrunno :integer;
begin
  
end;

procedure TfrmDFCharge.btnConfirmAllClick(Sender: TObject);
var i:integer;
begin

end;

procedure TfrmDFCharge.btnAddClick(Sender: TObject);
begin
  if not RefreshDataState then
     exit;
 // if paysts = 'PAY' then
 //    Messagedlg('ผู้ป่วยมีการเก็บเงินเรียบร้อยแล้วไม่สามารถเพิ่มรายการได้',mtwarning,[mbok],0)
 // else
  begin
     if dft_data.UpdateStatus = usInserted then
     begin
        cxSpinEdit1PropertiesChange(Sender);
        dft_data.Post;
     end;
     cxGrid1.Enabled := false;
     dft_data.Append;
     dft_data.fieldbyname('DF_TRN_DATE').value := DMDFFIN.SysDate.DataRequest('');
     dft_data.fieldbyname('DF_TRN_TIME').value := DMDFFIN.SysDate.DataRequest('');
     cxlabel8.Clear;
     cxlabel10.Clear;
     if dlluser.dll_an = '' then
     begin
        dft_data.fieldbyname('DR_CD').value     := cxTextEdit21.Text;
        dft_data.fieldbyname('DR_CMP_CD').value := cxTextEdit22.Text;
        cxLabel8.Caption                        := cxTextEdit23.Text;
        dlluser.dll_dr_cd                       := dft_data.fieldbyname('DR_CD').value;
        dlluser.dll_dr_cmp_cd                   := dft_data.fieldbyname('DR_CMP_CD').value;
     end;
     AbNormalState;
  end
end;

procedure TfrmDFCharge.btnEditClick(Sender: TObject);
begin
  if not RefreshDataState then
    exit;
  dft_data.Edit;
  AbNormalState;
end;

procedure TfrmDFCharge.btnDeleteClick(Sender: TObject);
begin
  dft_data.Delete;
end;

procedure TfrmDFCharge.btnSaveClick(Sender: TObject);
begin
  if dft_data.UpdateStatus = usInserted then
     if trim(cxDBButtonEdit1.Text) = '' then
        dft_data.cancel
     else
     begin
        cxSpinEdit1PropertiesChange(Sender);
        if (dft_data.fieldbyname('PRI_MAX').asfloat > 0) and (DFMinMax = 'Y') then
        begin
          if (dft_data.fieldbyname('DF_AMT').asfloat > dft_data.fieldbyname('PRI_MAX').asfloat) OR
             (dft_data.fieldbyname('DF_AMT').asfloat < dft_data.fieldbyname('PRI_MIN').asfloat) then
          begin
            messagedlg('ราคาค่าแพทย์ไม่ได้อยู่ในช่วงที่กำหนด',mterror,[mbok],0);
            cxDBTextEdit1.SetFocus;
            err := true;
          end else
          begin
            SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
            err := false;
          end;
        end;  
        s:='SELECT DF_TYPE '
          +'FROM DFM_CODE '
          +'WHERE DF_CD = '''+cxDBButtonEdit2.Text+''' ';
        DMDFFIN.global.Data := DMDFFIN.global.DataRequest(s);
        cxSpinEdit1PropertiesChange(sender);
        {if cxTabSheet2.TabVisible then
        begin
          if cxDBDateEdit1.Date = -700000 then
          begin
            showmessage('date exit');
            exit;
          end;
        end;}
        if DMDFFIN.global.fieldbyname('DF_TYPE').Value = 'FOLLOWUP' then
        begin
          if strtoint(cxTextEdit24.Text) > 0 then
          begin
            s:='SELECT (COUNT(*) + 1)COUNT '
              +'FROM DFT_IPD '
              +'INNER JOIN DFM_CODE ON DFT_IPD.DF_CD = DFM_CODE.DF_CD '
              +'WHERE DFT_IPD.IP_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
              +'AND DFT_IPD.IP_AN = '''+dlluser.dll_an+''' '
              +'AND DFT_IPD.DF_CD = '''+cxDBButtonEdit2.text+''' '
              +'AND DFT_IPD.DF_TRN_DATE = '''+formatdatetime('yyyy-mm-dd',cxDBDateEdit1.Date)+''' '
              +'AND DFM_CODE.DF_TYPE = ''FOLLOWUP'' ';
            DMDFFIN.global.data := DMDFFIN.global.DataRequest(s);
            if DMDFFIN.global.fieldbyname('COUNT').value > strtoint(cxTextEdit24.Text) then
            begin
              messagedlg('ไม่สามารถเพิ่มค่าแพทย์ Follow-Up ได้เพราะเกินข้อกำหนด',mterror,[mbok],0);
              exit;
            end;
          end;
        end else
        if DMDFFIN.global.fieldbyname('DF_TYPE').Value = 'CONSULT' then
        begin
          if strtoint(cxTextEdit25.Text) > 0 then
          begin
            s:='SELECT (COUNT(*) + 1)COUNT '
              +'FROM DFT_IPD '
              +'INNER JOIN DFM_CODE ON DFT_IPD.DF_CD = DFM_CODE.DF_CD '
              +'WHERE DFT_IPD.IP_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
              +'AND DFT_IPD.IP_AN = '''+dlluser.dll_an+''' '
              +'AND DFT_IPD.DF_CD = '''+cxDBButtonEdit2.text+''' '
              +'AND DFT_IPD.DF_TRN_DATE = '''+formatdatetime('yyyy-mm-dd',cxDBDateEdit1.Date)+''' '
              +'AND DFM_CODE.DF_TYPE = ''CONSULT'' ';
            DMDFFIN.global.data := DMDFFIN.global.DataRequest(s);
            if DMDFFIN.global.fieldbyname('COUNT').value > strtoint(cxTextEdit25.Text) then
            begin
              messagedlg('ไม่สามารถเพิ่มค่าแพทย์ Consult ได้เพราะเกินข้อกำหนด',mterror,[mbok],0);
              exit;
            end;
          end;
        end;
     end;
  if err then exit;
  if dft_data.UpdateStatus in [usModified,usInserted] then
    dft_data.Post;
  DMDFFIN.delta.Data :=dft_data.Delta;
  DMDFFIN.delta.First;
  while not DMDFFIN.delta.eof do
  begin
     case DMDFFIN.delta.UpdateStatus of
       usUnModified:
       begin
         key_fld1  := DMDFFIN.delta.FieldByName('RECNO').asstring;
         user_last := DMDFFIN.delta.fieldbyname('PB_USER_NOW').asstring;
       end;

       usModified:
       begin
         if trim(dlluser.dll_an) <> '' then
            s := 'UPDATE DFT_IPD SET '
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DF_TRN_DATE'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DF_TRN_TIME'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DR_CMP_CD'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DR_CD'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DR_WRK_TYPE'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DF_CD'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DF_AMT'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('FN_AMT'))
                 +'PB_USER_LAST='+QtdStr(user_last)
                 +'PB_USER_NOW='+QtdStr(dlluser.dll_user)
         else
            s := 'UPDATE FNT_OP_KEEP SET '
                 +SQLUpdate(DMDFFIN.delta.FieldByName('PB_CMP_CD'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DF_TRN_DATE'),'FN_TRN_DATE')
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DF_TRN_TIME'),'FN_TRN_TIME')
                 +SQLUpdate(DMDFFIN.delta.FieldByName('FN_CD'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('FN_AMT'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DR_WRK_TYPE'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DF_CD'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('DF_AMT'))
                 +SQLUpdate(DMDFFIN.delta.FieldByName('PB_USER_CREATE'))
                 +'PB_USER_LAST='+QtdStr(user_last)
                 +'PB_USER_NOW='+QtdStr(dlluser.dll_user);
         s := copy(s,1,length(s)-1)
              +' WHERE RECNO = '+key_fld1+'';
         DMDFFIN.global.datarequest(s);
       end;

       usInserted:
       begin
         ss := '';
         if trim(dlluser.dll_an) <> '' then
            s := 'INSERT INTO DFT_IPD('
                 +SQLInsert(DMDFFIN.delta.FieldByName('IP_CMP_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('IP_AN'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DF_TRN_DATE'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DF_TRN_TIME'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('PB_DEP_CMP_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('PB_DEP_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DR_CMP_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DR_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DR_WRK_TYPE'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DF_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DF_AMT'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('FN_AMT'))
                 +'PB_USER_CREATE,'
                 +'PB_USER_LAST,'
                 +'PB_USER_NOW) VALUES('
         else
         begin
            s := 'UPDATE OPT_ASSIGN SET DF_STS = ''T'' '
                +'WHERE OPT_ASSIGN.PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' and OPT_ASSIGN.OP_ASGN_DATE = '''+formatdatetime('yyyy-mm-dd',dlluser.dll_asgn_date)+''' AND OPT_ASSIGN.OP_ASGN_NO = '+dlluser.dll_asgn_no+'';
            DMDFFIN.global.datarequest(s);
            s := 'INSERT INTO FNT_OP_KEEP('
                 +SQLInsert(DMDFFIN.delta.FieldByName('PB_CMP_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DF_TRN_DATE'),'FN_TRN_DATE')
                 +SQLInsert(DMDFFIN.delta.FieldByName('DF_TRN_TIME'),'FN_TRN_TIME')
                 +SQLInsert(DMDFFIN.delta.FieldByName('OP_VT_DATE'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('OP_VT_NO'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('OP_ASGN_DATE'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('OP_ASGN_NO'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('OP_HN'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('PB_DEP_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('PB_DEP_CMP_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('FN_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('FN_AMT'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DR_CMP_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DR_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DR_WRK_TYPE'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DF_CD'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('DF_AMT'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('PB_USER_CREATE'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('PB_USER_LAST'))
                 +SQLInsert(DMDFFIN.delta.FieldByName('PB_USER_NOW'))
                 +'PB_USER_CREATE,'
                 +'PB_USER_LAST,'
                 +'PB_USER_NOW) VALUES(';
         end;
         s := s + ss
              +QtdStr(dlluser.dll_user)
              +QtdStr(dlluser.dll_user)
              +QtdStr(dlluser.dll_user);
         s := copy(s,1,length(s)-1) + ')';
         DMDFFIN.global.datarequest(s);
       end;

       usDeleted:
       begin
         if trim(dlluser.dll_an) <> '' then
            s := 'DELETE FROM DFT_IPD '
                +'WHERE RECNO = '+DMDFFIN.delta.FieldByName('RECNO').asstring+''
         else
            s := 'DELETE FROM FNT_OP_KEEP '
                +'WHERE RECNO = '+DMDFFIN.delta.FieldByName('RECNO').asstring+'';
         DMDFFIN.global.datarequest(s);
       end;
     end;
     DMDFFIN.delta.next;
  end;
  FormCreate(Sender);
end;

procedure TfrmDFCharge.FormCreate(Sender: TObject);
begin
  if form1 = nil then
  begin
    if (dlluser.dll_mode = '') or (dlluser.dll_an = '') then
       cxTabControl1.Visible := false
    else
       cxTabControl1.Visible := true;
    FileIni := TIniFile.Create(ExtractFilePath(ParamStr(0))+'\KHSConfig.ini');
    try
      dfminmax         := FileIni.ReadString('Default_var','DFMinMax','N');
    finally
      FileIni.Free;
    end;
    dft_data.RemoteServer      :=  dlluser.dll_RemoteServer;
    emm_work_type.RemoteServer :=  dlluser.dll_RemoteServer;
    cSearch.RemoteServer       :=  dlluser.dll_RemoteServer;
    s:='SELECT * FROM EMM_WORK_TYPE ORDER BY EM_WRK_TYPE_DES';
    emm_work_type.data := emm_work_type.DataRequest(s);
    if trim(dlluser.dll_an) <> '' then
    begin
       cxTabSheet1.TabVisible := false;
       cxTabSheet2.TabVisible := true;
       s:='SELECT IPT_VISIT.IP_AN, IPT_VISIT.IP_ADM_DATE, IPT_VISIT.IP_ADM_TIME, IPT_VISIT.OP_HN, IPT_VISIT.IP_ADM_TO_DEP,'
         +'OPM_PT_LOCAL.OP_HN_LOCAL , (OPM_PT.PB_PFX_DES||'' ''||OPM_PT.OP_NAME||'' ''||OPM_PT.OP_SNAME)PT_NAME, FNM_PAY.FN_PAY_DES, IPT_VISIT.SHOW_STS,'
         +'PBM_CMP.DF_IPD_FOL, PBM_CMP.DF_IPD_CON '
         +'FROM IPT_VISIT '
         +'INNER JOIN OPM_PT ON OPM_PT.OP_HN = IPT_VISIT.OP_HN '
         +'INNER JOIN OPM_PT_LOCAL ON OPM_PT_LOCAL.PB_CMP_CD = IPT_VISIT.IP_CMP_CD AND OPM_PT_LOCAL.OP_HN = IPT_VISIT.OP_HN '
         +'INNER JOIN FNM_PAY ON FNM_PAY.FN_PAY_CD = IPT_VISIT.FN_PAY_CD '
         +'INNER JOIN PBM_CMP ON IPT_VISIT.IP_CMP_CD = PBM_CMP.PB_CMP_CD '
         +'WHERE IPT_VISIT.IP_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' and IPT_VISIT.IP_AN = '''+dlluser.dll_an+''' ';
       DMDFFIN.global.Data := DMDFFIN.global.Datarequest(s);
       cxTextedit9.Text       := DMDFFIN.global.fieldbyname('IP_AN').value;
       cxTextedit11.Text      := DMDFFIN.global.fieldbyname('PT_NAME').value;
       cxTextedit13.Text      := DMDFFIN.global.fieldbyname('FN_PAY_DES').value;
       cxTextedit8.Text       := DMDFFIN.global.fieldbyname('OP_HN_LOCAL').value;
       cxTextedit10.Text      := DMDFFIN.global.fieldbyname('OP_HN').value;
       cxTextedit12.Text      := DMDFFIN.global.fieldbyname('IP_ADM_DATE').value;
       cxTextedit14.Text      := DMDFFIN.global.fieldbyname('IP_ADM_TIME').value;
       cxTextedit20.Text      := DMDFFIN.global.fieldbyname('IP_ADM_TO_DEP').value;
       cxTextedit24.Text      := DMDFFIN.global.fieldbyname('DF_IPD_FOL').asstring;
       cxTextedit25.Text      := DMDFFIN.global.fieldbyname('DF_IPD_CON').asstring;
       paysts                 := DMDFFIN.global.fieldbyname('SHOW_STS').value;
    end else
    begin
       cxTabSheet1.TabVisible := true;
       cxTabSheet2.TabVisible := false;
       s:='SELECT OPT_ASSIGN.OP_HN, OPT_ASSIGN.OP_VT_DATE, OPT_ASSIGN.OP_VT_NO, OPT_VISIT.OP_VT_TIME, OPT_ASSIGN.OP_ASGN_DATE, OPT_ASSIGN.OP_ASGN_NO, OPT_ASSIGN.PB_DEP_CD, OPT_ASSIGN.PB_DEP_CMP_CD,'
         +'OPT_ASSIGN.OP_ASGN_TIME, OPM_PT_LOCAL.OP_HN_LOCAL ,(OPM_PT.PB_PFX_DES||'' ''||OPM_PT.OP_NAME||'' ''||OPM_PT.OP_SNAME)PT_NAME, FNM_PAY.FN_PAY_DES, OPT_ASSIGN.OP_STS,'
         +'OPT_ASSIGN.DR_CMP_CD,OPT_ASSIGN.DR_CD, (EMM_EMPLOYEE.PB_PFX_DES||'' ''||EMM_EMPLOYEE.EM_NAME||'' ''||EMM_EMPLOYEE.EM_SNAME) AS DR_NAME '
         +'FROM OPT_ASSIGN '
         +'INNER JOIN OPT_VISIT ON OPT_VISIT.PB_CMP_CD = OPT_ASSIGN.PB_CMP_CD and OPT_VISIT.OP_VT_DATE = OPT_ASSIGN.OP_VT_DATE AND OPT_VISIT.OP_VT_NO = OPT_ASSIGN.OP_VT_NO '
         +'INNER JOIN OPM_PT ON OPM_PT.OP_HN = OPT_ASSIGN.OP_HN '
         +'INNER JOIN OPM_PT_LOCAL ON OPM_PT_LOCAL.PB_CMP_CD = OPT_ASSIGN.PB_CMP_CD AND OPM_PT_LOCAL.OP_HN = OPT_ASSIGN.OP_HN '
         +'INNER JOIN FNM_PAY ON FNM_PAY.FN_PAY_CD = OPT_ASSIGN.FN_PAY_CD '
         +'INNER JOIN EMM_EMPLOYEE ON EMM_EMPLOYEE.EM_CMP_CD = OPT_ASSIGN.DR_CMP_CD AND EMM_EMPLOYEE.EM_CD = OPT_ASSIGN.DR_CD '
         +'WHERE OPT_ASSIGN.PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' and OPT_ASSIGN.OP_ASGN_DATE = '''+formatdatetime('yyyy-mm-dd',dlluser.dll_asgn_date)+''' AND OPT_ASSIGN.OP_ASGN_NO = '+dlluser.dll_asgn_no+'';
       DMDFFIN.global.Data := DMDFFIN.global.Datarequest(s);
       cxTextedit2.Text       := DMDFFIN.global.fieldbyname('PT_NAME').asstring;
       cxTextedit3.Text       := DMDFFIN.global.fieldbyname('FN_PAY_DES').asstring;
       cxTextedit4.Text       := DMDFFIN.global.fieldbyname('OP_HN_LOCAL').asstring;
       cxTextedit1.Text       := DMDFFIN.global.fieldbyname('OP_HN').asstring;
       cxTextedit5.Text       := DMDFFIN.global.fieldbyname('OP_VT_DATE').asstring;
       visitdate              := DMDFFIN.global.fieldbyname('OP_VT_DATE').value;
       cxTextedit15.Text      := DMDFFIN.global.fieldbyname('OP_VT_TIME').asstring;
       cxTextedit17.Text      := DMDFFIN.global.fieldbyname('OP_VT_NO').asstring;
       visitno                := DMDFFIN.global.fieldbyname('OP_VT_NO').asstring;
       cxTextedit6.Text       := DMDFFIN.global.fieldbyname('OP_ASGN_DATE').asstring;
       asgndate               := DMDFFIN.global.fieldbyname('OP_ASGN_DATE').value;
       cxTextedit7.Text       := DMDFFIN.global.fieldbyname('OP_ASGN_TIME').asstring;
       cxTextedit16.Text      := DMDFFIN.global.fieldbyname('OP_ASGN_NO').asstring;
       asgnno                 := DMDFFIN.global.fieldbyname('OP_ASGN_NO').asstring;
       cxTextedit18.Text      := DMDFFIN.global.fieldbyname('PB_DEP_CD').asstring;
       cxTextedit19.Text      := DMDFFIN.global.fieldbyname('PB_DEP_CMP_CD').asstring;
       cxTextedit21.Text      := DMDFFIN.global.fieldbyname('DR_CD').asstring;
       cxTextedit22.Text      := DMDFFIN.global.fieldbyname('DR_CMP_CD').asstring;
       cxTextedit23.Text      := DMDFFIN.global.fieldbyname('DR_NAME').asstring;
       paysts                 := DMDFFIN.global.fieldbyname('OP_STS').asstring;
    end;
  end;
  DMDFFIN.global.close;
  cxGrid1.Enabled := true;
  if trim(dlluser.dll_an) <> '' then
     s:='SELECT ''F'' AS CHECK, DFT_IPD.RECNO, DFT_IPD.IP_CMP_CD, DFT_IPD.IP_AN, IPT_VISIT.OP_HN, DFT_IPD.DF_TRN_DATE, DFT_IPD.DF_TRN_TIME, DFT_IPD.DR_CMP_CD, DFT_IPD.DR_CD,'
       +'DFT_IPD.PB_DEP_CD, DFT_IPD.PB_DEP_CMP_CD, DFT_IPD.DR_WRK_TYPE, DFT_IPD.DF_CD, DFM_CODE.DF_DES, DFM_CODE.DF_TYPE, DFM_CODE.FN_CD, DFM_AGREE.PRI_MIN, DFM_AGREE.PRI_MAX, DFT_IPD.DF_AMT, DFT_IPD.FN_AMT,'
       +'(PB_PFX_DES||'' ''||EM_NAME||'' ''||EM_SNAME)DR_NAME, DFT_IPD.MEMO, DFT_IPD.FN_STS, PBM_RECORD_STATUS.PB_REC_DES, DFT_IPD.FN_USER, DFT_IPD.FN_TRN_DATE, DFT_IPD.FN_TRN_TIME,'
       +'DFT_IPD.PB_USER_CREATE, DFT_IPD.PB_USER_LAST, DFT_IPD.PB_USER_NOW '
       +'FROM DFT_IPD '
       +'INNER JOIN IPT_VISIT ON IPT_VISIT.IP_CMP_CD = DFT_IPD.IP_CMP_CD AND IPT_VISIT.IP_AN = DFT_IPD.IP_AN '
       +'INNER JOIN EMM_EMPLOYEE ON EMM_EMPLOYEE.EM_CMP_CD = DFT_IPD.DR_CMP_CD AND EMM_EMPLOYEE.EM_CD = DFT_IPD.DR_CD '
       +'INNER JOIN DFM_CODE ON DFM_CODE.DF_CD = DFT_IPD.DF_CD '
       +'INNER JOIN DFM_AGREE ON DFT_IPD.IP_CMP_CD = DFM_AGREE.PB_CMP_CD AND DFT_IPD.DR_CD = DFM_AGREE.DR_CD AND DFT_IPD.DR_CMP_CD = DFM_AGREE.DR_CMP_CD AND DFT_IPD.DF_CD = DFM_AGREE.DF_CD '
       +'LEFT  JOIN PBM_RECORD_STATUS ON PBM_RECORD_STATUS.PB_REC_CD = DFT_IPD.FN_STS '
       +'WHERE DFT_IPD.IP_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' and DFT_IPD.IP_AN = '''+dlluser.dll_an+''' '
       +'ORDER BY DFT_IPD.DF_TRN_DATE DESC, DFT_IPD.DF_CD'
   else
     s:='SELECT ''F'' AS CHECK, FNT_OP_KEEP.RECNO, FNT_OP_KEEP.PB_CMP_CD, FNT_OP_KEEP.OP_HN, FNT_OP_KEEP.OP_VT_DATE, FNT_OP_KEEP.OP_VT_NO, FNT_OP_KEEP.OP_ASGN_DATE, FNT_OP_KEEP.OP_ASGN_NO,'
       +'(FNT_OP_KEEP.FN_TRN_DATE)DF_TRN_DATE, (FNT_OP_KEEP.FN_TRN_TIME)DF_TRN_TIME, FNT_OP_KEEP.DR_CMP_CD, FNT_OP_KEEP.DR_CD, FNT_OP_KEEP.PB_DEP_CD, FNT_OP_KEEP.PB_DEP_CMP_CD,'
       +'FNT_OP_KEEP.DR_WRK_TYPE, FNT_OP_KEEP.DF_CD, DFM_CODE.DF_DES, DFM_CODE.DF_TYPE, DFM_CODE.FN_CD, DFM_AGREE.PRI_MIN, DFM_AGREE.PRI_MAX, FNT_OP_KEEP.DF_AMT, FNT_OP_KEEP.FN_AMT,'
       +'(PB_PFX_DES||'' ''||EM_NAME||'' ''||EM_SNAME)DR_NAME, FNT_OP_KEEP.FN_STS,'
       +'FNT_OP_KEEP.PB_USER_CREATE, FNT_OP_KEEP.PB_USER_LAST, FNT_OP_KEEP.PB_USER_NOW '
       +'FROM FNT_OP_KEEP '
       +'INNER JOIN EMM_EMPLOYEE ON EMM_EMPLOYEE.EM_CMP_CD = FNT_OP_KEEP.DR_CMP_CD AND EMM_EMPLOYEE.EM_CD = FNT_OP_KEEP.DR_CD '
       +'INNER JOIN DFM_CODE ON DFM_CODE.DF_CD = FNT_OP_KEEP.DF_CD '
       +'INNER JOIN DFM_AGREE ON FNT_OP_KEEP.PB_CMP_CD = DFM_AGREE.PB_CMP_CD AND FNT_OP_KEEP.DR_CD = DFM_AGREE.DR_CD AND FNT_OP_KEEP.DR_CMP_CD = DFM_AGREE.DR_CMP_CD AND FNT_OP_KEEP.DF_CD = DFM_AGREE.DF_CD '
       +'WHERE FNT_OP_KEEP.PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' and FNT_OP_KEEP.OP_ASGN_DATE = '''+formatdatetime('yyyy-mm-dd',dlluser.dll_asgn_date)+''' AND FNT_OP_KEEP.OP_ASGN_NO = '+dlluser.dll_asgn_no+' '
       +'ORDER BY FNT_OP_KEEP.DF_CD';
  dft_data.Data := dft_data.DataRequest(s);
  normalState;
end;

procedure TfrmDFCharge.dft_dataBeforePost(DataSet: TDataSet);
var sender:TObject;
begin
  if err = true then exit;
  with dft_data do
  begin
    if fieldbyname('RECNO').asstring = '' then
    begin
      fieldbyname('RECNO').asstring    := '1';
      fieldbyname('CHECK').asstring    := 'F';
    end;
    if trim(dlluser.dll_an) <> '' then
    begin
      fieldbyname('IP_CMP_CD').value     := dlluser.dll_use_cmp_cd;
      fieldbyname('IP_AN').Value         := dlluser.dll_an;
      fieldbyname('OP_HN').Value         := cxTextedit10.Text;
      fieldbyname('DR_CMP_CD').value     := dlluser.dll_use_cmp_cd;
      fieldbyname('PB_DEP_CD').value     := cxTextEdit20.Text;
      fieldbyname('PB_DEP_CMP_CD').value := dlluser.dll_use_cmp_cd;
    end else
    begin
      fieldbyname('PB_CMP_CD').value     := dlluser.dll_use_cmp_cd;
      fieldbyname('OP_HN').Value         := cxTextedit1.Text;
      fieldbyname('DR_CMP_CD').value     := dlluser.dll_use_cmp_cd;
      FieldByName('OP_VT_DATE').value    := strtodate(cxTextedit5.Text);
      FieldByName('OP_VT_NO').value      := strtoint(cxTextedit17.Text);
      FieldByName('OP_ASGN_DATE').Value  := strtodate(cxTextedit6.Text);
      FieldByName('OP_ASGN_NO').value    := strtoint(cxTextedit16.Text);
      FieldByName('PB_DEP_CD').Value     := cxTextedit18.Text;
      FieldByName('PB_DEP_CMP_CD').value := cxTextedit19.Text;
    end;
    s := 'SELECT '
        +'DFM_AGREE.PB_CMP_CD,'
        +'DFM_AGREE.DR_CD,'
        +'DFM_AGREE.DR_CMP_CD,'
        +'DFM_AGREE.DF_CD,'
        +'DFM_AGREE.PRI_STD,'
        +'DFM_AGREE.PRI_MIN,'
        +'DFM_AGREE.PRI_MAX,'
        +'DFM_AGREE.SV_AMT,'
        +'DFM_AGREE.DF_CALC_TYPE,'
        +'DFM_CODE.DF_DES,'
        +'DFM_CODE.DF_TYPE,'
        +'DFM_CODE.FN_CD '
        +'FROM DFM_AGREE '
        +'INNER JOIN DFM_CODE ON DFM_CODE.DF_CD = DFM_AGREE.DF_CD '
        +'WHERE DFM_AGREE.PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND DFM_AGREE.DR_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND DFM_AGREE.DR_CD = '''+cxDBButtonEdit1.Text+''' '
        +'AND DFM_AGREE.DF_CD = '''+cxDBButtonEdit2.Text+'''';
    cSearch.Data := cSearch.datarequest(s);
    if cSearch.FieldByName('DF_CALC_TYPE').Value = '3' then
      FieldByName('FN_AMT').value := FieldByName('DF_AMT').value + ((FieldByName('DF_AMT').value * cSearch.fieldbyname('SV_AMT').Value) / 100)
    else
    if cSearch.FieldByName('DF_CALC_TYPE').Value = '4' then
      FieldByName('FN_AMT').value := FieldByName('DF_AMT').value + cSearch.fieldbyname('SV_AMT').Value
    else
      FieldByName('FN_AMT').value := FieldByName('DF_AMT').value;
  end;
end;

procedure TfrmDFCharge.cxDBRadioGroup1Enter(Sender: TObject);
begin
  btnaddClick(sender);
end;

procedure TfrmDFCharge.cxDBButtonEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then
  begin
    s := 'SELECT EM_CMP_CD, EM_CD, (PB_PFX_DES||'' ''||EM_NAME||'' ''||EM_SNAME)DR_NAME '
        +'FROM EMM_EMPLOYEE '
        +'WHERE EM_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' AND EM_CD = '''+cxDBButtonEdit1.Text+'''';
    DMDFFIN.global.data := DMDFFIN.global.datarequest(s);
    if DMDFFIN.global.RecordCount > 0 then
    begin
       dft_data.edit;
       dft_data.fieldbyname('DR_NAME').value := DMDFFIN.global.fieldbyname('DR_NAME').value;
       cxlabel8.Caption := DMDFFIN.global.fieldbyname('DR_NAME').AsString;
       SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
    end else
      messagedlg('รหัสแพทย์ไม่ถูกต้อง',mterror,[mbok],0);
  end;
end;

procedure TfrmDFCharge.cxDBButtonEdit2KeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then
  begin
    s := 'SELECT '
        +'DFM_AGREE.PB_CMP_CD,'
        +'DFM_AGREE.DR_CD,'
        +'DFM_AGREE.DR_CMP_CD,'
        +'DFM_AGREE.DF_CD,'
        +'DFM_AGREE.PRI_STD,'
        +'DFM_AGREE.PRI_MIN,'
        +'DFM_AGREE.PRI_MAX,'
        +'DFM_CODE.DF_DES,'
        +'DFM_CODE.DF_TYPE,'
        +'DFM_CODE.FN_CD '
        +'FROM DFM_AGREE '
        +'INNER JOIN DFM_CODE ON DFM_CODE.DF_CD = DFM_AGREE.DF_CD '
        +'WHERE DFM_AGREE.PB_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND DFM_AGREE.DR_CMP_CD = '''+dlluser.dll_use_cmp_cd+''' '
        +'AND DFM_AGREE.DR_CD = '''+cxDBButtonEdit1.Text+''' '
        +'AND DFM_AGREE.DF_CD = '''+cxDBButtonEdit2.Text+'''';
    DMDFFIN.global.Data := DMDFFIN.global.datarequest(s);
    if DMDFFIN.global.RecordCount > 0 then
    begin
       dft_data.edit;
       dft_data.fieldbyname('DF_DES').value  := DMDFFIN.global.fieldbyname('DF_DES').value;
       dft_data.fieldbyname('DF_TYPE').value := DMDFFIN.global.fieldbyname('DF_TYPE').value;
       dft_data.fieldbyname('FN_CD').value   := DMDFFIN.global.fieldbyname('FN_CD').value;
       dft_data.fieldbyname('DF_AMT').value  := DMDFFIN.global.fieldbyname('PRI_STD').value;
       stdpri                                := DMDFFIN.global.fieldbyname('PRI_STD').value;
       dft_data.fieldbyname('PRI_MIN').value := DMDFFIN.global.fieldbyname('PRI_MIN').value;
       dft_data.fieldbyname('PRI_MAX').value := DMDFFIN.global.fieldbyname('PRI_MAX').value;
       cxlabel10.Caption := DMDFFIN.global.fieldbyname('DF_DES').AsString;
       SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
    end else
       messagedlg('แพทย์ไม่มีเงื่อนไขรหัสค่าแพทย์นี้ได้ หรือ รหัสค่าแพทย์ไม่ถูกต้อง',mterror,[mbok],0);
  end;
end;

procedure TfrmDFCharge.cxDBDateEdit1KeyPress(Sender: TObject; var Key: Char);
begin
  DMDFFIN.SysDate.DataRequest('');
  if formatdatetime('yyyy-mm-dd',cxDBDateEdit1.Date) > formatdatetime('yyyy-mm-dd',serverdate) then
  begin
     Messagedlg('วันที่ต้องน้อยกว่าหรือเท่ากับวันที่ปัจจุบัน',mterror,[mbok],0);
     exit;
  end;
  if key = #13 then SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
end;

procedure TfrmDFCharge.cxDBDateEdit2KeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
end;

procedure TfrmDFCharge.cxDBComboBox1KeyPress(Sender: TObject; var Key: Char);
begin
  btnaddclick(sender);
end;

procedure TfrmDFCharge.btnRefreshClick(Sender: TObject);
begin
  FormCreate(sender);
end;

procedure TfrmDFCharge.btnCloseClick(Sender: TObject);
begin
  close;
end;

procedure TfrmDFCharge.cxDBTimeEdit1KeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
end;

procedure TfrmDFCharge.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  dlluser.dll_table := 'emm_employee_d';
  Searchdata(TWinControl(sender));
  if csearch.active then
  begin
     if csearch.Recordcount > 0 then
     begin
        dft_data.edit;
        dlluser.dll_dr_cmp_cd                   := cSearch.fieldbyname('EM_CMP_CD').asstring;
        dlluser.dll_dr_cd                       := cSearch.fieldbyname('EM_CD').asstring;
        dft_data.fieldbyname('DR_CMP_CD').value := cSearch.fieldbyname('EM_CMP_CD').asstring;
        dft_data.fieldbyname('DR_CD').value     := cSearch.fieldbyname('EM_CD').asstring;
        dft_data.fieldbyname('DR_NAME').value   := cSearch.fieldbyname('EM_FULLNAME').asstring;
        cxlabel8.Caption                        := cSearch.fieldbyname('EM_FULLNAME').asstring;
        SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
     end;
     cSearch.Close;
  end;
end;

procedure TfrmDFCharge.cxDBButtonEdit2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  dlluser.dll_table := 'dfm_agree';
  dlluser.dll_dr_cd     := cxDBButtonEdit1.Text;
  dlluser.dll_dr_cmp_cd := dlluser.dll_use_cmp_cd;
  Searchdata(TWincontrol(sender));
  if csearch.active then
  begin
     if csearch.RecordCount > 0 then
     begin
        dft_data.edit;
        dft_data.fieldbyname('DF_CD').value   := cSearch.fieldbyname('DF_CD').value;
        dft_data.fieldbyname('DF_TYPE').value := cSearch.fieldbyname('DF_TYPE').value;
        dft_data.fieldbyname('DF_AMT').value  := cSearch.fieldbyname('PRI_STD').value;
        stdpri                                := cSearch.fieldbyname('PRI_STD').value;
        dft_data.fieldbyname('FN_CD').value   := cSearch.fieldbyname('FN_CD').value;
        dft_data.fieldbyname('DF_DES').value  := cSearch.fieldbyname('DF_DES').value;
        cxlabel10.Caption                     := cSearch.fieldbyname('DF_DES').value;
        dft_data.fieldbyname('PRI_MIN').value := cSearch.fieldbyname('PRI_MIN').value;
        dft_data.fieldbyname('PRI_MAX').value := cSearch.fieldbyname('PRI_MAX').value;
        SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
     end;
     cSearch.Close;
  end;
end;

procedure TfrmDFCharge.btnUndoClick(Sender: TObject);
begin
  dft_data.CancelUpdates;
  NormalState;
end;

procedure TfrmDFCharge.N1Click(Sender: TObject);
begin
  if messagedlg('คุณต้องการที่จะส่งข้อมูลค่าแพทย์ทั้งหมด เข้าสู่ระบบการเงินผู้ป่วยในหรือไม่', mtconfirmation,[mbyes,mbno],0) = mryes then
  begin
     dft_data.first;
     while not dft_data.Eof do
     begin
        if dft_data.FieldByName('FN_STS').value = '' then
           insertfntipkeep(sender);
        dft_data.Next;
     end;
     formcreate(sender);
  end;
end;

procedure TfrmDFCharge.N2Click(Sender: TObject);
begin
  if messagedlg('คุณต้องการที่จะส่งข้อมูลค่าแพทย์บางรายการ เข้าสู่ระบบการเงินผู้ป่วยในหรือไม่', mtconfirmation,[mbyes,mbno],0) = mryes then
  begin
     dft_data.first;
     while not dft_data.Eof do
     begin
        if (dft_data.FieldByName('CHECK').value = 'T') and (dft_data.FieldByName('FN_STS').value = '') then
           insertfntipkeep(sender);
        dft_data.Next;
     end;
     formcreate(sender);
  end;
end;

procedure TfrmDFCharge.N3Click(Sender: TObject);
begin
  if messagedlg('คุณต้องการที่จะยกเลิกส่งข้อมูลค่าแพทย์ทั้งหมด เข้าสู่ระบบการเงินผู้ป่วยในหรือไม่', mtconfirmation,[mbyes,mbno],0) = mryes then
  begin
     dft_data.first;
     while not dft_data.Eof do
     begin
        if dft_data.FieldByName('FN_STS').value = 'CONFIRM' then
           insertfntipkeep(sender);
        dft_data.Next;
     end;
     formcreate(sender);
  end;
end;

procedure TfrmDFCharge.N4Click(Sender: TObject);
begin
  if messagedlg('คุณต้องการที่จะยกเลิกส่งข้อมูลค่าแพทย์บางรายการ เข้าสู่ระบบการเงินผู้ป่วยในหรือไม่', mtconfirmation,[mbyes,mbno],0) = mryes then
  begin
     dft_data.first;
     while not dft_data.Eof do
     begin
        if (dft_data.FieldByName('CHECK').value = 'T') and (dft_data.FieldByName('FN_STS').value = 'CONFIRM') then
           insertfntipkeep(sender);
        dft_data.Next;
     end;
     formcreate(sender);
  end;
end;

procedure TfrmDFCharge.RzMenuButton1DropDown(Sender: TObject);
begin
  n1.Visible := true;
  n2.Visible := true;
  n3.Visible := false;
  n4.Visible := false;
end;

procedure TfrmDFCharge.RzMenuButton2DropDown(Sender: TObject);
begin
  n1.Visible := false;
  n2.Visible := false;
  n3.Visible := true;
  n4.Visible := true;
end;

procedure TfrmDFCharge.cxDBLookupComboBox1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
end;

procedure TfrmDFCharge.dft_dataAfterScroll(DataSet: TDataSet);
begin
  cxLabel8.Caption  := dft_data.fieldbyname('DR_NAME').asstring;
  cxLabel10.Caption := dft_data.fieldbyname('DF_DES').asstring;
end;

procedure TfrmDFCharge.cxSpinEdit1PropertiesChange(Sender: TObject);
begin
  cxDBTextEdit1.text := dft_data.fieldbyname('DF_AMT').asstring * cxSpinEdit1.Value;
end;

procedure TfrmDFCharge.cxDBTextEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then SendMessage(Handle, WM_NEXTDLGCTL, 0, 0);
end;

initialization
  dxInitialize;

finalization
  dxFinalize;

end.
