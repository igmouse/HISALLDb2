unit fraCardUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ExtCtrls, cxContainer, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, StdCtrls, Menus, cxLookAndFeelPainters,
  cxButtons, ActnList, commonkhs, cxCheckBox, DBClient, siComp,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, ComCtrls, dxCore, cxDateUtils,
  dxSkinBlueprint, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinHighContrast, dxSkinOffice2013White, dxSkinSevenClassic,
  dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint,
  cxNavigator;//, dxSkinOffice2010Black,
  //dxSkinOffice2010Blue, dxSkinOffice2010Silver;
  
{$I ..\..\DEF.PAS}

type
  TfraCard = class(TFrame)
    Panel1: TPanel;
    de_vt_date: TcxDateEdit;
    Label1: TLabel;
    b_search: TcxButton;
    b_select_all: TcxButton;
    al_card: TActionList;
    at_search: TAction;
    de_vt_todate: TcxDateEdit;
    Label2: TLabel;
    cds_card: TClientDataSet;
    ds_card: TDataSource;
    cb_select: TcxCheckBox;
    e_op_lhn: TcxTextEdit;
    Label3: TLabel;
    e_ip_an: TcxTextEdit;
    Label4: TLabel;
    g_card: TcxGrid;
    g_cardDBTableView1: TcxGridDBTableView;
    g_cardDBTableView1Column1: TcxGridDBColumn;
    g_cardDBTableView1Column5: TcxGridDBColumn;
    g_cardDBTableView1Column2: TcxGridDBColumn;
    g_cardDBTableView1Column3: TcxGridDBColumn;
    g_cardDBTableView1Column4: TcxGridDBColumn;
    g_cardLevel1: TcxGridLevel;
    at_select_all: TAction;
    cb_option: TcxComboBox;
    b_disselect: TcxButton;
    at_disselect_all: TAction;
    cxButton1: TcxButton;
    at_receive_card: TAction;
    cds_update: TClientDataSet;
    g_cardDBTableView1Column6: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    Shape1: TShape;
    Label5: TLabel;
    g_cardDBTableView1Column7: TcxGridDBColumn;
    g_cardDBTableView1Column8: TcxGridDBColumn;
    g_cardDBTableView1Column9: TcxGridDBColumn;
    siLang1: TsiLang;
    procedure at_searchExecute(Sender: TObject);
    procedure at_select_allExecute(Sender: TObject);
    procedure at_disselect_allExecute(Sender: TObject);
    procedure at_receive_cardExecute(Sender: TObject);
    procedure g_cardDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure select(sts: string);
    procedure DisablePRH;
  end;

implementation

{$R *.dfm}

uses dmMasterUnit;

procedure TfraCard.at_searchExecute(Sender: TObject);
var
  s1: string;
begin
  if cb_select.Checked then
  begin
    begin
      s1 :='select distinct max(sg.op_asgn_time) as op_asgn_time, ''T'' as sts, a.op_hn, a.op_hn_local, sg.op_vt_date, c.fn_pay_des, '+
           '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, sg.op_asgn_fn_sts, d.ip_an '+
           {$IFDEF SERIAL}
           ', f.pb_dep_des  '+
           {$ENDIF}
           'from opt_assign sg '+
           'left join opm_pt_local a on (a.pb_cmp_cd=sg.pb_cmp_cd and a.op_hn=sg.op_hn)'+
           'left join opm_pt b on(b.op_hn=sg.op_hn) '+
           'left join fnm_pay c on(c.fn_pay_cd=sg.fn_pay_cd) '+
           'left join ipt_visit d on(d.op_hn=sg.op_hn and d.op_vt_date=sg.op_vt_date and d.op_vt_no=sg.op_vt_no) '+
           {$IFDEF SERIAL}
           'left join pbm_depart f on(f.pb_dep_cmp_cd=a.pb_cmp_cd and f.pb_dep_cd=sg.pb_now_cd) '+
           {$ENDIF}
           'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and sg.op_vt_date between ')+
            QtdBDMY_WO_TIME(de_vt_date.date, ' and ')+
            QtdBDMY_WO_TIME(de_vt_todate.date, ' and a.op_card_sts=''SENDTO'' ');
      if trim(e_op_lhn.Text)<>'' then
      begin
        s1 := s1+' and a.op_hn_local='+QtdStr(e_op_lhn.Text, ' ');
      end
      else
      if trim(e_ip_an.Text)<>'' then
      begin
        s1 := s1+' and d.ip_an='+QtdStr(e_ip_an.Text, ' ');
      end;
      
      if cb_option.ItemIndex=1 then
      begin
        s1 := s1+' and (sg.op_asgn_fn_sts=''LOCKED'' or sg.op_asgn_fn_sts=''NOPAYMENT'') order by sg.op_vt_date, a.op_hn_local';
      end
      else
      begin
        s1 := s1+' group by ''T'', a.op_hn, a.op_hn_local, sg.op_vt_date, c.fn_pay_des, '+
           '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname), sg.op_asgn_fn_sts, d.ip_an '+
           {$IFDEF SERIAL}
           ', f.pb_dep_des  '+
           {$ENDIF}
           ' order by sg.op_vt_date, max(sg.op_asgn_time), a.op_hn_local';
      end;
      cds_card.CommandText := s1;
    end;
  end;
  cds_card.Data := cds_card.DataRequest(cds_card.CommandText);
  if cds_card.IsEmpty then
  begin
    MessageDlg('ไม่พบข้อมูล', mtWarning, [mbOK], 0);
  end;
end;

procedure TfraCard.select(sts: string);
var
  B: TBookmark;
begin
  cds_card.DisableControls;
  B := cds_card.GetBookmark;
  cds_card.First;
  try
    while not cds_card.Eof do
    begin
      cds_card.Edit;
      cds_card.FieldByName('sts').AsString := sts;
      cds_card.Post;
      cds_card.Next;
    end;
  finally
    cds_card.GotoBookmark(B);
    cds_card.EnableControls;
  end;
end;

procedure TfraCard.at_select_allExecute(Sender: TObject);
begin
  select('F');
end;

procedure TfraCard.at_disselect_allExecute(Sender: TObject);
begin
  select('T');
end;

procedure TfraCard.at_receive_cardExecute(Sender: TObject);
var
  B: TBookmark;
  RT: Word;
label
  x;
begin
  try
    cds_card.DisableControls;
    B := cds_card.GetBookmark;
    cds_card.Filter := 'sts=''F'' ';
    cds_card.Filtered := true;
  
    if cds_card.IsEmpty then
    begin
      MessageDlg('ไม่มีข้อมูลที่เลือก', mtWarning, [mbOK], 0);
      exit;
    end;
    cds_card.First;
    while not cds_card.Eof do
    begin
      if (cds_card.FieldByName('op_asgn_fn_sts').AsString='') then
      begin
        RT := MessageDlg('คนไข้ยังไม่ปิดการเงินจะรับบัตรคืนหรือใหม่', mtWarning, [mbYes,mbNo], 0);
        if RT=mryes then
          goto x
        else
          exit;    
      end;
      cds_card.Next;
    end;
x :
    cds_card.First;
  //try
    while not cds_card.Eof do
    begin
      cds_update.CommandText := 'update opm_pt_local set op_card_sts=''NORMAL'' where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' ')+' and op_hn_local='+QtdStr(cds_card.FieldByName('op_hn_local').AsString, ' ');
      cds_update.Execute;
      cds_card.Next;
    end;
  finally
    cds_card.Filtered := false;
    cds_card.EnableControls;
  end;
  cds_card.Data := cds_card.DataRequest(cds_card.CommandText);
end;

procedure TfraCard.g_cardDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  if (ARecord is TcxGridDataRow) then
  begin
    if (ARecord.Values[g_cardDBTableView1Column6.Index]='LOCKED') or
       (ARecord.Values[g_cardDBTableView1Column6.Index]='NOPAYMENT') then
    begin
      AStyle := cxStyle1;
    end;
  end;
end;

procedure TfraCard.DisablePRH;
begin
  g_cardDBTableView1Column7.Visible := false;
  g_cardDBTableView1Column7.DataBinding.FieldName := 'pb_dep_des';
end;

end.
