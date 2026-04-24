select * from syscat.views where viewname='SEARCH_IPD_CLAIM'

--drop view search_ipd_claim;

select * from IPT_VISIT

select substr(rtrim(ltrim(char(ip_adm_time, local))), 1, 5) from IPT_VISIT

create view search_ipd_claim
as
select a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type,
    substr(c.op_hn_local, 3, 2)||'-'||substr(c.op_hn_local, 5, 6) AS op_hn_ssdata,
    substr(e.ip_an, 3, 2)||'-'||substr(e.ip_an, 5, 6) AS ip_an_ssdata,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    e.ip_an,
    (b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.ip_att_dr1) AS doctor,
    d.fn_pay_des,
    f.pb_nsho_id as PB_SSO_ID,
    sum(g.fn_paid_amt) AS Amount,
    h.icd10_dr_cd,
    e.ip_adm_date,
    substr(rtrim(ltrim(char(e.ip_adm_time, local))), 1, 5) as adm_time,
    e.ip_dischr_date,
    substr(rtrim(ltrim(char(e.ip_dischr_time, local))), 1, 5) as dischr_time
from FNT_RECEPT_HEAD a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=b.op_hn)
LEFT JOIN
    fnm_pay d ON(d.fn_pay_cd=a.FN_PAY_CD)
left join
    IPT_VISIT e on (a.PB_CMP_CD=e.ip_cmp_cd and a.IP_AN=e.ip_an)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNT_RECEPT_DETAIL g ON (g.pb_cmp_cd=a.pb_cmp_cd
    AND g.fn_doc_no=a.fn_doc_no
    AND g.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    pbt_ipd_icd10h h ON(h.pb_cmp_cd=a.pb_cmp_cd and h.ip_an=a.ip_an)
where --a.fn_doc_type='003'
    a.FN_PAY_STS<>'CANCEL'
--    AND d.fn_pay_cd2='S'
    --and a.ip_an='2017000028'
group by
    a.fn_doc_no,
    a.fn_doc_type,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    e.ip_an,
    B.PB_PFX_DES,
    B.OP_NAME,
    B.OP_SNAME,
    a.pb_cmp_cd,
    e.ip_att_dr1,
    d.fn_pay_des,
    f.pb_nsho_id,
    h.icd10_dr_cd,
    e.ip_adm_date,
    e.ip_adm_time,
    e.ip_dischr_date,
    e.ip_dischr_time


select * from search_ipd_claim where pb_cmp_cd='1' and ip_an='2017000001'

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2017004787'

                                                          2017022409

update fnt_ip_keep set fn_amt=0 where recno=10979648

select * from XRT_HEAD where pb_cmp_cd='1' and xr_req_no='2017022409' and xr_req_type='XRAY' --ip_an='2017004787'

select * from XRT_DETAIL where pb_cmp_cd='1' and xr_req_no='2017022409' and xr_req_type='XRAY' and xr_cd='CTS HD' --ip_an='2017004787'


select * from XRT_DETAIL where pb_cmp_cd='1' and xr_req_no='2017022409' and xr_req_type='XRAY'

select * from XRT_DETAIL where pb_cmp_cd='1' and ip_an='2017004787'

update XRT_DETAIL set xr_pri=0 where pb_cmp_cd='1' and xr_req_no='2017022409' and xr_req_type='XRAY' and xr_cd='CTS HD' --ip_an='2017004787'


select * from ipt_visit

select * from PBM_DEPART

select * from syscat.views where viewname='V_CHACHT_F13_NEW_L1'


CREATE view V_CHACHT_F13_NEW_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        OP_VT_DATE,
        OP_VT_NO,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        dr_cd--,
        --FN_DOC_TYPE,
        --pb_cmp_sts
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    x.dr_cd--,
    --a.FN_DOC_TYPE,
    --c.pb_cmp_sts
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_Type=b.FN_DOC_Type)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    --AND x.dr_cd<>'NODOC'
    and not g.fn_cd in ('111402', '111407')
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd,
    f.pb_req_cd,
    a.OP_VT_DATE,
    a.OP_VT_NO


select * from syscat.views where viewname='CHA_EXPSSDATA'

CREATE view CHA_expssdata
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_paid_amt,
        fn_disc_amt,
        fn_doc_date,
        fn_doc_no,
        fn_expssdata_cd
    ) AS
SELECT
    rd.pb_cmp_cd,
    rd.fn_doc_type,
    sum(rd.fn_paid_amt) AS fn_paid_amt,
    sum(rd.fn_disc_amt) AS fn_disc_amt,
    rd.fn_doc_date,
    rd.fn_doc_no,
    fc.fn_expssdata_cd
FROM fnt_recept_detail rd
LEFT JOIN
    fnm_code fc ON (fc.fn_cd=rd.fn_cd)
WHERE fc.fn_expssdata_cd<>''
GROUP BY rd.pb_cmp_cd,
    rd.fn_doc_type,
    rd.fn_doc_date,
    rd.fn_doc_no,
    fc.fn_expssdata_cd
    

drop view CHA_IPD_expssdata

CREATE view CHA_IPD_expssdata
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_paid_amt,
        fn_disc_amt,
        fn_doc_date,
        fn_doc_no,
        ssdata,
        fn_expssdata_cd
    ) AS
SELECT
    rd.pb_cmp_cd,
    rd.fn_doc_type,
    sum(rd.fn_paid_amt) AS fn_paid_amt,
    sum(rd.fn_disc_amt) AS fn_disc_amt,
    rd.fn_doc_date,
    rd.fn_doc_no,
    (case int(fc.fn_expssdata_cd) when 10 then ':'
    when 11 then ';'
    when 12 then '<'
    when 13 then '='
    when 14 then '>'
    when 15 then '?'
    when 16 then 'A'
    when 17 then 'B'
    when 18 then '@'
    else fc.fn_expssdata_cd end) as ssdata,
    fc.fn_expssdata_cd
FROM fnt_recept_detail rd
LEFT JOIN
    fnm_code fc ON (fc.fn_cd=rd.fn_cd)
WHERE fc.fn_expssdata_cd<>''
GROUP BY rd.pb_cmp_cd,
    rd.fn_doc_type,
    rd.fn_doc_date,
    rd.fn_doc_no,
    fc.fn_expssdata_cd

    
select * from CHA_IPD_expssdata where pb_cmp_cd='1' and fn_doc_no='2017000374' and fn_doc_type='003'

select sum(fn_paid_amt) as amount, fn_disc_amt, fn_expssdata_cd, ssdata
from CHA_IPD_expssdata
where pb_cmp_cd='1' and fn_doc_no in ('2017000374', '2017000375') and fn_doc_type in ('002', '001')
group by fn_disc_amt, fn_expssdata_cd, ssdata
order by int(fn_expssdata_cd)



select fn_doc_no, fn_doc_type from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2017000003';


select * from FNT_RECEPT_HEAD

select fn_doc_no, fn_doc_type from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2017000022' and fn_pay_sts<>'CANCEL'


select * from ipt_visit

select * from PBM_DEPART where pb_dep_cmp_cd='1'

select * from syscat.functions where funcschema='DB2ADMIN' and funcname='DR_LIC_NO'

select DR_LIC_NO(pb_cmp_cd, icd10_DR_CD) as dr_lic from PBT_IPD_ICD10H where pb_cmp_cd='1' and ip_an='2017003281';

select * from PBT_IPD_ICD10H where pb_cmp_cd='1' and ip_an='2017003281';

select icd10_diag_cd, icd10_type from PBT_IPD_ICD10D where pb_cmp_cd='1' and ip_an='2017003281' order by id;

select icd9_diag_cd, icd10_type from PBT_IPD_ICD9 where pb_cmp_cd='1' and ip_an='2017003281';

select icd9_diag_cd, DR_LIC_NO(pb_cmp_cd, icd9_DR_CD)  from PBT_IPD_ICD9 where pb_cmp_cd='1' and ip_an='2017003281' order by id;

select * from RISK_DETAIL where incidentid='2017060035' -- year(createddate)=2017                 2017060035

select * from RISK_INCIDENT  where incidentid='2017060035'

select * from syscat.views where viewname='SEARCH_IPD_CLAIM'

select * from opm_pt

select ip_dischr_sts_cd, ip_dischr_type_cd from ipt_visit

ip_dischr_sts_cd, ip_dischr_type_cd


--- old 2017-06-19
create view search_ipd_claim
as
select a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type,
    substr(c.op_hn_local, 3, 2)||'-'||substr(c.op_hn_local, 5, 6) AS op_hn_ssdata,
    substr(e.ip_an, 3, 2)||'-'||substr(e.ip_an, 5, 6) AS ip_an_ssdata,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    e.ip_an,
    (b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.ip_att_dr1) AS doctor,
    d.fn_pay_des,
    f.pb_nsho_id as PB_SSO_ID,
    sum(g.fn_paid_amt) AS Amount,
    h.icd10_dr_cd,
    e.ip_adm_date,
    substr(rtrim(ltrim(char(e.ip_adm_time, local))), 1, 5) as adm_time,
    e.ip_dischr_date,
    substr(rtrim(ltrim(char(e.ip_dischr_time, local))), 1, 5) as dischr_time
from FNT_RECEPT_HEAD a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=b.op_hn)
LEFT JOIN
    fnm_pay d ON(d.fn_pay_cd=a.FN_PAY_CD)
left join
    IPT_VISIT e on (a.PB_CMP_CD=e.ip_cmp_cd and a.IP_AN=e.ip_an)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNT_RECEPT_DETAIL g ON (g.pb_cmp_cd=a.pb_cmp_cd
    AND g.fn_doc_no=a.fn_doc_no
    AND g.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    pbt_ipd_icd10h h ON(h.pb_cmp_cd=a.pb_cmp_cd and h.ip_an=a.ip_an)
where --a.fn_doc_type='003'
    a.FN_PAY_STS<>'CANCEL'
--    AND d.fn_pay_cd2='S'
    --and a.ip_an='2017000028'
group by
    a.fn_doc_no,
    a.fn_doc_type,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    e.ip_an,
    B.PB_PFX_DES,
    B.OP_NAME,
    B.OP_SNAME,
    a.pb_cmp_cd,
    e.ip_att_dr1,
    d.fn_pay_des,
    f.pb_nsho_id,
    h.icd10_dr_cd,
    e.ip_adm_date,
    e.ip_adm_time,
    e.ip_dischr_date,
    e.ip_dischr_time
--- old 2017-06-19

drop view search_ipd_claim;

create view search_ipd_claim
as
select a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type,
    substr(c.op_hn_local, 3, 2)||'-'||substr(c.op_hn_local, 5, 6) AS op_hn_ssdata,
    substr(e.ip_an, 3, 2)||'-'||substr(e.ip_an, 5, 6) AS ip_an_ssdata,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    e.ip_an,
    (b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.ip_att_dr1) AS doctor,
    d.fn_pay_des,
    f.pb_nsho_id as PB_SSO_ID,
    sum(g.fn_paid_amt) AS Amount,
    h.icd10_dr_cd,
    e.ip_adm_date,
    substr(rtrim(ltrim(char(e.ip_adm_time, local))), 1, 5) as adm_time,
    e.ip_dischr_date,
    substr(rtrim(ltrim(char(e.ip_dischr_time, local))), 1, 5) as dischr_time,
    (case b.op_mry_sts when '1' then 1
    when '2' then 2
    when '3' then 3
    when '5' then 3
    else 4 end) as op_mry_sts,
    (case e.ip_dischr_sts_cd when 'A' then 1
    when 'B' then 2
    when 'C' then 3
    when 'D' then 4
    when 'E' then 5
    when 'F' then 6
    when 'G' then 7
    when 'H' then 8
    when 'I' then 9
    else 9 end) as DischangeStatus,
    (case e.ip_dischr_type_cd when 'A' then 1
    when 'B' then 2
    when 'C' then 3
    when 'D' then 4
    else 5 end) as DischangeType
from FNT_RECEPT_HEAD a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=b.op_hn)
LEFT JOIN
    fnm_pay d ON(d.fn_pay_cd=a.FN_PAY_CD)
left join
    IPT_VISIT e on (a.PB_CMP_CD=e.ip_cmp_cd and a.IP_AN=e.ip_an)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNT_RECEPT_DETAIL g ON (g.pb_cmp_cd=a.pb_cmp_cd
    AND g.fn_doc_no=a.fn_doc_no
    AND g.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    pbt_ipd_icd10h h ON(h.pb_cmp_cd=a.pb_cmp_cd and h.ip_an=a.ip_an)
where --a.fn_doc_type='003'
    a.FN_PAY_STS<>'CANCEL'
--    AND d.fn_pay_cd2='S'
    --and a.ip_an='2017000028'
group by
    a.fn_doc_no,
    a.fn_doc_type,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    e.ip_an,
    B.PB_PFX_DES,
    B.OP_NAME,
    B.OP_SNAME,
    a.pb_cmp_cd,
    e.ip_att_dr1,
    d.fn_pay_des,
    f.pb_nsho_id,
    h.icd10_dr_cd,
    e.ip_adm_date,
    e.ip_adm_time,
    e.ip_dischr_date,
    e.ip_dischr_time,
    b.op_mry_sts,
    ip_dischr_sts_cd,
    ip_dischr_type_cd


select * from syscat.views where viewname='SSREG'

select distinct pb_req_no from fnt_op_keep where pb_cmp_cd='1' and op_hn='2015069638' and op_vt_date='2017-05-08' and pb_modu_cd='LAB'

select * from LBT_DETAIL where pb_cmp_cd='1' and lb_req_no='2017034257' and lb_req_type='LAB'


                                                         LAB146
select * from LBM_CODE where lb_grp='L01' and lb_cd='LAB146' --2017034257


select * from DB2ADMIN.RISK_INCIDENT where pb_cmp_cd='1' and incidentid='2017060048'

select * from DB2ADMIN.RISK_DETAIL where pb_cmp_cd='1' and incidentid='2017060048'

--delete  from RISK_DETAIL where pb_cmp_cd='1' and incidentid='2017060048';


--delete  from RISK_INCIDENT where pb_cmp_cd='1' and incidentid='2017060048';
 
--select * from DB2ADMIN.RISK_INCIDENT where pb_cmp_cd='1' and incidentid='2017060047'

--select * from DB2ADMIN.RISK_DETAIL where pb_cmp_cd='1' and incidentid='2017060047'


delete  from RISK_DETAIL where pb_cmp_cd='1' and incidentid='2017060072';


delete  from RISK_INCIDENT where pb_cmp_cd='1' and incidentid='2017060072';

select * from DB2ADMIN.RISK_INCIDENT where pb_cmp_cd='1' and incidentid='2017060072'

select * from DB2ADMIN.RISK_INCIDENT where pb_cmp_cd='1' and incidentid='2017060071'

select * from DB2ADMIN.RISK_DETAIL where pb_cmp_cd='1' and incidentid='2017060072'

select * from DB2ADMIN.RISK_DETAIL where pb_cmp_cd='1' and incidentid='2017060071'



select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='2016041163' and fn_doc_type='002'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='2016044791' and fn_doc_type='002'

update FNT_RECEPT_HEAD set fn_pay_cd='H' where pb_cmp_cd='1' and fn_doc_no='2016041163' and fn_doc_type='002'

update FNT_RECEPT_HEAD set fn_pay_cd='H' where pb_cmp_cd='1' and fn_doc_no='2016044791' and fn_doc_type='002'

select * from opm_pt_local where op_hn_local='2017012004' and pb_cmp_cd='50'

select * from OPT_ASSIGN where pb_cmp_cd='50' and op_hn='1997028014'

select * from EMM_EMPLOYEE where em_name='ª¹Ð'

select * from OPT_ASSIGN where pb_cmp_cd='50' and ar_code='380845'


select * from opm_pt where op_hn='2017040647' --and  pb_cmp_cd='50'

select * from opt_visit where op_hn='2017045927' and  pb_cmp_cd='50'

select * from OPT_ASSIGN where op_hn='2017040637' and  pb_cmp_cd='50'

select distinct c.op_hn_local, b.op_hn, (b.op_name||'  '||b.op_sname) as ptname, b.op_ckup_orgname, d.ar_code, d.op_vt_date, d.op_vt_no
from opt_visit a
left join opm_pt b on(a.op_hn=b.op_hn)
left join opm_pt_local c on(a.PB_CMP_CD=c.PB_CMP_CD and c.op_hn=a.op_hn)
left join opt_assign d on(a.PB_CMP_CD=d.PB_CMP_CD and a.op_hn=d.op_hn)
where --b.op_ckup_orgname in ('LOXLEY',  and
a.PB_CMP_CD='50' and d.ar_code='380845' and d.op_asgn_sts<>'CANCEL'
order by op_vt_date, op_vt_no


select * from PBT_IPD_ICD10H

select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2016036468';

select * from opm_pt where op_hn='2016123690';

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='2017001502' and fn_doc_type='002';

update FNT_RECEPT_HEAD set fn_pay_cd='H' where pb_cmp_cd='1' and fn_doc_no='2017001502' and fn_doc_type='002';    -- 8

2016036468