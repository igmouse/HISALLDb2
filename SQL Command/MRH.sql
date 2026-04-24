create function DB2ADMIN.F_FIN1(icompany varchar(20), iBeginOrdStartDate date, iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20),
incomming_date date, incomming_time time, dr_name varchar(255), dr_cd varchar(20), Amphar varchar(255))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
   declare EndOrdStartDate date;
   --set EndOrdStartDate = iEndOrdStartDate-1 days;
   return (SELECT
        --c.op_hn,
        a.PB_CMP_CD AS company,
        a.FN_DOC_DATE AS OrdStartDate,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0') as PAADM_DR,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0')||CONVERTYYYYMMDD(a.OP_VT_DATE) EN_Date,
        'OPD' as Status,
        sum(b.fn_paid_amt) AS NetAmt,
        sum(b.fn_disc_amt) AS DiscountAmt,
        'Outpatient' as AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
          then 'Thailand'
        else
          'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE j.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        (case when ((k.name1='') or (k.name1 is null)) then g.fn_pay_des else k.name1 end) AS PayorofficeDesc,
        g.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc,
        k.op_asgn_date as incomming_date,
        k.op_asgn_time as incomming_time,
        GETUSERDR(a.PB_CMP_CD, k.dr_cd) as dr_name,
        k.dr_cd,
        am.pb_ampr_des as amphar
    FROM FNT_RECEPT_HEAD a
    LEFT JOIN
        FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
        AND a.FN_DOC_NO=b.FN_DOC_NO
        AND a.FN_DOC_DATE=a.fn_doc_date
        AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_AMPR am ON(f.pb_prov_cd=am.pb_prov_cd and am.pb_ampr_cd=c.pb_ampr_cd)
    LEFT JOIN
        opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
        AND a.op_hn=j.op_hn
        AND a.op_vt_date=j.op_vt_date
        AND a.op_vt_no=j.op_vt_no)
    LEFT JOIN
        OPT_ASSIGN k ON (a.pb_cmp_cd=k.pb_cmp_cd
        AND a.op_hn=k.op_hn
        AND a.op_vt_date=k.op_vt_date
        AND a.op_vt_no=k.op_vt_no
        AND a.op_asgn_date=k.op_asgn_date
        AND a.op_asgn_no=k.op_asgn_no)
    LEFT JOIN
        PBM_DEPART g ON (a.pb_cmp_cd=g.pb_dep_cmp_cd
          AND k.pb_dep_cd=g.pb_dep_cd)
    LEFT JOIN
        BCAR k ON(a.ar_cd=k.code)
    LEFT JOIN
        FNM_PAY g ON(a.fn_pay_cd=g.fn_pay_cd)
    WHERE a.fn_pay_sts<>'CANCEL'
        AND a.IP_AN=''
        AND a.PB_CMP_CD=icompany
        AND a.FN_DOC_DATE between iBeginOrdStartDate and iEndOrdStartDate
        AND a.FN_DOC_TYPE in ('001', '002', '003')
    GROUP BY a.FN_DOC_DATE,
        a.idx_hno,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        j.OP_NEW_STS,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        k.name1,
        a.PB_CMP_CD,
        e.pb_natl_cd,
        a.FN_DOC_TYPE,
        a.FN_DOC_NO,
        g.fn_pay_des,
        a.OP_VT_NO,
        a.OP_ASGN_NO,
        a.OP_VT_DATE,
        c.op_hn,
        k.op_asgn_date,
        k.op_asgn_time,
        k.dr_cd,
        am.pb_ampr_des
    union all
    SELECT
        a.ip_CMP_CD as company,
        b.fn_trn_date AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'ON WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc,
        a.ip_adm_date as incomming_date,
        a.ip_adm_time as incomming_time,
        GETUSERDR(a.ip_cmp_cd, a.ip_att_dr1) as dr_name,
        a.ip_att_dr1 as dr_cd,
        am.pb_ampr_des as amphar
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_AMPR am ON(f.pb_prov_cd=am.pb_prov_cd and am.pb_ampr_cd=c.pb_ampr_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='Y'
        AND a.ip_CMP_CD = icompany
        AND b.fn_trn_date between iBeginOrdStartDate and iEndOrdStartDate
        --AND a.ip_CMP_CD = '1'
        --AND date(b.fn_trn_date) between '2016-01-01' and '2016-05-05'
    GROUP BY
        a.ip_CMP_CD,
        b.fn_trn_date,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS,
        a.ip_adm_date,
        a.ip_adm_time,
        a.ip_att_dr1,
        am.pb_ampr_des
    union all
    SELECT
        a.ip_CMP_CD as company,
        b.fn_trn_date AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'OFF WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc,
        a.ip_adm_date as incomming_date,
        a.ip_adm_time as incomming_time,
        GETUSERDR(a.ip_cmp_cd, a.ip_att_dr1) as dr_name,
        a.ip_att_dr1 as dr_cd,
        am.pb_ampr_des as amphar
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_AMPR am ON(f.pb_prov_cd=am.pb_prov_cd and am.pb_ampr_cd=c.pb_ampr_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='N'
        AND a.ip_CMP_CD = icompany
        AND b.fn_trn_date between iBeginOrdStartDate and iEndOrdStartDate
    GROUP BY
        a.ip_CMP_CD,
        b.fn_trn_date,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS,
        a.ip_adm_date,
        a.ip_adm_time,
        a.ip_att_dr1,
        am.pb_ampr_des
        );
end


drop table OPM_DOCUMENT_TOPIC;

create table OPM_DOCUMENT_TOPIC
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_cmp_cd varchar(20) not null,
       op_toptic_name varchar(50) not null,
       op_rootpath varchar(255) not null,
       pb_user_create varchar(20) default '',
       pb_user_last varchar(20) default '',
       pb_user_now varchar(20) default '',
       pb_now timestamp default current timestamp
)

--create unique index pk_OPM_DOCTopic1 on OPT_DOCUMENT_INFO(op_cmp_cd);

drop table OPT_DOCUMENT_INFO;

create table OPT_DOCUMENT_INFO
(
      ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
      op_media_id varchar(50) not null,
      op_filepath varchar(255) not null,
      op_document_type varchar(20) not null,
      pb_user_create varchar(20) default '',
      pb_user_last varchar(20) default '',
      pb_user_now varchar(20) default '',
      pb_now timestamp default current timestamp
)

create unique index pk_OPT_DOC_info1 on OPT_DOCUMENT_INFO(op_media_id);

drop table OPT_Document_Media;

create table OPT_DOCUMENT_MEDIA
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       op_document_topic_id int not null,
       op_media_id varchar(50) default '',
       pb_cmp_cd varchar(20) not null,
       op_hn varchar(20) not null,
       ip_an varchar(20) default '',
       op_vt_no int not null,
       op_vt_date date not null,
       op_asgn_no int not null,
       op_asgn_date date not null,
       op_media_type varchar(20) default '',
       op_status varchar(20) default '',
       pb_user_create varchar(20) default '',
       pb_user_last varchar(20) default '',
       pb_user_now varchar(20) default '',
       pb_now timestamp default current timestamp
);



create unique index pk_DoctorMedia1 on OPT_Document_Media(op_document_topic_id, op_media_id);
create unique index pk_DoctorMedia2 on OPT_Document_Media(pb_cmp_cd, op_hn, op_vt_no, op_vt_date, op_asgn_no, op_asgn_date);

select * from "DocumentTopic"

update "DocumentTopic" set rootpath='C:\image' where id=1

select * from "DocumentInfo"

select * from "VitalSignMedia"

select * from "Opt_document_media"  where op_hn='2001028015'


select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='1997019007' and op_vt_date='2013-05-12'

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2013005593' and fn_cd='210000'

select * from opt_assign where pb_cmp_cd='50' and op_hn='2011033254' and op_vt_date='2013-07-03' and op_vt_no=88


update opt_assign set op_asgn_fn_sts='' where pb_cmp_cd='50' and op_hn='2011033254' and op_vt_date='2013-07-03' and op_vt_no=88


select * from odx_f13 as OPT_ASSIGN where OPT_ASSIGN.OP_ASGN_DATE BETWEEN '2013-10-01' AND '2013-10-01'  AND OPT_ASSIGN.PB_CMP_CD ='1'  AND (OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD= '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?%' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '??'  OR OPT_ASSIGN.FN_PAY_CD = '??' OR OPT_ASSIGN.FN_PAY_CD = '??' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = 'L'  OR OPT_ASSIGN.FN_PAY_CD = 'K' OR OPT_ASSIGN.FN_PAY_CD = 'J' OR OPT_ASSIGN.FN_PAY_CD = 'F' OR OPT_ASSIGN.FN_PAY_CD = 'C'  OR OPT_ASSIGN.FN_PAY_CD = 'B' OR OPT_ASSIGN.FN_PAY_CD = '18' OR OPT_ASSIGN.FN_PAY_CD = '17' OR OPT_ASSIGN.FN_PAY_CD = '16'  OR OPT_ASSIGN.FN_PAY_CD = '15' OR OPT_ASSIGN.FN_PAY_CD = '14' OR OPT_ASSIGN.FN_PAY_CD = '12' OR OPT_ASSIGN.FN_PAY_CD = '13'  OR OPT_ASSIGN.FN_PAY_CD = 'M' OR OPT_ASSIGN.FN_PAY_CD = 'N') ORDER BY OPT_ASSIGN.OP_ASGN_DATE, OPT_ASSIGN.OP_ASGN_NO

insert into OPD1310(PERSON_ID, HN, CLINIC, DATEOPD, TIMEOPD, SEQ, UUC, DETAIL, OPTYPE, TYPEIN, TYPEOUT)values
('3440300230142', '2013016789', '0011', '2013-10-01', '02:47:31', 'HCODE131001007902:47:31', '1', '', '5', '1', '1');

select * from PHM_DRUG

select * from PHM_DRUG_OPPP

select * from PBT_OPD_ICD10D

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='01269058' and fn_doc_type='002'

select * from FNT_RECEPT_DETAIL where pb_cmp_cd='1' and fn_doc_no='01269058' and fn_doc_type='002'

select * from PBM_ICD10

select * from syscat.functions where funcschema='DB2ADMIN'

select * from OPM_PT

create view v_fin_opd_icd10(pb_cmp_cd, FN_DOC_TYPE, FN_DOC_DATE, FN_DOC_NO, ptname, ages, icd10_diag_cd, pb_icd10_des, op_hn_local, amt)
as
select a.pb_cmp_cd, a.FN_DOC_TYPE, a.FN_DOC_DATE, a.FN_DOC_NO, (d.pb_pfx_des||' '||d.op_name||'  '||d.op_sname) as ptname, timestampdiff(256, char(current timestamp- d.op_birth)) as ages,
c.icd10_diag_cd, g.pb_icd10_des, f.op_hn_local, sum(b.fn_paid_amt) as amt
from FNT_RECEPT_HEAD a
left join FNT_RECEPT_DETAIL b on(a.pb_cmp_cd=b.pb_cmp_cd and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_TYPE=b.fn_doc_type and a.fn_doc_date=b.fn_doc_date)
left join PBT_OPD_ICD10D c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_VT_DATE=a.OP_VT_DATE and
a.OP_VT_NO=c.op_vt_no and a.OP_ASGN_DATE=c.op_asgn_date and a.OP_ASGN_NO=c.op_asgn_no and a.OP_HN=c.op_hn)
left join OPM_PT d on(d.op_hn=a.op_hn)
left join OPM_PT_LOCAL f on(f.pb_cmp_cd=a.pb_cmp_cd and f.op_hn=a.op_hn)
left join PBM_ICD10 g on(g.pb_icd10_cd=c.icd10_diag_cd)
where c.icd10_type=1 --and a.pb_cmp_cd='1' and a.FN_DOC_TYPE='002' --and a.FN_DOC_DATE between '2015-04-10' and '2015-04-15'
and a.ip_an=''
group by a.pb_cmp_cd, a.FN_DOC_TYPE, a.FN_DOC_DATE, a.FN_DOC_NO, c.icd10_diag_cd, g.pb_icd10_des, f.op_hn_local, d.pb_pfx_des, d.op_name, d.op_sname, d.op_birth
--order by a.fn_doc_no




SELECT VARCHAR_FORMAT(CURRENT TIMESTAMP, 'YYYYMMDD')
FROM SYSIBM.SYSDUMMY1

select * from PBM_CMP

select * from fnt 530155

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2014000075' and

select * from EMM_EMPLOYEE where em_cd='570268'

select * from  FNM_PAY where fn_pay_cd=''

select * from PBM_DEPART

select * from emm_employee where pb_dep_cd='101'

select * from DocumentInfo-- group by GHN

select * from opm_type

select distinct op_hn from opt_document_media where type_id=1 and op_hn like '2015%' group by op_hn order by op_hn


select * from syscat.functions where funcschema='DB2ADMIN'

select distinct GHN from DocumentInfo group by GHN

CREATE FUNCTION DB2ADMIN.CONVERTYYYYMMDD(YY Date)
RETURNS VARCHAR(20)
LANGUAGE SQL CONTAINS SQL NO EXTERNAL ACTION DETERMINISTIC
BEGIN ATOMIC
  DECLARE CX VARCHAR(20) DEFAULT '';
  set CX = trim(char(year(YY)))
  ||GENERATE_STRING0(rtrim(ltrim(char(month(YY)))), 2, '0')
  ||GENERATE_STRING0(rtrim(ltrim(char(day(YY)))), 2, '0');
  RETURN CX;
END

select * from opm_pt

select * from OPT_VISIT where pb_cmp_cd='1' and op_vt_date='2015-01-01';

select * from PBM_PROV

select * from PBM_NATL

CREATE FUNCTION DB2ADMIN.FindAN(comapny varchar(20), hn varchar(20), visitdate Date)
RETURNS VARCHAR(20)
begin atomic
  declare a varchar(20) default '';
  set a = (select ip_an from ipt_visit where ip_cmp_cd=comapny and op_hn=hn and op_vt_date=visitdate FETCH FIRST 1 ROWS ONLY);
  return a;
end


select * from PBM_NATL

drop view V_REG_3;

create view V_REG_3(Company, VisitDate, HNDate, PAADM_RowID, Admission_Type, Admission_SupType, NationDesc,
NationGroup, CustomerType, Patient_Status, AgeRange, ProvinceDesc, SexDesc)
as
select a.PB_CMP_CD as Company, a.op_vt_date as VisitDate, c.op_hn_local as HNDate,
FindAN(a.PB_CMP_CD, a.op_hn, a.op_vt_date) as PAADM_RowID,
--'' as PAADM_RowID,
'Non Health' as Admission_Type,
'OPD' as Admission_SupType,
d.pb_natl_des as NationDesc,
(case b.OP_THAI_STS
      when '' then 'THAILAND'
      when 'THAI' then 'Thailand'
      when 'FOREIGN' then 'Foreigner' end) as NationGroup,
(case b.OP_THAI_STS
      when '' then 'Thailand'
      when 'THAI' then 'Thailand'
      when 'FOREIGN' then 'Foreigner' end) as CustomerType,
(case a.OP_NEW_STS
      when 'N' then 'NEW'
      when 'O' then 'OLD' end) as Patient_Status,
timestampdiff (256, char(
	current timestamp-
	b.op_birth)) as AgeRange,
f.pb_prov_des as ProvinceDesc,
b.op_sex as SexDesc
from OPT_VISIT a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join OPM_PT_LOCAL c on(a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
left join PBM_NATL d on(b.PB_NATL_CD=d.PB_NATL_CD)
left join PBM_PROV f on(f.pb_ctry_cd='99' and f.pb_prov_cd=b.pb_prov_cd)
--where a.pb_cmp_cd='1' and a.op_vt_date='2015-01-01'

select * from V_REG_3 where Company='1' and VisitDate='2015-01-01'

select * from FNT_RECEPT_HEAD

select * from FNT_RECEPT_DETAIL

select * from PBM_DEPART

select * from ipt_visit

select * from BCAR



--create
drop view V_FIN_1;

create view V_FIN_1(company, OrdStartDate, PAADM_DR, EN_Date, NetAmt, DiscountAmt, AdmissionType,
NationDesc, NationGroup, CustomerType, Processing_Department, Patient_Status,AgeRange, ProvinceDesc, PayorofficeDesc,
OfficeCateDesc, SexDesc)
as
SELECT
    a.PB_CMP_CD AS company,
    --a.FN_DOC_DATE AS Docdate,
    a.FN_DOC_DATE AS OrdStartDate,
    a.idx_hno AS PAADM_DR,
    ltrim(rtrim(char(a.idx_hno)))||CONVERTYYYYMMDD(a.FN_DOC_DATE) EN_Date,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    CASE a.IP_AN
        WHEN ''
        THEN 'Inpatient'
        ELSE 'Outpatient'
    END AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    (
    CASE c.OP_THAI_STS
        WHEN ''
        THEN 'Thailand'
        WHEN 'THAI'
        THEN 'Thailand'
        WHEN 'FOREIGN'
        THEN 'Foreigner'
    END
    ) AS CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    k.name1 AS PayorofficeDesc,
    k.name1 AS OfficeCateDesc,
    c.op_sex AS SexDesc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
LEFT JOIN
    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
    AND h.ip_an=a.ip_an)
LEFT JOIN
    PBM_DEPART g ON (h.ip_cmp_cd=g.pb_dep_cmp_cd
    AND h.ip_adm_to_dep=g.pb_dep_cd)
LEFT JOIN
    opt_visit j ON (h.ip_cmp_cd=j.pb_cmp_cd
    AND h.op_hn=j.op_hn
    AND h.op_vt_date=j.op_vt_date
    AND h.op_vt_no=j.op_vt_no)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN<>''
    --AND a.PB_CMP_CD='1'
    --AND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD
union all
SELECT
    a.PB_CMP_CD as company,
    --a.FN_DOC_DATE as Docdate,
    a.FN_DOC_DATE AS OrdStartDate,
    a.idx_hno AS PAADM_DR,
    ltrim(rtrim(char(a.idx_hno)))||CONVERTYYYYMMDD(a.FN_DOC_DATE) EN_Date,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    CASE a.IP_AN
        WHEN ''
        THEN 'Inpatient'
        ELSE 'Outpatient'
    END AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    (
    CASE c.OP_THAI_STS
        WHEN ''
        THEN 'Thailand'
        WHEN 'THAI'
        THEN 'Thailand'
        WHEN 'FOREIGN'
        THEN 'Foreigner'
    END
    ) AS CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    k.name1 AS PayorofficeDesc,
    k.name1 AS OfficeCateDesc,
    c.op_sex AS SexDesc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
--LEFT JOIN
--    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
--    AND h.ip_an=a.ip_an)
LEFT JOIN
    opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
    AND a.op_hn=j.op_hn
    AND a.op_vt_date=j.op_vt_date
    AND a.op_vt_no=j.op_vt_no)
LEFT JOIN
    opt_assign u ON (a.pb_cmp_cd=u.pb_cmp_cd
    AND a.op_hn=u.op_hn
    AND a.op_vt_date=u.op_vt_date
    AND a.op_vt_no=u.op_vt_no
    AND a.op_asgn_no=u.op_asgn_no)
LEFT JOIN
    PBM_DEPART g ON (u.pb_cmp_cd=g.pb_dep_cmp_cd
    AND u.pb_dep_cd=g.pb_dep_cd)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN=''
    --AND a.PB_CMP_CD='1'
    --aND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD


SELECT
    a.PB_CMP_CD as company,
    --a.FN_DOC_DATE as Docdate,
    a.FN_DOC_DATE AS OrdStartDate,
    a.idx_hno AS PAADM_DR,
    ltrim(rtrim(char(a.idx_hno)))||CONVERTYYYYMMDD(a.FN_DOC_DATE) EN_Date,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    CASE a.IP_AN
        WHEN ''
        THEN 'Inpatient'
        ELSE 'Outpatient'
    END AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    (
    CASE c.OP_THAI_STS
        WHEN ''
        THEN 'Thailand'
        WHEN 'THAI'
        THEN 'Thailand'
        WHEN 'FOREIGN'
        THEN 'Foreigner'
    END
    ) AS CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    k.name1 AS PayorofficeDesc,
    k.name1 AS OfficeCateDesc,
    c.op_sex AS SexDesc
--    u.pb_dep_cd
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
--LEFT JOIN
--    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
--    AND h.ip_an=a.ip_an)
LEFT JOIN
    OPT_VISIT J ON (a.pb_CMP_CD=J.PB_CMP_CD
    AND a.OP_HN=J.OP_HN
    AND a.OP_VT_DATE=J.OP_VT_DATE
    AND a.OP_VT_NO=J.OP_VT_NO)
LEFT JOIN
    opt_assign u ON (a.pb_cmp_cd=u.pb_cmp_cd
    AND a.op_hn=u.op_hn
    AND a.op_vt_date=u.op_vt_date
    AND a.op_vt_no=u.op_vt_no
    AND a.op_asgn_no=u.op_asgn_no
    and a.op_asgn_Date=u.op_asgn_date)
LEFT JOIN
    PBM_DEPART g ON (u.pb_cmp_cd=g.pb_dep_cmp_cd
    AND u.pb_dep_cd=g.pb_dep_cd)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN=''
    AND a.PB_CMP_CD='1'
    aND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    u.pb_dep_cd


select * from opt_assign where pb_cmp_cd='1' and op_vt_date='2015-01-01'

select * from opt_assign

select * from opm_pt

select * from FNT_RECEPT_HEAD



select * from syscat.views where viewname='V_FIN_1'

select * from opm_pt


select * from PBM_PROV

select * from PBM_NATL

--drop view V_REG_3

select * from V_REG_3 where Company='1' and visitdate='2015-01-01'

select * from syscat.views where viewname='V_REG_3'

create view V_REG_3(Company, VisitDate, HNDate, PAADM_RowID, Admission_Type, Admission_SupType, NationDesc, -- pb_natl_cd,
NationGroup, CustomerType, Patient_Status, AgeRange, ProvinceDesc, SexDesc)
as
select a.PB_CMP_CD as Company, a.op_vt_date as VisitDate, c.op_hn_local as HNDate,
FindAN(a.PB_CMP_CD, a.op_hn, a.op_vt_date) as PAADM_RowID,
--'' as PAADM_RowID,
'Non Health' as Admission_Type,
'OPD' as Admission_SupType,
d.pb_natl_des as NationDesc,
--d.pb_natl_cd,
case d.pb_natl_cd
when '094'
then 'Thailand'
else
'Foreigner'
end as NationGroup,
--(case b.OP_THAI_STS
--      when '' then 'THAILAND'
--      when 'THAI' then 'Thailand'
--      when 'FOREIGN' then 'Foreigner' end) as NationGroup,
case d.pb_natl_cd
when '094'
then 'Thailand'
else
'Foreigner'
end as CustomerType,
--(case b.OP_THAI_STS
--      when '' then 'Thailand'
--      when 'THAI' then 'Thailand'
--      when 'FOREIGN' then 'Foreigner' end) as CustomerType,
(case a.OP_NEW_STS
      when 'N' then 'NEW'
      when 'O' then 'OLD' end) as Patient_Status,
timestampdiff (256, char(
	current timestamp-
	b.op_birth)) as AgeRange,
f.pb_prov_des as ProvinceDesc,
b.op_sex as SexDesc
from OPT_VISIT a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join OPM_PT_LOCAL c on(a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
left join PBM_NATL d on(b.PB_NATL_CD=d.PB_NATL_CD)
left join PBM_PROV f on(f.pb_prov_cd=b.pb_prov_cd)


drop view V_FIN_1

create view V_FIN_1(company, OrdStartDate, PAADM_DR, EN_Date, NetAmt, DiscountAmt, AdmissionType,
NationDesc, NationGroup, CustomerType, Processing_Department, Patient_Status,AgeRange, ProvinceDesc, PayorofficeDesc,
OfficeCateDesc, SexDesc)
as
SELECT
    a.PB_CMP_CD AS company,
    --a.FN_DOC_DATE AS Docdate,
    a.FN_DOC_DATE AS OrdStartDate,
    --a.idx_hno AS PAADM_DR,
    a.FN_DOC_TYPE||'-'||a.FN_DOC_NO as PAADM_DR,
    ltrim(rtrim(char(a.idx_hno)))||CONVERTYYYYMMDD(a.FN_DOC_DATE) EN_Date,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    CASE a.IP_AN
        WHEN ''
        THEN 'Inpatient'
        ELSE 'Outpatient'
    END AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    case e.pb_natl_cd
    when '094'
      then 'Thailand'
    else
      'Foreigner'
    end as CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    k.name1 AS PayorofficeDesc,
    k.name1 AS OfficeCateDesc,
    c.op_sex AS SexDesc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
LEFT JOIN
    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
    AND h.ip_an=a.ip_an)
LEFT JOIN
    PBM_DEPART g ON (h.ip_cmp_cd=g.pb_dep_cmp_cd
    AND h.ip_adm_to_dep=g.pb_dep_cd)
LEFT JOIN
    opt_visit j ON (h.ip_cmp_cd=j.pb_cmp_cd
    AND h.op_hn=j.op_hn
    AND h.op_vt_date=j.op_vt_date
    AND h.op_vt_no=j.op_vt_no)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN<>''
    --AND a.PB_CMP_CD='1'
    --AND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    e.pb_natl_cd,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO
union all
SELECT
    a.PB_CMP_CD as company,
    --a.FN_DOC_DATE as Docdate,
    a.FN_DOC_DATE AS OrdStartDate,
    --a.idx_hno AS PAADM_DR,
    a.FN_DOC_TYPE||'-'||a.FN_DOC_NO as PAADM_DR,
    ltrim(rtrim(char(a.idx_hno)))||CONVERTYYYYMMDD(a.FN_DOC_DATE) EN_Date,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    CASE a.IP_AN
        WHEN ''
        THEN 'Inpatient'
        ELSE 'Outpatient'
    END AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    case e.pb_natl_cd
    when '094'
         then 'Thailand'
    else
        'Foreigner'
    end as CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    k.name1 AS PayorofficeDesc,
    k.name1 AS OfficeCateDesc,
    c.op_sex AS SexDesc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
--LEFT JOIN
--    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
--    AND h.ip_an=a.ip_an)
LEFT JOIN
    opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
    AND a.op_hn=j.op_hn
    AND a.op_vt_date=j.op_vt_date
    AND a.op_vt_no=j.op_vt_no)
LEFT JOIN
    opt_assign u ON (a.pb_cmp_cd=u.pb_cmp_cd
    AND a.op_hn=u.op_hn
    AND a.op_vt_date=u.op_vt_date
    AND a.op_vt_no=u.op_vt_no
    AND a.op_asgn_no=u.op_asgn_no)
LEFT JOIN
    PBM_DEPART g ON (u.pb_cmp_cd=g.pb_dep_cmp_cd
    AND u.pb_dep_cd=g.pb_dep_cd)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN=''
    --AND a.PB_CMP_CD='1'
    --aND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    e.pb_natl_cd,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO



-- original 2016-04-01

create view V_FIN_1(company, OrdStartDate, PAADM_DR, EN_Date, NetAmt, DiscountAmt, AdmissionType,
NationDesc, NationGroup, CustomerType, Processing_Department, Patient_Status,AgeRange, ProvinceDesc, PayorofficeDesc,
OfficeCateDesc, SexDesc)
as
SELECT
    a.PB_CMP_CD AS company,
    --a.FN_DOC_DATE AS Docdate,
    a.FN_DOC_DATE AS OrdStartDate,
    --a.idx_hno AS PAADM_DR,
    a.FN_DOC_TYPE||'-'||a.FN_DOC_NO as PAADM_DR,
    ltrim(rtrim(char(a.idx_hno)))||CONVERTYYYYMMDD(a.FN_DOC_DATE) EN_Date,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    CASE a.IP_AN
        WHEN ''
        THEN 'Inpatient'
        ELSE 'Outpatient'
    END AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    case e.pb_natl_cd
    when '094'
      then 'Thailand'
    else
      'Foreigner'
    end as CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    k.name1 AS PayorofficeDesc,
    k.name1 AS OfficeCateDesc,
    c.op_sex AS SexDesc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
LEFT JOIN
    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
    AND h.ip_an=a.ip_an)
LEFT JOIN
    PBM_DEPART g ON (h.ip_cmp_cd=g.pb_dep_cmp_cd
    AND h.ip_adm_to_dep=g.pb_dep_cd)
LEFT JOIN
    opt_visit j ON (h.ip_cmp_cd=j.pb_cmp_cd
    AND h.op_hn=j.op_hn
    AND h.op_vt_date=j.op_vt_date
    AND h.op_vt_no=j.op_vt_no)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN<>''
    --AND a.PB_CMP_CD='1'
    --AND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    e.pb_natl_cd,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO
union all
SELECT
    a.PB_CMP_CD as company,
    --a.FN_DOC_DATE as Docdate,
    a.FN_DOC_DATE AS OrdStartDate,
    --a.idx_hno AS PAADM_DR,
    a.FN_DOC_TYPE||'-'||a.FN_DOC_NO as PAADM_DR,
    ltrim(rtrim(char(a.idx_hno)))||CONVERTYYYYMMDD(a.FN_DOC_DATE) EN_Date,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    CASE a.IP_AN
        WHEN ''
        THEN 'Inpatient'
        ELSE 'Outpatient'
    END AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    case e.pb_natl_cd
    when '094'
         then 'Thailand'
    else
        'Foreigner'
    end as CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    k.name1 AS PayorofficeDesc,
    k.name1 AS OfficeCateDesc,
    c.op_sex AS SexDesc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
--LEFT JOIN
--    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
--    AND h.ip_an=a.ip_an)
LEFT JOIN
    opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
    AND a.op_hn=j.op_hn
    AND a.op_vt_date=j.op_vt_date
    AND a.op_vt_no=j.op_vt_no)
LEFT JOIN
    opt_assign u ON (a.pb_cmp_cd=u.pb_cmp_cd
    AND a.op_hn=u.op_hn
    AND a.op_vt_date=u.op_vt_date
    AND a.op_vt_no=u.op_vt_no
    AND a.op_asgn_no=u.op_asgn_no)
LEFT JOIN
    PBM_DEPART g ON (u.pb_cmp_cd=g.pb_dep_cmp_cd
    AND u.pb_dep_cd=g.pb_dep_cd)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN=''
    --AND a.PB_CMP_CD='1'
    --aND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    e.pb_natl_cd,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO


-- end original 2016-04-01





select * from syscat.views where viewname='V_FIN_1';
select * from syscat.functions where funcschema='DB2ADMIN';
---- Date 2016-04-01
CREATE FUNCTION DB2ADMIN.GENERATE_STRING0(CX_STR VARCHAR(20), NUMBER1 INT, ICHAR VARCHAR(1))
RETURNS VARCHAR(20)
LANGUAGE SQL CONTAINS SQL NO EXTERNAL ACTION DETERMINISTIC
BEGIN ATOMIC
  DECLARE I INT DEFAULT 1;
  DECLARE CX VARCHAR(20) DEFAULT '';
  WHILE I<=NUMBER1-LENGTH(CX_STR) DO
    SET CX=CX||ICHAR;
	SET I=I+1;
  END WHILE;
  RETURN CX||CX_STR;
END


select * from syscat.views where viewname='V_REG_3';

drop view V_REG_3;



CREATE view V_REG_3
    (
        Company,
        VisitDate,
        HNDate,
        PAADM_RowID,
        Admission_Type,
        Admission_SupType,
        NationDesc,
        NationGroup,
        CustomerType,
        Patient_Status,
        AgeRange,
        ProvinceDesc,
        SexDesc
    ) AS
SELECT
    a.PB_CMP_CD AS Company,
    a.op_vt_date AS VisitDate,
    c.op_hn_local AS HNDate,
    FindAN(a.PB_CMP_CD, a.op_hn, a.op_vt_date) AS PAADM_RowID,
    'Non Health' AS Admission_Type,
    'OPD' AS Admission_SupType,
    d.pb_natl_des AS NationDesc,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS NationGroup,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS CustomerType,
    (
    CASE a.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- b.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    b.op_sex AS SexDesc
FROM OPT_VISIT a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    OPM_PT_LOCAL c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_HN=c.op_hn)
LEFT JOIN
    PBM_NATL d ON(b.PB_NATL_CD=d.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_prov_cd=b.pb_prov_cd)





CREATE view V_REG_3
    (
        Company,
        VisitDate,
        HNDate,
        PAADM_RowID,
        Admission_Type,
        Admission_SupType,
        NationDesc, -- pb_natl_cd,
        NationGroup,
        CustomerType,
        Patient_Status,
        AgeRange,
        ProvinceDesc,
        SexDesc
    ) AS
SELECT
    a.PB_CMP_CD AS Company,
    a.op_vt_date AS VisitDate,
    c.op_hn_local AS HNDate,
    FindAN(a.PB_CMP_CD, a.op_hn, a.op_vt_date) AS PAADM_RowID,
    'Non Health' AS Admission_Type,
    'OPD' AS Admission_SupType,
    d.pb_natl_des AS NationDesc,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS NationGroup,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS CustomerType,
    (
    CASE a.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- b.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    b.op_sex AS SexDesc
FROM OPT_VISIT a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    OPM_PT_LOCAL c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_HN=c.op_hn)
LEFT JOIN
    PBM_NATL d ON(b.PB_NATL_CD=d.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_prov_cd=b.pb_prov_cd)


select * from fnm_pay

select * from syscat.views where viewname='V_FIN_1';

create view V_FIN_1(company, OrdStartDate, PAADM_DR, EN_Date, NetAmt, DiscountAmt, AdmissionType,
NationDesc, NationGroup, CustomerType, Processing_Department, Patient_Status,AgeRange, ProvinceDesc, PayorofficeDesc,
OfficeCateDesc, SexDesc)
as
SELECT
    a.PB_CMP_CD AS company,
    --a.FN_DOC_DATE AS Docdate,
    a.FN_DOC_DATE AS OrdStartDate,
    --a.idx_hno AS PAADM_DR,
    a.FN_DOC_TYPE||'-'||a.FN_DOC_NO as PAADM_DR,
    ltrim(rtrim(char(a.idx_hno)))||CONVERTYYYYMMDD(a.FN_DOC_DATE) EN_Date,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    CASE a.IP_AN
        WHEN ''
        THEN 'Inpatient'
        ELSE 'Outpatient'
    END AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    case e.pb_natl_cd
    when '094'
      then 'Thailand'
    else
      'Foreigner'
    end as CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    k.name1 AS PayorofficeDesc,
    k.name1 AS OfficeCateDesc,
    c.op_sex AS SexDesc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
LEFT JOIN
    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
    AND h.ip_an=a.ip_an)
LEFT JOIN
    PBM_DEPART g ON (h.ip_cmp_cd=g.pb_dep_cmp_cd
    AND h.ip_adm_to_dep=g.pb_dep_cd)
LEFT JOIN
    opt_visit j ON (h.ip_cmp_cd=j.pb_cmp_cd
    AND h.op_hn=j.op_hn
    AND h.op_vt_date=j.op_vt_date
    AND h.op_vt_no=j.op_vt_no)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN<>''
    --AND a.PB_CMP_CD='1'
    --AND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    e.pb_natl_cd,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO
union all
SELECT
    a.PB_CMP_CD as company,
    --a.FN_DOC_DATE as Docdate,
    a.FN_DOC_DATE AS OrdStartDate,
    --a.idx_hno AS PAADM_DR,
    a.FN_DOC_TYPE||'-'||a.FN_DOC_NO as PAADM_DR,
    ltrim(rtrim(char(a.idx_hno)))||CONVERTYYYYMMDD(a.FN_DOC_DATE) EN_Date,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    CASE a.IP_AN
        WHEN ''
        THEN 'Inpatient'
        ELSE 'Outpatient'
    END AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    case e.pb_natl_cd
    when '094'
         then 'Thailand'
    else
        'Foreigner'
    end as CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    k.name1 AS PayorofficeDesc,
    k.name1 AS OfficeCateDesc,
    c.op_sex AS SexDesc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
--LEFT JOIN
--    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
--    AND h.ip_an=a.ip_an)
LEFT JOIN
    opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
    AND a.op_hn=j.op_hn
    AND a.op_vt_date=j.op_vt_date
    AND a.op_vt_no=j.op_vt_no)
LEFT JOIN
    opt_assign u ON (a.pb_cmp_cd=u.pb_cmp_cd
    AND a.op_hn=u.op_hn
    AND a.op_vt_date=u.op_vt_date
    AND a.op_vt_no=u.op_vt_no
    AND a.op_asgn_no=u.op_asgn_no)
LEFT JOIN
    PBM_DEPART g ON (u.pb_cmp_cd=g.pb_dep_cmp_cd
    AND u.pb_dep_cd=g.pb_dep_cd)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN=''
    --AND a.PB_CMP_CD='1'
    --aND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    e.pb_natl_cd,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO



create view V_FIN_1(company, OrdStartDate, PAADM_DR, EN_Date, NetAmt, DiscountAmt, AdmissionType,
NationDesc, NationGroup, CustomerType, Processing_Department, Patient_Status,AgeRange, ProvinceDesc, PayorofficeDesc,
OfficeCateDesc, SexDesc)
as
SELECT
    a.PB_CMP_CD AS company,
    --a.FN_DOC_DATE AS Docdate,
    a.FN_DOC_DATE AS OrdStartDate,
    --a.idx_hno AS PAADM_DR,
    --a.FN_DOC_TYPE||'-'||a.FN_DOC_NO as PAADM_DR,
    --'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0') as PAADM_DR,
    'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0') as PAADM_DR,
    'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0')||CONVERTYYYYMMDD(a.OP_VT_DATE) EN_Date,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    CASE a.IP_AN
        WHEN ''
        THEN 'Inpatient'
        ELSE 'Outpatient'
    END AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    case e.pb_natl_cd
    when '094'
      then 'Thailand'
    else
      'Foreigner'
    end as CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    k.name1 AS PayorofficeDesc,
    g.fn_pay_des AS OfficeCateDesc,
    c.op_sex AS SexDesc,
    'OPD' as Status
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
LEFT JOIN
    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
    AND h.ip_an=a.ip_an)
LEFT JOIN
    PBM_DEPART g ON (h.ip_cmp_cd=g.pb_dep_cmp_cd
    AND h.ip_adm_to_dep=g.pb_dep_cd)
LEFT JOIN
    opt_visit j ON (h.ip_cmp_cd=j.pb_cmp_cd
    AND h.op_hn=j.op_hn
    AND h.op_vt_date=j.op_vt_date
    AND h.op_vt_no=j.op_vt_no)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
LEFT JOIN
    FNM_PAY g ON(a.fn_pay_cd=g.fn_pay_cd)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN<>''
    --AND a.PB_CMP_CD='1'
    --AND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    e.pb_natl_cd,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    g.fn_pay_des
union all
SELECT
    a.PB_CMP_CD as company,
    --a.FN_DOC_DATE as Docdate,
    a.FN_DOC_DATE AS OrdStartDate,
    --a.idx_hno AS PAADM_DR,
    --a.FN_DOC_TYPE||'-'||a.FN_DOC_NO as PAADM_DR,
    a.IP_AN as PAADM_DR,
    --ltrim(rtrim(char(a.idx_hno)))||CONVERTYYYYMMDD(a.FN_DOC_DATE) EN_Date,
    a.IP_AN||CONVERTYYYYMMDD(u.op_vt_date) as EN_Date,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    CASE a.IP_AN
        WHEN ''
        THEN 'Inpatient'
        ELSE 'Outpatient'
    END AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    case e.pb_natl_cd
    when '094'
         then 'Thailand'
    else
        'Foreigner'
    end as CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    k.name1 AS PayorofficeDesc,
    k.name1 AS OfficeCateDesc,
    c.op_sex AS SexDesc,
    'IPD' as Status
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
--LEFT JOIN
--    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
--    AND h.ip_an=a.ip_an)
LEFT JOIN
    opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
    AND a.op_hn=j.op_hn
    AND a.op_vt_date=j.op_vt_date
    AND a.op_vt_no=j.op_vt_no)
LEFT JOIN
    opt_assign u ON (a.pb_cmp_cd=u.pb_cmp_cd
    AND a.op_hn=u.op_hn
    AND a.op_vt_date=u.op_vt_date
    AND a.op_vt_no=u.op_vt_no
    AND a.op_asgn_no=u.op_asgn_no)
LEFT JOIN
    PBM_DEPART g ON (u.pb_cmp_cd=g.pb_dep_cmp_cd
    AND u.pb_dep_cd=g.pb_dep_cd)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
left join
    ipt_visit u on(u.ip_cmp_cd=a.pb_cmp_cd and u.ip_an=a.ip_an)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN=''
    --AND a.PB_CMP_CD='1'
    --aND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    e.pb_natl_cd,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO




drop view V_FIN_1;

-- OPD
create view V_FIN_1(company, OrdStartDate, PAADM_DR, EN_Date, Status, NetAmt, DiscountAmt, AdmissionType,
NationDesc, NationGroup, CustomerType, Processing_Department, Patient_Status, AgeRange, ProvinceDesc, PayorofficeDesc,
OfficeCateDesc, SexDesc)
as


drop function V_FIN_TOTAL;

create function V_FIN_TOTAL(icompany varchar(20), iBeginOrdStartDate date, iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
  declare tablea table (company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
          Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
          NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
          AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20));
          

  insert into tablea select a.company, a.OrdStartDate, a.PAADM_DR, a.EN_Date, a.Status, a.NetAmt, a.DiscountAmt, a.AdmissionType,
         a.NationDesc, a.NationGroup, a.CustomerType, a.Processing_Department, a.Patient_Status, a.AgeRange, a.ProvinceDesc, a.PayorofficeDesc,
         a.OfficeCateDesc, a.SexDesc from table(F_FIN_OPD(icompany, iBeginOrdStartDate, iEndOrdStartDate));
  return tablea;
--  union all
--  select b.company, b.OrdStartDate, b.PAADM_DR, b.EN_Date, b.Status, b.NetAmt, b.DiscountAmt, b.AdmissionType,
--         b.NationDesc, b.NationGroup, b.CustomerType, b.Processing_Department, b.Patient_Status, b.AgeRange, b.ProvinceDesc, b.PayorofficeDesc,
--         b.OfficeCateDesc, b.SexDesc from table(F_FIN_OFFWARD(icompany, iBeginOrdStartDate, iEndOrdStartDate)) as B;
--  union all
--  select company, OrdStartDate, PAADM_DR, EN_Date, Status, NetAmt, DiscountAmt, AdmissionType,
--         NationDesc, NationGroup , CustomerType, Processing_Department, Patient_Status, AgeRange, ProvinceDesc, PayorofficeDesc,
--         OfficeCateDesc, SexDesc from table(F_FIN_ONWARD(icompany, iEndOrdStartDate));
end
  
  

  

select * from syscat.functions where funcschema='DB2ADMIN';-- funcname='F_FIN_OFFWARD';

select * from table(DB2ADMIN.F_FIN_OPD('1', '2016-01-01', '2016-01-01')) as A

  select company, OrdStartDate, PAADM_DR, EN_Date, Status, NetAmt, DiscountAmt, AdmissionType,
         NationDesc, NationGroup , CustomerType, Processing_Department, Patient_Status, AgeRange, ProvinceDesc, PayorofficeDesc,
         OfficeCateDesc, SexDesc from table(db2admin.F_FIN_OPD('1', current date - 50 days, current date - 50 days))
  union all
  select company, OrdStartDate, PAADM_DR, EN_Date, Status, NetAmt, DiscountAmt, AdmissionType,
         NationDesc, NationGroup , CustomerType, Processing_Department, Patient_Status, AgeRange, ProvinceDesc, PayorofficeDesc,
         OfficeCateDesc, SexDesc from table(DB2ADMIN.F_FIN_OFFWARD('1', current date - 10 days, current date - 10 days))
         
         
  union all
  
  select company, OrdStartDate, PAADM_DR, EN_Date, Status, NetAmt, DiscountAmt, AdmissionType,
         NationDesc, NationGroup , CustomerType, Processing_Department, Patient_Status, AgeRange, ProvinceDesc, PayorofficeDesc,
         OfficeCateDesc, SexDesc from table(F_FIN_ONWARD('1', current date - 10 days));



drop function F_FIN_OPD;


select * from table(F_FIN1_bk('1', current date - 10 days, current date - 10 days));

create function DB2ADMIN.F_FIN1(icompany varchar(20), iBeginOrdStartDate date, iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
   declare EndOrdStartDate date;
   set EndOrdStartDate = iEndOrdStartDate-1 days;
   return (SELECT
        --c.op_hn,
        a.PB_CMP_CD AS company,
        a.FN_DOC_DATE AS OrdStartDate,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0') as PAADM_DR,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0')||CONVERTYYYYMMDD(a.OP_VT_DATE) EN_Date,
        'OPD' as Status,
        sum(b.fn_paid_amt) AS NetAmt,
        sum(b.fn_disc_amt) AS DiscountAmt,
        'Outpatient' as AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
          then 'Thailand'
        else
          'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE j.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        (case when ((k.name1='') or (k.name1 is null)) then g.fn_pay_des else k.name1 end) AS PayorofficeDesc,
        g.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM FNT_RECEPT_HEAD a
    LEFT JOIN
        FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
        AND a.FN_DOC_NO=b.FN_DOC_NO
        AND a.FN_DOC_DATE=a.fn_doc_date
        AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
        AND a.op_hn=j.op_hn
        AND a.op_vt_date=j.op_vt_date
        AND a.op_vt_no=j.op_vt_no)
    LEFT JOIN
        OPT_ASSIGN k ON (a.pb_cmp_cd=k.pb_cmp_cd
        AND a.op_hn=k.op_hn
        AND a.op_vt_date=k.op_vt_date
        AND a.op_vt_no=k.op_vt_no
        AND a.op_asgn_date=k.op_asgn_date
        AND a.op_asgn_no=k.op_asgn_no)
    LEFT JOIN
        PBM_DEPART g ON (a.pb_cmp_cd=g.pb_dep_cmp_cd
          AND k.pb_dep_cd=g.pb_dep_cd)
    LEFT JOIN
        BCAR k ON(a.ar_cd=k.code)
    LEFT JOIN
        FNM_PAY g ON(a.fn_pay_cd=g.fn_pay_cd)
    WHERE a.fn_pay_sts<>'CANCEL'
        AND a.IP_AN=''
        AND a.PB_CMP_CD=icompany
        AND a.FN_DOC_DATE between iBeginOrdStartDate and iEndOrdStartDate
        AND a.FN_DOC_TYPE in ('001', '002', '003')
    GROUP BY a.FN_DOC_DATE,
        a.idx_hno,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        j.OP_NEW_STS,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        k.name1,
        a.PB_CMP_CD,
        e.pb_natl_cd,
        a.FN_DOC_TYPE,
        a.FN_DOC_NO,
        g.fn_pay_des,
        a.OP_VT_NO,
        a.OP_ASGN_NO,
        a.OP_VT_DATE,
        c.op_hn
    union all
        SELECT
        a.PB_CMP_CD as company,
        a.FN_DOC_DATE AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(u.op_vt_date) as EN_Date,
        'OFF WARD' as Status,
        sum(b.fn_paid_amt) AS NetAmt,
        sum(b.fn_disc_amt) AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE j.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        (case when ((k.name1='') or (k.name1 is null)) then j.fn_pay_des else k.name1 end) AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM FNT_RECEPT_HEAD a
    LEFT JOIN
        FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
        AND a.FN_DOC_NO=b.FN_DOC_NO
        AND a.FN_DOC_DATE=a.fn_doc_date
        AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
        AND h.ip_an=a.ip_an)
    LEFT JOIN
        opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
        AND a.op_hn=j.op_hn
        AND a.op_vt_date=j.op_vt_date
        AND a.op_vt_no=j.op_vt_no)
    LEFT JOIN
        opt_assign u ON (h.ip_cmp_cd=u.pb_cmp_cd
        AND h.op_hn=u.op_hn
        AND h.op_vt_date=u.op_vt_date
        AND h.op_vt_no=u.op_vt_no
        AND h.op_asgn_no=u.op_asgn_no)
    LEFT JOIN
        PBM_DEPART g ON (u.pb_cmp_cd=g.pb_dep_cmp_cd
        AND u.pb_dep_cd=g.pb_dep_cd)
    LEFT JOIN
        BCAR k ON(a.ar_cd=k.code)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    WHERE a.fn_pay_sts<>'CANCEL'
        AND a.IP_AN<>''
        and h.show_sts='N'
        AND a.PB_CMP_CD=icompany
        AND a.FN_DOC_DATE between iBeginOrdStartDate and iEndOrdStartDate
        AND a.FN_DOC_TYPE in ('001', '002', '003')
    GROUP BY a.FN_DOC_DATE,
        a.idx_hno,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        j.OP_NEW_STS,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        k.name1,
        a.PB_CMP_CD,
        e.pb_natl_cd,
        a.FN_DOC_TYPE,
        a.FN_DOC_NO,
        u.op_vt_date,
        j.fn_pay_des
    union all
    SELECT
        a.ip_CMP_CD as company,
        a.OP_VT_DATE AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'ON WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='Y'
        AND a.ip_CMP_CD = icompany
        AND a.OP_VT_DATE <= EndOrdStartDate
    GROUP BY
        a.ip_CMP_CD,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS);
end

-- OPD
create function DB2ADMIN.F_FIN_OPD(icompany varchar(20), iBeginOrdStartDate date, iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
  return SELECT
    --c.op_hn,
    a.PB_CMP_CD AS company,
    a.FN_DOC_DATE AS OrdStartDate,
    'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0') as PAADM_DR,
    'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0')||CONVERTYYYYMMDD(a.OP_VT_DATE) EN_Date,
    'OPD' as Status,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    'Outpatient' as AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    case e.pb_natl_cd
    when '094'
      then 'Thailand'
    else
      'Foreigner'
    end as CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    (case when ((k.name1='') or (k.name1 is null)) then g.fn_pay_des else k.name1 end) AS PayorofficeDesc,
    g.fn_pay_des AS OfficeCateDesc,
    c.op_sex AS SexDesc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
LEFT JOIN
    opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
    AND a.op_hn=j.op_hn
    AND a.op_vt_date=j.op_vt_date
    AND a.op_vt_no=j.op_vt_no)
LEFT JOIN
    OPT_ASSIGN k ON (a.pb_cmp_cd=k.pb_cmp_cd
    AND a.op_hn=k.op_hn
    AND a.op_vt_date=k.op_vt_date
    AND a.op_vt_no=k.op_vt_no
    AND a.op_asgn_date=k.op_asgn_date
    AND a.op_asgn_no=k.op_asgn_no)
LEFT JOIN
    PBM_DEPART g ON (a.pb_cmp_cd=g.pb_dep_cmp_cd
      AND k.pb_dep_cd=g.pb_dep_cd)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
LEFT JOIN
    FNM_PAY g ON(a.fn_pay_cd=g.fn_pay_cd)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN=''
    AND a.PB_CMP_CD=icompany
    AND a.FN_DOC_DATE between iBeginOrdStartDate and iEndOrdStartDate
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    e.pb_natl_cd,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    g.fn_pay_des,
    a.OP_VT_NO,
    a.OP_ASGN_NO,
    a.OP_VT_DATE,
    c.op_hn;
end
    
    
union all
-- IPD OFF WARD
SELECT
    a.PB_CMP_CD as company,
    a.FN_DOC_DATE AS OrdStartDate,
    a.IP_AN as PAADM_DR,
    a.IP_AN||CONVERTYYYYMMDD(u.op_vt_date) as EN_Date,
    'OFF WARD' as Status,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    'Inpatient' AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    case e.pb_natl_cd
    when '094'
         then 'Thailand'
    else
        'Foreigner'
    end as CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    (case when ((k.name1='') or (k.name1 is null)) then j.fn_pay_des else k.name1 end) AS PayorofficeDesc,
    j.fn_pay_des AS OfficeCateDesc,
    c.op_sex AS SexDesc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
LEFT JOIN
    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
    AND h.ip_an=a.ip_an)
LEFT JOIN
    opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
    AND a.op_hn=j.op_hn
    AND a.op_vt_date=j.op_vt_date
    AND a.op_vt_no=j.op_vt_no)
LEFT JOIN
    opt_assign u ON (h.ip_cmp_cd=u.pb_cmp_cd
    AND h.op_hn=u.op_hn
    AND h.op_vt_date=u.op_vt_date
    AND h.op_vt_no=u.op_vt_no
    AND h.op_asgn_no=u.op_asgn_no)
LEFT JOIN
    PBM_DEPART g ON (u.pb_cmp_cd=g.pb_dep_cmp_cd
    AND u.pb_dep_cd=g.pb_dep_cd)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
LEFT JOIN
    FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN<>''
    and h.show_sts='N'
    --AND a.PB_CMP_CD='1'
    --AND a.FN_DOC_DATE='2015-01-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    e.pb_natl_cd,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    u.op_vt_date,
    j.fn_pay_des
union all
-- IPD ON WARD
select company, OrdStartDate, PAADM_DR, EN_Date,
Status, NetAmt, DiscountAmt, AdmissionType, NationDesc,
NationGroup, CustomerType, Processing_Department, Patient_Status,
AgeRange, ProvinceDesc, PayorofficeDesc, OfficeCateDesc, SexDesc from table(F_FIN_1())



drop function F_FIN_OFFWARD;
-- IPD OFF WARD
create function F_FIN_OFFWARD(icompany varchar(20), iBeginOrdStartDate date, iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
  return SELECT
    a.PB_CMP_CD as company,
    a.FN_DOC_DATE AS OrdStartDate,
    a.IP_AN as PAADM_DR,
    a.IP_AN||CONVERTYYYYMMDD(u.op_vt_date) as EN_Date,
    'OFF WARD' as Status,
    sum(b.fn_paid_amt) AS NetAmt,
    sum(b.fn_disc_amt) AS DiscountAmt,
    'Inpatient' AS AdmissionType,
    e.pb_natl_des AS NationDesc,
    e.pb_natl_des AS NationGroup,
    case e.pb_natl_cd
    when '094'
         then 'Thailand'
    else
        'Foreigner'
    end as CustomerType,
    g.pb_dep_des AS Processing_Department,
    (
    CASE j.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    (case when ((k.name1='') or (k.name1 is null)) then j.fn_pay_des else k.name1 end) AS PayorofficeDesc,
    j.fn_pay_des AS OfficeCateDesc,
    c.op_sex AS SexDesc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=a.fn_doc_date
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    opm_pt c ON(a.OP_HN=c.op_hn)
LEFT JOIN
    OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_ctry_cd='99'
    AND f.pb_prov_cd=c.pb_prov_cd)
LEFT JOIN
    ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
    AND h.ip_an=a.ip_an)
LEFT JOIN
    opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
    AND a.op_hn=j.op_hn
    AND a.op_vt_date=j.op_vt_date
    AND a.op_vt_no=j.op_vt_no)
LEFT JOIN
    opt_assign u ON (h.ip_cmp_cd=u.pb_cmp_cd
    AND h.op_hn=u.op_hn
    AND h.op_vt_date=u.op_vt_date
    AND h.op_vt_no=u.op_vt_no
    AND h.op_asgn_no=u.op_asgn_no)
LEFT JOIN
    PBM_DEPART g ON (u.pb_cmp_cd=g.pb_dep_cmp_cd
    AND u.pb_dep_cd=g.pb_dep_cd)
LEFT JOIN
    BCAR k ON(a.ar_cd=k.code)
LEFT JOIN
    FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN<>''
    and h.show_sts='N'
    AND a.PB_CMP_CD=icompany
    AND a.FN_DOC_DATE between iBeginOrdStartDate and iEndOrdStartDate
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.FN_DOC_DATE,
    a.idx_hno,
    a.IP_AN,
    e.pb_natl_des,
    c.OP_THAI_STS,
    g.pb_dep_des,
    j.OP_NEW_STS,
    c.op_birth,
    f.pb_prov_des,
    c.op_sex,
    k.name1,
    a.PB_CMP_CD,
    e.pb_natl_cd,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    u.op_vt_date,
    j.fn_pay_des;
end

select * from syscat.functions where funcschema='DB2ADMIN';

create view vv_fin_1
as select company, OrdStartDate, PAADM_DR, EN_Date,
Status, NetAmt, DiscountAmt, AdmissionType, NationDesc,
NationGroup, CustomerType, Processing_Department, Patient_Status,
AgeRange, ProvinceDesc, PayorofficeDesc, OfficeCateDesc, SexDesc from table(F_FIN_1(icompany, iEndOrdStartDate));

select * from syscat.functions where funcname='F_FIN_ONWARD';

create function F_FIN_ONWARD(icompany varchar(20), iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
  declare EndOrdStartDate date;
  set EndOrdStartDate = iEndOrdStartDate - 1 days;
  return (SELECT
        a.ip_CMP_CD as company,
        a.OP_VT_DATE AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'ON WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='Y'
        AND a.ip_CMP_CD = icompany
        AND a.OP_VT_DATE <= EndOrdStartDate
    GROUP BY
        a.ip_CMP_CD,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS);
end

drop function F_FIN_ONWARD;

create function F_FIN_ONWARD(icompany varchar(20), iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
  declare EndOrdStartDate date;
  set EndOrdStartDate = iEndOrdStartDate - 1 days;
  return (
  SELECT
        a.ip_CMP_CD as company,
        b.FN_TRN_DATE AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'ON WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='Y'
        AND a.ip_CMP_CD = '1'
        AND b.FN_TRN_DATE between a.OP_VT_DATE and EndOrdStartDate
        --and a.IP_AN in ('00000559', '00000659', '00000759', '00000859', '00000959')
        --AND a.OP_VT_DATE <= EndOrdStartDate
    GROUP BY
        a.ip_CMP_CD,
        b.FN_TRN_DATE,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS
        );
end

select * from fnt_ip_keep where pb_cmp_cd='1' and IP_AN= '00000559' and FN_TRN_DATE between '2016-01-01' and '2016-01-04';

select * from ipt_visit where ip_cmp_cd ='1' and ip_an like '%59';   00000859

select * from fnt_ip_keep

select * from V_FIN_1 where company='1' and OrdStartDate='2015-05-01'

drop view V_REG_3;

CREATE view V_REG_3
    (
        Company,
        VisitDate,
        HNDate,
        PAADM_RowID,
        Admission_Type,
        Admission_SupType,
        NationDesc,
        NationGroup,
        CustomerType,
        Patient_Status,
        AgeRange,
        ProvinceDesc,
        SexDesc
    ) AS
SELECT
    a.PB_CMP_CD AS Company,
    a.op_vt_date AS VisitDate,
    c.op_hn_local AS HNDate,
    --FindAN(a.PB_CMP_CD, a.op_hn, a.op_vt_date) AS PAADM_RowID,
    'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(h.OP_ASGN_NO))), 4, '0') as PAADM_RowID,
    'Non Health' AS Admission_Type,
    'OPD' AS Admission_SupType,
    d.pb_natl_des AS NationDesc,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS NationGroup,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS CustomerType,
    (
    CASE a.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- b.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    b.op_sex AS SexDesc
FROM OPT_VISIT a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    OPM_PT_LOCAL c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_HN=c.op_hn)
LEFT JOIN
    PBM_NATL d ON(b.PB_NATL_CD=d.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_prov_cd=b.pb_prov_cd)
LEFT JOIN
    opt_assign h ON (a.pb_cmp_cd=h.pb_cmp_cd
    AND a.op_hn=h.op_hn
    AND a.op_vt_date=h.op_vt_date
    AND a.op_vt_no=h.op_vt_no)
where
  h.op_asgn_sts<>'CANCEL' --and a.PB_CMP_CD='1' and a.op_vt_date='2015-05-01'
union all
SELECT
    aa.ip_CMP_CD AS Company,
    aa.op_vt_date AS VisitDate,
    c.op_hn_local AS HNDate,
     aa.IP_AN,
    'Non Health' AS Admission_Type,
    'IPD' AS Admission_SupType,
    d.pb_natl_des AS NationDesc,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS NationGroup,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS CustomerType,
    (
    CASE a.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- b.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    b.op_sex AS SexDesc
from ipt_visit aa
left join
    OPT_VISIT a on(aa.IP_CMP_CD=a.pb_cmp_cd and aa.OP_HN=a.op_hn and aa.OP_VT_DATE=a.op_vt_date
    and aa.OP_VT_NO=a.op_vt_no)
LEFT JOIN
    opm_pt b ON(aa.OP_HN=b.op_hn)
LEFT JOIN
    OPM_PT_LOCAL c ON(aa.ip_CMP_CD=c.pb_cmp_cd
    AND aa.OP_HN=c.op_hn)
LEFT JOIN
    PBM_NATL d ON(b.PB_NATL_CD=d.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_prov_cd=b.pb_prov_cd)
LEFT JOIN
    opt_assign h ON (aa.ip_cmp_cd=h.pb_cmp_cd
    AND aa.op_hn=h.op_hn
    AND aa.op_vt_date=h.op_vt_date
    AND aa.op_vt_no=h.op_vt_no)
--where
--  aa.ip_CMP_CD='1' and aa.op_vt_date='2015-05-01'



select * from opt_assign

select * from ipt_visit where ip_cmp_Cd='1' and IP_ADM_DATE='2015-05-01'


select * from FNT_RECEPT_head where pb_cmp_cd='1' and op_hn='00655950' and op_vt_date='2015-05-01';


select * from fnt_ip_keep


select * from FNT_RECEPT_DETAIL where pb_cmp_cd='1' and fn_doc_no='01527758' and fn_doc_type='002';
02340158

select * from FNM_PAY

select * from PBM_DEPART

select * from OPT_ASSIGN

select * from FNT_RECEPT_HEAD a WHERE a.fn_pay_sts<>'CANCEL'
    AND a.IP_AN=''
    AND a.PB_CMP_CD='1'
    AND a.FN_DOC_DATE='2015-05-01'
    AND a.FN_DOC_TYPE in ('001', '002', '003')
    
    
select * from syscat.functions where funcname='F_FIN1';


select * from syscat.functions where funcname='F_FIN1';

create function DB2ADMIN.F_FIN1(icompany varchar(20), iBeginOrdStartDate date, iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
   declare EndOrdStartDate date;
   set EndOrdStartDate = iEndOrdStartDate-1 days;
   return (SELECT
        --c.op_hn,
        a.PB_CMP_CD AS company,
        a.FN_DOC_DATE AS OrdStartDate,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0') as PAADM_DR,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0')||CONVERTYYYYMMDD(a.OP_VT_DATE) EN_Date,
        'OPD' as Status,
        sum(b.fn_paid_amt) AS NetAmt,
        sum(b.fn_disc_amt) AS DiscountAmt,
        'Outpatient' as AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
          then 'Thailand'
        else
          'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE j.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        (case when ((k.name1='') or (k.name1 is null)) then g.fn_pay_des else k.name1 end) AS PayorofficeDesc,
        g.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM FNT_RECEPT_HEAD a
    LEFT JOIN
        FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
        AND a.FN_DOC_NO=b.FN_DOC_NO
        AND a.FN_DOC_DATE=a.fn_doc_date
        AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
        AND a.op_hn=j.op_hn
        AND a.op_vt_date=j.op_vt_date
        AND a.op_vt_no=j.op_vt_no)
    LEFT JOIN
        OPT_ASSIGN k ON (a.pb_cmp_cd=k.pb_cmp_cd
        AND a.op_hn=k.op_hn
        AND a.op_vt_date=k.op_vt_date
        AND a.op_vt_no=k.op_vt_no
        AND a.op_asgn_date=k.op_asgn_date
        AND a.op_asgn_no=k.op_asgn_no)
    LEFT JOIN
        PBM_DEPART g ON (a.pb_cmp_cd=g.pb_dep_cmp_cd
          AND k.pb_dep_cd=g.pb_dep_cd)
    LEFT JOIN
        BCAR k ON(a.ar_cd=k.code)
    LEFT JOIN
        FNM_PAY g ON(a.fn_pay_cd=g.fn_pay_cd)
    WHERE a.fn_pay_sts<>'CANCEL'
        AND a.IP_AN=''
        AND a.PB_CMP_CD=icompany
        AND a.FN_DOC_DATE between iBeginOrdStartDate and iEndOrdStartDate
        AND a.FN_DOC_TYPE in ('001', '002', '003')
    GROUP BY a.FN_DOC_DATE,
        a.idx_hno,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        j.OP_NEW_STS,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        k.name1,
        a.PB_CMP_CD,
        e.pb_natl_cd,
        a.FN_DOC_TYPE,
        a.FN_DOC_NO,
        g.fn_pay_des,
        a.OP_VT_NO,
        a.OP_ASGN_NO,
        a.OP_VT_DATE,
        c.op_hn
    union all
        SELECT
        a.PB_CMP_CD as company,
        a.FN_DOC_DATE AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(u.op_vt_date) as EN_Date,
        'OFF WARD' as Status,
        sum(b.fn_paid_amt) AS NetAmt,
        sum(b.fn_disc_amt) AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE j.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        (case when ((k.name1='') or (k.name1 is null)) then j.fn_pay_des else k.name1 end) AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM FNT_RECEPT_HEAD a
    LEFT JOIN
        FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
        AND a.FN_DOC_NO=b.FN_DOC_NO
        AND a.FN_DOC_DATE=a.fn_doc_date
        AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        ipt_visit h ON (h.ip_cmp_cd=a.pb_cmp_cd
        AND h.ip_an=a.ip_an)
    LEFT JOIN
        opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
        AND a.op_hn=j.op_hn
        AND a.op_vt_date=j.op_vt_date
        AND a.op_vt_no=j.op_vt_no)
    LEFT JOIN
        opt_assign u ON (h.ip_cmp_cd=u.pb_cmp_cd
        AND h.op_hn=u.op_hn
        AND h.op_vt_date=u.op_vt_date
        AND h.op_vt_no=u.op_vt_no
        AND h.op_asgn_no=u.op_asgn_no)
    LEFT JOIN
        PBM_DEPART g ON (u.pb_cmp_cd=g.pb_dep_cmp_cd
        AND u.pb_dep_cd=g.pb_dep_cd)
    LEFT JOIN
        BCAR k ON(a.ar_cd=k.code)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    WHERE a.fn_pay_sts<>'CANCEL'
        AND a.IP_AN<>''
        and h.show_sts='N'
        AND a.PB_CMP_CD=icompany
        AND a.FN_DOC_DATE between iBeginOrdStartDate and iEndOrdStartDate
        AND a.FN_DOC_TYPE in ('001', '002', '003')
    GROUP BY a.FN_DOC_DATE,
        a.idx_hno,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        j.OP_NEW_STS,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        k.name1,
        a.PB_CMP_CD,
        e.pb_natl_cd,
        a.FN_DOC_TYPE,
        a.FN_DOC_NO,
        u.op_vt_date,
        j.fn_pay_des
    union all
    SELECT
        a.ip_CMP_CD as company,
        a.OP_VT_DATE AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'ON WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='Y'
        AND a.ip_CMP_CD = icompany
        AND a.OP_VT_DATE <= EndOrdStartDate
    GROUP BY
        a.ip_CMP_CD,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS);
end

drop function F_FIN1;

F_FIN1

---- NEW  F_FIN1

create function DB2ADMIN.F_FIN1(icompany varchar(20), iBeginOrdStartDate date, iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
   declare EndOrdStartDate date;
   --set EndOrdStartDate = iEndOrdStartDate-1 days;
   return (SELECT
        --c.op_hn,
        a.PB_CMP_CD AS company,
        a.FN_DOC_DATE AS OrdStartDate,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0') as PAADM_DR,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0')||CONVERTYYYYMMDD(a.OP_VT_DATE) EN_Date,
        'OPD' as Status,
        sum(b.fn_paid_amt) AS NetAmt,
        sum(b.fn_disc_amt) AS DiscountAmt,
        'Outpatient' as AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
          then 'Thailand'
        else
          'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE j.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        (case when ((k.name1='') or (k.name1 is null)) then g.fn_pay_des else k.name1 end) AS PayorofficeDesc,
        g.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM FNT_RECEPT_HEAD a
    LEFT JOIN
        FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
        AND a.FN_DOC_NO=b.FN_DOC_NO
        AND a.FN_DOC_DATE=a.fn_doc_date
        AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
        AND a.op_hn=j.op_hn
        AND a.op_vt_date=j.op_vt_date
        AND a.op_vt_no=j.op_vt_no)
    LEFT JOIN
        OPT_ASSIGN k ON (a.pb_cmp_cd=k.pb_cmp_cd
        AND a.op_hn=k.op_hn
        AND a.op_vt_date=k.op_vt_date
        AND a.op_vt_no=k.op_vt_no
        AND a.op_asgn_date=k.op_asgn_date
        AND a.op_asgn_no=k.op_asgn_no)
    LEFT JOIN
        PBM_DEPART g ON (a.pb_cmp_cd=g.pb_dep_cmp_cd
          AND k.pb_dep_cd=g.pb_dep_cd)
    LEFT JOIN
        BCAR k ON(a.ar_cd=k.code)
    LEFT JOIN
        FNM_PAY g ON(a.fn_pay_cd=g.fn_pay_cd)
    WHERE a.fn_pay_sts<>'CANCEL'
        AND a.IP_AN=''
        AND a.PB_CMP_CD=icompany
        AND a.FN_DOC_DATE between iBeginOrdStartDate and iEndOrdStartDate
        AND a.FN_DOC_TYPE in ('001', '002', '003')
    GROUP BY a.FN_DOC_DATE,
        a.idx_hno,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        j.OP_NEW_STS,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        k.name1,
        a.PB_CMP_CD,
        e.pb_natl_cd,
        a.FN_DOC_TYPE,
        a.FN_DOC_NO,
        g.fn_pay_des,
        a.OP_VT_NO,
        a.OP_ASGN_NO,
        a.OP_VT_DATE,
        c.op_hn
    union all
    SELECT
        a.ip_CMP_CD as company,
        b.fn_trn_date AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'ON WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='Y'
        AND a.ip_CMP_CD = icompany
        AND b.fn_trn_date between iBeginOrdStartDate and iEndOrdStartDate
        --AND a.ip_CMP_CD = '1'
        --AND date(b.fn_trn_date) between '2016-01-01' and '2016-05-05'
    GROUP BY
        a.ip_CMP_CD,
        b.fn_trn_date,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS
    union all
    SELECT
        a.ip_CMP_CD as company,
        b.fn_trn_date AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'OFF WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='N'
        AND a.ip_CMP_CD = icompany
        AND b.fn_trn_date between iBeginOrdStartDate and iEndOrdStartDate
    GROUP BY
        a.ip_CMP_CD,
        b.fn_trn_date,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS);
end


select * from fnt_ip_keep

select * from ipt_visit where ip_cmp_cd='16' and ip_an='2014000026';

update ipt_visit set show_sts='Y' where ip_cmp_cd='16' and ip_an='2014000026';

create index IDX_FNT_IP_KEEP3 on fnt_ip_keep(Pb_CMP_CD, fn_TRN_DATE);

select * from table(F_FIN1('1', current date - 60 days, current date-60 days));

select * from syscat.views where viewname='V_REG_OLD_NEW'

CREATE view v_reg_old_new
    (
        pb_cmp_cd,
        op_hn_local,
        op_opd_card_date,
        pb_opd_card_datetime,
        op_card_date,
        op_new_sts,
        fn_pay_des,
        ptname
    ) AS
SELECT
    a.pb_cmp_cd,
    CONVERTHN(d.op_hn_local) AS op_hn_local,
    d.OP_VT_DATE AS pb_opd_card_date,
    CHAR(Date(a.op_opd_card_date), local)||' '||char(time(a.op_opd_card_time), local) AS pb_opd_card_datetime,
    CHAR(Date(a.op_card_date), local) AS op_card_date,
    (
    CASE
        WHEN d.OP_NEW_STS='N'
        THEN 'NEW'
        ELSE 'OLD'
    END
    ) AS op_new_sts,
    c.fn_pay_des,
    (b.pb_pfx_des||b.op_name||' '||b.op_sname) AS ptname
FROM opt_visit d
LEFT JOIN
    opm_pt_local a ON(a.pb_cmp_cd=d.pb_cmp_cd
    AND a.op_hn=d.op_hn)
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.pb_right_cd)
    
    
select * from opm_type;

select * from DocumentTopic;

select * from opt_document_media;

select * from opm_document_security;

select * from syscat.functions where funcname='V_ADMISSIONPROFILE';

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2016000882'

select * from syscat.columns where tabname='DOCUMENTINFO';

select * from syscat.columns where tabname='DOCUMENTTOPIC';

SELECT  * from SCM_USER_DETAIL

SELECT
    a.pb_cmp_cd AS "CompanyCode",
    a.pb_user AS "UserName",
    a.em_cd AS "EmployeeCode",
    b.PB_USER_PWD AS "Password",
    b.PB_USER_TYPE AS "UserType",
    c.PB_DEP_CD AS "UserDepartmentCode"
FROM SCM_USER_DETAIL a
LEFT JOIN
    SCM_USER b ON(a.PB_USER=b.PB_USER)
LEFT JOIN
    EMM_EMPLOYEE c ON(c.EM_CD=a.EM_CD
    AND c.EM_CMP_CD=a.EM_CMP_CD)
WHERE a.pb_cmp_cd='1'
    AND a.pb_user='khs'
    AND b.PB_USER_PWD='puffypuffy'
    AND a.PB_SCAN_STS='1'
    
select * from opm_typestatus


select * from table(f_summerry_ipd_ar_code('1', date('2016-01-01'), date('2016-01-10'))) as a order by a.ar_code;

select * from syscat.functions where funcname='F_SUMMERRY_IPD_AR_CODE'

CREATE function F_SUMMERRY_IPD_AR_CODE
    (
        ipb_cmp_cd varchar(20),
        istart_date date,
        iend_date date
    )
    returns table
    (
        ar_code varchar(20),
        description varchar(200),
        paid double,
        disc double,
        total double
    )
    return
SELECT
    BCCHARTOFACCOUNT.CODE,
    BCCHARTOFACCOUNT.NAME1,
    sum(F_IPD_PAID(ipb_cmp_cd, fnm_code.FN_CD, istart_date, iend_date))+sum(f_ipd_disc(ipb_cmp_cd, fnm_code.FN_CD, istart_date, iend_date)) AS paid,
    sum(F_IPD_DISC(ipb_cmp_cd, fnm_code.FN_CD, istart_date, iend_date)) AS disc,
    (sum(F_IPD_PAID(ipb_cmp_cd, fnm_code.FN_CD, istart_date, iend_date))) AS total
FROM fnm_code
LEFT JOIN
    BCCHARTOFACCOUNT ON(fnm_code.ACC_CODE_IPD=BCCHARTOFACCOUNT.code)
WHERE f_ipd_paid(ipb_cmp_cd, fnm_code.FN_CD, istart_date, iend_date)>0
GROUP BY BCCHARTOFACCOUNT.CODE,
    BCCHARTOFACCOUNT.NAME1


select * from BCCHARTOFACCOUNT

select * from syscat.views where viewname='V_OBSOLETE1'

CREATE view v_Obsolete1
    (
        PB_CMP_CD,
        OP_HN,
        OP_HN_LOCAL,
        OP_OPD_CARD_DATE,
        ob,
        pt_name,
        fn_pay_cd
    ) AS
SELECT
    a.PB_CMP_CD,
    a.OP_HN,
    a.OP_HN_LOCAL,
    a.OP_OPD_CARD_DATE,
    timestampdiff(256,char(current timestamp- TIMESTAMP(rtrim(ltrim(char(year(a.OP_OPD_CARD_DATE))))|| '-'||rtrim(ltrim(char(month(a.OP_OPD_CARD_DATE))))|| '-'||rtrim(ltrim(char(day(a.OP_OPD_CARD_DATE))))||' 00:00:00'))) AS ob,
    (b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname) AS pt_name,
    c.fn_pay_cd2
FROM opm_pt_local a
LEFT JOIN
    opm_pt b ON(b.OP_HN=a.op_hn)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=b.fn_pay_cd)
WHERE a.OP_CARD_STS<>'CANCEL'

select * from opm_pt_local where OP_CARD_STS='CANCEL';

select * from syscat.views where viewname='V_ADMIT'

-- ตัวใหม่ 2017-02-06
---------------------------------------------------------------------------------------------

create function fn_los
    (
        ipb_cmp_cd varchar(20),
        iip_an varchar(20),
        iadm_date date,
        idischr_date date
    )
    returns double
begin ATOMIC
     return (select
        (CASE
            when(idischr_date - iadm_date) = 0
            THEN 1
            when idischr_date Is Null
            then (
            case
                when timestampdiff(16, char(current date-iadm_date))=0
                then 1
                else timestampdiff(16, char(current date-iadm_date))
            end)
            ELSE timestampdiff(16, char(idischr_date-iadm_date))
            end)
        from ipt_visit
        where ip_cmp_cd=ipb_cmp_cd
            and ip_an= iip_an);
end


create function GetUserDR(iem_cmp_cd varchar(20), iem_cd varchar(20))
returns varchar(255)
begin ATOMIC
      return (select pb_pfx_des||' '||em_name||'  '||em_sname from emm_employee where em_cmp_cd=iem_cmp_cd and em_cd=iem_cd);
end


--select * from syscat.views where viewname='V_ICD10_DIAGNOSIS'

--drop view v_icd10_diagnosis;

CREATE view v_icd10_diagnosis AS
SELECT
    a.PB_CMP_CD,
    e.ip_dischr_date,
    b.op_hn_local AS HN,
    e.ip_an AS AN, --e.ip_adm_date+e.ip_adm_time, e.ip_dischr_date+e.ip_dischr_time,
    CASE
        WHEN a.ICD10_TYPE=1
        THEN 'Main'
        ELSE 'Comorbidity'
    END AS main,
    a.ICD10_DIAG_CD,
    f.pb_icd10_des,
    g.icd10_dr_cd,
    F_DRDES(a.PB_CMP_CD, g.icd10_dr_cd) AS dr_des,
    fn_los(e.IP_CMP_CD, e.IP_AN, e.ip_adm_date, e.ip_dischr_date) as LOS
     --a. as main_surgoen_code,
    --h.pb_pfx_des||' '||h.em_name||'  '||h.em_sname as main_surgeon,
    --timestampdiff(256, char(current timestamp - c.op_birth)) as ages, c.op_sex as Sex,
    --case when c.op_thai_sts='THAI' then '???' else '????????' end as NationDesc
    --g.pb_natl_des as NationGroup, 'Thailand' as Customertype
FROM PBT_IPD_ICD10d a
LEFT JOIN
    IPT_VISIT e ON (a.PB_CMP_CD=e.IP_CMP_CD
    AND a.IP_AN=e.ip_an)
LEFT JOIN
    opm_pt_local b ON (a.PB_CMP_CD=b.pb_cmp_cd
    AND e.op_hn=b.op_hn) --left join ORT_HEAD d on (a.PB_CMP_CD=d.PB_CMP_CD and a.IP_AN=d.ip_an)
LEFT JOIN
    opm_pt c ON(e.OP_HN=c.op_hn)
LEFT JOIN
    PBM_ICD10 f ON (f.pb_icd10_cd=a.icd10_diag_cd)
LEFT JOIN
    PBT_IPD_ICD10h g ON (g.pb_cmp_cd=a.pb_cmp_cd
    AND g.ip_an=a.ip_an) --left join PBM_DEPART g on (d.pb_dep_cmp_cd=g.pb_dep_cd)
    --left join EMM_EMPLOYEE h on(h.em_cmp_cd=a.pb_cmp_cd and h.em_cd=a.icd9_dr_cd)
    --left join PBM_NATL g on(g.pb_natl_cd=c.pb_natl_cd)
    
--select * from syscat.views where viewname='V_ICD9_OR'

--select * from ipt_visit

--select * from syscat.functions where funcschema='DB2ADMIN'
--drop view v_icd9_or;

CREATE view v_icd9_or AS
SELECT
    a.PB_CMP_CD,
    e.ip_dischr_date,
    b.op_hn_local AS HN,
    e.ip_an AS AN,
    a.icd9_date AS ProcedureDate,
    a.ICD9_DIAG_CD AS Icd9Code,
    f.pb_icd9_des AS Icd9desc,
    g.pb_dep_des AS RequestLocation,
    d.or_type_sts AS Major_minor,
    a.icd9_dr_cd AS main_surgoen_code,
    h.pb_pfx_des||' '||h.em_name||'  '||h.em_sname AS main_surgeon,
    timestampdiff(256, char(current timestamp - c.op_birth)) AS ages,
    c.op_sex AS Sex,
    CASE
        WHEN c.op_thai_sts='THAI'
        THEN 'ไทย'
        ELSE 'ต่างชาติ'
    END AS NationDesc,
    i.pb_natl_des AS NationGroup,
    'Thailand' AS Customertype,
    fn_los(e.IP_CMP_CD, e.IP_AN, e.ip_adm_date, e.ip_dischr_date) as LOS
FROM PBT_IPD_ICD9 a
LEFT JOIN
    IPT_VISIT e ON (a.PB_CMP_CD=e.IP_CMP_CD
    AND a.IP_AN=e.ip_an)
LEFT JOIN
    opm_pt_local b ON (a.PB_CMP_CD=b.pb_cmp_cd
    AND e.op_hn=b.op_hn)
LEFT JOIN
    ORT_HEAD d ON (a.PB_CMP_CD=d.PB_CMP_CD
    AND a.IP_AN=d.ip_an)
LEFT JOIN
    opm_pt c ON(e.OP_HN=c.op_hn)
LEFT JOIN
    PBM_ICD9 f ON (f.pb_icd9_cd=a.icd9_diag_cd)
LEFT JOIN
    PBM_DEPART g ON (d.pb_dep_cmp_cd=g.pb_dep_cd)
LEFT JOIN
    EMM_EMPLOYEE h ON(h.em_cmp_cd=a.pb_cmp_cd
    AND h.em_cd=a.icd9_dr_cd)
LEFT JOIN
    PBM_NATL i ON(i.pb_natl_cd=c.pb_natl_cd)



CREATE view v_icd10_diagnosis1 AS
SELECT
    a.PB_CMP_CD,
    e.ip_dischr_date,
    b.op_hn_local AS HN,
    e.ip_an AS AN, --e.ip_adm_date+e.ip_adm_time, e.ip_dischr_date+e.ip_dischr_time,
    CASE
        WHEN a.ICD10_TYPE=1
        THEN 'Main'
        ELSE 'Comorbidity'
    END AS main,
    a.ICD10_DIAG_CD,
    f.pb_icd10_des,
    g.icd10_dr_cd,
    F_DRDES(a.PB_CMP_CD, g.icd10_dr_cd) AS dr_des,
    fn_los(e.IP_CMP_CD, e.IP_AN, e.ip_adm_date, e.ip_dischr_date) as LOS
     --a. as main_surgoen_code,
    --h.pb_pfx_des||' '||h.em_name||'  '||h.em_sname as main_surgeon,
    --timestampdiff(256, char(current timestamp - c.op_birth)) as ages, c.op_sex as Sex,
    --case when c.op_thai_sts='THAI' then '???' else '????????' end as NationDesc
    --g.pb_natl_des as NationGroup, 'Thailand' as Customertype
FROM PBT_IPD_ICD10d a
LEFT JOIN
    IPT_VISIT e ON (a.PB_CMP_CD=e.IP_CMP_CD
    AND a.IP_AN=e.ip_an)
LEFT JOIN
    opm_pt_local b ON (a.PB_CMP_CD=b.pb_cmp_cd
    AND e.op_hn=b.op_hn) --left join ORT_HEAD d on (a.PB_CMP_CD=d.PB_CMP_CD and a.IP_AN=d.ip_an)
LEFT JOIN
    opm_pt c ON(e.OP_HN=c.op_hn)
LEFT JOIN
    PBM_ICD10 f ON (f.pb_icd10_cd=a.icd10_diag_cd)
LEFT JOIN
    PBT_IPD_ICD10h g ON (g.pb_cmp_cd=a.pb_cmp_cd
    AND g.ip_an=a.ip_an) --left join PBM_DEPART g on (d.pb_dep_cmp_cd=g.pb_dep_cd)


select * from ipt_visit



select * from syscat.functions where funcschema='DB2ADMIN' and funcname like 'GET%'


select * from SYSCAT.PROCEDURES where procschema='DB2ADMIN'

select * from PBM_DEPART

select * from EMM_EMPLOYEE where pb_dep_cd='101'

select * from opm_pt where op_hn='00018260'


select * from syscat.tables where tabname='OPM_PT'


select * from syscat.triggers


CREATE TRIGGER DB2ADMIN.TRG_PT_UPDATE AFTER UPDATE  ON DB2ADMIN.OPM_PT  REFERENCING  OLD AS OLDROW  NEW AS NEWROW  FOR EACH ROW  MODE DB2SQL
WHEN ((NEWROW.OP_NAME<>OLDROW.OP_NAME) or (NEWROW.OP_SNAME<>OLDROW.OP_SNAME))
BEGIN ATOMIC
  insert into opm_pt_update (OP_HN, OP_NAME, OP_SNAME, PB_USER_CREATE)values(OLDROW.OP_HN, OLDROW.OP_NAME, OLDROW.OP_SNAME, OLDROW.PB_USER_NOW);
  --SIGNAL SQLSTATE '12345' SET MESSAGE_TEXT = 'Update opm_pt_update';
END

drop trigger TRG_PT_UPDATE;

select * from opm_pt_update where op_hn='00018260';

select op_birth from OPM_PT

alter table opm_pt_update add op_birth_date date default null;

alter table opm_pt_update add op_birth_date_new date default null;



select * from v_patient_health_me where pb_cmp_cd='1' and op_hn_local='2017000001' and op_vt_date='2017-01-01'


CREATE TRIGGER DB2ADMIN.TRG_PT_UPDATE AFTER UPDATE  ON DB2ADMIN.OPM_PT  REFERENCING  OLD AS OLDROW  NEW AS NEWROW  FOR EACH ROW  MODE DB2SQL
WHEN ((NEWROW.OP_NAME<>OLDROW.OP_NAME) or (NEWROW.OP_SNAME<>OLDROW.OP_SNAME))
BEGIN ATOMIC
  if NEWROW.op_birth is null then
    insert into opm_pt_update (OP_HN, OP_NAME, OP_SNAME, PB_USER_CREATE)values(OLDROW.OP_HN, OLDROW.OP_NAME, OLDROW.OP_SNAME, OLDROW.PB_USER_NOW);
  else
    insert into opm_pt_update (OP_HN, OP_NAME, OP_SNAME, PB_USER_CREATE, op_birth_date, op_birth_date_new)
      values(OLDROW.OP_HN, OLDROW.OP_NAME, OLDROW.OP_SNAME, NEWROW.PB_USER_NOW, Date(OLDROW.op_birth), date(NEWROW.op_birth));
  end if;
  --SIGNAL SQLSTATE '12345' SET MESSAGE_TEXT = 'Update opm_pt_update';
END


select * from syscat.triggers where TRIGNAME='INSERT_OPT_VISIT'


select * from fnm_pay

select * from SCM_USER_DETAIL

select * from EMM_EMPLOYEE where em_name='ชนะ'

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2017002457'

update ipt_visit set show_sts='Y' where ip_cmp_cd='1' and ip_an='2017002457'

select * from opt_visit where pb_cmp_cd='1' and op_hn='2015108482' and op_vt_date='2017-03-20'

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2015108482' and op_vt_date='2017-03-20'

update opt_visit set op_vt_sts='' where pb_cmp_cd='1' and op_hn='2015108482' and op_vt_date='2017-03-20'

update OPT_ASSIGN set op_asgn_fn_sts='', ad_sts='' where pb_cmp_cd='1' and op_hn='2015108482' and op_vt_date='2017-03-20'

select * from LBT_HEAD where pb_cmp_cd='1' and op_hn='2016007835' and op_vt_date='2017-03-06'

select * from LBT_DETAIL where pb_cmp_cd='1' and lb_req_no='2017016257'

select * from LBT_RESULT where pb_cmp_cd='1' and lb_req_no='2017016257'

select lb_grp, lb_cd, lb_it_des, lb_res_std, lb_compare_des from LBT_RESULT where pb_cmp_cd='1' and lb_req_no='2017016257'


select * from LBM_CODE where lb_cd='PAT234-1'

select * from LBM_CODE where lb_cd like '%ST%'

select * from XRM_CODE where xr_cd like 'Digi-BCH PA'

select * from syscat.functions where funcname='F_FIN1'

create function DB2ADMIN.F_FIN1(icompany varchar(20), iBeginOrdStartDate date, iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
   declare EndOrdStartDate date;
   --set EndOrdStartDate = iEndOrdStartDate-1 days;
   return (SELECT
        --c.op_hn,
        a.PB_CMP_CD AS company,
        a.FN_DOC_DATE AS OrdStartDate,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0') as PAADM_DR,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0')||CONVERTYYYYMMDD(a.OP_VT_DATE) EN_Date,
        'OPD' as Status,
        sum(b.fn_paid_amt) AS NetAmt,
        sum(b.fn_disc_amt) AS DiscountAmt,
        'Outpatient' as AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
          then 'Thailand'
        else
          'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE j.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        (case when ((k.name1='') or (k.name1 is null)) then g.fn_pay_des else k.name1 end) AS PayorofficeDesc,
        g.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM FNT_RECEPT_HEAD a
    LEFT JOIN
        FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
        AND a.FN_DOC_NO=b.FN_DOC_NO
        AND a.FN_DOC_DATE=a.fn_doc_date
        AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
        AND a.op_hn=j.op_hn
        AND a.op_vt_date=j.op_vt_date
        AND a.op_vt_no=j.op_vt_no)
    LEFT JOIN
        OPT_ASSIGN k ON (a.pb_cmp_cd=k.pb_cmp_cd
        AND a.op_hn=k.op_hn
        AND a.op_vt_date=k.op_vt_date
        AND a.op_vt_no=k.op_vt_no
        AND a.op_asgn_date=k.op_asgn_date
        AND a.op_asgn_no=k.op_asgn_no)
    LEFT JOIN
        PBM_DEPART g ON (a.pb_cmp_cd=g.pb_dep_cmp_cd
          AND k.pb_dep_cd=g.pb_dep_cd)
    LEFT JOIN
        BCAR k ON(a.ar_cd=k.code)
    LEFT JOIN
        FNM_PAY g ON(a.fn_pay_cd=g.fn_pay_cd)
    WHERE a.fn_pay_sts<>'CANCEL'
        AND a.IP_AN=''
        AND a.PB_CMP_CD=icompany
        AND a.FN_DOC_DATE between iBeginOrdStartDate and iEndOrdStartDate
        AND a.FN_DOC_TYPE in ('001', '002', '003')
    GROUP BY a.FN_DOC_DATE,
        a.idx_hno,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        j.OP_NEW_STS,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        k.name1,
        a.PB_CMP_CD,
        e.pb_natl_cd,
        a.FN_DOC_TYPE,
        a.FN_DOC_NO,
        g.fn_pay_des,
        a.OP_VT_NO,
        a.OP_ASGN_NO,
        a.OP_VT_DATE,
        c.op_hn
    union all
    SELECT
        a.ip_CMP_CD as company,
        b.fn_trn_date AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'ON WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='Y'
        AND a.ip_CMP_CD = icompany
        AND b.fn_trn_date between iBeginOrdStartDate and iEndOrdStartDate
        --AND a.ip_CMP_CD = '1'
        --AND date(b.fn_trn_date) between '2016-01-01' and '2016-05-05'
    GROUP BY
        a.ip_CMP_CD,
        b.fn_trn_date,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS
    union all
    SELECT
        a.ip_CMP_CD as company,
        b.fn_trn_date AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'OFF WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='N'
        AND a.ip_CMP_CD = icompany
        AND b.fn_trn_date between iBeginOrdStartDate and iEndOrdStartDate
    GROUP BY
        a.ip_CMP_CD,
        b.fn_trn_date,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS);
end

select * from OPT_ASSIGN

select * from syscat.functions where funcname like 'GET%'

create function GetUserDR(iem_cmp_cd varchar(20), iem_cd varchar(20))
returns varchar(255)
begin ATOMIC
      return (select pb_pfx_des||' '||em_name||'  '||em_sname from emm_employee where em_cmp_cd=iem_cmp_cd and em_cd=iem_cd);
end

select * from ipt_visit

select * from FNT_RECEPT_HEAD


drop function DB2ADMIN.F_FIN1;

create function DB2ADMIN.F_FIN1(icompany varchar(20), iBeginOrdStartDate date, iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20),
incomming_date date, incomming_time time, dr_name varchar(255), dr_cd varchar(20))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
   declare EndOrdStartDate date;
   --set EndOrdStartDate = iEndOrdStartDate-1 days;
   return (SELECT
        --c.op_hn,
        a.PB_CMP_CD AS company,
        a.FN_DOC_DATE AS OrdStartDate,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0') as PAADM_DR,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0')||CONVERTYYYYMMDD(a.OP_VT_DATE) EN_Date,
        'OPD' as Status,
        sum(b.fn_paid_amt) AS NetAmt,
        sum(b.fn_disc_amt) AS DiscountAmt,
        'Outpatient' as AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
          then 'Thailand'
        else
          'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE j.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        (case when ((k.name1='') or (k.name1 is null)) then g.fn_pay_des else k.name1 end) AS PayorofficeDesc,
        g.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc,
        k.op_asgn_date as incomming_date,
        k.op_asgn_time as incomming_time,
        GETUSERDR(a.PB_CMP_CD, k.dr_cd) as dr_name,
        k.dr_cd
    FROM FNT_RECEPT_HEAD a
    LEFT JOIN
        FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
        AND a.FN_DOC_NO=b.FN_DOC_NO
        AND a.FN_DOC_DATE=a.fn_doc_date
        AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
        AND a.op_hn=j.op_hn
        AND a.op_vt_date=j.op_vt_date
        AND a.op_vt_no=j.op_vt_no)
    LEFT JOIN
        OPT_ASSIGN k ON (a.pb_cmp_cd=k.pb_cmp_cd
        AND a.op_hn=k.op_hn
        AND a.op_vt_date=k.op_vt_date
        AND a.op_vt_no=k.op_vt_no
        AND a.op_asgn_date=k.op_asgn_date
        AND a.op_asgn_no=k.op_asgn_no)
    LEFT JOIN
        PBM_DEPART g ON (a.pb_cmp_cd=g.pb_dep_cmp_cd
          AND k.pb_dep_cd=g.pb_dep_cd)
    LEFT JOIN
        BCAR k ON(a.ar_cd=k.code)
    LEFT JOIN
        FNM_PAY g ON(a.fn_pay_cd=g.fn_pay_cd)
    WHERE a.fn_pay_sts<>'CANCEL'
        AND a.IP_AN=''
        AND a.PB_CMP_CD=icompany
        AND a.FN_DOC_DATE between iBeginOrdStartDate and iEndOrdStartDate
        AND a.FN_DOC_TYPE in ('001', '002', '003')
    GROUP BY a.FN_DOC_DATE,
        a.idx_hno,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        j.OP_NEW_STS,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        k.name1,
        a.PB_CMP_CD,
        e.pb_natl_cd,
        a.FN_DOC_TYPE,
        a.FN_DOC_NO,
        g.fn_pay_des,
        a.OP_VT_NO,
        a.OP_ASGN_NO,
        a.OP_VT_DATE,
        c.op_hn,
        k.op_asgn_date,
        k.op_asgn_time,
        k.dr_cd
    union all
    SELECT
        a.ip_CMP_CD as company,
        b.fn_trn_date AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'ON WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc,
        a.ip_adm_date as incomming_date,
        a.ip_adm_time as incomming_time,
        GETUSERDR(a.ip_cmp_cd, a.ip_att_dr1) as dr_name,
        a.ip_att_dr1 as dr_cd
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='Y'
        AND a.ip_CMP_CD = icompany
        AND b.fn_trn_date between iBeginOrdStartDate and iEndOrdStartDate
        --AND a.ip_CMP_CD = '1'
        --AND date(b.fn_trn_date) between '2016-01-01' and '2016-05-05'
    GROUP BY
        a.ip_CMP_CD,
        b.fn_trn_date,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS,
        a.ip_adm_date,
        a.ip_adm_time,
        a.ip_att_dr1
    union all
    SELECT
        a.ip_CMP_CD as company,
        b.fn_trn_date AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'OFF WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc,
        a.ip_adm_date as incomming_date,
        a.ip_adm_time as incomming_time,
        GETUSERDR(a.ip_cmp_cd, a.ip_att_dr1) as dr_name,
        a.ip_att_dr1 as dr_cd
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='N'
        AND a.ip_CMP_CD = icompany
        AND b.fn_trn_date between iBeginOrdStartDate and iEndOrdStartDate
    GROUP BY
        a.ip_CMP_CD,
        b.fn_trn_date,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS,
        a.ip_adm_date,
        a.ip_adm_time,
        a.ip_att_dr1
        );
end

select * from opm_pt

select * from ipt_visit

select * from opt_visit

select a.IP_AN as AN, c.op_hn_local as HN, b.pb_pfx_des as PRENAME,
b.op_name as firatname, b.op_sname as lastname,
b.op_birth as dob, b.op_sex as sex, a.ip_adm_date as dateadm, a.IP_ADM_TIME as timeadm,
a.IP_DISCHR_DATE as datedsc, a.IP_DISCHR_TIME as timedsc, a.IP_DISCHR_TYPE_CD as discht,
d.
from IPT_VISIT a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opt_visit d on(a.pb_cmp_cd=d.pb_cmp_cd and a.OP_VT_DATE=d.op_vt_date and a.OP_VT_NO=d.op_vt_no)
where a.ip_cmp_cd='1' and a.ip_an='00978959'

select * from PBT_IPD_ICD10H




select * from EMM_EMPLOYEE where em_type='D'

select timestampdiff (256, char(
    timestamp(current timestamp)-
    timestamp(op_birth))) from opm_pt where op_hn='00000155'

select * from IPT_VISIT

select * from OPT_VISIT

select a.IP_AN as AN, c.op_hn_local as HN, b.pb_pfx_des as PRENAME, b.op_name as FIRSTNAME,
b.op_sname as LASTNAME, b.op_birth as DOB, b.op_sex as SEX, a.IP_ADM_DATE as DATEADM, a.IP_ADM_TIME as TIMEADM,
a.IP_DISCHR_DATE as DATEDSC, a.IP_DISCHR_TIME as TIMEDSC, a.IP_DISCHR_TYPE_CD as DISCHT,
d.op_weight as ADMWT
    , timestampdiff(256, char(
    timestamp(current timestamp)-
    timestamp(b.op_birth))) as AGE, timestampdiff (16, char(
    timestamp(current timestamp)-
    timestamp(b.op_birth))) as AGEDAY,
    f_icd10(a.IP_CMP_CD, a.IP_AN, 1, 1) as PDX,
    f_icd10(a.IP_CMP_CD, a.IP_AN, 2, 2) as SDX,
    f_icd10(a.IP_CMP_CD, a.IP_AN, 3, 2) as SDX2,
    f_icd10(a.IP_CMP_CD, a.IP_AN, 4, 2) as SDX3,
    f_icd10(a.IP_CMP_CD, a.IP_AN, 5, 2) as SDX4,
    f_icd10(a.IP_CMP_CD, a.IP_AN, 6, 2) as SDX5,
    f_icd10(a.IP_CMP_CD, a.IP_AN, 7, 2) as SDX6,
    f_icd10(a.IP_CMP_CD, a.IP_AN, 8, 2) as SDX7,
    f_icd10(a.IP_CMP_CD, a.IP_AN, 9, 2) as SDX8,
    f_icd10(a.IP_CMP_CD, a.IP_AN, 10, 2) as SDX9,
    f_icd10(a.IP_CMP_CD, a.IP_AN, 11, 2) as SDX10,
    f_icd9(a.IP_CMP_CD, a.IP_AN, 1) as PROC1,
    f_icd9(a.IP_CMP_CD, a.IP_AN, 2) as PROC2,
    f_icd9(a.IP_CMP_CD, a.IP_AN, 3) as PROC3,
    f_icd9(a.IP_CMP_CD, a.IP_AN, 4) as PROC4,
    f_icd9(a.IP_CMP_CD, a.IP_AN, 5) as PROC5,
    f_icd9(a.IP_CMP_CD, a.IP_AN, 6) as PROC6,
    f_icd9(a.IP_CMP_CD, a.IP_AN, 7) as PROC7,
    f_icd9(a.IP_CMP_CD, a.IP_AN, 8) as PROC8,
    f_icd9(a.IP_CMP_CD, a.IP_AN, 9) as PROC9,
    f_icd9(a.IP_CMP_CD, a.IP_AN, 10) as PROC10,
    0 as LEAVDAY,
    TIMESTAMPDIFF (16, CHAR(
    TIMESTAMP(A.IP_DISCHR_DATE, '00:00:00')-
    TIMESTAMP(A.IP_ADM_DATE, '00:00:00'))) AS ACTLOS,
    '' as ERR,
    '' as WARN,
    e.icd10_drg as DRG,
    0 as MDC,
    0 as RW,
    0 as WTLOS,
    0 as OT,
    e.icd10_adj_rw as ADJRW,
    char(YEAR(a.IP_ADM_DATE)) as YEAR,
    CASE WHEN LENGTH(TRIM(CHAR(MONTH(A.IP_ADM_DATE))))=1
      THEN TRIM(CHAR(MONTH(A.IP_ADM_DATE)))
    ELSE
      TRIM(CHAR(MONTH(A.IP_ADM_DATE)))
    END AS MONTH,
    f_doctor_code(a.IP_CMP_CD, a.ip_an) as CODE,
    f_doctor_name(a.IP_CMP_CD, a.ip_an) as DOCTOR
from IPT_VISIT a
left join opm_pt b on (a.op_hn=b.op_hn)
left join opm_pt_local c on (a.IP_CMP_CD=c.pb_cmp_cd and c.op_hn=b.op_hn)
left join OPT_VISIT d on (a.IP_CMP_CD=d.pb_cmp_cd and a.OP_HN=d.op_hn and a.OP_VT_DATE=d.op_vt_date and a.OP_VT_NO=d.op_vt_no)
left join PBT_IPD_ICD10H e on (a.IP_CMP_CD=e.pb_cmp_cd and a.IP_AN=e.ip_an)
--left join PBT_IPD_ICD10D f on (a.IP_CMP_CD=f.pb_cmp_cd and a.IP_AN=f.ip_an)
where a.ip_an='01133459' and a.IP_CMP_CD='1'
order by a.IP_ADM_DATE

select * from PBT_IPD_ICD10H

select f_icd10('1', '01154259', 2, 2) as PDX from PBM_CMP

select * from PBT_IPD_ICD10H

select * --icd10_diag_cd
from PBT_IPD_ICD10D where pb_cmp_cd='1' and ip_an='01149359' and id=1 and icd10_type=1

select  TIMESTAMP(IP_DISCHR_DATE, '00:00:00') from IPT_VISIT

select * --icd10_diag_cd
from PBT_IPD_ICD10D where pb_cmp_cd='1' and ip_an='01149359' and id=2 and icd10_type=2

select * --icd10_diag_cd
from PBT_IPD_ICD10D where pb_cmp_cd='1' and ip_an='01149359' and id=3 and icd10_type=2

select * --icd10_diag_cd
from PBT_IPD_ICD10D where pb_cmp_cd='1' and ip_an='01149359' and id=4 and icd10_type=2

select * --icd10_diag_cd
from PBT_IPD_ICD10D where pb_cmp_cd='1' and ip_an='01149359' and id=5 and icd10_type=2

select * --icd10_diag_cd
from PBT_IPD_ICD10D where pb_cmp_cd='1' and ip_an='01149359' and id=6 and icd10_type=2

select * --icd10_diag_cd
from PBT_IPD_ICD10D where pb_cmp_cd='1' and ip_an='01149359' and id=7 and icd10_type=2

select * --icd10_diag_cd
from PBT_IPD_ICD10D where pb_cmp_cd='1' and ip_an='01149359' and id=8 and icd10_type=2

drop function f_icd10;

create function f_icd10(ipb_cmp_cd varchar(20), iip_an varchar(20), iid int, itype int)
returns varchar(20)
begin atomic
  return (select icd10_diag_cd
from PBT_IPD_ICD10D where pb_cmp_cd=ipb_cmp_cd and ip_an=iip_an and id=iid and icd10_type=itype FETCH FIRST 1 ROWS ONLY);
end

select * from PBT_IPD_ICD9

create function f_icd9(ipb_cmp_cd varchar(20), iip_an varchar(20), iid int)
returns varchar(20)
begin atomic
  return (select icd9_diag_cd
from PBT_IPD_ICD9 where pb_cmp_cd=ipb_cmp_cd and ip_an=iip_an and id=iid FETCH FIRST 1 ROWS ONLY);
end

select * from EMM_EMPLOYEE

select trim(b.pb_pfx_des||' '||b.em_name||'   '||b.em_sname) from PBT_IPD_ICD10H a
left join EMM_EMPLOYEE b on (a.ICD10_DR_CD=b.em_cd and a.PB_CMP_CD=b.em_cmp_cd)
where a.pb_cmp_cd='1' and a.ip_an='01154259' FETCH FIRST 1 ROWS ONLY

create function f_doctor_code(ipb_cmp_cd varchar(20), iip_an varchar(20))
returns varchar(20)
begin atomic
  return (select icd10_dr_cd from PBT_IPD_ICD10H where pb_cmp_cd=ipb_cmp_cd and ip_an=iip_an FETCH FIRST 1 ROWS ONLY);
end

create function f_doctor_name(ipb_cmp_cd varchar(20), iip_an varchar(20))
returns varchar(200)
begin atomic
  return (select trim(b.pb_pfx_des||' '||b.em_name||'   '||b.em_sname) from PBT_IPD_ICD10H a
left join EMM_EMPLOYEE b on (a.ICD10_DR_CD=b.em_cd and a.PB_CMP_CD=b.em_cmp_cd)
where a.pb_cmp_cd=ipb_cmp_cd and a.ip_an=iip_an FETCH FIRST 1 ROWS ONLY);
end


select * from PBT_IPD_ICD10H where pb_cmp_cd='1' and ip_an='01154259'

select * from PBT_IPD_ICD10D where pb_cmp_cd='1' and ip_an='01154259'

select * from PBT_IPD_ICD9 where pb_cmp_cd='1' and ip_an='01154259'

select * from PBT_IPD_ICD9 where pb_cmp_cd='1' and ip_an='01133459'

select * from syscat.functions

create function F_DRDES(aDR_CMP_CD varchar(20), adr_cd varchar(20))
returns varchar(255)
begin atomic
  return (select pb_pfx_des||'  '||em_name||'   '||em_sname from EMM_EMPLOYEE where em_cmp_cd=aDR_CMP_CD and em_cd=adr_cd);
end


select * from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2017006435'

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2003033829' and op_vt_date='2017-09-17'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2003033829' and op_vt_date='2017-09-17'

select * from SVT_DETAIL where pb_cmp_cd='1' and pb_rec_cd='CANCEL'

select * from XRT_DETAIL where pb_cmp_cd='1' and pb_rec_cd='CANCEL'

select * from XRT_DETAIL where pb_cmp_cd='1' and xr_req_no='2006037572'


select * from SVT_DETAIL where pb_cmp_cd='1' and sv_req_no='2017083344'

select * from SVT_HEAD where pb_cmp_cd='1' and sv_req_no='2017083344'

select sum(fn_amt) from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2017103436' and op_vt_date='2017-09-17'

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2017103436' and op_vt_date='2017-09-17'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2003033829' and op_vt_date='2017-09-17'

select * from PBM_ICD10

select * from PBT_OPD_ICD10D

drop view v_icd10_diag1;

create view v_icd10_diag1
as
SELECT
    a.pb_cmp_cd,
    a.OP_HN,
    a.op_vt_date,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.icd10_diag_cd,
    b.pb_icd10_des,
    CASE
        WHEN a.icd10_type=1
        THEN 'โรคหลัก'
        WHEN a.icd10_type=2
        THEN 'โรคร่วม'
        WHEN a.icd10_type=3
        THEN 'โรครอง'
        WHEN a.icd10_type=4
        THEN 'สาเหตุจากการบาดเจ็บภายนอก'
    END as TypeDes,
    a.icd10_type
FROM PBT_OPD_ICD10D a
LEFT JOIN
    PBM_ICD10 B ON(B.PB_ICD10_CD=A.ICD10_DIAG_CD)
--WHERE A.PB_CMP_CD='1'
--    AND A.OP_VT_DATE='2017-01-01' AND A.OP_HN='2016005925'
--ORDER BY a.icd10_type


select * from  PBT_OPD_ICD10D a WHERE a.pb_cmp_cd='1'
    AND a.op_vt_date='2017-01-01' and a.OP_HN='2016005925'
    
F_FIN1

V_REG_3


create function DB2ADMIN.F_FIN11(icompany varchar(20), iBeginOrdStartDate date, iEndOrdStartDate date)
returns table(company varchar(20), OrdStartDate date, PAADM_DR varchar(20), EN_Date varchar(100),
Status varchar(20), NetAmt double, DiscountAmt int, AdmissionType varchar(20), NationDesc varchar(255),
NationGroup varchar(255), CustomerType varchar(150), Processing_Department varchar(255), Patient_Status varchar(20),
AgeRange int, ProvinceDesc varchar(255), PayorofficeDesc varchar(255), OfficeCateDesc varchar(255), SexDesc varchar(20),
incomming_date date, incomming_time time, dr_name varchar(255), dr_cd varchar(20), Amphar varchar(255))
LANGUAGE SQL
MODIFIES SQL DATA
begin atomic
   declare EndOrdStartDate date;
   --set EndOrdStartDate = iEndOrdStartDate-1 days;
   return (SELECT
        --c.op_hn,
        a.PB_CMP_CD AS company,
        a.FN_DOC_DATE AS OrdStartDate,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0') as PAADM_DR,
        'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0')||CONVERTYYYYMMDD(a.OP_VT_DATE) EN_Date,
        'OPD' as Status,
        sum(b.fn_paid_amt) AS NetAmt,
        sum(b.fn_disc_amt) AS DiscountAmt,
        'Outpatient' as AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
          then 'Thailand'
        else
          'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE j.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        (case when ((k.name1='') or (k.name1 is null)) then g.fn_pay_des else k.name1 end) AS PayorofficeDesc,
        g.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc,
        k.op_asgn_date as incomming_date,
        k.op_asgn_time as incomming_time,
        GETUSERDR(a.PB_CMP_CD, k.dr_cd) as dr_name,
        k.dr_cd,
        am.pb_ampr_des as amphar
    FROM FNT_RECEPT_HEAD a
    LEFT JOIN
        FNT_RECEPT_DETAIL b ON (a.PB_CMP_CD=b.PB_CMP_CD
        AND a.FN_DOC_NO=b.FN_DOC_NO
        AND a.FN_DOC_DATE=a.fn_doc_date
        AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.PB_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_AMPR am ON(f.pb_prov_cd=am.pb_prov_cd and am.pb_ampr_cd=c.pb_ampr_cd)
    LEFT JOIN
        opt_visit j ON (a.pb_cmp_cd=j.pb_cmp_cd
        AND a.op_hn=j.op_hn
        AND a.op_vt_date=j.op_vt_date
        AND a.op_vt_no=j.op_vt_no)
    LEFT JOIN
        OPT_ASSIGN k ON (a.pb_cmp_cd=k.pb_cmp_cd
        AND a.op_hn=k.op_hn
        AND a.op_vt_date=k.op_vt_date
        AND a.op_vt_no=k.op_vt_no
        AND a.op_asgn_date=k.op_asgn_date
        AND a.op_asgn_no=k.op_asgn_no)
    LEFT JOIN
        PBM_DEPART g ON (a.pb_cmp_cd=g.pb_dep_cmp_cd
          AND k.pb_dep_cd=g.pb_dep_cd)
    LEFT JOIN
        BCAR k ON(a.ar_cd=k.code)
    LEFT JOIN
        FNM_PAY g ON(a.fn_pay_cd=g.fn_pay_cd)
    WHERE a.fn_pay_sts<>'CANCEL'
        AND a.IP_AN=''
        AND a.PB_CMP_CD=icompany
        AND a.FN_DOC_DATE between iBeginOrdStartDate and iEndOrdStartDate
        AND a.FN_DOC_TYPE in ('001', '002', '003')
    GROUP BY a.FN_DOC_DATE,
        a.idx_hno,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        j.OP_NEW_STS,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        k.name1,
        a.PB_CMP_CD,
        e.pb_natl_cd,
        a.FN_DOC_TYPE,
        a.FN_DOC_NO,
        g.fn_pay_des,
        a.OP_VT_NO,
        a.OP_ASGN_NO,
        a.OP_VT_DATE,
        c.op_hn,
        k.op_asgn_date,
        k.op_asgn_time,
        k.dr_cd,
        am.pb_ampr_des
    union all
    SELECT
        a.ip_CMP_CD as company,
        b.fn_trn_date AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'ON WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc,
        a.ip_adm_date as incomming_date,
        a.ip_adm_time as incomming_time,
        GETUSERDR(a.ip_cmp_cd, a.ip_att_dr1) as dr_name,
        a.ip_att_dr1 as dr_cd,
        am.pb_ampr_des as amphar
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_AMPR am ON(f.pb_prov_cd=am.pb_prov_cd and am.pb_ampr_cd=c.pb_ampr_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='Y'
        AND a.ip_CMP_CD = icompany
        AND b.fn_trn_date between iBeginOrdStartDate and iEndOrdStartDate
        --AND a.ip_CMP_CD = '1'
        --AND date(b.fn_trn_date) between '2016-01-01' and '2016-05-05'
    GROUP BY
        a.ip_CMP_CD,
        b.fn_trn_date,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS,
        a.ip_adm_date,
        a.ip_adm_time,
        a.ip_att_dr1,
        am.pb_ampr_des as amphar
    union all
    SELECT
        a.ip_CMP_CD as company,
        b.fn_trn_date AS OrdStartDate,
        a.IP_AN as PAADM_DR,
        a.IP_AN||CONVERTYYYYMMDD(a.op_vt_date) as EN_Date,
        'OFF WARD' as Status,
        Round(sum(b.fn_amt), 0) AS NetAmt,
        0 AS DiscountAmt,
        'Inpatient' AS AdmissionType,
        e.pb_natl_des AS NationDesc,
        e.pb_natl_des AS NationGroup,
        case e.pb_natl_cd
        when '094'
             then 'Thailand'
        else
            'Foreigner'
        end as CustomerType,
        g.pb_dep_des AS Processing_Department,
        (
        CASE l.OP_NEW_STS
            WHEN 'N'
            THEN 'NEW'
            WHEN 'O'
            THEN 'OLD'
        END
        ) AS Patient_Status,
        timestampdiff (256, char( current timestamp- c.op_birth)) AS AgeRange,
        f.pb_prov_des AS ProvinceDesc,
        j.fn_pay_des AS PayorofficeDesc,
        j.fn_pay_des AS OfficeCateDesc,
        c.op_sex AS SexDesc,
        a.ip_adm_date as incomming_date,
        a.ip_adm_time as incomming_time,
        GETUSERDR(a.ip_cmp_cd, a.ip_att_dr1) as dr_name,
        a.ip_att_dr1 as dr_cd,
        am.pb_ampr_des as amphar
    FROM ipt_visit a
    LEFT JOIN
        fnt_ip_keep b ON (a.IP_CMP_CD=b.PB_CMP_CD
        AND a.IP_AN=b.ip_an)
    LEFT JOIN
        opm_pt c ON(a.OP_HN=c.op_hn)
    LEFT JOIN
        OPM_PT_LOCAL d ON(a.IP_CMP_CD=d.pb_cmp_cd
        AND a.OP_HN=d.op_hn)
    LEFT JOIN
        PBM_NATL e ON(c.PB_NATL_CD=e.PB_NATL_CD)
    LEFT JOIN
        PBM_PROV f ON(f.pb_ctry_cd='99'
        AND f.pb_prov_cd=c.pb_prov_cd)
    LEFT JOIN
        PBM_AMPR am ON(f.pb_prov_cd=am.pb_prov_cd and am.pb_ampr_cd=c.pb_ampr_cd)
    LEFT JOIN
        PBM_DEPART g ON (a.ip_cmp_cd=g.pb_dep_cmp_cd
        AND a.ip_adm_to_ward=g.pb_dep_cd)
    LEFT JOIN
        FNM_PAY j ON(a.fn_pay_cd=j.fn_pay_cd)
    LEFT JOIN
        opt_visit l ON (a.ip_cmp_cd=l.pb_cmp_cd
        AND a.op_hn=l.op_hn
        AND a.op_vt_date=l.op_vt_date
        AND a.op_vt_no=l.op_vt_no)
    WHERE
        a.show_sts='N'
        AND a.ip_CMP_CD = icompany
        AND b.fn_trn_date between iBeginOrdStartDate and iEndOrdStartDate
    GROUP BY
        a.ip_CMP_CD,
        b.fn_trn_date,
        a.IP_AN,
        e.pb_natl_des,
        c.OP_THAI_STS,
        g.pb_dep_des,
        c.op_birth,
        f.pb_prov_des,
        c.op_sex,
        e.pb_natl_cd,
        a.op_vt_date,
        j.fn_pay_des,
        l.OP_NEW_STS,
        a.ip_adm_date,
        a.ip_adm_time,
        a.ip_att_dr1,
        am.pb_ampr_des
        );
end

drop view V_REG_31;

CREATE view V_REG_3
    (
        Company,
        VisitDate,
        HNDate,
        PAADM_RowID,
        Admission_Type,
        Admission_SupType,
        NationDesc,
        NationGroup,
        CustomerType,
        Patient_Status,
        AgeRange,
        ProvinceDesc,
        SexDesc,
        Amphar
    ) AS
SELECT DISTINCT
    a.PB_CMP_CD AS Company,
    a.op_vt_date AS VisitDate,
    c.op_hn_local AS HNDate, --FindAN(a.PB_CMP_CD, a.op_hn, a.op_vt_date) AS PAADM_RowID,
    'O'||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_NO))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(char(h.OP_ASGN_NO))), 4, '0') AS PAADM_RowID,
    'Non Health' AS Admission_Type,
    'OPD' AS Admission_SupType,
    d.pb_natl_des AS NationDesc,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS NationGroup,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS CustomerType,
    (
    CASE a.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- b.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    b.op_sex AS SexDesc,
    am.pb_ampr_des
FROM OPT_VISIT a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    OPM_PT_LOCAL c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_HN=c.op_hn)
LEFT JOIN
    PBM_NATL d ON(b.PB_NATL_CD=d.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_prov_cd=b.pb_prov_cd)
LEFT JOIN
    PBM_AMPR am ON(f.pb_prov_cd=am.pb_prov_cd and am.pb_ampr_cd=b.pb_ampr_cd)
LEFT JOIN
    opt_assign h ON (a.pb_cmp_cd=h.pb_cmp_cd
    AND a.op_hn=h.op_hn
    AND a.op_vt_date=h.op_vt_date
    AND a.op_vt_no=h.op_vt_no)
WHERE h.op_asgn_sts<>'CANCEL' --and a.PB_CMP_CD='1' and a.op_vt_date='2015-05-01'
UNION ALL
SELECT DISTINCT
    aa.ip_CMP_CD AS Company,
    aa.op_vt_date AS VisitDate,
    c.op_hn_local AS HNDate,
    aa.IP_AN,
    'Non Health' AS Admission_Type,
    'IPD' AS Admission_SupType,
    d.pb_natl_des AS NationDesc,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS NationGroup,
    CASE d.pb_natl_cd
        WHEN '094'
        THEN 'Thailand'
        ELSE 'Foreigner'
    END AS CustomerType,
    (
    CASE a.OP_NEW_STS
        WHEN 'N'
        THEN 'NEW'
        WHEN 'O'
        THEN 'OLD'
    END
    ) AS Patient_Status,
    timestampdiff (256, char( current timestamp- b.op_birth)) AS AgeRange,
    f.pb_prov_des AS ProvinceDesc,
    b.op_sex AS SexDesc,
    am.pb_ampr_des
FROM ipt_visit aa
LEFT JOIN
    OPT_VISIT a ON(aa.IP_CMP_CD=a.pb_cmp_cd
    AND aa.OP_HN=a.op_hn
    AND aa.OP_VT_DATE=a.op_vt_date
    AND aa.OP_VT_NO=a.op_vt_no)
LEFT JOIN
    opm_pt b ON(aa.OP_HN=b.op_hn)
LEFT JOIN
    OPM_PT_LOCAL c ON(aa.ip_CMP_CD=c.pb_cmp_cd
    AND aa.OP_HN=c.op_hn)
LEFT JOIN
    PBM_NATL d ON(b.PB_NATL_CD=d.PB_NATL_CD)
LEFT JOIN
    PBM_PROV f ON(f.pb_prov_cd=b.pb_prov_cd)
LEFT JOIN
    PBM_AMPR am ON(f.pb_prov_cd=am.pb_prov_cd and am.pb_ampr_cd=b.pb_ampr_cd)
LEFT JOIN
    opt_assign h ON (aa.ip_cmp_cd=h.pb_cmp_cd
    AND aa.op_hn=h.op_hn
    AND aa.op_vt_date=h.op_vt_date
    AND aa.op_vt_no=h.op_vt_no) -------------------------------


select * from opm_pt

select * from FNT_OP_KEEP

create view v_icd10_count
as

select * from PBM_ICD10

select count(*) as counts, a.icd10_diag_cd, b.pb_icd10_des from PBT_OPD_ICD10D a
left join pbm_icd10 b on(a.ICD10_DIAG_CD=b.pb_icd10_cd)
where pb_cmp_cd='1' and icd10_type=1 and op_vt_date
between '2016-01-01' and '2016-01-31'
group by icd10_diag_cd, b.pb_icd10_des order by count(*) desc
FETCH FIRST 10 rows only

select * from DocumentInfo


select * from PBT_IPD_ICD10H where ip_an='01154259' and pb_cmp_cd='1'


select * from PBT_IPD_ICD10D

select * from IPT_VISIT

drop view v_icd10_ipd_count;

create view v_icd10_ipd_count
as
select count(*) count, a.ICD10_DIAG_CD, a.pb_cmp_cd, b.ip_adm_date, c.pb_icd10_des  from PBT_IPD_ICD10D a
left join IPT_VISIT b on(a.PB_CMP_CD=b.ip_cmp_cd and a.IP_AN=b.ip_an)
left join PBM_ICD10 c on(c.pb_icd10_cd=a.icd10_diag_cd)
--where a.pb_cmp_cd='1' and b.ip_adm_date between '2017-01-01' and '2017-12-31'
group by a.ICD10_DIAG_CD, a.pb_cmp_cd, b.ip_adm_date, c.pb_icd10_des

select * from PBM_ICD10

select * from PBT_IPD_ICD10D

create view v_icd10_ipd_group
as

select sum(count) as counts, icd10_diag_cd, pb_icd10_des
from v_icd10_ipd_count where pb_cmp_cd='1' and ip_adm_date between '2017-01-01' and '2017-12-31'
group by icd10_diag_cd, pb_icd10_des order by counts desc FETCH FIRST 10 ROWS ONLY

select sum(count) as counts, icd10_diag_cd, pb_icd10_des from v_icd10_ipd_count where pb_cmp_cd=''1'' and ip_adm_date between ''2017-01-01'''' and ''2017-12-31'' group by icd10_diag_cd, pb_icd10_des order by counts desc FETCH FIRST 10 ROWS ONLY

select * from syscat.functions where funcname='F_ICD10_DIAG_GROUP'

select * from pbm_depart

create function f_icd10_diag_ipd_group(acmp varchar(20), amonth int, ayear int)
returns table(ICD10_DIAG_CD varchar(20), PB_ICD10_DES varchar(120), ptname varchar(120), op_hn_local varchar(20), op_hn_local_show varchar(20),
PB_DEP_DES varchar(120), op_dr_des varchar(120))
begin atomic
    DECLARE enddate, startdate date;
    SET enddate = SetMonth
    (
        amonth,
        ayear
    )
    ;
    SET startdate = date
    (
        trim(char(ayear))||'-'||trim(char(amonth))||'-1'
    )
    ;
return	SELECT a.ICD10_DIAG_CD, c.PB_ICD10_DES, (d.pb_pfx_des||' '||d.op_name||'  '||d.op_sname) as ptname,
	e.op_hn_local, converthn(e.op_hn_local) as op_hn_local_show, f.PB_DEP_DES,
	(h.PB_PFX_DES||' '||h.EM_NAME||'  '||h.em_sname) as op_dr_des
FROM PBT_OPD_ICD10D a
LEFT JOIN
    PBT_OPD_ICD10H b ON(a.ip_an=b.ip_an
	and a.PB_CMP_CD=b.pb_cmp_cd)
left join pbm_icd10 c on(c.PB_ICD10_CD=a.ICD10_DIAG_CD)
left join opm_pt d on(d.op_hn=a.op_hn)
left join opm_pt_local e on(e.op_hn=a.op_hn and e.pb_cmp_cd=a.pb_cmp_cd)
left join ipt_visit g on (g.ip_cmp_cd=a.pb_cmp_cd and a.ip_an=g.ip_an)
--left join opt_assign g on(g.op_hn=a.op_hn and g.op_vt_date=a.op_vt_date
--and g.op_vt_no=a.op_vt_no and g.op_asgn_no=a.op_asgn_no
--and g.pb_cmp_cd=a.pb_cmp_cd)
left join pbm_depart f on(f.PB_DEP_CD=g.pb_dep_cd and f.PB_DEP_CMP_CD=g.ip_cmp_cd)
left join EMM_EMPLOYEE h on(h.EM_CMP_CD=b.pb_cmp_cd and h.EM_CD=b.ICD10_DR_CD)
where a.ICD10_TYPE=1 and a.OP_VT_DATE between startdate and enddate
order by a.ICD10_DIAG_CD;
end


select * from FNM_EXPEND_GRP_SSDATA


select * from PBM_DEPART;

select * from ipt_visit

select a.IP_AN, a.IP_ADM_TO_DEP, f.pd_dep_des,
from ipt_visit a
left join PBT_ipd_ICD10D b on (a.IP_CMP_CD=b.pb_cmp_cd and a.IP_AN=b.ip_an)
left join opm_pt c on (a.op_hn=c.op_hn)
left join opm_pt_local d on (a.IP_CMP_CD=d.op_cmp_cd and d.op_hn=a.op_hn)
left join PBM_DEPART f on(a.IP_ADM_TO_DEP=f.pb_dep_cd)
where a.IP_CMP_CD='1' and a.IP_ADM_DATE between '2017-01-01' and '2017-01-01' and a.SHOW_STS='N'

select * from PBT_ipd_ICD10D

select * from FNT_RECEPT_HEAD;

select * from IPT_VISIT

select sum(case timestampdiff(16, char(ip_dischr_date-ip_adm_date)) when 0 then 1 else timestampdiff(16, char(ip_dischr_date-ip_adm_date)) end) from ipt_visit
where IP_CMP_CD='1' and IP_ADM_DATE between '2017-01-01' and '2017-01-31' and SHOW_STS='N';

--drop function f_ipd_icd10_count;

create function f_ipd_icd10_count(iip_cmp_cd varchar(20) , idate date, itodate date, idep_cd varchar(20), iicd10_cd varchar(20))
returns int
begin atomic
  return (select count(*) from ipt_visit a
         LEFT JOIN PBT_ipd_ICD10D b on(b.pb_CMP_CD=a.ip_cmp_cd and a.IP_AN=b.ip_an)
         where a.ip_cmp_cd=iip_cmp_cd and
         a.IP_ADM_DATE between idate and itodate and a.SHOW_STS='N'
         and a.ip_adm_to_dep=idep_cd and b.icd10_diag_cd=iicd10_cd);
end

--drop function f_ipd_icd10_los

select count(*)
from ipt_visit a
         LEFT JOIN PBT_ipd_ICD10D b on(b.pb_CMP_CD=a.ip_cmp_cd and a.IP_AN=b.ip_an)
         where a.ip_cmp_cd='1' and
         a.IP_ADM_DATE between '2017-01-01' and '2017-01-31' and a.SHOW_STS='N'
         and a.ip_adm_to_dep='348' --and
         and b.icd10_diag_cd='A099'

create function f_ipd_icd10_los(iip_cmp_cd varchar(20) , idate date, itodate date)
returns int
begin atomic
  return (select sum(case timestampdiff(16, char(ip_dischr_date-ip_adm_date))
         when 0 then 1 else timestampdiff(16, char(ip_dischr_date-ip_adm_date)) end)
         from ipt_visit
         where IP_CMP_CD=iip_cmp_cd and IP_ADM_DATE between idate and itodate and SHOW_STS='N');
end

select sum(case timestampdiff(16, char(ip_dischr_date-ip_adm_date))
         when 0 then 1 else timestampdiff(16, char(ip_dischr_date-ip_adm_date)) end)
         from ipt_visit
         where IP_CMP_CD='1' and IP_ADM_DATE between '2017-01-01' and '2017-01-31' and SHOW_STS='N'

select * from PBM_DEPART where pb_dep_cmp_cd='1';

select * from PBT_ipd_ICD10D;

select * from FNT_RECEPT_DETAIL

select * from pbm_icd10;

select f_ipd_icd10_count('1', '2017-01-01', '2017-01-31', '341', 'A099') from opm_pt fetch first 1 rows only;

select f_ipd_icd10_count('1', date('2017-01-01'), date('2017-01-31')) from opm_pt fetch first 1 rows only;

drop view v_ipd_icd10;

create view v_ipd_icd10
as
select a.IP_CMP_CD, a.IP_ADM_DATE, a.IP_ADM_TO_DEP, c.pb_dep_des, b.icd10_diag_cd, a.IP_AN, sum(g.fn_paid_amt) as paid
,f.pb_icd10_des,
(case timestampdiff(16, char(a.ip_dischr_date-a.ip_adm_date))
when 0 then 1 else timestampdiff(16, char(a.ip_dischr_date-a.ip_adm_date)) end) as LOS
from ipt_visit a
left join PBT_ipd_ICD10D b on (a.IP_CMP_CD=b.pb_cmp_cd and a.IP_AN=b.ip_an)
left join PBM_DEPART c on(a.IP_ADM_TO_DEP=c.pb_dep_cd and c.pb_dep_cmp_cd=a.ip_cmp_cd)
left join FNT_RECEPT_HEAD d on (a.IP_CMP_CD=d.pb_cmp_cd and a.ip_an=d.ip_an)
left join pbm_icd10 f on (f.pb_icd10_cd=b.icd10_diag_cd)
left join FNT_RECEPT_DETAIL g on (d.pb_cmp_cd=g.pb_cmp_cd and d.fn_doc_type=g.fn_doc_type and d.fn_doc_no=g.fn_doc_no)
where --a.IP_CMP_CD='1' and a.IP_ADM_DATE between '2017-01-01' and '2017-01-31' and
a.SHOW_STS='N' and d.fn_pay_sts='' and b.icd10_type=1
group by a.IP_CMP_CD, a.IP_ADM_DATE, a.IP_ADM_TO_DEP, c.pb_dep_des, b.icd10_diag_cd, f.pb_icd10_des, a.IP_AN, a.ip_dischr_date, a.ip_adm_date
--order by a.IP_AN, b.icd10_diag_cd, a.IP_ADM_TO_DEP--, a.ip_an, a.IP_CMP_CD

--drop function f_ipd_icd10;

create function f_ipd_icd10(ipb_cmp_cd varchar(20), idate date, idateto date, idep_cd varchar(20))
returns table(count int,ip_adm_to_dep varchar(20),
pb_dep_des varchar(255),icd10_diag_cd varchar(20),
total_paid double, paid_avr double, pb_icd10_des varchar(255), los double, los_avr double)
LANGUAGE SQL
     READS SQL DATA
     NO EXTERNAL ACTION
     DETERMINISTIC
     RETURN
       select count(*) as count, ip_adm_to_dep, pb_dep_des, icd10_diag_cd, sum(paid) as total_paid,
            sum(paid)/count(*) as Paid_Avr, pb_icd10_des, sum(los) as los, sum(los)/count(*) as los_avr from v_ipd_icd10 a
            where ip_cmp_cd=ipb_cmp_cd and ip_adm_date between idate and idateto and ip_adm_to_dep=idep_cd
            group by ip_adm_to_dep, pb_dep_des, icd10_diag_cd, pb_icd10_des
            --order by ip_adm_to_dep, icd10_diag_cd

     
IP_ADM_TO_DEP , pb_dep_des, icd10_diag_cd, IP_AN, piad, pb_icd10_des)


select * from table(f_ipd_icd10('1', '2017-01-01', '2017-01-31', '343'));

select f_ipd_icd10('1', '2017-01-01', '2017-01-31', '341') from opm_pt FETCH FIRST 10 ROWS ONLY;

select * from v_ipd_icd10 where ip_cmp_cd='1' and ip_adm_date between '2017-01-01' and '2017-01-31';

select * from  v

select ip_adm_to_dep
from ipt_visit a
left join FNT_RECEPT_HEAD b on (b.pb_cmp_cd=a.ip_cmp_cd and b.ip_an=a.ip_an)
where a.IP_CMP_CD='1' and a.SHOW_STS='N' and b.fn_pay_sts=''


select count(*) as count, ip_adm_to_dep, pb_dep_des, icd10_diag_cd, sum(paid) as total_paid,
            sum(paid)/count(*) as Paid_Avr, pb_icd10_des, sum(los) as los, sum(los)/count(*) as los_avr from v_ipd_icd10 a
            where ip_cmp_cd='1' and ip_adm_date between '2017-01-01' and '2017-01-31' and ip_adm_to_dep='343'
            group by ip_adm_to_dep, pb_dep_des, icd10_diag_cd, pb_icd10_des
            order by count desc,total_paid desc  fetch first 5 rows only
            
union all

select count(*) as count, ip_adm_to_dep, pb_dep_des, icd10_diag_cd, sum(paid) as total_paid,
            sum(paid)/count(*) as Paid_Avr, pb_icd10_des, sum(los) as los, sum(los)/count(*) as los_avr from v_ipd_icd10 a
            where ip_cmp_cd='1' and ip_adm_date between '2017-01-01' and '2017-01-31' and ip_adm_to_dep='345'
            group by ip_adm_to_dep, pb_dep_des, icd10_diag_cd, pb_icd10_des
            order by count desc,total_paid desc fetch first 5 rows only

with ipd_icd10_grpx(count, ip_cmp_cd, ip_adm_date, ip_adm_to_dep, pb_dep_des, icd10_diag_cd, total_paid, Paid_Avr, pb_icd10_des, los, los_avr)
as
(select count(*) as count, ip_cmp_cd, ip_adm_date, ip_adm_to_dep, pb_dep_des, icd10_diag_cd, sum(paid) as total_paid,
            sum(paid)/count(*) as Paid_Avr, pb_icd10_des, sum(los) as los, sum(los)/count(*) as los_avr from v_ipd_icd10 a
            --where --ip_cmp_cd='1' and ip_adm_date between '2017-01-01' and '2017-01-31' and ip_adm_to_dep='343'
            group by ip_adm_to_dep, pb_dep_des, icd10_diag_cd, pb_icd10_des, ip_cmp_cd, ip_adm_date
            order by count desc,total_paid desc  fetch first 5 rows only
            )
select b.* from PBM_DEPART a
left join ipd_icd10_grpx b on (b.ip_adm_to_dep=a.pb_dep_cd and b.ip_cmp_cd=a.pb_dep_cmp_cd)
where ip_cmp_cd='1' and ip_adm_date between '2017-01-01' and '2017-01-31' and b.ip_adm_to_dep=a.pb_dep_cd;
            
create function f_count_icd10(acmp varchar(20), amonth int, ayear int)
returns table(X_Count int)
begin atomic
   DECLARE enddate, startdate date;
    SET enddate = SetMonth(amonth, ayear);
    SET startdate = date(trim(char(ayear))||'-'||trim(char(amonth))||'-1');
    return (select count(*) from DB2ADMIN.PBT_OPD_ICD10H where OP_VT_DATE between startdate and enddate);
end

drop function f_icd10_word_1;

create function f_icd10_word_1(acmp varchar(20), amonth int, ayear int, dep_cd varchar(20))
returns table(count int, ip_adm_to_dep varchar(20), pb_dep_des varchar(255), icd10_diag_cd varchar(20),
total_paid double, Paid_Avr double, pb_icd10_des varchar(255), los double, los_avr double)
begin atomic
   DECLARE enddate, startdate date;
    SET enddate = SetMonth(amonth, ayear);
    SET startdate = date(trim(char(ayear))||'-'||trim(char(amonth))||'-1');
    --return (select count(*) from DB2ADMIN.PBT_OPD_ICD10H where OP_VT_DATE between startdate and enddate);
    return (select count(*) as count, ip_adm_to_dep, pb_dep_des, icd10_diag_cd, sum(paid) as total_paid,
            sum(paid)/count(*) as Paid_Avr, pb_icd10_des, sum(los) as los, sum(los)/count(*) as los_avr from v_ipd_icd10 a
            where ip_cmp_cd=acmp and ip_adm_date between startdate and enddate and ip_adm_to_dep=dep_cd
            group by ip_adm_to_dep, pb_dep_des, icd10_diag_cd, pb_icd10_des order by count desc,total_paid desc fetch first 5 rows only);
end

select * from table(f_icd10_word_1('1', 11, 2016, '452')) order by count desc,total_paid desc fetch first 5 rows only;

select * from syscat.views where viewname='V_OTHER_CHADETAIL1_1';

select * from table(f_icd10_word_1('1', 11, 2016, '452')) order by count desc,total_paid desc fetch first 5 rows only;

select * from IPT_VISIT where ip_cmp_cd='1' and ip_an='01176359'

create function trim(v varchar(255))
returns varchar(255)
begin atomic
  return ltrim(rtrim(v));
end

create function SetMonth(amonth int, ayear int)
returns Date
begin atomic
  declare enddate date;
  set enddate=date(trim(char(ayear))||'-'||trim(char(amonth))||'-1');
  if (amonth=2) then
	if DAYOFYEAR(enddate)=266 then
	  set enddate = date(trim(char(ayear))||'-'||trim(char(amonth))||'-29');
	else
	  set enddate = date(trim(char(ayear))||'-'||trim(char(amonth))||'-28');
	end if;
  elseif (amonth=4) or (amonth=6) or (amonth=9) or (amonth=11) then
    set enddate = date(trim(char(ayear))||'-'||trim(char(amonth))||'-30');
  else
    set enddate = date(trim(char(ayear))||'-'||trim(char(amonth))||'-31');
  end if;
  return enddate;
end



select * from syscat.functions where funcname='SETMONTH';

            
select * from syscat.functions where funcname='F_COUNT_ICD10';
            
           select * from PBM_DEPART a
            
WITH DTOTAL (workdept, totalpay) AS
		(SELECT deptno, sum(salary+bonus)
		    FROM  DSN8810.EMP
		    GROUP BY workdept)
	SELECT workdept
      FROM DTOTAL
	   WHERE totalpay = (SELECT max(totalpay)
			                   FROM  DTOTAL);

left join

drop view v_ipd_icd10_grp;

create view v_ipd_icd10_grp
as
select a.pb_dep_cd, a.pb_dep_des,
(select count(*) as count, ip_adm_to_dep, pb_dep_des, icd10_diag_cd, sum(piad) as total_paid,
sum(piad)/count(*) as Paid_Avr, pb_icd10_des, sum(los) as los, sum(los)/count(*) as los_avr from v_ipd_icd10 a
where ip_cmp_cd='1' and ip_adm_date between '2017-01-01' and '2017-01-31' and ip_adm_to_dep=a.pb_dep_cd
group by ip_adm_to_dep, pb_dep_des, icd10_diag_cd, pb_icd10_des
order by ip_adm_to_dep, icd10_diag_cd

from
at_icd10_ward a

select count(*) as count, ip_adm_to_dep, pb_dep_des, icd10_diag_cd, sum(piad) as total_paid,
sum(piad)/count(*) as Paid_Avr, pb_icd10_des, sum(los) as los, sum(los)/count(*) as los_avr from v_ipd_icd10 a
where ip_cmp_cd='1' and ip_adm_date between '2017-01-01' and '2017-01-31'
group by ip_adm_to_dep, pb_dep_des, icd10_diag_cd, pb_icd10_des
order by ip_adm_to_dep, icd10_diag_cd

select * from v_ipd_icd10_grp where ip_cmp_cd='1' and ip_adm_date between '2017-01-01' and '2017-01-31'

select * from v_ipd_icd10 order by ip_adm_to_dep;

select * from ipt_visit a
left jo


where
select * from PBT_ipd_ICD10D where pb_cmp_cd='1' and icd10_type=1

select * from PBT_IPD_ICD10H