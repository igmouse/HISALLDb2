select distinct op_vt_date from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST';

select * from opm_pt_local where pb_cmp_cd='50' and op_hn_local='2016035952';

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_hn='2016101403';


select * from opm_pt_local where pb_cmp_cd='50' and op_hn_local='2016035987';

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_hn='2016101438';


select * from opm_pt_local where pb_cmp_cd='50' and op_hn_local='2016035984';

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_hn='2016101435';
                                                            \
                                                            
select * from opm_pt_local where pb_cmp_cd='50' and op_hn_local='2016035984';

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_hn='2016101435';
                                                            
                                                            
select * from opm_pt_local where pb_cmp_cd='50' and op_hn_local='2016035986';

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_hn='2016101437';


select * from opm_pt_local where pb_cmp_cd='50' and op_hn_local='2016035984';

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_hn='2016101435';


select * from opm_pt_local where pb_cmp_cd='50' and op_hn_local='2016037895';
select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_hn='2016103369';

select count(*) from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_pulse< 100 and op_bld_up< 100 and op_bld_dn<100  and op_pulse<> 0

select * from OPM_PT

-------------------------

select a.op_ckup_emp_seq as seq, b.op_hn_local as hn, c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname as ptname,
a.op_weight as weight, a.op_hight as height, a.op_bld_up as sys, a.op_bld_dn as dia, a.op_pulse as pulse
from opt_visit a
left join OPM_PT_LOCAL b on(a.PB_CMP_CD=b.pb_cmp_cd and a.OP_HN=b.op_hn)
left join OPM_PT c on(c.OP_HN=a.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location='HGST' --and a.op_pulse<=120
and a.op_bld_up<=90 and a.op_bld_dn<=60 and a.op_pulse>0;-- and b.op_hn_local='2016031850';


select a.op_ckup_emp_seq as seq, b.op_hn_local as hn, c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname as ptname,
a.op_weight as weight, a.op_hight as height, a.op_bld_up as sys, a.op_bld_dn as dia, a.op_pulse as pulse
from opt_visit a
left join OPM_PT_LOCAL b on(a.PB_CMP_CD=b.pb_cmp_cd and a.OP_HN=b.op_hn)
left join OPM_PT c on(c.OP_HN=a.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location='HGST' --and a.op_pulse<=120
and a.op_bld_up<=90 and a.op_bld_dn<=60; --and a.op_pulse>0;-- and b.op_hn_local='2016031850';



select a.op_ckup_emp_seq as seq, b.op_hn_local as hn, c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname as ptname,
a.op_weight as weight, a.op_hight as height, a.op_bld_up as sys, a.op_bld_dn as dia, a.op_pulse as pulse
from opt_visit a
left join OPM_PT_LOCAL b on(a.PB_CMP_CD=b.pb_cmp_cd and a.OP_HN=b.op_hn)
left join OPM_PT c on(c.OP_HN=a.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location='HGST' --and a.op_pulse<=120
and a.op_bld_up>170 and a.op_bld_dn>120 --and a.op_pulse>0;-- and b.op_hn_local='2016031850';


select a.op_ckup_emp_seq as seq, b.op_hn_local as hn, c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname as ptname,
a.op_weight as weight, a.op_hight as height, a.op_bld_up as sys, a.op_bld_dn as dia, a.op_pulse as pulse
from opt_visit a
left join OPM_PT_LOCAL b on(a.PB_CMP_CD=b.pb_cmp_cd and a.OP_HN=b.op_hn)
left join OPM_PT c on(c.OP_HN=a.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location='HGST' --and a.op_pulse<=120
and a.op_bld_up<=90 and a.op_bld_dn<=60; --and a.op_pulse>0;-- and b.op_hn_local='2016031850';



select a.op_ckup_emp_seq as seq, b.op_hn_local as hn, c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname as ptname,
a.op_weight as weight, a.op_hight as height, a.op_bld_up as sys, a.op_bld_dn as dia, a.op_pulse as pulse
from opt_visit a
left join OPM_PT_LOCAL b on(a.PB_CMP_CD=b.pb_cmp_cd and a.OP_HN=b.op_hn)
left join OPM_PT c on(c.OP_HN=a.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location='HGST' and a.op_pulse>120 and a.op_bld_up<=90 and a.op_bld_dn<=60 and a.op_pulse>0;


select a.op_ckup_emp_seq as seq, b.op_hn_local as hn, c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname as ptname,
a.op_weight as weight, a.op_hight as height, a.op_bld_up as sys, a.op_bld_dn as dia, a.op_pulse as pulse
from opt_visit a
left join OPM_PT_LOCAL b on(a.PB_CMP_CD=b.pb_cmp_cd and a.OP_HN=b.op_hn)
left join OPM_PT c on(c.OP_HN=a.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location='HGST' and a.op_pulse<=120 and a.op_bld_up<=90 and a.op_bld_dn<=60;


select a.op_ckup_emp_seq as seq, b.op_hn_local as hn, c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname as ptname,
a.op_weight as weight, a.op_hight as height, a.op_bld_up as sys, a.op_bld_dn as dia, a.op_pulse as pulse
from opt_visit a
left join OPM_PT_LOCAL b on(a.PB_CMP_CD=b.pb_cmp_cd and a.OP_HN=b.op_hn)
left join OPM_PT c on(c.OP_HN=a.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location='HGST' and a.op_pulse<=120 and a.op_bld_up>=170 and a.op_bld_dn>=100 and a.op_pulse>0;


select a.op_ckup_emp_seq as seq, b.op_hn_local as hn, c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname as ptname,
a.op_weight as weight, a.op_hight as height, a.op_bld_up as sys, a.op_bld_dn as dia, a.op_pulse as pulse
from opt_visit a
left join OPM_PT_LOCAL b on(a.PB_CMP_CD=b.pb_cmp_cd and a.OP_HN=b.op_hn)
left join OPM_PT c on(c.OP_HN=a.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location='HGST' and a.op_pulse<=120 and a.op_bld_up>=170 and a.op_bld_dn>=100 and a.op_pulse>0;

select op_ckup_emp_seq , op_hn, op_weight, op_hight, op_bld_up, op_bld_dn, op_pulse from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_pulse<=120 and op_bld_up<=90 and op_bld_dn<=60 and op_pulse>0;

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_pulse<=120 and op_bld_up<=90 and op_bld_dn<=60 and op_pulse>0;


select b.lb_req_seq, a.* from opt_visit a
left join LBT_HEAD b on(a.PB_CMP_CD=b.PB_CMP_CD and a.OP_VT_DATE=b.op_vt_date and a.OP_VT_NO=b.op_vt_no and a.OP_HN=b.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location='HGST' and a.op_pulse<=120 and a.op_bld_up<=90 and a.op_bld_dn<=60 and a.op_pulse<>0;

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_pulse<=120 and op_bld_up<=90 and op_bld_dn<=60 and op_pulse<>0;

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_pulse<120 and op_bld_up<90 and op_bld_dn<60  --and op_pulse<> 0

select count(*) from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_pulse< 120 and op_bld_up< 90 and op_bld_dn<60;  --and op_pulse<> 0

select count(*) from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_pulse=0 and op_bld_dn=0 and op_bld_up=0;


select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_pulse=0;

select count(*) from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_pulse< 120 and op_bld_up>= 170 and op_bld_dn>=100 --and op_pulse<> 0


select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_hn='201';

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location='HGST' and op_bld_up=140 and op_bld_dn=86;

select distinct op_vt_date from opt_visit where pb_cmp_cd='50' and op_ckup_location like '%WDT%';

select count(*) from opt_visit where pb_cmp_cd='50' and op_ckup_location like '%WDT%' and op_bmi=0;

select count(*) from opt_visit where pb_cmp_cd='50' and op_ckup_location = 'HGST' and op_bmi=0;

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location like '%WDT%' and op_bmi=0 and op_vt_date='2016-09-02';

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location like '%WDT%' and op_hight<=140 and op_hight>0;

select * from opt_visit where pb_cmp_cd='50' and op_ckup_location like '%WDT%' and op_hn='2016082860'

select * from LBT_HEAD where pb_cmp_cd='50' and  op_vt_date='2016-09-02' and lb_req_seq=8924;

2016082860

-------------------------------------

select c.op_hn_local as hn, b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname as ptname, a.op_weight as weight, a.OP_HIGHT as hight, a.OP_BLD_UP as SYS, a.OP_BLD_DN as DIA, a.OP_PULSE as PUL from opt_visit a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join opm_pt_local c on(a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location like '%WDT%'


select c.op_hn_local as hn, b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname as ptname, a.op_weight as weight, a.OP_HIGHT as hight, a.OP_BLD_UP as SYS, a.OP_BLD_DN as DIA, a.OP_PULSE as PUL from opt_visit a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join opm_pt_local c on(a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location like 'HGST'

and --a.op_vt_date='2016-09-01' and
a.op_hight<=140 and a.op_hight>0;

order by c.op_hn_local

select count(*)
from opt_visit a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join opm_pt_local c on(a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location like '%WDT%' and op_vt_date='2016-09-01'

select c.op_hn_local as hn, b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname as ptname, a.op_weight as weight, a.OP_HIGHT as hight from opt_visit a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join opm_pt_local c on(a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location like '%WDT%' --and op_vt_date='2016-09-02'
order by c.op_hn_local

select count(*)
from opt_visit a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join opm_pt_local c on(a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location like '%WDT%' and op_vt_date='2016-09-02'


select * from OPT_VISIT where pb_cmp_cd='50' and op_ckup_location like 'HGST'

select c.op_hn_local as hn, b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname as ptname, a.op_weight as weight, a.OP_HIGHT as hight from opt_visit a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join opm_pt_local c on(a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
where a.pb_cmp_cd='50' and a.op_ckup_location like 'HGST'
order by c.op_hn_local

--and a.op_vt_date='2016-09-01' anda.op_hight<=140 and a.op_hight>0;


-------------------------------------



select * from opt_visit where pb_cmp_cd='50' and op_ckup_location like 'HGST' and op_hight<=130 and op_hight>0;

select * from opt_visit  where pb_cmp_cd='50' and op_ckup_location like '%WDT%'
   --AND (op_weight>0 and op_weight<=300)
    AND (op_hight>=200);

select * from opt_visit  where pb_cmp_cd='50' and op_ckup_location like '%WDT%'
   --AND (op_weight>0 and op_weight<=300)
    AND (op_hight<0);

select * from opt_visit  where pb_cmp_cd='50' and op_ckup_location like '%WDT%'
   --AND (op_weight>0 and op_weight<=300)
    AND (op_weight>=150);

select * from opt_visit  where pb_cmp_cd='50' and op_ckup_location like '%WDT%'
   --AND (op_weight>0 and op_weight<=300)
    AND (op_weight<0);


select * from opt_visit  where pb_cmp_cd='50' and op_ckup_location like '%WDT%'
   --AND (op_weight>0 and op_weight<=300)
    AND (op_weight>=150);

select * from opt_visit  where pb_cmp_cd='50' and op_ckup_location like '%WDT%'
   --AND (op_weight>0 and op_weight<=300)
    AND (op_weight>0) and op_hight=0;

select * from opt_visit  where pb_cmp_cd='50' and op_ckup_location like '%WDT%'
   --AND (op_weight>0 and op_weight<=300)
    AND (op_weight=0) and op_hight>0;


select * from opt_visit  where pb_cmp_cd='50' and op_ckup_location like '%WDT%'
   --AND (op_weight>0 and op_weight<=300)
    AND (op_weight<=25 and op_weight>0);

select * from opt_visit  where pb_cmp_cd='50' and op_ckup_location like '%WDT%'
   --AND (op_weight>0 and op_weight<=300)
    AND (op_hight<=2 and op_hight>0);

--update opt_visit set op_hight= op_hight*100 where pb_cmp_cd='50' and op_ckup_location like '%WDT%'
--    AND (op_hight<=2 and op_hight>0);

UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    AND op_ckup_location='HGST'
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;      --710

select * from opt_visit where pb_cmp_cd='50' and op_vt_date='2017-10-25';

UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2016-09-01'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;

UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2016-09-02'
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;

    AND (op_weight>0 and op_weight<=300)
    AND (op_hight>100 and op_hight<=200);



UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2016-09-03'
    AND op_weight>0
    AND op_hight>0;
    --AND op_bmi=0
    -- AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200);

UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2017-10-17'
    AND op_weight>0
    AND op_hight>0
    and round(op_weight/((op_hight/100)*(op_hight/100)), 1)<=200;


select round(op_weight/((op_hight/100)*(op_hight/100)), 2)
from opt_visit
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2017-10-07'
    AND op_weight>0
    AND op_hight>0
    --and round(op_weight/((op_hight/100)*(op_hight/100)), 1)>0
    ;


select * from opt_visit WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2017-10-07'
    AND op_weight>0
    AND op_hight>0;

select * from PBT_OPD_ICD10H

select * from PBT_OPD_ICD9

select * from ORT_HEAD where pb_cmp_cd='1' and op_vt_date='2015-11-01'

select * from PBT_IPD_ICD9

select * from PBT_IPD_ICD10H

select * from IPT_VISIT

select * from PBM_ICD9

select * from PBM_ICD10

select * from PBM_DEPART

select * from EMM_EMPLOYEE

select * from opm_pt

select * from PBM_NATL where pb_natl_cd='094'

select * from PBT_IPD_ICD10d

select * from PBT_IPD_ICD10h

select * from syscat.functions where funcschema='DB2ADMIN'

drop view v_icd9_or;

drop view v_icd10_diagnosis;


create view v_icd9_or
as
select a.PB_CMP_CD, e.ip_dischr_date, b.op_hn_local as HN, e.ip_an as AN, a.icd9_date as ProcedureDate, a.ICD9_DIAG_CD as Icd9Code, f.pb_icd9_des as Icd9desc,
g.pb_dep_des as RequestLocation, d.or_type_sts as Major_minor, a.icd9_dr_cd as main_surgoen_code, h.pb_pfx_des||' '||h.em_name||'  '||h.em_sname as main_surgeon,
timestampdiff(256, char(current timestamp - c.op_birth)) as ages, c.op_sex as Sex,
case when c.op_thai_sts='THAI' then 'ไทย' else 'ต่างชาติ' end as NationDesc,
i.pb_natl_des as NationGroup, 'Thailand' as Customertype
from PBT_IPD_ICD9 a
left join IPT_VISIT e on (a.PB_CMP_CD=e.IP_CMP_CD and a.IP_AN=e.ip_an)
left join opm_pt_local b on (a.PB_CMP_CD=b.pb_cmp_cd and e.op_hn=b.op_hn)
left join ORT_HEAD d on (a.PB_CMP_CD=d.PB_CMP_CD and a.IP_AN=d.ip_an)
left join opm_pt c on(e.OP_HN=c.op_hn)
left join PBM_ICD9 f on (f.pb_icd9_cd=a.icd9_diag_cd)
left join PBM_DEPART g on (d.pb_dep_cmp_cd=g.pb_dep_cd)
left join EMM_EMPLOYEE h on(h.em_cmp_cd=a.pb_cmp_cd and h.em_cd=a.icd9_dr_cd)
left join PBM_NATL i on(i.pb_natl_cd=c.pb_natl_cd)

where a.PB_CMP_CD='1' and e.ip_dischr_date between '2016-10-10' and '2016-10-10'
order by e.ip_an
--left join

create view   v_icd10_diagnosis
as
select a.PB_CMP_CD, e.ip_dischr_date, b.op_hn_local as HN, e.ip_an as AN, --e.ip_adm_date+e.ip_adm_time, e.ip_dischr_date+e.ip_dischr_time,
case when a.ICD10_TYPE=1 then 'Main' else 'Comorbidity' end as main, a.ICD10_DIAG_CD,
f.pb_icd10_des, g.icd10_dr_cd, F_DRDES(a.PB_CMP_CD, g.icd10_dr_cd) as dr_des
--a. as main_surgoen_code,
--h.pb_pfx_des||' '||h.em_name||'  '||h.em_sname as main_surgeon,
--timestampdiff(256, char(current timestamp - c.op_birth)) as ages, c.op_sex as Sex,
--case when c.op_thai_sts='THAI' then 'ไทย' else 'ต่างชาติ' end as NationDesc
--g.pb_natl_des as NationGroup, 'Thailand' as Customertype
from PBT_IPD_ICD10d a
left join IPT_VISIT e on (a.PB_CMP_CD=e.IP_CMP_CD and a.IP_AN=e.ip_an)
left join opm_pt_local b on (a.PB_CMP_CD=b.pb_cmp_cd and e.op_hn=b.op_hn)
--left join ORT_HEAD d on (a.PB_CMP_CD=d.PB_CMP_CD and a.IP_AN=d.ip_an)
left join opm_pt c on(e.OP_HN=c.op_hn)
left join PBM_ICD10 f on (f.pb_icd10_cd=a.icd10_diag_cd)
left join PBT_IPD_ICD10h g on (g.pb_cmp_cd=a.pb_cmp_cd and g.ip_an=a.ip_an)
--left join PBM_DEPART g on (d.pb_dep_cmp_cd=g.pb_dep_cd)
--left join EMM_EMPLOYEE h on(h.em_cmp_cd=a.pb_cmp_cd and h.em_cd=a.icd9_dr_cd)
--left join PBM_NATL g on(g.pb_natl_cd=c.pb_natl_cd)

where a.PB_CMP_CD='1' and e.ip_dischr_date between '2016-10-10' and '2016-10-10'
order by e.ip_an



create view v_admit
as
select a.ip_CMP_CD, b.op_hn_local as HN, a.ip_an as AN, a.IP_ADM_DATE, d.pb_dep_des as reduest_location, e.pb_dep_des as admit_location,
timestampdiff(256, char(current timestamp - c.op_birth)) as ages, c.op_sex as Sex,
case when c.op_thai_sts='THAI' then 'ไทย' else 'ต่างชาติ' end as NationDesc,
i.pb_natl_des as NationGroup, 'Thailand' as Customertype
 --e.ip_adm_date+e.ip_adm_time, e.ip_dischr_date+e.ip_dischr_time,
--case when a.ICD10_TYPE=1 then 'Main' else 'Comorbidity' end as main, a.ICD10_DIAG_CD,
--f.pb_icd10_des, g.icd10_dr_cd, F_DRDES(a.PB_CMP_CD, g.icd10_dr_cd) as dr_des
--a. as main_surgoen_code,
--h.pb_pfx_des||' '||h.em_name||'  '||h.em_sname as main_surgeon,
--timestampdiff(256, char(current timestamp - c.op_birth)) as ages, c.op_sex as Sex,
--case when c.op_thai_sts='THAI' then 'ไทย' else 'ต่างชาติ' end as NationDesc
--g.pb_natl_des as NationGroup, 'Thailand' as Customertype
from IPT_VISIT a
left join opm_pt_local b on (a.ip_CMP_CD=b.pb_cmp_cd and a.op_hn=b.op_hn)
left join opm_pt c on(a.OP_HN=c.op_hn)
left join PBM_DEPART d on(a.IP_CMP_CD=d.pb_dep_cmp_cd and a.IP_ADM_FRM_DEP=d.pb_dep_cd)
left join PBM_DEPART e on(a.IP_CMP_CD=e.pb_dep_cmp_cd and a.IP_ADM_TO_DEP=e.pb_dep_cd)
left join PBM_NATL i on(i.pb_natl_cd=c.pb_natl_cd)

where a.ip_CMP_CD='1' and a.IP_ADM_DATE between '2016-10-10' and '2016-10-10'


left join IPT_VISIT e on (a.PB_CMP_CD=e.IP_CMP_CD and a.IP_AN=e.ip_an)
left join opm_pt_local b on (a.PB_CMP_CD=b.pb_cmp_cd and e.op_hn=b.op_hn)
--left join ORT_HEAD d on (a.PB_CMP_CD=d.PB_CMP_CD and a.IP_AN=d.ip_an)
left join opm_pt c on(e.OP_HN=c.op_hn)
left join PBM_ICD10 f on (f.pb_icd10_cd=a.icd10_diag_cd)
left join PBT_IPD_ICD10h g on (g.pb_cmp_cd=a.pb_cmp_cd and g.ip_an=a.ip_an)
--left join PBM_DEPART g on (d.pb_dep_cmp_cd=g.pb_dep_cd)
--left join EMM_EMPLOYEE h on(h.em_cmp_cd=a.pb_cmp_cd and h.em_cd=a.icd9_dr_cd)
--left join PBM_NATL g on(g.pb_natl_cd=c.pb_natl_cd)
where a.PB_CMP_CD='1' and e.ip_dischr_date between '2016-10-10' and '2016-10-10'
order by e.ip_an

select * from syscat.views where viewname='PRT_REG_OPD2'


select * from pb


select * from SCM_USER_DETAIL


CREATE view prt_reg_opd2
    (
        pb_cmp_cd,
        FN_PAY_DES1,
        FN_PAY_DES2,
        FN_PAY_DES3,
        FN_PAY_DES4,
        FN_PAY_DES5,
        FN_PAY_DES6,
        ar_name1,
        ar_tel1,
        ar_name2,
        ar_tel2,
        ar_name3,
        ar_tel3,
        ar_name4,
        ar_tel4,
        ar_name5,
        ar_tel5,
        ar_name6,
        ar_tel6,
        pt_op_hn,
        op_hn,
        op_hn_local,
        op_opd_card_date,
        op_opd_card_time,
        pt_name,
        pt_name_eng,
        op_birth,
        op_ages,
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
        op_sex,
        op_mry_sts,
        pb_reli_des,
        pb_occp_des,
        op_tel,
        op_bld_grp,
        op_bld_rh,
        op_allergy,
        OP_REF_MEMBER
    ) AS
SELECT
    b.pb_cmp_cd,
    P1.FN_PAY_DES AS FN_PAY_DES1,
    p2.FN_PAY_DES AS FN_PAY_DES2,
    p3.FN_PAY_DES AS FN_PAY_DES3,
    p4.FN_PAY_DES AS FN_PAY_DES4,
    p5.FN_PAY_DES AS FN_PAY_DES5,
    p6.FN_PAY_DES AS FN_PAY_DES6,
    (j1.name1) AS ar_name1,
    (j1.TELEPHONE)AS ar_tel1,
    (j2.name1) AS ar_name2,
    (j2.TELEPHONE)AS ar_tel2,
    (j3.name1) AS ar_name3,
    (j3.TELEPHONE)AS ar_tel3,
    (j4.name1) AS ar_name4,
    (j4.TELEPHONE)AS ar_tel4,
    (j5.name1) AS ar_name5,
    (j5.TELEPHONE)AS ar_tel5,
    (j6.name1) AS ar_name6,
    (j6.TELEPHONE)AS ar_tel6,
    a.op_hn AS pt_op_hn,
    converthn(b.op_hn) AS op_hn,
    converthn(b.op_hn_local) AS op_hn_local, --(char(b.op_card_date, local)) AS op_opd_card_date,
    f_convert_date_format(current date, 2) AS op_opd_card_date,
    current time AS op_opd_card_time,
    (a.pb_pfx_des||' '||a.op_name||'  '||a.op_sname) AS pt_name, --(char(date(a.op_birth), local)) AS op_birth,
    case when coalesce(a.op_name_eng, '')<>'' then
    (coalesce(a.op_name_eng, '')||'  '||coalesce(a.op_sname_eng, '')) else '' end AS pt_name_eng, --(char(date(a.op_birth), local)) AS op_birth,
    f_convert_date_format(date(a.op_birth), 2) AS op_birth,
    f_ages2(a.op_birth) AS op_ages,
    (
    SELECT
        pb_natl_des
    FROM pbm_natl
    WHERE pb_natl_cd=a.pb_natl_cd
    ) AS pb_natl_des,
    (a.op_addr|| (
    CASE
        WHEN (trim(a.OP_HOMEGROUP)='') OR
        (
            trim(a.OP_HOMEGROUP)='. '
        )
        THEN ''
        ELSE ' หมู่ '||a.OP_HOMEGROUP||'  '
    END
    )|| (
    CASE
        WHEN (trim(a.OP_SOI)='') OR
        (
            trim(a.OP_SOI)='. '
        )
        THEN ''
        ELSE ' ซอย  '||a.OP_SOI||'  '
    END
    )|| (
    CASE
        WHEN (trim(a.pb_street_des)='') OR
        (
            trim(a.pb_street_des)='.  '
        )
        THEN ''
        ELSE ' ถนน  '||a.pb_street_des||'  '
    END
    )||c.pb_dist_des||'  '||d.pb_ampr_des||'  '||g.pb_prov_des||'  '|| a.pb_post_cd) AS op_addr,
    f.pb_ctry_des,
    a.op_ref_name,
    (a.op_ref_addr1 ||' '||a.OP_REF_ADDR2) AS Addess,
    a.op_ref_addr1,
    a.OP_REF_ADDR2,
    a.OP_REF_TEL,
    a.op_id_no,
    (i.pb_pfx_des||' '||i.em_name||'  '||i.em_sname) AS user_name,
    (s.pb_pfx_des||' '||s.em_name||'  '||s.em_sname) AS user_name_now,
    a.op_sex,
    a.op_mry_sts,
    kk.pb_reli_des,
    l.pb_occp_des,
    a.op_tel,
    a.op_bld_grp,
    a.op_bld_rh,
    a.op_allergy,
    a.OP_REF_MEMBER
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
    emm_employee i ON(i.em_cd=h.em_cd)
LEFT JOIN
    scm_user_detail n ON(n.pb_user=a.pb_user_now
    AND n.pb_cmp_cd=b.pb_cmp_cd)
LEFT JOIN
    emm_employee s ON(s.em_cd=n.em_cd)
LEFT JOIN
    pbm_reli kk ON(kk.pb_reli_cd=a.pb_reli_cd)
LEFT JOIN
    pbm_occp l ON(l.pb_occp_cd=a.pb_occp_cd)
LEFT JOIN
    FNM_PAY P1 ON (p1.FN_PAY_CD=a.FN_PAY_CD)
LEFT JOIN
    FNM_PAY P2 ON (p2.FN_PAY_CD=a.FN_PAY_CD2)
LEFT JOIN
    FNM_PAY P3 ON (p3.FN_PAY_CD=a.FN_PAY_CD3)
LEFT JOIN
    FNM_PAY P4 ON (p4.FN_PAY_CD=a.FN_PAY_CD4)
LEFT JOIN
    FNM_PAY P5 ON (p5.FN_PAY_CD=b.pb_right_cd)
LEFT JOIN
    FNM_PAY P6 ON (p6.FN_PAY_CD=a.fn_pay_option_cd)
LEFT JOIN
    bcar j1 ON(j1.code=a.op_ar_cd1)
LEFT JOIN
    bcar j2 ON(j2.code=a.op_ar_cd2)
LEFT JOIN
    bcar j3 ON(j3.code=a.op_ar_cd3)
LEFT JOIN
    bcar j4 ON(j4.code=a.op_ar_cd4)
LEFT JOIN
    bcar j5 ON(j5.code=b.op_ar_right_cd)
LEFT JOIN
    bcar j6 ON(j6.code=a.op_ar_option_cd)
    
select * from opm_pt


alter table PBT_IPD_ICD10D add Id int default 0;

alter table PBT_IPD_ICD9 add Id int default 0;

select * from PBT_IPD_ICD9

select * from PBT_IPD_ICD10D

alter table PBT_IPD_ICD10D add icd10_diag_des varchar(255) default '';

select * from PBT_IPD_ICD10H



select * from SCM_USER where  pb_user like 'nh'

update SCM_USER set pb_user_pwd='nh' where  pb_user like 'nh'

select round(op_weight/((op_hight/100)*(op_hight/100)), 1)
from opt_visit
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2017-11-22'
    AND op_weight>0
    AND op_hight>0
    
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2017-11-22'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2017-12-02'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='201-12-02'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;


UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-01-11'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;


UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-01-24'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-02-01'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-02-02'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-02-16'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;
    
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-02-20'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-02-23'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;


UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-03-05'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-03-07'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;
    
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-03-07'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;
    
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-03-03'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;
    
    
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-03-06'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;


UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-04-21'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;


UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-04-25'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;

UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-05-03'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0;

UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-05-18'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0 AND op_hight>100 --not (op_vt_no in (94, 224, 352, 546, 604,609, 641, 1044, 1045));
    

UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-01-24'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0 AND op_hight>100 --not (op_vt_no in (94, 224, 352, 546, 604,609, 641, 1044, 1045));


UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-02-02'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0 AND op_hight>100 --not (op_vt_no in (94, 224, 352, 546, 604,609, 641, 1044, 1045));
    
UPDATE opt_visit SET op_bmi=round(op_weight/((op_hight/100)*(op_hight/100)), 1)
WHERE pb_cmp_cd='50'
    --AND op_hn='2016073824'
    AND op_vt_date='2018-06-01'
    --AND (op_weight>0 and op_weight<=300)
    --AND (op_hight>100 and op_hight<=200)
    --AND op_bmi=0
    AND op_weight>0
    AND op_hight>0 AND op_hight>100 --not (op_vt_no in (94, 224, 352, 546, 604,609, 641, 1044, 1045));

    
select * from opt_visit where pb_cmp_cd='50' and op_vt_date='2018-02-02';
    
select * from opt_visit where pb_cmp_cd='50' and op_vt_date='2018-05-18' AND op_weight>100;

select * from opt_visit where pb_cmp_cd='50' and op_vt_date='2018-05-18' AND op_hight<100;
    

select * from opt_visit where pb_cmp_cd='50' and op_vt_date='2018-03-03';-- and op_weight>0 AND op_hight>0;

select pb_nhso_cd from pbm_cmp where pb_nsho_id<>'' order by pb_cmp_id

select sum(total) from v_fin_recept_ipd where pb_cmp_cd='17' and ip_an='2017000091';



select * from ipt_visit where ip_cmp_cd='17';


select bcar0_.code as code0_, bcar0_.NAME1 as NAME2_0_, bcar0_.NAME2 as NAME3_0_, bcar0_.FIRSTNAME as FIRSTNAME0_, bcar0_.DEFDELIVERYADDR as DEFDELIV5_0_, bcar0_.DEFCONTACTCODE as DEFCONTA6_0_, bcar0_.CONTACTNAME as CONTACTN7_0_, bcar0_.DEFTRANSPORT as DEFTRANS8_0_, bcar0_.BILLADDRESS as BILLADDR9_0_, bcar0_.WORKADDRESS as WORKADD10_0_, bcar0_.TELEPHONE as TELEPHONE0_, bcar0_.FAX as FAX0_, bcar0_.DEBTLIMIT1 as DEBTLIMIT13_0_, bcar0_.DEBTLIMIT2 as DEBTLIMIT14_0_, bcar0_.TAXNO as TAXNO0_, bcar0_.TYPECODE as TYPECODE0_, bcar0_.GROUPCODE as GROUPCODE0_, bcar0_.GROUPOFDEBT as GROUPOF18_0_, bcar0_.PERSONTYPE as PERSONTYPE0_, bcar0_.CUSTSTATUS as CUSTSTATUS0_, bcar0_.ACTIVESTATUS as ACTIVES21_0_, bcar0_.MAPPOSITION_X as MAPPOSI22_0_, bcar0_.MAPPOSITION_Y as MAPPOSI23_0_, bcar0_.CONFIRMCODE as CONFIRM24_0_, bcar0_.CONFIRMDATETIME as CONFIRM25_0_, bcar0_.DISC_OPD as DISC26_0_, bcar0_.DISC_IPD as DISC27_0_, bcar0_.DISC_OPDDES as DISC28_0_, bcar0_.DISC_IPDDES as DISC29_0_, bcar0_.SEND1 as SEND30_0_, bcar0_.SEND2 as SEND31_0_, bcar0_.SEND3 as SEND32_0_, bcar0_.SEND4 as SEND33_0_, bcar0_.SEND5 as SEND34_0_, bcar0_.MEMO1 as MEMO35_0_, bcar0_.MEMO2 as MEMO36_0_, bcar0_.BEGINCONTRACT as BEGINCO37_0_, bcar0_.ENDCONTRACT as ENDCONT38_0_, bcar0_.AR_TYPE_CD as AR39_0_, bcar0_.AR_CTRY_CD as AR40_0_, bcar0_.AR_PROV_CD as AR41_0_, bcar0_.AR_AMPR_CD as AR42_0_, bcar0_.AR_DIST_CD as AR43_0_, bcar0_.AR_POST_CD as AR44_0_, bcar0_.AR_ADDRESS as AR45_0_, bcar0_.OPD_DISC_CD as OPD46_0_, bcar0_.IPD_DISC_CD as IPD47_0_, bcar0_.DATECONTRACT_STS as DATECON48_0_, bcar0_.MEMO3 as MEMO49_0_, bcar0_.EMPNO as EMPNO0_, bcar0_.PB_USER as PB51_0_, bcar0_.PB_USER_LAST as PB52_0_, bcar0_.PB_USER_CREATE as PB53_0_, bcar0_.MK_PRIVILEGE_CD as MK54_0_, bcar0_.MK_PRIVILEGESUB1_STS as MK55_0_, bcar0_.MK_PRIVILEGESUB2_STS as MK56_0_, bcar0_.MK_PRIVILEGESUB3_STS as MK57_0_, bcar0_.MK_GROUP_CD as MK58_0_, bcar0_.AR_CODE_BILL as AR59_0_, bcar0_.EM_CMP_SELL_CD as EM60_0_, bcar0_.EM_SELL_CD as EM61_0_, bcar0_.BILLCREDIT as BILLCREDIT0_, bcar0_.TRANSPORTCREDIT as TRANSPO63_0_, bcar0_.CONDPAYCODE as CONDPAY64_0_, bcar0_.IDCARDNO as IDCARDNO0_ from Bcar bcar0_


select * from FNM_CODE


select * from ipt_visit