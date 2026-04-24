unit ARUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxPC, cxLookAndFeels, cxControls, cxTextEdit, cxContainer,
  cxEdit, cxMaskEdit, cxButtonEdit, HisComboBox, StdCtrls, Menus,
  cxLookAndFeelPainters, cxButtons, DB, DBClient, Commonkhs, cxGraphics,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkSide, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinDarkRoom, dxSkinFoggy, dxSkinSeven, dxSkinSharp;

type
  TfrmAR = class(TForm)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label96: TLabel;
    Label130: TLabel;
    Label131: TLabel;
    Label39: TLabel;
    Label43: TLabel;
    Label52: TLabel;
    e_ar_cd1: THisButtonEdit;
    e_right_cd1: THisButtonEdit;
    e_option_right_cd: THisButtonEdit;
    e_old_right_cd: THisButtonEdit;
    e_ar1: TcxTextEdit;
    e_right1: TcxTextEdit;
    e_opinion_right: TcxTextEdit;
    e_old_right: TcxTextEdit;
    e_right2: TcxTextEdit;
    e_right_cd2: THisButtonEdit;
    e_right3: TcxTextEdit;
    e_right_cd3: THisButtonEdit;
    e_right_cd4: THisButtonEdit;
    e_right4: TcxTextEdit;
    e_ar_cd2: THisButtonEdit;
    e_ar2: TcxTextEdit;
    e_ar_cd3: THisButtonEdit;
    e_ar3: TcxTextEdit;
    e_ar_cd4: THisButtonEdit;
    e_ar4: TcxTextEdit;
    e_ar_old_cd: THisButtonEdit;
    cxTextEdit5: TcxTextEdit;
    e_ar_option_right_cd: THisButtonEdit;
    cxTextEdit6: TcxTextEdit;
    b_cancel: TcxButton;
    Label1: TLabel;
    hbe_current_ar_cd: THisButtonEdit;
    hbe_current_rigth_cd: THisButtonEdit;
    cxTextEdit1: TcxTextEdit;
    cxTextEdit2: TcxTextEdit;
    b_ar0: TcxButton;
    cds_show: TClientDataSet;
    ds_show: TDataSource;
    b_ar1: TcxButton;
    b_ar2: TcxButton;
    b_ar3: TcxButton;
    b_ar4: TcxButton;
    b_ar5: TcxButton;
    b_ar6: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure b_ar0Click(Sender: TObject);
    procedure b_ar1Click(Sender: TObject);
    procedure b_ar2Click(Sender: TObject);
    procedure b_ar3Click(Sender: TObject);
    procedure b_ar4Click(Sender: TObject);
    procedure b_ar5Click(Sender: TObject);
    procedure b_ar6Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAR: TfrmAR;

procedure ShowAR(HN, LHN, PTNAME, AN: string; VT_NO, AS_NO: integer; VT_DATE, AS_DATE: TDATETIME);

implementation

uses dmMasterUnit, Contract;

{$R *.dfm}

procedure ShowAR(HN, LHN, PTNAME, AN: string; VT_NO, AS_NO: integer; VT_DATE, AS_DATE: TDATETIME);
var
  S: String;
begin
  S := 'select a.*, b.* from opm_pt_local a '+
       'left join opm_pt b on(b.op_hn=a.op_hn) '+
       'where a.OP_HN_LOCAL='+QtdStr(LHN, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');
  frmAR := TfrmAR.Create(Application);
  try
    with frmAR do
    begin
      cds_show.CommandText := S;
      cds_show.Open;
      
      e_old_right_cd.text := trim(cds_show.fieldbyname('PB_RIGHT_CD').AsString);

      
      e_ar_old_cd.text := trim(cds_show.fieldbyname('OP_AR_RIGHT_CD').AsString);
      e_right_cd1.Text := trim(cds_show.fieldbyname('FN_PAY_CD').AsString);
      e_right_cd2.Text := trim(cds_show.fieldbyname('FN_PAY_CD2').AsString);
      e_right_cd3.Text := trim(cds_show.fieldbyname('FN_PAY_CD3').AsString);
      e_right_cd4.Text := trim(cds_show.fieldbyname('FN_PAY_CD4').AsString);
      e_option_right_cd.Text := trim(cds_show.fieldbyname('FN_PAY_OPTION_CD').AsString);

      e_ar_cd1.Text := trim(cds_show.fieldbyname('op_ar_cd1').AsString);
      e_ar_cd2.Text := trim(cds_show.fieldbyname('op_ar_cd2').AsString);
      e_ar_cd3.Text := trim(cds_show.fieldbyname('op_ar_cd3').AsString);
      e_ar_cd4.Text := trim(cds_show.fieldbyname('op_ar_cd4').AsString);
      e_ar_option_right_cd.Text := trim(cds_show.fieldbyname('OP_AR_OPTION_CD').AsString);
      e_old_right_cd.ExitControl;
      e_ar_old_cd.ExitControl;
      e_right_cd1.ExitControl;
      e_right_cd2.ExitControl;
      e_right_cd3.ExitControl;
      e_right_cd4.ExitControl;
      e_option_right_cd.ExitControl;
      e_ar_cd1.ExitControl;

      e_ar_cd1.ExitControl;
      e_ar_cd2.ExitControl;
      e_ar_cd3.ExitControl;
      e_ar_cd4.ExitControl;
      e_ar_option_right_cd.ExitControl;

      cds_show.Close;

      if AN='' then
      begin
        cds_show.CommandText := 'select FN_PAY_CD, AR_CODE from opt_assign where pb_cmp_cd='''+
          user.pb_cmp_cd+''' and op_hn='''+HN+''' and op_vt_no='+inttostr(VT_NO)+' and op_asgn_no='+
          inttostr(AS_NO)+' and op_vt_date='''+FormatDateTime('yyyy-mm-dd 00:00:00', VT_DATE)+
          ''' and op_asgn_date='''+FormatDateTime('yyyy-mm-dd 00:00:00', AS_DATE)+'''';
        cds_show.Open;
        hbe_current_rigth_cd.Text := trim(cds_show.fieldbyname('FN_PAY_CD').AsString);
        hbe_current_ar_cd.Text := trim(cds_show.fieldbyname('AR_CODE').AsString);
      end
      else
      begin
        cds_show.CommandText := 'select FN_PAY_CD, AR_CODE from IPT_VISIT where ip_cmp_cd='''+
          user.pb_cmp_cd+''' and ip_an='''+AN+'''';
        cds_show.Open;
        hbe_current_rigth_cd.Text := trim(cds_show.fieldbyname('FN_PAY_CD').AsString);
        hbe_current_ar_cd.Text := trim(cds_show.fieldbyname('AR_CODE').AsString);
      end;
      hbe_current_rigth_cd.ExitControl;
      hbe_current_ar_cd.ExitControl;
      cds_show.Close;
      if trim(hbe_current_ar_cd.Text)='' then
      begin
        b_ar0.Enabled := false;
      end;
      
      if trim(e_ar_cd1.Text)='' then
      begin
        b_ar1.Enabled := false;
      end;

      if trim(e_ar_cd2.Text)='' then
      begin
        b_ar2.Enabled := false;
      end;

      if trim(e_ar_cd3.Text)='' then
      begin
        b_ar3.Enabled := false;
      end;

      if trim(e_ar_cd4.Text)='' then
      begin
        b_ar4.Enabled := false;
      end;

      if trim(e_ar_old_cd.Text)='' then
      begin
        b_ar5.Enabled := false;
      end;

      if trim(e_ar_option_right_cd.Text)='' then
      begin
        b_ar6.Enabled := false;
      end;

    end;
    frmAR.ShowModal;
  finally
    frmAR.Free;
  end;    
end;

procedure TfrmAR.FormCreate(Sender: TObject);
begin
  //with frmAR do
    //begin
  {S := 'select a.*, b.* from opm_pt_local a '+
       'left join opm_pt b on(b.op_hn=a.op_hn) '+
       'where a.OP_HN_LOCAL='+QtdStr(LHN, ' and a.pb_cmp_cd=')+QtdStr(user.pb_cmp_cd, '');
  e_old_right_cd.text := trim(cds_show.fieldbyname('PB_RIGHT_CD').AsString);
  e_ar_old_cd.text := trim(cds_show.fieldbyname('OP_AR_RIGHT_CD').AsString);
  e_right_cd1.Text := trim(cds_show.fieldbyname('FN_PAY_CD').AsString);
  e_right_cd2.Text := trim(cds_show.fieldbyname('FN_PAY_CD2').AsString);
  e_right_cd3.Text := trim(cds_show.fieldbyname('FN_PAY_CD3').AsString);
  e_right_cd4.Text := trim(cds_show.fieldbyname('FN_PAY_CD4').AsString);
  e_option_right_cd.Text := trim(cds_show.fieldbyname('FN_PAY_OPTION_CD').AsString);

  e_ar_cd1.Text := trim(cds_show.fieldbyname('op_ar_cd1').AsString);
  e_ar_cd2.Text := trim(cds_show.fieldbyname('op_ar_cd2').AsString);
  e_ar_cd3.Text := trim(cds_show.fieldbyname('op_ar_cd3').AsString);
  e_ar_cd4.Text := trim(cds_show.fieldbyname('op_ar_cd4').AsString);
  e_ar_option_right_cd.Text := trim(cds_show.fieldbyname('OP_AR_OPTION_CD').AsString);
    //end;}
  SetPanalTextDef(cxTabSheet1, 1);
  SetPanalTextDef(cxTabSheet1, 0);

end;

procedure TfrmAR.b_ar0Click(Sender: TObject);
begin
  ContractFrm := TContractFrm.Create(self);
  try
    ContractFrm.Str := hbe_current_ar_cd.Text;
    ContractFrm.ShowModal;
  finally
    ContractFrm.Free;  
  end;  
end;

procedure TfrmAR.b_ar1Click(Sender: TObject);
begin
  ContractFrm := TContractFrm.Create(self);
  try
    ContractFrm.Str := e_ar_cd1.Text;
    ContractFrm.ShowModal;
  finally
    ContractFrm.Free;  
  end;
end;

procedure TfrmAR.b_ar2Click(Sender: TObject);
begin
  ContractFrm := TContractFrm.Create(self);
  try
    ContractFrm.Str := e_ar_cd2.Text;
    ContractFrm.ShowModal;
  finally
    ContractFrm.Free;  
  end;  

end;

procedure TfrmAR.b_ar3Click(Sender: TObject);
begin
  ContractFrm := TContractFrm.Create(self);
  try
    ContractFrm.Str := e_ar_cd3.Text;
    ContractFrm.ShowModal;
  finally
    ContractFrm.Free;  
  end;  

end;

procedure TfrmAR.b_ar4Click(Sender: TObject);
begin
  ContractFrm := TContractFrm.Create(self);
  try
    ContractFrm.Str := e_ar_cd4.Text;
    ContractFrm.ShowModal;
  finally
    ContractFrm.Free;
  end;

end;

procedure TfrmAR.b_ar5Click(Sender: TObject);
begin
  ContractFrm := TContractFrm.Create(self);
  try
    ContractFrm.Str := e_ar_old_cd.Text;
    ContractFrm.ShowModal;
  finally
    ContractFrm.Free;  
  end;  

end;

procedure TfrmAR.b_ar6Click(Sender: TObject);
begin
  ContractFrm := TContractFrm.Create(self);
  try
    ContractFrm.Str := e_ar_option_right_cd.Text;
    ContractFrm.ShowModal;
  finally
    ContractFrm.Free;  
  end;  

end;

end.
