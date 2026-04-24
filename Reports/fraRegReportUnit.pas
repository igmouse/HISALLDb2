unit fraRegReportUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, StdCtrls, cxButtons, ActnList, commonkhs,
  CommonDll, siComp, cxLookAndFeels, cxCalendar, cxGraphics, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  frmRegIPDICD10Unit, frmIcd10MonthUnit, DateUtils;

type
  TfraRegReport = class(TFrame)
    b_new_old: TcxButton;
    al_reg: TActionList;
    ac_reg_newold: TAction;
    cxButton1: TcxButton;
    at_pt_now: TAction;
    cxButton2: TcxButton;
    at_notranfer: TAction;
    cxButton3: TcxButton;
    at_content_reigth: TAction;
    cxButton4: TcxButton;
    at_appoint: TAction;
    cxButton5: TcxButton;
    at_borrow: TAction;
    siLang1: TsiLang;
    cxButton6: TcxButton;
    at_opd3: TAction;
    cxButton7: TcxButton;
    at_ipd1: TAction;
    cxButton8: TcxButton;
    at_ipd3: TAction;
    cxButton9: TcxButton;
    at_ipd4: TAction;
    cxButton10: TcxButton;
    at_opd1: TAction;
    cxButton11: TcxButton;
    at_topten: TAction;
    bSpeedtime: TcxButton;
    at_speedtime: TAction;
    b_manement: TcxButton;
    at_manament: TAction;
    b_pisit: TcxButton;
    at_pisit: TAction;
    cxButton13: TcxButton;
    at_ward: TAction;
    bObsolete: TcxButton;
    at_obsolete: TAction;
    cxButton14: TcxButton;
    at_ward1: TAction;
    cxButton12: TcxButton;
    at_obsolete1: TAction;
    cxButton15: TcxButton;
    at_appoint1: TAction;
    cxButton16: TcxButton;
    at_opd: TAction;
    cxButton17: TcxButton;
    at_opd21: TAction;
    cxButton18: TcxButton;
    at_ipd22: TAction;
    cxButton19: TcxButton;
    at_reg_ipd_icd10_i: TAction;
    cxButton20: TcxButton;
    at_reg_opd_icd10_i: TAction;
    cxButton21: TcxButton;
    at_icd10: TAction;
    cxButton22: TcxButton;
    at_icd10_cause: TAction;
    b_checkoutsource: TcxButton;
    at_checkoutsource: TAction;
    cxButton23: TcxButton;
    at_checkoutsourcedetail: TAction;
    b_checkscandu: TcxButton;
    at_checkscandu: TAction;
    cxButton24: TcxButton;
    at_timediffopd_drug: TAction;
    b_check_ipd_opd: TcxButton;
    at_check_ipd_opd: TAction;
    at_icd10_top10_by_year: TAction;
    cxButton25: TcxButton;
    cxButton26: TcxButton;
    at_asgn_rigth: TAction;
    cxButton27: TcxButton;
    at_log_message: TAction;
    cxButton28: TcxButton;
    at_rept_appt_drug: TAction;
    at_opd36: TAction;
    cxButton29: TcxButton;
    procedure ac_reg_newoldExecute(Sender: TObject);
    procedure at_pt_nowExecute(Sender: TObject);
    procedure at_notranferExecute(Sender: TObject);
    procedure at_content_reigthExecute(Sender: TObject);
    procedure at_appointExecute(Sender: TObject);
    procedure at_borrowExecute(Sender: TObject);
    procedure at_opd3Execute(Sender: TObject);
    procedure at_ipd1Execute(Sender: TObject);
    procedure at_ipd3Execute(Sender: TObject);
    procedure at_ipd4Execute(Sender: TObject);
    procedure at_opd1Execute(Sender: TObject);
    procedure at_toptenExecute(Sender: TObject);
    procedure at_speedtimeExecute(Sender: TObject);
    procedure at_manamentExecute(Sender: TObject);
    procedure at_pisitExecute(Sender: TObject);
    procedure at_wardExecute(Sender: TObject);
    procedure at_obsoleteExecute(Sender: TObject);
    procedure at_ward1Execute(Sender: TObject);
    procedure at_obsolete1Execute(Sender: TObject);
    procedure at_appoint1Execute(Sender: TObject);
    procedure at_ipd22Execute(Sender: TObject);
    procedure at_opd21Execute(Sender: TObject);
    procedure at_opdExecute(Sender: TObject);
    procedure at_reg_ipd_icd10_iExecute(Sender: TObject);
    procedure at_reg_opd_icd10_iExecute(Sender: TObject);
    procedure at_icd10Execute(Sender: TObject);
    procedure at_icd10_causeExecute(Sender: TObject);
    procedure at_checkoutsourceExecute(Sender: TObject);
    procedure at_checkoutsourcedetailExecute(Sender: TObject);
    procedure at_checkscanduExecute(Sender: TObject);
    procedure at_timediffopd_drugExecute(Sender: TObject);
    procedure at_check_ipd_opdExecute(Sender: TObject);
    procedure at_icd10_top10_by_yearExecute(Sender: TObject);
    procedure at_asgn_rigthExecute(Sender: TObject);
    procedure at_log_messageExecute(Sender: TObject);
    procedure at_rept_appt_drugExecute(Sender: TObject);
    procedure at_opd36Execute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses frmRegNewUnit, dmMasterUnit, dmPrintUnit, MainUnit, frmRegOPDUnit, frmToptenUnit,
  frmSpeedtimeUnit, frmClaimUnit, frmWardUnit, frmWard1Unit, frmRegListRigthUnit,
  PrtObsoleteConditionUnit, PrtSelectANUnit, PrtSelectRegNewOldUnit, PrtObsoleteConditionCheckRigthUnit, frmOPDPTUnit,
  frmCheckScanUnit, FrmPrintDiffOPD2DRUGUnit, frmIPDandOPDUnit, FrmIcd10Top10ByYearUnit,
  frmRegAsgnRigthUnit, frmLogMessageUnit, frmApptReptDrugUnit;

{$R *.dfm}

procedure TfraRegReport.at_rept_appt_drugExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
//  if frmRegAsgnRigth=nil then
  frmApptReptDrug := TfrmApptReptDrug.Create(self);
  try
    if frmApptReptDrug.ShowModal=id_ok then
    begin

      S1 :='select ''K''||'''+USER.PB_CMP_CD+''' as CampTitle,'' รายงานการนัดรับยา  '' as Title, (''นัดวันที่ '+
           FormatDateTime('dd/mm/yyyy', frmApptReptDrug.de_start.Date)+''') as op_asgn_date from opm_pt where op_hn=''2006000001''';


      s2 := 'SELECT * FROM v_appointment '
         +'WHERE PB_CMP_CD='''+USER.PB_CMP_CD+''' AND OP_HN <> '''' AND DATE(AM_XSTART) = '+
         QtdBDMY_WTIME(frmApptReptDrug.de_start.Date, ' ')
         +' ORDER BY AM_REQ_NO ';


//      s2 := 'SELECT (C.PB_PFX_DES||'' ''||C.OP_NAME||'' ''||C.OP_SNAME) AS PTNAME,D.OP_HN_LOCAL,A.*  '
//         +'FROM AMT_HEAD A '
//         +'LEFT JOIN AMT_DETAIL B ON(B.AM_REQ_NO=A.AM_REQ_NO) '
//         +'LEFT JOIN OPM_PT C ON(C.OP_HN=A.OP_HN) '
//         +'LEFT JOIN OPM_PT_LOCAL D ON(D.PB_CMP_CD=A.PB_CMP_CD AND D.OP_HN=A.OP_HN) '
//         +'WHERE A.AM_STS<>''CANCEL'' AND A.PB_CMP_CD='''+USER.PB_CMP_CD+''' AND DATE(A.AM_XSTART) = '+
//         QtdBDMY_WTIME(frmApptReptDrug.de_start.Date, ' ')
//         +' ORDER BY A.AM_REQ_NO ';

//      s2 := 'select * from opt_pt_local_log '+
//            'where pb_cmp_cd='''+user.pb_cmp_cd+''' '+
//            'and date(pb_now) between '+
//         QtdBDMY_WTIME(frmLogMessage.de_start.Date, ' and ')+
//         QtdBDMY_WTIME(frmLogMessage.de_end.Date, ' ');
//
//      s2 := s2+ ' order by id';

      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_appt_drug.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_appt_drug.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmRegAsgnRigth.Free;
  end;

end;

procedure TfraRegReport.ac_reg_newoldExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;

begin
  frmPrtSelectRegNewOld := TfrmPrtSelectRegNewOld.Create(self);
  try
    frmPrtSelectRegNewOld.Caption := 'รายงานผู้ป่วยใหม่/เก่า ประจำวัน';
    if frmPrtSelectRegNewOld.ShowModal=id_ok then
    begin
      if frmPrtSelectRegNewOld.rb_new.Checked then
        S1 :='select '' รายงานผู้ป่วยใหม่ประจำวัน  '' as Title, (''ประจำวันที่ '
      else
        S1 :='select '' รายงานผู้ป่วยเก่าประจำวัน  '' as Title, (''ประจำวันที่ ';
      if frmPrtSelectRegNewOld.cbSelectTime.Checked then
      begin
        S1 := s1+FormatDateTime('dd/mm/yyyy hh:mm:ss', frmPrtSelectRegNewOld.de_start.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy hh:mm:ss', frmPrtSelectRegNewOld.de_end.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
      end
      else
      begin
        S1 := s1+FormatDateTime('dd/mm/yyyy', frmPrtSelectRegNewOld.de_start.Date)+' ถึง '+
              FormatDateTime('dd/mm/yyyy', frmPrtSelectRegNewOld.de_end.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
      end;

      s2 := 'select a.op_hn_local, a.op_opd_card_date, a.op_opd_card_time, a.op_card_date, a.op_new_sts, c.fn_pay_des, '+
           '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname '+
           'from opm_pt_local a '+
           'left join opm_pt b on(b.op_hn=a.op_hn) '+
           'left join fnm_pay c on(c.fn_pay_cd=a.pb_right_cd) '+
           'where a.pb_cmp_cd='+
           QtdStr(user.pb_cmp_cd, ' ');

      if frmPrtSelectRegNewOld.rb_new.Checked then
        s2 := s2+' and a.op_new_sts=''NEW'' '//and a.op_opd_card_date between '
      else
        s2 := s2+' and a.op_new_sts=''OLD'' ';

      s2 := s2+' and a.op_opd_card_date between '+
         QtdBDMY_WO_TIME(frmPrtSelectRegNewOld.de_start.date, ' and ')+
         QtdBDMY_WO_TIME(frmPrtSelectRegNewOld.de_end.date, ' ');

      if frmPrtSelectRegNewOld.cbSelectTime.Checked then
      begin
        s2 := s2+' and a.op_opd_card_time between '+
         QtdBDMY_WO_DATE(frmPrtSelectRegNewOld.de_start.date, ' and ')+
         QtdBDMY_WO_DATE(frmPrtSelectRegNewOld.de_end.date, ' ');
      end;

      if frmPrtSelectRegNewOld.e_right.ItemIndex=1 then
      begin
        s2 := s2 + ' and c.fn_pay_cd2=''U'' ';
      end;
      if frmPrtSelectRegNewOld.e_right.ItemIndex=2 then
      begin
        s2 := s2 + ' and c.fn_pay_cd2=''C'' ';
      end;
      if frmPrtSelectRegNewOld.e_right.ItemIndex=3 then
      begin
        s2 := s2 + ' and c.fn_pay_cd2=''S'' ';
      end;

      if trim(frmPrtSelectRegNewOld.e_card_dep_cd.Text)<>'' then
      begin
        s2 := s2 + ' and a.op_his_dep_cd='+QtdStr(frmPrtSelectRegNewOld.e_card_dep_cd, ' ');
      end;

      s2 := s2+' order by c.fn_pay_des, a.op_hn_local';
           
      {if frmDocDate.cb_preview.Checked then
        PRT.DeviceType := PChar('Screen')
      else
        PRT.DeviceType := PChar('Printer');
        }
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if frmPrtSelectRegNewOld.rb_new.Checked then
      begin
        if FileExists(path+F_REPORT_PATH+'reg_pt_new.rtm') then
          PRT.AFile := PChar(path+F_REPORT_PATH+'reg_pt_new.rtm')
        else
          PRT.AFile := PChar('');
      end
      else
      begin
         if FileExists(path+F_REPORT_PATH+'reg_pt_old.rtm') then
          PRT.AFile := PChar(path+F_REPORT_PATH+'reg_pt_old.rtm')
        else
          PRT.AFile := PChar('');
      end;     
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmPrtSelectRegNewOld.Free;
  end;
end;

procedure TfraRegReport.at_pisitExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmCliam := TfrmCliam.Create(self);
  try
    frmCliam.Caption := 'รายงานข้อมูลพื้นฐานผู้ป่วยโรงพยาบาลในเครือ';
    if frmCliam.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานข้อมูลพื้นฐานผู้ป่วยโรงพยาบาลในเครือ'' as Title, (''ประจำวันที่ '+
           FormatDateTime('dd/mm/yyyy', frmCliam.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmCliam.de_end.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd='''+user.pb_cmp_cd+'''';
      if frmCliam.e_hospital_cd.Text='' then
      begin
        s2 := 'select * from p_pisit a '+
            'where (a.op_vt_date between '+
            QtdBDMY_WO_TIME(frmCliam.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmCliam.de_end.Date, ') order by a.pb_cmp_cd' );
      end
      else
      begin
        s2 := 'select * from p_pisit a '+
            'where a.pb_cmp_cd='''+frmCliam.e_hospital_cd.Text+''' and (a.op_vt_date between '+
            QtdBDMY_WO_TIME(frmCliam.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmCliam.de_end.Date, ') order by a.pb_cmp_cd' );
      end;

      //s2 := 'select * from opm_pt where op_hn=''2011000001''';
      if trim(frmCliam.e_prov_cd.Text)<>'' then
      begin
        s2 := s2+' and a.pb_prov_cd='''+trim(frmCliam.e_prov_cd.Text)+''' ';
      end;

      if trim(frmCliam.e_prov_cd.Text)<>'' then
      begin
        s2 := s2+' and a.pb_ampr_cd='''+trim(frmCliam.e_ampr_cd.Text)+''' ';
      end;

      if trim(frmCliam.e_prov_cd.Text)<>'' then
      begin
        s2 := s2+' and a.pb_dist_cd='''+trim(frmCliam.e_dist_cd.Text)+''' ';
      end;

      if trim(frmCliam.e_right_cd.Text)<>'' then
      begin
        s2 := s2+' and a.fn_pay_cd='''+trim(frmCliam.e_right_cd.Text)+''' ';
      end;

      if trim(frmCliam.e_ar_cd.Text)<>'' then
      begin
        s2 := s2+' and a.ar_code='''+trim(frmCliam.e_ar_cd.Text)+''' ';
      end;

      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_Cliam.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_Cliam.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmCliam.Free;
  end;
end;

procedure TfraRegReport.at_pt_nowExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmRegNew := TfrmRegNew.Create(self);
  try
    frmRegNew.Caption := 'รายงานผู้ป่วยพบแพทย์ประจำวัน';
    frmRegNew.rb_new.Visible := false;
    frmRegNew.rb_old.Visible := false;
    if frmRegNew.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานผู้ป่วยพบแพทย์ประจำวัน  '' as Title, (''ประจำวันที่ '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_end.Date)+''') as pb_invoice_date from opm_pt where op_hn=''2006000001''';


      s2 := 'select a.op_hn_local, a.op_opd_card_date, a.op_card_date, a.op_new_sts, c.fn_pay_des, '+
            '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname '+
            'from opm_pt_local a '+
            'left join opm_pt b on(b.op_hn=a.op_hn) '+
            'left join fnm_pay c on(c.fn_pay_cd=a.pb_right_cd) '+
            'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.op_opd_card_date between '+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' order by a.op_hn_local');
      {s2 := 'select * '+
            'from  a '+

            'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.op_opd_card_date between '+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' order by a.op_hn_local');
       }
      {if frmDocDate.cb_preview.Checked then
        PRT.DeviceType := PChar('Screen')
      else
        PRT.DeviceType := PChar('Printer');
        }
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_pt_now.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_pt_now.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmRegNew.Free;
  end;
end;

procedure TfraRegReport.at_reg_ipd_icd10_iExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmRegIPDICD10 := TfrmRegIPDICD10.Create(self);
  try
    if frmRegIPDICD10.ShowModal=id_ok then
    begin
      S1 :='select ''รายงานการลง ICD 10-9 ตามรายการผู้ป่วยใน  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmRegIPDICD10.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmRegIPDICD10.de_end.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
      if trim(frmRegIPDICD10.e_right_cd.Text)='' then
        s2 := 'select * from v_reg_ipd_icd10_i where pb_cmp_cd='''+user.pb_cmp_cd+
            ''' and date(pb_now) between '+QtdBDMY_WO_TIME(frmRegIPDICD10.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegIPDICD10.de_end.Date, ' order by fn_pay_cd, date(pb_now), ip_an')
      else
        s2 := 'select * from v_reg_ipd_icd10_i where pb_cmp_cd='''+user.pb_cmp_cd+
            ''' and date(pb_now) between '+QtdBDMY_WO_TIME(frmRegIPDICD10.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegIPDICD10.de_end.Date, ' and fn_pay_cd=')+
            QtdStr(frmRegIPDICD10.e_right_cd.Text, ' order by fn_pay_cd, date(pb_now), ip_an');
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'reg_ipd_icd10_insert.rtm');
      if FileExists(path+F_REPORT_PATH+'reg_ipd_icd10_insert.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_ipd_icd10_insert.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmRegIPDICD10.Free;
  end;
end;

procedure TfraRegReport.at_reg_opd_icd10_iExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmRegIPDICD10 := TfrmRegIPDICD10.Create(self);
  try
    frmRegIPDICD10.Caption := '24. รายงานการลง ICD 10-9 ของผู้ป่วยนอก';
    if frmRegIPDICD10.ShowModal=id_ok then
    begin
      S1 :='select ''รายงานการลง ICD 10-9 ตามรายการผู้ป่วยนอก  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmRegIPDICD10.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmRegIPDICD10.de_end.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
      if trim(frmRegIPDICD10.e_right_cd.Text)='' then
        s2 := 'select * from v_reg_opd_icd10_i where pb_cmp_cd='''+user.pb_cmp_cd+
            ''' and op_vt_date between '+QtdBDMY_WO_TIME(frmRegIPDICD10.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegIPDICD10.de_end.Date, ' order by fn_pay_cd, op_vt_date')
      else
        s2 := 'select * from v_reg_opd_icd10_i where pb_cmp_cd='''+user.pb_cmp_cd+
            ''' and op_vt_date between '+QtdBDMY_WO_TIME(frmRegIPDICD10.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegIPDICD10.de_end.Date, ' and fn_pay_cd=')+
            QtdStr(frmRegIPDICD10.e_right_cd.Text, ' order by fn_pay_cd, op_vt_date');
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'reg_opd_icd10_insert.rtm');
      if FileExists(path+F_REPORT_PATH+'reg_opd_icd10_insert.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_opd_icd10_insert.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmRegIPDICD10.Free;
  end;
end;

procedure TfraRegReport.at_notranferExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  //frmRegNew := TfrmRegNew.Create(self);
  try
    //if frmRegNew.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานบันทึกเตรียมผู้ป่วย Check up '' as Title from opm_pt where op_hn=''2006000001''';


      s2 := 'select a.op_hn_local, a.op_opd_card_date, a.op_card_date, a.op_new_sts, c.fn_pay_des, '+
            '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname '+
            'from opm_pt_local a '+
            'left join opm_pt b on(b.op_hn=a.op_hn) '+
            'left join fnm_pay c on(c.fn_pay_cd=a.pb_right_cd) '+
            'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.op_opd_card_date is null order by a.op_hn_local ';

      {if frmDocDate.cb_preview.Checked then
        PRT.DeviceType := PChar('Screen')
      else
        PRT.DeviceType := PChar('Printer');
        }
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_pt_notranfer.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_pt_notranfer.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, True);
    end;
  finally
    //frmRegNew.Free;
  end;
end;

procedure TfraRegReport.at_checkoutsourcedetailExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmCheckScan := TfrmCheckScan.Create(self);
  try
    frmCheckScan.de_start_date.Date := now;
    frmCheckScan.de_start_date.Date := now;
    if frmCheckScan.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานสเกนแบบระเอียด   '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmCheckScan.de_start_date.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmCheckScan.de_end_date.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd=''1''';
      PRT.DeviceType := PChar('Screen');

      {S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
            'from '+temp+' a left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
            'group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type='+inttostr(frmTopten.cb_diag.ItemIndex+1)+' '+
            'order by count(a.icd10_diag_cd) desc';
      }

      if frmCheckScan.e_emp_cd.Text='' then
      begin
        s2 := 'select a.pb_cmp_cd, a.createdate, a.op_hn, b.op_hn_local, a.pb_user_create, count(a.counts) as counts, c.pb_pfx_des||'' ''|| c.op_name||''  ''||c.op_sname as ptname '+
              'from v_scan_username a '+
              'left join opm_pt_local b on(a.pb_cmp_cd=b.pb_cmp_cd and a.op_hn=b.op_hn) '+
              'left join opm_pt c on(a.op_hn=c.op_hn) '+
              'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.createdate between '+
              QtdBDMY_WO_TIME(frmCheckScan.de_start_date.Date, ' and ')+
              QtdBDMY_WO_TIME(frmCheckScan.de_end_date.Date, ' group by a.pb_cmp_cd, a.createdate, b.op_hn_local, a.op_hn, a.pb_user_create, c.pb_pfx_des, c.op_name, c.op_sname'+
              ' order by a.pb_cmp_cd, a.createdate, b.op_hn_local');
      end
      else
      begin
        s2 := 'select a.pb_cmp_cd, a.createdate, a.op_hn, b.op_hn_local, a.pb_user_create, count(a.counts) as counts, c.pb_pfx_des||'' ''|| c.op_name||''  ''||c.op_sname as ptname '+
              'from v_scan_username a '+
              'left join opm_pt_local b on(a.pb_cmp_cd=b.pb_cmp_cd and a.op_hn=b.op_hn) '+
              'left join opm_pt c on(a.op_hn=c.op_hn) '+
              'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.pb_user_create='''+frmCheckScan.e_emp_cd.Text+''' and a.createdate between '+
              QtdBDMY_WO_TIME(frmCheckScan.de_start_date.Date, ' and ')+
              QtdBDMY_WO_TIME(frmCheckScan.de_end_date.Date, ' group by a.pb_cmp_cd, a.createdate, b.op_hn_local, a.op_hn, a.pb_user_create, c.pb_pfx_des, c.op_name, c.op_sname'+
              ' order by a.pb_cmp_cd, a.createdate, b.op_hn_local');
      end;

      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_check_sum_scan_detail.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_check_sum_scan_detail.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmCheckScan.free;
  end;
end;

procedure TfraRegReport.at_checkoutsourceExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmCheckScan := TfrmCheckScan.Create(self);
  try
    frmCheckScan.de_start_date.Date := now;
    frmCheckScan.de_start_date.Date := now;
    if frmCheckScan.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานscan   '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmCheckScan.de_start_date.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmCheckScan.de_end_date.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd=''1''';
      PRT.DeviceType := PChar('Screen');

      {S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
            'from '+temp+' a left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
            'group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type='+inttostr(frmTopten.cb_diag.ItemIndex+1)+' '+
            'order by count(a.icd10_diag_cd) desc';
      }

      if frmCheckScan.e_emp_cd.Text='' then
      begin
        S2 := 'select pb_user_create, count(*) as count from opt_document_media '+
              'where pb_cmp_cd='''+user.pb_cmp_cd+''' and date(createdate) between '+
              QtdBDMY_WO_TIME(frmCheckScan.de_start_date.Date, ' and ')+
              QtdBDMY_WO_TIME(frmCheckScan.de_end_date.Date, ' group by pb_user_create order by pb_user_create ');
      end
      else
      begin
        S2 := 'select pb_user_create, count(*) as count from opt_document_media '+
              'where pb_cmp_cd='''+user.pb_cmp_cd+''' and pb_user_create='''+frmCheckScan.e_emp_cd.Text+''' and date(createdate) between '+
              QtdBDMY_WO_TIME(frmCheckScan.de_start_date.Date, ' and ')+
              QtdBDMY_WO_TIME(frmCheckScan.de_end_date.Date, ' group by pb_user_create order by pb_user_create ');
      end;

      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_check_sum_scan.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_check_sum_scan.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmCheckScan.free;
  end;
end;


procedure TfraRegReport.at_checkscanduExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmCheckScan := TfrmCheckScan.Create(self);
  try
    frmCheckScan.de_start_date.Date := now;
    frmCheckScan.de_start_date.Date := now;
    if frmCheckScan.ShowModal=id_ok then
    begin
      S1 :='select ''รายงานตรวจสอบการสเกน'' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmCheckScan.de_start_date.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmCheckScan.de_end_date.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd=''1''';
      PRT.DeviceType := PChar('Screen');

      {S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
            'from '+temp+' a left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
            'group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type='+inttostr(frmTopten.cb_diag.ItemIndex+1)+' '+
            'order by count(a.icd10_diag_cd) desc';
      }

      if frmCheckScan.e_emp_cd.Text='' then
      begin
        s2 := 'select * '+
              'from v_scan_username2 a '+
              'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.createdate between '+
              QtdBDMY_WO_TIME(frmCheckScan.de_start_date.Date, ' and ')+
              QtdBDMY_WO_TIME(frmCheckScan.de_end_date.Date, ' order by a.pb_cmp_cd, a.op_hn_local');
      end
      else
      begin
        s2 := 'select a.pb_cmp_cd, a.createdate, a.op_hn, b.op_hn_local, a.pb_user_create, count(a.counts) as counts, c.pb_pfx_des||'' ''|| c.op_name||''  ''||c.op_sname as ptname '+
              'from v_scan_username2 a '+
              'left join opm_pt_local b on(a.pb_cmp_cd=b.pb_cmp_cd and a.op_hn=b.op_hn) '+
              'left join opm_pt c on(a.op_hn=c.op_hn) '+
              'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.pb_user_create='''+frmCheckScan.e_emp_cd.Text+''' and a.createdate between '+
              QtdBDMY_WO_TIME(frmCheckScan.de_start_date.Date, ' and ')+
              QtdBDMY_WO_TIME(frmCheckScan.de_end_date.Date, ' group by a.pb_cmp_cd, a.createdate, b.op_hn_local, a.op_hn, a.pb_user_create, c.pb_pfx_des, c.op_name, c.op_sname'+
              ' order by a.pb_cmp_cd, a.createdate, b.op_hn_local');
      end;

      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_check_sum_scan_detail.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_check_sum_scan_detail.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmCheckScan.free;
  end;
end;

procedure TfraRegReport.at_check_ipd_opdExecute(Sender: TObject);
var
  s1, s2, temp, temp1, temp2, temp3: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  FrmIPDAndOPDReport := TFrmIPDAndOPDReport.Create(self);
  try
    FrmIPDAndOPDReport.de_date.Date := now;
    FrmIPDAndOPDReport.de_todate.Date := now;
    if (FrmIPDAndOPDReport.ShowModal=id_ok) then
    begin
      if FrmIPDAndOPDReport.rb_opd.Checked then
        temp3 := 'OPD'
      else
        temp3 := 'IPD';

      s1 := 'select ''รายงานจำนวนคีย์ '+temp3+''' as title, '''
        +FormatDateTime('dd/mm/yyyy', FrmIPDAndOPDReport.de_date.Date)+''' as DateStart, '''
        +FormatDateTime('dd/mm/yyyy', FrmIPDAndOPDReport.de_todate.Date)+''' as DateEnd from PBM_CMP where pb_cmp_cd=''1''';

      if FrmIPDAndOPDReport.rb_opd.Checked then
      begin
        if trim(FrmIPDAndOPDReport.e_emp_cd.Text)<>'' then
        begin
          s2 := 'select * from v_opd_user where pb_cmp_cd='''+user.pb_cmp_cd+''' and pb_now between '''
          +FormatDateTime('yyyy-mm-dd 00:00:00', FrmIPDAndOPDReport.de_date.Date)
          +''' and '''+FormatDateTime('yyyy-mm-dd 23:59:59', FrmIPDAndOPDReport.de_todate.Date)
          +''' and pb_user_create='''+FrmIPDAndOPDReport.e_emp_cd.Text+''' order by pb_now';
        end
        else
        begin
          s2 := 'select * from v_opd_user where pb_cmp_cd='''+user.pb_cmp_cd+''' and pb_now between '''
          +FormatDateTime('yyyy-mm-dd 00:00:00', FrmIPDAndOPDReport.de_date.Date)
          +''' and '''+FormatDateTime('yyyy-mm-dd 23:59:59', FrmIPDAndOPDReport.de_todate.Date)
          +''' order by pb_user_create, pb_now';
        end;
        temp2 := 'reg_icd10_opd_user.rtm';

      end
      else
      begin
        if trim(FrmIPDAndOPDReport.e_emp_cd.Text)<>'' then
        begin
          s2 := 'select * from v_ipd_user where pb_cmp_cd='''+user.pb_cmp_cd+''' and pb_now between '''
          +FormatDateTime('yyyy-mm-dd 00:00:00', FrmIPDAndOPDReport.de_date.Date)
          +''' and '''+FormatDateTime('yyyy-mm-dd 23:59:59', FrmIPDAndOPDReport.de_todate.Date)
          +''' and pb_user_create='''+FrmIPDAndOPDReport.e_emp_cd.Text+''' order by pb_now';
        end
        else
        begin
          s2 := 'select * from v_ipd_user where pb_cmp_cd='''+user.pb_cmp_cd+''' and pb_now between '''
          +FormatDateTime('yyyy-mm-dd 00:00:00', FrmIPDAndOPDReport.de_date.Date)
          +''' and '''+FormatDateTime('yyyy-mm-dd 23:59:59', FrmIPDAndOPDReport.de_todate.Date)
          +''' order by pb_user_create, pb_now';
        end;
        temp2 := 'reg_icd10_ipd_user.rtm';
      end;

      PRT.caption := PChar(path+F_REPORT_PATH+'');
        if FileExists(path+F_REPORT_PATH+temp2) then
          PRT.AFile := PChar(path+F_REPORT_PATH+temp2)
        else
          PRT.AFile := PChar('');
        
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.DeviceType := PChar('Screen');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    FrmIPDAndOPDReport.Free;
  end;
end;

procedure TfraRegReport.at_content_reigthExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmRegNew := TfrmRegNew.Create(self);
  try
    frmRegNew.Caption := 'รายงานยอดผู้ป่วยแบ่งตามประเภทการชำระเงิน';
    frmRegNew.rb_new.Visible := false;
    frmRegNew.rb_old.Visible := false;
    if frmRegNew.ShowModal=id_ok then
    begin
      //S1 :='select '' รายงานยอดผู้ป่วยแบ่งตามประเภทการชำระเงิน  '' as Title from opm_pt where op_hn=''2006000001''';
      S1 :='select '' รายงานยอดผู้ป่วยแบ่งตามประเภทการชำระเงิน  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_end.Date)+''') as pb_invoice_date from opm_pt where op_hn=''2006000001''';

      {s2 := 'select a.op_hn_local, a.op_opd_card_date, a.op_card_date, a.op_new_sts, c.fn_pay_des, a.pb_right_cd, '+
           '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname from opm_pt_local a '+
           'left join opm_pt b on(b.op_hn=a.op_hn) '+
           'left join fnm_pay c on(c.fn_pay_cd=a.pb_right_cd) '+
           'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.op_opd_card_date between '+
           QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
           QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' order by a.pb_right_cd, a.op_hn_local');}
      s2 := 'select * from v_reg_finopd '+
            'where pb_cmp_cd='''+user.pb_cmp_cd+''' and op_asgn_date between '+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' order by fn_pay_des, op_hn_local');
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_pt_right.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_pt_right.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmRegNew.Free;
  end;
end;

procedure TfraRegReport.at_appoint1Execute(Sender: TObject);
var
  s1, s2, fn_pay_sts, DepartmentCode: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmRegNew := TfrmRegNew.Create(self);
  try
    frmRegNew.Caption := 'รายงานการนัดประจำวัน';
    frmRegNew.Label4.Visible := true;
    frmRegNew.e_right.Visible := true;
    frmRegNew.rb_new.Visible := false;
    frmRegNew.rb_old.Visible := false;
    frmRegNew.Label35.Visible := true;
    frmRegNew.e_card_dep_cd.Visible := true;
    frmRegNew.e_dep.Visible := true;
    if frmRegNew.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานการนัดประจำวัน  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_end.Date)+''') as pb_invoice_date from opm_pt where op_hn=''2006000001''';

      DepartmentCode := '';
      if trim(frmRegNew.e_card_dep_cd.Text) <>'' then
      begin
        DepartmentCode := ' and a.am_to_dep_cd='+QtdStr(frmRegNew.e_card_dep_cd.Text, ' ');
      end;

      if frmRegNew.e_right.ItemIndex=0 then
      begin
        s2 := 'select a.am_to_dr_cd, a.am_req_no, a.am_req_date, d.op_hn_local, a.am_xcaption, '+
              '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
              '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as drname, '+
              'f.em_dr_mobi, a.am_xstart, a.am_xmessage, e.pb_dep_des, g.fn_pay_des, '+
              'timestampdiff(256, char((current timestamp)-c.op_birth)) as ages, (coalesce(c.op_tel, '''')||'' ''||coalesce(c.op_ref_tel, '''')) as op_tel  '+
              'from '+
              'amt_head a '+
              'left join amt_detail b on(b.am_req_no=a.am_req_no) '+
              'left join opm_pt c on(c.op_hn=a.op_hn) '+
              'left join opm_pt_local d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn) '+
              'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.am_to_dr_cd and f.em_type=''D'') '+
              'left join pbm_depart e on(e.pb_dep_cd=a.am_to_dep_cd and e.pb_dep_cmp_cd=a.pb_cmp_cd) '+
              'left join fnm_pay g on(g.fn_pay_cd=a.fn_pay_cd) '+
              'where a.am_sts<>''CANCEL'' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.am_xstart between '+
              QtdBDMY(frmRegNew.de_start.Date, '00:00:00', ' and ')+
              QtdBDMY(frmRegNew.de_end.Date, '23:59:59', ' ')+DepartmentCode+
              ' order by a.am_to_dr_cd, d.op_hn_local, a.am_req_no ';
      end
      else
      begin
        case frmRegNew.e_right.ItemIndex of
          1: fn_pay_sts := 'U';
          2: fn_pay_sts := 'C';
          3: fn_pay_sts := 'S';
          4: fn_pay_sts := 'R';
        end;

        s2 := 'select a.am_to_dr_cd, a.am_req_no, a.am_req_date, d.op_hn_local, a.am_xcaption, '+
              '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
              '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as drname, '+
              'f.em_dr_mobi, a.am_xstart, a.am_xmessage, e.pb_dep_des, g.fn_pay_des, '+
              'timestampdiff(256, char((current timestamp)-c.op_birth)) as ages, (coalesce(c.op_tel, '''')||'' ''||coalesce(c.op_ref_tel, '''')) as op_tel '+
              'from '+
              'amt_head a '+
              'left join amt_detail b on(b.am_req_no=a.am_req_no) '+
              'left join opm_pt c on(c.op_hn=a.op_hn) '+
              'left join opm_pt_local d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn) '+
              'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.am_to_dr_cd and f.em_type=''D'') '+
              'left join pbm_depart e on(e.pb_dep_cd=a.am_to_dep_cd and e.pb_dep_cmp_cd=a.pb_cmp_cd) '+
              'left join fnm_pay g on(g.fn_pay_cd=a.fn_pay_cd) '+
              'where a.am_sts<>''CANCEL'' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and g.fn_pay_cd2='+QtdStr(fn_pay_sts, ' ')+' and a.am_xstart between '+
              QtdBDMY(frmRegNew.de_start.Date, '00:00:00', ' and ')+
              QtdBDMY(frmRegNew.de_end.Date, '23:59:59', ' ')+DepartmentCode+
              ' order by a.am_to_dr_cd, d.op_hn_local, a.am_req_no ';
      end;
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_appoint1.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_appoint1.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmRegNew.Free;
  end;
end;

procedure TfraRegReport.at_appointExecute(Sender: TObject);
var
  s1, s2, fn_pay_sts, DepartmentCode: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmRegNew := TfrmRegNew.Create(self);
  try
    frmRegNew.Caption := 'รายงานการนัดประจำวัน';
    frmRegNew.Label4.Visible := true;
    frmRegNew.e_right.Visible := true;
    frmRegNew.rb_new.Visible := false;
    frmRegNew.rb_old.Visible := false;
    frmRegNew.Label35.Visible := true;
    frmRegNew.e_card_dep_cd.Visible := true;
    frmRegNew.e_dep.Visible := true;
    if frmRegNew.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานการนัดประจำวัน  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_end.Date)+''') as pb_invoice_date from opm_pt where op_hn=''2006000001''';

      DepartmentCode := '';
      if trim(frmRegNew.e_card_dep_cd.Text) <>'' then
      begin
        DepartmentCode := ' and a.am_to_dep_cd='+QtdStr(frmRegNew.e_card_dep_cd.Text, ' ');
      end;

      if frmRegNew.e_right.ItemIndex=0 then
      begin
        s2 := 'select a.am_to_dr_cd, a.am_req_no, a.am_req_date, d.op_hn_local, a.am_xcaption, '+
              '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
              '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as drname, '+
              'f.em_dr_mobi, a.am_xstart, a.am_xmessage, e.pb_dep_des, g.fn_pay_des, '+
              'char(date(c.op_birth), local) as op_birth, '+
              'timestampdiff(256, char((current timestamp)-c.op_birth)) as ages, c.op_tel, k.pb_icd10_des, '+
              '(case when f_card_count(a.pb_cmp_cd, a.op_hn)>0 then ''SCAN'' else ''---'' end) as SCAN_STS '+
              'from '+
              'amt_head a '+
              'left join amt_detail b on(b.am_req_no=a.am_req_no) '+
              'left join opm_pt c on(c.op_hn=a.op_hn) '+
              'left join opm_pt_local d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn) '+
              'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.am_to_dr_cd and f.em_type=''D'') '+
              'left join pbm_depart e on(e.pb_dep_cd=a.am_to_dep_cd and e.pb_dep_cmp_cd=a.pb_cmp_cd) '+
              'left join fnm_pay g on(g.fn_pay_cd=a.fn_pay_cd) '+
              'left join PBT_OPD_ICD10D h on(h.pb_cmp_cd=a.pb_cmp_cd and h.op_hn=a.op_hn and h.op_vt_no=a.op_vt_no and '+
              'h.op_vt_date = a.op_vt_date and h.op_asgn_no=a.op_asgn_no and h.op_asgn_date=a.op_asgn_date and h.icd10_type=1)'+
              'left join PBM_ICD10 k on(k.pb_icd10_cd=h.icd10_diag_cd) '+
              'where a.am_sts<>''CANCEL'' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.am_xstart between '+
              QtdBDMY(frmRegNew.de_start.Date, '00:00:00', ' and ')+
              QtdBDMY(frmRegNew.de_end.Date, '23:59:59', ' ')+DepartmentCode+
              ' order by a.am_to_dr_cd, d.op_hn_local, a.am_req_no ';
      end
      else
      begin
        case frmRegNew.e_right.ItemIndex of
          1: fn_pay_sts := 'U';
          2: fn_pay_sts := 'C';
          3: fn_pay_sts := 'S';
          4: fn_pay_sts := 'R';
        end;

        s2 := 'select a.am_to_dr_cd, a.am_req_no, a.am_req_date, d.op_hn_local, a.am_xcaption, '+
              '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
              '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as drname, '+
              'f.em_dr_mobi, a.am_xstart, a.am_xmessage, e.pb_dep_des, g.fn_pay_des, '+
              'char(date(c.op_birth), local) as op_birth, '+
              'timestampdiff(256, char((current timestamp)-c.op_birth)) as ages, c.op_tel, k.pb_icd10_des, '+
              '(case when f_card_count(a.pb_cmp_cd, a.op_hn)>0 then ''SCAN'' else ''---'' end) as SCAN_STS '+
              'from '+
              'amt_head a '+
              'left join amt_detail b on(b.am_req_no=a.am_req_no) '+
              'left join opm_pt c on(c.op_hn=a.op_hn) '+
              'left join opm_pt_local d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn) '+
              'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.am_to_dr_cd and f.em_type=''D'') '+
              'left join pbm_depart e on(e.pb_dep_cd=a.am_to_dep_cd and e.pb_dep_cmp_cd=a.pb_cmp_cd) '+
              'left join fnm_pay g on(g.fn_pay_cd=a.fn_pay_cd) '+
              'left join PBT_OPD_ICD10D h on(h.pb_cmp_cd=a.pb_cmp_cd and h.op_hn=a.op_hn and h.op_vt_no=a.op_vt_no and '+
              'h.op_vt_date = a.op_vt_date and h.op_asgn_no=a.op_asgn_no and h.op_asgn_date=a.op_asgn_date and h.icd10_type=1)'+
              'left join PBM_ICD10 k on(k.pb_icd10_cd=h.icd10_diag_cd) '+
              'where a.am_sts<>''CANCEL'' and a.pb_cmp_cd='''+user.pb_cmp_cd+''' and g.fn_pay_cd2='+QtdStr(fn_pay_sts, ' ')+' and a.am_xstart between '+
              QtdBDMY(frmRegNew.de_start.Date, '00:00:00', ' and ')+
              QtdBDMY(frmRegNew.de_end.Date, '23:59:59', ' ')+DepartmentCode+
              ' order by a.am_to_dr_cd, d.op_hn_local, a.am_req_no ';
      end;
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_appoint.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_appoint.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmRegNew.Free;
  end;
end;

procedure TfraRegReport.at_asgn_rigthExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
//  if frmRegAsgnRigth=nil then
  frmRegAsgnRigth := TfrmRegAsgnRigth.Create(self);
  try
    frmRegAsgnRigth.Caption := 'รายงานเหตุผลการส่งตัวกรณีตรวจสอบสิท UC/ปกส. online ไม่ได้';
    if frmRegAsgnRigth.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานเหตุผลการส่งตัวกรณีตรวจสอบสิท UC/ปกส. online ไม่ได้  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy hh:mm:ss', frmRegAsgnRigth.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy hh:mm:ss', frmRegAsgnRigth.de_end.Date)+''') as op_asgn_date from opm_pt where op_hn=''2006000001''';

      s2 := 'select * from v_assign_rigth '+
            'where pb_cmp_cd='''+user.pb_cmp_cd+''' '+
            'and timestamp(op_asgn_date,OP_ASGN_TIME) between '+
         QtdBDMY_WTIME(frmRegAsgnRigth.de_start.date, ' and ')+
         QtdBDMY_WTIME(frmRegAsgnRigth.de_end.date, ' ');


//            'and ((op_asgn_date >= '+
//            QtdBDMY_WO(frmRegAsgnRigth.de_start.Date,') and ')+
//            '(OP_ASGN_TIME >= '''+FormatDateTime('hh:mm:ss', frmRegAsgnRigth.de_start.Date)+''' ))'+
//            'or ((op_asgn_date <= '+
//            QtdBDMY_WO(frmRegAsgnRigth.de_end.Date,') and ')+
//            '(OP_ASGN_TIME <= '''+FormatDateTime('hh:mm:ss', frmRegAsgnRigth.de_end.Date)+''')) ';
//             QtdBDMY_WO_TIME_SQL

//      if frmRegAsgnRigth.e_card_dep_cd.Text <>'' then
//      begin
//        s2 := s2+ ' and pb_dep_cd='''+frmRegAsgnRigth.e_card_dep_cd.Text+''' ';
//      end;
//
//      if frmRegAsgnRigth.e_right_cd.Text <>'' then
//      begin
//        s2 := s2+ ' and fn_pay_cd='''+frmRegAsgnRigth.e_right_cd.Text+''' ';
//      end;

      s2 := s2+ ' order by op_asgn_date,  op_asgn_time';

      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_asgn_right.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_asgn_right.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmRegAsgnRigth.Free;
  end;

end;

procedure TfraRegReport.at_borrowExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  //frmRegNew := TfrmRegNew.Create(self);
  try
    //frmRegNew.Caption := 'รายงานการยืมบัตรที่ยังไม่ได้รับคืน';
    //if frmRegNew.ShowModal=id_ok then
    begin
      //S1 :='select '' รายงานยอดผู้ป่วยแบ่งตามประเภทการชำระเงิน  '' as Title from opm_pt where op_hn=''2006000001''';
      S1 :='select '' รายงานการยืมบัตรที่ยังไม่ได้รับคืน  '' as Title '+ //(''วันที่ '+
           //FormatDateTime('dd/mm/yyyy', frmRegNew.de_start.Date)+' ถึง '+
           //FormatDateTime('dd/mm/yyyy', frmRegNew.de_end.Date)+''') as pb_invoice_date
           'from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');

      s2 := 'select  a.op_hn_local, a.op_req_date, c.pb_dep_des, (d.pb_pfx_des||'' ''||d.em_name||'' ''||d.em_sname) as user_name, '+
            '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname '+
            'from '+
            'opt_req_card  a '+
            'left join opm_pt b on(b.op_hn=a.op_hn) '+
            'left join pbm_depart c on(c.pb_dep_cd=a.op_req_dep and c.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'left join emm_employee d on(d.em_cmp_cd=a.pb_cmp_cd and d.em_cd=a.op_req_cd) '+
            'where '+
            'a.op_req_cd<>'''' and a.op_rcv_cd='''' and a.pb_cmp_cd='+QuotedStr(user.pb_cmp_cd)+' order by a.op_req_date, a.op_hn_local ';

      {s2 := 'select a.am_to_dr_cd, a.am_req_no, a.am_req_date, d.op_hn_local, a.am_xcaption, '+
            '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            '(f.pb_pfx_des||'' ''||f.em_name||'' ''||f.em_sname) as drname, '+
            'f.em_dr_mobi, a.am_xstart, a.am_xmessage '+
            'from '+
            'amt_head a '+
            'left join amt_detail b on(b.am_req_no=a.am_req_no) '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn) '+
            'left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.am_to_dr_cd and f.em_type=''D'') '+
            'where a.pb_cmp_cd=''1'' and a.am_req_date between '+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' order by a.am_to_dr_cd, a.am_req_no, d.op_hn_local');
      }
      {if frmDocDate.cb_preview.Checked then
        PRT.DeviceType := PChar('Screen')
      else
        PRT.DeviceType := PChar('Printer');
        }
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_borrow.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_borrow.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    //frmRegNew.Free;
  end;
end;

procedure TfraRegReport.at_opd36Execute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
  s3: string;
begin
  frmOPDPT := TfrmOPDPT.Create(self);
  try
    if frmOPDPT.ShowModal=id_ok then
    begin
      S1 :='select ''รายงานการรักษาผู้ป่วยนอก ICD 10  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmOPDPT.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmOPDPT.de_end.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd=''1''';

      S2 := 'select * from v_opdpt3 where pb_cmp_cd='+
        QtdStr(user.pb_cmp_cd, ' and op_vt_date between ')+
        QtdBDMY_WO_TIME(frmOPDPT.de_start.Date, ' and ')+
        QtdBDMY_WO_TIME(frmOPDPT.de_end.Date, '');
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_opdpt1.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_opdpt1.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmOPDPT.Free;
  end;

end;

procedure TfraRegReport.at_opd3Execute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
  FormatDT: string;
begin
  frmRegOPD := TfrmRegOPD.Create(self);
  try
    frmRegOPD.Caption := 'รายงาน OPD Card ที่ยังไม่กลับแผนกเวชระเบียน';
    frmRegOPD.de_start.Properties.Kind := ckDateTime;
    frmRegOPD.de_start.Properties.ShowTime := true;
    frmRegOPD.de_end.Properties.Kind := ckDateTime;
    frmRegOPD.de_end.Properties.ShowTime := true;
    if frmRegOPD.ShowModal=id_ok then
    begin
      if frmRegOPD.cb_time.checked then
      begin
        FormatDT := 'dd/mm/yyyy hh:mm:ss';
      end
      else
      begin
        FormatDT := 'dd/mm/yyyy';
      end;

      S1 :='select '' รายงาน OPD Card ที่ยังไม่กลับแผนกเวชระเบียน  '' as Title, (''วันที่ '+
           FormatDateTime(FormatDT, frmRegOPD.de_start.Date)+' ถึง '+
           FormatDateTime(FormatDT, frmRegOPD.de_end.Date)+''') as pb_invoice_date from dummy where T=''T''';

      {S2 := 'select distinct a.op_hn_local, '+
            '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, '+
            'd.fn_pay_des, f.pb_dep_des  '+
            'from opm_pt_local a '+
            'left join opm_pt b on(b.op_hn=a.op_hn) '+
            //'left join opt_assign c on(c.op_hn=a.op_hn and c.pb_cmp_cd=b.pb_cmp_cd) '+
            'left join fnm_pay d on(d.fn_pay_cd=c.fn_pay_cd) '+
            'left join pbm_depart f on(f.pb_dep_cd=c.pb_dep_cd and f.pb_dep_cmp_cd=b.pb_cmp_cd) '+
            'where '+
            'b.op_card_sts=''SENDTO'' and b.pb_cmp_cd='''+user.pb_cmp_cd+''' and (c.op_vt_date between '+
            QtdBDMY_WO_TIME(frmRegOPD.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegOPD.de_end.Date, ') and (')
             order by b.op_hn_local');}

      S2 := 'select a.op_hn_local, (b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname, a.op_opd_card_date, a.op_opd_card_time, '+
            'd.fn_pay_des, f.pb_dep_des '+
            'from opm_pt_local a '+
            'left join opm_pt b on(b.op_hn=a.op_hn) '+
            'left join fnm_pay d on(d.fn_pay_cd=a.pb_right_cd) '+
            'left join pbm_depart f on(f.pb_dep_cd=a.op_dep_cd and f.pb_dep_cmp_cd=a.pb_cmp_cd) '+
            'where a.op_card_sts=''SENDTO'' and '+
            'a.pb_cmp_cd='''+user.pb_cmp_cd+''' and (a.op_opd_card_date '+
            'between '+QtdBDMY_WO_TIME(frmRegOPD.de_start.Date, ' and ')+QtdBDMY_WO_TIME(frmRegOPD.de_end.Date, ') ');
      if frmRegOPD.cb_time.Checked then
        S2 := S2 +'and (a.op_opd_card_time between '+QtdBDMY_WO_DATE(frmRegOPD.de_start.Date, ' and ')+QtdBDMY_WO_DATE(frmRegOPD.de_end.Date, ') order by f.pb_dep_des, a.op_hn_local ')
      else
        S2 := S2 + ' order by f.pb_dep_des, a.op_hn_local';
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_opd3.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_opd3.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmRegOPD.Free;
  end;
end;

procedure TfraRegReport.at_opdExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
  s3: string;
begin
  frmOPDPT := TfrmOPDPT.Create(self);
  try
    if frmOPDPT.ShowModal=id_ok then
    begin
      S1 :='select ''รายงานการรักษาผู้ป่วยนอก  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmOPDPT.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmOPDPT.de_end.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd=''1''';

      S2 := 'select * from v_opdpt where pb_cmp_cd='+
        QtdStr(user.pb_cmp_cd, ' and op_vt_date between ')+
        QtdBDMY_WO_TIME(frmOPDPT.de_start.Date, ' and ')+
        QtdBDMY_WO_TIME(frmOPDPT.de_end.Date, '');
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_opdpt.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_opdpt.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmOPDPT.Free;
  end;
end;

procedure TfraRegReport.at_icd10Execute(Sender: TObject);
var
  s1, s2, temp, temp1, temp2, temp3: string;
  MISC: TMISC;
  PRT: TPRT;
  a1, a2, month: string;
  day: integer;
begin
  frmIcd10Month := TfrmIcd10Month.Create(self);
  frmIcd10Month.se_year.Value := strtoint(FormatDateTime('YYYY', now))+543;
  frmIcd10Month.rg_month.ItemIndex := strtoint(FormatDateTime('MM', now))-1;
  frmIcd10Month.e_hospital_cd.Text := user.pb_cmp_cd;
  frmIcd10Month.e_hospital_cd.ExitControl;
  try
    if frmIcd10Month.ShowModal=id_ok then
    begin
      if frmIcd10Month.rbopd.Checked then
      begin
        temp1 := 'คนไข้นอก';
      end
      else
      begin
        temp1 := 'คนไข้ใน';
      end;

      case frmIcd10Month.cb_diag.ItemIndex of
        0: temp2 := 'โรคหลัก';
        1: temp2 := 'โรคร่วม';
        2: temp2 := 'โรคแทรก';
        3: temp2 := 'ทั้งหมด';
      end;

      a1 := inttostr(round(frmIcd10Month.se_year.Value-543))+'-'+inttostr(frmIcd10Month.rg_month.ItemIndex+1)+'-1';
      day := MonthDays[IsLeapYear(frmIcd10Month.se_year.Value-543)][frmIcd10Month.rg_month.ItemIndex+1];
      a2 := inttostr(round(frmIcd10Month.se_year.Value-543))+'-'+inttostr(frmIcd10Month.rg_month.ItemIndex+1)+'-'+inttostr(day);
      GetFormatSettings;
      month := LongMonthNames[frmIcd10Month.rg_month.ItemIndex+1];

      S1 := 'select ''รายงาน ICD 10'' as Title, '''+frmIcd10Month.e_hospital.Text+''' as Title2, '''+month+' '''+
            'as month , '''+temp1+
            ''' as opd, '''+temp2+''' as diag, '''+month+' '+inttostr(round(frmIcd10Month.se_year.Value))+
            ''' as Title1  from pbm_cmp where pb_cmp_cd='''+
            frmIcd10Month.e_hospital_cd.Text+'''';
      PRT.DeviceType := PChar('Screen');

      if frmIcd10Month.rbopd.Checked then
      begin
        if frmIcd10Month.cb_diag.ItemIndex=3 then
        begin
          {S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_opd_icd10d a '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+frmIcd10Month.e_hospital_cd.Text+ ''' and a.op_vt_date between '''+a1 +''' and '''+a2+
              ''' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type in (1, 2, 3) '+
              'order by count(a.icd10_diag_cd) desc';}
          s2 := 'select a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.icd10_diag_cd, b.pb_icd10_des, sum(1) as count '+
                'from PBT_OPD_ICD10D a '+
                'left join PBM_ICD10 b on(a.ICD10_DIAG_CD=b.pb_icd10_cd) '+
                'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_vt_date between ')+QtdStr(a1, ' and ')+
                //QtdStr(a2, ' and a.ICD10_TYPE in (1, 2, 3) ')+
                QtdStr(a2, ' and a.ICD10_TYPE in (1) ')+
                'group by a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.icd10_diag_cd, b.pb_icd10_des '+
                'order by a.op_hn, a.op_vt_date, a.op_vt_no ';
        end
        else
          {S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_opd_icd10d a '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+frmIcd10Month.e_hospital_cd.Text+ ''' and a.op_vt_date between '''+a1 +''' and '''+a2+
              ''' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type='+inttostr(frmIcd10Month.cb_diag.ItemIndex+1)+' '+
              'order by count(a.icd10_diag_cd) desc';}
          s2 := 'select a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.icd10_diag_cd, b.pb_icd10_des, sum(1) as count '+
                'from PBT_OPD_ICD10D a '+
                'left join PBM_ICD10 b on(a.ICD10_DIAG_CD=b.pb_icd10_cd) '+
                'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_vt_date between ')+QtdStr(a1, ' and ')+
                QtdStr(a2, ' and a.ICD10_TYPE = ')+inttostr(frmIcd10Month.cb_diag.ItemIndex+1)+
                ' group by a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.icd10_diag_cd, b.pb_icd10_des '+
                'order by a.op_hn, a.op_vt_date, a.op_vt_no ';
      end
      else
      begin
        if frmIcd10Month.cb_diag.ItemIndex=3 then
        begin
          S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_ipd_icd10d a '+
              'left join ipt_visit c on(c.ip_cmp_cd=a.pb_cmp_cd and c.ip_an=a.ip_an) '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+frmIcd10Month.e_hospital_cd.Text+ ''' and c.op_vt_date between '''+a1 +''' and '''+a2+
              ''' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type in (1, 2, 3) '+
              'order by count(a.icd10_diag_cd) desc';
        end
        else
          S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_ipd_icd10d a '+
              'left join ipt_visit c on(c.ip_cmp_cd=a.pb_cmp_cd and c.ip_an=a.ip_an) '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+frmIcd10Month.e_hospital_cd.Text+ ''' and c.op_vt_date between '''+a1 +''' and '''+a2+
              ''' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type='+inttostr(frmIcd10Month.cb_diag.ItemIndex+1)+' '+
              'order by count(a.icd10_diag_cd) desc';
      end;

      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_icd10.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_icd10.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmIcd10Month.Free;
  end;
end;

procedure TfraRegReport.at_icd10_causeExecute(Sender: TObject);
var
  s1, s2, temp, temp1, temp2, temp3: string;
  MISC: TMISC;
  PRT: TPRT;
  a1, a2, month: string;
  day: integer;
begin
  frmIcd10Month := TfrmIcd10Month.Create(self);
  frmIcd10Month.se_year.Value := strtoint(FormatDateTime('YYYY', now))+543;
  frmIcd10Month.rg_month.ItemIndex := strtoint(FormatDateTime('MM', now))-1;
  frmIcd10Month.e_hospital_cd.Text := user.pb_cmp_cd;
  frmIcd10Month.e_hospital_cd.ExitControl;
  try
    if frmIcd10Month.ShowModal=id_ok then
    begin
      if frmIcd10Month.rbopd.Checked then
      begin
        temp1 := 'คนไข้นอก';
      end
      else
      begin
        temp1 := 'คนไข้ใน';
      end;

      case frmIcd10Month.cb_diag.ItemIndex of
        0: temp2 := 'โรคหลัก';
        1: temp2 := 'โรคร่วม';
        2: temp2 := 'โรคแทรก';
        3: temp2 := 'ทั้งหมด';
      end;

      a1 := inttostr(round(frmIcd10Month.se_year.Value-543))+'-'+inttostr(frmIcd10Month.rg_month.ItemIndex+1)+'-1';
      day := MonthDays[IsLeapYear(frmIcd10Month.se_year.Value-543)][frmIcd10Month.rg_month.ItemIndex+1];
      a2 := inttostr(round(frmIcd10Month.se_year.Value-543))+'-'+inttostr(frmIcd10Month.rg_month.ItemIndex+1)+'-'+inttostr(day);
      GetFormatSettings;
      month := LongMonthNames[frmIcd10Month.rg_month.ItemIndex+1];

      S1 := 'select ''รายงาน ICD 10'' as Title, '''+frmIcd10Month.e_hospital.Text+''' as Title2, '''+month+' '''+
            'as month , '''+temp1+
            ''' as opd, '''+temp2+''' as diag, '''+month+' '+inttostr(round(frmIcd10Month.se_year.Value))+
            ''' as Title1  from pbm_cmp where pb_cmp_cd='''+
            frmIcd10Month.e_hospital_cd.Text+'''';
      PRT.DeviceType := PChar('Screen');

      if frmIcd10Month.rbopd.Checked then
      begin
        if frmIcd10Month.cb_diag.ItemIndex=3 then
        begin
          S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_opd_icd10d a '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+frmIcd10Month.e_hospital_cd.Text+ ''' and a.op_vt_date between '''+a1 +''' and '''+a2+
              ''' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type in (1, 2, 3) '+
              'order by count(a.icd10_diag_cd) desc';
        end
        else
          S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_opd_icd10d a '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+frmIcd10Month.e_hospital_cd.Text+ ''' and a.op_vt_date between '''+a1 +''' and '''+a2+
              ''' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type='+inttostr(frmIcd10Month.cb_diag.ItemIndex+1)+' '+
              'order by count(a.icd10_diag_cd) desc';
      end
      else
      begin
        if frmIcd10Month.cb_diag.ItemIndex=3 then
        begin
          S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_ipd_icd10d a '+
              'left join ipt_visit c on(c.ip_cmp_cd=a.pb_cmp_cd and c.ip_an=a.ip_an) '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+frmIcd10Month.e_hospital_cd.Text+ ''' and c.op_vt_date between '''+a1 +''' and '''+a2+
              ''' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type in (1, 2, 3) '+
              'order by count(a.icd10_diag_cd) desc';
        end
        else
          S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_ipd_icd10d a '+
              'left join ipt_visit c on(c.ip_cmp_cd=a.pb_cmp_cd and c.ip_an=a.ip_an) '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+frmIcd10Month.e_hospital_cd.Text+ ''' and c.op_vt_date between '''+a1 +''' and '''+a2+
              ''' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type='+inttostr(frmIcd10Month.cb_diag.ItemIndex+1)+' '+
              'order by count(a.icd10_diag_cd) desc';
      end;

      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_icd10.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_icd10.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmIcd10Month.Free;
  end;
end;

procedure TfraRegReport.at_icd10_top10_by_yearExecute(Sender: TObject);
var
  s1, s2: string;
  year: integer;
  MISC: TMISC;
  PRT: TPRT;
begin
    //frmToptenUnit
  FrmIcd10Top10ByYear := TFrmIcd10Top10ByYear.Create(self);
  FrmIcd10Top10ByYear.cb_year.Text := inttostr(YearOf(dm_master.GetDateTime)+543);
  FrmIcd10Top10ByYear.Caption := '34. 10  อันดับโรคประจำปี (IPD)';
  //frmReportTopTen.Caption := 'รายงานสถิติแยกตามโรคประจำเดือน';
  try
    if FrmIcd10Top10ByYear.ShowModal=id_ok then
    begin
      S1 :='select '' 10  อันดับโรคประจำปี'+FrmIcd10Top10ByYear.cb_year.Text+' (IPD) '''+
        //frmReportTopTen.cb_month.Text+' ปี '+FormatFloat('#', frmReportTopTen.ce_year.Value)+
        ' from pbm_cmp where pb_cmp_cd='''+User.pb_cmp_cd+'''';
      PRT.DeviceType := PChar('Screen');
      year := StrToInt(FrmIcd10Top10ByYear.cb_year.Text)-543;
      //S2 := 'select * from table(f_icd10_diag_group('''+user.pb_cmp_cd+''', '+frmReportTopTen.cb_month.Text+', '+frmReportTopTen.ce_year.Text+'))';
      s2 := 'select sum(count) as counts, icd10_diag_cd, pb_icd10_des '+
            'from v_icd10_ipd_count where pb_cmp_cd='+QtdStr(User.pb_cmp_cd, ' and ip_adm_date between ''')+
             inttostr(year)+'-01-01'' and '''+inttostr(year)+'-12-31'' '+
            'group by icd10_diag_cd, pb_icd10_des order by counts desc FETCH FIRST 10 ROWS ONLY';
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_icd10_diag_ipd.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_icd10_diag_ipd.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    FrmIcd10Top10ByYear.Free;
  end;

end;

procedure TfraRegReport.at_ipd1Execute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
  s3: string;
begin
  {frmRegNew := TfrmRegNew.Create(self);
  try
    frmRegNew.Caption := 'รายงานการจำหน่ายผู้ป่วย';
    frmRegNew.rb_new.Visible := false;
    frmRegNew.rb_old.Visible := false;
    if frmRegNew.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานการจำหน่ายผู้ป่วย  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_end.Date)+''') as pb_invoice_date from opm_pt where op_hn=''2006000001''';

      S2 := 'select b.op_hn_local, '+
            'char(a.ip_adm_date, local)||'' ''||char(a.ip_adm_time) as ip_adm_datetime, '+
            'char(a.ip_dischr_date, local)||'' ''||char(a.ip_dischr_time, local) as ip_dischr_datetime, '+
            'a.ip_an, (c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            'e.fn_pay_des, f.pb_dep_des '+
            'from ipt_visit a '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local b on(b.pb_cmp_cd=a.ip_cmp_cd and b.op_hn=a.op_hn) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbm_depart f on(f.pb_dep_cmp_cd=a.ip_cmp_cd and f.pb_dep_cd=a.ip_adm_to_dep) '+
            'where a.ip_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.ip_dischr_date between ')+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' order by b.op_hn_local');

      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_ipd1.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_ipd1.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    //frmRegNew.Free;
  end;}
  frmPrtSelectAN := TfrmPrtSelectAN.Create(self);
  try
    frmPrtSelectAN.Caption := 'รายงานการจำหน่ายผู้ป่วย';
    //frmPrtSelectAN.rb_new.Visible := false;
    //frmPrtSelectAN.rb_old.Visible := false;
    if frmPrtSelectAN.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานการจำหน่ายผู้ป่วย  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmPrtSelectAN.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmPrtSelectAN.de_end.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '');
      if trim(frmPrtSelectAN.e_card_dep_cd.Text)<>'' then
      begin
        s3 := ' and a.ip_adm_to_dep='+QtdStr(frmPrtSelectAN.e_card_dep_cd.Text, ' ');
      end;

      if frmPrtSelectAN.e_right.ItemIndex=1 then
      begin
        s3 := ' and e.fn_pay_cd2=''U'' ';
      end
      else if frmPrtSelectAN.e_right.ItemIndex=2 then
      begin
        s3 := ' and e.fn_pay_cd2 in (''C'', ''R'') ';
      end
      else if frmPrtSelectAN.e_right.ItemIndex=3 then
      begin
        s3 := ' and e.fn_pay_cd2=''S'' ';
      end;
      
      S2 := 'select b.op_hn_local, '+
            'char(a.ip_adm_date, local)||'' ''||char(a.ip_adm_time) as ip_adm_datetime, '+
            'char(a.ip_dischr_date, local)||'' ''||char(a.ip_dischr_time, local) as ip_dischr_datetime, '+
            'a.ip_an, (c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            'e.fn_pay_des, f.pb_dep_des, case when x.icd10_adj_rwt is null then ''0'' else x.icd10_adj_rwt  end icd10_adj_rwt '+
            'from ipt_visit a '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local b on(b.pb_cmp_cd=a.ip_cmp_cd and b.op_hn=a.op_hn) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbm_depart f on(f.pb_dep_cmp_cd=a.ip_cmp_cd and f.pb_dep_cd=a.ip_adm_to_dep) '+

            'left join PBT_IPD_ICD10H x on a.ip_cmp_cd = x.pb_cmp_cd and a.op_hn = x.op_hn and a.ip_an = x.ip_an '+//art add 19/6/62

            'where a.ip_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.ip_dischr_date between ')+
            QtdBDMY_WO_TIME(frmPrtSelectAN.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmPrtSelectAN.de_end.Date, s3+' order by b.op_hn_local');

      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_ipd1.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_ipd1.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmPrtSelectAN.Free;
  end;
end;

procedure TfraRegReport.at_ipd22Execute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if frmRegListRigthIPD=nil then
    frmRegListRigthIPD := TfrmRegListRigth.Create(self);
  try
    frmRegListRigthIPD.Caption := 'รายงานยอดผู้ป่วยในแบ่งตามประเภทการชำระเงิน';
    if frmRegListRigthIPD.ShowModal=id_ok then
    begin
      //S1 :='select '' รายงานยอดผู้ป่วยแบ่งตามประเภทการชำระเงิน  '' as Title from opm_pt where op_hn=''2006000001''';
      S1 :='select '' รายงานยอดผู้ป่วยในแบ่งตามประเภทการชำระเงิน  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy hh:mm:ss', frmRegListRigthIPD.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy hh:mm:ss', frmRegListRigthIPD.de_end.Date)+''') as pb_invoice_date from opm_pt where op_hn=''2006000001''';

      {s2 := 'select a.op_hn_local, a.op_opd_card_date, a.op_card_date, a.op_new_sts, c.fn_pay_des, a.pb_right_cd, '+
           '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname from opm_pt_local a '+
           'left join opm_pt b on(b.op_hn=a.op_hn) '+
           'left join fnm_pay c on(c.fn_pay_cd=a.pb_right_cd) '+
           'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.op_opd_card_date between '+
           QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
           QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' order by a.pb_right_cd, a.op_hn_local');}
      s2 := 'select * from v_reg_finipd22 '+
            'where pb_cmp_cd='''+user.pb_cmp_cd+''' and IP_ADM_DATE between '+
            QtdBDMY_WO_TIME(frmRegListRigthIPD.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegListRigthIPD.de_end.Date, ' and IP_ADM_TIME between ''')+
            FormatDateTime('hh:mm:ss', frmRegListRigthIPD.de_start.Date)+ ''' and '''+
            FormatDateTime('hh:mm:ss', frmRegListRigthIPD.de_end.Date)+''' ';
      if frmRegListRigthIPD.e_card_dep_cd.Text <>'' then
      begin
        s2 := s2+ ' and pb_dep_cd='''+frmRegListRigthIPD.e_card_dep_cd.Text+''' ';
      end;

      if frmRegListRigthIPD.e_right_cd.Text <>'' then
      begin
        s2 := s2+ ' and fn_pay_cd='''+frmRegListRigthIPD.e_right_cd.Text+''' ';
      end;

      s2 := s2+ ' order by fn_pay_cd, pb_dep_cd, IP_ADM_DATE';

      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_pt_right2.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_pt_right2.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    //frmRegListRigth.Free;
  end;
end;

procedure TfraRegReport.at_ipd3Execute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmRegNew := TfrmRegNew.Create(self);
  try
    frmRegNew.Caption := 'รายงานผู้ป่วยในที่จำหน่ายแล้วยังไม่ได้ลงรหัสโรค ICD-10';
    frmRegNew.rb_new.Visible := false;
    frmRegNew.rb_old.Visible := false;
    if frmRegNew.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานผู้ป่วยในที่จำหน่ายแล้วยังไม่ได้ลงรหัสโรค ICD-10  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_end.Date)+''') as pb_invoice_date from opm_pt where op_hn=''2006000001''';

      S2 := 'select b.op_hn_local, a.ip_an, '+
            'char(a.ip_adm_date, local)||'' ''||char(a.ip_adm_time, local) as ip_adm_datetime, '+
            'char(a.ip_dischr_date, local)||'' ''||char(a.ip_dischr_time, local) as ip_dischr_datetime, '+
            '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            'e.fn_pay_des, f.pb_dep_des '+
            'from ipt_visit a '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local b on(b.pb_cmp_cd=a.ip_cmp_cd and b.op_hn=a.op_hn) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbm_depart f on(f.pb_dep_cmp_cd=a.ip_cmp_cd and f.pb_dep_cd=a.ip_adm_to_dep) '+
            'left join pbt_ipd_icd10h g on(g.pb_cmp_cd=a.ip_cmp_cd and g.ip_an=a.ip_an) '+
            'where a.ip_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.ip_dischr_date between ')+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' and a.ip_dischr_type_cd<>'''' ')+
            'EXCEPT '+
            'select b.op_hn_local, a.ip_an, '+
            'char(a.ip_adm_date, local)||'' ''||char(a.ip_adm_time, local) as ip_adm_datetime, '+
            'char(a.ip_dischr_date, local)||'' ''||char(a.ip_dischr_time, local) as ip_dischr_datetime, '+
            '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            'e.fn_pay_des, f.pb_dep_des '+
            'from ipt_visit a '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local b on(b.pb_cmp_cd=a.ip_cmp_cd and b.op_hn=a.op_hn) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbm_depart f on(f.pb_dep_cmp_cd=a.ip_cmp_cd and f.pb_dep_cd=a.ip_adm_to_dep) '+
            'inner join pbt_ipd_icd10h g on(g.pb_cmp_cd=a.ip_cmp_cd and g.ip_an=a.ip_an) '+
            'where a.ip_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.ip_dischr_date between ')+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' and a.ip_dischr_type_cd<>'''' ');


      {s2 := 'select * from table(f_check_icd10_ipd('''+user.pb_cmp_cd+''', date('''+
        FormatDateTime('yyyy-mm-dd', frmRegNew.de_start.Date)+'''), date('''+
        FormatDateTime('yyyy-mm-dd', frmRegNew.de_end.Date)+'''))) as ipd order by ip_admit_date ';
      }
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'reg_ipd3.rtm');
      if FileExists(path+F_REPORT_PATH+'reg_ipd3.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_ipd3.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmRegNew.Free;
  end;
end;

procedure TfraRegReport.at_ipd4Execute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmRegNew := TfrmRegNew.Create(self);
  try
    frmRegNew.Caption := 'รายงานผู้ป่วยในที่ยังไม่ได้จำหน่ายออกจาก Ward';
    frmRegNew.rb_new.Visible := false;
    frmRegNew.rb_old.Visible := false;
    if frmRegNew.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานผู้ป่วยในที่ยังไม่ได้จำหน่ายออกจาก Ward  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_end.Date)+''') as pb_invoice_date from opm_pt where op_hn=''2006000001''';

      S2 := 'select b.op_hn_local, '+
            'char(a.ip_adm_date, local)||'' ''||char(a.ip_adm_time) as ip_adm_datetime, '+
            //'char(a.ip_dischr_date, local)||'' ''||char(a.ip_dischr_time) as ip_dischr_datetime, '+
            'a.ip_an, (c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            'e.fn_pay_des, f.pb_dep_des '+
            'from ipt_visit a '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local b on(b.pb_cmp_cd=a.ip_cmp_cd and b.op_hn=a.op_hn) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbm_depart f on(f.pb_dep_cmp_cd=a.ip_cmp_cd and f.pb_dep_cd=a.ip_adm_to_dep) '+
            'where a.ip_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and (a.ip_adm_date between ')+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ') and a.ip_dischr_type_cd='''' order by b.op_hn_local');
            //a.show_sts=''Y'' order by b.op_hn_local');

      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_ipd4.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_ipd4.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    //frmRegNew.Free;
  end;
end;

procedure TfraRegReport.at_log_messageExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
//  if frmRegAsgnRigth=nil then
  frmLogMessage := TfrmLogMessage.Create(self);
  try
    if frmLogMessage.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานLog Message  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmLogMessage.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmLogMessage.de_end.Date)+''') as op_asgn_date from opm_pt where op_hn=''2006000001''';

      s2 := 'select * from opt_pt_local_log '+
            'where pb_cmp_cd='''+user.pb_cmp_cd+''' '+
            'and date(pb_now) between '+
         QtdBDMY_WTIME(frmLogMessage.de_start.Date, ' and ')+
         QtdBDMY_WTIME(frmLogMessage.de_end.Date, ' ');

      s2 := s2+ ' order by id';

      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_log_message.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_log_message.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmRegAsgnRigth.Free;
  end;
end;

procedure TfraRegReport.at_manamentExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmRegNew := TfrmRegNew.Create(self);
  try
    frmRegNew.rb_new.Visible := false;
    frmRegNew.rb_old.Visible := false;
    frmRegNew.Caption := 'รายงานผู้ป่วยนอกที่จำหน่ายแล้วยังไม่ได้ลงรหัสโรค ICD-10';
    if frmRegNew.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานผู้ป่วยนอกที่จำหน่ายแล้วยังไม่ได้ลงรหัสโรค ICD-10  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_end.Date)+''') as pb_invoice_date from opm_pt where op_hn=''2006000001''';

      S2 := 'select b.op_hn_local, a.op_vt_date, a.op_vt_no, '+
            '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            'e.fn_pay_des, '+
            'case when (select sum(FN_AMT) from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no) is null '+
            'then ''ไม่มีค่าใช้จ่าย'' when (select sum(FN_AMT) from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no)=0 '+
            'then ''ไม่มีค่าใช้จ่าย'' else ''มีค่าใช้จ่าย'' end as PriceAble '+
            'from opt_assign a '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbt_opd_icd10h g on(g.pb_cmp_cd=a.pb_cmp_cd and g.op_hn=a.op_hn) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_vt_date between ')+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' ')+
            'EXCEPT '+
            'select b.op_hn_local, a.op_vt_date, a.op_vt_no, '+
            '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            'e.fn_pay_des, '+
            'case when (select sum(FN_AMT) from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no) is null '+
            'then ''ไม่มีค่าใช้จ่าย'' when (select sum(FN_AMT) from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no)=0 '+
            'then ''ไม่มีค่าใช้จ่าย'' else ''มีค่าใช้จ่าย'' end as PriceAble '+
            'from opt_assign a '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'inner join pbt_opd_icd10h g on(g.pb_cmp_cd=a.pb_cmp_cd and g.op_hn=a.op_hn) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_vt_date between ')+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' ');
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_opd1.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_opd1.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    //frmRegNew.Free;
  end;
end;

procedure TfraRegReport.at_obsolete1Execute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
  fn_pay_sts: string;
begin
  FrmPrtObsoleteConditionCheckRigth := TFrmPrtObsoleteConditionCheckRigth.Create(self);
  try
    FrmPrtObsoleteConditionCheckRigth.Caption := 'รายงานผู้ป่วยที่ไม่มาติดต่อโรงพยาบาลเกิน 5 ปี';
    if FrmPrtObsoleteConditionCheckRigth.ShowModal=id_ok then
    begin

      S1 := 'select ''รายงานผู้ป่วยที่ไม่มาติดต่อโรงพยาบาลเกิน '+
        FormatFloat('0', FrmPrtObsoleteConditionCheckRigth.se_time.Value)+' ปีสิทธิ์ '
        +FrmPrtObsoleteConditionCheckRigth.e_right.Text+ ''' as title '+
        'from pbm_cmp where pb_cmp_cd='''+user.pb_cmp_cd+'''';
      if FrmPrtObsoleteConditionCheckRigth.e_right.ItemIndex=0 then
        s2 := 'select * from v_Obsolete1 where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '  and ob>')+
          QtdStr(Round(FrmPrtObsoleteConditionCheckRigth.se_time.Value), ' order by ob, op_hn, OP_OPD_CARD_DATE, OP_HN_LOCAL')
      else
      begin
        case FrmPrtObsoleteConditionCheckRigth.e_right.ItemIndex of
          1: begin
               s2 := 'select * from v_Obsolete1 where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '  and ob>')+
                  QtdStr(Round(FrmPrtObsoleteConditionCheckRigth.se_time.Value), ' and fn_pay_cd=')+
                  QtdStr('U', ' order by ob, op_hn, OP_OPD_CARD_DATE, OP_HN_LOCAL');
             end;
          2:
          begin
              s2 := 'select * from v_Obsolete1 where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '  and ob>')+
                  QtdStr(Round(FrmPrtObsoleteConditionCheckRigth.se_time.Value), ' and (fn_pay_cd=''C'' or fn_pay_cd=''S'' or fn_pay_cd=''R'') ')+
                  ' order by ob, op_hn, OP_OPD_CARD_DATE, OP_HN_LOCAL';
          end;
        end;

      end;
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_Obsolete.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_Obsolete.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    FrmPrtObsoleteConditionCheckRigth.Free;
  end;
end;


procedure TfraRegReport.at_obsoleteExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  FrmPrtObsoleteCondition := TFrmPrtObsoleteCondition.Create(self);
  try
    FrmPrtObsoleteCondition.Caption := 'รายงานผู้ป่วยที่ไม่มาติดต่อโรงพยาบาลเกิน 5 ปี';
    if FrmPrtObsoleteCondition.ShowModal=id_ok then
    begin
      S1 := 'select ''รายงานผู้ป่วยที่ไม่มาติดต่อโรงพยาบาลเกิน '+
        FormatFloat('0', FrmPrtObsoleteCondition.se_time.Value)+' ปี'' as title '+
        'from pbm_cmp where pb_cmp_cd='''+user.pb_cmp_cd+'''';
      s2 := 'select * from v_Obsolete where pb_cmp_cd='+QtdStr(user.pb_cmp_cd, '  and ob>')+
        QtdStr(Round(FrmPrtObsoleteCondition.se_time.Value), ' order by ob, op_hn, OP_OPD_CARD_DATE, OP_HN_LOCAL');
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_Obsolete.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_Obsolete.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    FrmPrtObsoleteCondition.Free;
  end;
end;

procedure TfraRegReport.at_opd1Execute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmRegNew := TfrmRegNew.Create(self);
  try
    frmRegNew.lMessage.Visible := true;
    frmRegNew.rb_new.Visible := false;
    frmRegNew.rb_old.Visible := false;
    frmRegNew.Caption := 'รายงานผู้ป่วยนอกที่จำหน่ายแล้วยังไม่ได้ลงรหัสโรค ICD-10';
    if frmRegNew.ShowModal=id_ok then
    begin
      S1 :='select '' รายงานผู้ป่วยนอกที่จำหน่ายแล้วยังไม่ได้ลงรหัสโรค ICD-10  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmRegNew.de_end.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd='''+user.pb_cmp_cd+'''';

      {S2 := 'select b.op_hn_local, b.op_local_hn, '+
            '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            'e.fn_pay_des, f.pb_dep_des '+
            'from opt_assign a '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbt_opd_icd10h g on(g.pb_cmp_cd=a.pb_cmp_cd and g.op_hm=a.op_hn) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp, ' and a.op_vt_date between ')+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' ')+
            'EXCEPT '+
            'select b.op_hn_local, b.op_local_hn, '+
            '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            'e.fn_pay_des, f.pb_dep_des '+
            'from opt_assign a '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local b on(b.pb_cmp_cd=a.ip_cmp_cd and b.op_hn=a.op_hn) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'inner join pbt_opd_icd10h g on(g.pb_cmp_cd=a.pb_cmp_cd and g.op_hm=a.op_hn) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp, ' and a.op_vt_date between ')+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' ');}
      {S2 := 'select b.op_hn_local, a.op_vt_date, a.op_vt_no, '+
            '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            'e.fn_pay_des, '+
            'case when (select sum(FN_AMT) from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no) is null '+
            'then ''ไม่มีค่าใช้จ่าย'' when (select sum(FN_AMT) from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no)=0 '+
            'then ''ไม่มีค่าใช้จ่าย'' else ''มีค่าใช้จ่าย'' end as PriceAble '+
            'from opt_assign a '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'left join pbt_opd_icd10h g on(g.pb_cmp_cd=a.pb_cmp_cd and g.op_hn=a.op_hn) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_vt_date between ')+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' ')+
            'EXCEPT '+
            'select b.op_hn_local, a.op_vt_date, a.op_vt_no, '+
            '(c.pb_pfx_des||'' ''||c.op_name||'' ''||c.op_sname) as ptname, '+
            'e.fn_pay_des, '+
            'case when (select sum(FN_AMT) from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no) is null '+
            'then ''ไม่มีค่าใช้จ่าย'' when (select sum(FN_AMT) from fnt_op_keep where pb_cmp_cd=a.pb_cmp_cd and op_hn=a.op_hn and op_vt_date=a.op_vt_date and op_vt_no=a.op_vt_no and op_asgn_date=a.op_asgn_date and op_asgn_no=a.op_asgn_no)=0 '+
            'then ''ไม่มีค่าใช้จ่าย'' else ''มีค่าใช้จ่าย'' end as PriceAble '+
            'from opt_assign a '+
            'left join opm_pt c on(c.op_hn=a.op_hn) '+
            'left join opm_pt_local b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn) '+
            'left join fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd) '+
            'inner join pbt_opd_icd10h g on(g.pb_cmp_cd=a.pb_cmp_cd and g.op_hn=a.op_hn) '+
            'where a.pb_cmp_cd='+QtdStr(user.pb_cmp_cd, ' and a.op_vt_date between ')+
            QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' ');}
      s2 := 'select * from table(f_check_icd10_opd('''+user.pb_cmp_cd+''', date('''+
        FormatDateTime('yyyy-mm-dd', frmRegNew.de_start.Date)+'''), date('''+
        FormatDateTime('yyyy-mm-dd', frmRegNew.de_end.Date)+'''))) as opd order by op_vt_date, op_vt_no ';

      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_opd1.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_opd1.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    //frmRegNew.Free;
  end;
end;

procedure TfraRegReport.at_opd21Execute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  if frmRegListRigth=nil then
    frmRegListRigth := TfrmRegListRigth.Create(self);
  try
    frmRegListRigth.Caption := 'รายงานยอดผู้ป่วยแบ่งตามประเภทการชำระเงิน';
    if frmRegListRigth.ShowModal=id_ok then
    begin
      //S1 :='select '' รายงานยอดผู้ป่วยแบ่งตามประเภทการชำระเงิน  '' as Title from opm_pt where op_hn=''2006000001''';
      S1 :='select '' รายงานยอดผู้ป่วยแบ่งตามประเภทการชำระเงิน  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy hh:mm:ss', frmRegListRigth.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy hh:mm:ss', frmRegListRigth.de_end.Date)+''') as pb_invoice_date from opm_pt where op_hn=''2006000001''';

      {s2 := 'select a.op_hn_local, a.op_opd_card_date, a.op_card_date, a.op_new_sts, c.fn_pay_des, a.pb_right_cd, '+
           '(b.pb_pfx_des||'' ''||b.op_name||'' ''||b.op_sname) as ptname from opm_pt_local a '+
           'left join opm_pt b on(b.op_hn=a.op_hn) '+
           'left join fnm_pay c on(c.fn_pay_cd=a.pb_right_cd) '+
           'where a.pb_cmp_cd='''+user.pb_cmp_cd+''' and a.op_opd_card_date between '+
           QtdBDMY_WO_TIME(frmRegNew.de_start.Date, ' and ')+
           QtdBDMY_WO_TIME(frmRegNew.de_end.Date, ' order by a.pb_right_cd, a.op_hn_local');}
      s2 := 'select * from v_reg_finopd21 '+
            'where pb_cmp_cd='''+user.pb_cmp_cd+''' and op_asgn_date between '+
            QtdBDMY_WO_TIME(frmRegListRigth.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmRegListRigth.de_end.Date, ' and OP_ASGN_TIME between ''')+
            FormatDateTime('hh:mm:ss', frmRegListRigth.de_start.Date)+ ''' and '''+
            FormatDateTime('hh:mm:ss', frmRegListRigth.de_end.Date)+''' ';
      if frmRegListRigth.e_card_dep_cd.Text <>'' then
      begin
        s2 := s2+ ' and pb_dep_cd='''+frmRegListRigth.e_card_dep_cd.Text+''' ';
      end;

      if frmRegListRigth.e_right_cd.Text <>'' then
      begin
        s2 := s2+ ' and fn_pay_cd='''+frmRegListRigth.e_right_cd.Text+''' ';
      end;

      s2 := s2+ ' order by fn_pay_cd, pb_dep_cd, OP_ASGN_TIME';

      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_pt_right1.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_pt_right1.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    //frmRegListRigth.Free;
  end;
end;


procedure TfraRegReport.at_timediffopd_drugExecute(Sender: TObject);
var
  s1, s2, temp, temp1, temp2, temp3: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  //
  FrmPrintDiffOPD2DRUG := TFrmPrintDiffOPD2DRUG.Create(self);
  try
    FrmPrintDiffOPD2DRUG.de_date.Date := now;
    FrmPrintDiffOPD2DRUG.de_todate.Date := now;
    if (FrmPrintDiffOPD2DRUG.ShowModal=id_ok) then
    begin
      s1 := 'select ''รายงานระยะเวลารอคอยจาก OPD ไปห้องยา'' as title, '''
        +FormatDateTime('dd/mm/yyyy', FrmPrintDiffOPD2DRUG.de_date.Date)+''' as DateStart, '''
        +FormatDateTime('dd/mm/yyyy', FrmPrintDiffOPD2DRUG.de_todate.Date)+''' as DateEnd from PBM_CMP where pb_cmp_cd=''1''';

      s2 := 'select * from v_diff_drug_opd_time where pb_cmp_cd='''+user.pb_cmp_cd+''' and op_asgn_date between '''
        +FormatDateTime('yyyy-mm-dd', FrmPrintDiffOPD2DRUG.de_date.Date)
        +''' and '''+FormatDateTime('yyyy-mm-dd', FrmPrintDiffOPD2DRUG.de_todate.Date)+''' order by dr_des desc, hours desc, times desc';
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.DeviceType := PChar('Screen');
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_opd_diff_drug.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_opd_diff_drug.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    FrmPrintDiffOPD2DRUG.Free;
  end;
end;

procedure TfraRegReport.at_toptenExecute(Sender: TObject);
var
  s1, s2, temp, temp1, temp2, temp3: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  //frmToptenUnit
  frmTopten := TfrmTopten.Create(self);
  try
    frmTopten.de_date.Date := now;
    frmTopten.de_todate.Date := now;
    if frmTopten.ShowModal=id_ok then
    begin
      if frmTopten.rb_opd.Checked then
      begin
        //temp := 'pbt_opd_icd10d';
        temp1 := 'คนไข้นอก';
      end
      else
      begin
        //temp := 'pbt_ipd_icd10d';
        temp1 := 'คนไข้ใน';
      end;

      case frmTopten.cb_diag.ItemIndex of
        0: temp2 := 'โรคหลัก';
        1: temp2 := 'โรคร่วม';
        2: temp2 := 'โรคแทรก';
        3: temp2 := 'ทั้งหมด';
      end;

      S1 :='select '' รายงาน Topten  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmTopten.de_date.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmTopten.de_todate.Date)+''') as pb_invoice_date , '''+temp1+
           ''' as opd, '''+temp2+''' as diag from dummy where T=''T''';
      PRT.DeviceType := PChar('Screen');

      if frmTopten.rb_opd.Checked then
      begin
        if frmTopten.cb_diag.ItemIndex=3 then
        begin
          S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_opd_icd10d a '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+user.pb_cmp_cd+ ''' and a.op_vt_date between '+QtdBDMY_WO_TIME(frmTopten.de_date.Date, ' and ')+
              QtdBDMY_WO_TIME(frmTopten.de_todate.Date, ' ')+
              ' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type in (1, 2, 3) '+
              'order by count(a.icd10_diag_cd) desc';
        end
        else
          S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_opd_icd10d a '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+user.pb_cmp_cd+ ''' and a.op_vt_date between '+QtdBDMY_WO_TIME(frmTopten.de_date.Date, ' and ')+
              QtdBDMY_WO_TIME(frmTopten.de_todate.Date, ' ')+
              ' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type='+inttostr(frmTopten.cb_diag.ItemIndex+1)+' '+
              'order by count(a.icd10_diag_cd) desc';
      end
      else
      begin
        if frmTopten.cb_diag.ItemIndex=3 then
        begin
          S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_ipd_icd10d a '+
              'left join ipt_visit c on(c.ip_cmp_cd=a.pb_cmp_cd and c.ip_an=a.ip_an) '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+user.pb_cmp_cd+ ''' and c.op_vt_date between '+QtdBDMY_WO_TIME(frmTopten.de_date.Date, ' and ')+
              QtdBDMY_WO_TIME(frmTopten.de_todate.Date, ' ')+
              ' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type in (1, 2, 3) '+
              'order by count(a.icd10_diag_cd) desc';
        end
        else
          S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
              'from pbt_ipd_icd10d a '+
              'left join ipt_visit c on(c.ip_cmp_cd=a.pb_cmp_cd and c.ip_an=a.ip_an) '+
              'left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
              'where a.pb_cmp_cd='''+user.pb_cmp_cd+ ''' and c.op_vt_date between '+QtdBDMY_WO_TIME(frmTopten.de_date.Date, ' and ')+
              QtdBDMY_WO_TIME(frmTopten.de_todate.Date, ' ')+
              ' group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type='+inttostr(frmTopten.cb_diag.ItemIndex+1)+' '+
              'order by count(a.icd10_diag_cd) desc';
      end;

      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_icd10_topten.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_icd10_topten.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmTopten.Free;
  end;
end;

procedure TfraRegReport.at_ward1Execute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  try
    frmWard1 := TfrmWard1.Create(self);
    if frmWard1.ShowModal=id_ok then
    begin
      S1 :='select ''รายชื่อผู้ป่วยที่พักอยู่ข้ามวัน '' as Title, (''ประจำวันที่ '+
           FormatDateTime('dd/mm/yyyy', dm_master.GetDateTime)+
           ''') as pb_invoice_date, pb_cmp_des '+
           'from pbm_cmp where pb_cmp_cd='''+
           frmWard1.e_hospital_cd.Text+'''';
    {'SELECT '+
    IPT_VISIT.IP_CMP_CD,
    IPT_VISIT.IP_AN,
    IPT_VISIT.IP_ADM_TYPE,
    IPT_VISIT.OP_HN,
    IPT_VISIT.IP_ADM_DATE,
    IPT_VISIT.IP_ADM_BY_DR,
    IPT_VISIT.IP_ADM_CHIEF,
    IPT_VISIT.IP_ADM_TO_DEP,
    IPT_VISIT.IP_ADM_TO_WARD,
    IPT_VISIT.IP_ADM_TO_SEC,
    IPT_VISIT.FN_PAY_CD,
    IPT_VISIT.IP_DISCHR_DATE,
    IPT_VISIT.IP_DISCHR_TYPE_CD,
    IPT_VISIT.IP_DISCHR_STS_CD,
    IPT_VISIT.IP_ATT_DR1,
    IPT_VISIT.IP_ATT_DR2,
    IPT_VISIT.IP_DISP_NAME,
    IPT_VISIT.OP_HN_LOCAL,
    IPT_VISIT.IP_ATT_DR1_CMP_CD,
    IPT_VISIT.IP_DISP_STS,
    IPT_VISIT.IP_STS,
    IPT_VISIT.IP_OBN,
    IPT_VISIT.PB_NOW_IP,
    IPT_VISIT.SHOW_STS,
    IPM_WARD.IP_WARD_DES,
    FNM_PAY.FN_PAY_DES,
    FNM_PAY.FN_PAY_CD2,
    EMM_EMPLOYEE.PB_PFX_DES,
    EMM_EMPLOYEE.EM_NAME,
    EMM_EMPLOYEE.EM_SNAME,
    OPM_PT_LOCAL.OP_HN_LOCAL,
    OPM_PT_LOCAL.OP_HN,
    OPM_PT.PB_PFX_DES,
    OPM_PT.OP_NAME,
    OPM_PT.OP_SNAME,
    OPM_PT.PB_OCCP_CD,
    OPM_PT.PB_RACE_CD,
    OPM_PT.PB_RELI_CD,
    PBM_RELI.PB_RELI_DES,
    IPT_VISIT.IP_DISCHR_TIME
FROM IPT_VISIT,
    IPM_WARD,
    FNM_PAY,
    EMM_EMPLOYEE,
    OPM_PT_LOCAL,
    OPM_PT,
    PBM_RELI
WHERE
    (
        IPT_VISIT.IP_ADM_TO_DEP = IPM_WARD.IP_WARD_CD
        AND IPT_VISIT.FN_PAY_CD = FNM_PAY.FN_PAY_CD
        AND IPT_VISIT.IP_ATT_DR1 = EMM_EMPLOYEE.EM_CD
        AND IPT_VISIT.IP_ATT_DR1_CMP_CD = EMM_EMPLOYEE.EM_CMP_CD
        AND IPT_VISIT.OP_HN = OPM_PT_LOCAL.OP_HN
        AND IPT_VISIT.IP_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD
        AND IPT_VISIT.OP_HN = OPM_PT.OP_HN
        AND OPM_PT.PB_RELI_CD = PBM_RELI.PB_RELI_CD
    )
    AND
    (
        (
            DAYS(IPT_VISIT.IP_ADM_DATE) <= DAYS('2012-02-23')
        )
        AND
        (
            DAYS(IPT_VISIT.IP_DISCHR_DATE) >= DAYS('2012-02-23')
        )
        OR
        (
            DAYS(IPT_VISIT.IP_ADM_DATE) <= DAYS('2012-02-23')
        )
        AND
        (
            IPT_VISIT.IP_DISCHR_DATE IS NULL
        )
    )
    and  IPT_VISIT.IP_CMP_CD='1'
ORDER BY IPT_VISIT.IP_ADM_DATE}

      s2 := 'select * from v_ward a '+
         'where a.pb_cmp_cd='''+frmWard1.e_hospital_cd.Text+'''';
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'v_ward.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'v_ward.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmWard1.Free;
  end;
end;

procedure TfraRegReport.at_wardExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  try
    frmWard := TfrmWard.Create(self);
    if frmWard.ShowModal=id_ok then
    begin
      S1 :='select ''รายชื่อผู้ป่วยที่พักอยู่ '' as Title, (''ประจำวันที่ '+
           FormatDateTime('dd/mm/yyyy', dm_master.GetDateTime)+
           ''') as pb_invoice_date, pb_cmp_des '+
           'from pbm_cmp where pb_cmp_cd='''+
           frmWard.e_hospital_cd.Text+'''';
      {s2 := 'select * from v_ward a '+
            'where a.pb_cmp_cd='''+frmWard.e_hospital_cd.Text+''' and a.IP_DISCHR_DATE is null '+
            'Union all '+
            'select * from v_ward a '+
            'where a.pb_cmp_cd='''+frmWard.e_hospital_cd.Text+''' and a.IP_DISCHR_DATE between '+
            '';}
            //'order by ip_ward_des';
      s2 := 'select * from v_ward a '+
         'where a.pb_cmp_cd='''+frmWard.e_hospital_cd.Text+'''';
      PRT.DeviceType := PChar('Screen');
      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'v_ward.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'v_ward.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmWard.Free;
  end;
end;

procedure TfraRegReport.at_speedtimeExecute(Sender: TObject);
var
  s1, s2: string;
  MISC: TMISC;
  PRT: TPRT;
begin
  frmSpeedTime := TfrmSpeedTime.Create(self);
  try
    frmSpeedTime.de_start.Date := now;
    frmSpeedTime.de_end.Date := now;
    if frmSpeedTime.ShowModal=id_ok then
    begin
      S1 :='select '' รายงาน Speedtime  '' as Title, (''วันที่ '+
           FormatDateTime('dd/mm/yyyy', frmSpeedTime.de_start.Date)+' ถึง '+
           FormatDateTime('dd/mm/yyyy', frmSpeedTime.de_end.Date)+''') as pb_invoice_date from pbm_cmp where pb_cmp_cd=''1''';
      PRT.DeviceType := PChar('Screen');

      {S2 := 'select a.icd10_diag_cd, count(a.icd10_diag_cd) as xcount, a.icd10_type, b.pb_icd10_des '+
            'from '+temp+' a left join pbm_icd10 b on (b.pb_icd10_cd=a.icd10_diag_cd) '+
            'group by a.icd10_diag_cd, a.icd10_type, b.pb_icd10_des having a.icd10_type='+inttostr(frmTopten.cb_diag.ItemIndex+1)+' '+
            'order by count(a.icd10_diag_cd) desc';
      }
      S2 := 'select * from v_speedtime '+
            'where pb_Request_Date between '+
            QtdBDMY_WO_TIME(frmSpeedTime.de_start.Date, ' and ')+
            QtdBDMY_WO_TIME(frmSpeedTime.de_end.Date, ' order by pb_Request_Date asc,req desc');

      MISC.RemoteServer := dm_master.socket_conn;
      PRT.command_str1 := PCHAR(s1);
      PRT.command_str2 := PCHAR(S2);
      PRT.caption := PChar(path+F_REPORT_PATH+'');
      if FileExists(path+F_REPORT_PATH+'reg_speedtime.rtm') then
        PRT.AFile := PChar(path+F_REPORT_PATH+'reg_speedtime.rtm')
      else
        PRT.AFile := PChar('');
      PRT.caption := pchar(PRT.AFile);
      PRT.PRT := pchar('REG01_PRT');
      dm_prinserver.NestPrintServer(MISC, PRT, false, MainFrm.bb_option.Down, true);
    end;
  finally
    frmSpeedTime.free;
  end;
end;

end.
