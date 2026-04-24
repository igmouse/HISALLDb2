
drop TABLE sdm_class;

CREATE TABLE sdm_class(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
);

insert into sdm_class (Code , DESCRIPTION) values ('OP' , 'หัตถการ');
insert into sdm_class (Code , DESCRIPTION) values ('EC' , 'การตรวจรักษา');
insert into sdm_class (Code , DESCRIPTION) values ('LB' , 'Lab');
insert into sdm_class (Code , DESCRIPTION) values ('XR' , 'การตรวจวินิจฉัยและการรักษาทางรังสีวิทยา');
insert into sdm_class (Code , DESCRIPTION) values ('IV' , 'การตรวจวินิจฉัยด้วยวิธีพิเศษอื่นๆ');
insert into sdm_class (Code , DESCRIPTION) values ('ZZ' , 'อื่นๆ ที่ยังไม่กำหนด');

drop table sdm_careaccount;

CREATE TABLE sdm_careaccount(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
)

insert into sdm_careaccount (Code , DESCRIPTION) values ('1' , 'สถานพยาบาลหลัก');
insert into sdm_careaccount (Code , DESCRIPTION) values ('2' , 'สถานพยาบาล Supra');
insert into sdm_careaccount (Code , DESCRIPTION) values ('3' , 'สถานพยาบาลเครือข่าย');
insert into sdm_careaccount (Code , DESCRIPTION) values ('9' , 'สถานพยาบาลอื่นๆ');

drop TABLE sdm_typeserv;
CREATE TABLE sdm_typeserv(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
);


insert into sdm_typeserv (Code , DESCRIPTION) values ('01' , 'พบเเพทย์เพื่อวินิจฉัยโรคครั้งเเรก');
insert into sdm_typeserv (Code , DESCRIPTION) values ('02' , 'พบเเพทย์ตามนัดเพื่อติดตามติดตามการรักษาโรคทั่วไป');
insert into sdm_typeserv (Code , DESCRIPTION) values ('03' , 'พบเเพทย์ตามนัดเพื่อติดตามการรักษาโรคเรื้อรัง');
insert into sdm_typeserv (Code , DESCRIPTION) values ('04' , 'ปรึกษาแพทย์(Consultation)');
insert into sdm_typeserv (Code , DESCRIPTION) values ('05' , 'รับบริการกรณีฉุกเฉิน');
insert into sdm_typeserv (Code , DESCRIPTION) values ('06' , 'ตรวจสุขภาพทั่วไป');
insert into sdm_typeserv (Code , DESCRIPTION) values ('07' , 'ตรวจวินิจฉัยทางรังสีวิทยา');
insert into sdm_typeserv (Code , DESCRIPTION) values ('08' , 'รับการอบรมความรู้ในการปฎิบัติตัวสำหรับผู้ป่วยโรคเรื้อรัง');



drop TABLE sdm_typein;
CREATE TABLE sdm_typein(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
);

insert into sdm_typein (Code , DESCRIPTION) values ('1' , 'เข้ารับบริการเอง');
insert into sdm_typein (Code , DESCRIPTION) values ('2' , 'เข้ารับบริการตามนัดหมาย');
insert into sdm_typein (Code , DESCRIPTION) values ('3' , 'รับส่งต่อมาจากสถานพยาบาลอื่น');
insert into sdm_typein (Code , DESCRIPTION) values ('4' , 'เข้ารับบริการแบบฉุกเฉิน');
insert into sdm_typein (Code , DESCRIPTION) values ('9' , 'อื่นๆ');


drop TABLE sdm_typeout;
CREATE TABLE sdm_typeout(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
);

insert into sdm_typeout (Code , DESCRIPTION) values ('1' , 'จำหน่ายกลับบ้าน');
insert into sdm_typeout (Code , DESCRIPTION) values ('2' , 'รับเข้าเป็นผู้ป่วยใน');
insert into sdm_typeout (Code , DESCRIPTION) values ('3' , 'ส่งต่อไปสถานพยาบาลอื่น');
insert into sdm_typeout (Code , DESCRIPTION) values ('4' , 'เสียชีวิต');
insert into sdm_typeout (Code , DESCRIPTION) values ('5' , 'หนีกลับ');
insert into sdm_typeout (Code , DESCRIPTION) values ('9' , 'อื่นๆ');



drop TABLE sdm_clinic;
CREATE TABLE sdm_clinic(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
);

insert into sdm_clinic (Code , DESCRIPTION) values ('01' , 'อายุรกรรม');
insert into sdm_clinic (Code , DESCRIPTION) values ('02' , 'ศัลยกรรม');
insert into sdm_clinic (Code , DESCRIPTION) values ('03' , 'สูติกรรม');
insert into sdm_clinic (Code , DESCRIPTION) values ('04' , 'นรีเวชกรรม');
insert into sdm_clinic (Code , DESCRIPTION) values ('05' , 'กุมารเวช');
insert into sdm_clinic (Code , DESCRIPTION) values ('06' , 'โสด ศอ นาสึก');
insert into sdm_clinic (Code , DESCRIPTION) values ('07' , 'จักษุ');
insert into sdm_clinic (Code , DESCRIPTION) values ('08' , 'ศัลยกรรมกระดูก');
insert into sdm_clinic (Code , DESCRIPTION) values ('09' , 'จิตเวช');
insert into sdm_clinic (Code , DESCRIPTION) values ('10' , 'รังสีวิทยา');
insert into sdm_clinic (Code , DESCRIPTION) values ('11' , 'ทันตกรรม');
insert into sdm_clinic (Code , DESCRIPTION) values ('12' , 'ฉุกเฉิน');
insert into sdm_clinic (Code , DESCRIPTION) values ('99' , 'อื่นๆ');


drop TABLE sdm_codeset;
CREATE TABLE sdm_codeset(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
);


insert into sdm_codeset (Code , DESCRIPTION) values ('IN' , 'ICD-9-CM');
insert into sdm_codeset (Code , DESCRIPTION) values ('LC' , 'Lonic');
insert into sdm_codeset (Code , DESCRIPTION) values ('TT' , 'ICD_10_TM');


drop TABLE sdm_completion;
CREATE TABLE sdm_completion(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
);

insert into sdm_completion (Code , DESCRIPTION) values ('Y' , 'ผู้ป่วยได้รับบริการครบเเล้ว');
insert into sdm_completion (Code , DESCRIPTION) values ('N' , 'บริการนี้ยังไม่สำเร็จสมบูรณ์ ต้องมารับบริการเพิ่มภายหลัง');

select * from sdm_claimcat

drop TABLE sdm_claimcat;
CREATE TABLE sdm_claimcat(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
);

insert into sdm_claimcat (Code , DESCRIPTION) values ('OP1' , 'OPD ปกติ')
insert into sdm_claimcat (Code , DESCRIPTION) values ('RRT' , 'ไตวายเรื้อรัง')
insert into sdm_claimcat (Code , DESCRIPTION) values ('P01' , 'OCPA')
insert into sdm_claimcat (Code , DESCRIPTION) values ('P02' , 'RDPA')
insert into sdm_claimcat (Code , DESCRIPTION) values ('P03' , 'DDPA')
insert into sdm_claimcat (Code , DESCRIPTION) values ('REF' , 'ส่งต่อ')
insert into sdm_claimcat (Code , DESCRIPTION) values ('EM1' , 'ฉุกเฉิน')
insert into sdm_claimcat (Code , DESCRIPTION) values ('EM2' , 'ฉุกเฉินระยะทาง')
insert into sdm_claimcat (Code , DESCRIPTION) values ('OPF' , 'เบิกเพิ่มเเบบเหมาจ่าย')
insert into sdm_claimcat (Code , DESCRIPTION) values ('OPR' , 'เบิกเพิ่มตามอัตรา')


drop TABLE sdm_tflag;

CREATE TABLE sdm_tflag(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
);

insert into sdm_tflag (Code , DESCRIPTION) values ('A' , 'เป็นรายการขอเบิก');
insert into sdm_tflag (Code , DESCRIPTION) values ('E' , 'แก้ไขรายการ');
insert into sdm_tflag (Code , DESCRIPTION) values ('D' , 'ยกเลิกรายการ');

drop TABLE sdm_payplan;

CREATE TABLE sdm_payplan(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
);


insert into sdm_payplan (Code , DESCRIPTION) values ('00' , 'ไม่ใช้สิทธิ');
insert into sdm_payplan (Code , DESCRIPTION) values ('10' , 'ใช้สิทธิสวัสดิการข้าราชการ(บัญชีกลาง)');
insert into sdm_payplan (Code , DESCRIPTION) values ('20' , 'ใช้สิทธิ ขรก. ส่วนท้องถิ่น(เบิกกรุงเทพมหานคร)');
insert into sdm_payplan (Code , DESCRIPTION) values ('30' , 'ใช้สิทธิ องค์กรอื่นๆ ของรัฐ(เบิก กสทช.)');
insert into sdm_payplan (Code , DESCRIPTION) values ('31' , 'ใช้สิทธิ องค์กรอื่นๆ ของรัฐ(เบิก กกต.)');
insert into sdm_payplan (Code , DESCRIPTION) values ('80' , 'ใช้สิทธิประกันสังคม');
insert into sdm_payplan (Code , DESCRIPTION) values ('81' , 'ใช้สิทธิกองทุนเงินทดเเทน');
insert into sdm_payplan (Code , DESCRIPTION) values ('86' , 'ทุพลภาพ');

drop TABLE sdm_otherpayplan;

CREATE TABLE sdm_otherpayplan(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	 Code varchar(20) not null default '',
	 DESCRIPTION varchar(255) not null default ''
);


insert into sdm_otherpayplan (Code , DESCRIPTION) values ('RT' , 'พรบ. ผู้ประสบภัยจากรถ');
insert into sdm_otherpayplan (Code , DESCRIPTION) values ('PI' , 'ประกันชีวิตส่วนบุคคล');
insert into sdm_otherpayplan (Code , DESCRIPTION) values ('EM' , 'นายจ้าง/บริษัทเอกชน');
insert into sdm_otherpayplan (Code , DESCRIPTION) values ('RF' , 'หน่วยบริการส่งต่อ');
insert into sdm_otherpayplan (Code , DESCRIPTION) values ('SH' , 'สถานพยาบาลยกเว้นค่ารักษาพยาบาล');
insert into sdm_otherpayplan (Code , DESCRIPTION) values ('ZZ' , 'อื่นๆ');



select * from syscat.views where viewname='V_DESPENSEDITEMS1';

select * from syscat.views where viewname='V_DESPENSEDITEMS';

select * from syscat.functions where funcname='F_BILL_ITEM_61';

create function f_phar_enable(ifn_cd varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare result varchar(20) default '';
  set result = (select fn_cd from fnm_code where fn_expssdataxml_cd='3' and fn_cd=ifn_cd);
  if (result is null or result='') then
    set result = '';
  else
    set result = '1';
  end if;
  return result;
end

create function f_bill_item_61(ipb_cm_cd varchar(20), imodule varchar(20), ireq_type varchar(20), ireq_no varchar(20), ireq varchar(20), ifn_cd varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(20) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  --if (imodule='XRAY') then
  if (ireq_type='XRAY' or imodule='XRAY') then
    set req = (select b.pb_reimburse_cd
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (ireq_type='LAB') then
    set req = (select b.pb_reimburse_cd
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    --set req = ireq;
    --set req = (select b.ph_ptucode
--      from PHT_ODREQ a
--      left join PHM_DRUG b on (b.ph_drug_cd=a.ph_drug_cd)
--      where a.ph_doc_no=ireq_no and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
    set req = (select a.ph_ptucode
           from PHM_DRUG a
           where a.ph_drug_cd=ireq);
  elseif (imodule='DENTAL') then
    set req = (select b.pb_reimburse_cd
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER' or ireq_type='SERVICE') then
    set req = (select b.pb_reimburse_cd
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.pb_reimburse_cd
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (ireq_type='PHYSICAL') then
    set req = (select b.pb_reimburse_cd
           from PYT_DETAIL a
           left join PYM_CODE b on (a.pY_CD=b.pY_cd and a.pY_GRP=b.pY_grp)
           where a.PY_REQ_NO=ireq_no and a.PY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;

  if (req='' or req is null) then
    --set req = ireq;
    set req = (select STDCODE from fnm_code_xml where fn_Type='S' and FN_CODE=ifn_cd);
  end if;

  if (req='' or req is null) then
    set req = ireq;
  end if;
  return req;
end

f_bill_item_61

CREATE view V_ITEMS_SSDATA
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
    --(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end) as qty,
    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
    f.fn_amt as ChargeAmt,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
    b.fn_pay as ChargeAmount,
    --f.fn_amt as ChargeAmount,
    --(case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
    (case f.fn_cd when '110103' then '1' else '' end) as PHAR,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    --and a.PB_CMP_CD='1'
    --and a.fn_doc_no='2017000100'
    --and a.FN_DOC_TYPE='003'
    --and g.fn_cd<>'111402'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'


select * from syscat.views where viewname='V_ITEMS_SSDATA';

V_ITEMS_SSDATA1

select * from syscat.views where viewname='SEARCH_SSDATA_XML';

--drop TABLE sdm_claimcat;

CREATE TABLE sdm_claimcat
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	   Code varchar(20) not null default '',
	   Description varchar(255) not null default ''
)

insert into sdm_claimcat (Code, Description)values('OP1', 'OPD ปกติ');
insert into sdm_claimcat (Code, Description)values('RRT', 'ไตวายเรื้อรัง');
insert into sdm_claimcat (Code, Description)values('P01', 'OCPA');
insert into sdm_claimcat (Code, Description)values('P02', 'RDPA');
insert into sdm_claimcat (Code, Description)values('P03', 'DDPA');
insert into sdm_claimcat (Code, Description)values('REF', 'ส่งต่อ');
insert into sdm_claimcat (Code, Description)values('EM1', 'ฉุกเฉิน');
insert into sdm_claimcat (Code, Description)values('EM2', 'ฉุกเฉินระยะทาง');
insert into sdm_claimcat (Code, Description)values('OPF', 'เบิกเพิ่มเเบบเหมาจ่าย');
insert into sdm_claimcat (Code, Description)values('OPR', 'เบิกเพิ่มตามอัตรา');

drop view search_ssdata_xml;

CREATE view search_ssdata_xml
    (
        pb_cmp_cd,
        fn_doc_no,
        fn_doc_type,
        op_hn_ssdata, --op_asgn_time,
        op_hn_local,
        op_id_no,
        op_hn,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        OP_asgn_no,
        ptname,
        doctor,
        fn_pay_des,
        PB_SSO_ID,
        Amount,
        icd10_dr_cd
    ) AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type, --substr(rtrim(ltrim(char(int(substr(c.op_hn_local, 1, 4))+543))), 3, 2)||substr(c.op_hn_local, 6, 5) as op_hn_ssdata,
    --substr(rtrim(ltrim(char(int(substr(c.op_hn_local, 3, 2))))), 3, 2)||substr(c.op_hn_local, 6, 5) as op_hn_ssdata,
    substr(c.op_hn_local, 3, 2)||'-'||substr(c.op_hn_local, 5, 6) AS op_hn_ssdata, --e.op_asgn_time,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    a.op_vt_date,
    a.op_vt_no,
    --timestamp(a.op_asgn_date, e.op_asgn_time) AS op_asgn_date,
    a.op_asgn_date,
    a.OP_asgn_no,
    (b.op_name||' '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.dr_cd) AS doctor,
    d.fn_pay_des, --, sum(f.fn_paid_amt) as fn_paid_amt
    f.pb_nsho_id as PB_SSO_ID,
    sum(g.fn_paid_amt) AS Amount,
    h.icd10_dr_cd
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=b.op_hn)
LEFT JOIN
    fnm_pay d ON(d.fn_pay_cd=a.FN_PAY_CD)-- and d.fn_pay_cd2='U')
LEFT JOIN
    opt_assign e ON(e.pb_cmp_cd=a.pb_cmp_cd
    AND e.op_hn=a.op_hn
    AND e.op_vt_date=a.op_vt_date
    AND e.op_vt_no=a.op_vt_no
    AND a.OP_ASGN_DATE=e.op_asgn_date
    AND a.OP_ASGN_NO=e.op_asgn_no) --left join fnt_recept_detail f on (f.pb_cmp_cd=a.pb_cmp_cd and f.fn_doc_type=a.fn_doc_type and f.fn_doc_no=f.fn_doc_no)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNT_RECEPT_DETAIL g ON (g.pb_cmp_cd=a.pb_cmp_cd
    AND g.fn_doc_no=a.fn_doc_no
    AND g.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    pbt_opd_icd10h h ON(h.pb_cmp_cd=a.pb_cmp_cd
    AND h.op_hn=a.op_hn
    AND h.op_vt_date=a.op_vt_date
    AND h.op_vt_no=a.op_vt_no
    AND h.OP_ASGN_DATE=a.op_asgn_date
    AND h.OP_ASGN_NO=a.op_asgn_no)
WHERE --a.PB_CMP_CD='1' and a.OP_VT_DATE='2012-03-30' and
    a.fn_doc_type='003'
    AND a.FN_PAY_STS<>'CANCEL'
    AND d.fn_pay_cd2='S'
    AND
    (
        not h.icd10_dr_cd is null
    ) --and not h.icd10_dr_cd is null --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no
GROUP BY a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type,
    c.op_hn_local,
    c.op_hn_local,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    a.op_vt_date,
    a.op_vt_no,
    a.op_asgn_date,
    a.OP_asgn_no,
    b.pb_pfx_des,
    b.op_name,
    b.op_sname,
    e.dr_cd,
    d.fn_pay_des,
    f.pb_nsho_id,
    h.icd10_dr_cd,
    e.op_asgn_time

--drop table PBM_CMP_OUT

create table PBM_CMP_OUT
(
     ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
     Code  varchar(20) default '' not null, --4+
     Description varchar(255) default '' not null, --4+
     NHSO_CODE varchar(20) default '' not null,
     Company_id int not null
)

insert into PBM_CMP_OUT(Code, NHSO_CODE, Description, Company_id)values('A01', '16332', 'สุขุมวิท7คลินิกเวชกรรม', 1);
insert into PBM_CMP_OUT(Code, NHSO_CODE, Description, Company_id)values('A02', '16289', 'นครไทยคลินิกการแพทย์', 2);
insert into PBM_CMP_OUT(Code, NHSO_CODE, Description, Company_id)values('A03', '22563', 'ภัทรคลินิกเวชกรรม',3);
insert into PBM_CMP_OUT(Code, NHSO_CODE, Description, Company_id)values('A04', '15489', 'สหคลินิกแพทย์โสภณ',4);
insert into PBM_CMP_OUT(Code, NHSO_CODE, Description, Company_id)values('A05', '24046', 'บางกะปิคลินิกเวชกรรม',5);
insert into PBM_CMP_OUT(Code, NHSO_CODE, Description, Company_id)values('A06', '20537', '33เมดิคลินิกเวชกรรม',6);
insert into PBM_CMP_OUT(Code, NHSO_CODE, Description, Company_id)values('A07', '16295', 'มหาสินคลินิกเวชกรรม',7);
insert into PBM_CMP_OUT(Code, NHSO_CODE, Description, Company_id)values('A08', '24023', 'มิตรไมตรีคลินิกเวชกรรม(อุดมเดช)',8);
insert into PBM_CMP_OUT(Code, NHSO_CODE, Description, Company_id)values('A09', '16045', 'คลินิกเวชกรรมหมอไมตรี',9);


create table SDT_TRAN
(
    ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
    HIS_SessionId       varchar(20) default '' not null, --4+
    pb_now timestamp default current timestamp
)


drop table SDT_BILLTRAN;
create table SDT_BILLTRAN
(
    ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
    PB_CMP_CD           varchar(20) default '' not null, --4+
    --HIS_SessionId       bigint default 0 not null,
    HIS_SessionId       varchar(20) default '' not null, --4+
    NHSO_SessionId      varchar(20) default '' not null, --4+
    op_vt_date          date default null,
    op_asgn_date        date default null,
    op_vt_no            int default 0 not null,
    op_asgn_no          int default 0 not null,
    fn_doc_type         varchar(20) default '' not null,
    HN                  varchar(20) default '' not null,
    HN_LOCAL            varchar(20) default '' not null,
    OP_HN               varchar(20) default '' not null, --5+
    pfx                 varchar(100) default '' not null, --5+
    op_name             varchar(255) default '' not null, --5+
    op_sname            varchar(255) default '' not null, --5+
    SessionId           varchar(20) default '' not null, --4+
    Authcode            varchar(20) default '' not null, --7
    DTTran              timestamp default null,
    HCode               varchar(20) default '' not null, --5
    Invno               varchar(20) default '' not null, --9+
    Billno              varchar(20) default '' not null, --9+
    MemberNo            varchar(255) default '' not null,--5+
    Amount              DOUBLE default 0       not null, --4+
    Paid                DOUBLE default 0       not null, --4+
    VerCode             varchar(255)default '' not null, --5+
    TFlag               varchar(20) default '' not null, --1
    Pid                 varchar(20) default '' not null, --13
    Name                varchar(255) default '' not null,--10+
    HMain               varchar(20) default '' not null, --5
    PayPlan             varchar(20) default '' not null, --2
    ClaimAmt            DOUBLE default 0 not null,       --4+
    OtherPayPlan        varchar(20) default '' not null, --2
    OtherPay            varchar(20) default '' not null, --4+
    pb_status           varchar(20) default '' not null,
    pb_send_status      varchar(20) default '' not null,
    PB_USER_CREATE VARCHAR (20) not null default '',
    PB_USER_LAST VARCHAR (20) not null default '',
    PB_USER_NOW VARCHAR (20) not null default '',
    pb_now timestamp default current timestamp
)

drop table SDT_BillItems;

create table SDT_BillItems
(
    ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
    PB_CMP_CD           varchar(20) not null default '' , --4+
    FN_DOC_TYPE        varchar(20) not null default '' , --4+
    OP_HN              varchar(20) not null default '', --4+
--    OP_HN_LOCAL        varchar(20) not null default '', --4+
    OP_VT_DATE         date default null,
    OP_VT_NO           int default 0 not null,
    OP_ASGN_DATE       date default null,
    OP_ASGN_NO         int default 0 not null,
    INVNO              varchar(20) default '' not null, --4+
    SVDATE             date default null,
    BILLMUAD           varchar(20) default '' not null, --4+
    LCCODE             varchar(20) default '' not null, --4+
    STDCODE            varchar(20) default '' not null, --4+
    DESC               varchar(255) default '' not null, --4+
    QTY                double default 0 not null, --9+
    UP                 double default 0 not null, --9+
    CHARGEAMT          double default 0 not null, --9+
    CLAIMUP            double default 0 not null, --9+
    CHARGEAMOUNT       double default 0 not null, --9+
    SVREFID            varchar(20) default '' not null, --4+
    CLAIMCAT           varchar(20) default '' not null, --4+
    PACKSIZE            varchar(255) default '' not null, --5+
    SIGCODE             varchar(255) default '' not null, --5+
    SIGTEXT             varchar(255) default '' not null, --5+
    HIS_SessionId       varchar(20) default '' not null, --4+
    PB_STATUS             varchar(20) not null default '',
    PB_USER_CREATE        VARCHAR (20) not null default '',
    PB_USER_LAST          VARCHAR (20) not null default '',
    PB_USER_NOW           VARCHAR (20) not null default '',
    pb_now                timestamp default current timestamp
)

drop table SDT_BillDisp;
create table SDT_BillDisp
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       FN_DOC_TYPE        varchar(20) default '' not null, --4+
       OP_HN                  varchar(20) default '' not null, --5+
       --NHSO_SessionId      varchar(20) default '' not null, --4+
       op_vt_date          date default null,
       op_asgn_date        date default null,
       op_vt_no            int default 0 not null,
       op_asgn_no          int default 0 not null,
       Dispid              varchar(20) default '' not null, --5+
       Invno               varchar(20) default '' not null, --5+
       PID                 varchar(20) default '' not null, --5+
       Prescdt             timestamp,
       Dispdt              timestamp,
       PRESCB              varchar(20) default '' not null, --5+
       Itemcnt             int default 0 not null,
       ChargeAmt           double default 0 not null,
       ClaimAmt            double default 0 not null,
       PAID                double default 0 not null,
       OtherPay            double default 0 not null,
       Reimburser          varchar(20) default '' not null, --5+
       BenefitPlan         varchar(20) default '' not null, --5+
       DispeStat           varchar(20) default '' not null, --5+
       SvId                varchar(20) default '' not null, --5+
       DayCover            varchar(20) default '' not null, --5+
       HIS_SessionId       varchar(20) default '' not null, --4+
       PB_STATUS             varchar(20) not null default '',
       PB_USER_CREATE        VARCHAR (20) not null default '',
       PB_USER_LAST          VARCHAR (20) not null default '',
       PB_USER_NOW           VARCHAR (20) not null default '',
       pb_now                timestamp default current timestamp
)

drop table SDT_BillDispItems;
create table SDT_BillDispItems
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       FN_DOC_TYPE         varchar(20) default '' not null, --4+
       OP_HN               varchar(20) default '' not null, --4+
--       OP_HN_LOCAL         varchar(20) default '' not null, --4+
       op_vt_date          date default null,
       op_asgn_date        date default null,
       op_vt_no            int default 0 not null,
       op_asgn_no          int default 0 not null,
       Invno               varchar(20) default '' not null, --5+
       DISPID              varchar(20) default '' not null, --5+
       PRDCAT              varchar(20) default '' not null, --5+
       HOSPDRGID           varchar(20) default '' not null, --5+
       DRGID               varchar(20) default '' not null, --5+
       dfsCODE             varchar(255) default '' not null, --5+
       dfsTEXT             varchar(255) default '' not null, --5+
       PACKSIZE            varchar(255) default '' not null, --5+
       SIGCODE             varchar(255) default '' not null, --5+
       SIGTEXT             varchar(255) default '' not null, --5+
       QUANTITY            int default 0 not null,
       UNITPRICE           double default 0 not null, --5+
       CHARGEAMT           double default 0 not null, --5+
       REIMBPRICE          double default 0 not null, --5+
       REIMBAMT            double default 0 not null, --5+
       PrdSeCode           varchar(20) default '' not null, --5+
       ClaimCont           varchar(20) default '' not null, --5+
       ClaimCat            varchar(20) default '' not null, --5+
       MultiDisp           varchar(255) default '' not null, --5+
       SupplyFor           varchar(20) default '' not null, --5+
       HIS_SessionId       varchar(20) default '' not null, --4+
       PB_STATUS             varchar(20) not null default '',
       PB_USER_CREATE        VARCHAR (20) not null default '',
       PB_USER_LAST          VARCHAR (20) not null default '',
       PB_USER_NOW           VARCHAR (20) not null default '',
       pb_now                timestamp default current timestamp
)

drop table SDT_OPServices;
create table SDT_OPServices
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       FN_DOC_TYPE         varchar(20) default '' not null, --4+
       OP_HN               varchar(20) default '' not null, --4+
       op_vt_date          date default null,
       op_asgn_date        date default null,
       op_vt_no            int default 0 not null,
       op_asgn_no          int default 0 not null,
       Invno               varchar(20) default '' not null, --5+
       SvId                varchar(20) default '' not null, --5+
       Classx               varchar(20) default '' not null, --5+
       HCode               varchar(20) default '' not null, --5+
       PID                 varchar(20) default '' not null, --5+
       CareAccount         varchar(20) default '' not null, --5+
       TypeServ            varchar(20) default '' not null, --5+
       TypeIn              varchar(20) default '' not null, --5+
       TypeOut             varchar(20) default '' not null, --5+
       DTAppoint           varchar(20) default '' not null, --5+
       SvPID               varchar(20) default '' not null, --5+
       Clinic              varchar(20) default '' not null, --5+
       BegDT               timestamp default null,
       EndDT               timestamp default null,
       LcCode              varchar(20) default '' not null, --5+
       CodeSet             varchar(20) default '' not null, --5+
       STDCode             varchar(20) default '' not null, --5+
       SvCharge            double default 0 not null,
       Completion          varchar(20) default '' not null, --5+
       SvTxCode            varchar(20) default '' not null, --5+
       ClaimCat            varchar(20) default '' not null, --5+
       OrderId             int default 0 not null,
       HIS_SessionId       varchar(20) default '' not null, --4+
       PB_STATUS           varchar(20) not null default '',
       PB_USER_CREATE      VARCHAR (20) not null default '',
       PB_USER_LAST        VARCHAR (20) not null default '',
       PB_USER_NOW         VARCHAR (20) not null default '',
       pb_now              timestamp default current timestamp
)

drop table SDT_OPDx;
create table SDT_OPDx
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       FN_DOC_TYPE         varchar(20) default '' not null, --4+
       OP_HN               varchar(20) default '' not null, --4+
       op_vt_date          date default null,
       op_asgn_date        date default null,
       op_vt_no            int default 0 not null,
       op_asgn_no          int default 0 not null,
       Invno               varchar(20) default '' not null, --5+
       class               varchar(20) default '' not null,
       SvId                varchar(20) default '' not null,
       SL                  int default 0 not null,
       CodeSet             varchar(20) default '' not null,
       Code                varchar(20) default '' not null,
       Desc                varchar(255) default '' not null,
       HIS_SessionId       varchar(20) default '' not null, --4+
       PB_STATUS           varchar(20) not null default '',
       PB_USER_CREATE      VARCHAR (20) not null default '',
       PB_USER_LAST        VARCHAR (20) not null default '',
       PB_USER_NOW         VARCHAR (20) not null default '',
       pb_now              timestamp default current timestamp
)

drop table SDM_SESSION;

create table SDM_SESSION
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       NHSO_SessionId           bigint default 0 not null,
       pb_now                   timestamp default current timestamp
)

select * from SDM_SESSION ;





insert into SDM_SESSION(PB_CMP_CD, NHSO_SessionId)values('1', 1);

select * from syscat.functions where funcschema='DB2ADMIN';

create function GetDRId61(iem_cmp_cd varchar(20), iem_cd varchar(20))
returns varchar(20)
begin ATOMIC
      declare dr_id varchar(20) default '';
      set dr_id = (select EM_DR_LICNO from emm_employee where em_cmp_cd=iem_cmp_cd and em_cd=iem_cd);
      if (dr_id is null ) then
         set dr_id = '';
      end if;
      return dr_id;
end

create function GetUserDRId(iem_cmp_cd varchar(20), iem_cd varchar(20))
returns varchar(20)
begin ATOMIC
      declare dr_id varchar(20) default '';

      set dr_id = (select EM_DR_LICNO from emm_employee where em_cmp_cd=iem_cmp_cd and em_cd=iem_cd);

      if (dr_id is null) then
        return '';
      end if;

      set dr_id = ltrim(rtrim(dr_id));
      if substr(dr_id, 1, 1)='ว' or substr(dr_id, 1, 1)='ท' then
        set dr_id = substr(dr_id, 2, length(dr_id));
      end if;

      if substr(dr_id, 1, 1)='.' then
        set dr_id = substr(dr_id, 2, length(dr_id));
      end if;
      
      return dr_id;
end

select * from emm_employee where em_type='D';

select * from FNT_RECEPT_HEAD;

--drop  procedure p_insert_BILLTRAN;
--create procedure p_insert_BILLTRAN(in ipb_cmp_cd varchar(20) , in iop_hn varchar(20), in ifn_doc_no varchar(20), in ifn_doc_type varchar(20), in iSessionId varchar(20))
create procedure p_insert_BILLTRAN(in ipb_cmp_cd varchar(20), in ifn_doc_no varchar(20), in ifn_doc_type varchar(20), in iSessionId varchar(20))
LANGUAGE SQL
BEGIN NOT ATOMIC
--   TRAN
     declare charge double default 0;
     declare icd10_check varchar(20) default '';
     declare error varchar(1000) default '';
     --DECLARE ID INTEGER ;
     --DECLARE SQLCODE INTEGER DEFAULT 0 ;
     --SAVEPOINT BEFORE_UPDATES ON ROLLBACK RETAIN CURSORS;

     declare exit handler for sqlexception
     begin
       rollback;
       --return -2;
       set error = 'Error message p_insert_billtran - '||error;
       SIGNAL SQLSTATE '80001' SET MESSAGE_TEXT=error;
     end;
     
     set icd10_check = (select PB_CMP_CD from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type);
     if (icd10_check is null or icd10_check='') then
        return -1;
        --SIGNAL SQLSTATE '80002' SET MESSAGE_TEXT='No ICD 10';
     end if;
     
     insert into SDT_BILLTRAN (pb_cmp_cd, hn, op_hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name, op_name, op_sname,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, HIS_SessionId, HN_LOCAL, pfx)
         select a.PB_CMP_CD, substr(c.op_hn_local, 3, 8), a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.pb_now, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN), b.op_name, b.op_sname,
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', iSessionId, c.op_hn_local, b.pb_pfx_des
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd=ipb_cmp_cd and --a.op_hn=iop_hn and
       a.fn_doc_no=ifn_doc_no and a.fn_doc_type=ifn_doc_type
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local, b.op_name, b.op_sname, b.pb_pfx_des, a.pb_now;
       set error = 'SDT_BILLTRAN';
--   TRAN ITEMS
       insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SessionId, PACKSIZE, SIGCODE, SIGTEXT)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, iSessionId, PACKSIZE, SIGCODE, SIGTEXT
         from V_ITEMS_SSDATA2_2 where pb_cmp_cd=ipb_cmp_cd and --op_hn=iop_hn and
         INVNO=ifn_doc_no and fn_doc_type=ifn_doc_type;
       set error = 'SDT_BILLITEMS';
       -- Dispensing
       insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, iSessionId
        from v_bill_disp2 a where a.PB_CMP_CD=ipb_cmp_cd
             and a.InvNo=ifn_doc_no
             and a.FN_DOC_TYPE=ifn_doc_type;
       set error = 'SDT_BillDisp';
             
       -- Dispensing ITEMS
       --insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       --DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       --select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       --DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, iSessionId from v_despenseditems1_1
       --WHERE PB_CMP_CD=ipb_cmp_cd
       --    AND FN_DOC_TYPE=ifn_doc_type
       --    AND INVNO=ifn_doc_no;
       --set error = 'SDT_BillDispItems';
       --  OPServices
       insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, '', TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, 1, iSessionId
       from v_opservice_ec where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       set error = 'SDT_OPServices';
       set charge = (select SVCHARGE from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type);
       if (not charge is null) then
              if (charge>0) then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, '', TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, 2, iSessionId
                              from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
                 set error = 'SDT_OPServices -- 2';
              end if;
       end if;
       set charge = (select SVCHARGE from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type);
       if (not charge is null) then
              if (charge>0) then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, '', TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, 3, iSessionId
                              from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
                 set error = 'SDT_OPServices -- 3';
              end if;
       end if;
       set charge = (select SVCHARGE from v_opservice_or where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type);
       if (not charge is null) then
              if (charge>0) then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, '', TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, 4, iSessionId
                              from v_opservice_or where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
                 set error = 'SDT_OPServices -- 4';
              end if;
       end if;
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SL, SVID, CODESET, CODE, DESC, iSessionId
                              from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       set error = 'SDT_OPDx 10';
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SL, SVID, CODESET, CODE, DESC, iSessionId
                                     from v_opdx_or where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       set error = 'SDT_OPDx 9';
    commit;
end



select substr(op_hn, 3, 8) from opm_pt where op_hn='2017000001';

select * from syscat.PROCEDURES where procschema='DB2ADMIN';


select * from syscat.PROCEDURES where procname='CANCELLHN';

select * from sdt_opservices


set charge = (select SVCHEARGE from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type);
       if (not charge is null) then
              if (charge>0 then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_HN_LOCAL, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHEARGE, CLAIMCAT)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_HN_LOCAL, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHEARGE, CLAIMCAT
                              from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
              end if;
       end if;

       set charge = (select SVCHEARGE from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type);
       if (not charge is null) then
              if (charge>0 then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_HN_LOCAL, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHEARGE, CLAIMCAT)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_HN_LOCAL, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHEARGE, CLAIMCAT
                              from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
              end if;
       end if;

CREATE view V_ITEMS_SSDATA
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
    --(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end) as qty,
    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
    f.fn_amt as ChargeAmt,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
    b.fn_pay as ChargeAmount,
    --f.fn_amt as ChargeAmount,
    --(case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
    (case f.fn_cd when '110103' then '1' else '' end) as PHAR,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    --and a.PB_CMP_CD='1'
    --and a.fn_doc_no='2017000100'
    --and a.FN_DOC_TYPE='003'
    --and g.fn_cd<>'111402'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'

select * from V_ITEMS_SSDATA2 where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003';

select * from phm_type

select * from phm_drug where ph_type_cd in ('Z1', 'Z2', 'Z3', 'N3', '102') and fncd_opd<>'';

group by fncd_opd;

drop function f_req_no_nhso61;

--select * from PHM_DRUG

create function f_req_no_nhso61(ipb_cmp_cd varchar(20), iOP_HN varchar(20), iOP_VT_DATE date,
iOP_VT_NO int, iOP_ASGN_DATE date, iOP_ASGN_NO int, ipb_req_cd varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
   declare ret varchar(20) default '';
   set ret = (select a.pb_req_no from  fnt_op_keep a where a.pb_cmp_cd=ipb_cmp_cd and a.OP_HN=iOP_HN and a.OP_VT_DATE=iOP_VT_DATE and a.OP_VT_NO=iOP_VT_NO
      and a.OP_ASGN_DATE=iOP_ASGN_DATE and a.OP_ASGN_NO=iOP_ASGN_NO and a.PB_MODU_CD='PHAR' and a.fn_cd in
      --(select aa.fncd_opd from phm_drug aa where aa.ph_type_cd in ('Z1', 'Z2', 'Z3', 'N3', '102', '101') and aa.fncd_opd<>'' group by aa.fncd_opd)
      ('110103')
      and a.pb_req_cd=ipb_req_cd fetch first 1 rows only);
   if (ret='' or ret is null) then
      set ret='';
   end if;
   return ret;
end



select * from phm_drug where ph_type_cd in ('101', 'N3');

select * from phm_drug where ph_type_cd in ('N3');

f_req_no_nhso61

select aa.fncd_opd from phm_drug aa where aa.ph_type_cd in ('Z1', 'Z2', 'Z3', 'N3', '102', '101') and aa.fncd_opd<>'' group by aa.fncd_opd;

--drop view V_ITEMS_SSDATA1;



CREATE view V_ITEMS_SSDATA1
as
SELECT
    PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    sum(QTY) as QTY,
    UP,
    sum(CHARGEAMT) as CHARGEAMT,
    CLAIMUP,
    sum(CHARGEAMOUNT) as CHARGEAMOUNT,
    PHAR,
    CLAIMCAT
FROM V_ITEMS_SSDATA
--WHERE pb_cmp_cd='1'
--    AND InvNo='2017000100'
--    AND FN_DOC_TYPE='003'
group by
PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    UP,
    CLAIMUP,
    PHAR,
    CLAIMCAT
    
--drop view V_ITEMS_SSDATA2;
    
create view V_ITEMS_SSDATA2
as
select PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    sum(QTY) as QTY,
    UP,
    sum(CHARGEAMT) as CHARGEAMT,
    CLAIMUP,
    sum(CHARGEAMOUNT) as CHARGEAMOUNT,
    (case PHAR when '1' then f_req_no_nhso61(PB_CMP_CD, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, LCCODE) else '' end) as SvRefId,
    CLAIMCAT
from V_ITEMS_SSDATA1
--where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003'
group by
PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    UP,
    CLAIMUP,
    PHAR,
    CLAIMCAT
    
--drop table SDT_BillDisp;
    

select a.PB_CMP_CD, a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO,
                a.pb_dep_cd as ProviderId, Dispid
                sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN),
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', iSessionId, c.op_hn_local
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd=ipb_cmp_cd and a.op_hn=iop_hn and a.fn_doc_no=ifn_doc_no and a.fn_doc_type=ifn_doc_type
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local;


select * from fnt_op_keep where pb_cmp_cd='1' and op_vt_date='2017-01-10';

    --drop procedure p_insert_BILLTRAN;


insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_HN_LOCAL, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_HN_LOCAL, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT from v_despenseditems1
       WHERE PB_CMP_CD='1'
           AND FN_DOC_TYPE='003'
           AND INVNO='2017000100'
           
insert into SDT_BILLTRAN (pb_cmp_cd, hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, SessionId, HN_LOCAL)
       select a.PB_CMP_CD, a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN),
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', iSessionId, c.op_hn_local
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd='1' and a.fn_doc_no='2017000100' and a.fn_doc_type='003'
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local;

select * from SDT_BillDispItems;

insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID)      \
        
 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID
        from v_bill_disp2 a where a.PB_CMP_CD='1'
             and a.InvNo='2017000100'
             and a.FN_DOC_TYPE='003';

insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_HN_LOCAL, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_HN_LOCAL, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT from v_despenseditems1
       WHERE PB_CMP_CD='1'
           AND FN_DOC_TYPE='003'
           AND INVNO='2017000100';


insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID
        from v_bill_disp2 a where a.PB_CMP_CD='1'
             and a.InvNo='2017000100'
             and a.FN_DOC_TYPE='003';
             
insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT)
         
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT
         from V_ITEMS_SSDATA2 where pb_cmp_cd='1' and INVNO='2017000100' and fn_doc_type='003';
         
select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2007030199' and op_vt_date='2017-01-01';

select * from PHM_DRUG where ph_drug_cd='/GAU-84'

delete from SDT_BILLTRAN;
delete from SDT_BILLITEMS;
delete from SDT_BillDisp;
delete from SDT_BillDispItems;
delete from SDT_OPSERVICES;
delete from SDT_OPDX;

--select * from SDT_BillDisp;
select * from SDT_BILLTRAN;
select * from SDT_BILLITEMS;
select * from SDT_BillDisp;
select * from SDT_BillDispItems;
select * from SDT_OPSERVICES;
select * from SDT_OPDX;

select * from PHM_DRUG

call p_insert_BILLTRAN('1',  '2017000100', '003', '1');



select coalesce(LCCODE, '') , Svrefid, svdate
         from V_ITEMS_SSDATA2 where pb_cmp_cd='1' and INVNO='2017000100' and fn_doc_type='003' and svrefid<>'';


SELECT * FROM SDT_BILLTRAN;

SELECT * FROM SDT_BILLitems;

insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT)
select   PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT,
         coalesce(SVREFID, ''), CLAIMCAT
         from V_ITEMS_SSDATA1 where pb_cmp_cd='1' and INVNO='2017000100' and fn_doc_type='003';


select * from syscat.views where viewname='V_ITEMS_SSDATA2';

create view V_ITEMS_SSDATA2
as
select PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    sum(QTY) as QTY,
    UP,
    sum(CHARGEAMT) as CHARGEAMT,
    CLAIMUP,
    sum(CHARGEAMOUNT) as CHARGEAMOUNT,
    (case PHAR when '1' then f_req_no_nhso61(PB_CMP_CD, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, LCCODE) else '' end) as SvRefId,
    CLAIMCAT
from V_ITEMS_SSDATA1
--where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003'
group by
PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    UP,
    CLAIMUP,
    PHAR,
    CLAIMCAT


select * from fnt_op_keep where pb_cmp_cd='1' and op_vt_date='2017-01-01';

drop view v_despenseditems;

create view v_despenseditems
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    --(case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
--    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
--    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
--    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
--    f.fn_amt as ChargeAmt,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
--    b.fn_pay as ChargeAmount,
    (case f.fn_cd when '110103' then '1' else '' end) as PHAR,
--    'OP1' as ClaimCat,
    f.pb_req_no as DispId,
    '1' as PrdCat,
     (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as Hospdrgid,
     f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS DrgID,
     --'' as dfsCode,
     --'' as dfsText,
     (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) as Quantity,
     (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as UnitPrice,
     b.fn_pay as ChargeAmt
--     (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigCode,
--     (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigText,
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE
    a.fn_pay_sts=''
    
    and a.PB_CMP_CD='1'
    and a.FN_DOC_TYPE='003'
    and a.FN_DOC_NO='2017000100';
    
create view v_despenseditems1
as
SELECT
    PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    op_hn_local,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    PHAR,
    DISPID,
    PRDCAT,
    HOSPDRGID,
    DRGID,
    '' as Packsize,
    (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as sigCode,
    (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as sigText,
    QUANTITY,
    UNITPRICE,
    CHARGEAMT
FROM v_despenseditems a
where a.phar<>''

select *
from v_despenseditems1 a
WHERE a.PB_CMP_CD='1'
    AND a.FN_DOC_TYPE='003'
    AND a.INVNO='2017000100'

    AND a.phar<>''
    

    select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd='1' and ph_doc_type='PAYOPD' and ph_doc_no='160/000079';


select * from PHT_ODREQ


select * from syscat.views where viewname='V_BILL_DISP2';

create view v_bill_disp2
as
select pb_cmp_cd,
    FN_DOC_TYPE,
    op_hn,
    op_hn_local,
    OP_VT_DATE,
    OP_VT_NO,
    op_asgn_date,
    op_asgn_no, ProviderId, Dispid, InvNo, HN, PID, Prescdt, Dispdt, Prescb, sum(qty) as Itemcnt,
sum(ChargeAmount) as ChargeAmt, sum(ChargeAmount) as ClaimAmt, sum(ChargeAmount) as Paid from v_bill_disp1 a where
    --a.PB_CMP_CD='1'
    --and a.InvNo='2017000100'
    --and a.FN_DOC_TYPE='003'
    svrefid<>''
group by pb_cmp_cd,
    FN_DOC_TYPE,
    op_hn,
    op_hn_local,
    OP_VT_DATE,
    OP_VT_NO,
    op_asgn_date,
    op_asgn_no, ProviderId, Dispid, InvNo, HN, PID, Prescdt, Dispdt, Prescb


select * from syscat.views where viewname='V_BILL_DISP';

create view v_bill_disp
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    h.op_id_no,
    f.pb_req_no,
    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    b.fn_pay as ChargeAmount,
    (case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
    f.pb_now
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'

select * from PBM_CMP;

--alter table PBM_CMP add pb_nhso_cd varchar(20) default '' not null;

--update PBM_CMP set pb_nhso_cd=pb_nsho_id where not pb_nsho_id is null;

select * from OPT_ASSIGN;

select * from PBM_DEPART where pb_dep_cmp_cd='1';

select max(timestamp(fn_trn_date, fn_trn_time)) from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date='2017-01-01' and op_vt_no=105 and op_asgn_date='2017-01-01' and op_asgn_no=130 and pb_modu_cd='PHAR';

drop function f_discharge_opd;

create function f_discharge_opd(ipb_cmp_cd varchar(20), iop_hn varchar(20), iop_vt_date date, iop_vt_no int, iop_asgn_date date, iop_asgn_no int)
returns timestamp
begin atomic
  --declare dt timestamp default null;
  --set dt = (select max(timestamp(fn_trn_date, fn_trn_time)) from FNT_OP_KEEP where pb_cmp_cd=ipb_cmp_cd and op_hn=iop_hn and op_vt_date=iop_vt_date and op_vt_no=iop_vt_no and op_asgn_date=iop_asgn_date and op_asgn_no=iop_asgn_no and pb_modu_cd='PHAR');
  --if (dt is null) then
  --  dt =
  --end if;
  return (select max(timestamp(fn_trn_date, fn_trn_time)) from FNT_OP_KEEP where pb_cmp_cd=ipb_cmp_cd and op_hn=iop_hn and op_vt_date=iop_vt_date and op_vt_no=iop_vt_no and op_asgn_date=iop_asgn_date and op_asgn_no=iop_asgn_no);
end


drop view v_opservice_ec;

create view v_opservice_ec
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    a.FN_DOC_NO||'EC001' as SvId,
    'EC' as Class,
    z.pb_nhso_cd as HCode,
    h.op_id_no as Pid,
    '1' as CareAccount,
    '01' as TypeServ,
    '1' as TypeIn,
    '1' as TypeOut,
    '' as DTAppoint,
    GetDRId61(x.dr_cmp_cd, x.dr_cd) as SvPID,
    (case x.pb_dep_cd
      when '332' then '01'
      when '333' then '12'
      when '334' then '04'
      else '01' end) as Clinic,
    timestamp(x.op_asgn_date, x.op_asgn_time) as BegDT,
    f_discharge_opd(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO) as EndDT,
    f_sum_service(a.PB_CMP_CD, a.FN_DOC_TYPE, a.FN_DOC_NO) as SvCharge,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
--LEFT JOIN
--    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
--    AND a.FN_DOC_NO=b.FN_DOC_NO
--    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
--LEFT JOIN
--
   -- fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
left join
    pbm_cmp z on (z.pb_cmp_cd=a.pb_cmp_cd)
WHERE --a.pb_cmp_cd='1' and a.FN_DOC_NO='2017000001' and a.fn_doc_type='003' and --a.OP_HN='2005014401' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'

drop view v_opservice_lb;

create view v_opservice_lb
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    a.FN_DOC_NO||'LB001' as SvId,
    'LB' as Class,
    z.pb_nhso_cd as HCode,
    h.op_id_no as Pid,
    '1' as CareAccount,
    '01' as TypeServ,
    '1' as TypeIn,
    '1' as TypeOut,
    '' as DTAppoint,
    GetDRId61(x.dr_cmp_cd, x.dr_cd) as SvPID,
    (case x.pb_dep_cd
      when '332' then '01'
      when '333' then '12'
      when '334' then '04'
      else '01' end) as Clinic,
    timestamp(x.op_asgn_date, x.op_asgn_time) as BegDT,
    f_discharge_opd(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO) as EndDT,
    f_sum_service_lb(a.PB_CMP_CD, a.FN_DOC_TYPE, a.FN_DOC_NO) as SvCharge,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
--LEFT JOIN
--    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
--    AND a.FN_DOC_NO=b.FN_DOC_NO
--    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
--LEFT JOIN
--
   -- fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
left join
    pbm_cmp z on (z.pb_cmp_cd=a.pb_cmp_cd)
WHERE --a.pb_cmp_cd='1' and a.FN_DOC_NO='2017000001' and a.fn_doc_type='003' and --a.OP_HN='2005014401' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    and not (f_sum_service_xr(a.PB_CMP_CD, a.FN_DOC_TYPE, a.FN_DOC_NO) is null or f_sum_service_xr(a.PB_CMP_CD, a.FN_DOC_TYPE, a.FN_DOC_NO)=0)

drop view v_opservice_xr;

create view v_opservice_xr
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    a.FN_DOC_NO||'XR001' as SvId,
    'XR' as Class,
    z.pb_nhso_cd as HCode,
    h.op_id_no as Pid,
    '1' as CareAccount,
    '01' as TypeServ,
    '1' as TypeIn,
    '1' as TypeOut,
    '' as DTAppoint,
    GetDRId61(x.dr_cmp_cd, x.dr_cd) as SvPID,
    (case x.pb_dep_cd
      when '332' then '01'
      when '333' then '12'
      when '334' then '04'
      else '01' end) as Clinic,
    timestamp(x.op_asgn_date, x.op_asgn_time) as BegDT,
    f_discharge_opd(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO) as EndDT,
    f_sum_service_xr(a.PB_CMP_CD, a.FN_DOC_TYPE, a.FN_DOC_NO) as SvCharge,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
--LEFT JOIN
--    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
--    AND a.FN_DOC_NO=b.FN_DOC_NO
--    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
--LEFT JOIN
--
   -- fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
left join
    pbm_cmp z on (z.pb_cmp_cd=a.pb_cmp_cd)
WHERE --a.pb_cmp_cd='1' and a.FN_DOC_NO='2017000001' and a.fn_doc_type='003' and --a.OP_HN='2005014401' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    and not (f_sum_service_xr(a.PB_CMP_CD, a.FN_DOC_TYPE, a.FN_DOC_NO) is null or f_sum_service_xr(a.PB_CMP_CD, a.FN_DOC_TYPE, a.FN_DOC_NO)=0)

select * from PBT_OPD_ICD10D

select * from PBM_ICD10;

drop view v_opdx;

create view v_opdx
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    'EC' as Class,
    a.FN_DOC_NO||'EC001' as SvId,
    b.icd10_type as SL,
    'IT' as CodeSet,
    b.icd10_diag_cd as Code,
    g.pb_icd10_des as desc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
left join PBT_OPD_ICD10D b on(b.pb_cmp_cd=a.pb_cmp_cd
    AND b.op_hn=a.op_hn
    AND b.op_vt_date=a.op_vt_date
    AND b.op_vt_no=a.op_vt_no
    AND b.op_asgn_date=a.op_asgn_date
    AND b.op_asgn_no=a.op_asgn_no)
left join PBM_ICD10 g on(g.pb_icd10_cd=b.icd10_diag_cd)
WHERE --a.pb_cmp_cd='1' and a.FN_DOC_NO='2017000001' and a.fn_doc_type='003' and --a.OP_HN='2005014401' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'


select * from v_opservice_ec where pb_cmp_cd='1' and InvNo='2017006852' and fn_doc_type='003' --and  OP_HN='2005014401';
select * from v_opservice_lb where pb_cmp_cd='1' and InvNo='2017006852' and fn_doc_type='003' --and  OP_HN='2005014401';
select * from v_opservice_xr where pb_cmp_cd='1' and InvNo='2017006852' and fn_doc_type='003' --and  OP_HN='2005014401';

insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SVID, CODESET, CODE, DESC)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SVID, CODESET, CODE, DESC
                              from v_opdx where pb_cmp_cd='1' and InvNo='2017006852' and fn_doc_type='003';

select * from v_opdx where pb_cmp_cd='1' and InvNo='2017006852' and fn_doc_type='003' --and  OP_HN='2005014401';

select * from FNT_RECEPT_DETAIL_opd where pb_cmp_cd='1' and FN_DOC_NO='2017000015' and fn_doc_type='003' --and  OP_HN='2005014401'

call p_insert_BILLTRAN('1',  '2017006852', '003', 100);

select * from SDT_BILLTRAN;
select * from SDT_BILLITEMS;
select * from SDT_BILLDISP;
select * from SDT_BILLDISPITEMS;
select * from SDT_OPServices;
select * from SDT_OPDx;

select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT from SDT_OPServices

insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHEARGE, CLAIMCAT)
                    select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHEARGE, CLAIMCAT
       from v_opservice_ec where pb_cmp_cd='1' and InvNo='2017006852' and fn_doc_type='003' --and  OP_HN='2005014401';

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2016137304' and op_vt_date='2016-12-31';

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date='2017-01-01' and pb_modu_cd<>'PHAR';

select sum() from FNT_RECEPT_DETAIL_opd where pb_cmp_cd='1' and op_vt_date='2017-01-01' and pb_modu_cd<>'PHAR';

create function f_sum_service(ipb_cmp_cd varchar(20), iFN_DOC_TYPE varchar(20), iFN_DOC_NO varchar(20))
returns double
begin atomic
return
(select sum(b.fn_pay)
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
WHERE
a.fn_pay_sts=''and a.pb_cmp_cd=ipb_cmp_cd and a.FN_DOC_NO=iFN_DOC_NO and a.FN_DOC_TYPE=iFN_DOC_TYPE and f.pb_modu_cd<>'PHAR');
end

create function f_sum_service_lb(ipb_cmp_cd varchar(20), iFN_DOC_TYPE varchar(20), iFN_DOC_NO varchar(20))
returns double
begin atomic
return
(select sum(b.fn_pay)
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
WHERE
a.fn_pay_sts=''and a.pb_cmp_cd=ipb_cmp_cd and a.FN_DOC_NO=iFN_DOC_NO and a.FN_DOC_TYPE=iFN_DOC_TYPE and f.pb_modu_cd='LAB');
end

create function f_sum_service_xr(ipb_cmp_cd varchar(20), iFN_DOC_TYPE varchar(20), iFN_DOC_NO varchar(20))
returns double
begin atomic
return
(select sum(b.fn_pay)
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
WHERE
a.fn_pay_sts=''and a.pb_cmp_cd=ipb_cmp_cd and a.FN_DOC_NO=iFN_DOC_NO and a.FN_DOC_TYPE=iFN_DOC_TYPE and (f.pb_modu_cd='XRAY' or f.pb_req_type='XRAY'));
end

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date='2017-01-01';

select sum(b.fn_pay)
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
WHERE
a.fn_pay_sts=''and a.FN_DOC_NO='2017000001' and a.FN_DOC_TYPE='003' and f.pb_modu_cd='PHAR';


select * from v_opservice_ec where pb_cmp_cd='1' and InvNo='2017006852' and FN_DOC_TYPE='003';

select * from v_opservice_ec where pb_cmp_cd='1' and InvNo='2017006852' and FN_DOC_TYPE='003';

8154

5284
2870


select * from SDT_BILLTRAN;

select * from SDT_BILLITEMS;

select * from SDT_BILLDISP;
select * from SDT_BILLDISPITEMS;

select * from fnt_op_keep where pb_cmp_cd='1' and op_vt_date='2017-01-11';

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2015108628' and op_vt_date='2017-01-11';

select * from syscat.functions where funcname='F_DRUG_OPD_SUMMERY';

select * from SDT_BILLTRAN

select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2017006852' and fn_doc_type='003' and pb_status='';



select * from syscat.procedures where procname='GENARATE_FULL';

select * from PBM_CTRL;

select * from PBM_CTRL_DETAIL;

insert into PBM_CTRL(PB_RUN_CD, PB_RUN_DES, PB_UPDATE_STS)values('NHSO_XML', 'เลขที่เอกสารไปขอเบิก NHSO XML', 'Y');
insert into PBM_CTRL_DETAIL(PB_CMP_CD, PB_RUN_CD, PB_RUN_No, PB_RUN_YR, PB_RUN_DATE)values('1', 'NHSO_XML', 1, 2018, current timestamp);

CREATE PROCEDURE DB2ADMIN.GENARATE_FULL(IN IN_COMPANY VARCHAR(20), IN IN_PB_RUN_CD VARCHAR(20), in CX_TYPE varchar(20), OUT OUT_NO VARCHAR(50))
LANGUAGE SQL
BEGIN
  DECLARE NO_TEMP INTEGER;
  DECLARE STS_TEMP VARCHAR(20);
  DECLARE YEAR_TEMP VARCHAR(4);
  DECLARE PB_RUN_YR_TEMP VARCHAR(4);
  DECLARE PB_RUN_DATE_TEMP TIMESTAMP;
  DECLARE CURRENT_DATETIME TIMESTAMP;
  SELECT PB_RUN_NO INTO NO_TEMP FROM PBM_CTRL_DETAIL WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
  SELECT A.PB_UPDATE_STS, CHAR(B.PB_RUN_YR), CHAR(YEAR(CURRENT TIMESTAMP)), B.PB_RUN_DATE, CURRENT TIMESTAMP AS DATATIME1
     INTO STS_TEMP, PB_RUN_YR_TEMP, YEAR_TEMP, PB_RUN_DATE_TEMP, CURRENT_DATETIME
     FROM  PBM_CTRL A INNER JOIN PBM_CTRL_DETAIL B ON(B.PB_RUN_CD = A.PB_RUN_CD)
     WHERE B.PB_CMP_CD = IN_COMPANY AND B.PB_RUN_CD=IN_PB_RUN_CD;
  IF (STS_TEMP='Y') THEN
    IF (PB_RUN_YR_TEMP<>YEAR_TEMP) THEN
      SET NO_TEMP=1;
      SET PB_RUN_YR_TEMP=YEAR_TEMP;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_YR=INT(PB_RUN_YR_TEMP), PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSE
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=PB_RUN_NO+1, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    END IF;
  ELSEIF (STS_TEMP='E') THEN
    IF (MONTH(PB_RUN_DATE_TEMP)<MONTH(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSE
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=PB_RUN_NO+1, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    END IF;
  ELSEIF (STS_TEMP='D') THEN

    IF (YEAR(PB_RUN_DATE_TEMP)<YEAR(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSEIF (MONTH(PB_RUN_DATE_TEMP)<MONTH(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSEIF (DAY(PB_RUN_DATE_TEMP)<DAY(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSE
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=PB_RUN_NO+1, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    END IF;
  END IF;

  IF CX_TYPE='' then
    SET OUT_NO = RTRIM((LTRIM(CHAR(NO_TEMP))));
  ELSE
  	IF XC_FULL(OUT_NO, 'Y')=0 THEN
  	  SET OUT_NO = GENERATE_STRING0(CHAR(NO_TEMP), XC_FULL(CX_TYPE, 'N'), '0');
  	ELSE
      SET OUT_NO = PB_RUN_YR_TEMP||GENERATE_STRING0(LTRIM(RTRIM(CHAR(NO_TEMP))), XC_FULL(CX_TYPE, 'N'), '0');
    END IF;
  END IF;
END


select * from SCM_USER_DETAIL where pb_user='486002';

select * from SCM_USER_DETAIL where pb_user='khs';


select a.pb_reg_sts, a.dft_dep_cd from scm_user_detail a inner join scm_user b on(a.pb_user=b.pb_user) where a.pb_user='486002' and b.pb_user_pwd='002' and a.pb_cmp_cd='15'

call p_insert_BILLTRAN('1', '2018028365', '003', '2018000004');

insert into SDT_BILLTRAN (pb_cmp_cd, op_hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, HIS_SessionId, HN_LOCAL)
         select a.PB_CMP_CD, a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN),
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', '201500', c.op_hn_local
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd='1' and --a.op_hn=iop_hn and
       a.fn_doc_no='2018028365' and a.fn_doc_type='003'
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local;
                
                
insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, 'dddd'
         from V_ITEMS_SSDATA2 where pb_cmp_cd='1' and --op_hn=iop_hn and
         INVNO='2018028365' and fn_doc_type='003';

       -- Dispensing
       insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, HIS_SessionId)
        
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, '11'
        from v_bill_disp2 a
        where a.PB_CMP_CD='1'
             and a.InvNo='2018028365'
             and a.FN_DOC_TYPE='003'
             
       -- Dispensing ITEMS
       insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, 'sdfadsf' from v_despenseditems1
       WHERE PB_CMP_CD='1'
           AND FN_DOC_TYPE='2018028365'
           AND INVNO='003';
           
       --  OPServices
       insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
       
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, 1, 'ssss'
       from v_opservice_ec where pb_cmp_cd='1' and InvNo='2018028365' and fn_doc_type='003';
       
       set charge = (select SVCHARGE from v_opservice_xr where pb_cmp_cd='1' and InvNo='2018028365' and fn_doc_type='003');
       
       if (not charge is null) then
              if (charge>0) then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, 2, iSessionId
                              from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
              end if;
       end if;
       set charge = (select SVCHARGE from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type);
       if (not charge is null) then
              if (charge>0) then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, 3, iSessionId
                              from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
              end if;
       end if;
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SL, SVID, CODESET, CODE, DESC, iSessionId
                              from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
                              
select * from SDT_BILLTRAN;

select * from PBM_ICD10 where  pb_icd10_cd like 'E10%';


--select * from SDT_BILLTRAN;

select * from SDT_BILLTRAN;
select * from SDT_BILLITEMS;

call p_insert_BILLTRAN('1', '2017238559', '003', '2018000009');

select * from LBM_CODE

select ID, PB_CMP_CD, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, HN, NAME, pb_send_status, pb_status, pb_now from SDT_BILLTRAN;

select * from SDT_BILLTRAN  where pb_cmp_cd='1' and op_hn='2017121077' and invno='2017238862' and fn_doc_type='003';

select * from SDT_BILLITEMS where pb_cmp_cd='1' and op_hn='2017121077' and invno='2017238862' and fn_doc_type='003';

--select * from SDT_BILLDISPITEMS where pb_cmp_cd='1' and op_hn='2017121077' and invno='2017238862' and fn_doc_type='003';

select * from SDT_BILLDISP where pb_cmp_cd='1' and op_hn='2017121077' and invno='2017238862' and fn_doc_type='003';

select * from SDT_BILLDISPITEMS where pb_cmp_cd='1' and op_hn='2017121077' and invno='2017238862' and fn_doc_type='003';

select * from SDT_OPDX where pb_cmp_cd='1' and op_hn='2017121077' and invno='2017238862' and fn_doc_type='003';

select * from SDT_OPSERVICES where pb_cmp_cd='1' and op_hn='2017121077' and invno='2017238862' and fn_doc_type='003';

select * from syscat.functions where funcname='PTNAME';

SELECT
    ID,
    PID,
    PB_CMP_CD,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    HN,
    NAME,
    pb_send_status,
    pb_status,
    pb_now,
    CLAIMAMT
FROM SDT_BILLTRAN
WHERE pb_cmp_cd='1'
    AND OP_NAME like '%ทิวา%'
    AND OP_SNAME like '%แจ่ม%';


select * from syscat.tables where tabNAME like '%FOOD%'

select * from EMM_EMPLOYEE where em_cd='E475004';

select * from fdt_detail where

select * from EMM_EMPLOYEE where em_name like '%ธิดารัต%'

--select b.fd_pri, b.pb_now from fdt_head a

select sum(b.fd_pri) from fdt_head a
left join fdt_detail b on (a.pb_cmp_cd=b.pb_cmp_cd and a.FD_REQ_NO=b.fd_req_no )
where a.fd_req_date between '2018-01-20' and '2018-02-20' and a.em_cd='475004';

select b.* from fdt_head a
left join fdt_detail b on (a.pb_cmp_cd=b.pb_cmp_cd and a.FD_REQ_NO=b.fd_req_no )
where a.fd_req_date between '2018-01-21' and '2018-02-20' and a.em_cd='475004';

select sum(b.fd_pri) from fdt_head a
left join fdt_detail b on (a.pb_cmp_cd=b.pb_cmp_cd and a.FD_REQ_NO=b.fd_req_no )
where a.fd_req_date between '2018-01-21' and '2018-02-20' and a.em_cd='490011';


select fn_ssd_cd as code, fn_ssd_des as description from FNM_SSDXML;

select ph_type_cd from PHM_DRUG group by ph_type_cd;

select * from PHM_DRUG a where ph_type_cd='260';

select PB_REIMBURSE_CD from LBM_CODE a;

select * from XRM_CODE a

select * from DTM_CODE a

select * from SVM_CODE

select * from KYM_CODE

drop view v_medical;





create view v_medical as
select 'PHAR'as group, a.ph_drug_cd as code, a.ph_tradname as Description, coalesce(a.ph_ptucode, '') as stdcode
from PHM_DRUG a where a.PH_TYPE_CD in ('101', 'W', 'N3')
union all
select 'MEDICAL SUPPLIES' as group, a.ph_drug_cd as code, a.ph_tradname as Description, coalesce(a.ph_ptucode, '') as stdcode
from PHM_DRUG a where a.PH_TYPE_CD in ('102', 'Z1', 'Z2', 'Z3')
union all
select 'LAB' as group, a.lb_cd as code, a.lb_des as Description, coalesce(a.PB_REIMBURSE_CD, '') as stdcode
from LBM_CODE a
union all
select 'XRAY' as group, a.xr_cd as code, a.xr_des as Description, coalesce(a.PB_REIMBURSE_CD, '') as stdcode
from XRM_CODE a
union all
select 'DETAL' as group, a.dt_cd as code, a.dt_des as Description, coalesce(a.PB_REIMBURSE_CD, '') as stdcode
from DTM_CODE a
union all
select 'SERVICE' as group, a.sv_cd as code, a.sv_des as Description, coalesce(a.PB_REIMBURSE_CD, '') as stdcode
from SVM_CODE a
union all
select 'HEMO' as group, a.ky_cd as code, a.ky_des as Description, coalesce(a.PB_REIMBURSE_CD, '') as stdcode
from KYM_CODE a
union all
select 'PHYSICAL' as group, a.py_cd as code, a.py_des as Description, coalesce(a.PB_REIMBURSE_CD, '')  as stdcode
from PYM_CODE a



PYT_DETAIL


select * from FNM_CODE where fn_expssdataxml_cd='7';

update FNM_CODE set fn_expssdataxml_cd='3' where fn_expssdataxml_cd='4';



CREATE TABLE sdm_claimcat
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[SD_CD] [varchar](20) NULL,
	[SD_DESCRIPTION] [varchar](255) NULL
)

select * from sdm_claimcat         ClaimCats()     Description

select * from SDT_BILLITEMS where pb_cmp_cd='1' and invno='2017238068'

select * from SDT_BILLDISPITEMS where pb_cmp_cd='1' and invno='2017238068'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2009033391' and op_vt_date='2017-11-01' and op_vt_no=105


select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT --, iSessionId
         from V_ITEMS_SSDATA2_1 where pb_cmp_cd='1' and --op_hn=iop_hn and
         INVNO='2017238617' and fn_doc_type='003';
         
select * from PHT_ODREQ where ph_doc_no='160/243797' and pb_cmp_cd='1' and ph_doc_type='PAYOPD';
         
select * from v_despenseditems1_1 where pb_cmp_cd='1' and --op_hn=iop_hn and
         INVNO='2017238617' and fn_doc_type='003';
         
select * from SDT_BillDispItems where pb_cmp_cd='1' and INVNO='2017238486' and fn_doc_type='003';

select * from SDT_BILLITEMS where pb_cmp_cd='1' and INVNO='2017238486' and fn_doc_type='003';

select * from SDT_BILLDISPITEMS where pb_cmp_cd='1' and INVNO='2017238486' and fn_doc_type='003';

select * from   2009033391
         
select * from syscat.views where viewname='V_ITEMS_SSDATA2';


drop view V_ITEMS_SSDATA2_1

create view V_ITEMS_SSDATA2_1
as
select PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    sum(QTY) as QTY,
    UP,
    sum(CHARGEAMT) as CHARGEAMT,
    CLAIMUP,
    sum(CHARGEAMOUNT) as CHARGEAMOUNT,
    (case PHAR when '1' then f_req_no_nhso61_1(PB_CMP_CD, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, LCCODE) else '' end) as SvRefId,
    CLAIMCAT
from V_ITEMS_SSDATA1_1
--where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003'
group by
PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    UP,
    CLAIMUP,
    PHAR,
    CLAIMCAT
    
select * from syscat.functions where funcname='F_REQ_NO_NHSO61';
select * from syscat.views where viewname='V_ITEMS_SSDATA1';
select * from syscat.views where viewname='V_ITEMS_SSDATA';

select * from FNM_CODE order by fn_cd;

drop view V_ITEMS_SSDATA_1;

CREATE view V_ITEMS_SSDATA_1
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
    --(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end) as qty,
    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
    f.fn_amt as ChargeAmt,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
    b.fn_pay as ChargeAmount,
    --f.fn_amt as ChargeAmount,
    --(case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
    --(case f.fn_cd when '110103' then '1' when '110301' then '1' else '' end) as PHAR,
    f_phar_enable(f.fn_cd) as PHAR,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    --and a.PB_CMP_CD='1'
    --and a.fn_doc_no='2017000100'
    --and a.FN_DOC_TYPE='003'
    --and g.fn_cd<>'111402'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'


CREATE view V_ITEMS_SSDATA1_1
as
SELECT
    PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    sum(QTY) as QTY,
    UP,
    sum(CHARGEAMT) as CHARGEAMT,
    CLAIMUP,
    sum(CHARGEAMOUNT) as CHARGEAMOUNT,
    PHAR,
    CLAIMCAT
FROM V_ITEMS_SSDATA_1
--WHERE pb_cmp_cd='1'
--    AND InvNo='2017000100'
--    AND FN_DOC_TYPE='003'
group by
PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    UP,
    CLAIMUP,
    PHAR,
    CLAIMCAT


create function f_req_no_nhso61_1(ipb_cmp_cd varchar(20), iOP_HN varchar(20), iOP_VT_DATE date,
iOP_VT_NO int, iOP_ASGN_DATE date, iOP_ASGN_NO int, ipb_req_cd varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
   declare ret varchar(20) default '';
   set ret = (select a.pb_req_no from  fnt_op_keep a where a.pb_cmp_cd=ipb_cmp_cd and a.OP_HN=iOP_HN and a.OP_VT_DATE=iOP_VT_DATE and a.OP_VT_NO=iOP_VT_NO
      and a.OP_ASGN_DATE=iOP_ASGN_DATE and a.OP_ASGN_NO=iOP_ASGN_NO and a.PB_MODU_CD='PHAR' --and a.fn_cd in
      --(select aa.fncd_opd from phm_drug aa where aa.ph_type_cd in ('Z1', 'Z2', 'Z3', 'N3', '102', '101') and aa.fncd_opd<>'' group by aa.fncd_opd)
      --('110103', )
      and a.pb_req_cd=ipb_req_cd fetch first 1 rows only);
   if (ret='' or ret is null) then
      set ret='';
   end if;
   return ret;
end

select f_req_no_nhso61_1('1', '2009033391', '2017-11-01', 105, '2017-11-01', 155, '#BIS-02') from PBM_CMP where pb_cmp_cd='1';


select * from syscat.views where viewname='V_DESPENSEDITEMS1';

select * from syscat.views where viewname='V_DESPENSEDITEMS';

select * from syscat.functions where funcname='F_BILL_ITEM_61';

drop view v_despenseditems_1;

create view v_despenseditems_1
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    --(case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
--    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
--    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
--    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
--    f.fn_amt as ChargeAmt,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
--    b.fn_pay as ChargeAmount,
    --(case f.fn_cd when '110103' then '1'
--                  when '110301' then '1'
--                  when '110101' then '1'
--                  when '110102' then '1'
--                  when '110104' then '1'
--                  when '110106' then '1'
--                  when '110107' then '1'
--                  when '110108' then '1'
--                  else '' end) as PHAR,
     f_phar_enable(f.fn_cd) as PHAR,
--    'OP1' as ClaimCat,
    f.pb_req_no as DispId,
    '1' as PrdCat,
     (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as Hospdrgid,
     f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS DrgID,
     --'' as dfsCode,
     --'' as dfsText,
     (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) as Quantity,
     (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as UnitPrice,
     b.fn_pay as ChargeAmt
--     (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigCode,
--     (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigText,
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE
    a.fn_pay_sts=''

drop view v_despenseditems1_1;

create view v_despenseditems1_1
as
SELECT
    PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    op_hn_local,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    PHAR,
    DISPID,
    PRDCAT,
    HOSPDRGID,
    DRGID,
    (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as Packsize,
    (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as sigCode,
    (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as sigText,
    QUANTITY,
    UNITPRICE,
    CHARGEAMT
FROM v_despenseditems_1 a
where a.phar<>''


select * from fnm_code where fn_expssdataxml_cd='3';

select pb_cmp_cd as CompanyCode, pb_nhso_cd as Code, pb_cmp_des as Description
from PBM_CMP where pb_nhso_cd<>'' order by pb_cmp_id;


insert into DB2ADMIN.SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SESSIONID, PB_STATUS, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)
values (:PB_CMP_CD, :FN_DOC_TYPE, :OP_HN, :OP_VT_DATE, :OP_VT_NO, :OP_ASGN_DATE, :OP_ASGN_NO, :INVNO, :SVDATE, :BILLMUAD, :LCCODE, :STDCODE, :DESC, :QTY, :UP, :CHARGEAMT, :CLAIMUP, :CHARGEAMOUNT, :SVREFID, :CLAIMCAT, :HIS_SESSIONID, :PB_STATUS, :PB_USER_CREATE, :PB_USER_LAST, :PB_USER_NOW);

select * from PHT_OHREQ;
select * from PHT_ODREQ;

select *
         from V_ITEMS_SSDATA2_2 where pb_cmp_cd='1' and --op_hn=iop_hn and
         INVNO='2017238315' and fn_doc_type='003';
         
drop view V_ITEMS_SSDATA2_2;
         
create view V_ITEMS_SSDATA2_2
as
select a.PB_CMP_CD,
    a.FN_DOC_TYPE,
    a.OP_HN,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.INVNO,
    a.SVDATE,
    a.BILLMUAD,
    a.LCCODE,
    a.STDCODE,
    a.DESC,
    sum(a.QTY) as QTY,
    a.UP,
    sum(a.CHARGEAMT) as CHARGEAMT,
    a.CLAIMUP,
    sum(a.CHARGEAMOUNT) as CHARGEAMOUNT,
    (case a.PHAR when '1' then f_req_no_nhso61_1(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.LCCODE) else '' end) as SvRefId,
    (case a.PHAR when '1' then (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as Packsize,
    (case a.PHAR when '1' then (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigCode,
    (case a.PHAR when '1' then (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigText,
    a.CLAIMCAT
from V_ITEMS_SSDATA1_2 a
--inner join
   --PHT_ODREQ b on (b.pb_cmp_cd=a.PB_CMP_CD and b.ph_doc_type='PAYOPD' and b.ph_doc_no=a.pb_req_no and b.ph_drug_cd=a.pb_req_cd)
--where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003'
group by
 a.PB_CMP_CD,
    a.FN_DOC_TYPE,
    a.OP_HN,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.INVNO,
    a.SVDATE,
    a.BILLMUAD,
    a.LCCODE,
    a.STDCODE,
    a.DESC,
    a.UP,
    a.CLAIMUP,
    a.PHAR,
    a.CLAIMCAT,
    a.pb_req_no,
    a.pb_req_cd
    

CREATE view V_ITEMS_SSDATA1_2
as
SELECT
    PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    sum(QTY) as QTY,
    UP,
    sum(CHARGEAMT) as CHARGEAMT,
    CLAIMUP,
    sum(CHARGEAMOUNT) as CHARGEAMOUNT,
    PHAR,
    pb_req_no,
    pb_req_cd,
    CLAIMCAT
FROM V_ITEMS_SSDATA_2
--WHERE pb_cmp_cd='1'
--    AND InvNo='2017000100'
--    AND FN_DOC_TYPE='003'
group by
PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    UP,
    CLAIMUP,
    PHAR,
    CLAIMCAT,
    pb_req_no,
    pb_req_cd


CREATE view V_ITEMS_SSDATA_2
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
    --(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end) as qty,
    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
    f.fn_amt as ChargeAmt,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
    b.fn_pay as ChargeAmount,
    --f.fn_amt as ChargeAmount,
    --(case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
    --(case f.fn_cd when '110103' then '1' when '110301' then '1' else '' end) as PHAR,
    f_phar_enable(f.fn_cd) as PHAR,
    f.pb_req_no,
    f.pb_req_cd,
    --(case f_phar_enable(f.fn_cd) when '1' then (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no and ph_drug_cd=f.pb_req_cd)
--    else '' end) as Packsize,
--    (case f_phar_enable(f.fn_cd) when '1' then (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no and ph_drug_cd=f.pb_req_cd)
--    else '' end) as sigCode,
--    (case f_phar_enable(f.fn_cd) when '1' then (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no and ph_drug_cd=f.pb_req_cd)
--    else '' end) as sigText,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    --and a.PB_CMP_CD='1'
    --and a.fn_doc_no='2017000100'
    --and a.FN_DOC_TYPE='003'
    --and g.fn_cd<>'111402'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'


select fn_code, count(*) from fnm_code_xml group by fn_code;


select * from fnm_code_xml where fn_code='111402';

delete from fnm_code_xml where id=2;

111402

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2017000120';

select * from SDT_BILLITEMS where pb_cmp_cd='1' and invno='2017238307';
select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2017238307';

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='1998006801' and op_vt_date='2017-11-01';
--                                                                              111402
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc)values('S', '111402', 'ค่าบริการอื่นๆ', 'TEST', 'TEST');


select * from SDT_BILLITEMS where pb_cmp_cd='1' and invno='2017238066';
select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2017238066';

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='1995008273' and op_vt_date='2017-11-01';


select * from SDT_BILLITEMS where pb_cmp_cd='1' and invno='2017238315';
select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2017238315';

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2017095162' and op_vt_date='2017-11-01';
2017238484


select * from fnm_code where FN_EXPSSDATAXML_CD='I';

update fnm_code set FN_EXPSSDATAXML_CD='G'  where FN_EXPSSDATAXML_CD='I';

update fnm_code set FN_EXPSSDATAXML_CD='I'  where FN_EXPSSDATAXML_CD='H';

select * from opm_pt where  2017238860

select * from SDT_BILLITEMS where pb_cmp_cd='1' and invno='2017238860';
select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2017238860';

select * from fnm_code where fn_expssdataxml_cd='I';

SELECT
    'insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values(''S'', '''||fn_cd||''', '''||fn_cd||''', '''||fn_cd||''', '''||fn_desthi||''', '''||fn_expssdataxml_cd||''');'
FROM fnm_code where fn_expssdataxml_cd='I';

SELECT
    'insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values(''S'', '''||fn_cd||''', '''||fn_cd||''', '''||fn_cd||''', '''||fn_desthi||''', '''||fn_expssdataxml_cd||''');'
FROM fnm_code where fn_expssdataxml_cd='G';

SELECT
    'insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values(''S'', '''||fn_cd||''', '''||fn_cd||''', '''||fn_cd||''', '''||fn_desthi||''', '''||fn_expssdataxml_cd||''');'
FROM fnm_code where fn_expssdataxml_cd='B';

SELECT
    'insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values(''S'', '''||fn_cd||''', '''||fn_cd||''', '''||fn_cd||''', '''||fn_desthi||''', '''||fn_expssdataxml_cd||''');'
FROM fnm_code where fn_expssdataxml_cd='C';

SELECT
    'insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc)values(''S'', '''||fn_cd||''', '''||fn_cd||''', '''||fn_cd||''', '''||fn_desthi||''')'
FROM FNT_OP_KEEP
WHERE pb_cmp_cd='1'
    AND op_hn='2017095162'
    AND op_vt_date='2017-11-01';



select * from     FNM_SSDXML;

select code, description, nhso_code  from PBM_CMP_OUT
union all
select pb_cmp_cd as code, pb_cmp_des as description, pb_nhso_cd as nhso_code from PBM_CMP where pb_nhso_cd<>'';

select * from v_nhso_code

create view v_nhso_code
as
select code, description, nhso_code  from PBM_CMP_OUT
union all
select pb_cmp_cd as code, pb_cmp_des as description, pb_nhso_cd as nhso_code from PBM_CMP where pb_nhso_cd<>'';

select code, description from v_nhso_code where nhso_code='11582' FETCH FIRST 1 ROWS ONLY

select * from SDT_OPDX

select * from SDT_OPSERVICES where class='LB'


select * from SDT_BILLITEMS where pb_cmp_cd='1' and invno='2017238712';
select count(*) from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2017238712';

select * from PBM_CMP

select * from SDT_OPDX where pb_cmp_cd='1' and invno='2017238712';
select * from SDT_OPSERVICES where pb_cmp_cd='1' and invno='2017238712';

select * from SDT_OPSERVICES where pb_cmp_cd='1' and invno='2017238695' ;

select * from SDT_OPSERVICES where pb_cmp_cd='1' and invno='2017238401' ;


call p_insert_BILLTRAN('1', '2017238695', '003', '2017000001');


select * from SDT_OPSERVICES


select * from SDT_OPSERVICES where pb_cmp_cd='1' and invno='2017238300' ;

2017238401

select * from SDT_OPSERVICES where pb_cmp_cd='1' and invno='2017238401' ;

update SDT_OPSERVICES set pb_status=''  where pb_cmp_cd='1' and invno='2017238695' ;

select * from syscat.views where viewname='V_OPSERVICE_EC';

select * from syscat.functions where funcname='GETDRID61';

create function GetDRId61(iem_cmp_cd varchar(20), iem_cd varchar(20))
returns varchar(20)
begin ATOMIC
      declare dr_id varchar(20) default '';
      set dr_id = (select EM_DR_LICNO from emm_employee where em_cmp_cd=iem_cmp_cd and em_cd=iem_cd);
      if (dr_id is null ) then
         set dr_id = '';
      end if;
      return dr_id;
end


create view v_opservice_ec
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    a.FN_DOC_NO||'EC001' as SvId,
    'EC' as Class,
    z.pb_nhso_cd as HCode,
    h.op_id_no as Pid,
    '1' as CareAccount,
    '01' as TypeServ,
    '1' as TypeIn,
    '1' as TypeOut,
    '' as DTAppoint,
    GetDRId61(x.dr_cmp_cd, x.dr_cd) as SvPID,
    (case x.pb_dep_cd
      when '332' then '01'
      when '333' then '12'
      when '334' then '04'
      else '01' end) as Clinic,
    timestamp(x.op_asgn_date, x.op_asgn_time) as BegDT,
    f_discharge_opd(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO) as EndDT,
    f_sum_service(a.PB_CMP_CD, a.FN_DOC_TYPE, a.FN_DOC_NO) as SvCharge,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
--LEFT JOIN
--    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
--    AND a.FN_DOC_NO=b.FN_DOC_NO
--    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
--LEFT JOIN
--
   -- fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
left join
    pbm_cmp z on (z.pb_cmp_cd=a.pb_cmp_cd)
WHERE --a.pb_cmp_cd='1' and a.FN_DOC_NO='2017000001' and a.fn_doc_type='003' and --a.OP_HN='2005014401' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'


select em_cmp_cd as companyCode, em_name||' '||em_sname as Description, em_dr_licno as code from EMM_EMPLOYEE where em_type='D';

select code, description from sdm_class

select * from v_medical;

s

select * from OPT_visit where pb_cmp_cd='1' and op_vt_date='2018-02-21' op_hn='201';

select * from OPT_visit where pb_cmp_cd='1' and op_vt_date='2018-03-14' and op_hn='2018021481';

select * from OPT_visit where pb_cmp_cd='1' and op_vt_date='2018-03-14' and op_hn='2018021481';

select * from pht_ohreq;

select * from PHM_DRUG where ph_genname like '%METFOR%';

select a.* from PHT_ODREQ a
left join pht_ohreq b on(a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO)
left join opm_pt c on
 where a.ph_drug_cd='MEFT-02' and b.op_vt_date='2018-02-01' and a.PB_CMP_CD='1' and a.ph_doc_type='PAYOPD';
 
 select * from PBT_OPD_ICD10D where icd10_diag_des<>'';
 
 select * from pbm_
 
select * from OPT_ASSIGN where pb_cmp_cd='1' and op_vt_date='2017-12-10';

select * from SDT_OPSERVICES

select * from syscat.views where viewname='V_OPSERVICE_EC';



create view v_opservice_ec
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    a.FN_DOC_NO||'EC001' as SvId,
    'EC' as Class,
    z.pb_nhso_cd as HCode,
    h.op_id_no as Pid,
    '1' as CareAccount,
    '01' as TypeServ,
    '1' as TypeIn,
    '1' as TypeOut,
    '' as DTAppoint,
    GetDRId61(x.dr_cmp_cd, x.dr_cd) as SvPID,
    (case x.pb_dep_cd
      when '332' then '01'
      when '333' then '12'
      when '334' then '04'
      else '01' end) as Clinic,
    timestamp(x.op_asgn_date, x.op_asgn_time) as BegDT,
    f_discharge_opd(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO) as EndDT,
    f_sum_service(a.PB_CMP_CD, a.FN_DOC_TYPE, a.FN_DOC_NO) as SvCharge,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
--LEFT JOIN
--    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
--    AND a.FN_DOC_NO=b.FN_DOC_NO
--    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
--LEFT JOIN
--
   -- fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
left join
    pbm_cmp z on (z.pb_cmp_cd=a.pb_cmp_cd)
WHERE --a.pb_cmp_cd='1' and a.FN_DOC_NO='2017000001' and a.fn_doc_type='003' and --a.OP_HN='2005014401' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'

drop view v_opservice_or;

create view v_opservice_or
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    a.FN_DOC_NO||'OR001' as SvId,
    'OR' as Class,
    z.pb_nhso_cd as HCode,
    h.op_id_no as Pid,
    '1' as CareAccount,
    '01' as TypeServ,
    '1' as TypeIn,
    '1' as TypeOut,
    '' as DTAppoint,
    GetDRId61(w.pb_cmp_cd, w.icd9_dr_cd) as SvPID,
    (case x.pb_dep_cd
      when '332' then '01'
      when '333' then '12'
      when '334' then '04'
      else '01' end) as Clinic,
    timestamp(x.op_asgn_date, x.op_asgn_time) as BegDT,
    f_discharge_opd(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO) as EndDT,
    f_sum_service(a.PB_CMP_CD, a.FN_DOC_TYPE, a.FN_DOC_NO) as SvCharge,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
left join
    pbm_cmp z on (z.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    PBT_OPD_ICD9 w ON(w.pb_cmp_cd=a.pb_cmp_cd
    AND w.op_hn=a.op_hn
    AND w.op_vt_date=a.op_vt_date
    AND w.op_vt_no=a.op_vt_no
    AND w.op_asgn_date=a.op_asgn_date
    AND w.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.FN_DOC_NO='2017000001' and a.fn_doc_type='003' and --a.OP_HN='2005014401' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'


select * from syscat.views where viewname='V_OPSERVICE_LB';

select * from PBT_OPD_ICD9 where pb_cmp_cd='1' and op_vt_th

select * from PBM_ICD9

create function f_opx_or(ipb_cmp_cd varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC

select * from syscat.views where viewname='V_OPDX'

drop view v_opdx_or;

create view v_opdx_or
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    'OR' as Class,
    a.FN_DOC_NO||'OR001' as SvId,
    1 as SL,
    '' as CodeSet,
    b.icd9_diag_cd as Code,
    g.pb_icd9_des as desc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
left join PBT_OPD_ICD9 b on(b.pb_cmp_cd=a.pb_cmp_cd
    AND b.op_hn=a.op_hn
    AND b.op_vt_date=a.op_vt_date
    AND b.op_vt_no=a.op_vt_no
    AND b.op_asgn_date=a.op_asgn_date
    AND b.op_asgn_no=a.op_asgn_no)
left join PBM_ICD9 g on(g.pb_icd9_cd=b.icd9_diag_cd)
WHERE --a.pb_cmp_cd='1' and a.FN_DOC_NO='2017000001' and a.fn_doc_type='003' and --a.OP_HN='2005014401' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'

select * from SDT_BILLTRAN

select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SL, SVID, CODESET, CODE, DESC--, iSessionId
                              from v_opdx_or where pb_cmp_cd='1' and InvNo='2017238928' and fn_doc_type='003'
                              
call p_insert_BILLTRAN('1', '2017238863', '003', '2018000027');

select * from SDT_BILLTRAN

call p_insert_BILLTRAN('1', '2017238863', '003', '2018000034');

select * from syscat.tables where tableid=1061;

select * from syscat.tables where tableid=1049;


select * from syscat.tables where tableid=1049;

call p_insert_BILLTRAN('1', '2017238510', '003', '2018000035');

create view v_icd
as
select 'ICD10' as ICD, pb_icd10_cd as code, pb_icd10_des as description from PBM_ICD10 --order by pb_icd10_cd
union all
select 'ICD9' as ICD, pb_icd9_cd as code, pb_icd9_des as description from PBM_ICD9-- order by pb_icd9_cd;

select * from v_icd


select * from PBM_CTRL_DETAIL


select * from PBM_CTRL_DETAIL where pb_run_cd='NHSO_XML';

select * from PBM_CTRL_DETAIL where pb_run_cd='HIS_XML';

update PBM_CTRL_DETAIL set pb_run_no=1 where pb_run_cd='NHSO_XML';

select * from PBM_CTRL where pb_run_cd='NHSO_XML';

insert into PBM_CTRL(pb_run_cd, pb_run_des, pb_update_sts)values('HIS_XML', 'เลขที่เอกสารไปขอเบิก HIS XML', 'Y');

insert into PBM_CTRL_DETAIL(pb_cmp_cd, pb_run_cd, pb_run_no, pb_run_yr)values('1', 'HIS_XML', 1, 2018);

select * from fnm_code where fn_cd='111200';

select * from FNM_CODE_XML

update FNM_CODE_XML set lccode=fn_code, stdcode=fn_code, desc='ค่าบริการพยาบาลของผู้ประกอบวิชาชีพการพยาบาลและผดุงครรถ์' where id=1;

select * from SDT_BILLDISP

select * from syscat.procedures where procname='GENARATE_FULL';

CREATE PROCEDURE DB2ADMIN.GENARATE_FULL(IN IN_COMPANY VARCHAR(20), IN IN_PB_RUN_CD VARCHAR(20), in CX_TYPE varchar(20), OUT OUT_NO VARCHAR(50))
LANGUAGE SQL
BEGIN
  DECLARE NO_TEMP INTEGER;
  DECLARE STS_TEMP VARCHAR(20);
  DECLARE YEAR_TEMP VARCHAR(4);
  DECLARE PB_RUN_YR_TEMP VARCHAR(4);
  DECLARE PB_RUN_DATE_TEMP TIMESTAMP;
  DECLARE CURRENT_DATETIME TIMESTAMP;
  SELECT PB_RUN_NO INTO NO_TEMP FROM PBM_CTRL_DETAIL WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
  SELECT A.PB_UPDATE_STS, CHAR(B.PB_RUN_YR), CHAR(YEAR(CURRENT TIMESTAMP)), B.PB_RUN_DATE, CURRENT TIMESTAMP AS DATATIME1
     INTO STS_TEMP, PB_RUN_YR_TEMP, YEAR_TEMP, PB_RUN_DATE_TEMP, CURRENT_DATETIME
     FROM  PBM_CTRL A INNER JOIN PBM_CTRL_DETAIL B ON(B.PB_RUN_CD = A.PB_RUN_CD)
     WHERE B.PB_CMP_CD = IN_COMPANY AND B.PB_RUN_CD=IN_PB_RUN_CD;
  IF (STS_TEMP='Y') THEN
    IF (PB_RUN_YR_TEMP<>YEAR_TEMP) THEN
      SET NO_TEMP=1;
      SET PB_RUN_YR_TEMP=YEAR_TEMP;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_YR=INT(PB_RUN_YR_TEMP), PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSE
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=PB_RUN_NO+1, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    END IF;
  ELSEIF (STS_TEMP='E') THEN
    IF (MONTH(PB_RUN_DATE_TEMP)<MONTH(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSE
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=PB_RUN_NO+1, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    END IF;
  ELSEIF (STS_TEMP='D') THEN

    IF (YEAR(PB_RUN_DATE_TEMP)<YEAR(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSEIF (MONTH(PB_RUN_DATE_TEMP)<MONTH(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSEIF (DAY(PB_RUN_DATE_TEMP)<DAY(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSE
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=PB_RUN_NO+1, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    END IF;
  END IF;

  IF CX_TYPE='' then
    SET OUT_NO = RTRIM((LTRIM(CHAR(NO_TEMP))));
  ELSE
  	IF XC_FULL(OUT_NO, 'Y')=0 THEN
  	  SET OUT_NO = GENERATE_STRING0(CHAR(NO_TEMP), XC_FULL(CX_TYPE, 'N'), '0');
  	ELSE
      SET OUT_NO = PB_RUN_YR_TEMP||GENERATE_STRING0(LTRIM(RTRIM(CHAR(NO_TEMP))), XC_FULL(CX_TYPE, 'N'), '0');
    END IF;
  END IF;
END


CREATE PROCEDURE GENARATE_NHSO_FULL(IN IN_COMPANY VARCHAR(20), out nhso_no integer)
LANGUAGE SQL
BEGIN
  --declare outx int default 0;
  set nhso_no = (select NHSO_SessionId from SDM_SESSION where pb_cmp_cd=IN_COMPANY);
  --set nhso_no = outx;
  update SDM_SESSION set NHSO_SessionId=NHSO_SessionId+1 where pb_cmp_cd=IN_COMPANY;
end


select * from SDT_BILLTRAN where pb_cmp_cd<>'1';

insert into SDM_SESSION(pb_cmp_cd, NHSO_SessionId)values('4', 1);

select * from fnm_code_xml where fn_code='111415';

insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111201', '111201', '111201', 'ค่าบริการพยาบาลประจำวอร์ด', 'C');
--insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111200', '111200', '111200', 'ค่าบริการพยาบาลของผู้ประกอบวิชาชีพการพยาบาลและผดุงครรถ์', 'C');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111202', '111202', '111202', 'ค่าบริการพยาบาลผู้ป่วยหนัก (ICU)', 'C');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111203', '111203', '111203', 'ค่าบริการพยาบาลผู้ป่วยนอก', 'C');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111405', '111405', '111405', 'ค่าฉีดยา', 'C');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111204', '111204', '111204', 'ค่าบริการพยาบาลผู้ป่วยฉุกเฉิน', 'C');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111408', '111408', '111408', 'ค่าพยาบาล กรณีผู้ป่วยใน ต่อวัน', 'C');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111412', '111412', '111412', 'ค่าบริการดูดเสมหะ', 'C');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111413', '111413', '111413', 'ค่าบริการฝากจัดยา', 'C');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111414', '111414', '111414', 'ค่าบริการFEED อาหารทางสายยาง', 'C');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111415', '111415', '111415', 'ค่าบริการพ่นยา', 'C');

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='1996027013' and op_vt_date='2018-01-15';