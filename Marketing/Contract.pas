unit Contract;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, DB, DBClient, siComp,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, Menus, cxButtons, cxPC, cxContainer, cxEdit,
  cxTextEdit, cxMemo, cxDBEdit, dxSkinBlueprint, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinHighContrast, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinSevenClassic, dxSkinSharpPlus, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, cxPCdxBarPopupMenu;

type
  TContractFrm = class(TForm)
    cds_con: TClientDataSet;
    ds_con: TDataSource;
    siLang1: TsiLang;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    CloseBtn: TcxButton;
    BitBtn2: TcxButton;
    ar_cd: TLabel;
    mm_demo: TcxMemo;
    procedure Edit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CloseBtnClick(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Str: string;
  end;

var
  ContractFrm: TContractFrm;

implementation

uses dmMasterUnit, OldPTReferUnit, ARInfomationUnit;

{$R *.DFM}

procedure TContractFrm.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
{var
  SS: string;}
begin
  {if key = 13 then
    begin
      if edit1.text <> '' then
        begin
          cds_con.Close;
          SS := 'Select a.CODE,a.FIRSTNAME,a.NAME1,a.NAME2,a.CONTACTNAME,a.BILLADDRESS,a.WORKADDRESS,';
          SS := SS+'a.TELEPHONE,a.FAX,a.AR_TYPE_CD,a.TAXNO,a.MAPPOSITION_X,a.MAPPOSITION_Y,';
          SS := SS+'a.DISC_OPD,a.DISC_IPD,a.DISC_OPDDES,a.DISC_IPDDES,a.SEND1,a.SEND2,a.SEND3,';
          SS := SS+'a.SEND4,a.SEND5,a.MEMO1,a.MEMO2,a.opd_disc_cd,a.ipd_disc_cd,';
          SS := SS+'substr(char(day(a.BEGINCONTRACT)),1,2) ||'+''''+'/'+''''+'|| substr(char(month(a.BEGINCONTRACT)),1,2) ||'+''''+'/'+''''+'|| substr(char(year(a.BEGINCONTRACT)+543),1,4) as begindate,';
          SS := SS+'substr(char(day(a.ENDCONTRACT)),1,2) ||'+''''+'/'+''''+'|| substr(char(month(a.ENDCONTRACT)),1,2) ||'+''''+'/'+''''+'|| substr(char(year(a.ENDCONTRACT)+543),1,4) as enddate,';
          SS := SS+'a.AR_TYPE_CD,a.AR_CTRY_CD,a.AR_PROV_CD,a.AR_AMPR_CD,a.AR_DIST_CD,';
          SS := SS+'a.AR_POST_CD,a.AR_ADDRESS,a.memo3,';
          SS := SS+'b.pb_ctry_des,c.pb_prov_des,d.pb_ampr_des,';
          SS := SS+'e.pb_dist_des,d.pb_post_cd,f.mk_type_des ';
          SS := SS+'From BCAR a ';
          SS := SS+'Left Join pbm_ctry b on (a.ar_ctry_cd = b.pb_ctry_cd) ';
          SS := SS+'Left Join pbm_prov c on (a.ar_prov_cd = c.pb_prov_cd and c.ar_ctry_cd = a.pb_ctry_cd) ';
          SS := SS+'Left Join pbm_ampr d on (a.ar_ampr_cd = d.pb_ampr_cd and d.pb_prov_cd=c.pb_prov_cd and d.ar_ctry_cd = a.pb_ctry_cd) ';
          SS := SS+'Left Join pbm_dist e on (a.ar_dist_cd = e.pb_dist_cd and e.pb_prov_cd=c.pb_prov_cd and e.ar_ampr_cd=d.pb_ampr_cd and and e.ar_ctry_cd = a.pb_ctry_cd) ';
          SS := SS+'Left Join mkm_type f on a.ar_type_cd = f.mk_type_cd)';
          SS := SS+'Where a.code = '''+Edit1.text+''' ';
          cds_con.Open;
          if not cds_con.IsEmpty then
            begin
              Edit1.Text      := cds_con.FieldValues['Code'];
              Label2.Caption  := cds_con.fieldbyname('FirstName').asstring+'  '+cds_con.fieldbyname('Name1').asstring;
              Label3.Caption  := cds_con.fieldbyname('Name2').asstring;
              Label4.Caption  := cds_con.fieldbyname('AR_Address').asstring+' '+cds_con.fieldbyname('pb_dist_des').asstring+' '+cds_con.fieldbyname('pb_ampr_des').asstring+' '+cds_con.fieldbyname('pb_prov_des').asstring+' '+cds_con.fieldbyname('ar_post_cd').asstring;
              Label5.Caption  := cds_con.fieldbyname('BillAddress').asstring;
              Label6.Caption  := cds_con.fieldbyname('mk_type_des').asstring;
              Label27.Caption := cds_con.fieldbyname('contactname').asstring;
              Label28.Caption := cds_con.fieldbyname('TELEPHONE').asstring;
              Label29.Caption := cds_con.fieldbyname('FAX').asstring;
              Label30.Caption := cds_con.fieldbyname('opd_disc_cd').asstring;
              Label31.Caption := cds_con.fieldbyname('ipd_disc_cd').asstring;
              Label32.Caption := cds_con.fieldbyname('DISC_OPDDES').asstring;
              Label33.Caption := cds_con.fieldbyname('DISC_IPDDES').asstring;
              Label34.Caption := cds_con.fieldbyname('MEMO1').asstring;
              Label35.Caption := cds_con.fieldbyname('MEMO2').asstring;
              Label36.Caption := cds_con.fieldbyname('SEND1').asstring;
              Label37.Caption := cds_con.fieldbyname('SEND2').asstring;
              Label38.Caption := cds_con.fieldbyname('SEND3').asstring;
              Label39.Caption := cds_con.fieldbyname('SEND4').asstring;
              Label40.Caption := cds_con.fieldbyname('SEND5').asstring;
              Label41.Caption := cds_con.fieldbyname('begindate').asstring;
              Label42.Caption := cds_con.fieldbyname('enddate').asstring;
            end
          else
            begin
              Edit1.Text      := '';
              Label2.Caption  := '';
              Label3.Caption  := '';
              Label4.Caption  := '';
              Label5.Caption  := '';
              Label6.Caption  := '';
              Label27.Caption := '';
              Label28.Caption := '';
              Label29.Caption := '';
              Label30.Caption := '';
              Label31.Caption := '';
              Label32.Caption := '';
              Label33.Caption := '';
              Label34.Caption := '';
              Label35.Caption := '';
              Label36.Caption := '';
              Label37.Caption := '';
              Label38.Caption := '';
              Label39.Caption := '';
              Label40.Caption := '';
              Label41.Caption := '';
              Label42.Caption := '';
            end;
          if cds_con.FieldByName('memo3').AsString <> '' then
            begin
              //Application.CreateForm(TMkMemoFrm, MkMemoFrm);
              //MkMemoFrm.ShowModal;
            end;
        end;
    end;}
end;

procedure TContractFrm.BitBtn1Click(Sender: TObject);
var
  SS: string;
begin
  SS := 'Select a.NAME1,a.CODE,a.FIRSTNAME,a.NAME2,a.CONTACTNAME,a.BILLADDRESS,a.WORKADDRESS,';
  SS := SS+'a.TELEPHONE,a.FAX,a.AR_TYPE_CD,a.TAXNO,a.MAPPOSITION_X,a.MAPPOSITION_Y,';
  SS := SS+'a.DISC_OPD,a.DISC_IPD,a.DISC_OPDDES,a.DISC_IPDDES,a.SEND1,a.SEND2,a.SEND3,';
  SS := SS+'a.SEND4,a.SEND5,a.MEMO1,a.MEMO2,a.opd_disc_cd,a.ipd_disc_cd,';
  SS := SS+'substr(char(day(a.BEGINCONTRACT)),1,2) ||'+''''+'/'+''''+'|| substr(char(month(a.BEGINCONTRACT)),1,2) ||'+''''+'/'+''''+'|| substr(char(year(a.BEGINCONTRACT)+543),1,4) as begindate,';
  SS := SS+'substr(char(day(a.ENDCONTRACT)),1,2) ||'+''''+'/'+''''+'|| substr(char(month(a.ENDCONTRACT)),1,2) ||'+''''+'/'+''''+'|| substr(char(year(a.ENDCONTRACT)+543),1,4) as enddate,';
  SS := SS+'a.AR_TYPE_CD,a.AR_CTRY_CD,a.AR_PROV_CD,a.AR_AMPR_CD,a.AR_DIST_CD,';
  SS := SS+'a.AR_POST_CD,a.AR_ADDRESS,a.memo3,';
  SS := SS+'b.pb_ctry_des,c.pb_prov_des,d.pb_ampr_des,';
  SS := SS+'e.pb_dist_des,d.pb_post_cd,f.mk_type_des ';
  SS := SS+'From (((((BCAR a Left Join pbm_ctry b on a.ar_ctry_cd = b.pb_ctry_cd) ';
  SS := SS+'Left Join pbm_prov c on a.ar_ctry_cd = c.pb_ctry_cd and a.ar_prov_cd = c.pb_prov_cd) ';
  SS := SS+'Left Join pbm_ampr d on a.ar_ctry_cd = d.pb_ctry_cd and a.ar_prov_cd = d.pb_prov_cd and a.ar_ampr_cd = d.pb_ampr_cd) ';
  SS := SS+'Left Join pbm_dist e on a.ar_ctry_cd = e.pb_ctry_cd and a.ar_prov_cd = e.pb_prov_cd and a.ar_ampr_cd = e.pb_ampr_cd and a.ar_dist_cd = e.pb_dist_cd) ';
  SS := SS+'Left Join mkm_type f on a.ar_type_cd = f.mk_type_cd) Order by a.NAME1 ';
  //SS := SS+'Where a.code = '''+Edit1.text+''' ';
  //cds_con.Close;
  cds_con.close;
  cds_con.CommandText := SS;  
  cds_con.Open;
  {if wwSearchDialog1.Execute then
    begin
      Edit1.Text      := cds_con.FieldValues['Code'];
      Label2.Caption  := cds_con.fieldbyname('FirstName').asstring+'  '+cds_con.fieldbyname('Name1').asstring;
      Label3.Caption  := cds_con.fieldbyname('Name2').asstring;
      Label4.Caption  := cds_con.fieldbyname('AR_Address').asstring+' '+cds_con.fieldbyname('pb_dist_des').asstring+' '+cds_con.fieldbyname('pb_ampr_des').asstring+' '+cds_con.fieldbyname('pb_prov_des').asstring+' '+cds_con.fieldbyname('ar_post_cd').asstring;
      Label5.Caption  := cds_con.fieldbyname('BillAddress').asstring;
      Label6.Caption  := cds_con.fieldbyname('mk_type_des').asstring;
      Label27.Caption := cds_con.fieldbyname('contactname').asstring;
      Label28.Caption := cds_con.fieldbyname('TELEPHONE').asstring;
      Label29.Caption := cds_con.fieldbyname('FAX').asstring;
      Label30.Caption := cds_con.fieldbyname('opd_disc_cd').asstring;
      Label31.Caption := cds_con.fieldbyname('ipd_disc_cd').asstring;
      Label32.Caption := cds_con.fieldbyname('DISC_OPDDES').asstring;
      Label33.Caption := cds_con.fieldbyname('DISC_IPDDES').asstring;
      Label34.Caption := cds_con.fieldbyname('MEMO1').asstring;
      Label35.Caption := cds_con.fieldbyname('MEMO2').asstring;
      Label36.Caption := cds_con.fieldbyname('SEND1').asstring;
      Label37.Caption := cds_con.fieldbyname('SEND2').asstring;
      Label38.Caption := cds_con.fieldbyname('SEND3').asstring;
      Label39.Caption := cds_con.fieldbyname('SEND4').asstring;
      Label40.Caption := cds_con.fieldbyname('SEND5').asstring;
      Label41.Caption := cds_con.fieldbyname('begindate').asstring;
      Label42.Caption := cds_con.fieldbyname('enddate').asstring;
    end
  else
    begin
      Edit1.Text      := '';
      Label2.Caption  := '';
      Label3.Caption  := '';
      Label4.Caption  := '';
      Label5.Caption  := '';
      Label6.Caption  := '';
      Label27.Caption := '';
      Label28.Caption := '';
      Label29.Caption := '';
      Label30.Caption := '';
      Label31.Caption := '';
      Label32.Caption := '';
      Label33.Caption := '';
      Label34.Caption := '';
      Label35.Caption := '';
      Label36.Caption := '';
      Label37.Caption := '';
      Label38.Caption := '';
      Label39.Caption := '';
      Label40.Caption := '';
      Label41.Caption := '';
      Label42.Caption := '';
    end;
  if cds_con.FieldByName('memo3').AsString <> '' then
    begin
      //Application.CreateForm(TMkMemoFrm, MkMemoFrm);
      //MkMemoFrm.ShowModal;
    end;}
end;

procedure TContractFrm.FormShow(Sender: TObject);
var
  ss: string;
begin
  ss := 'SELECT '+
    'a.CODE,'+
    'a.FIRSTNAME,'+
    'a.NAME1,'+
    'a.NAME2,'+
    'a.CONTACTNAME,'+
    'a.BILLADDRESS,'+
    'a.WORKADDRESS,'+
    'a.TELEPHONE,'+
    'a.FAX,'+
    'a.AR_TYPE_CD,'+
    'a.TAXNO,'+
    'a.MAPPOSITION_X,'+
    'a.MAPPOSITION_Y,'+
    'a.DISC_OPD,'+
    'a.DISC_IPD,'+
    'a.DISC_OPDDES,'+
    'a.DISC_IPDDES,'+
    'a.SEND1,'+
    'a.SEND2,'+
    'a.SEND3, '+
    'a.SEND4, '+
    'a.SEND5, '+
    'a.MEMO1, '+
    'a.MEMO2, '+
    'a.opd_disc_cd, '+
    'a.ipd_disc_cd, '+
    'substr(char(day(a.BEGINCONTRACT)),1,2) ||''/''|| substr(char(month(a.BEGINCONTRACT)),1,2) ||''/''|| substr(char(year(a.BEGINCONTRACT)+543),1,4) AS begindate, '+
    'substr(char(day(a.ENDCONTRACT)),1,2) ||''/''|| substr(char(month(a.ENDCONTRACT)),1,2) ||''/''|| substr(char(year(a.ENDCONTRACT)+543),1,4) AS enddate, '+
    'a.AR_TYPE_CD, '+
    'a.AR_CTRY_CD, '+
    'a.AR_PROV_CD, '+
    'a.AR_AMPR_CD, '+
    'a.AR_DIST_CD, '+
    'a.AR_POST_CD, '+
    'a.AR_ADDRESS, '+
    'a.memo3, '+
    'b.pb_ctry_des, '+
    'c.pb_prov_des, '+
    'd.pb_ampr_des, '+
    'e.pb_dist_des, '+
    'd.pb_post_cd, '+
    'f.mk_type_des '+
    'FROM BCAR a '+
    'LEFT JOIN '+
    'pbm_ctry b ON (b.pb_ctry_cd = a.ar_ctry_cd) '+
    'LEFT JOIN '+
    'pbm_prov c ON (c.pb_ctry_cd = a.ar_ctry_cd '+
    'AND c.pb_prov_cd=a.ar_prov_cd) '+
    'LEFT JOIN '+
    'pbm_ampr d ON (d.pb_ctry_cd=a.ar_ctry_cd '+
    'AND d.pb_prov_cd=a.ar_prov_cd '+
    'AND d.pb_ampr_cd=a.ar_ampr_cd) '+
    'LEFT JOIN '+
    'pbm_dist e ON (e.pb_ctry_cd=a.ar_ctry_cd '+
    'AND e.pb_prov_cd=a.ar_prov_cd '+
    'AND e.pb_ampr_cd=a.ar_ampr_cd '+
    'AND e.pb_dist_cd=a.ar_dist_cd) '+
    'LEFT JOIN '+
    'mkm_type f ON a.ar_type_cd = f.mk_type_cd '+
    'WHERE a.code = '''+str+''' '; 
  cds_con.close;
  cds_con.CommandText := SS;
  cds_con.Open;
  if not cds_con.IsEmpty then
  begin
    ar_cd.Caption   := str;
    Label2.Caption  := cds_con.fieldbyname('FirstName').asstring+'  '+cds_con.fieldbyname('Name1').asstring;
    Label3.Caption  := cds_con.fieldbyname('Name2').asstring;
    Label4.Caption  := cds_con.fieldbyname('AR_Address').asstring+' '+cds_con.fieldbyname('pb_dist_des').asstring+' '+cds_con.fieldbyname('pb_ampr_des').asstring+' '+cds_con.fieldbyname('pb_prov_des').asstring+' '+cds_con.fieldbyname('ar_post_cd').asstring;
    Label5.Caption  := cds_con.fieldbyname('BillAddress').asstring;
    Label6.Caption  := cds_con.fieldbyname('mk_type_des').asstring;
    Label27.Caption := cds_con.fieldbyname('contactname').asstring;
    Label28.Caption := cds_con.fieldbyname('TELEPHONE').asstring;
    Label29.Caption := cds_con.fieldbyname('FAX').asstring;
    Label30.Caption := cds_con.fieldbyname('opd_disc_cd').asstring;
    Label31.Caption := cds_con.fieldbyname('ipd_disc_cd').asstring;
    Label32.Caption := cds_con.fieldbyname('DISC_OPDDES').asstring;
    Label33.Caption := cds_con.fieldbyname('DISC_IPDDES').asstring;
    Label34.Caption := cds_con.fieldbyname('MEMO1').asstring;
    Label35.Caption := cds_con.fieldbyname('MEMO2').asstring;
    Label36.Caption := cds_con.fieldbyname('SEND1').asstring;
    Label37.Caption := cds_con.fieldbyname('SEND2').asstring;
    Label38.Caption := cds_con.fieldbyname('SEND3').asstring;
    Label39.Caption := cds_con.fieldbyname('SEND4').asstring;
    Label40.Caption := cds_con.fieldbyname('SEND5').asstring;
    Label41.Caption := cds_con.fieldbyname('begindate').asstring;
    Label42.Caption := cds_con.fieldbyname('enddate').asstring;
  end
  else
  begin
    ar_cd.Caption   := '';
    Label2.Caption  := '';
    Label3.Caption  := '';
    Label4.Caption  := '';
    Label5.Caption  := '';
    Label6.Caption  := '';
    Label27.Caption := '';
    Label28.Caption := '';
    Label29.Caption := '';
    Label30.Caption := '';
    Label31.Caption := '';
    Label32.Caption := '';
    Label33.Caption := '';
    Label34.Caption := '';
    Label35.Caption := '';
    Label36.Caption := '';
    Label37.Caption := '';
    Label38.Caption := '';
    Label39.Caption := '';
    Label40.Caption := '';
    Label41.Caption := '';
    Label42.Caption := '';
  end;
  mm_demo.Text := cds_con.FieldByName('memo3').AsString;
  cds_con.Close;
end;

procedure TContractFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  cds_con.Close;
  //frmARInfomation.Free;
  //Action := Cafree;
end;

procedure TContractFrm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = 27 then
    CloseBtnClick(Sender);
end;

procedure TContractFrm.CloseBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TContractFrm.Edit1Change(Sender: TObject);
begin
  {if (Edit1.text) = '' then
    begin
      Label2.Caption  := '';
      Label3.Caption  := '';
      Label4.Caption  := '';
      Label5.Caption  := '';
      Label6.Caption  := '';
      Label27.Caption := '';
      Label28.Caption := '';
      Label29.Caption := '';
      Label30.Caption := '';
      Label31.Caption := '';
      Label32.Caption := '';
      Label33.Caption := '';
      Label34.Caption := '';
      Label35.Caption := '';
      Label36.Caption := '';
      Label37.Caption := '';
      Label38.Caption := '';
      Label39.Caption := '';
      Label40.Caption := '';
      Label41.Caption := '';
      Label42.Caption := '';
      Label44.Caption := '';
      Label45.Caption := '';
    end;}
end;

procedure TContractFrm.BitBtn2Click(Sender: TObject);
begin
  //Application.CreateForm(TMkMemoFrm, MkMemoFrm);
  //MkMemoFrm.ShowModal;
  //frmARInfomation.cxMemo1.Text := cds_con.FieldByName('memo3').AsString;
  //frmARInfomation.ShowModal;
end;

procedure TContractFrm.FormCreate(Sender: TObject);
var
  ss: string;
begin
  ss := 'SELECT '+
    'a.CODE,'+
    'a.FIRSTNAME,'+
    'a.NAME1,'+
    'a.NAME2,'+
    'a.CONTACTNAME,'+
    'a.BILLADDRESS,'+
    'a.WORKADDRESS,'+
    'a.TELEPHONE,'+
    'a.FAX,'+
    'a.AR_TYPE_CD,'+
    'a.TAXNO,'+
    'a.MAPPOSITION_X,'+
    'a.MAPPOSITION_Y,'+
    'a.DISC_OPD,'+
    'a.DISC_IPD,'+
    'a.DISC_OPDDES,'+
    'a.DISC_IPDDES,'+
    'a.SEND1,'+
    'a.SEND2,'+
    'a.SEND3, '+
    'a.SEND4, '+
    'a.SEND5, '+
    'a.MEMO1, '+
    'a.MEMO2, '+
    'a.opd_disc_cd, '+
    'a.ipd_disc_cd, '+
    'substr(char(day(a.BEGINCONTRACT)),1,2) ||''/''|| substr(char(month(a.BEGINCONTRACT)),1,2) ||''/''|| substr(char(year(a.BEGINCONTRACT)+543),1,4) AS begindate, '+
    'substr(char(day(a.ENDCONTRACT)),1,2) ||''/''|| substr(char(month(a.ENDCONTRACT)),1,2) ||''/''|| substr(char(year(a.ENDCONTRACT)+543),1,4) AS enddate, '+
    'a.AR_TYPE_CD, '+
    'a.AR_CTRY_CD, '+
    'a.AR_PROV_CD, '+
    'a.AR_AMPR_CD, '+
    'a.AR_DIST_CD, '+
    'a.AR_POST_CD, '+
    'a.AR_ADDRESS, '+
    'a.memo3, '+
    'b.pb_ctry_des, '+
    'c.pb_prov_des, '+
    'd.pb_ampr_des, '+
    'e.pb_dist_des, '+
    'd.pb_post_cd, '+
    'f.mk_type_des '+
    'FROM BCAR a '+
    'LEFT JOIN '+
    'pbm_ctry b ON (b.pb_ctry_cd = a.ar_ctry_cd) '+
    'LEFT JOIN '+
    'pbm_prov c ON (c.pb_ctry_cd = a.ar_ctry_cd '+
    'AND c.pb_prov_cd=a.ar_prov_cd) '+
    'LEFT JOIN '+
    'pbm_ampr d ON (d.pb_ctry_cd=a.ar_ctry_cd '+
    'AND d.pb_prov_cd=a.ar_prov_cd '+
    'AND d.pb_ampr_cd=a.ar_ampr_cd) '+
    'LEFT JOIN '+
    'pbm_dist e ON (e.pb_ctry_cd=a.ar_ctry_cd '+
    'AND e.pb_prov_cd=a.ar_prov_cd '+
    'AND e.pb_ampr_cd=a.ar_ampr_cd '+
    'AND e.pb_dist_cd=a.ar_dist_cd) '+
    'LEFT JOIN '+
    'mkm_type f ON a.ar_type_cd = f.mk_type_cd '+
    'WHERE a.code = '''+str+''' '; 
  cds_con.close;
  cds_con.CommandText := SS;
  cds_con.Open;
  if not cds_con.IsEmpty then
  begin
    ar_cd.Caption   := str;
    Label2.Caption  := cds_con.fieldbyname('FirstName').asstring+'  '+cds_con.fieldbyname('Name1').asstring;
    Label3.Caption  := cds_con.fieldbyname('Name2').asstring;
    Label4.Caption  := cds_con.fieldbyname('AR_Address').asstring+' '+cds_con.fieldbyname('pb_dist_des').asstring+' '+cds_con.fieldbyname('pb_ampr_des').asstring+' '+cds_con.fieldbyname('pb_prov_des').asstring+' '+cds_con.fieldbyname('ar_post_cd').asstring;
    Label5.Caption  := cds_con.fieldbyname('BillAddress').asstring;
    Label6.Caption  := cds_con.fieldbyname('mk_type_des').asstring;
    Label27.Caption := cds_con.fieldbyname('contactname').asstring;
    Label28.Caption := cds_con.fieldbyname('TELEPHONE').asstring;
    Label29.Caption := cds_con.fieldbyname('FAX').asstring;
    Label30.Caption := cds_con.fieldbyname('opd_disc_cd').asstring;
    Label31.Caption := cds_con.fieldbyname('ipd_disc_cd').asstring;
    Label32.Caption := cds_con.fieldbyname('DISC_OPDDES').asstring;
    Label33.Caption := cds_con.fieldbyname('DISC_IPDDES').asstring;
    Label34.Caption := cds_con.fieldbyname('MEMO1').asstring;
    Label35.Caption := cds_con.fieldbyname('MEMO2').asstring;
    Label36.Caption := cds_con.fieldbyname('SEND1').asstring;
    Label37.Caption := cds_con.fieldbyname('SEND2').asstring;
    Label38.Caption := cds_con.fieldbyname('SEND3').asstring;
    Label39.Caption := cds_con.fieldbyname('SEND4').asstring;
    Label40.Caption := cds_con.fieldbyname('SEND5').asstring;
    Label41.Caption := cds_con.fieldbyname('begindate').asstring;
    Label42.Caption := cds_con.fieldbyname('enddate').asstring;
  end
  else
  begin
    ar_cd.Caption   := '';
    Label2.Caption  := '';
    Label3.Caption  := '';
    Label4.Caption  := '';
    Label5.Caption  := '';
    Label6.Caption  := '';
    Label27.Caption := '';
    Label28.Caption := '';
    Label29.Caption := '';
    Label30.Caption := '';
    Label31.Caption := '';
    Label32.Caption := '';
    Label33.Caption := '';
    Label34.Caption := '';
    Label35.Caption := '';
    Label36.Caption := '';
    Label37.Caption := '';
    Label38.Caption := '';
    Label39.Caption := '';
    Label40.Caption := '';
    Label41.Caption := '';
    Label42.Caption := '';
  end;
  mm_demo.Text := cds_con.FieldByName('memo3').AsString;
  cds_con.Close;
end;

end.
