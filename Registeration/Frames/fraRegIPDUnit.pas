unit fraRegIPDUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, StdCtrls, cxButtons,
  cxCheckBox, cxMaskEdit, cxDropDownEdit, cxCalendar, cxContainer,
  cxTextEdit, cxPC, ActnList, DBClient, commonkhs, dmMasterUnit, siComp,
  cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinBlueprint,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinHighContrast,
  dxSkinOffice2013White, dxSkinSevenClassic, dxSkinSharpPlus,
  dxSkinTheAsphaltWorld, dxSkinVS2010, dxSkinWhiteprint, cxPCdxBarPopupMenu,
  ComCtrls, dxCore, cxDateUtils, cxNavigator;//, dxSkinOffice2010Black,
  //dxSkinOffice2010Blue, dxSkinOffice2010Silver;

type
  TfraRegIPD = class(TFrame)
    cxPageControl1: TcxPageControl;
    ts_control: TcxTabSheet;
    Label54: TLabel;
    Label32: TLabel;
    Label11: TLabel;
    Label1: TLabel;
    e_local_hn: TcxTextEdit;
    e_name: TcxTextEdit;
    e_surname: TcxTextEdit;
    de_date: TcxDateEdit;
    cb_searchbydate: TcxCheckBox;
    b_search: TcxButton;
    b_clear: TcxButton;
    g_reglist: TcxGrid;
    g_reglistDBTableView1: TcxGridDBTableView;
    g_reglistDBTableView1OP_HN: TcxGridDBColumn;
    g_reglistDBTableView1PTNAME: TcxGridDBColumn;
    g_reglistLevel1: TcxGridLevel;
    g_reglistDBTableView1AN: TcxGridDBColumn;
    g_reglistDBTableView1Admit: TcxGridDBColumn;
    g_reglistDBTableView1Dischage: TcxGridDBColumn;
    g_reglistDBTableView1DischageType: TcxGridDBColumn;
    g_reglistDBTableView1Department: TcxGridDBColumn;
    g_reglistDBTableView1room: TcxGridDBColumn;
    g_reglistDBTableView1Pay: TcxGridDBColumn;
    g_reglistDBTableView1docname: TcxGridDBColumn;
    cb_dischagetype: TcxComboBox;
    Label2: TLabel;
    al_regipd: TActionList;
    at_search: TAction;
    at_clear: TAction;
    ds_reglist: TDataSource;
    cds_reglist: TClientDataSet;
    at_chage: TAction;
    siLang1: TsiLang;
    procedure at_searchExecute(Sender: TObject);
    procedure at_clearExecute(Sender: TObject);
    procedure at_chageExecute(Sender: TObject);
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

{$R *.dfm}

procedure TfraRegIPD.at_searchExecute(Sender: TObject);
var
  S, SS, SSS: string;
begin
  //
  S:= '';
  ss:= '';
  sss:='';

  {if cb_dischagetype.ItemIndex=0 then
  begin
    SS := ' show_sts=''Y'' ';
  end
  else
  if cb_dischagetype.ItemIndex=1 then
  begin
    SS := ' show_sts=''N'' ';
  end;}

  {if cb_searchbydate.Checked then
  begin
    if trim(de_date.Text)<>'' then
    begin
      S := 'select * from search_ipt_visit where '+SS;
      //ip_adm_date='+QtdBDMY_WO_TIME(de_date.Date, ' and ')+SS;
      cds_reglist.data := cds_reglist.DataRequest(s);
    end;
  end
  else}
  begin
    s := 'select * from search_ipt_visit where ip_cmp_cd='''+user.pb_cmp_cd+''' and ';
    if cb_dischagetype.ItemIndex=0 then
    begin
      SS := ' show_sts=''Y'' ';
    end
    else
    if cb_dischagetype.ItemIndex=1 then
    begin
      SS := ' show_sts=''N'' ';
    end
    else
    if cb_dischagetype.ItemIndex=2 then
    begin
      SS := ' 1=1 ';      
    end;
    
    if trim(e_local_hn.Text)<>'' then
    begin
      SSS := ' and op_hn_local='+QtdStr(e_local_hn.Text, ' ');
      cds_reglist.data := cds_reglist.DataRequest(s+ss+sss);
      exit;
    end;    

    if trim(e_name.Text)<>'' then
    begin
      SSS := ' and op_name like '+QtdStr(e_name.Text+'%', ' ')
      //cds_reglist.data := cds_reglist.DataRequest(s+ss+sss);
    end;

    if SSS='' then
    begin
      if MessageDlg('จะค้นหาทั้งหมดหรือใหม่(อาจจะใช้เวลานาน)', mtWarning, [mbYes,mbNo], 0)=mrNo then
      begin
        Exit;
      end;
    end;

    if trim(e_surname.Text)<>'' then
    begin
      SSS := SSS+' and op_sname like '+QtdStr(e_surname.Text+'%', ' ')
      //cds_reglist.data := cds_reglist.DataRequest(s+ss+sss);
    end;

    sss := sss+' order by ip_adm_datetime ';
    cds_reglist.data := cds_reglist.DataRequest(s+ss+sss);
  end;
  if cds_reglist.IsEmpty then
  begin
    MessageDlg('ไม่พบข้อมูล', mtWarning, [mbOK], 0);
  end;
end;

procedure TfraRegIPD.at_clearExecute(Sender: TObject);
begin
  //
  e_local_hn.Text := '';
  e_name.Text := '';
  e_surname.Text := '';
end;

procedure TfraRegIPD.at_chageExecute(Sender: TObject);
begin
  {TAction(Sender).Checked := not TAction(Sender).Checked;
  if TAction(Sender).Checked then
  begin
    EnableControl(ts_control, 1);
    DisableControl(ts_control, 2);
    de_date.SetFocus;
  end
  else
  begin
    DisableControl(ts_control, 1);
    EnableControl(ts_control, 2);
    e_local_hn.SetFocus;
  end;}
end;

constructor TfraRegIPD.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FOwner := AOwner;
end;

destructor TfraRegIPD.Destroy;
begin
  inherited;
end;

procedure TfraRegIPD.Loaded;
begin
  FForm := TForm(FOwner);
  inherited Loaded;
end;

procedure TfraRegIPD.e_local_hnKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  NextKeyEnter(FForm.handle, Key, Shift);
end;

end.
