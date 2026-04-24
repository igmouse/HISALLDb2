--drop view v_jci_doctor_er;

create view v_jci_doctor_er
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)


create view v_jci_claim_opd
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)


create view v_jci_aia_month
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address, d.op_sex
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)


select * from syscat.views where viewname like 'V_JCI%'

select * from opm_pt

select * from opt_assign

select * from opm_pt

select * from syscat.functions where funcschema='DB2ADMIN' and funcname like 'F_%'

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2017007903';

update ipt_visit set ip_dischr_type_cd='A', ip_dischr_sts_cd='B' where ip_cmp_cd='1' and ip_an='2017007903';

update ipt_visit set ip_dischr_type_cd='A', ip_dischr_sts_cd='B' where ip_cmp_cd='1' and ip_an='2017007899';

update ipt_visit set ip_dischr_type_cd='A', ip_dischr_sts_cd='B' where ip_cmp_cd='1' and ip_an='2017009451';

drop view v_jci_doctor_er;
drop view v_jci_claim_er;
drop view v_jci_aia_grp;
drop view v_jci_aia_month;
drop view v_jci_claim_opd;

create view v_jci_doctor_er
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)

create view v_jci_claim_er
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)

create view v_jci_aia_grp
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address, d.op_sex,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)

create view v_jci_aia_month
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address, d.op_sex,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)

create view v_jci_claim_opd
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)



--select distinct ph_drug_cd, ph_tradname, ph_dir_des from table(f_drug_opd_summery('1', '2017000001', date('2017', date(')+QtdBDMY_WO_TIME(VisitDate, '))) as a order by a.PH_DRUG_CD desc

select * from syscat.views where viewname='ASSIGNSLIP3'

CREATE view AssignSlip3
    (
        PB_CMP_CD,
        OP_HN,
        OP_VT_NO,
        OP_VT_DATE,
        OP_ASGN_NO,
        OP_ASGN_DATE,
        SCAN,
        DR_DES,
        dep_des,
        RIGTH_DES,
        OP_ASGN_DATETIME,
        PtName,
        op_hn_local_Show,
        op_hn_local,
        op_birth,
        op_birth_show,
        ToDate,
        QRCode,
        op_sex,
        ph_combname,
        op_id_no
    ) AS
SELECT
    a.PB_CMP_CD,
    a.OP_HN,
    a.OP_VT_NO,
    a.OP_VT_DATE,
    a.OP_ASGN_NO,
    a.OP_ASGN_DATE,
    case when f_card_count1(a.PB_CMP_CD, a.OP_HN)>0 then 'SCAN' else '' end as SCAN,
    F_DRDES(a.DR_CMP_CD, a.DR_CD) AS DR_DES,
    F_departDES(a.PB_DEP_CMP_CD, a.PB_DEP_CD) AS dep_des,
    F_RIGTHDES(a.FN_PAY_CD) AS RIGTH_DES,
    char(a.OP_ASGN_DATE, local)||' '||char(a.OP_ASGN_TIME, local) AS OP_ASGN_DATETIME,
    b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname AS PtName,
    F_HN_CONVERT(c.op_hn_local) AS op_hn_local_Show,
    c.op_hn_local,
    b.op_birth,
    char(date(b.op_birth), local) AS op_birth_show,
    current date AS ToDate,--b.pb_pfx_des, b.op_name, b.op_sname
    FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 14) AS QRCode,
    b.op_sex,
    f_allergy1(a.op_hn) as ph_combname,
    b.op_id_no
FROM OPT_ASSIGN a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(a.PB_CMP_CD=c.PB_CMP_CD
    AND a.OP_HN=c.op_hn)



select * from syscat.tables where tabschema='DB2ADMIN' and type='T' and tabname like '%TYPE%'

select * from opm_type

insert into opm_type(description, description1, status, order_number, code)values('Claim', 'Claim', '', 23, '23')


drop view v_ipd_user;

create view v_ipd_user
as
select a.pb_cmp_cd, c.op_hn_local, (b.op_name||'  '||b.op_sname) as pt_name, a.icd10_adj_rwt, a.PB_USER_CREATE, a.PB_NOW, F_USER_NOW(a.pb_user_create, a.PB_CMP_CD) as user from PBT_IPD_ICD10H a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join opm_pt_local c on(c.OP_HN=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd)
--where a.pb_cmp_cd='1' and a.pb_user_create='E600059' and a.pb_now between '2017-10-20 00:00:00' and '2017-11-20 23:59:59'
--order by a.pb_now

drop view v_opd_user;

create view v_opd_user
as
select a.pb_cmp_cd, c.op_hn_local, (b.op_name||'  '||b.op_sname) as pt_name, a.icd10_dr_cd, a.PB_USER_CREATE, a.PB_NOW, F_USER_NOW(a.pb_user_create, a.PB_CMP_CD) as user from PBT_OPD_ICD10H a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join opm_pt_local c on(c.OP_HN=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd)
--where a.pb_cmp_cd='1' and a.pb_user_create='E600059' and a.pb_now between '2017-10-20 00:00:00' and '2017-11-20 23:59:59'
--order by a.pb_now


select * from PBT_OPD_ICD10H

select * from PBT_OPD_ICD10H where pb_cmp_cd='1' and pb_user_create='E590044'


select * from PBT_IPD_ICD10H where pb_cmp_cd='1' and pb_user_create='E590044'


select * from v_ipd_user where pb_cmp_cd='1' and pb_now between '2017-10-20 00:00:00' and '2017-11-20 23:59:59' and pb_user_create='E600314' order by pb_now

select * from FNT_RECEPT_HEAD where pb_cmp_cd='27' and fn_doc_no='2017000102' and fn_doc_type='009'

select * from fnm_extraacc where pb_cmp_cd='27' and op_hn='2017000102'

select * from fnm_extraacc where pb_cmp_cd='27' and op_hn='2017000102'

update fnm_extraacc set op_name='ดีแคทลอน (ประเทศไทย) จำกัด (สำนักงานใหญ่)' where pb_cmp_cd='27' and op_hn='2017000102';

???????? (?????????) ????? ????00001


select * from syscat.views where viewname like 'V_JCI_%';

select * from opm_pt

drop view v_jci_doctor_er;

create view v_jci_doctor_er
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode, d.op_sex
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)

drop view v_jci_claim_er;

create view v_jci_claim_er
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode, d.op_sex
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)

drop view v_jci_aia_grp;

create view v_jci_aia_grp
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address, d.op_sex,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)

drop view v_jci_aia_month;

create view v_jci_aia_month
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address, d.op_sex,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)


drop view v_jci_claim_opd;

create view v_jci_claim_opd
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode, d.op_sex
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)

