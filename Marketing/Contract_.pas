unit Contract;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, wwDialog, wwidlg, DB, Wwdatsrc, DBClient, siComp;

type
  TContractFrm = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    BitBtn1: TBitBtn;
    Label2: TLabel;
    CloseBtn: TBitBtn;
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
    BitBtn2: TBitBtn;
    wwSearchDialog1: TwwSearchDialog;
    wwDataSource1: TwwDataSource;
    cds_con: TClientDataSet;
    ds_con: TDataSource;
    siLang1: TsiLang;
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
var
  SS: string;  
begin
  if key = 13 then
    begin
      if edit1.text <> '' then
        begin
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
          SS := SS+'From (((((BCAR a Left Join pbm_ctry b on a.ar_ctry_cd = b.pb_ctry_cd) ';
          SS := SS+'Left Join pbm_prov c on a.ar_prov_cd = c.pb_prov_cd) ';
          SS := SS+'Left Join pbm_ampr d on a.ar_ampr_cd = d.pb_ampr_cd) ';
          SS := SS+'Left Join pbm_dist e on a.ar_dist_cd = e.pb_dist_cd) ';
          SS := SS+'Left Join mkm_type f on a.ar_type_cd = f.mk_type_cd)';
          SS := SS+'Where a.code = '''+Edit1.text+''' ';
          //cds_con.Close;
          cds_con.data := cds_con.DataRequest(ss);
          //cds_con.Open;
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
    end;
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
  cds_con.data := cds_con.DataRequest(ss);
  //cds_con.Open;
  if wwSearchDialog1.Execute then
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

procedure TContractFrm.FormShow(Sender: TObject);
var
  ss: string;
begin
  Edit1.text := Str;
  Edit1.SetFocus;
  if edit1.text <> '' then
    begin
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
      SS := SS+'From (((((BCAR a Left Join pbm_ctry b on a.ar_ctry_cd = b.pb_ctry_cd) ';
      SS := SS+'Left Join pbm_prov c on a.ar_prov_cd = c.pb_prov_cd) ';
      SS := SS+'Left Join pbm_ampr d on a.ar_ampr_cd = d.pb_ampr_cd) ';
      SS := SS+'Left Join pbm_dist e on a.ar_dist_cd = e.pb_dist_cd) ';
      SS := SS+'Left Join mkm_type f on a.ar_type_cd = f.mk_type_cd)';
      SS := SS+'Where a.code = '''+Edit1.text+''' ';
      cds_con.Close;
      cds_con.data := cds_con.DataRequest(ss);
      //cds_con.Open;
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
          frmARInfomation.cxMemo1.Text := cds_con.FieldByName('memo3').AsString;
          frmARInfomation.ShowModal;
          //Application.CreateForm(TMkMemoFrm, MkMemoFrm);
          //MkMemoFrm.ShowModal;
        end;
    end;
    {begin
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
      SS := SS+'From (((((BCAR a Left Join pbm_ctry b on a.ar_ctry_cd = b.pb_ctry_cd) ';
      SS := SS+'Left Join pbm_prov c on a.ar_prov_cd = c.pb_prov_cd) ';
      SS := SS+'Left Join pbm_ampr d on a.ar_ampr_cd = d.pb_ampr_cd) ';
      SS := SS+'Left Join pbm_dist e on a.ar_dist_cd = e.pb_dist_cd) ';
      SS := SS+'Left Join mkm_type f on a.ar_type_cd = f.mk_type_cd)';
      SS := SS+'Where a.code = '''+Edit1.text+''' ';
      DataMod.Select1.Close;
      DataMod.Select1.DataRequest(ss);
      DataMod.Select1.Open;
      if DataMod.Select1.RecordCount > 0 then
        begin
          Edit1.Text      := DataMod.Select1.fieldbyname('Code').asstring;
          Label2.Caption  := DataMod.Select1.fieldbyname('FirstName').asstring+'  '+DataMod.Select1.fieldbyname('Name1').asstring;
          Label3.Caption  := DataMod.Select1.fieldbyname('Name2').asstring;
          Label4.Caption  := DataMod.Select1.fieldbyname('AR_Address').asstring+' '+DataMod.Select1.fieldbyname('pb_dist_des').asstring+' '+DataMod.Select1.fieldbyname('pb_ampr_des').asstring+' '+DataMod.Select1.fieldbyname('pb_prov_des').asstring+' '+DataMod.Select1.fieldbyname('ar_post_cd').asstring;
          Label5.Caption  := DataMod.Select1.fieldbyname('BillAddress').asstring;
          Label6.Caption  := DataMod.Select1.fieldbyname('mk_type_des').asstring;
          Label27.Caption := DataMod.Select1.fieldbyname('contactname').asstring;
          Label28.Caption := DataMod.Select1.fieldbyname('TELEPHONE').asstring;
          Label29.Caption := DataMod.Select1.fieldbyname('FAX').asstring;
          Label30.Caption := DataMod.Select1.fieldbyname('opd_disc_cd').asstring;
          Label31.Caption := DataMod.Select1.fieldbyname('ipd_disc_cd').asstring;
          Label32.Caption := DataMod.Select1.fieldbyname('DISC_OPDDES').asstring;
          Label33.Caption := DataMod.Select1.fieldbyname('DISC_IPDDES').asstring;
          Label34.Caption := DataMod.Select1.fieldbyname('MEMO1').asstring;
          Label35.Caption := DataMod.Select1.fieldbyname('MEMO2').asstring;
          Label36.Caption := DataMod.Select1.fieldbyname('SEND1').asstring;
          Label37.Caption := DataMod.Select1.fieldbyname('SEND2').asstring;
          Label38.Caption := DataMod.Select1.fieldbyname('SEND3').asstring;
          Label39.Caption := DataMod.Select1.fieldbyname('SEND4').asstring;
          Label40.Caption := DataMod.Select1.fieldbyname('SEND5').asstring;
          Label41.Caption := DataMod.Select1.fieldbyname('begindate').asstring;
          Label42.Caption := DataMod.Select1.fieldbyname('enddate').asstring;
          if Trim(Label30.Caption) <> '' then
            begin
              SS := 'Select fn_disc_cd,fn_disc_des,fn_disc_perc ';
              SS := SS+'From fnm_disc_type ';
              SS := SS+'Where fn_disc_cd = '''+Label30.Caption+''' ';
              DataMod.Select2.Close;
              DataMod.Select2.DataRequest(ss);
              DataMod.Select2.Open;
              if DataMod.Select2.RecordCount > 0 then
                Label44.Caption := DataMod.Select2.fieldbyname('fn_disc_des').asstring
              else
                Label44.Caption := '';
            end
          else
            Label44.Caption := '';

          if Trim(Label31.Caption) <> '' then
            begin
              SS := 'Select fn_disc_cd,fn_disc_des,fn_disc_perc ';
              SS := SS+'From fnm_disc_type ';
              SS := SS+'Where fn_disc_cd = '''+Label31.Caption+''' ';
              DataMod.Select2.Close;
              DataMod.Select2.DataRequest(ss);
              DataMod.Select2.Open;
              if DataMod.Select2.RecordCount > 0 then
                Label45.Caption := DataMod.Select2.fieldbyname('fn_disc_des').asstring
              else
                Label45.Caption := '';
            end
          else
            Label44.Caption := '';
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
          Label44.Caption := '';
          Label45.Caption := '';
        end;
      if DataMod.Select1.FieldByName('memo3').AsString <> '' then
        begin
          Application.CreateForm(TMkMemoFrm, MkMemoFrm);
          MkMemoFrm.ShowModal;
        end;
    end;}
end;

procedure TContractFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmARInfomation.Free;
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
  if (Edit1.text) = '' then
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
    end;
end;

procedure TContractFrm.BitBtn2Click(Sender: TObject);
begin
  //Application.CreateForm(TMkMemoFrm, MkMemoFrm);
  //MkMemoFrm.ShowModal;
  frmARInfomation.cxMemo1.Text := cds_con.FieldByName('memo3').AsString;
  frmARInfomation.ShowModal;
end;

procedure TContractFrm.FormCreate(Sender: TObject);
begin
  frmARInfomation := TfrmARInfomation.Create(self);
  
end;

end.
