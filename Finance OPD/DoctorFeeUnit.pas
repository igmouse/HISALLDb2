unit DoctorFeeUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBCtrls, StdCtrls, Buttons, Mask, cxControls, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxButtonEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLookAndFeelPainters,
  cxButtons, cxGraphics, Menus, cxCurrencyEdit, SConnect, MConnect, DB,
  DBClient, commonkhs, cxLookAndFeels, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue;

type
  TDoctorFeeFrm = class(TForm)
    Label1: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label9: TLabel;
    e_hn: TcxTextEdit;
    be_doctorfee_code_des: TcxTextEdit;
    e_doctorfee_des: TcxTextEdit;
    e_pay: TcxTextEdit;
    be_doctor_cd: TcxButtonEdit;
    be_doctorfee_code_cd: TcxButtonEdit;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    b_ok: TcxButton;
    b_cancel: TcxButton;
    e_amount: TcxCurrencyEdit;
    Label3: TLabel;
    cds_search: TClientDataSet;
    procedure be_doctor_cdExit(Sender: TObject);
    procedure be_doctor_cdPropertiesChange(Sender: TObject);
    procedure be_doctor_cdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }    
  end;

var
  DoctorFeeFrm: TDoctorFeeFrm;  

function DoctorFeeExec(cds_update: TClientDataSet; HN, PAY, Doctor_cd: string): boolean; 

implementation

uses dmRegUnit;

{$R *.dfm}

function DoctorFeeExec(cds_update: TClientDataSet; HN, PAY, Doctor_cd: string): boolean;
begin
  DoctorFeeFrm := TDoctorFeeFrm.Create(Application);
  with DoctorFeeFrm do
  begin
    try
      cds_search.RemoteServer := cds_update.RemoteServer;
      cds_search.ProviderName := cds_update.ProviderName;
      e_hn.Text := HN;
      e_pay.text := Pay;
      be_doctor_cd.Text := Doctor_cd;
      be_doctor_cdExit(nil);
      if ShowModal=id_ok then
      begin

      end;
    finally
      DoctorFeeFrm.Free;
    end;
  end;
end;

procedure TDoctorFeeFrm.be_doctor_cdExit(Sender: TObject);
var
  C: TCommonSearch;
begin
  try
    C := Search(cds_search, 'select em_cd, (pb_pfx_des||'' ''||em_name||'' ''||em_sname) as doc_name from emm_employee where em_cmp_cd='+
                QtdStr(user.pb_cmp_cd, ' and em_type=''D'' and em_cd like ')+
                QtdStr(be_doctor_cd.Text+'%', ''), 'em_cd;doc_name');
    if C.code<>'' then
    begin
      be_doctor_cd.Text := C.code;
      e_doctorfee_des.Text := C.description;
    end
    else
      if Sender<>nil then
        TcxTextEdit(Sender).SetFocus;
  finally
    if Sender<>nil then
      TcxTextEdit(Sender).OnExit := nil;
  end;
end;

procedure TDoctorFeeFrm.be_doctor_cdPropertiesChange(Sender: TObject);
begin
  TcxTextEdit(Sender).OnExit := be_doctor_cdExit;
end;

procedure TDoctorFeeFrm.be_doctor_cdKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  NextKeyEnter(Handle, Key, Shift);  
end;

end.
