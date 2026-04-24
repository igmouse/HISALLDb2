unit FinCheckMainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxPC, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, Menus,
  cxLookAndFeelPainters, cxSplitter, StdCtrls, cxButtons, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, DBClient, Commonkhs, CommonDll, cxCurrencyEdit,
  siComp, ActnList, cxLookAndFeels, ppProd, ppClass, ppReport, ppComm,
  ppRelatv, ppDB, ppDBPipe, ppBands, ppCache, ppCtrls, ppPrnabl, ppEndUsr,
  cxContainer, cxCheckBox, cxTextEdit, cxMaskEdit, cxButtonEdit,
  HisComboBox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, ppParameter, cxDropDownEdit,
  cxCalendar, dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxPCdxBarPopupMenu, cxNavigator, ComCtrls, dxCore, cxDateUtils, ppDesignLayer;

type
  TFrmFinCheckMain = class(TForm)
    pc_check: TcxPageControl;
    ts_xray: TcxTabSheet;
    ts_pharmacy: TcxTabSheet;
    ts_another: TcxTabSheet;
    ts_dental: TcxTabSheet;
    ts_operate: TcxTabSheet;
    ts_physics: TcxTabSheet;
    ts_kidney: TcxTabSheet;
    ts_lab: TcxTabSheet;
    g_lab_hDBTableView1: TcxGridDBTableView;
    g_lab_hLevel1: TcxGridLevel;
    g_lab_h: TcxGrid;
    g_lab_dDBTableView1: TcxGridDBTableView;
    g_lab_dLevel1: TcxGridLevel;
    g_lab_d: TcxGrid;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    b_print: TcxButton;
    b_close: TcxButton;
    cxSplitter1: TcxSplitter;
    g_lab_hDBTableView1Column1: TcxGridDBColumn;
    g_lab_hDBTableView1Column2: TcxGridDBColumn;
    g_lab_hDBTableView1Column3: TcxGridDBColumn;
    g_lab_dDBTableView1Column1: TcxGridDBColumn;
    g_lab_dDBTableView1Column2: TcxGridDBColumn;
    g_lab_dDBTableView1Column3: TcxGridDBColumn;
    g_lab_dDBTableView1Column4: TcxGridDBColumn;
    g_lab_hDBTableView1Column4: TcxGridDBColumn;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    l_hn: TLabel;
    l_an: TLabel;
    Label3: TLabel;
    l_lhn: TLabel;
    Label5: TLabel;
    l_ptname: TLabel;
    Label4: TLabel;
    l_vt_no: TLabel;
    Label7: TLabel;
    l_vt_date: TLabel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxSplitter2: TcxSplitter;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxPageControl3: TcxPageControl;
    cxTabSheet3: TcxTabSheet;
    cxGrid3: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxSplitter3: TcxSplitter;
    cxGrid4: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    cxPageControl4: TcxPageControl;
    cxTabSheet4: TcxTabSheet;
    cxGridDBTableView4Column1: TcxGridDBColumn;
    cxGridDBTableView4Column2: TcxGridDBColumn;
    cxGridDBTableView4Column3: TcxGridDBColumn;
    cxGrid5: TcxGrid;
    cxGridDBTableView5: TcxGridDBTableView;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    cxGridDBColumn20: TcxGridDBColumn;
    cxGridLevel5: TcxGridLevel;
    cxSplitter4: TcxSplitter;
    cxGrid6: TcxGrid;
    cxGridDBTableView6: TcxGridDBTableView;
    cxGridDBColumn22: TcxGridDBColumn;
    cxGridDBColumn23: TcxGridDBColumn;
    cxGridDBColumn25: TcxGridDBColumn;
    cxGridDBColumn26: TcxGridDBColumn;
    cxGridDBColumn27: TcxGridDBColumn;
    cxGridLevel6: TcxGridLevel;
    cxPageControl5: TcxPageControl;
    cxTabSheet5: TcxTabSheet;
    cxGrid7: TcxGrid;
    cxGridDBTableView7: TcxGridDBTableView;
    cxGridDBColumn21: TcxGridDBColumn;
    cxGridDBColumn24: TcxGridDBColumn;
    cxGridDBColumn28: TcxGridDBColumn;
    cxGridDBColumn29: TcxGridDBColumn;
    cxGridLevel7: TcxGridLevel;
    cxSplitter5: TcxSplitter;
    cxGrid8: TcxGrid;
    cxGridDBTableView8: TcxGridDBTableView;
    cxGridDBColumn30: TcxGridDBColumn;
    cxGridDBColumn31: TcxGridDBColumn;
    cxGridDBColumn32: TcxGridDBColumn;
    cxGridDBColumn33: TcxGridDBColumn;
    cxGridDBColumn34: TcxGridDBColumn;
    cxGridLevel8: TcxGridLevel;
    cxPageControl6: TcxPageControl;
    cxTabSheet6: TcxTabSheet;
    cxGrid9: TcxGrid;
    cxGridDBTableView9: TcxGridDBTableView;
    cxGridDBColumn35: TcxGridDBColumn;
    cxGridDBColumn36: TcxGridDBColumn;
    cxGridDBColumn37: TcxGridDBColumn;
    cxGridDBColumn38: TcxGridDBColumn;
    cxGridLevel9: TcxGridLevel;
    cxSplitter6: TcxSplitter;
    cxGrid10: TcxGrid;
    cxGridDBTableView10: TcxGridDBTableView;
    cxGridDBColumn39: TcxGridDBColumn;
    cxGridDBColumn40: TcxGridDBColumn;
    cxGridDBColumn41: TcxGridDBColumn;
    cxGridDBColumn42: TcxGridDBColumn;
    cxGridDBColumn43: TcxGridDBColumn;
    cxGridLevel10: TcxGridLevel;
    cxPageControl7: TcxPageControl;
    cxTabSheet7: TcxTabSheet;
    cxGridDBTableView10Column1: TcxGridDBColumn;
    cxGrid11: TcxGrid;
    cxGridDBTableView11: TcxGridDBTableView;
    cxGridDBColumn44: TcxGridDBColumn;
    cxGridDBColumn45: TcxGridDBColumn;
    cxGridDBColumn46: TcxGridDBColumn;
    cxGridDBColumn47: TcxGridDBColumn;
    cxGridLevel11: TcxGridLevel;
    cxSplitter7: TcxSplitter;
    cxGrid12: TcxGrid;
    cxGridDBTableView12: TcxGridDBTableView;
    cxGridDBColumn48: TcxGridDBColumn;
    cxGridDBColumn49: TcxGridDBColumn;
    cxGridDBColumn51: TcxGridDBColumn;
    cxGridDBColumn52: TcxGridDBColumn;
    cxGridDBColumn53: TcxGridDBColumn;
    cxGridLevel12: TcxGridLevel;
    cxPageControl8: TcxPageControl;
    cxTabSheet8: TcxTabSheet;
    cxGrid13: TcxGrid;
    cxGridDBTableView13: TcxGridDBTableView;
    cxGridDBColumn50: TcxGridDBColumn;
    cxGridDBColumn54: TcxGridDBColumn;
    cxGridDBColumn55: TcxGridDBColumn;
    cxGridDBColumn56: TcxGridDBColumn;
    cxGridLevel13: TcxGridLevel;
    cxSplitter8: TcxSplitter;
    cxGrid14: TcxGrid;
    cxGridDBTableView14: TcxGridDBTableView;
    cxGridDBColumn57: TcxGridDBColumn;
    cxGridDBColumn59: TcxGridDBColumn;
    cxGridDBColumn60: TcxGridDBColumn;
    cxGridDBColumn61: TcxGridDBColumn;
    cxGridLevel14: TcxGridLevel;
    cxPageControl9: TcxPageControl;
    cxTabSheet9: TcxTabSheet;
    siLang1: TsiLang;
    ActionList1: TActionList;
    at_close: TAction;
    cxGridDBTableView14Column1: TcxGridDBColumn;
    g_lab_dDBTableView1Column5: TcxGridDBColumn;
    cxGridDBTableView2Column1: TcxGridDBColumn;
    cxGridDBTableView4Column4: TcxGridDBColumn;
    cxGridDBTableView8Column1: TcxGridDBColumn;
    cxGridDBTableView6Column1: TcxGridDBColumn;
    cxGridDBTableView10Column2: TcxGridDBColumn;
    cxGridDBTableView12Column1: TcxGridDBColumn;
    cxGridDBTableView14Column3: TcxGridDBColumn;
    b_printall: TcxButton;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton15: TcxButton;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    cxButton16: TcxButton;
    cxButton7: TcxButton;
    cxButton8: TcxButton;
    cxButton17: TcxButton;
    cxButton5: TcxButton;
    cxButton6: TcxButton;
    cxButton18: TcxButton;
    cxButton9: TcxButton;
    cxButton10: TcxButton;
    cxButton19: TcxButton;
    cxButton11: TcxButton;
    cxButton12: TcxButton;
    cxButton20: TcxButton;
    cxButton13: TcxButton;
    cxButton14: TcxButton;
    cxButton21: TcxButton;
    ts_pharmacy_or: TcxTabSheet;
    cxGrid15: TcxGrid;
    cxGridDBTableView15: TcxGridDBTableView;
    cxGridDBColumn62: TcxGridDBColumn;
    cxGridDBColumn63: TcxGridDBColumn;
    cxGridDBColumn64: TcxGridDBColumn;
    cxGridDBColumn65: TcxGridDBColumn;
    cxGridLevel15: TcxGridLevel;
    cxSplitter9: TcxSplitter;
    cxGrid16: TcxGrid;
    cxGridDBTableView16: TcxGridDBTableView;
    cxGridDBColumn66: TcxGridDBColumn;
    cxGridDBColumn67: TcxGridDBColumn;
    cxGridDBColumn68: TcxGridDBColumn;
    cxGridDBColumn69: TcxGridDBColumn;
    cxGridDBColumn70: TcxGridDBColumn;
    cxGridDBColumn71: TcxGridDBColumn;
    cxGridDBColumn72: TcxGridDBColumn;
    cxGridDBColumn73: TcxGridDBColumn;
    cxGridLevel16: TcxGridLevel;
    cxPageControl10: TcxPageControl;
    cxTabSheet12: TcxTabSheet;
    cxButton22: TcxButton;
    cxButton23: TcxButton;
    cxButton24: TcxButton;
    dbp_h: TppDBPipeline;
    prt: TppReport;
    dbp_d: TppDBPipeline;
    cds_h: TClientDataSet;
    ds_h: TDataSource;
    ds_d: TDataSource;
    cds_d: TClientDataSet;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppDBText1: TppDBText;
    ppLabel1: TppLabel;
    ppDBText2: TppDBText;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppDesigner1: TppDesigner;
    at_prt_lab: TAction;
    at_prt_all_lab: TAction;
    at_prt_xray: TAction;
    at_prt_all_xtray: TAction;
    at_prt_pharmacy: TAction;
    at_prt_all_pharmacy: TAction;
    at_prt_other: TAction;
    at_prt_all_other: TAction;
    at_prt_dental: TAction;
    at_prt_all_dental: TAction;
    at_prt_physics: TAction;
    at_prt_all_physics: TAction;
    at_prt_kidney: TAction;
    at_prt_all_kidney: TAction;
    at_prt_or_phamacy: TAction;
    at_prt_all_or_phamacy: TAction;
    at_prt_or: TAction;
    at_prt_or_all: TAction;
    hbe_code1: THisButtonEdit;
    e_fn_des1: TcxTextEdit;
    cb_fn_code1: TcxCheckBox;
    cb_fn_code2: TcxCheckBox;
    hbe_code2: THisButtonEdit;
    e_fn_des2: TcxTextEdit;
    g_lab_dDBTableView1Column6: TcxGridDBColumn;
    g_lab_dDBTableView1Column7: TcxGridDBColumn;
    cxGridDBTableView2Column2: TcxGridDBColumn;
    cxGridDBTableView2Column3: TcxGridDBColumn;
    de_start: TcxDateEdit;
    de_end: TcxDateEdit;
    cxButton25: TcxButton;
    at_prt_date_phamacy: TAction;
    at_pharmacy: TAction;
    cxButton26: TcxButton;
    cxTabSheet10: TcxTabSheet;
    cxButton27: TcxButton;
    cxButton28: TcxButton;
    cxButton30: TcxButton;
    cxButton29: TcxButton;
    b_72hours: TcxButton;
    at_72hours: TAction;
    r_medical_supply: TRadioButton;
    r_sodium: TRadioButton;
    r_all: TRadioButton;
    de_xstart: TcxDateEdit;
    de_xstop: TcxDateEdit;
    b_xprint: TcxButton;
    cb_xfin: TcxCheckBox;
    nbe_xcode: THisButtonEdit;
    nbe_xdes: TcxTextEdit;
    procedure pc_checkChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure at_closeExecute(Sender: TObject);
    procedure at_prt_labExecute(Sender: TObject);
    procedure at_prt_all_labExecute(Sender: TObject);
    procedure at_prt_xrayExecute(Sender: TObject);
    procedure at_prt_all_xtrayExecute(Sender: TObject);
    procedure at_prt_pharmacyExecute(Sender: TObject);
    procedure at_prt_all_pharmacyExecute(Sender: TObject);
    procedure at_prt_otherExecute(Sender: TObject);
    procedure at_prt_all_otherExecute(Sender: TObject);
    procedure at_prt_dentalExecute(Sender: TObject);
    procedure at_prt_all_dentalExecute(Sender: TObject);
    procedure at_prt_physicsExecute(Sender: TObject);
    procedure at_prt_all_physicsExecute(Sender: TObject);
    procedure at_prt_kidneyExecute(Sender: TObject);
    procedure at_prt_all_kidneyExecute(Sender: TObject);
    procedure at_prt_or_phamacyExecute(Sender: TObject);
    procedure at_prt_all_or_phamacyExecute(Sender: TObject);
    procedure at_prt_orExecute(Sender: TObject);
    procedure at_prt_or_allExecute(Sender: TObject);
    procedure cb_fn_code1PropertiesChange(Sender: TObject);
    procedure cb_fn_code2PropertiesChange(Sender: TObject);
    procedure at_prt_date_phamacyExecute(Sender: TObject);
    procedure at_pharmacyExecute(Sender: TObject);
    procedure cxButton27Click(Sender: TObject);
    procedure b_72hoursClick(Sender: TObject);
    procedure at_72hoursExecute(Sender: TObject);
    procedure b_xprintClick(Sender: TObject);
    procedure cb_xfinPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    CC: TCheckContent;
  end;

//function CheckContentExec(CheckContent: TCheckContent): boolean; stdcall;

function CheckContentExec(CheckContent: TCheckContent): boolean;

implementation

uses Checkdmunit, MainUnit, dmMasterUnit, dmPrintUnit;

{$R *.dfm}

function CheckContentExec(CheckContent: TCheckContent): boolean;
var
  FrmFinCheckMain: TFrmFinCheckMain;
begin
  //Application := CheckContent.MISC.App;
  dm_check := Tdm_check.Create(application);
  {with dm_check do
  begin
    cds_lab_h.RemoteServer := TCustomRemoteServer(CheckContent.MISC.RemoteServer);
  end;}
  FrmFinCheckMain := TFrmFinCheckMain.Create(application);
  with FrmFinCheckMain, CheckContent do
  begin
    try
      {with dm_check do
      begin
        cds_h.RemoteServer := TCustomRemoteServer(CheckContent.MISC.RemoteServer);
        cds_d.RemoteServer := TCustomRemoteServer(CheckContent.MISC.RemoteServer);
      end;}
      CC := CheckContent;
      //user := CheckContent.MISC.User;
      l_hn.Caption := StrPas(General.HN);
      l_lhn.Caption := StrPas(General.LocalHN);
      l_an.Caption := StrPas(General.AN);
      l_ptname.Caption := StrPas(General.PTNAME);
      l_vt_no.Caption := inttostr(CheckContent.vt_no);
      l_vt_date.Caption := FormatDateTime('dd/mm/yyyy', CheckContent.vt_date);

      {if CheckContent.MISC.LangDispatcher<>nil then
      begin
        siLang1.ActiveLanguage := CheckContent.MISC.LangDispatcher.ActiveLanguage;
      end;}
      //pc_check.ActivePageIndex := 1;
      //pc_check.ActivePageIndex := 0;
      pc_check.ActivePageIndex := 0;
      pc_checkChange(nil);
      ShowModal;
    finally
      dm_check.Free;
      FrmFinCheckMain.Free;
    end;
  end;
end;

{function CheckContentExec(CheckContent: TCheckContent): boolean; stdcall;
var
  FrmFinCheckMain: TFrmFinCheckMain;
begin
  Application := CheckContent.MISC.App;
  dm_check := Tdm_check.Create(Application);
  with dm_check do
  begin
    cds_lab_h.RemoteServer := TCustomRemoteServer(CheckContent.MISC.RemoteServer);
  end;
  FrmFinCheckMain := TFrmFinCheckMain.Create(Application);
  with FrmFinCheckMain, CheckContent do
  begin
    try
      with dm_check do
      begin
        cds_h.RemoteServer := TCustomRemoteServer(CheckContent.MISC.RemoteServer);
        cds_d.RemoteServer := TCustomRemoteServer(CheckContent.MISC.RemoteServer);
      end;
      CC := CheckContent;
      user := CheckContent.MISC.User;
      l_hn.Caption := StrPas(General.HN);
      l_lhn.Caption := StrPas(General.LocalHN);
      l_an.Caption := StrPas(General.AN);
      l_ptname.Caption := StrPas(General.PTNAME);
      l_vt_no.Caption := inttostr(CheckContent.vt_no);
      l_vt_date.Caption := FormatDateTime('dd/mm/yyyy', CheckContent.vt_date);
      if CheckContent.MISC.LangDispatcher<>nil then
      begin
        siLang1.ActiveLanguage := CheckContent.MISC.LangDispatcher.ActiveLanguage;
      end;
      //pc_check.ActivePageIndex := 1;
      pc_check.ActivePageIndex := 0;
      ShowModal;
    finally
      dm_check.Free;
      FrmFinCheckMain.Free;
    end;
  end;
end;
}

procedure TFrmFinCheckMain.pc_checkChange(Sender: TObject);
begin
  with dm_check do
  begin
    if pc_check.ActivePage = ts_lab then
    begin
      if not cds_lab_h.Active then
      begin
        cds_lab_h.CommandText :=
            'select a.pb_cmp_cd, a.lb_req_no, a.lb_req_date, b.pb_dep_des '+
            'from lbt_head a '+
            'left join pbm_depart b on(b.pb_dep_cd=a.pb_dep_cd and b.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and ')+
            'a.op_hn='+QtdStr(l_hn.Caption, ' and a.ip_an=')+QtdStr(trim(l_an.Caption), ' and ')+
//            'a.op_vt_no='+QtdStr(cc.vt_no, ' and ')+
//            'a.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and  ')+
//            'a.op_asgn_no='+QtdStr(cc.asgn_no, ' and ')+
//            'a.op_asgn_date='+QtdBDMY_WO_TIME(CC.asgn_date, ' and
            '((a.pb_rec_cd is null) or (a.pb_rec_cd<>''CANCEL''))';

        cds_lab_d.CommandText :=
          'select a.lb_req_type, a.lb_cd, b.lb_des, c.fn_desthi, a.lb_qty as qty, '+
          'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -a.lb_pri '+
            'ELSE a.lb_pri '+
            'END AS pri, '+
            'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -(a.lb_qty*a.lb_pri) '+
            'ELSE (a.lb_qty*a.lb_pri) '+
            'END AS sumpri '+
          'from lbt_detail a '+
          'left join lbm_code b on(b.lb_cd=a.lb_cd and a.lb_grp=b.lb_grp) '+
          'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
          'where a.pb_cmp_cd=:pb_cmp_cd and '+
          'a.lb_req_no=:lb_req_no and (a.pb_rec_cd<>''CANCEL'' or a.pb_rec_cd is null)';

        cds_lab_h.Data := cds_lab_h.DataRequest(VarArrayOf([cds_lab_h.CommandText, cds_lab_d.CommandText]));
        cds_lab_d.DataSetField := TDataSetField(cds_lab_h.Fields[cds_lab_h.FieldCount-1]);
      end;
    end;

    if pc_check.ActivePage = ts_xray then
    begin
      if not cds_xray_h.Active then
      begin
        cds_xray_h.CommandText :=
            'select a.pb_cmp_cd, a.xr_req_no, a.xr_req_date, b.pb_dep_des '+
            'from xrt_head a '+
            'left join pbm_depart b on(b.pb_dep_cd=a.pb_dep_cd and b.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and ')+
            //'a.op_hn='+QtdStr(l_hn.Caption, ' and ')+
            'a.op_hn='+QtdStr(l_hn.Caption, ' and a.ip_an=')+QtdStr(trim(l_an.Caption), ' and ')+
//            'a.op_vt_no='+QtdStr(cc.vt_no, ' and ')+
//            'a.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and  ')+
//            'a.op_asgn_no='+QtdStr(cc.asgn_no, ' and ')+
//            'a.op_asgn_date='+QtdBDMY_WO_TIME(CC.asgn_date, ' and
            '((a.pb_rec_cd is null) or (a.pb_rec_cd<>''CANCEL''))';

        cds_xray_d.CommandText :=
          'select a.xr_req_type, a.xr_cd, b.xr_des, c.fn_desthi, a.xr_qty as qty, '+
          'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -a.xr_pri '+
            'ELSE a.xr_pri '+
            'END AS pri, '+
            'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -(a.xr_qty*a.xr_pri) '+
            'ELSE (a.xr_qty*a.xr_pri) '+
            'END AS sumpri '+
          'from xrt_detail a '+
          'left join xrm_code b on(b.xr_cd=a.xr_cd and a.xr_grp=b.xr_grp) '+
          'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
          'where a.pb_cmp_cd=:pb_cmp_cd and '+
          'a.xr_req_no=:xr_req_no and a.pb_rec_cd<>''CANCEL'' ';
        cds_xray_h.Data := cds_lab_h.DataRequest(VarArrayOf([cds_xray_h.CommandText, cds_xray_d.CommandText]));
        cds_xray_d.DataSetField := TDataSetField(cds_xray_h.Fields[cds_xray_h.FieldCount-1]);
      end;
    end;
    if pc_check.ActivePage = ts_pharmacy then
    begin
      if not cds_ph_h.Active then
      begin
        if (trim(l_an.Caption)='') {or (trim(l_an.Caption[1])='O')} then
        begin
          cds_ph_h.CommandText :=
            'select a.pb_dep_cd, a.pb_cmp_cd, a.ph_doc_no, a.ph_doc_type, a.ph_doc_date, b.pb_dep_des '+
            'from pht_ohreq a '+
            'left join pbm_depart b on(b.pb_dep_cd=a.pb_dep_cd and b.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and ')+
            'a.op_hn='+QtdStr(l_hn.Caption, ' and ')+
            'a.op_vt_no='+QtdStr(cc.vt_no, ' and ')+
            'a.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and ')+
            'a.op_asgn_no='+QtdStr(cc.asgn_no, ' and ')+
            'a.op_asgn_date='+QtdBDMY_WO_TIME(CC.asgn_date, ' and ')+
            'a.pb_rec_cd=''PAY''';

          cds_ph_d.CommandText :=
            'select (case when (a.ph_doc_type=''PAYOPD'' or a.ph_doc_type=''PAYOPDDEP'') then ''จ่าย'' else ''คืน'' end) as ph_doc_type, a.ph_drug_cd, (case when (a.ph_doc_type=''PAYOPD'' or a.ph_doc_type=''PAYOPDDEP'') then ph_pay_qnty else ph_ret_qnty end) as ph_pay_qnty, '+
            '(case when (a.ph_doc_type=''PAYOPD'' or a.ph_doc_type=''PAYOPDDEP'') then ph_pay_qnty else -(ph_ret_qnty) end)*a.ph_pri as sumpri, '+
            'a.ph_pri, a.ph_unit_des, '+
            'case when ((b.pb_reimburse_cd <> '''') and (b.ph_type_cd like ''Z3%'')) then b.ph_tradname||'' [''||b.pb_reimburse_cd||'']'' else b.ph_tradname end ph_tradname, c.fn_desthi '+
            'from pht_odreq a '+
            'left join phm_drug b on(b.ph_drug_cd=a.ph_drug_cd) '+
            'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
            'where a.pb_cmp_cd=:pb_cmp_cd and a.PH_DOC_TYPE=:PH_DOC_TYPE and a.PB_DEP_CD=:PB_DEP_CD and '+
            'a.ph_doc_no=:ph_doc_no and '+
            'a.ph_doc_type=:ph_doc_type';

        end
        else
        begin
          cds_ph_h.CommandText :=
            'select a.pb_dep_cd, a.pb_cmp_cd, a.ph_doc_no, a.ph_doc_type, a.ph_doc_date, b.pb_dep_des '+
            'from pht_ihreq a '+
            'left join pbm_depart b on(b.pb_dep_cd=a.pb_dep_cd and b.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and ')+
            'a.ip_an='+QtdStr(l_an.Caption, ' and ')+
//            'a.pb_rec_cd<>''CANCEL''';
            'a.pb_rec_cd=''PAY''';

          cds_ph_d.CommandText :=
            'select (case when a.ph_doc_type=''PAYIPD'' then ''จ่าย'' else ''คืน'' end) as ph_doc_type, a.ph_drug_cd, (case when a.ph_doc_type=''PAYIPD'' then ph_pay_qnty else ph_ret_qnty end) as ph_pay_qnty, '+
            '(case when a.ph_doc_type=''PAYIPD'' then ph_pay_qnty else -(ph_ret_qnty) end)*a.ph_pri as sumpri, '+
            'a.ph_pri, a.ph_unit_des, '+
            'case when ((b.pb_reimburse_cd <> '''') and (b.ph_type_cd like ''Z3%'')) then b.ph_tradname||'' [''||b.pb_reimburse_cd||'']'' else b.ph_tradname end ph_tradname, c.fn_desthi '+
            'from pht_idreq a '+
            'left join phm_drug b on(b.ph_drug_cd=a.ph_drug_cd) '+
            'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
            'where a.pb_cmp_cd=:pb_cmp_cd and a.PH_DOC_TYPE=:PH_DOC_TYPE and a.PB_DEP_CD=:PB_DEP_CD and '+
            'a.ph_doc_no=:ph_doc_no and '+
            'a.ph_doc_type=:ph_doc_type ';

        end;
        cds_ph_h.Data := cds_lab_h.DataRequest(VarArrayOf([cds_ph_h.CommandText, cds_ph_d.CommandText]));
        cds_ph_d.DataSetField := TDataSetField(cds_ph_h.Fields[cds_ph_h.FieldCount-1]);
      end;
    end;

    if pc_check.ActivePage = ts_dental then
    begin
      if not cds_dental_h.Active then
      begin
        cds_dental_h.CommandText :=
            'select a.pb_cmp_cd, a.dt_req_no, a.dt_req_date, b.pb_dep_des '+
            'from dtt_head a '+
            'left join pbm_depart b on(b.pb_dep_cd=a.pb_dep_cd and b.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and ')+
            'a.op_hn='+QtdStr(l_hn.Caption, ' and a.ip_an=')+QtdStr(trim(l_an.Caption), ' and ')+
//            'a.op_vt_no='+QtdStr(cc.vt_no, ' and ')+
//            'a.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and  ')+
//            'a.op_asgn_no='+QtdStr(cc.asgn_no, ' and ')+
//            'a.op_asgn_date='+QtdBDMY_WO_TIME(CC.asgn_date, ' and
            '((a.pb_rec_cd is null) or (a.pb_rec_cd<>''CANCEL''))  ';

        cds_dental_d.CommandText :=
          'select b.dt_des, a.dt_cd ,c.fn_desthi, a.dt_qty as qty, '+
          'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -a.dt_pri '+
            'ELSE a.dt_pri '+
            'END AS pri, '+
            'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -(a.dt_qty*a.dt_pri) '+
            'ELSE (a.dt_qty*a.dt_pri) '+
            'END AS sumpri '+
          'from dtt_detail a '+
          'left join dtm_code b on(b.dt_cd=a.dt_cd and a.dt_grp=b.dt_grp) '+
          'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
          'where a.pb_cmp_cd=:pb_cmp_cd and '+
          'a.dt_req_no=:dt_req_no and a.pb_rec_cd<>''CANCEL'' ';
        cds_dental_h.Data := cds_lab_h.DataRequest(VarArrayOf([cds_dental_h.CommandText, cds_dental_d.CommandText]));
        cds_dental_d.DataSetField := TDataSetField(cds_dental_h.Fields[cds_dental_h.FieldCount-1]);
      end;
    end;

    if pc_check.ActivePage = ts_another then
    begin
      if not cds_sv_h.Active then
      begin
        cds_sv_h.CommandText :=
          'select a.pb_cmp_cd, a.sv_req_no, a.sv_req_date, b.pb_dep_des '+
          'from svt_head a '+
          'left join pbm_depart b on(b.pb_dep_cd=a.pb_dep_cd and b.pb_dep_cmp_cd=a.pb_cmp_cd) '+
          'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and ')+
          'a.op_hn='+QtdStr(l_hn.Caption, ' and a.ip_an=')+QtdStr(trim(l_an.Caption), ' and ')+
//          'a.op_vt_no='+QtdStr(cc.vt_no, ' and ')+
//          'a.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and  ')+
//          'a.op_asgn_no='+QtdStr(cc.asgn_no, ' and ')+
//          'a.op_asgn_date='+QtdBDMY_WO_TIME(CC.asgn_date, ' and ((a.pb_rec_cd is null) or (a.pb_rec_cd<>''CANCEL''))  ');     แก้เพราะต้องส่งประกันก่อน
          ' ((a.pb_rec_cd is null) or (a.pb_rec_cd<>''CANCEL''))  ';

        cds_sv_d.CommandText :=
          'select b.sv_des, a.sv_cd, c.fn_desthi, a.sv_qty as qty, '+
          'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -a.sv_pri '+
            'ELSE a.sv_pri '+
            'END AS pri, '+
            'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -(a.sv_qty*a.sv_pri) '+
            'ELSE (a.sv_qty*a.sv_pri) '+
            'END AS sumpri '+
          'from svt_detail a '+
          'left join svm_code b on(b.sv_cd=a.sv_cd and b.sv_grp_cd=a.sv_grp_cd) '+
          'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
          'where a.pb_cmp_cd=:pb_cmp_cd and '+
          'a.sv_req_no=:sv_req_no and a.pb_rec_cd<>''CANCEL'' ';
        cds_sv_h.Data := cds_lab_h.DataRequest(VarArrayOf([cds_sv_h.CommandText, cds_sv_d.CommandText]));
        cds_sv_d.DataSetField := TDataSetField(cds_sv_h.Fields[cds_sv_h.FieldCount-1]);
      end;
    end;

    if pc_check.ActivePage = ts_operate then
    begin
      if not cds_or_h.Active then
      begin
        cds_or_h.CommandText :=
          'select a.pb_cmp_cd, a.or_req_no, a.or_req_date, b.pb_dep_des '+
          'from ort_head a '+
          'left join pbm_depart b on(b.pb_dep_cd=a.pb_dep_cd and b.pb_dep_cmp_cd=a.pb_cmp_cd) '+
          'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and ')+
          'a.op_hn='+QtdStr(l_hn.Caption, ' and a.ip_an=')+QtdStr(trim(l_an.Caption), ' and ')+
//          'a.op_vt_no='+QtdStr(cc.vt_no, ' and ')+ ตอนแรกไม่มี
//          'a.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and  ')+
//          'a.op_asgn_no='+QtdStr(cc.asgn_no, ' and ')+
//          'a.op_asgn_date='+QtdBDMY_WO_TIME(CC.asgn_date, ' and
          '((a.pb_rec_cd is null) or (a.pb_rec_cd<>''CANCEL'')) ';

        cds_or_d.CommandText :=
          'select b.or_des, a.or_cd, c.fn_desthi, a.or_qty as qty, '+
          'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -a.or_pri '+
            'ELSE a.or_pri '+
            'END AS pri, '+
            'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -(a.or_qty*a.or_pri) '+
            'ELSE (a.or_qty*a.or_pri) '+
            'END AS sumpri '+
          'from ort_detail a '+
          'left join orm_code b on(b.or_cd=a.or_cd) '+
          'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
          'where a.pb_cmp_cd=:pb_cmp_cd and '+
          'a.or_req_no=:or_req_no and a.pb_rec_cd<>''CANCEL'' ';
        cds_or_h.Data := cds_lab_h.DataRequest(VarArrayOf([cds_or_h.CommandText, cds_or_d.CommandText]));
        cds_or_d.DataSetField := TDataSetField(cds_or_h.Fields[cds_or_h.FieldCount-1]);
      end;
    end;

    if pc_check.ActivePage = ts_physics then
    begin
      if not cds_py_h.Active then
      begin
        cds_py_h.CommandText :=
            'select a.pb_cmp_cd, a.py_req_no, a.py_req_date, b.pb_dep_des '+
            'from pyt_head a '+
            'left join pbm_depart b on(b.pb_dep_cd=a.pb_dep_cd and b.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and ')+
            'a.op_hn='+QtdStr(l_hn.Caption, ' and a.ip_an=')+QtdStr(trim(l_an.Caption), ' and ')+
//            'a.op_vt_no='+QtdStr(cc.vt_no, ' and ')+
//            'a.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and  ')+
//            'a.op_asgn_no='+QtdStr(cc.asgn_no, ' and ')+
//            'a.op_asgn_date='+QtdBDMY_WO_TIME(CC.asgn_date, ' and
            '((a.pb_rec_cd is null) or (a.pb_rec_cd<>''CANCEL''))  ';

        cds_py_d.CommandText :=
          'select a.py_cd, b.py_des, c.fn_desthi, '+
          //a.py_pri as pri, '+
          'a.py_qty as qty, '+
          'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -a.py_pri '+
            'ELSE a.py_pri '+
            'END AS pri, '+
            'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -(a.py_qty*a.py_pri) '+
            'ELSE (a.py_qty*a.py_pri) '+
            'END AS sumpri '+
          //'a.py_qty as qty, (a.py_qty*a.py_pri) as sumpri '+
          'from pyt_detail a '+
          'left join pym_code b on(b.py_cd=a.py_cd and a.py_grp=b.py_grp) '+
          'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
          'where a.pb_cmp_cd=:pb_cmp_cd and '+
          'a.py_req_no=:py_req_no ';
        cds_py_h.Data := cds_lab_h.DataRequest(VarArrayOf([cds_py_h.CommandText, cds_py_d.CommandText]));
        cds_py_d.DataSetField := TDataSetField(cds_py_h.Fields[cds_py_h.FieldCount-1]);
      end;
    end;

    if pc_check.ActivePage = ts_kidney then
    begin
      if not cds_ky_h.Active then
      begin
        cds_ky_h.CommandText :=
            'select a.pb_cmp_cd, a.ky_req_no, a.ky_req_date, b.pb_dep_des '+
            'from kyt_head a '+
            'left join pbm_depart b on(b.pb_dep_cd=a.pb_dep_cd and b.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and ')+
            'a.op_hn='+QtdStr(l_hn.Caption, ' and a.ip_an=')+QtdStr(trim(l_an.Caption), ' and ')+
//            'a.op_vt_no='+QtdStr(cc.vt_no, ' and ')+
//            'a.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and  ')+
//            'a.op_asgn_no='+QtdStr(cc.asgn_no, ' and ')+
//            'a.op_asgn_date='+QtdBDMY_WO_TIME(CC.asgn_date, ' and
            '((a.pb_rec_cd is null) or (COALESCE(a.pb_rec_cd, '''')<>''CANCEL''))  ';
        cds_ky_d.CommandText :=
            'select a.ky_cd, b.ky_des, a.fn_cd, a.ky_cd, c.fn_desthi, '+
            //'a.ky_pri as pri, a.ky_qty as qty, '+
            'a.ky_qty as qty, '+
            'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -a.Ky_pri '+
            'ELSE a.Ky_pri '+
            'END AS pri, '+
            'CASE WHEN coalesce(a.pb_rec_cd, '''')=''CANCEL'' '+
            'then -(a.Ky_qty*a.ky_pri) '+
            'ELSE (a.Ky_qty*a.ky_pri) '+
            'END AS sumpri '+
            //'(a.ky_qty*a.ky_pri) as sumpri '+
            'from kyt_detail a '+
            'left join kym_code b on(b.ky_cd=a.ky_cd and a.ky_grp=b.ky_grp) '+
            'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
            'where a.pb_cmp_cd=:pb_cmp_cd and '+
            //'a.ky_req_no=:ky_req_no and a.pb_rec_cd<>''CANCEL'' ';
            'a.ky_req_no=:ky_req_no and COALESCE(a.pb_rec_cd, '''')<>''CANCEL'' ';
        cds_ky_h.Data := cds_lab_h.DataRequest(VarArrayOf([cds_ky_h.CommandText, cds_ky_d.CommandText]));
        cds_ky_d.DataSetField := TDataSetField(cds_ky_h.Fields[cds_ky_h.FieldCount-1]);
      end;
    end;

    if pc_check.ActivePage = ts_pharmacy_or then
    begin
      if not cds_ph_orh.Active then
      begin
        cds_ph_orh.CommandText :=
          'select a.pb_cmp_cd, a.ph_doc_no, a.ph_doc_type, a.ph_doc_date, b.pb_dep_des '+
          'from pht_othhreq a '+
          'left join pbm_depart b on(b.pb_dep_cd=a.pb_dep_cd and b.pb_dep_cmp_cd=a.pb_cmp_cd) '+
          'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and ')+
          'a.op_hn='+QtdStr(l_hn.Caption, ' and a.ip_an=')+QtdStr(trim(l_an.Caption), ' and ')+
          'a.op_vt_no='+QtdStr(cc.vt_no, ' and ')+
          'a.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' ')+
          CC.Assign+' and (a.pb_rec_cd<>'''' or a.pb_rec_cd<>''CANCEL'')';

        cds_ph_ord.CommandText :=
          'select (case when a.ph_doc_type=''PAYOR'' then ''จ่าย'' else ''คืน'' end) as ph_doc_type, '+
          'a.ph_drug_cd, (case when a.ph_doc_type=''PAYOR'' then ph_pay_qnty else ph_ret_qnty end) as ph_pay_qnty, '+
          '(case when a.ph_doc_type=''PAYOR'' then ph_pay_qnty else ph_ret_qnty end)*a.ph_pri as sumpri, '+
          'a.ph_pri, a.ph_unit_des, '+
          'case when ((b.pb_reimburse_cd <> '''') and (b.ph_type_cd like ''Z3%'')) then b.ph_tradname||'' [''||b.pb_reimburse_cd||'']'' else b.ph_tradname end ph_tradname, c.fn_desthi, a.pb_now '+
          'from pht_othdreq a '+
          'left join phm_drug b on(b.ph_drug_cd=a.ph_drug_cd) '+
          'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
          'where a.pb_cmp_cd=:pb_cmp_cd and '+
          'a.ph_doc_no=:ph_doc_no and '+
          'a.ph_doc_type=:ph_doc_type ';
      end;
      cds_ph_orh.Data := cds_lab_h.DataRequest(VarArrayOf([cds_ph_orh.CommandText, cds_ph_ord.CommandText]));
      cds_ph_ord.DataSetField := TDataSetField(cds_ph_orh.Fields[cds_ph_orh.FieldCount-1]);
    end;
  end;
end;

procedure TFrmFinCheckMain.FormShow(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TFrmFinCheckMain.at_72hoursExecute(Sender: TObject);
var
  cmd: string;
begin
  if trim(l_an.Caption)<>'' then
  begin
    cmd := 'SELECT datetime(ip_adm_date, ip_adm_time) AS admit_datetime, ADD_HOURS(datetime(ip_adm_date, ip_adm_time), 72) AS hours72 '+
           'FROM ipt_visit WHERE ip_cmp_cd='''+user.pb_cmp_cd+''' AND Ip_AN='''+l_an.Caption+'''';
    try
      cds_h.Close;
      cds_h.CommandText := cmd;
      cds_h.Open;
      de_start.Date := cds_h.FieldByName('admit_datetime').AsDateTime;
      de_end.Date := cds_h.FieldByName('hours72').AsDateTime;
    finally
      cds_h.Close;
    end;
  end;
end;

procedure TFrmFinCheckMain.at_closeExecute(Sender: TObject);
begin
  close;
end;

procedure TFrmFinCheckMain.at_prt_labExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ LAB'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ LAB'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 :=
      'select f.lb_req_date as date, a.lb_req_no as no, a.lb_cd as cd, '+
      'b.lb_des as deseng, c.fn_desthi as desthai, a.lb_qty as qty, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.lb_pri else a.lb_pri end as pri, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.lb_qty*a.lb_pri) else (a.lb_qty*a.lb_pri) end as sumpri '+
      //'a.lb_qty as qty, (a.lb_pri*a.lb_qty) as sumpri '+
      'from lbt_detail a '+
      'left join lbt_head f on(f.lb_req_no=a.lb_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join lbm_code b on(b.lb_cd=a.lb_cd and b.lb_grp=a.lb_grp) '+
      'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
      'a.lb_req_no='''+dm_check.cds_lab_h.FieldByName('lb_req_no').AsString+''' order by a.lb_req_no, f.lb_req_type';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_prt_all_labExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ LAB'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ LAB'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 :=
    'select f.lb_req_date as date, a.lb_req_no as no, a.lb_cd as cd, '+
    'b.lb_des as deseng, c.fn_desthi as desthai, '+
    'a.lb_qty as qty, '+
    'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.lb_pri else a.lb_pri end as pri, '+
    'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.lb_qty*a.lb_pri) else (a.lb_qty*a.lb_pri) end as sumpri '+
    'from lbt_detail a '+
    'left join lbt_head f on(f.lb_req_no=a.lb_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
    'left join lbm_code b on(b.lb_cd=a.lb_cd and a.lb_grp=b.lb_grp) '+
    'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
    'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+
    'f.op_hn='''+trim(l_hn.Caption)+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+
    QtdStr(cc.vt_no, ' and f.ip_an='''+trim(l_an.Caption)+''' and f.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and f.op_asgn_no=')+
    QtdStr(cc.asgn_no, '  and a.pb_rec_cd<>''CANCEL''  ' )+
    ' order by f.lb_req_date, a.lb_req_no, f.lb_req_type';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_prt_xrayExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ X-RAY'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ X-RAY'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 :=
      'select a.xr_req_no as no, f.xr_req_date as date, a.xr_cd as cd, b.xr_des as deseng, '+
      'c.fn_desthi as desthai, '+
      'a.xr_qty as qty, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.xr_pri else a.xr_pri end as pri, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.xr_qty*a.xr_pri) else (a.xr_qty*a.xr_pri) end as sumpri '+
      'from xrt_detail a '+
      'left join xrt_head f on(f.xr_req_no=a.xr_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join xrm_code b on(b.xr_cd=a.xr_cd and b.xr_grp=a.xr_grp) '+
      'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
      'a.xr_req_no='''+dm_check.cds_xray_h.FieldByName('xr_req_no').AsString+''' order by a.xr_req_no, f.xr_req_date';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.b_72hoursClick(Sender: TObject);
var
  cmd: string;
begin
  if trim(l_an.Caption)<>'' then
  begin
    cmd := 'SELECT datetime(ip_adm_date, ip_adm_time) AS admit_datetime, ADD_HOURS(datetime(ip_adm_date, ip_adm_time), 72) AS hours72 '+
           'FROM ipt_visit WHERE ip_cmp_cd='''+user.pb_cmp_cd+''' AND Ip_AN='''+l_an.Caption+'''';
    try
      cds_h.Close;
      cds_h.CommandText := cmd;
      cds_h.Open;
      de_start.Date := cds_h.FieldByName('admit_datetime').AsDateTime;
      de_end.Date := cds_h.FieldByName('hours72').AsDateTime;
    finally
      cds_h.Close;
    end;
  end;


  //'SELECT datetime(ip_adm_date, ip_adm_time) AS admit_datetime, ADD_HOURS(datetime(ip_adm_date, ip_adm_time), 72) AS hours72 FROM ipt_visit WHERE ip_cmp_cd='1' AND  Ip_AN='2023001803''
end;

procedure TFrmFinCheckMain.b_xprintClick(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(de_xstart.Text) = '' then
  begin
    ShowMessage('ต้องวันที่ก่อน');
    exit;
  end;

  if trim(de_xstop.Text) = '' then
  begin
    ShowMessage('ต้องวันที่ก่อน');
    exit;
  end;

  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ X-RAY'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ X-RAY'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 :=
      'select a.xr_req_no as no, f.xr_req_date as date, a.xr_cd as cd, b.xr_des as deseng, '+
      'c.fn_desthi as desthai, '+
      'a.xr_qty as qty, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.xr_pri else a.xr_pri end as pri, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.xr_qty*a.xr_pri) else (a.xr_qty*a.xr_pri) end as sumpri '+
      'from xrt_detail a '+
      'left join xrt_head f on(f.xr_req_no=a.xr_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join xrm_code b on(b.xr_cd=a.xr_cd and a.xr_grp=b.xr_grp) '+
      'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
      'f.op_hn='''+trim(l_hn.Caption)+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+
      //QtdStr(cc.vt_no, ' and f.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and f.op_asgn_no=')+
      QtdStr(cc.vt_no, ' and f.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and f.op_asgn_no=')+
      QtdStr(cc.asgn_no, '  and a.pb_rec_cd<>''CANCEL'' and f.xr_req_date between ' )+
      QtdBDMY_WO_TIME(de_xstart.Date, ' and ')+QtdBDMY_WO_TIME(de_xstop.Date, ' ')+
      ' order by f.xr_req_date, a.xr_req_no';
  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_prt_all_xtrayExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ X-RAY'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ X-RAY'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

//  s2 :=
//      'select a.xr_req_no as no, f.xr_req_date as date, a.xr_cd as cd, b.xr_des as deseng, '+
//      'c.fn_desthi as desthai, '+
//      'a.xr_qty as qty, '+
//      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.xr_pri else a.xr_pri end as pri, '+
//      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.xr_qty*a.xr_pri) else (a.xr_qty*a.xr_pri) end as sumpri '+
//      'from xrt_detail a '+
//      'left join xrt_head f on(f.xr_req_no=a.xr_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
//      'left join xrm_code b on(b.xr_cd=a.xr_cd and a.xr_grp=b.xr_grp) '+
//      'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
//      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
//      'f.op_hn='''+trim(l_hn.Caption)+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+
//      QtdStr(cc.vt_no, ' and f.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and f.op_asgn_no=')+
//      QtdStr(cc.asgn_no, '  and a.pb_rec_cd<>''CANCEL'' ' )+
//      ' order by f.xr_req_date, a.xr_req_no';
    s2 :=
      'select a.xr_req_no as no, f.xr_req_date as date, a.xr_cd as cd, b.xr_des as deseng, '+
      'c.fn_desthi as desthai, '+
      'a.xr_qty as qty, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.xr_pri else a.xr_pri end as pri, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.xr_qty*a.xr_pri) else (a.xr_qty*a.xr_pri) end as sumpri '+
      'from xrt_detail a '+
      'left join xrt_head f on(f.xr_req_no=a.xr_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join xrm_code b on(b.xr_cd=a.xr_cd and a.xr_grp=b.xr_grp) '+
      'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
      'f.op_hn='''+trim(l_hn.Caption)+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+
      QtdStr(cc.vt_no, ' and f.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and f.op_asgn_no=')+
      QtdStr(cc.asgn_no, '  and a.pb_rec_cd<>''CANCEL'' ' );

    if cb_xfin.Checked then
    begin
       if trim(nbe_xcode.Text)<>'' then
       begin
         s2 := s2+' and c.fn_cd='+QtdStr(nbe_xcode.Text, ' ');
       end;
    end;
    s2 := s2+' order by f.xr_req_date, a.xr_req_no';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_prt_pharmacyExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
  P: string;
begin
  if trim(l_an.Caption)='' then
  begin
    ip_an := '.';
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+ip_an+''' as ip_an '+
      'from opm_pt '+
      'where op_hn='''+l_hn.Caption+''' ';

    if dm_check.cds_ph_h.FieldByName('ph_doc_type').AsString='PAYOPD' then
      p := 'PAYOPD'
    else
      p := 'RETOPD';
      

    s2 :=
      'select (case when (a.ph_doc_type=''PAYOPD'' or a.ph_doc_type=''PAYOPDDEP'') then ''จ่าย'' else ''คืน'' end)as ph_doc_type,'+
      'f.ph_doc_date, a.ph_doc_no, a.ph_drug_cd, (case when (a.ph_doc_type=''PAYOPD'' or a.ph_doc_type=''PAYOPDDEP'') then ph_pay_qnty else ph_ret_qnty end) as ph_pay_qnty, '+
      '(case when (a.ph_doc_type=''PAYOPD'' or a.ph_doc_type=''PAYOPDDEP'') then ph_pay_qnty else -(ph_ret_qnty) end)*a.ph_pri as sumpri, '+
      'a.ph_pri, a.ph_unit_des, '+
      'case when ((b.pb_reimburse_cd <> '''') and (b.ph_type_cd like ''Z3%'')) then b.ph_tradname||'' [''||b.pb_reimburse_cd||'']'' else b.ph_tradname end ph_tradname, c.fn_desthi '+
      'from pht_odreq a '+
      'left join pht_ohreq f on(f.ph_doc_no=a.ph_doc_no and a.PH_DOC_TYPE=f.PH_DOC_TYPE and a.PB_DEP_CD=f.PB_DEP_CD) '+
      'left join phm_drug b on(b.ph_drug_cd=a.ph_drug_cd) '+
      'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.PH_DOC_TYPE='''+dm_check.cds_ph_h.FieldByName('ph_doc_type').AsString+''' and '+
      'a.ph_doc_no='''+dm_check.cds_ph_h.FieldByName('ph_doc_no').AsString+''' order by a.ph_doc_no, f.ph_doc_date';

  end
  else
  begin
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+l_an.Caption+''' as ip_an '+
      'from ipt_visit '+
      'where ip_an='''+l_an.Caption+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
    if dm_check.cds_ph_h.FieldByName('ph_doc_type').AsString='PAYIPD' then
      p := 'PAYIPD'
    else
      p := 'RETIPD';

    s2 :=
      'select (case when a.ph_doc_type=''PAYIPD'' then ''จ่าย'' else ''คืน'' end)as ph_doc_type,  f.ph_doc_date, a.ph_doc_no, a.ph_drug_cd, (case when a.ph_doc_type=''PAYIPD'' then ph_pay_qnty else ph_ret_qnty end) as ph_pay_qnty, '+
      '(case when a.ph_doc_type=''PAYIPD'' then ph_pay_qnty else -(ph_ret_qnty) end)*a.ph_pri as sumpri, '+
      'a.ph_pri, a.ph_unit_des, '+
      'case when ((b.pb_reimburse_cd <> '''') and (b.ph_type_cd like ''Z3%'')) then b.ph_tradname||'' [''||b.pb_reimburse_cd||'']'' else b.ph_tradname end ph_tradname, c.fn_desthi '+
      'from pht_idreq a '+
      'left join pht_ihreq f on(f.ph_doc_no=a.ph_doc_no and a.PH_DOC_TYPE=f.PH_DOC_TYPE and a.PB_DEP_CD=f.PB_DEP_CD) '+
      'left join phm_drug b on(b.ph_drug_cd=a.ph_drug_cd) '+
      'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.PH_DOC_TYPE='''+P+''' and '+
      'a.ph_doc_no='''+dm_check.cds_ph_h.FieldByName('ph_doc_no').AsString+''' order by a.ph_doc_no, f.ph_doc_date';
  end;

  if FileExists(path+F_REPORT_PATH+'req_pharmacy.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_pharmacy.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_pharmacy.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;


procedure TFrmFinCheckMain.at_prt_all_pharmacyExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
    ip_an := '.';
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+ip_an+''' as ip_an '+
      'from opm_pt '+
      'where op_hn='''+l_hn.Caption+''' ';
    s2 := 'select * from rep_pharmacy1_fncd where req_CMP_CD='''+user.pb_cmp_cd+''' '
       +'and OP_HN='''+l_hn.Caption+''' and op_vt_date='
       +QtdBDMY_WO(CC.vt_date, ' and op_vt_no=')
       +QtdStr(cc.vt_no, ' and op_asgn_date=')+
       QtdBDMY_WO(CC.asgn_date, ' and op_asgn_no=')+QtdStr(CC.asgn_no, '');

//    s2:='select a.OP_HN,d.pb_pfx_des||''   ''||d.op_name||''  ''||d.op_sname as PTfullname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2 '
//       +',case when (a.ph_doc_type=''PAYOPD'' or a.ph_doc_type=''PAYOPDDEP'') then ''จ่าย''  else ''คืน'' end as DES,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi'
//       +',sum(case when (a.ph_doc_type=''PAYOPD'' or a.ph_doc_type=''PAYOPDDEP'')  then (b.ph_pay_qnty*b.ph_pri) else 0 end)'
//       +'-sum(case when (a.PH_DOC_TYPE=''RETOPD'' or a.ph_doc_type=''RETOPDDEP'')  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri '
//       +',sum(case when (a.ph_doc_type=''PAYOPD'' or a.ph_doc_type=''PAYOPDDEP'')  then (b.ph_pay_qnty) else 0 end)'
//       +'-sum(case when (a.PH_DOC_TYPE=''RETOPD'' or a.ph_doc_type=''RETOPDDEP'')  then (b.ph_RET_qnty) else 0 end) qnty '
//       +' ,b.ph_pri,b.ph_drug_cd,case when ((f.pb_reimburse_cd <> '''') and (f.ph_type_cd like ''Z3%'')) then f.ph_tradname||'' [''||f.pb_reimburse_cd||'']'' else f.ph_tradname end ph_tradname, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no '
//       +' from (pht_ohreq a left join opm_pt d on a.OP_HN=d.OP_HN) left join fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD '
//       +' ,(pht_odreq b left join fnm_code c on b.fn_cd=c.fn_cd)left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd  '
//       +' where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO   '
//       +' and a.req_CMP_CD='''+user.pb_cmp_cd+''' and ((a.PH_DOC_TYPE=''PAYOPD'')or(a.PH_DOC_TYPE=''RETOPD''))  and '
//       +' a.OP_HN='''+l_hn.Caption+''' and a.op_vt_date='
//       +QtdBDMY_WO_TIME(CC.vt_date, ' and a.op_vt_no=')
//       +QtdStr(cc.vt_no, ' ');
    if cb_fn_code1.Checked then
    begin
       if trim(hbe_code1.Text)<>'' then
       begin
         s2 := s2+' and fn_cd='+QtdStr(hbe_code1.Text, ' ');
       end;
    end;

    s2 := s2+'  order by ph_doc_datetime';

    //S2 := S2+' GROUP BY a.OP_HN,d.pb_pfx_des,d.op_name,d.op_sname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi,b.ph_pri ,b.ph_drug_cd,f.ph_tradname,f.pb_reimburse_cd, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no, f.ph_type_cd '
    //         +' order by a.ph_doc_no, a.ph_doc_date, b.fn_cd, a.OP_HN,a.PH_DOC_TYPE, b.ph_drug_cd ';

  end
  else
  begin
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+l_an.Caption+''' as ip_an '+
      'from ipt_visit '+
      'where ip_an='''+l_an.Caption+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
    s2 := 'select * from rep_pharmacy1_fncd_ipd where req_CMP_CD='''+user.pb_cmp_cd+''' and ip_an='''+l_an.Caption+''' ';
//    s2:='select a.IP_AN,a.OP_HN,d.pb_pfx_des||''   ''||d.op_name||''  ''||d.op_sname as PTfullname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2 '
//       +',case when a.PH_DOC_TYPE=''PAYIPD'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETIPD'' then ''คืน'' end as DES,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi'
//       +',sum(case when a.PH_DOC_TYPE=''PAYIPD''  then (b.ph_pay_qnty*b.ph_pri) else 0 end)'
//       +'-sum(case when a.PH_DOC_TYPE=''RETIPD''  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri '
//       +',sum(case when a.PH_DOC_TYPE=''PAYIPD''  then (b.ph_pay_qnty) else 0 end)'
//       +'-sum(case when a.PH_DOC_TYPE=''RETIPD''  then (b.ph_RET_qnty) else 0 end) qnty '
//       +' ,b.ph_pri,b.ph_drug_cd,case when ((f.pb_reimburse_cd <> '''') and (f.ph_type_cd like ''Z3%'')) then f.ph_tradname||'' [''||f.pb_reimburse_cd||'']'' else f.ph_tradname end ph_tradname, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no '
//       +' from (pht_ihreq a left join opm_pt d on a.OP_HN=d.OP_HN) left join fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD '
//       +' ,(pht_idreq b left join fnm_code c on b.fn_cd=c.fn_cd)left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd  '
//       +' where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO   '
//       +' and a.req_CMP_CD='''+user.pb_cmp_cd+''' and ((a.PH_DOC_TYPE=''PAYIPD'')or(a.PH_DOC_TYPE=''RETIPD''))  and a.Ip_AN='''+l_an.Caption+'''  ';
    if r_all.Checked then
    begin
      if cb_fn_code1.Checked then
      begin
         if trim(hbe_code1.Text)<>'' then
         begin
           s2 := s2+' and fn_cd='+QtdStr(hbe_code1.Text, ' ');
         end;
      end;
    end;
    if r_medical_supply.Checked then
    begin
      s2 := s2+' and fn_cd in (''110201'', ''110202'', ''110203'') ';
    end;
    if r_sodium.Checked then
    begin
      s2 := s2+' and fn_cd in (''110105'') ';
    end;
    s2 := s2+ ' order by ph_doc_datetime';

    // := S2+' GROUP BY a.IP_AN,a.OP_HN,d.pb_pfx_des,d.op_name,d.op_sname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi,b.ph_pri ,b.ph_drug_cd,f.ph_tradname,f.pb_reimburse_cd, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no,f.ph_type_cd '
    //       +' order by a.ph_doc_date, a.ph_doc_no, b.fn_cd, a.IP_AN,a.OP_HN,a.PH_DOC_TYPE,b.ph_drug_cd ';
  end;

  {if FileExists(path+F_REPORT_PATH+'req_pharmacy.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_pharmacy.rtm');
    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_pharmacy.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;}                                               // ReportIpd10
  if FileExists(path+F_REPORT_PATH+'req_pharmacy.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_pharmacy.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_pharmacy.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_prt_otherExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการอื่นๆ'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการอื่นๆ'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 := 'select b.sv_des as deseng, a.sv_req_no as no, f.sv_req_date as date, '+
      'a.sv_cd as cd, c.fn_desthi as desthai, '+
      'a.sv_qty as qty, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.sv_pri else a.sv_pri end as pri, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.sv_qty*a.sv_pri) else (a.sv_qty*a.sv_pri) end as sumpri '+
      'from svt_detail a '+
      'left join svt_head f on(f.sv_req_no=a.sv_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join svm_code b on(b.sv_cd=a.sv_cd and b.sv_grp_cd=a.sv_grp_cd) '+
      'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
      'a.sv_req_no='''+dm_check.cds_sv_h.FieldByName('sv_req_no').AsString+''' order by a.sv_req_no, f.sv_req_date';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_prt_all_otherExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการอื่นๆ'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการอื่นๆ'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 := 'select b.sv_des as deseng, a.sv_req_no as no, f.sv_req_date as date, '+
      'a.sv_cd as cd, c.fn_desthi as desthai, '+
      'a.sv_qty as qty, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.sv_pri else a.sv_pri end as pri, '+
      'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.sv_qty*a.sv_pri) else (a.sv_qty*a.sv_pri) end as sumpri '+
      'from svt_detail a '+
      'left join svt_head f on(f.sv_req_no=a.sv_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
      'left join svm_code b on(b.sv_cd=a.sv_cd and b.sv_grp_cd=a.sv_grp_cd) '+
      'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
      'f.op_hn='''+l_hn.Caption+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+
      QtdStr(cc.vt_no, ' and f.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and f.op_asgn_no=')+
      QtdStr(cc.asgn_no, ' and f.ip_an='''+trim(l_an.Caption)+''' and a.pb_rec_cd<>''CANCEL'' ' )+
      ' order by f.sv_req_date, a.sv_req_no';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_prt_date_phamacyExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin

  if trim(de_start.Text) = '' then
  begin
    ShowMessage('ต้องวันที่ก่อน');
    exit;
  end;

  if trim(de_end.Text) = '' then
  begin
    ShowMessage('ต้องวันที่ก่อน');
    exit;
  end;

  if trim(l_an.Caption)='' then
  begin
    ip_an := '.';
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+ip_an+''' as ip_an '+
      'from opm_pt '+
      'where op_hn='''+l_hn.Caption+''' ';
    s2:='select a.ph_doc_datetime, a.OP_HN,d.pb_pfx_des||''   ''||d.op_name||''  ''||d.op_sname as PTfullname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2 '
       +',case when a.PH_DOC_TYPE=''PAYOPD'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETOPD'' then ''คืน'' end as DES,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi'
       +',sum(case when a.PH_DOC_TYPE=''PAYOPD''  then (b.ph_pay_qnty*b.ph_pri) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOPD''  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri '
       +',sum(case when a.PH_DOC_TYPE=''PAYOPD''  then (b.ph_pay_qnty) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOPD''  then (b.ph_RET_qnty) else 0 end) qnty '
       +' ,b.ph_pri,b.ph_drug_cd,case when ((f.pb_reimburse_cd <> '''') and (f.ph_type_cd like ''Z3%'')) then f.ph_tradname||'' [''||f.pb_reimburse_cd||'']'' else f.ph_tradname end ph_tradname, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no '
       +' from (v_pht_ohreq a left join opm_pt d on a.OP_HN=d.OP_HN) left join fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD '
       +' ,(pht_odreq b left join fnm_code c on b.fn_cd=c.fn_cd)left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd  '
       +' where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO   '
       +' and a.req_CMP_CD='''+user.pb_cmp_cd+''' and ((a.PH_DOC_TYPE=''PAYOPD'')or(a.PH_DOC_TYPE=''RETOPD''))  and '
       +' a.OP_HN='''+l_hn.Caption+''' and a.op_vt_date='
       +QtdBDMY_WO_TIME(CC.vt_date, ' and a.op_vt_no=')
       +QtdStr(cc.vt_no, ' and (a.ph_doc_date between ')
       +QtdBDMY_WO_TIME(de_start.Date, ' and ')
       +QtdBDMY_WO_TIME(de_end.Date, ')');
    if cb_fn_code1.Checked then
    begin
       if trim(hbe_code1.Text)<>'' then
       begin
         s2 := s2+' and b.fn_cd='+QtdStr(hbe_code1.Text, ' ');
       end;
    end;

    S2 := S2+' GROUP BY a.OP_HN,d.pb_pfx_des,d.op_name,d.op_sname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi,b.ph_pri ,b.ph_drug_cd,'
             +'f.ph_tradname,f.pb_reimburse_cd, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no, ph_type_cd, a.ph_doc_datetime '
             +' order by a.ph_doc_no, a.ph_doc_date, a.ph_doc_time, b.fn_cd, a.OP_HN,a.PH_DOC_TYPE, b.ph_drug_cd ';

  end
  else
  begin
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+l_an.Caption+''' as ip_an '+
      'from ipt_visit '+
      'where ip_an='''+l_an.Caption+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';

    s2:='select a.ph_doc_datetime, a.IP_AN,a.OP_HN,d.pb_pfx_des||''   ''||d.op_name||''  ''||d.op_sname as PTfullname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2 '
       +',case when a.PH_DOC_TYPE=''PAYIPD'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETIPD'' then ''คืน'' end as DES,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi'
       +',sum(case when a.PH_DOC_TYPE=''PAYIPD''  then (b.ph_pay_qnty*b.ph_pri) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETIPD''  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri '
       +',sum(case when a.PH_DOC_TYPE=''PAYIPD''  then (b.ph_pay_qnty) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETIPD''  then (b.ph_RET_qnty) else 0 end) qnty '
       +' ,b.ph_pri,b.ph_drug_cd,case when ((f.pb_reimburse_cd <> '''') and (f.ph_type_cd like ''Z3%'')) then f.ph_tradname||'' [''||f.pb_reimburse_cd||'']'' else f.ph_tradname end ph_tradname, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no '
       +' from (v_pht_ihreq a left join opm_pt d on a.OP_HN=d.OP_HN) left join fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD '
       +' ,(pht_idreq b left join fnm_code c on b.fn_cd=c.fn_cd)left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd  '
       +' where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO   '
       +' and a.req_CMP_CD='''+user.pb_cmp_cd+''' and ((a.PH_DOC_TYPE=''PAYIPD'')or(a.PH_DOC_TYPE=''RETIPD''))  and a.Ip_AN='''+l_an.Caption+''' '
       +' and (a.ph_doc_datetime between '
       +QtdBDMY_WTIME(de_start.Date, ' and ')
       +QtdBDMY_WTIME(de_end.Date, ')');
//    if cb_fn_code1.Checked then
//    begin
//       if trim(hbe_code1.Text)<>'' then
//       begin
//         s2 := s2+' and b.fn_cd='+QtdStr(hbe_code1.Text, ' ');
//       end;
//    end;

    if r_all.Checked then
    begin
      if cb_fn_code1.Checked then
      begin
         if trim(hbe_code1.Text)<>'' then
         begin
           s2 := s2+' and b.fn_cd='+QtdStr(hbe_code1.Text, ' ');
         end;
      end;
    end;
    if r_medical_supply.Checked then
    begin
      s2 := s2+' and b.fn_cd in (''110201'', ''110202'', ''110203'') ';
    end;
    if r_sodium.Checked then
    begin
      s2 := s2+' and b.fn_cd in (''110105'') ';
    end;

    S2 := S2+' GROUP BY a.IP_AN,a.OP_HN,d.pb_pfx_des,d.op_name,d.op_sname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi,b.ph_pri ,b.ph_drug_cd,f.ph_tradname, '
             +'f.pb_reimburse_cd, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no, ph_type_cd, a.ph_doc_datetime '
             +' order by a.ph_doc_no, a.ph_doc_date, a.ph_doc_time, b.fn_cd, a.IP_AN,a.OP_HN,a.PH_DOC_TYPE,b.ph_drug_cd';
  end;

  if FileExists(path+F_REPORT_PATH+'req_pharmacy.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_pharmacy.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_pharmacy.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;


procedure TFrmFinCheckMain.at_prt_dentalExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ DENTAL'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ DENTAL'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 := 'select b.dt_des as deseng, a.dt_cd as cd, a.dt_req_no as no, f.dt_req_date as date, '+
        'c.fn_desthi as desthai, a.dt_qty as qty, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.dt_pri else a.dt_pri end as pri, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.dt_qty*a.dt_pri) else (a.dt_qty*a.dt_pri) end as sumpri '+
        'from dtt_detail a '+
        'left join dtm_code b on(b.dt_cd=a.dt_cd and b.dt_grp=a.dt_grp) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'left join dtt_head f on(f.dt_req_no=a.dt_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
        'a.dt_req_no='''+dm_check.cds_dental_h.FieldByName('dt_req_no').AsString+''' order by a.dt_req_no, f.dt_req_date';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_pharmacyExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
    ip_an := '.';
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+ip_an+''' as ip_an '+
      'from opm_pt '+
      'where op_hn='''+l_hn.Caption+''' ';

    s2 := 'select * from rep_pharmacy1_fncd where req_CMP_CD='''+user.pb_cmp_cd+''' '
       +'and OP_HN='''+l_hn.Caption+''' and op_vt_date='
       +QtdBDMY_WO(CC.vt_date, ' and op_vt_no=')
       +QtdStr(cc.vt_no, ' and op_asgn_date=')+
       QtdBDMY_WO(CC.asgn_date, ' and op_asgn_no=')+QtdStr(CC.asgn_no, '');

//    s2:='select a.OP_HN,d.pb_pfx_des||''   ''||d.op_name||''  ''||d.op_sname as PTfullname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2 '
//       +',case when a.PH_DOC_TYPE=''PAYOPD'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETOPD'' then ''คืน'' end as DES,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi'
//       +',sum(case when a.PH_DOC_TYPE=''PAYOPD''  then (b.ph_pay_qnty*b.ph_pri) else 0 end)'
//       +'-sum(case when a.PH_DOC_TYPE=''RETOPD''  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri '
//       +',sum(case when a.PH_DOC_TYPE=''PAYOPD''  then (b.ph_pay_qnty) else 0 end)'
//       +'-sum(case when a.PH_DOC_TYPE=''RETOPD''  then (b.ph_RET_qnty) else 0 end) qnty '
//       +' ,b.ph_pri,b.ph_drug_cd,case when ((f.pb_reimburse_cd <> '''') and (f.ph_type_cd like ''Z3%'')) then f.ph_tradname||'' [''||f.pb_reimburse_cd||'']'' else f.ph_tradname end ph_tradname, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no '
//       +' from (pht_ohreq a left join opm_pt d on a.OP_HN=d.OP_HN) left join fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD '
//       +' ,(pht_odreq b left join fnm_code c on b.fn_cd=c.fn_cd)left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd  '
//       +' where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO   '
//       +' and a.req_CMP_CD='''+user.pb_cmp_cd+''' and (a.PH_DOC_TYPE=''PAYOPD'' or a.PH_DOC_TYPE=''RETOPD'' or a.PH_DOC_TYPE=''PAYOPDDEP'' or a.PH_DOC_TYPE=''RETOPDDEP'') and '
//       +' a.OP_HN='''+l_hn.Caption+''' and a.op_vt_date='
//       +QtdBDMY_WO_TIME(CC.vt_date, ' and a.op_vt_no=')
//       +QtdStr(cc.vt_no, ' and a.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and a.op_asgn_no=')+QtdStr(CC.asgn_no, '');
    if cb_fn_code1.Checked then
    begin
       if trim(hbe_code1.Text)<>'' then
       begin
         s2 := s2+' and fn_cd='+QtdStr(hbe_code1.Text, ' ');
       end;
    end;

    s2 := s2 + ' order by ph_doc_datetime';
    //S2 := S2+' GROUP BY a.OP_HN,d.pb_pfx_des,d.op_name,d.op_sname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi,b.ph_pri ,b.ph_drug_cd,f.ph_tradname,f.pb_reimburse_cd, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no, f.ph_type_cd '
    //         +' order by a.ph_doc_no, a.ph_doc_date, b.fn_cd, a.OP_HN,a.PH_DOC_TYPE, b.ph_drug_cd ';
  end
  else
  begin
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+l_an.Caption+''' as ip_an '+
      'from ipt_visit '+
      'where ip_an='''+l_an.Caption+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
    s2 := 'select * from rep_pharmacy1_fncd_ipd where req_CMP_CD='''+user.pb_cmp_cd+''' and ip_an='''+l_an.Caption+''' ';
//    s2:='select a.IP_AN,a.OP_HN,d.pb_pfx_des||''   ''||d.op_name||''  ''||d.op_sname as PTfullname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2 '
//       +',case when a.PH_DOC_TYPE=''PAYIPD'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETIPD'' then ''คืน'' end as DES,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi'
//       +',sum(case when a.PH_DOC_TYPE=''PAYIPD''  then (b.ph_pay_qnty*b.ph_pri) else 0 end)'
//       +'-sum(case when a.PH_DOC_TYPE=''RETIPD''  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri '
//       +',sum(case when a.PH_DOC_TYPE=''PAYIPD''  then (b.ph_pay_qnty) else 0 end)'
//       +'-sum(case when a.PH_DOC_TYPE=''RETIPD''  then (b.ph_RET_qnty) else 0 end) qnty '
//       +' ,b.ph_pri,b.ph_drug_cd,case when ((f.pb_reimburse_cd <> '''') and (f.ph_type_cd like ''Z3%'')) then f.ph_tradname||'' [''||f.pb_reimburse_cd||'']'' else f.ph_tradname end ph_tradname, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no '
//       +' from (pht_ihreq a left join opm_pt d on a.OP_HN=d.OP_HN) left join fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD '
//       +' ,(pht_idreq b left join fnm_code c on b.fn_cd=c.fn_cd)left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd  '
//       +' where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO   '
//       +' and a.req_CMP_CD='''+user.pb_cmp_cd+''' and ((a.PH_DOC_TYPE=''PAYIPD'')or(a.PH_DOC_TYPE=''RETIPD''))  and a.Ip_AN='''+l_an.Caption+'''  ';
    if cb_fn_code1.Checked then
    begin
       if trim(hbe_code1.Text)<>'' then
       begin
         s2 := s2+' and fn_cd='+QtdStr(hbe_code1.Text, ' ');
       end;
    end;

    s2 := s2+' order by ph_doc_datetime';

//    S2 := S2+' GROUP BY a.IP_AN,a.OP_HN,d.pb_pfx_des,d.op_name,d.op_sname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi,b.ph_pri ,b.ph_drug_cd,f.ph_tradname,f.pb_reimburse_cd, a.ph_doc_date, a.ph_doc_time, a.ph_doc_no, f.ph_type_cd '
//             +' order by a.ph_doc_no, a.ph_doc_date, b.fn_cd, a.IP_AN,a.OP_HN,a.PH_DOC_TYPE,b.ph_drug_cd ';
  end;

  {if FileExists(path+F_REPORT_PATH+'req_pharmacy.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_pharmacy.rtm');
    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_pharmacy.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;}                                               // ReportIpd10
  if FileExists(path+F_REPORT_PATH+'req_pharmacy.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_pharmacy.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_pharmacy.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;


procedure TFrmFinCheckMain.at_prt_all_dentalExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ DENTAL'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ DENTAL'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 := 'select b.dt_des as deseng, a.dt_cd as cd, a.dt_req_no as no, f.dt_req_date as date, '+
        'c.fn_desthi as desthai, a.dt_qty as qty, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.dt_pri else a.dt_pri end as pri, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.dt_qty*a.dt_pri) else (a.dt_qty*a.dt_pri) end as sumpri '+
        'from dtt_detail a '+
        'left join dtm_code b on(b.dt_cd=a.dt_cd and a.dt_grp=b.dt_grp) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'left join dtt_head f on(f.dt_req_no=a.dt_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
        'f.op_hn='''+l_hn.Caption+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+
        QtdStr(cc.vt_no, ' and f.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and f.op_asgn_no=')+
        QtdStr(cc.asgn_no, '  and a.pb_rec_cd<>''CANCEL'' ' )+
        ' order by f.dt_req_date, a.dt_req_no';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_prt_physicsExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ PHYSICS'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ PHYSICS'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 :=
        'select a.py_cd as cd, b.py_des as deseng, c.fn_desthi as desthai, a.py_req_no as no, '+
        'f.py_req_date as date, a.py_qty as qty, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.py_pri else a.py_pri end as pri, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.py_qty*a.py_pri) else (a.py_qty*a.py_pri) end as sumpri '+
        'from pyt_detail a '+
        'left join pym_code b on(b.py_cd=a.py_cd and b.py_grp=a.py_grp) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'left join pyt_head f on(f.py_req_no=a.py_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
        'a.py_req_no='''+dm_check.cds_py_h.FieldByName('py_req_no').AsString+''' order by a.py_req_no, f.py_req_date';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_prt_all_physicsExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ PHYSICS'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ PHYSICS'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 :=
        'select a.py_cd as cd, b.py_des as deseng, c.fn_desthi as desthai, a.py_req_no as no, '+
        'f.py_req_date as date, a.py_qty as qty, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.py_pri else a.py_pri end as pri, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.py_qty*a.py_pri) else (a.py_qty*a.py_pri) end as sumpri '+
        'from pyt_detail a '+
        'left join pym_code b on(b.py_cd=a.py_cd and a.py_grp=b.py_grp) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'left join pyt_head f on(f.py_req_no=a.py_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
        'f.op_hn='''+trim(l_hn.Caption)+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+
        QtdStr(cc.vt_no, ' and f.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and f.op_asgn_no=')+
        QtdStr(cc.asgn_no, '  and a.pb_rec_cd<>''CANCEL''  ' )+
        ' order by f.py_req_date, a.py_req_no';

      {'select a.py_cd as cd, b.py_des as deseng, c.fn_desthi as desthai, a.py_req_no as no, '+
      'f.py_req_date as date, a.py_pri as pri, a.py_qty as qty, (a.py_qty*a.py_pri) as sumpri, '+
      'case coalesce(a.pb_rec_cd, '''')=''CANCEL'' when '
      'from pyt_detail a '+
      'left join pym_code b on(b.py_cd=a.py_cd and a.py_grp=b.py_grp) '+
      'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
      'left join pyt_head f on(f.py_req_no=a.py_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
      'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and coalesce(a.pb_rec_cd, '''')<>''CANCEL'' and '+
      'f.op_hn='''+trim(l_hn.Caption)+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+
      QtdStr(cc.vt_no, ' and f.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and f.op_asgn_no=')+
      QtdStr(cc.asgn_no, ' ' )+
      ' order by a.py_req_no, f.py_req_date';}

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_prt_kidneyExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ KIDNEY'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ KIDNEY'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 :=
        'select a.ky_cd as cd, a.ky_req_no as no, f.ky_req_date as date, b.ky_des as deseng, '+
        'c.fn_desthi as desthai, a.ky_qty as qty, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.ky_pri else a.ky_pri end as pri, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.ky_qty*a.ky_pri) else (a.ky_qty*a.ky_pri) end as sumpri '+
        'from kyt_detail a '+
        'left join kym_code b on(b.ky_cd=a.ky_cd and b.ky_grp=a.ky_grp) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'left join kyt_head f on(f.ky_req_no=a.ky_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and COALESCE(a.pb_rec_cd, '''')<>''CANCEL'' and '+
        'a.ky_req_no='''+dm_check.cds_ky_h.FieldByName('ky_req_no').AsString+''' order by a.ky_req_no, f.ky_req_date';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;


procedure TFrmFinCheckMain.at_prt_all_kidneyExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ KIDNEY'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ KIDNEY'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 :=
        'select a.ky_cd as cd, a.ky_req_no as no, f.ky_req_date as date, b.ky_des as deseng, '+
        'c.fn_desthi as desthai, a.ky_qty as qty, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.ky_pri else a.ky_pri end as pri, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.ky_qty*a.ky_pri) else (a.ky_qty*a.ky_pri) end as sumpri '+
        'from kyt_detail a '+
        'left join kym_code b on(b.ky_cd=a.ky_cd and b.ky_grp=a.ky_grp) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'left join kyt_head f on(f.ky_req_no=a.ky_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
        'f.op_hn='''+trim(l_hn.Caption)+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+
        QtdStr(cc.vt_no, ' and f.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and f.op_asgn_no=')+
        QtdStr(cc.asgn_no, '  and COALESCE(a.pb_rec_cd, '''')<>''CANCEL'' ' )+
        ' order by f.ky_req_date, a.ky_req_no';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

{procedure TFrmFinCheckMain.at_prt_or_phamacyExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
    ip_an := '.';
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+ip_an+''' as ip_an '+
      'from opm_pt '+
      'where op_hn='''+l_hn.Caption+''' ';
  end
  else
  begin
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+l_an.Caption+''' as ip_an '+
      'from ipt_visit '+
      'where ip_an='''+l_an.Caption+''' ';
  end;

  s2 := 'select a.ph_doc_type, a.ph_doc_no, f.ph_doc_date, a.ph_drug_cd, (case when a.ph_doc_type=''PAYOR'' then ph_pay_qnty else ph_ret_qnty end) as ph_pay_qnty, '+
        '(case when a.ph_doc_type=''PAYOR'' then ph_pay_qnty else ph_ret_qnty end)*a.ph_pri as sumpri, '+
        'a.ph_pri, a.ph_unit_des, '+
        'b.ph_tradname, c.fn_desthi '+
        'from pht_othdreq a '+
        'left join pht_othhreq f on(f.ph_doc_no=a.ph_doc_no) '+
        'left join phm_drug b on(b.ph_drug_cd=a.ph_drug_cd) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+
        'a.ph_doc_no='''+dm_check.cds_ph_orh.FieldByName('ph_doc_no').AsString+''' order by a.ph_doc_no, f.ph_doc_date';

  if FileExists(path+F_REPORT_PATH+'req_or_pharmacy.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_or_pharmacy.rtm');
    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_or_pharmacy.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end; }
procedure TFrmFinCheckMain.at_prt_or_phamacyExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
  p: string;
begin
  if trim(l_an.Caption)='' then
  begin
    ip_an := '.';
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+l_an.Caption+''' as ip_an '+
      'from ipt_visit '+
      'where ip_an='''+l_an.Caption+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';

    if dm_check.cds_ph_orh.FieldByName('ph_doc_type').AsString='PAYOR' then
      p := 'PAYOR'
    else
      p := 'RETOR';
        
    s2:='select a.OP_HN,d.pb_pfx_des||''   ''||d.op_name||''  ''||d.op_sname as PTfullname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2 '
       +',case when a.PH_DOC_TYPE=''PAYOR'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETOR'' then ''คืน'' end as PH_DOC_TYPE, a.PH_DOC_TYPE, b.fn_cd,c.fn_desthi'
       +',sum(case when a.PH_DOC_TYPE=''PAYOR''  then (b.ph_pay_qnty*b.ph_pri) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOR''  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri '
       +',sum(case when a.PH_DOC_TYPE=''PAYOR''  then (b.ph_pay_qnty) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOR''  then (b.ph_RET_qnty) else 0 end) qnty '
       +' ,b.ph_pri, b.ph_drug_cd, case when ((f.pb_reimburse_cd <> '''') and (f.ph_type_cd like ''Z3%'')) then f.ph_tradname||'' [''||f.pb_reimburse_cd||'']'' else f.ph_tradname end ph_tradname, a.pb_now '
       +' from (pht_othhreq a left join opm_pt d on a.OP_HN=d.OP_HN) left join fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD '
       +' ,(pht_othdreq b left join fnm_code c on b.fn_cd=c.fn_cd)left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd  '
       +' where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO   '
       +' and a.req_CMP_CD='''+user.pb_cmp_cd+''' and ((a.PH_DOC_TYPE=''PAYOR'')or(a.PH_DOC_TYPE=''RETOR''))  and '
       +' a.OP_HN='''+l_hn.Caption+''' and a.op_vt_date='
       +QtdBDMY_WO_TIME(CC.vt_date, ' and a.op_vt_no=')
       +QtdStr(cc.vt_no, ' and a.ph_doc_no=')+QtdStr(dm_check.cds_ph_orh.FieldByName('ph_doc_no').AsString, ' ')
       +' and a.PH_DOC_TYPE='''+p+'''';

    if cb_fn_code2.Checked then
    begin
       if trim(hbe_code2.Text)<>'' then
       begin
         s2 := s2+' and b.fn_cd='+QtdStr(hbe_code2.Text, ' ');
       end;
    end;

    S2 := S2+' GROUP BY a.OP_HN,d.pb_pfx_des,d.op_name,d.op_sname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi,b.ph_pri ,b.ph_drug_cd,f.ph_tradname,f.pb_reimburse_cd, f.ph_type_cd, a.pb_now  '
             +' order by b.fn_cd, a.OP_HN,a.PH_DOC_TYPE,b.ph_drug_cd, a.pb_now  ';
  end
  else
  begin
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+l_an.Caption+''' as ip_an '+
      'from ipt_visit '+
      'where ip_an='''+l_an.Caption+''' ';

    if dm_check.cds_ph_orh.FieldByName('ph_doc_type').AsString='PAYOR' then
      p := 'PAYOR'
    else
      p := 'RETOR';

    s2:='select a.IP_AN,a.OP_HN,d.pb_pfx_des||''   ''||d.op_name||''  ''||d.op_sname as PTfullname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2 '
       +',case when a.PH_DOC_TYPE=''PAYOR'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETOR'' then ''คืน'' end as PH_DOC_TYPE, a.PH_DOC_TYPE, b.fn_cd,c.fn_desthi'
       +',sum(case when a.PH_DOC_TYPE=''PAYOR''  then (b.ph_pay_qnty*b.ph_pri) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOR''  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri '
       +',sum(case when a.PH_DOC_TYPE=''PAYOR''  then (b.ph_pay_qnty) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOR''  then (b.ph_RET_qnty) else 0 end) qnty '
       +' ,b.ph_pri, b.ph_drug_cd, case when ((f.pb_reimburse_cd <> '''') and (f.ph_type_cd like ''Z3%'')) then f.ph_tradname||'' [''||f.pb_reimburse_cd||'']'' else f.ph_tradname end ph_tradname, a.pb_now '
       +' from (pht_othhreq a left join opm_pt d on a.OP_HN=d.OP_HN) left join fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD '
       +' ,(pht_othdreq b left join fnm_code c on b.fn_cd=c.fn_cd)left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd  '
       +' where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO   '
       +' and a.req_CMP_CD='''+user.pb_cmp_cd+''' and ((a.PH_DOC_TYPE=''PAYOR'')or(a.PH_DOC_TYPE=''RETOR''))  and a.Ip_AN='''+l_an.Caption+''' and a.ph_doc_no='
       +QtdStr(dm_check.cds_ph_orh.FieldByName('ph_doc_no').AsString, ' ')
       +' and a.PH_DOC_TYPE='''+P+'''';
    if cb_fn_code2.Checked then
    begin
       if trim(hbe_code2.Text)<>'' then
       begin
         s2 := s2+' and b.fn_cd='+QtdStr(hbe_code2.Text, ' ');
       end;
    end;

    S2 := S2+' GROUP BY a.IP_AN,a.OP_HN,d.pb_pfx_des,d.op_name,d.op_sname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi,b.ph_pri ,b.ph_drug_cd,f.ph_tradname,f.pb_reimburse_cd, f.ph_type_cd, a.pb_now '
             +' order by b.fn_cd, a.IP_AN,a.OP_HN,a.PH_DOC_TYPE,b.ph_drug_cd, a.pb_now  ';

  end;

  if FileExists(path+F_REPORT_PATH+'req_pharmacy.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_pharmacy.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_pharmacy.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.at_prt_all_or_phamacyExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
    ip_an := '.';
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+ip_an+''' as ip_an '+
      'from opm_pt '+
      'where op_hn='''+l_hn.Caption+''' ';
      {
    s2 := 'select a.ph_doc_type, a.ph_doc_no, f.ph_doc_date, a.ph_drug_cd, (case when a.ph_doc_type=''PAYOR'' then ph_pay_qnty else ph_ret_qnty end) as ph_pay_qnty, '+
        '(case when a.ph_doc_type=''PAYOR'' then ph_pay_qnty else ph_ret_qnty end)*a.ph_pri as sumpri, '+
        'a.ph_pri, a.ph_unit_des, '+
        'b.ph_tradname, c.fn_desthi '+
        'from pht_othdreq a '+
        'left join pht_othhreq f on(f.ph_doc_no=a.ph_doc_no) '+
        'left join phm_drug b on(b.ph_drug_cd=a.ph_drug_cd) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+
        'f.op_hn='''+l_hn.Caption+''' and f.op_vt_date='+
        QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+QtdStr(cc.vt_no, '  order by a.ph_doc_no, f.ph_doc_date');
        }
    {s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+l_an.Caption+''' as ip_an '+
      'from ipt_visit '+
      'where ip_an='''+l_an.Caption+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
      }
    {s2 := 'select a.ph_doc_type, a.ph_doc_no, f.ph_doc_date, a.ph_drug_cd, (case when a.ph_doc_type=''PAYOR'' then ph_pay_qnty else ph_ret_qnty end) as ph_pay_qnty, '+
        '(case when a.ph_doc_type=''PAYOR'' then ph_pay_qnty else ph_ret_qnty end)*a.ph_pri as sumpri, '+
        'a.ph_pri, a.ph_unit_des, '+
        'b.ph_tradname, c.fn_desthi '+
        'from pht_othdreq a '+
        'left join pht_othhreq f on(f.ph_doc_no=a.ph_doc_no) '+
        'left join phm_drug b on(b.ph_drug_cd=a.ph_drug_cd) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+
        'f.ip_an='''+l_an.Caption+'''  order by a.ph_doc_no, f.ph_doc_date';
        //'f.op_hn='''+l_hn.Caption+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+QtdStr(cc.vt_no, '');}
    s2:='select a.OP_HN,d.pb_pfx_des||''   ''||d.op_name||''  ''||d.op_sname as PTfullname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2 '
       +',case when a.PH_DOC_TYPE=''PAYOR'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETOR'' then ''คืน'' end as PH_DOC_TYPE, a.PH_DOC_TYPE, b.fn_cd,c.fn_desthi'
       //+',case when a.PH_DOC_TYPE=''PAYIPD'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETIPD'' then ''คืน'' end as PH_DOC_TYPE, b.fn_cd,c.fn_desthi'
       +',sum(case when a.PH_DOC_TYPE=''PAYOR''  then (b.ph_pay_qnty*b.ph_pri) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOR''  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri '
       +',sum(case when a.PH_DOC_TYPE=''PAYOR''  then (b.ph_pay_qnty) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOR''  then (b.ph_RET_qnty) else 0 end) qnty '
       +' ,b.ph_pri, b.ph_drug_cd, case when ((f.pb_reimburse_cd <> '''') and (f.ph_type_cd like ''Z3%'')) then f.ph_tradname||'' [''||f.pb_reimburse_cd||'']'' else f.ph_tradname end ph_tradname, Date(a.pb_now) as pb_now '
       +' from (pht_othhreq a left join opm_pt d on a.OP_HN=d.OP_HN) left join fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD '
       +' ,(pht_othdreq b left join fnm_code c on b.fn_cd=c.fn_cd)left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd  '
       +' where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO   '
       +' and a.req_CMP_CD='''+user.pb_cmp_cd+''' and ((a.PH_DOC_TYPE=''PAYOR'')or(a.PH_DOC_TYPE=''RETOR''))  and '
       +' a.OP_HN='''+l_hn.Caption+''' and a.op_vt_date='
       +QtdBDMY_WO_TIME(CC.vt_date, ' and a.op_vt_no=')
       +QtdStr(cc.vt_no, ' ');

    if cb_fn_code2.Checked then
    begin
       if trim(hbe_code2.Text)<>'' then
       begin
         s2 := s2+' and b.fn_cd='+QtdStr(hbe_code2.Text, ' ');
       end;
    end;

    S2 := S2+' GROUP BY a.OP_HN,d.pb_pfx_des,d.op_name,d.op_sname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi,b.ph_pri ,b.ph_drug_cd,f.ph_tradname,f.pb_reimburse_cd, a.pb_now, f.ph_type_cd  '
             +' order by b.fn_cd, a.OP_HN,a.PH_DOC_TYPE,b.ph_drug_cd ';
  end
  else
  begin
    s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      l_lhn.Caption+''' as op_hn_local, '''+l_an.Caption+''' as ip_an '+
      'from ipt_visit '+
      'where ip_an='''+l_an.Caption+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
    {s2 := 'select a.ph_doc_type, a.ph_doc_no, f.ph_doc_date, a.ph_drug_cd, (case when a.ph_doc_type=''PAYOR'' then ph_pay_qnty else ph_ret_qnty end) as ph_pay_qnty, '+
        '(case when a.ph_doc_type=''PAYOR'' then ph_pay_qnty else ph_ret_qnty end)*a.ph_pri as sumpri, '+
        'a.ph_pri, a.ph_unit_des, '+
        'b.ph_tradname, c.fn_desthi '+
        'from pht_othdreq a '+
        'left join pht_othhreq f on(f.ph_doc_no=a.ph_doc_no) '+
        'left join phm_drug b on(b.ph_drug_cd=a.ph_drug_cd) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and '+
        'f.ip_an='''+l_an.Caption+'''  order by a.ph_doc_no, f.ph_doc_date';
        //'f.op_hn='''+l_hn.Caption+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+QtdStr(cc.vt_no, '');}
    s2:='select a.IP_AN,a.OP_HN,d.pb_pfx_des||''   ''||d.op_name||''  ''||d.op_sname as PTfullname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2 '
       +',case when a.PH_DOC_TYPE=''PAYOR'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETOR'' then ''คืน'' end as PH_DOC_TYPE, a.PH_DOC_TYPE, b.fn_cd,c.fn_desthi'
       //+',case when a.PH_DOC_TYPE=''PAYIPD'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETIPD'' then ''คืน'' end as PH_DOC_TYPE, b.fn_cd,c.fn_desthi'
       +',sum(case when a.PH_DOC_TYPE=''PAYOR''  then (b.ph_pay_qnty*b.ph_pri) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOR''  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri '
       +',sum(case when a.PH_DOC_TYPE=''PAYOR''  then (b.ph_pay_qnty) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOR''  then (b.ph_RET_qnty) else 0 end) qnty '
       +' ,b.ph_pri, b.ph_drug_cd, case when ((f.pb_reimburse_cd <> '''') and (f.ph_type_cd like ''Z3%'')) then f.ph_tradname||'' [''||f.pb_reimburse_cd||'']'' else f.ph_tradname end ph_tradname, Date(a.pb_now) as pb_now '
       +' from (pht_othhreq a left join opm_pt d on a.OP_HN=d.OP_HN) left join fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD '
       +' ,(pht_othdreq b left join fnm_code c on b.fn_cd=c.fn_cd)left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd  '
       +' where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO   '
       +' and a.req_CMP_CD='''+user.pb_cmp_cd+''' and ((a.PH_DOC_TYPE=''PAYOR'')or(a.PH_DOC_TYPE=''RETOR''))  and a.Ip_AN='''+l_an.Caption+''' ';
    if cb_fn_code2.Checked then
    begin
       if trim(hbe_code2.Text)<>'' then
       begin
         s2 := s2+' and b.fn_cd='+QtdStr(hbe_code2.Text, ' ');
       end;
    end;

    S2 := S2+' GROUP BY a.IP_AN,a.OP_HN,d.pb_pfx_des,d.op_name,d.op_sname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi,b.ph_pri ,b.ph_drug_cd,f.ph_tradname,f.pb_reimburse_cd, a.pb_now, f.ph_type_cd  '
             +' order by b.fn_cd, a.IP_AN,a.OP_HN,a.PH_DOC_TYPE,b.ph_drug_cd ';

    {s2:='select a.IP_AN,a.OP_HN,d.pb_pfx_des||''   ''||d.op_name||''  ''||d.op_sname as PTfullname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2 '
       +',case when a.PH_DOC_TYPE=''PAYOR'' then ''จ่าย''  when a.PH_DOC_TYPE=''RETOR'' then ''คืน'' end as DES,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi'
       +',sum(case when a.PH_DOC_TYPE=''PAYOR''  then (b.ph_pay_qnty*b.ph_pri) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOR''  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri '
       +',sum(case when a.PH_DOC_TYPE=''PAYOR''  then (b.ph_pay_qnty) else 0 end)'
       +'-sum(case when a.PH_DOC_TYPE=''RETOR''  then (b.ph_RET_qnty) else 0 end) qnty '

       +' ,b.ph_pri,b.ph_drug_cd,f.ph_tradname'
       +' from (pht_othhreq a left join opm_pt d on a.OP_HN=d.OP_HN) left join fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD '
       +' ,(pht_othdreq b left join fnm_code c on b.fn_cd=c.fn_cd)left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd  '
       +' where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO   '
       +' and a.req_CMP_CD='''+user.pb_cmp_cd+''' and ((a.PH_DOC_TYPE=''PAYOR'')or(a.PH_DOC_TYPE=''RETOR''))  and a.Ip_AN='''+l_an.Caption+''' '
       +' GROUP BY a.IP_AN,a.OP_HN,d.pb_pfx_des,d.op_name,d.op_sname,a.FN_PAY_CD,e.FN_PAY_DES,e.fn_pay_cd2,a.PH_DOC_TYPE,b.fn_cd,c.fn_desthi,b.ph_pri ,b.ph_drug_cd,f.ph_tradname  '
       +' order by a.IP_AN,a.OP_HN,a.PH_DOC_TYPE,b.fn_cd,b.ph_drug_cd ';
    }
  end;

  if FileExists(path+F_REPORT_PATH+'req_pharmacy.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_pharmacy.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_pharmacy.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;


procedure TFrmFinCheckMain.at_prt_orExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ OR'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ OR'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 := 'select b.or_des as deseng, a.or_cd as cd, a.or_req_no as no, f.or_req_date as date, '+
        'c.fn_desthi as desthai, a.or_qty as qty, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.or_pri else a.or_pri end as pri, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.or_qty*a.or_pri) else (a.or_qty*a.or_pri) end as sumpri '+
        'from ort_detail a '+
        'left join orm_code b on(b.or_cd=a.or_cd) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'left join ort_head f on(f.or_req_no=a.or_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
        'a.or_req_no='''+dm_check.cds_or_h.FieldByName('or_req_no').AsString+''' order by a.or_req_no, f.or_req_date';

  if FileExists(path+F_REPORT_PATH+'req_or.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_or.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_or.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;


procedure TFrmFinCheckMain.at_prt_or_allExecute(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if trim(l_an.Caption)='' then
  begin
     s1 :=
      'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
      trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+
      ''' as ip_an, '''+user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ OR'' as Caption '+
      'from opm_pt '+
      'where op_hn='''+trim(l_hn.Caption)+''' ';
  end
  else
  begin
    s1 :=
     'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
     trim(l_lhn.Caption)+''' as op_hn_local, '''+trim(l_an.Caption)+''' as ip_an, '''+
     user.pb_cmp_cd+''' as pb_cmp_cd, ''ค่าบริการ OR'' as Caption '+
     'from ipt_visit '+
     'where ip_an='''+trim(l_an.Caption)+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';
  end;

  s2 := 'select b.or_des as deseng, a.or_cd as cd, a.or_req_no as no, f.or_req_date as date, '+
        'c.fn_desthi as desthai, a.or_qty as qty, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -a.or_pri else a.or_pri end as pri, '+
        'case when coalesce(a.pb_rec_cd, '''')=''CANCEL'' then -(a.or_qty*a.or_pri) else (a.or_qty*a.or_pri) end as sumpri '+
        'from ort_detail a '+
        'left join orm_code b on(b.or_cd=a.or_cd) '+
        'left join fnm_code c on(c.fn_cd=a.fn_cd) '+
        'left join ort_head f on(f.or_req_no=a.or_req_no and f.pb_cmp_cd=a.pb_cmp_cd) '+
        'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and f.ip_an='''+trim(l_an.Caption)+''' and '+
        'f.op_hn='''+trim(l_hn.Caption)+''' and f.op_vt_date='+QtdBDMY_WO_TIME(CC.vt_date, ' and f.op_vt_no=')+
        QtdStr(cc.vt_no, ' and f.op_asgn_date=')+QtdBDMY_WO_TIME(CC.asgn_date, ' and f.op_asgn_no=')+
        QtdStr(cc.asgn_no, '  and a.pb_rec_cd<>''CANCEL'' ' )+
        ' order by f.or_req_date, a.or_req_no';

  if FileExists(path+F_REPORT_PATH+'req_all.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_all.rtm');
//    PRT.PRT := PChar('FIN01_PRT');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_all.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

procedure TFrmFinCheckMain.cb_fn_code1PropertiesChange(Sender: TObject);
begin
  if cb_fn_code1.Checked then
  begin
    hbe_code1.Enabled := true;
    e_fn_des1.Enabled := true;
  end
  else
  begin
    hbe_code1.Enabled := false;
    e_fn_des1.Enabled := false;
  end;
end;

procedure TFrmFinCheckMain.cb_fn_code2PropertiesChange(Sender: TObject);
begin
  if cb_fn_code2.Checked then
  begin
    hbe_code2.Enabled := true;
    e_fn_des2.Enabled := true;
  end
  else
  begin
    hbe_code2.Enabled := false;
    e_fn_des2.Enabled := false;
  end;
end;

procedure TFrmFinCheckMain.cb_xfinPropertiesChange(Sender: TObject);
begin
  if cb_xfin.Checked then
  begin
    nbe_xcode.Enabled := true;
    nbe_xdes.Enabled := true;
  end
  else
  begin
    nbe_xcode.Enabled := false;
    nbe_xdes.Enabled := false;
  end;
end;

procedure TFrmFinCheckMain.cxButton27Click(Sender: TObject);
var
  ip_an, s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
  p: string;
  selected: integer;
begin
  selected := (sender as TcxButton).Tag;
  s1 :=
    'select '''+l_ptname.Caption+''' as ptname, op_hn, '''+
    l_lhn.Caption+''' as op_hn_local, '''+l_an.Caption+''' as ip_an '+
    'from ipt_visit '+
    'where ip_an='''+l_an.Caption+''' and ip_cmp_cd='''+user.pb_cmp_cd+'''';

  s2 := 'select a.* from table(f_finRoomCAL('''+user.pb_cmp_cd+''', '''+l_an.Caption+''', '+inttostr(selected)+')) a';

  if FileExists(path+F_REPORT_PATH+'req_roomcal.rtm') then
  begin
    PRT.AFile := PChar(path+F_REPORT_PATH+'req_roomcal.rtm');
  end
  else
  begin
    MessageDlg('หา Report '+path+F_REPORT_PATH+'req_roomcal.rtm ไม่เจอ', mtError, [mbOK], 0);
    exit;
  end;

  PRT.command_str1 := PCHAR(s1);
  PRT.command_str2 := Pchar(s2);

  dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down);
end;

end.
