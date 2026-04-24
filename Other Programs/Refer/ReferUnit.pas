unit ReferUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, dxStatusBar, cxControls, cxContainer, cxEdit,
  cxGroupBox, cxSplitter, cxLookAndFeels, StdCtrls, cxTextEdit, cxMaskEdit,
  cxButtonEdit, HisComboBox, cxPC, cxMemo, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxRadioGroup, cxCalendar, cxCheckBox, Menus,
  cxLookAndFeelPainters, cxButtons, DBClient, MConnect, SConnect, commonkhs,
  Grids, DBGrids, DBCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxStatusBarPainter;

type
  TFrmRefer = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxGroupBox1: TcxGroupBox;
    dxStatusBar1: TdxStatusBar;
    cxSplitter1: TcxSplitter;
    cxGroupBox2: TcxGroupBox;
    cxPageControl2: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    e_ptname: TcxTextEdit;
    e_sex: TcxTextEdit;
    e_ages: TcxTextEdit;
    e_HOSPITAL_NEAR: TcxTextEdit;
    cxPageControl3: TcxPageControl;
    cxTabSheet3: TcxTabSheet;
    cxTabSheet4: TcxTabSheet;
    cxLookAndFeelController1: TcxLookAndFeelController;
    cxPageControl4: TcxPageControl;
    cxTabSheet5: TcxTabSheet;
    cxGroupBox4: TcxGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    mm_op_refer_history: TcxMemo;
    mm_op_refer_diagnoses: TcxMemo;
    mm_op_refer_treatment: TcxMemo;
    e_case_refer_other: TcxTextEdit;
    e_dr_refer: TcxTextEdit;
    cxGroupBox3: TcxGroupBox;
    g_referDBTableView1: TcxGridDBTableView;
    g_referLevel1: TcxGridLevel;
    g_refer: TcxGrid;
    cxPageControl6: TcxPageControl;
    cxTabSheet7: TcxTabSheet;
    Label1: TLabel;
    e_refer_no_s: TcxTextEdit;
    Label14: TLabel;
    e_op_hn_local_s: TcxTextEdit;
    g_referDBTableView1Column1: TcxGridDBColumn;
    Label15: TLabel;
    e_name_s: TcxTextEdit;
    e_sname_s: TcxTextEdit;
    Label17: TLabel;
    de_refer_date_s: TcxDateEdit;
    Label18: TLabel;
    de_refer: TcxDateEdit;
    cb_a: TcxCheckBox;
    cb_b: TcxCheckBox;
    cb_c: TcxCheckBox;
    cb_d: TcxCheckBox;
    cb_disease_sts: TcxCheckBox;
    hbe_hospital_cd: THisButtonEdit;
    e_hospital_des: TcxTextEdit;
    cb_case_refer: TcxComboBox;
    hbe_dr_cd: THisButtonEdit;
    e_dr_des: TcxTextEdit;
    cxGroupBox5: TcxGroupBox;
    Label19: TLabel;
    de_return_refer: TcxDateEdit;
    Label20: TLabel;
    e_op_consider_disease: TcxTextEdit;
    Label21: TLabel;
    Label22: TLabel;
    mm_lab: TcxMemo;
    mm_consider_ref: TcxMemo;
    Label23: TLabel;
    Label24: TLabel;
    e_dr_des1: TcxTextEdit;
    mm_other: TcxMemo;
    Label25: TLabel;
    cxPageControl5: TcxPageControl;
    cxTabSheet6: TcxTabSheet;
    b_add: TcxButton;
    b_edit: TcxButton;
    b_cancel: TcxButton;
    b_save: TcxButton;
    rb_referin_sts: TcxRadioButton;
    rb_referout_sts: TcxRadioButton;
    Label16: TLabel;
    e_op_hn_local: TcxButtonEdit;
    cds_insert: TClientDataSet;
    cds_select1: TClientDataSet;
    ds_select: TDataSource;
    cds_datatimeserver: TClientDataSet;
    cds_ks: TClientDataSet;
    cds_hospital: TClientDataSet;
    cds_dr: TClientDataSet;
    ds_dr: TDataSource;
    ds_hospital: TDataSource;
    b_del: TcxButton;
    hbe_dr_cd1: THisButtonEdit;
    cds_mater_cause_refer: TClientDataSet;
    cds_genno: TClientDataSet;
    DataSource1: TDataSource;
    cds_select: TClientDataSet;
    mm_maintain: TcxMemo;
    e_OP_REFER_NO: TcxTextEdit;
    cds_refer: TClientDataSet;
    ds_refer: TDataSource;
    b_search_refer: TcxButton;
    g_referDBTableView1Column2: TcxGridDBColumn;
    g_referDBTableView1Column3: TcxGridDBColumn;
    g_referDBTableView1Column4: TcxGridDBColumn;
    procedure rb_referin_stsClick(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure e_op_hn_localPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure b_addClick(Sender: TObject);
    procedure b_editClick(Sender: TObject);
    procedure b_cancelClick(Sender: TObject);
    procedure b_search_referClick(Sender: TObject);
    procedure g_referDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure e_refer_no_sKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    fCase_refer: TStringList;
    fop_hn: string;
    fvt_no: integer;
    fvt_date: TDatetime;
    PX: PPT;
    FNav: TNevigator;
    procedure GetDB;
    procedure GetDBDOC;
  end;

var
  FrmRefer: TFrmRefer;

//function ShowRefer(App:TApplication): boolean ; stdcall;//; connect: TSocketConnection; PathDatabase: Pchar): boolean; stdcall;

implementation

uses SearchUnit;

{$R *.dfm}

{function ShowRefer(App: TApplication):boolean; stdcall; //; connect: TSocketConnection; PathDatabase: Pchar): boolean;
begin
  FrmRefer := TFrmRefer.Create(nil);
  //App.CreateForm(TfrmSeach, frmSeach);
  FrmRefer.ShowModal;
  FrmRefer.Free;
end;}

procedure TFrmRefer.rb_referin_stsClick(Sender: TObject);
begin
  e_dr_refer.Top := 354;
  e_dr_refer.Left := 8;
  hbe_dr_cd.Top := 354;
  hbe_dr_cd.Left := 8;
  e_dr_des.Top := 354;
  e_dr_des.Left := 8+hbe_dr_cd.Width+3;
  if rb_referin_sts.Checked then
  begin
    e_dr_refer.Visible := true;
    hbe_dr_cd.Visible := false;
    e_dr_des.Visible := false;
    //e_ptname.Enabled := true;
    e_sex.Enabled := true;
    //e_op_hn_local.Enabled := false;
    //e_OP_REFER_NO.Enabled := false;
  end
  else
  begin
    e_dr_refer.Visible := false;
    hbe_dr_cd.Visible := true;
    e_dr_des.Visible := true;
    //e_ptname.Enabled := false;
    //e_op_hn_local.Enabled := true;
    //e_OP_REFER_NO.Enabled := false;
  end;
end;

procedure TFrmRefer.b_saveClick(Sender: TObject);
var
  s: string;
  cds: TClientDataSet;
  V: OleVariant;
  Referno{, inout}: string;
begin
  if trim(hbe_hospital_cd.Text)='' then
  begin
    MessageDlg('กรุณาคีย์สถานพยาบาล', mtWarning, [mbOK], 0);
    hbe_hospital_cd.SetFocus;
    exit;
  end;
  if rb_referout_sts.Checked then
    if trim(hbe_dr_cd.Text)='' then
    begin
      MessageDlg('กรุณาคีย์ชื่อแพทย์', mtWarning, [mbOK], 0);
      hbe_dr_cd.SetFocus;
      exit;
    end;
  if trim(de_refer.Text)='' then
  begin
    MessageDlg('กรุณาคีย์วันที่ Refer ด้วย', mtWarning, [mbOK], 0);
    cxPageControl3.ActivePageIndex := 0;
    de_refer.SetFocus;
    exit;
  end;
  cds := TClientDataSet.Create(nil);
  cds.RemoteServer := cds_insert.RemoteServer;
  cds.ProviderName := 'dsp_cmd';

  if FNav=ntAdd then
  begin
    V := cds_genno.DataRequest(VarArrayOf(['GENARATE_FULL', user.pb_cmp_cd, 'REFERNO', 'YYYYNNNNNN']));
    V := trim(V[0]);
    Referno := VarToStr(V);
    try
      //cds.RemoteServer := cds_insert.RemoteServer;
      //cds.ProviderName := 'dsp_cmd';
      begin
        cds.CommandText := '';
        cds.Close;
        s := 'insert into PBT_REFER (PB_CMP_CD, OP_HN, OP_VT_NO, '+
             'OP_VT_DATE, OP_REFER_NO, '+
             'PB_REFER_DATE, OP_REFER_HOSPITAL_NEAR, OP_REFER_CMP_CD, '+
             'OP_REFER_HISTORY, OP_REFER_DIAGNOSES, OP_REFER_TREATMENT, '+
             'OP_CASE_REFER_CD, OP_CASE_REFER_OTHER, '+
             'OP_REFER_OUT_DR_CD, OP_REFER_IN_DR_DES, ';
        if trim(de_return_refer.Text)<>'' then
          s := s+'OP_REFER_RETURN_DATE, ';
        s := s+
             'op_consider_disease, op_refer_maintain, op_refer_lab, '+
             'op_refer_consider, op_dr_cd, op_other, PB_USER_CREATE, '+
             'PB_USER_LAST, PB_USER_NOW, OP_INOUT, '+
             'OP_STS1, OP_STS2, OP_STS3, OP_STS4, OP_STS5)values('+
             ':PB_CMP_CD, :OP_HN, :OP_VT_NO, '+
             ':OP_VT_DATE, :OP_REFER_NO,'+
             ':PB_REFER_DATE, :OP_REFER_HOSPITAL_NEAR, :OP_REFER_CMP_CD, '+
             ':OP_REFER_HISTORY, :OP_REFER_DIAGNOSES, :OP_REFER_TREATMENT, '+
             ':OP_CASE_REFER_CD, :OP_CASE_REFER_OTHER, '+
             ':OP_REFER_OUT_DR_CD, :OP_REFER_IN_DR_DES, ';
        if trim(de_return_refer.Text)<>'' then     
          s := s+ ':OP_REFER_RETURN_DATE, ';
        s := s+
             ':op_consider_disease, :op_refer_maintain, :op_refer_lab, '+
             ':op_refer_consider, :op_dr_cd, :op_other, :PB_USER_CREATE, '+
             ':PB_USER_LAST, :PB_USER_NOW, :OP_INOUT, '+
             ':OP_STS1, :OP_STS2, :OP_STS3, :OP_STS4, :OP_STS5) ';

        cds.CommandText := s;
        cds.Params.ParamByName('PB_CMP_CD').AsString := User.pb_cmp_cd;
        cds.Params.ParamByName('OP_HN').AsString := fop_hn;
        cds.Params.ParamByName('OP_VT_NO').AsInteger := fvt_no;

        cds.Params.ParamByName('OP_VT_DATE').AsDateTime := fvt_date;
        cds.Params.ParamByName('OP_REFER_NO').AsString := Referno;
        {if rb_referin_sts.Checked then
          inout := 'I'
        else
          inout := 'O';}
        //cds.Params.ParamByName('OP_INOUT').AsString := inout;

        cds.Params.ParamByName('PB_REFER_DATE').AsDateTime := de_refer.Date;
        cds.Params.ParamByName('OP_REFER_HOSPITAL_NEAR').AsString := e_HOSPITAL_NEAR.Text;
        cds.Params.ParamByName('OP_REFER_CMP_CD').AsString := hbe_hospital_cd.Text;
    
        cds.Params.ParamByName('OP_REFER_HISTORY').AsString := (mm_op_refer_history.Text);
        cds.Params.ParamByName('OP_REFER_DIAGNOSES').AsString := (mm_op_refer_diagnoses.Text);
        cds.Params.ParamByName('OP_REFER_TREATMENT').AsString := (mm_op_refer_treatment.Text);

        cds.Params.ParamByName('OP_CASE_REFER_CD').AsString := fCase_refer[cb_case_refer.ItemIndex];
        cds.Params.ParamByName('OP_CASE_REFER_OTHER').AsString := e_case_refer_other.Text;

        if rb_referin_sts.Checked then
        begin
          cds.Params.ParamByName('OP_REFER_IN_DR_DES').AsString := e_dr_refer.Text;
          cds.Params.ParamByName('OP_REFER_OUT_DR_CD').AsString := '';
        end
        else
        begin
          cds.Params.ParamByName('OP_REFER_OUT_DR_CD').AsString := hbe_dr_cd.Text;
          cds.Params.ParamByName('OP_REFER_IN_DR_DES').AsString := '';
        end;
        if trim(de_return_refer.Text)<>'' then
          cds.Params.ParamByName('OP_REFER_RETURN_DATE').AsDateTime := de_return_refer.Date;
    
        cds.Params.ParamByName('op_consider_disease').AsString := e_op_consider_disease.Text;
        cds.Params.ParamByName('op_refer_maintain').AsString := (mm_maintain.Text);
        cds.Params.ParamByName('op_refer_lab').AsString := (mm_lab.Text);

        cds.Params.ParamByName('op_refer_consider').AsString := (mm_consider_ref.Text);
        cds.Params.ParamByName('op_dr_cd').AsString := hbe_dr_cd1.Text;
        cds.Params.ParamByName('op_other').AsString := (mm_other.Text);

        cds.Params.ParamByName('PB_USER_CREATE').AsString := user.pb_user_cd;
        cds.Params.ParamByName('PB_USER_LAST').AsString := user.pb_user_cd;
        cds.Params.ParamByName('PB_USER_NOW').AsString := user.pb_user_cd;
        if rb_referout_sts.Checked then
          cds.Params.ParamByName('OP_INOUT').AsString := 'O'
        else
          cds.Params.ParamByName('OP_INOUT').AsString := 'I';

        if cb_a.Checked then
          cds.Params.ParamByName('OP_STS1').AsString := 'Y'
        else
          cds.Params.ParamByName('OP_STS1').AsString := 'N';

        if cb_b.Checked then
          cds.Params.ParamByName('OP_STS2').AsString := 'Y'
        else
          cds.Params.ParamByName('OP_STS2').AsString := 'N';

        if cb_c.Checked then
          cds.Params.ParamByName('OP_STS3').AsString := 'Y'
        else
          cds.Params.ParamByName('OP_STS3').AsString := 'N';

        if cb_d.Checked then
          cds.Params.ParamByName('OP_STS4').AsString := 'Y'
        else
          cds.Params.ParamByName('OP_STS4').AsString := 'N';

        if cb_disease_sts.Checked then
          cds.Params.ParamByName('OP_STS5').AsString := 'Y'
        else
          cds.Params.ParamByName('OP_STS5').AsString := 'N';

        cds.Execute;
      end;
    finally
      cds.Free;
    end;
  end
  else
  if FNav=ntEdit then
  begin
    try
      s := 'update PBT_REFER set '+
           'OP_REFER_HOSPITAL_NEAR=:OP_REFER_HOSPITAL_NEAR, '+
           'OP_REFER_CMP_CD=:OP_REFER_CMP_CD, '+
           
           'OP_REFER_HISTORY=:OP_REFER_HISTORY, '+
           'OP_REFER_DIAGNOSES=:OP_REFER_DIAGNOSES, '+
           'OP_REFER_TREATMENT=:OP_REFER_TREATMENT, '+
           
           'OP_CASE_REFER_CD=:OP_CASE_REFER_CD, '+
           'OP_CASE_REFER_OTHER=:OP_CASE_REFER_OTHER, '+
           
           'OP_REFER_OUT_DR_CD=:OP_REFER_OUT_DR_CD, '+
           'OP_REFER_IN_DR_DES=:OP_REFER_IN_DR_DES, ';
      if trim(de_return_refer.Text)<>'' then
        s := s+'OP_REFER_RETURN_DATE=:OP_REFER_RETURN_DATE, ';        
      s := s+
           'op_consider_disease=:op_consider_disease, '+
           'op_refer_maintain=:op_refer_maintain, '+
           'op_refer_lab=:op_refer_lab, '+
           
           'op_refer_consider=:op_refer_consider, '+
           'op_dr_cd=:op_dr_cd, '+
           'op_other=:op_other, '+
           
           'PB_USER_LAST=PB_USER_CREATE, '+
           'PB_USER_NOW=PB_USER_CREATE, '+
           'OP_STS1=:OP_STS1, '+
           'OP_STS2=:OP_STS2, '+
           'OP_STS3=:OP_STS3, '+
           'OP_STS4=:OP_STS4, '+
           'OP_STS5=:OP_STS5 '+
           'where pb_cmp_cd=:pb_cmp_cd and OP_REFER_NO=:OP_REFER_NO';

      cds.CommandText := s;

      cds.Params.ParamByName('pb_cmp_cd').AsString := user.pb_cmp_cd;
      cds.Params.ParamByName('OP_REFER_NO').AsString := e_OP_REFER_NO.Text;

      cds.Params.ParamByName('OP_REFER_HOSPITAL_NEAR').AsString := e_HOSPITAL_NEAR.Text;
      cds.Params.ParamByName('OP_REFER_CMP_CD').AsString := hbe_hospital_cd.Text;
    
      cds.Params.ParamByName('OP_REFER_HISTORY').AsString := (mm_op_refer_history.Text);
      {cds.Params.ParamByName('OP_REFER_DIAGNOSES').AsMemo := String(mm_op_refer_diagnoses.Lines.GetText);
      cds.Params.ParamByName('OP_REFER_TREATMENT').AsMemo := String(mm_op_refer_treatment.Lines.GetText);}
      cds.Params.ParamByName('OP_REFER_DIAGNOSES').AsString := (mm_op_refer_diagnoses.Text);
      cds.Params.ParamByName('OP_REFER_TREATMENT').AsString := (mm_op_refer_treatment.text);

      cds.Params.ParamByName('OP_CASE_REFER_CD').AsString := fCase_refer[cb_case_refer.ItemIndex];
      cds.Params.ParamByName('OP_CASE_REFER_OTHER').AsString := e_case_refer_other.Text;

      if rb_referin_sts.Checked then
      begin
        cds.Params.ParamByName('OP_REFER_IN_DR_DES').AsString := e_dr_refer.Text;
        cds.Params.ParamByName('OP_REFER_OUT_DR_CD').AsString := '';
      end
      else
      begin
        cds.Params.ParamByName('OP_REFER_OUT_DR_CD').AsString := hbe_dr_cd.Text;
        cds.Params.ParamByName('OP_REFER_IN_DR_DES').AsString := '';
      end;
      if trim(de_return_refer.Text)<>'' then
        cds.Params.ParamByName('OP_REFER_RETURN_DATE').AsDateTime := de_return_refer.Date;
    
      cds.Params.ParamByName('op_consider_disease').AsString := e_op_consider_disease.Text;
      {cds.Params.ParamByName('op_refer_maintain').AsMemo := String(mm_maintain.Lines.GetText);
      cds.Params.ParamByName('op_refer_lab').AsMemo := String(mm_lab.Lines.GetText);}

      cds.Params.ParamByName('op_refer_maintain').AsString := (mm_maintain.Text);
      cds.Params.ParamByName('op_refer_lab').AsString := (mm_lab.Text);

      //cds.Params.ParamByName('op_refer_consider').AsMemo := (mm_consider_ref.Lines.GetText);
      cds.Params.ParamByName('op_refer_consider').AsString := (mm_consider_ref.Text);
      cds.Params.ParamByName('op_dr_cd').AsString := hbe_dr_cd1.Text;
      cds.Params.ParamByName('op_other').AsString := (mm_other.Text);

      //cds.Params.ParamByName('PB_USER_CREATE').AsString := user.pb_user_cd;
      //cds.Params.ParamByName('PB_USER_LAST').AsString := user.pb_user_cd;
      //cds.Params.ParamByName('PB_USER_NOW').AsString := user.pb_user_cd;
      //if rb_referout_sts.Checked then
      //  cds.Params.ParamByName('OP_INOUT').AsString := 'O'
      //else
      //  cds.Params.ParamByName('OP_INOUT').AsString := 'I';

      if cb_a.Checked then
        cds.Params.ParamByName('OP_STS1').AsString := 'Y'
      else
        cds.Params.ParamByName('OP_STS1').AsString := 'N';

      if cb_b.Checked then
        cds.Params.ParamByName('OP_STS2').AsString := 'Y'
      else
        cds.Params.ParamByName('OP_STS2').AsString := 'N';

      if cb_c.Checked then
        cds.Params.ParamByName('OP_STS3').AsString := 'Y'
      else
        cds.Params.ParamByName('OP_STS3').AsString := 'N';

      if cb_d.Checked then
        cds.Params.ParamByName('OP_STS4').AsString := 'Y'
      else
        cds.Params.ParamByName('OP_STS4').AsString := 'N';

      if cb_disease_sts.Checked then
        cds.Params.ParamByName('OP_STS5').AsString := 'Y'
      else
        cds.Params.ParamByName('OP_STS5').AsString := 'N';

      cds.Execute;
      
    finally
      cds.Free;
    end;
  end;
  
  FNav := ntNone;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_cancel.Enabled := false;
  b_save.Enabled := false;
  b_del.Enabled := true;
  g_refer.Enabled := true;
  EnableControl(cxTabSheet7, 0);
  DisableControl(cxGroupBox4, 5);
  DisableControl(cxGroupBox3, 5);
  DisableControl(cxGroupBox5, 5);
  DisableControl(cxTabSheet2, 5);
end;

procedure TFrmRefer.e_op_hn_localPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  frmSeach := TfrmSeach.Create(nil);
  if frmSeach.ShowModal=id_ok then
  begin
    with frmSeach do
    begin
      if cds_search.IsEmpty then
        exit;
      self.e_op_hn_local.Text := cds_search.FieldByName('op_hn_local').AsString;
      fop_hn := cds_search.FieldByName('op_hn').AsString;
      e_ptname.Text := cds_search.FieldByName('ptname').AsString;
      e_sex.Text := cds_search.FieldByName('op_sex').AsString;
      e_ages.Text := cds_search.FieldByName('ages').AsString;
    end;
  end;
  frmSeach.Free;
end;

procedure TFrmRefer.FormCreate(Sender: TObject);
begin
  FNav := ntNone;
  fCase_refer := TStringList.Create;
end;

procedure TFrmRefer.FormDestroy(Sender: TObject);
begin
  //frmSeach.Free;
  fCase_refer.Free;
end;

procedure TFrmRefer.FormShow(Sender: TObject);
var
  S: string;
begin
  cxLookAndFeelController1.Kind := lfOffice11;
  cxLookAndFeelController1.NativeStyle := false;
  cds_mater_cause_refer.CommandText := 'select PBM_REFER_CAUSE_ID, REFER_CAUSE_DESCRIPTION from PBM_REFER_CAUSE order by PBM_REFER_CAUSE_ID';
  cds_mater_cause_refer.Open;
  while not cds_mater_cause_refer.Eof do
  begin
    //cb_case_refer.Properties.Items.Add(cds_mater_cause_refer.FieldByName('PBM_REFER_CAUSE_ID').AsString);
    //cb_case_refer.Properties.Items.Values[cds_mater_cause_refer.FieldByName('PBM_REFER_CAUSE_ID').AsString] := cds_mater_cause_refer.FieldByName('REFER_CAUSE_DESCRIPTION').AsString;    
    cb_case_refer.Properties.Items.Add(cds_mater_cause_refer.FieldByName('REFER_CAUSE_DESCRIPTION').AsString);
    fCase_refer.Add(cds_mater_cause_refer.FieldByName('PBM_REFER_CAUSE_ID').AsString);
    cds_mater_cause_refer.Next;
  end;
  cb_case_refer.ItemIndex := 0;
  cds_mater_cause_refer.Close;

  if PX^.op_vt_no>0 then
  begin
    S := 'select * from PBT_REFER where op_hn='''+
      PX^.op_hn+''' and op_vt_no='+Inttostr(PX^.op_vt_no)+
      ' and op_vt_date='''+FormatDateTime('yyyy-mm-dd 00:00:00', px^.op_vt_date)+
      ''' and pb_cmp_cd='''+user.pb_cmp_cd+'''';
    cds_ks.Close;
    cds_ks.CommandText := S;
    cds_ks.Open;
    if cds_ks.IsEmpty then
    begin
      S := 'select * from v_refer_search where op_hn='''+
        PX^.op_hn+''' and op_vt_no='+Inttostr(PX^.op_vt_no)+
        ' and op_vt_date='''+FormatDateTime('yyyy-mm-dd 00:00:00', px^.op_vt_date)+
        ''' and pb_cmp_cd='''+user.pb_cmp_cd+'''';
      cds_ks.Close;
      cds_ks.CommandText := S;
      cds_ks.Open;
      self.e_op_hn_local.Text := cds_ks.FieldByName('op_hn_local').AsString;
      fop_hn := cds_ks.FieldByName('op_hn').AsString;
      fvt_no := cds_ks.FieldByName('op_vt_no').AsInteger;
      fvt_date := cds_ks.FieldByName('op_vt_date').AsDateTime;
      e_ptname.Text := cds_ks.FieldByName('ptname').AsString;
      e_sex.Text := cds_ks.FieldByName('op_sex').AsString;
      e_ages.Text := cds_ks.FieldByName('ages').AsString;
      hbe_dr_cd1.HISProperties.CommandDef := 'EM_CMP_CD='''+user.pb_cmp_cd+'''';
      hbe_dr_cd.HISProperties.CommandDef := 'EM_CMP_CD='''+user.pb_cmp_cd+'''';
      cds_ks.Close;
      b_addClick(nil);
    end
    else
    begin
      GetDB;
      b_editClick(nil);
    end;
  end;

end;

procedure TFrmRefer.b_addClick(Sender: TObject);
begin
  FNav := ntAdd;
  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_cancel.Enabled := true;
  b_save.Enabled := true;
  b_del.Enabled := false;
  g_refer.Enabled := false;
  DisableControl(cxTabSheet7, 0);
  EnableControl(cxGroupBox4, 5);
  EnableControl(cxGroupBox3, 5);
  EnableControl(cxGroupBox5, 5);
  EnableControl(cxTabSheet2, 5); 
end;

procedure TFrmRefer.b_editClick(Sender: TObject);
begin
  FNav := ntEdit;
  b_add.Enabled := false;
  b_edit.Enabled := false;
  b_cancel.Enabled := true;
  b_save.Enabled := true;
  b_del.Enabled := false;
  rb_referin_sts.Enabled := false;
  rb_referout_sts.Enabled := false;
  g_refer.Enabled := false;
  DisableControl(cxTabSheet7, 0);
  EnableControl(cxGroupBox4, 5);
  EnableControl(cxGroupBox3, 5);
  EnableControl(cxGroupBox5, 5);
  EnableControl(cxTabSheet2, 5);
end;

procedure TFrmRefer.b_cancelClick(Sender: TObject);
begin
  FNav := ntNone;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_cancel.Enabled := false;
  b_save.Enabled := false;
  b_del.Enabled := true;
  rb_referin_sts.Enabled := true;
  rb_referout_sts.Enabled := true;
  g_refer.Enabled := true;
  EnableControl(cxTabSheet7, 0);
  DisableControl(cxGroupBox4, 5);
  DisableControl(cxGroupBox3, 5);
  DisableControl(cxGroupBox5, 5);
  DisableControl(cxTabSheet2, 5);
  e_refer_no_s.SetFocus;
end;

procedure TFrmRefer.GetDB;
var
  S{, op_hn}: string;
  //op_vt_date: TDatetime;
  //op_vt_no: integer;
begin
  //op_hn := cds_ks.FieldByName('OP_HN').AsString;
  //op_vt_date := cds_ks.FieldByName('op_vt_date').AsDateTime;
  //op_vt_no := cds_ks.FieldByName('op_vt_no').AsInteger;
  cds_select.ProviderName := 'dsp_cmd';
  S := 'select * from v_refer where op_hn='''+cds_ks.FieldByName('OP_HN').AsString+
       ''' and op_vt_date='''+FormatDateTime('yyyy-mm-dd 00:00:00', cds_ks.FieldByName('op_vt_date').AsDateTime)+
       ''' and op_vt_no='+cds_ks.FieldByName('op_vt_no').AsString;
  cds_select.CommandText := S;
  cds_select.Open;
  //if rb_referin_sts.

  if cds_select.FieldByName('OP_INOUT').AsString='I' then
    rb_referin_sts.Checked := true
  else
    rb_referout_sts.Checked := true;

  e_OP_REFER_NO.Text := cds_select.FieldByName('OP_REFER_NO').AsString;
  e_HOSPITAL_NEAR.Text := cds_select.FieldByName('OP_REFER_HOSPITAL_NEAR').AsString;
  hbe_hospital_cd.Text := cds_select.FieldByName('OP_REFER_CMP_CD').AsString;
  e_op_hn_local.Text := cds_select.FieldByName('OP_HN_LOCAL').AsString;
  e_ptname.Text := cds_select.FieldByName('PTNAME').AsString;
  e_sex.Text := cds_select.FieldByName('OP_SEX').AsString;
  e_ages.Text := cds_select.FieldByName('AGES').AsString;  
  
  //hbe_hospital_cd.get
  mm_op_refer_history.Text := cds_select.FieldByName('OP_REFER_HISTORY').AsString;
  mm_op_refer_diagnoses.Text := cds_select.FieldByName('OP_REFER_DIAGNOSES').AsString;
  mm_op_refer_treatment.Text := cds_select.FieldByName('OP_REFER_TREATMENT').AsString;
  //cb_case_refer.ItemIndex := fCase_refer.IndexOf(cds_select.FieldByName('OP_CASE_REFER_CD').AsString);  
  e_case_refer_other.Text := cds_select.FieldByName('OP_CASE_REFER_OTHER').AsString;
  cb_case_refer.ItemIndex :=  cds_select.FieldByName('OP_CASE_REFER_CD').AsInteger;
  if rb_referout_sts.Checked then
    hbe_dr_cd.Text := cds_select.FieldByName('OP_REFER_OUT_DR_CD').AsString
  else
    e_dr_refer.Text := cds_select.FieldByName('OP_REFER_IN_DR_DES').AsString;
  de_return_refer.Date := cds_select.FieldByName('OP_REFER_RETURN_DATE').AsDateTime;

  de_refer.Date := cds_select.FieldByName('PB_REFER_DATE').AsDateTime;
  e_op_consider_disease.Text := cds_select.FieldByName('OP_CONSIDER_DISEASE').AsString;
  mm_maintain.text := cds_select.FieldByName('OP_REFER_MAINTAIN').AsString;
  mm_lab.text := cds_select.FieldByName('OP_REFER_LAB').AsString;
  mm_consider_ref.text := cds_select.FieldByName('OP_REFER_CONSIDER').AsString;
  hbe_dr_cd1.text := cds_select.FieldByName('OP_DR_CD').AsString;
  mm_other.text := cds_select.FieldByName('OP_OTHER').AsString;

  if cds_select.FieldByName('OP_STS1').AsString='Y' then
    cb_a.Checked := true
  else
    cb_a.Checked := false;

  if cds_select.FieldByName('OP_STS2').AsString='Y' then
    cb_b.Checked := true
  else
    cb_b.Checked := false;

  if cds_select.FieldByName('OP_STS3').AsString='Y' then
    cb_c.Checked := true
  else
    cb_c.Checked := false;

  if cds_select.FieldByName('OP_STS4').AsString='Y' then
    cb_d.Checked := true
  else
    cb_d.Checked := false;

  if cds_select.FieldByName('OP_STS5').AsString='Y' then
    cb_disease_sts.Checked := true
  else
    cb_disease_sts.Checked := false;
  hbe_hospital_cd.ExitControl;
  hbe_dr_cd.ExitControl;
  hbe_dr_cd1.ExitControl;
  //de_return_refer.Date := cds_select.FieldByName('OP_REFER_RETURN_DATE').AsDateTime;
  
end;

procedure TFrmRefer.b_search_referClick(Sender: TObject);
var
  s: string;
begin
  if trim(e_refer_no_s.Text)='' then
    if trim(e_op_hn_local_s.Text)='' then
      if trim(de_refer_date_s.Text)='' then
        if trim(e_name_s.Text)='' then
          if trim(e_sname_s.Text)='' then
          begin
            MessageDlg('ต้องคีย์ข้อมูลการค้าหาก่อน', mtWarning, [mbOK], 0);
            exit;
          end; 
  if trim(e_refer_no_s.Text)<>'' then
  begin
    s := 'select * from v_refer_doc '+
         {'select a.op_refer_no, a.op_hn, a.PB_REFER_DATE, a.op_vt_date, a.OP_VT_NO, '+
         '(b.PB_PFX_DES||'' ''||b.op_name||'' ''||b.op_sname) as ptname, b.op_name, b.op_sname, c.op_hn_local '+
         'a.'
         'from '+
         'PBT_REFER a '+
         'left join opm_pt b on(b.op_hn=a.op_hn) '+
         'left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn) '+}
         'where op_refer_no='+QtdStr(e_refer_no_s.Text, '');         

    cds_refer.Close;
    cds_refer.CommandText := S;
    cds_refer.Open;
  end
  else
  begin
    if trim(e_op_hn_local_s.Text)<>'' then
    begin    
      if trim(de_refer_date_s.Text)<>'' then
      begin
        s := {'select a.op_refer_no, a.op_hn, a.PB_REFER_DATE, a.op_vt_date, a.OP_VT_NO, '+
         '(b.PB_PFX_DES||'' ''||b.op_name||'' ''||b.op_sname) as ptname, b.op_name, b.op_sname, c.op_hn_local '+
         'from '+
         'PBT_REFER a '+
         'left join opm_pt b on(b.op_hn=a.op_hn) '+
         'left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn) '+}
         'select * from v_refer_doc '+
         'where op_hn_local='+QtdStr(e_op_hn_local_s.Text, ' and PB_REFER_DATE=')+QtdBDMY_WO_TIME(de_refer_date_s.date, '');
        cds_refer.Close;
        cds_refer.CommandText := S;
        cds_refer.Open;
      end
      else
      begin
        s := {'select a.op_refer_no, a.op_hn, a.PB_REFER_DATE, a.op_vt_date, a.OP_VT_NO, '+
         '(b.PB_PFX_DES||'' ''||b.op_name||'' ''||b.op_sname) as ptname, b.op_name, b.op_sname, c.op_hn_local '+
         'from '+
         'PBT_REFER a '+
         'left join opm_pt b on(b.op_hn=a.op_hn) '+
         'left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn) '+}
         'select * from v_refer_doc '+
         'where op_hn_local='+QtdStr(e_op_hn_local_s.Text, '');
        cds_refer.Close;
        cds_refer.CommandText := S;
        cds_refer.Open;
      end;
    end
    else
    begin
      s := 'select * from v_refer_doc '+
         {'select a.op_refer_no, a.op_hn, a.PB_REFER_DATE, a.op_vt_date, a.OP_VT_NO, '+
         '(b.PB_PFX_DES||'' ''||b.op_name||'' ''||b.op_sname) as ptname, b.op_name, b.op_sname, c.op_hn_local '+
         'from '+
         'PBT_REFER a '+
         'left join opm_pt b on(b.op_hn=a.op_hn) '+
         'left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn) '+}
         'where op_name like '+QtdStr('%'+trim(e_name_s.Text)+'%', ' or op_sname like ')+
         QtdStr('%'+trim(e_sname_s.Text)+'%', ''); 
      cds_refer.Close;
      cds_refer.CommandText := S;
      cds_refer.Open;
    end;
  end;
end;

procedure TFrmRefer.GetDBDOC;
var
  s: string;
begin
  //op_hn := cds_ks.FieldByName('OP_HN').AsString;
  //op_vt_date := cds_ks.FieldByName('op_vt_date').AsDateTime;
  //op_vt_no := cds_ks.FieldByName('op_vt_no').AsInteger;
  cds_select.Close;
  cds_select.ProviderName := 'dsp_cmd';
  S := 'select * from v_refer where op_hn='''+cds_refer.FieldByName('OP_HN').AsString+
       ''' and op_vt_date='''+FormatDateTime('yyyy-mm-dd 00:00:00', cds_refer.FieldByName('op_vt_date').AsDateTime)+
       ''' and op_vt_no='+cds_refer.FieldByName('op_vt_no').AsString;
  cds_select.CommandText := S;
  cds_select.Open;
  //if rb_referin_sts.

  if cds_select.FieldByName('OP_INOUT').AsString='I' then
    rb_referin_sts.Checked := true
  else
    rb_referout_sts.Checked := true;

  e_OP_REFER_NO.Text := cds_select.FieldByName('OP_REFER_NO').AsString;
  e_HOSPITAL_NEAR.Text := cds_select.FieldByName('OP_REFER_HOSPITAL_NEAR').AsString;
  hbe_hospital_cd.Text := cds_select.FieldByName('OP_REFER_CMP_CD').AsString;
  e_op_hn_local.Text := cds_select.FieldByName('OP_HN_LOCAL').AsString;
  e_ptname.Text := cds_select.FieldByName('PTNAME').AsString;
  e_sex.Text := cds_select.FieldByName('OP_SEX').AsString;
  e_ages.Text := cds_select.FieldByName('AGES').AsString;  
  
  //hbe_hospital_cd.get
  mm_op_refer_history.Text := cds_select.FieldByName('OP_REFER_HISTORY').AsString;
  mm_op_refer_diagnoses.Text := cds_select.FieldByName('OP_REFER_DIAGNOSES').AsString;
  mm_op_refer_treatment.Text := cds_select.FieldByName('OP_REFER_TREATMENT').AsString;
  //cb_case_refer.ItemIndex := fCase_refer.IndexOf(cds_select.FieldByName('OP_CASE_REFER_CD').AsString);  
  e_case_refer_other.Text := cds_select.FieldByName('OP_CASE_REFER_OTHER').AsString;
  cb_case_refer.ItemIndex :=  cds_select.FieldByName('OP_CASE_REFER_CD').AsInteger;
  if rb_referout_sts.Checked then
    hbe_dr_cd.Text := cds_select.FieldByName('OP_REFER_OUT_DR_CD').AsString
  else
    e_dr_refer.Text := cds_select.FieldByName('OP_REFER_IN_DR_DES').AsString;
  de_return_refer.Date := cds_select.FieldByName('OP_REFER_RETURN_DATE').AsDateTime;

  de_refer.Date := cds_select.FieldByName('PB_REFER_DATE').AsDateTime;
  e_op_consider_disease.Text := cds_select.FieldByName('OP_CONSIDER_DISEASE').AsString;
  mm_maintain.text := cds_select.FieldByName('OP_REFER_MAINTAIN').AsString;
  mm_lab.text := cds_select.FieldByName('OP_REFER_LAB').AsString;
  mm_consider_ref.text := cds_select.FieldByName('OP_REFER_CONSIDER').AsString;
  hbe_dr_cd1.text := cds_select.FieldByName('OP_DR_CD').AsString;
  mm_other.text := cds_select.FieldByName('OP_OTHER').AsString;

  if cds_select.FieldByName('OP_STS1').AsString='Y' then
    cb_a.Checked := true
  else
    cb_a.Checked := false;

  if cds_select.FieldByName('OP_STS2').AsString='Y' then
    cb_b.Checked := true
  else
    cb_b.Checked := false;

  if cds_select.FieldByName('OP_STS3').AsString='Y' then
    cb_c.Checked := true
  else
    cb_c.Checked := false;

  if cds_select.FieldByName('OP_STS4').AsString='Y' then
    cb_d.Checked := true
  else
    cb_d.Checked := false;

  if cds_select.FieldByName('OP_STS5').AsString='Y' then
    cb_disease_sts.Checked := true
  else
    cb_disease_sts.Checked := false;
  hbe_hospital_cd.ExitControl;
  hbe_dr_cd.ExitControl;
  hbe_dr_cd1.ExitControl;
  //de_return_refer.Date := cds_select.FieldByName('OP_REFER_RETURN_DATE').AsDateTime;

end;

procedure TFrmRefer.g_referDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  GetDBDOC;
  FNav := ntNone;
  b_add.Enabled := true;
  b_edit.Enabled := true;
  b_cancel.Enabled := false;
  b_save.Enabled := false;
end;

procedure TFrmRefer.e_refer_no_sKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //NextKeyEnter(Self.Parent.Handle, Key, Shift);
  if not (ssShift in Shift) then
    if not (ssAlt in Shift)  then
      if not (ssCtrl in Shift)    then
        case key of
          VK_RETURN: begin
                       b_search_referClick(nil);
                     end;
        end;

end;

end.
