unit FraRegListUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxPC, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxContainer, cxTextEdit, StdCtrls, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxLookAndFeels, cxCheckBox, Menus,
  cxLookAndFeelPainters, cxButtons, ActnList, DBClient, commonkhs, siComp,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxNavigator, cxPCdxBarPopupMenu;//, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  //dxSkinOffice2010Silver;

type
  TFraRegList = class(TFrame)
    g_reglistDBTableView1: TcxGridDBTableView;
    g_reglistLevel1: TcxGridLevel;
    g_reglist: TcxGrid;
    cxPageControl1: TcxPageControl;
    ts_control: TcxTabSheet;
    e_local_hn: TcxTextEdit;
    Label54: TLabel;
    Label32: TLabel;
    e_name: TcxTextEdit;
    e_surname: TcxTextEdit;
    Label11: TLabel;
    b_search: TcxButton;
    b_clear: TcxButton;
    al_reglist: TActionList;
    cds_reg_h: TClientDataSet;
    ds_reg_h: TDataSource;
    g_reglistDBTableView1OP_VT_DATE: TcxGridDBColumn;
    g_reglistDBTableView1PB_CMP_DES: TcxGridDBColumn;
    g_reglistDBTableView1OP_HN_LOCAL: TcxGridDBColumn;
    g_reglistDBTableView1PTNAME: TcxGridDBColumn;
    at_search: TAction;
    at_clear: TAction;
    cds: TClientDataSet;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBop_asgn_date: TcxGridDBColumn;
    cxGridDBop_asgn_no: TcxGridDBColumn;
    cxGridDBDepart: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    g_reglistDBTableView1VN: TcxGridDBColumn;
    cds_reg_d: TClientDataSet;
    ds_reg_d: TDataSource;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    g_reglistDBTableView1Column1: TcxGridDBColumn;
    g_reglistDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    siLang1: TsiLang;
    e_hn: TcxTextEdit;
    Label1: TLabel;
    procedure at_searchExecute(Sender: TObject);
    procedure cds_reg_hAfterScroll(DataSet: TDataSet);
    procedure e_local_hnKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    FOwner: TComponent;
    FForm: TForm;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Loaded; override;
  public
    { Public declarations }
  end;

implementation

uses dmMasterUnit;

{$R *.dfm}

procedure TFraRegList.at_searchExecute(Sender: TObject);
var
  str_cmp: string;
  str: string;
begin
  if trim(e_local_hn.Text)<>'' then
  begin
    str_cmp := 'select a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, b.pb_cmp_des, (c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
               'CHAR(a.op_vt_date, local)||'' ''||char(a.op_vt_time, local) as op_vt_datetime, '+
               'a.op_vt_no, f.op_hn_local, a.pb_user_create, a.pb_user_now '+
               'from opt_visit a '+
               'left join pbm_cmp b on(b.pb_cmp_cd=a.pb_cmp_cd) '+
               'left join opm_pt c on(c.op_hn=a.op_hn) '+
               'left join opm_pt_local f on(f.pb_cmp_cd=a.pb_cmp_cd and f.op_hn=a.op_hn) '+
               //'left join emm'
               'where f.op_hn_local='+QtdStr(e_local_hn.Text, ' order by a.op_vt_date, a.op_vt_no');
    cds_reg_h.Data := cds_reg_h.DataRequest(str_cmp);
  end
  else
  if trim(e_hn.Text)<>'' then
  begin
    str_cmp := 'select a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, b.pb_cmp_des, (c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
               'CHAR(a.op_vt_date, local)||'' ''||char(a.op_vt_time, local) as op_vt_datetime, '+
               'a.op_vt_no, f.op_hn_local, a.pb_user_create, a.pb_user_now '+
               'from opt_visit a '+
               'left join pbm_cmp b on(b.pb_cmp_cd=a.pb_cmp_cd) '+
               'left join opm_pt c on(c.op_hn=a.op_hn) '+
               'left join opm_pt_local f on(f.pb_cmp_cd=a.pb_cmp_cd and f.op_hn=a.op_hn) '+
               'where c.op_hn='+QtdStr(e_hn.Text, ' order by a.op_vt_date, a.op_vt_no');
    cds_reg_h.Data := cds_reg_h.DataRequest(str_cmp);
  end
  else
  begin
    if (trim(e_name.Text)<>'') or (trim(e_surname.Text)<>'') then
    begin
      str := '';

      if trim(e_name.Text)<>'' then
      begin
        str := ' c.op_name='+QtdStr(e_name.Text, ' ');
      end;

      if trim(e_surname.Text)<>'' then
      begin
        if Str='' then
          str := ' c.op_sname='+QtdStr(e_surname.Text, ' ')
        else
          str := Str + ' and c.op_sname='+QtdStr(e_surname.Text, ' ');
      end;
      str_cmp := 'select a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, b.pb_cmp_des, (c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
               'CHAR(a.op_vt_date, local)||'' ''||char(a.op_vt_time, local) as op_vt_datetime, '+
               'a.op_vt_no, f.op_hn_local, a.pb_user_create, a.pb_user_now '+
               'from opt_visit a '+
               'left join pbm_cmp b on(b.pb_cmp_cd=a.pb_cmp_cd) '+
               'left join opm_pt c on(c.op_hn=a.op_hn) '+
               'left join opm_pt_local f on(f.pb_cmp_cd=a.pb_cmp_cd and f.op_hn=a.op_hn) '+
               'where '+Str+ ' order by a.op_vt_date, a.op_vt_no, a.pb_user_create, a.pb_user_now' ;
      cds_reg_h.Data := cds_reg_h.DataRequest(str_cmp);
    end;
  end;
  if cds_reg_h.IsEmpty then
  begin
    MessageDlg('ไม่พบข้อมูล', mtWarning, [mbOK], 0);
  end;

end;

procedure TFraRegList.cds_reg_hAfterScroll(DataSet: TDataSet);
var
  str_cmp: string;
  //str: string;
begin
  if DataSet.IsEmpty then
  begin
    cds_reg_d.Close;
    exit;
  end;  

  Str_cmp :='select a.op_asgn_date, a.op_asgn_no, '+
            'CHAR(a.op_asgn_date, local)||'' ''||char(a.op_asgn_time, local) as op_asgn_datetime, '+
            'a.op_asgn_no, b.pb_sec_des, c.pb_dep_des, e.fn_pay_des, '+
            'op_chief, '+
            '(g.pb_pfx_des||'' ''||g.em_name||'' ''||g.em_sname||'' [''||g.em_cd||'']'') as dr_name, '+
            'a.pb_user_create, a.pb_user_now '+
            'from '+
            'opt_assign a '+
            'left join opm_pt_local f on(f.pb_cmp_cd=a.pb_cmp_cd and f.op_hn=a.op_hn) '+
            'left join pbm_section b on(b.pb_sec_cmp_cd=a.pb_sec_cmp_cd and b.pb_sec_cd=a.pb_sec_cd) '+
            'left join pbm_depart c on(c.pb_dep_cmp_cd=a.pb_dep_cmp_cd and c.pb_dep_cd=a.pb_dep_cd) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'left join emm_employee g on(g.em_cmp_cd=a.dr_cmp_cd and g.em_cd=a.dr_cd) '+
            'where a.op_vt_date='+
            QtdBDMY_WO_TIME(DataSet.FieldByName('op_vt_date').AsDateTime, ' and a.op_vt_no=')+
            QtdStr(DataSet.FieldByName('op_vt_no'), ' and a.pb_cmp_cd=')+
            QtdStr(DataSet.FieldByName('pb_cmp_cd'), ' ')+
            ' order by a.op_asgn_date, a.op_asgn_no, a.pb_user_create, a.pb_user_now';
  cds_reg_d.Data := cds_reg_d.DataRequest(Str_cmp);          
end;

constructor TFraRegList.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FOwner := AOwner;
end;

destructor TFraRegList.Destroy;
begin
  inherited;
end;

procedure TFraRegList.e_local_hnKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(FForm.handle, Key, Shift);
end;

procedure TFraRegList.Loaded;
begin
  FForm := TForm(FOwner);
  inherited Loaded;
end;

end.
