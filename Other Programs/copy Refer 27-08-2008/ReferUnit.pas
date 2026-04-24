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
  cxLookAndFeelPainters, cxButtons, DBClient, MConnect, SConnect, commonkhs;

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
    e_en_home: TcxTextEdit;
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
    rb_referin_s: TcxRadioButton;
    rb_referout_s: TcxRadioButton;
    Label17: TLabel;
    de_refer_date_s: TcxDateEdit;
    Label18: TLabel;
    cxDateEdit2: TcxDateEdit;
    cb_a: TcxCheckBox;
    cxCheckBox1: TcxCheckBox;
    cxCheckBox2: TcxCheckBox;
    cxCheckBox3: TcxCheckBox;
    cb_disease_sts: TcxCheckBox;
    hbe_hospital_cd: THisButtonEdit;
    e_hospital_des: TcxTextEdit;
    cb_case_refer: TcxComboBox;
    hbe_dr_cd: THisButtonEdit;
    hbe_dr_des: TcxTextEdit;
    cxGroupBox5: TcxGroupBox;
    Label19: TLabel;
    de_return_refer: TcxDateEdit;
    Label20: TLabel;
    e_consider: TcxTextEdit;
    Label21: TLabel;
    mm_maintain: TcxMemo;
    Label22: TLabel;
    mm_lab: TcxMemo;
    mm_consider_ref: TcxMemo;
    Label23: TLabel;
    Label24: TLabel;
    HisButtonEdit1: THisButtonEdit;
    cxTextEdit2: TcxTextEdit;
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
    e_OP_REFER_NO: TcxButtonEdit;
    e_op_hn_local: TcxButtonEdit;
    cds_insert: TClientDataSet;
    sc_connect: TSocketConnection;
    cds_select: TClientDataSet;
    ds_select: TDataSource;
    cds_selectROWORDER: TFloatField;
    cds_selectPB_CMP_CD: TStringField;
    cds_selectOP_HN: TStringField;
    cds_selectOP_REFER_NO: TStringField;
    cds_selectIP_AN: TStringField;
    cds_selectPTNAME: TStringField;
    cds_selectOP_VISIT_NO: TIntegerField;
    cds_selectOP_VISIT_DATE: TDateField;
    cds_selectOP_ASGN_NO: TIntegerField;
    cds_selectOP_ASGN_DATE: TDateField;
    cds_selectPB_REFER_IO: TStringField;
    cds_selectPB_REFER_DATE: TDateField;
    cds_selectOP_REFER_FROM_CMP_CD: TStringField;
    cds_selectOP_REFER_IN_CMP_DES: TStringField;
    cds_selectOP_REFER_HISTORY: TMemoField;
    cds_selectOP_REFER_DIAGNOSES: TMemoField;
    cds_selectOP_REFER_TREATMENT: TMemoField;
    cds_selectOP_CASE_REFER: TStringField;
    cds_selectOP_CASE_REFER_OTHER: TStringField;
    cds_selectOP_REFER_OUT_STS: TStringField;
    cds_selectOP_REFER_OUT_DR_CD: TStringField;
    cds_selectOP_REFER_IN_STS: TStringField;
    cds_selectOP_REFER_IN_DR_CD: TStringField;
    cds_selectOP_IN_CONTAGIOUS_DISEASE_STS: TStringField;
    cds_selectOP_IN_CONTAGIOUS_DISEASE: TMemoField;
    cds_selectOP_OUT_CONTAGIOUS_DISEASE_STS: TStringField;
    cds_selectOP_OUT_CONTAGIOUS_DISEASE: TMemoField;
    cds_selectPB_USER_CREATE: TStringField;
    cds_selectPB_USER_LAST: TStringField;
    cds_selectPB_USER_NOW: TStringField;
    cds_selectPB_NOW: TDateTimeField;
    cds_insertROWORDER: TFloatField;
    cds_insertPB_CMP_CD: TStringField;
    cds_insertOP_HN: TStringField;
    cds_insertOP_REFER_NO: TStringField;
    cds_insertIP_AN: TStringField;
    cds_insertPTNAME: TStringField;
    cds_insertOP_VISIT_NO: TIntegerField;
    cds_insertOP_VISIT_DATE: TDateField;
    cds_insertOP_ASGN_NO: TIntegerField;
    cds_insertOP_ASGN_DATE: TDateField;
    cds_insertPB_REFER_IO: TStringField;
    cds_insertPB_REFER_DATE: TDateField;
    cds_insertOP_REFER_FROM_CMP_CD: TStringField;
    cds_insertOP_REFER_IN_CMP_DES: TStringField;
    cds_insertOP_REFER_HISTORY: TMemoField;
    cds_insertOP_REFER_DIAGNOSES: TMemoField;
    cds_insertOP_REFER_TREATMENT: TMemoField;
    cds_insertOP_CASE_REFER: TStringField;
    cds_insertOP_CASE_REFER_OTHER: TStringField;
    cds_insertOP_REFER_OUT_STS: TStringField;
    cds_insertOP_REFER_OUT_DR_CD: TStringField;
    cds_insertOP_REFER_IN_STS: TStringField;
    cds_insertOP_REFER_IN_DR_CD: TStringField;
    cds_insertOP_IN_CONTAGIOUS_DISEASE_STS: TStringField;
    cds_insertOP_IN_CONTAGIOUS_DISEASE: TMemoField;
    cds_insertOP_OUT_CONTAGIOUS_DISEASE_STS: TStringField;
    cds_insertOP_OUT_CONTAGIOUS_DISEASE: TMemoField;
    cds_insertPB_USER_CREATE: TStringField;
    cds_insertPB_USER_LAST: TStringField;
    cds_insertPB_USER_NOW: TStringField;
    cds_insertPB_NOW: TDateTimeField;
    cds_datatimeserver: TClientDataSet;
    procedure rb_referin_stsClick(Sender: TObject);
    procedure b_saveClick(Sender: TObject);
    procedure e_op_hn_localPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    fop_hn: string;
  end;

var
  FrmRefer: TFrmRefer;

function ShowRefer(App:Application; connect: TSocketConnection; PathDatabase: Pchar);

implementation

uses SearchUnit;

{$R *.dfm}

function ShowRefer(App:Application; connect: TSocketConnection; PathDatabase: Pchar);
begin

end;

procedure TFrmRefer.rb_referin_stsClick(Sender: TObject);
begin
  e_dr_refer.Top := 354;
  e_dr_refer.Left := 8;
  hbe_dr_cd.Top := 354;
  hbe_dr_cd.Left := 8;
  hbe_dr_des.Top := 354;
  hbe_dr_des.Left := 8+hbe_dr_cd.Width+3;
  if rb_referin_sts.Checked then
  begin
    e_dr_refer.Visible := true;
    hbe_dr_cd.Visible := false;
    hbe_dr_des.Visible := false;
    //e_ptname.Enabled := true;
    e_sex.Enabled := true;
    //e_op_hn_local.Enabled := false;
    //e_OP_REFER_NO.Enabled := false;
  end
  else
  begin
    e_dr_refer.Visible := false;
    hbe_dr_cd.Visible := true;
    hbe_dr_des.Visible := true;
    //e_ptname.Enabled := false;
    //e_op_hn_local.Enabled := true;
    //e_OP_REFER_NO.Enabled := false;
  end;
end;

procedure TFrmRefer.b_saveClick(Sender: TObject);
var
  s: string;
begin
  if rb_referin_sts.Checked then
  begin
    s := 'insert into DB2ADMIN.PBT_REFER (PB_CMP_CD, OP_REFER_NO, '+
         'PTNAME'+
         'PB_REFER_IO, PB_REFER_DATE, OP_REFER_FROM_CMP_CD, '+
         'OP_REFER_IN_CMP_DES, OP_REFER_HISTORY, OP_REFER_DIAGNOSES, '+
         'OP_REFER_TREATMENT, OP_CASE_REFER, OP_CASE_REFER_OTHER, '+
         'OP_REFER_OUT_STS, OP_REFER_OUT_DR_CD, OP_REFER_IN_STS, '+
         'OP_REFER_IN_DR_CD, OP_IN_CONTAGIOUS_DISEASE_STS, OP_IN_CONTAGIOUS_DISEASE, '+
         'OP_OUT_CONTAGIOUS_DISEASE_STS, OP_OUT_CONTAGIOUS_DISEASE, PB_USER_CREATE, '+
         'PB_USER_LAST, PB_USER_NOW, PB_NOW) '+
         'values (:PB_CMP_CD, :OP_REFER_NO, '+
         ':IP_AN, :PTNAME, :OP_VISIT_NO, '+
         ':OP_VISIT_DATE, :OP_ASGN_NO, :OP_ASGN_DATE, '+
         ':PB_REFER_IO, :PB_REFER_DATE, :OP_REFER_FROM_CMP_CD, '+
         ':OP_REFER_IN_CMP_DES, :OP_REFER_HISTORY, :OP_REFER_DIAGNOSES, '+
         ':OP_REFER_TREATMENT, :OP_CASE_REFER, :OP_CASE_REFER_OTHER, '+
         ':OP_REFER_OUT_STS, :OP_REFER_OUT_DR_CD, :OP_REFER_IN_STS, '+
         ':OP_REFER_IN_DR_CD, :OP_IN_CONTAGIOUS_DISEASE_STS, :OP_IN_CONTAGIOUS_DISEASE, '+
         ':OP_OUT_CONTAGIOUS_DISEASE_STS, :OP_OUT_CONTAGIOUS_DISEASE, :PB_USER_CREATE, '+
         ':PB_USER_LAST, :PB_USER_NOW, :PB_NOW) ';
    cds_insert.CommandText := s;
    cds_insert.Params.ParamByName('PB_CMP_CD').AsString := '';
    //cds_insert.Params.ParamByName('OP_HN').AsString := '';
    cds_insert.Params.ParamByName('OP_REFER_NO').AsString := e_OP_REFER_NO.Text;
    
    //cds_insert.Params.ParamByName('IP_AN').AsString := '';
    cds_insert.Params.ParamByName('PTNAME').AsString := e_ptname.Text;
    //cds_insert.Params.ParamByName('OP_VISIT_NO').AsString := '';

    //cds_insert.Params.ParamByName('OP_VISIT_DATE').AsString := '';
    //cds_insert.Params.ParamByName('OP_ASGN_NO').AsString := '';
    //cds_insert.Params.ParamByName('OP_ASGN_DATE').AsString := '';

    cds_insert.Params.ParamByName('PB_REFER_IO').AsString := 'I';
    cds_insert.Params.ParamByName('PB_REFER_DATE').AsString := '';
    cds_insert.Params.ParamByName('OP_REFER_FROM_CMP_CD').AsString := '';
    
    cds_insert.Params.ParamByName('OP_REFER_IN_CMP_DES').AsString := '';
    cds_insert.Params.ParamByName('OP_REFER_HISTORY').AsString := '';
    cds_insert.Params.ParamByName('OP_REFER_DIAGNOSES').AsString := '';
    
    cds_insert.Params.ParamByName('OP_REFER_TREATMENT').AsString := '';
    cds_insert.Params.ParamByName('OP_CASE_REFER').AsString := '';
    cds_insert.Params.ParamByName('OP_CASE_REFER_OTHER').AsString := '';

    cds_insert.Params.ParamByName('OP_REFER_OUT_STS').AsString := '';
    cds_insert.Params.ParamByName('OP_REFER_OUT_DR_CD').AsString := '';
    cds_insert.Params.ParamByName('OP_REFER_IN_STS').AsString := '';

    cds_insert.Params.ParamByName('OP_REFER_IN_DR_CD').AsString := '';
    cds_insert.Params.ParamByName('OP_IN_CONTAGIOUS_DISEASE_STS').AsString := '';
    cds_insert.Params.ParamByName('OP_IN_CONTAGIOUS_DISEASE').AsString := '';

    cds_insert.Params.ParamByName('OP_OUT_CONTAGIOUS_DISEASE_STS').AsString := '';
    cds_insert.Params.ParamByName('OP_OUT_CONTAGIOUS_DISEASE').AsString := '';
    cds_insert.Params.ParamByName('PB_USER_CREATE').AsString := '';

    cds_insert.Params.ParamByName('PB_USER_LAST').AsString := '';
    cds_insert.Params.ParamByName('PB_USER_NOW').AsString := '';
    cds_insert.Params.ParamByName('PB_NOW').AsString := '';
  end;  
end;

procedure TFrmRefer.e_op_hn_localPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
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
end;

procedure TFrmRefer.FormCreate(Sender: TObject);
begin
  sc_connect.Open;
  user.pb_cmp_cd := '1';
end;

end.
