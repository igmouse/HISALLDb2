select * from LBM_GRP

select * from LBM_CODE order by lb_grp, lb_cd

select * from FNT_OP_KEEP where pb_cmp_cd='7' and op_vt_date='2015-08-31' and op_vt_no=34

select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_an='2011000258' and ip_measure_datetime between '2015-08-01 00:00:00' and '2015-08-05 23:59:59'


select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_an='2011000258' and ip_measure_datetime between '2015-08-25 00:00:00' and '2015-08-30 23:59:59'

select * from PBM_CMP where pb_cmp_cd='7'


update PBM_CMP set pb_nsho_id='40848' where pb_cmp_cd='7'

update PBM_CMP set pb_nsho_id='40848' where pb_cmp_cd='7'

select pb_icd10_cd, pb_icd10_des from PBM_ICD10 where pb_icd10_cd<>'' order by pb_icd10_cd

select pb_icd9_cd, pb_icd9_des from PBM_ICD9 where pb_icd9_cd<>'' order by pb_icd9_cd

select count(*) from PBM_ICD10 where pb_icd10_cd =''

select * from opm_pt_local where op_hn='2004028635' and pb_cmp_cd='1'

update opm_pt_local set op_EDUCATE=''   where op_hn='2004028635' and pb_cmp_cd='1';
update opm_pt_local set op_consent=''   where op_hn='2004028635' and pb_cmp_cd='1';

alter table opm_pt_local add op_educate varchar(20) default '';

alter table opm_pt_local add op_opd_cur_sum varchar(20) default '';




select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='1998021665' and op_vt_date='2015-09-24'


update OPT_ASSIGN set op_asgn_fn_sts='' where pb_cmp_cd='1' and op_hn='1998021665' and op_vt_date='2015-09-24'

select * from FNM_PAY where fn_pay_cd='พก'

select * from EMM_EMPLOYEE where em_cd='510084'

select * from PBM_DEPART where pb_dep_cmp_cd='1' order by pb_dep_cd--PRT_PHYSICAL_DEPART

select * from PBM_CMP

select * from LBM_CODE

select * from LBT_DETAIL where pb_cmp_cd='1' and

select * from syscat.functions where funcschema='DB2ADMIN' and funcname like 'F_A%' order by create_time




select * from PHM_ALLERGY


select * from opm_pt

select F_ALLERGY1('1992001375') from opm_pt where op_hn='1992001375'

create view v_inform_vital(PtName varchar(250), LHosNumber varchar(20), AdmitNumber varchar(20), Ages date, Department varchar(250), RoomId varchar(250), DrugAllergy varchar(2000))
as

select c.op_hn_local as LHosNumber, a.IP_AN as AdmitNumber, date(b.op_birth) as Ages,
from ipt_visit a
left join opm_pt b on(b.op_hn=a.op_hn)
left join opm_pt_local c on(c.op_hn=a.op_hn and a.IP_CMP_CD=c.pb_cmp_cd)



select * from opm_pt where op_hn='2004028635';

update opm_pt set op_thai_sts='' where op_hn='2004028635';

select pb_natl_cd, op_thai_sts from opm_pt where op_hn='2004028635';

select count(pb_natl_cd) from opm_pt where pb_natl_cd='ท01' and pb_race_cd='ท01' and op_thai_sts<>'THAI';

update opm_pt set op_thai_sts='THAI' where pb_natl_cd='ท01' and pb_race_cd='ท01' and op_thai_sts<>'THAI' ;

UPDATE opm_pt SET op_thai_sts='THAI'
WHERE op_hn IN (SELECT op_hn
                    FROM opm_pt
                    where pb_natl_cd='ท01' and pb_race_cd='ท01' and op_thai_sts<>'THAI'
                    FETCH FIRST 30000 ROWS ONLY)
                    
select count(pb_natl_cd) from opm_pt where pb_natl_cd='ท01' and pb_race_cd='ท01' and op_thai_sts<>'THAI';  --954331

select * from opm_pt where pb_natl_cd='ท01' and pb_race_cd='ท01' and op_thai_sts<>'THAI';

update op_thai_sts

update opm_pt set pb_cmp_cd=''


select * from PBM_ICD10 where pb_icd10_cd like 'U%'

select * from FNM_code where fn_cd_des='1.1.4(2)'


select * from fnm_code where fn_cd ='111402'

create table BCARCONNECT
(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_cmp_cd              varchar(20) not null default '',
       SERVER                 varchar(50) not null default '',
       DATABASE_NAME          varchar(50) not null default '',
       USER_NAME              varchar(50) not null default '',
       USER_PASSWORD          varchar(100) not null default ''
)


select * from syscat.views where viewname='V_DRUG_EXCEPT1_DEPART'


CREATE view v_drug_except1_doctor
    (
        pb_cmp_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        FN_DOC_NO,
        FN_DOC_TYPE,
        OP_HN,
        op_hn_local,
        PTNAME,
        fn_pay_cd2,
        fn_cd,
        fn_pay,
        dr_cd,
        DR_Name,
        pay5per,
        Depart
    ) AS
SELECT
    c.pb_cmp_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    a.OP_HN,
    f.op_hn_local,
    g.pb_pfx_des||' '||g.op_name||'  '||g.op_sname AS PTNAME,
    e.fn_pay_cd2,
    a.fn_cd,
    sum(a.fn_pay) AS fn_pay,
    c.dr_cd,
    GETUSERDR(c.pb_cmp_cd, c.dr_cd) AS DR_Name,
    (sum(a.fn_pay)*5)/100 AS pay5per,
    i.pb_dep_des as Depart
FROM FNT_RECEPT_DETAIL_OPD a
LEFT JOIN
    FNT_OP_KEEP b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.OP_VT_NO=b.op_vt_no
    AND a.OP_HN=b.op_hn
    AND a.OP_VT_date=b.op_vt_date
    AND a.OP_asgn_NO=b.OP_asgn_NO
    AND a.OP_asgn_date=b.op_asgn_date
    AND b.recno=a.ref_rec_no)
LEFT JOIN
    FNT_RECEPT_HEAD z ON(z.PB_CMP_CD=a.pb_cmp_cd and z.fn_doc_no=a.fn_doc_no and z.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    OPT_ASSIGN c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_VT_NO=c.op_vt_no
    AND a.OP_HN=c.op_hn
    AND a.OP_VT_date=c.op_vt_date
    AND a.OP_asgn_NO=c.OP_asgn_NO
    AND a.OP_asgn_date=c.op_asgn_date)
LEFT JOIN
    opm_pt_local f ON a.pb_cmp_cd=f.pb_cmp_cd
    AND a.OP_HN=f.OP_HN
LEFT JOIN
    opm_pt g ON a.OP_HN=g.OP_HN
left join pbm_depart i on(b.pb_dep_cmp_cd=i.pb_dep_cmp_cd and b.pb_dep_cd=i.pb_dep_cd),
    phm_drug d,
    fnm_pay e
WHERE b.pb_req_cd= d.ph_drug_cd
    AND c.fn_pay_cd= e.fn_pay_cd
    AND a.fn_doc_type='001'
    AND b.pb_modu_cd='PHAR'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS=''
--    and a.pb_cmp_cd ='1' and a.OP_VT_DATE between '2015-08-05' and '2015-08-05' --    AND a.pb_cmp_cd='1'
    --    AND c.op_asgn_date BETWEEN '2014-09-01' AND '2014-09-15'
GROUP BY c.pb_cmp_cd,
    c.dr_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    f.op_hn_local,
    a.OP_HN,
    g.pb_pfx_des,
    g.op_name,
    g.op_sname,
    e.fn_pay_cd2,
    a.fn_cd,
    i.pb_dep_des
--order by i.pb_dep_des, a.FN_DOC_NO
alter table SCM_USER_DETAIL add PB_CREDIT_STS varchar(20) default ''

select * from SCM_USER_DETAIL where pb_user='khs' and pb_cmp_cd='1'


update SCM_USER_DETAIL set pb_credit_sts='1' where pb_user='khs' and pb_cmp_cd='1'

alter table SCM_USER_DETAIL drop column FPB_CREDIT_STS

select * from SCM_USER

select * from syscat.procedures where procname='LOGIN_CREDIT'

select * from

CREATE PROCEDURE DB2ADMIN.LOGIN_CREDIT(
IN CMP_CD VARCHAR(20), IN USER_NAME VARCHAR(20), IN USER_PASSWD VARCHAR(20),
OUT PB_CMP_CD VARCHAR(20), OUT EM_CD VARCHAR(20), OUT EM_CMP_CD VARCHAR(20),
OUT DFT_CMP_CD VARCHAR(20), OUT DFT_DEP_CD VARCHAR(20), OUT DFT_DEP_DES VARCHAR(50), OUT PB_USER_TYPE VARCHAR(20),
OUT USER_DES VARCHAR(50), OUT USER_DES_E VARCHAR(50), OUT PB_CMP_DES_ENG VARCHAR(50),
OUT PB_REG_STS VARCHAR(20), OUT PB_FINOPD_STS VARCHAR(20), OUT PB_FINIPD_STS VARCHAR(20),
OUT PB_ICD109_STS VARCHAR(20), OUT PB_CREDIT_STS VARCHAR(20))
BEGIN ATOMIC
  DECLARE FPB_CMP_CD VARCHAR(20) DEFAULT '';
  DECLARE FEM_CD VARCHAR(20) DEFAULT '';
  DECLARE FEM_CMP_CD VARCHAR(20) DEFAULT '';
  DECLARE FDFT_CMP_CD VARCHAR(20) DEFAULT '';
  DECLARE FDFT_DEP_CD VARCHAR(20) DEFAULT '';
  DECLARE FDFT_DEP_DES VARCHAR(50) DEFAULT '';
  DECLARE FPB_USER_TYPE VARCHAR(20) DEFAULT '';
  DECLARE FUSER_DES VARCHAR(50) DEFAULT '';
  DECLARE FUSER_DES_E VARCHAR(50) DEFAULT '';
  DECLARE FPB_CMP_DES_ENG VARCHAR(50) DEFAULT '';
  DECLARE FPB_REG_STS VARCHAR(20) DEFAULT '';
  DECLARE FPB_FINOPD_STS VARCHAR(20) DEFAULT '';
  DECLARE FPB_FINIPD_STS VARCHAR(20) DEFAULT '';
  DECLARE FPB_ICD109_STS VARCHAR(20) DEFAULT '';
  DECLARE FPB_CREDIT_STS VARCHAR(20) DEFAULT '';
  SELECT B.PB_CMP_CD, B.EM_CD, B.EM_CMP_CD,
  B.DFT_CMP_CD, B.DFT_DEP_CD, E.PB_DEP_DES, A.PB_USER_TYPE,
  (C.PB_PFX_DES||' '||C.EM_NAME||' '||C.EM_SNAME) AS USER_DES,
  (C.EM_PFX_DES_ENG||' '||C.EM_NAME_ENG||' '||C.EM_SNAME_ENG) AS USER_DES_E,
  D.PB_CMP_DES_ENG,
  B.PB_REG_STS, B.PB_FINOPD_STS, B.PB_FINIPD_STS,
  B.PB_ICD109_STS, B.PB_CREDIT_STS
  INTO FPB_CMP_CD, FEM_CD, FEM_CMP_CD,
    FDFT_CMP_CD, FDFT_DEP_CD, FDFT_DEP_DES, FPB_USER_TYPE,
	FUSER_DES, FUSER_DES_E, FPB_CMP_DES_ENG,
	FPB_REG_STS, FPB_FINOPD_STS, FPB_FINIPD_STS,
	FPB_ICD109_STS, FPB_CREDIT_STS
  FROM SCM_USER A
  INNER JOIN SCM_USER_DETAIL B ON (A.PB_USER=B.PB_USER)
  INNER JOIN EMM_EMPLOYEE C ON (C.EM_CMP_CD=B.EM_CMP_CD AND C.EM_CD=B.EM_CD)
  INNER JOIN PBM_CMP D ON (D.PB_CMP_CD=B.PB_CMP_CD)
  INNER JOIN PBM_DEPART E ON (E.PB_DEP_CD=B.DFT_DEP_CD AND E.PB_DEP_CMP_CD=B.PB_CMP_CD)
  WHERE B.PB_CMP_CD = CMP_CD
  AND A.PB_USER = USER_NAME
  AND A.PB_USER_PWD = USER_PASSWD
  AND A.PB_USER_TYPE <> 'USERTYPE2';

  IF FPB_CMP_CD<>'' THEN
	if FPB_CMP_CD is null then
      SET PB_CMP_CD = '';
    else
      SET PB_CMP_CD = FPB_CMP_CD;
    end if ;

    if FEM_CD is null then
      SET EM_CD = '';
	else
      SET EM_CD = FEM_CD;
    end if;

    if FEM_CMP_CD is null then
       SET EM_CMP_CD = '';
    else
       SET EM_CMP_CD = FEM_CMP_CD;
    end if;

	if  FDFT_CMP_CD is null then
	  SET DFT_CMP_CD = '';
	else
      SET DFT_CMP_CD = FDFT_CMP_CD;
    end if;

    if FDFT_DEP_CD is null then
      SET DFT_DEP_CD = '';
	else
      SET DFT_DEP_CD = FDFT_DEP_CD;
    end if;

    if  FDFT_DEP_DES is null then
      SET DFT_DEP_DES = '';
    else
      SET DFT_DEP_DES = FDFT_DEP_DES;
    end if;

    if FPB_USER_TYPE is null then
      SET PB_USER_TYPE = '';
    else
      SET PB_USER_TYPE = FPB_USER_TYPE;
    end if;

    if  FUSER_DES is null then
      SET USER_DES = '';
    else
      SET USER_DES = FUSER_DES;
    end if;

    if FUSER_DES_E is null then
      SET USER_DES_E = '';
    else
      SET USER_DES_E = FUSER_DES_E;
    end if;

    if FPB_CMP_DES_ENG is null then
      SET PB_CMP_DES_ENG = '';
    else
      SET PB_CMP_DES_ENG = FPB_CMP_DES_ENG;
    end if;

    if  FPB_REG_STS is null then
      SET PB_REG_STS = '';
    else
      SET PB_REG_STS = FPB_REG_STS;
    end if;

    if FPB_FINOPD_STS is null then
      SET PB_FINOPD_STS = '';
    else
      SET PB_FINOPD_STS = FPB_FINOPD_STS;
    end if;

    if FPB_FINIPD_STS is null then
      SET PB_FINIPD_STS = '';
    else
      SET PB_FINIPD_STS = FPB_FINIPD_STS;
    end if;

    if FPB_ICD109_STS is null then
      SET PB_ICD109_STS = '';
    else
      SET PB_ICD109_STS = FPB_ICD109_STS;
    end if;

    if FPB_CREDIT_STS is null then
      SET PB_CREDIT_STS = '';
    else
      SET PB_CREDIT_STS = FPB_CREDIT_STS;
    end if;
  ELSE
    SET PB_CMP_CD = '';
    SET EM_CD = '';
    SET EM_CMP_CD = '';
    SET DFT_CMP_CD = '';
    SET DFT_DEP_CD = '';
    SET DFT_DEP_DES = '';
    SET PB_USER_TYPE = '';
    SET USER_DES = '';
    SET USER_DES_E = '';
    SET PB_CMP_DES_ENG = '';
    SET PB_REG_STS = '';
    SET PB_FINOPD_STS = '';
    SET PB_FINIPD_STS = '';
    SET PB_ICD109_STS = '';
    SET PB_CREDIT_STS = '';
  END IF;
END


create table FNM_BC_CODE
(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       BC_CD varchar(20) default '',
       bc_name varchar(255) default '',
       pb_user_create varchar(20) default '',
       pb_user_last varchar(20) default '',
       pb_user_now varchar(20) default '',
       pb_now timestamp default current timestamp
)

create table FNM_SALE_CODE
(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       SA_CD varchar(20) default '',
       SA_NAME varchar(255) default '',
       pb_user_create varchar(20) default '',
       pb_user_last varchar(20) default '',
       pb_user_now varchar(20) default '',
       pb_now timestamp default current timestamp
)


select 'insert into FNM_BC_CODE(BC_CD, BC_NAME)values('||BC_CD||', '||BC_NAME||')' as c from FNM_BC_CODE

insert into FNM_BC_CODE(BC_CD, BC_NAME)values('01', 'สมุดรายวันซื้อ');
insert into FNM_BC_CODE(BC_CD, BC_NAME)values('02', 'สมุดรายวันขาย');
insert into FNM_BC_CODE(BC_CD, BC_NAME)values('03', 'สมุดรายวันรับ');
insert into FNM_BC_CODE(BC_CD, BC_NAME)values('04', 'สมุดรายวันจ่าย');
insert into FNM_BC_CODE(BC_CD, BC_NAME)values('05', 'สมุดรายวันทั่วไป');


select * from PBM_CMP


select * from FNM_SALE_CODE

select * from PBM_CMP

insert into FNM_SALE_CODE(sa_cd, sa_name)values('01', 'โรงพยาบาลกล้วยน้ำไท')

insert into FNM_SALE_CODE(sa_cd, sa_name)values('02', 'โรงพยาบาลผู้สูงอายุขนาดกลาง กล้วยน้ำไท 2')

select * from EMM_EMPLOYEE where em_cd='.'

select * from PBM_CMP --where pb_cmp_id

select * from SCM_USER_DETAIL where pb_user='khs'

select * from SCM_USER

select * from syscat.views where viewname='V_ICD109_SELECT'


CREATE view v_icd109_select
    (
        PB_CMP_CD,
        op_asgn_date,
        pt_name,
        op_hn_local,
        OP_HN,
        ICD10_DIAG_CD,
        ICD9_DIAG_CD,
        pb_icd10_des,
        pb_icd9_des,
        dr_cd,
        Dr_des,
        Depart
    ) AS
SELECT
    a.PB_CMP_CD,
    d.op_asgn_date,
    c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname AS pt_name,
    b.op_hn_local,
    a.OP_HN,
    a.ICD10_DIAG_CD,
    '' AS ICD9_DIAG_CD,
    f.pb_icd10_des,
    '' AS pb_icd9_des,
    g.icd10_dr_cd AS dr_cd,
    F_DRDES(a.PB_CMP_CD, g.icd10_dr_cd) AS Dr_des,
    F_departDES(d.pb_dep_cmp_cd, d.pb_dep_cd) AS Depart
FROM PBT_OPD_ICD10D a
LEFT JOIN
    OPM_PT_LOCAL b ON(b.op_hn=a.op_hn
    AND b.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPM_PT c ON(c.op_hn=a.op_hn)
LEFT JOIN
    OPT_ASSIGN d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn
    AND a.OP_VT_DATE=d.op_vt_date
    AND a.OP_VT_NO=d.op_vt_no
    AND a.OP_ASGN_DATE=d.op_asgn_date
    AND a.op_asgn_no=d.op_asgn_no)
LEFT JOIN
    PBM_ICD10 f ON(f.pb_icd10_cd=a.ICD10_DIAG_CD)
LEFT JOIN
    PBT_OPD_ICD10H g ON(g.PB_CMP_CD=d.pb_cmp_cd
    AND g.OP_HN=d.op_hn
    AND g.OP_VT_DATE=d.op_vt_date
    AND g.OP_VT_NO=d.op_vt_no
    AND g.OP_ASGN_DATE=d.op_asgn_date
    AND g.op_asgn_no=d.op_asgn_no) --where a.PB_CMP_CD='1' and d.op_asgn_date between '2014-01-01' and '2014-01-05'
UNION
SELECT
    a.PB_CMP_CD,
    d.op_asgn_date,
    c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname AS pt_name,
    b.op_hn_local,
    a.OP_HN,
    '' AS ICD10_DIAG_CD,
    a.ICD9_DIAG_CD,
    '' AS pb_icd10_des,
    f.pb_icd9_des,
    g.icd10_dr_cd AS dr_cd,
    F_DRDES(a.PB_CMP_CD, g.icd10_dr_cd) AS Dr_des,
    F_departDES(d.pb_dep_cmp_cd, d.pb_dep_cd) AS Depart
FROM PBT_OPD_ICD9 a
LEFT JOIN
    OPM_PT_LOCAL b ON(b.op_hn=a.op_hn
    AND b.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPM_PT c ON(c.op_hn=a.op_hn)
LEFT JOIN
    OPT_ASSIGN d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn
    AND a.OP_VT_DATE=d.op_vt_date
    AND a.OP_VT_NO=d.op_vt_no
    AND a.OP_ASGN_DATE=d.op_asgn_date
    AND a.op_asgn_no=d.op_asgn_no)
LEFT JOIN
    PBM_ICD9 f ON(f.pb_icd9_cd=a.ICD9_DIAG_CD)
LEFT JOIN
    PBT_OPD_ICD10H G ON(G.PB_CMP_CD=D.PB_CMP_CD
    AND G.OP_HN=D.OP_HN
    AND G.OP_VT_DATE=D.OP_VT_DATE
    AND G.OP_VT_NO=D.OP_VT_NO
    AND G.OP_ASGN_DATE=D.OP_ASGN_DATE
    AND G.OP_ASGN_NO=D.OP_ASGN_NO)
    
    
select * from PBM_NATL where pb_natl_cd='048'

select * from PBM_RACE
    
select * from opm_pt where not pb_natl_cd in ('094', '99')


select --b.op_hn_local as HN,
a.OP_VT_DATE as visit_date, count(b.op_hn_local) as Count,--a.OP_VT_NO as visit_no,
d.pb_natl_des as natl_des
from OPT_VISIT a
left join opm_pt_local b on(a.PB_CMP_CD=b.PB_CMP_CD and a.OP_HN=b.op_hn)
left join opm_pt c on (a.OP_HN=c.op_hn)
left join PBM_NATL d on (c.pb_natl_cd=d.pb_natl_cd)
where (not c.pb_natl_cd in ('094', '99') ) and a.pb_cmp_cd='1' and a.OP_VT_DATE between '2015-01-01' and '2015-02-28'
group by a.OP_VT_DATE, d.pb_natl_des
order by a.OP_VT_DATE, d.pb_natl_des


select * from lbm_code where lb_cd like 'B024'


select * from syscat.views where viewname='V_LAB_NEW'

select * from V_LAB_NEW where pb_cmp_cd='1' and  fn_doc_type='002' and  fn_doc_no='2015037756'

select * from V_LAB_NEW where pb_cmp_cd='1' and  fn_doc_type='002' and  fn_doc_no='2015037756'

drop view V_LAB_NEW

CREATE view V_LAB_NEW
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        op_id_no,
        op_asgn_no,
        pb_req_no,
        lb_nhso_cd,
        LB_ALPHA_VAL,
        op_hn,
        OP_VT_DATE,
        OP_VT_NO
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    a.op_asgn_no,
    f.pb_req_no,
    q.lb_nhso_cd,
    z.LB_ALPHA_VAL,
    a.op_hn,
    a.OP_VT_DATE,
    a.OP_VT_NO
FROM FNT_RECEPT_HEAD a
LEFT JOIN
FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_type=b.FN_DOC_type)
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
    lbm_code q ON (q.lb_cd=f.pb_req_cd)
left join
    LBT_RESULT z on (z.pb_cmp_cd=a.pb_cmp_cd and z.lb_req_no=f.pb_req_no and z.lb_req_type=f.pb_modu_cd and z.lb_cd=q.lb_cd)--f.pb_req_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    and z.lb_it_type like '%1'
    --and not lb_lis_date is null
--order by q.lb_nhso_cd

select * from LBT_RESULT
                                                      8050

select * from IPT_VISIT where ip_cmp_cd='1' and ip_hn='2015009664'


select * from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2015009664'

update FNT_IP_KEEP set fn_amt=8050 where recno=8796121

2015037510    CTS HD

select * from XRT_HEAD where pb_cmp_cd='1' and xr_req_no='2015037510'

select * from XRT_DETAIL where pb_cmp_cd='1' and xr_req_no='2015037510'

update XRT_DETAIL set xr_pri=8050 where pb_cmp_cd='1' and xr_req_no='2015037510' and xr_cd='CTS HD' and xr_req_type='XRAY' and xr_grp='018'


select * from PHM_DRUG where ph_drug_cd='VARI-02'

select * from  PHM_DRUG where ph_drug_oppp<>'' and  ph_ptucode=''

select a.*, 'บริษัท โรงพยาบาลกล้วยน้ำไท  จำกัด' as op_cmp_des, '40 ปี 5 เดือน 9 วัน' as op_ages, '40 Years 5 Months 9 Days ' as op_ages_eng from prt_reg_card a where a.pb_cmp_cd='1' and a.pt_op_hn='2004028635'

select * from syscat.views where viewname='PRT_REG_CARD'

select op_vt_date, char(time(op_asgn_time), local) from opt_assign


CREATE view prt_reg_card
    (
        pb_cmp_cd,
        pt_op_hn,
        op_hn,
        op_hn_local,
        op_opd_card_date,
        pt_name,
        op_birth,
        pb_natl_des,
        op_addr,
        pb_ctry_des,
        op_ref_name,
        Addess,
        op_ref_addr1,
        op_ref_addr2,
        op_ref_tel,
        op_id_no,
        user_name,
        user_name_now,
        ar_name,
        ar_tel,
        op_sex,
        op_mry_sts,
        pb_reli_des,
        pb_occp_des,
        op_tel,
        op_bld_grp,
        op_bld_rh,
        op_allergy,
        barcode,
        pt_name_eng,
        now,
        fn_pay_des
    ) AS
SELECT
    b.pb_cmp_cd,
    a.op_hn AS pt_op_hn,
    substr(b.op_hn, 1, 4)||'-'||substr(b.op_hn, 5, 10) AS op_hn,
    substr(b.op_hn_local, 1, 4)||'-'||substr(b.op_hn_local, 5, 10) AS op_hn_local,
    (char(b.op_card_date, local)) AS op_opd_card_date,
    (a.pb_pfx_des||' '|| a.op_name||'  '||a.op_sname) AS pt_name,
    (char(date(a.op_birth), local)) AS op_birth,
    (
    SELECT
        pb_natl_des
    FROM pbm_natl
    WHERE pb_natl_cd=a.pb_natl_cd
    ) AS pb_natl_des,
    (a.op_addr ||' '||c.pb_dist_des||' '||d.pb_ampr_des||'  '|| g.pb_prov_des||' '|| a.pb_post_cd) AS op_addr,
    f.pb_ctry_des,
    a.op_ref_name,
    (a.op_ref_addr1 ||' '||a.OP_REF_ADDR2) AS Addess,
    a.op_ref_addr1,
    a.OP_REF_ADDR2,
    a.OP_REF_TEL,
    a.op_id_no,
    (i.pb_pfx_des||' '||i.em_name||' '||i.em_sname) AS user_name,
    (s.pb_pfx_des||' '||s.em_name||' '||s.em_sname) AS user_name_now,
    (j.name1) AS ar_name,
    (j.TELEPHONE)AS ar_tel,
    a.op_sex,
    a.op_mry_sts,
    k.pb_reli_des,
    l.pb_occp_des,
    a.op_tel,
    a.op_bld_grp,
    a.op_bld_rh,
    a.op_allergy,
    (a.op_hn||' '||a.OP_NAME_ENG||' '||a.OP_SNAME_ENG) AS barcode,
    (a.OP_NAME_ENG||'  '||a.OP_SNAME_ENG) AS pt_name_eng,
    current timestamp as now,
    m.fn_pay_des
FROM opm_pt a
LEFT JOIN
    opm_pt_local b ON(b.op_hn=a.op_hn)
LEFT JOIN
    pbm_dist c ON(c.pb_dist_cd=a.pb_dist_cd
    AND c.pb_ampr_cd=a.pb_ampr_cd
    AND c.pb_prov_cd=a.pb_prov_cd
    AND c.pb_ctry_cd=a.pb_ctry_cd)
LEFT JOIN
    pbm_ampr d ON(d.pb_ampr_cd=a.pb_ampr_cd
    AND d.pb_prov_cd=a.pb_prov_cd
    AND d.pb_ctry_cd=a.pb_ctry_cd)
LEFT JOIN
    pbm_prov g ON(g.pb_prov_cd=a.pb_prov_cd
    AND g.pb_ctry_cd=a.pb_ctry_cd)
LEFT JOIN
    pbm_ctry f ON(f.pb_ctry_cd=a.pb_ctry_cd)
LEFT JOIN
    scm_user_detail h ON(h.pb_user=a.pb_user_create
    AND h.pb_cmp_cd=b.pb_cmp_cd)
LEFT JOIN
    emm_employee i ON(i.em_cd=h.em_cd
    AND i.em_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    scm_user_detail n ON(n.pb_user=a.pb_user_now
    AND n.pb_cmp_cd=b.pb_cmp_cd)
LEFT JOIN
    emm_employee s ON(s.em_cd=n.em_cd
    AND s.em_cmp_cd=n.pb_cmp_cd)
LEFT JOIN
    bcar j ON(j.code=a.ar_code)
LEFT JOIN
    pbm_reli k ON(k.pb_reli_cd=a.pb_reli_cd)
LEFT JOIN
    pbm_occp l ON(l.pb_occp_cd=a.pb_occp_cd)
left join fnm_pay m on(m.fn_pay_cd=a.fn_pay_cd)


select * from opt_assign where pb_cmp_cd='1' and op_hn='2004028635' order by pb_now desc FETCH FIRST 2 ROWS ONLY

select * from FNM_PAY

select * from opt_assign a

select b.fn_pay_des, a.op_chief  from opt_assign a
left join FNM_PAY b on(a.FN_PAY_CD=b.fn_pay_cd)
where a.pb_cmp_cd='1' and a.op_hn='2004028635' and a.op_vt_date='2015-11-01'


select * from SYSCAT.PROCEDURES where procname='LOGIN_CREDIT';


CREATE PROCEDURE DB2ADMIN.LOGIN_CREDIT(
IN CMP_CD VARCHAR(20), IN USER_NAME VARCHAR(20), IN USER_PASSWD VARCHAR(20),
OUT PB_CMP_CD VARCHAR(20), OUT EM_CD VARCHAR(20), OUT EM_CMP_CD VARCHAR(20),
OUT DFT_CMP_CD VARCHAR(20), OUT DFT_DEP_CD VARCHAR(20), OUT DFT_DEP_DES VARCHAR(50), OUT PB_USER_TYPE VARCHAR(20),
OUT USER_DES VARCHAR(50), OUT USER_DES_E VARCHAR(50), OUT PB_CMP_DES_ENG VARCHAR(50),
OUT PB_REG_STS VARCHAR(20), OUT PB_FINOPD_STS VARCHAR(20), OUT PB_FINIPD_STS VARCHAR(20),
OUT PB_ICD109_STS VARCHAR(20), OUT PB_CREDIT_STS VARCHAR(20))
BEGIN ATOMIC
  DECLARE FPB_CMP_CD VARCHAR(20) DEFAULT '';
  DECLARE FEM_CD VARCHAR(20) DEFAULT '';
  DECLARE FEM_CMP_CD VARCHAR(20) DEFAULT '';
  DECLARE FDFT_CMP_CD VARCHAR(20) DEFAULT '';
  DECLARE FDFT_DEP_CD VARCHAR(20) DEFAULT '';
  DECLARE FDFT_DEP_DES VARCHAR(50) DEFAULT '';
  DECLARE FPB_USER_TYPE VARCHAR(20) DEFAULT '';
  DECLARE FUSER_DES VARCHAR(50) DEFAULT '';
  DECLARE FUSER_DES_E VARCHAR(50) DEFAULT '';
  DECLARE FPB_CMP_DES_ENG VARCHAR(50) DEFAULT '';
  DECLARE FPB_REG_STS VARCHAR(20) DEFAULT '';
  DECLARE FPB_FINOPD_STS VARCHAR(20) DEFAULT '';
  DECLARE FPB_FINIPD_STS VARCHAR(20) DEFAULT '';
  DECLARE FPB_ICD109_STS VARCHAR(20) DEFAULT '';
  DECLARE FPB_CREDIT_STS VARCHAR(20) DEFAULT '';
  SELECT B.PB_CMP_CD, B.EM_CD, B.EM_CMP_CD,
  B.DFT_CMP_CD, B.DFT_DEP_CD, E.PB_DEP_DES, A.PB_USER_TYPE,
  (C.PB_PFX_DES||' '||C.EM_NAME||' '||C.EM_SNAME) AS USER_DES,
  (C.EM_PFX_DES_ENG||' '||C.EM_NAME_ENG||' '||C.EM_SNAME_ENG) AS USER_DES_E,
  D.PB_CMP_DES_ENG,
  B.PB_REG_STS, B.PB_FINOPD_STS, B.PB_FINIPD_STS,
  B.PB_ICD109_STS, B.PB_CREDIT_STS
  INTO FPB_CMP_CD, FEM_CD, FEM_CMP_CD,
    FDFT_CMP_CD, FDFT_DEP_CD, FDFT_DEP_DES, FPB_USER_TYPE,
	FUSER_DES, FUSER_DES_E, FPB_CMP_DES_ENG,
	FPB_REG_STS, FPB_FINOPD_STS, FPB_FINIPD_STS,
	FPB_ICD109_STS, FPB_CREDIT_STS
  FROM SCM_USER A
  INNER JOIN SCM_USER_DETAIL B ON (A.PB_USER=B.PB_USER)
  INNER JOIN EMM_EMPLOYEE C ON (C.EM_CMP_CD=B.EM_CMP_CD AND C.EM_CD=B.EM_CD)
  INNER JOIN PBM_CMP D ON (D.PB_CMP_CD=B.PB_CMP_CD)
  INNER JOIN PBM_DEPART E ON (E.PB_DEP_CD=B.DFT_DEP_CD AND E.PB_DEP_CMP_CD=B.PB_CMP_CD)
  WHERE B.PB_CMP_CD = CMP_CD
  AND A.PB_USER = USER_NAME
  AND A.PB_USER_PWD = USER_PASSWD
  AND A.PB_USER_TYPE <> 'USERTYPE2';

  IF FPB_CMP_CD<>'' THEN
	if FPB_CMP_CD is null then
      SET PB_CMP_CD = '';
    else
      SET PB_CMP_CD = FPB_CMP_CD;
    end if ;

    if FEM_CD is null then
      SET EM_CD = '';
	else
      SET EM_CD = FEM_CD;
    end if;

    if FEM_CMP_CD is null then
       SET EM_CMP_CD = '';
    else
       SET EM_CMP_CD = FEM_CMP_CD;
    end if;

	if  FDFT_CMP_CD is null then
	  SET DFT_CMP_CD = '';
	else
      SET DFT_CMP_CD = FDFT_CMP_CD;
    end if;

    if FDFT_DEP_CD is null then
      SET DFT_DEP_CD = '';
	else
      SET DFT_DEP_CD = FDFT_DEP_CD;
    end if;

    if  FDFT_DEP_DES is null then
      SET DFT_DEP_DES = '';
    else
      SET DFT_DEP_DES = FDFT_DEP_DES;
    end if;

    if FPB_USER_TYPE is null then
      SET PB_USER_TYPE = '';
    else
      SET PB_USER_TYPE = FPB_USER_TYPE;
    end if;

    if  FUSER_DES is null then
      SET USER_DES = '';
    else
      SET USER_DES = FUSER_DES;
    end if;

    if FUSER_DES_E is null then
      SET USER_DES_E = '';
    else
      SET USER_DES_E = FUSER_DES_E;
    end if;

    if FPB_CMP_DES_ENG is null then
      SET PB_CMP_DES_ENG = '';
    else
      SET PB_CMP_DES_ENG = FPB_CMP_DES_ENG;
    end if;

    if  FPB_REG_STS is null then
      SET PB_REG_STS = '';
    else
      SET PB_REG_STS = FPB_REG_STS;
    end if;

    if FPB_FINOPD_STS is null then
      SET PB_FINOPD_STS = '';
    else
      SET PB_FINOPD_STS = FPB_FINOPD_STS;
    end if;

    if FPB_FINIPD_STS is null then
      SET PB_FINIPD_STS = '';
    else
      SET PB_FINIPD_STS = FPB_FINIPD_STS;
    end if;

    if FPB_ICD109_STS is null then
      SET PB_ICD109_STS = '';
    else
      SET PB_ICD109_STS = FPB_ICD109_STS;
    end if;

    if FPB_CREDIT_STS is null then
      SET PB_CREDIT_STS = '';
    else
      SET PB_CREDIT_STS = FPB_CREDIT_STS;
    end if;
  ELSE
    SET PB_CMP_CD = '';
    SET EM_CD = '';
    SET EM_CMP_CD = '';
    SET DFT_CMP_CD = '';
    SET DFT_DEP_CD = '';
    SET DFT_DEP_DES = '';
    SET PB_USER_TYPE = '';
    SET USER_DES = '';
    SET USER_DES_E = '';
    SET PB_CMP_DES_ENG = '';
    SET PB_REG_STS = '';
    SET PB_FINOPD_STS = '';
    SET PB_FINIPD_STS = '';
    SET PB_ICD109_STS = '';
    SET PB_CREDIT_STS = '';
  END IF;
END


select * from SCM_USER_DETAIL where pb_user='khs' and pb_cmp_cd='1';

update SCM_USER_DETAIL set pb_credit_sts='1' where pb_user='khs' and pb_cmp_cd='1';

alter table SCM_USER_DETAIL add pb_credit_sts varchar(20) default '';

select * from syscat.views where viewname='V_FIN_BCAR';

drop view V_FIN_BCAR;

CREATE view V_FIN_BCAR
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_doc_date,
        fn_doc_no,
        op_hn_local,
        op_hn,
        pb_pfx_des,
        op_name,
        op_sname,
        pt_name,
        FN_PAID,
        FN_DISC,
        FN_SEND1,
        FN_SEND2,
        FN_SEND3,
        FN_PAY_CD,
        FN_PAY_DES,
        AR_CD,
        AR_des,
        IP_AN,
        FN_DOC_DES,
        IDX_HNO,
        PB_NOW,
        FN_PAY
    )AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_date,
    a.fn_doc_no,
    b.op_hn_local,
    a.op_hn,
    c.pb_pfx_des,
    c.op_name,
    c.op_sname,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS pt_name,
    (
    SELECT
        sum(FN_PAID_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_PAID,
    (
    SELECT
        sum(FN_DISC_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_DISC,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    ) AS FN_SEND1,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    )AS FN_SEND2,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'ยังไม่ได้เข้าบัญชี'
        ELSE 'เข้าบัญชีแล้ว'
    END
    ) AS FN_SEND3,
    a.fn_pay_cd,
    e.fn_pay_des,
    a.AR_CD,
    f.name1 as AR_des,
    a.IP_AN,
    d.FN_DOC_DES,
    a.IDX_HNO,
    a.PB_NOW,
    (
        (
        SELECT
            sum(FN_PAID_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
        +
        (
        SELECT
            sum(FN_DISC_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
    ) AS FN_PAY
FROM fnt_recept_head a
LEFT JOIN
    opm_pt_local b ON(b.PB_CMP_CD=a.PB_CMP_CD
    AND b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    FNM_DOCUMENT_TYPE d ON(d.FN_DOC_TYPE=a.fn_doc_type)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
left join
    bcar f on (f.code=a.ar_cd)
WHERE a.FN_PAY_STS<>'CANCEL'


select length(fn_cd) from BCARTransform


select * from BCARTransform

SELECT
    b.bc_cd,
    b.cb_sts,
    b.FN_CD,
    sum(a.FN_PAID_AMT) AS FN_PAID
FROM fnt_recept_detail a
INNER JOIN
    fnt_recept_head c ON(c.FN_DOC_NO=a.fn_doc_no
    AND c.FN_DOC_TYPE=a.fn_doc_type
    AND c.PB_CMP_CD=a.PB_CMP_CD)
INNER JOIN
    BCARTransform b ON(a.FN_CD=b.FN_CD
    AND a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_type=b.fn_doc_type)
--    AND b.sts='Y')
WHERE a.fn_doc_no='2016017155'
    AND a.fn_doc_type='002'
    AND a.PB_CMP_CD='1'
    AND b.IO_STS='O'
GROUP BY b.bc_cd,
    b.cb_sts,
    b.FN_CD
ORDER BY b.FN_CD,
    b.CB_STS desc
    
select * from fnt_recept_detail where fn_doc_no='2016017155'
    AND fn_doc_type='002'
    AND PB_CMP_CD='1'
    
    
select * from BCARTransform where fn_cd='110103'
