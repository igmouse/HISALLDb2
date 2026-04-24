select fn_cd, fn_desthi from FNM_CODE order by fn_cd

select fn_deposit_no, fn_deposit_sts from fnt_head_deposit where op_hn='2008012851' and ip_an='2013006610' and pb_cmp_cd='1' and fn_deposit_sts=''

select fn_deposit_no, fn_deposit_sts from fnt_head_deposit where fn_deposit_sts='D'

update fnt_head_deposit set fn_deposit_sts='D' where  op_hn='2008012851' and ip_an='2013006610' and pb_cmp_cd='1' and fn_deposit_sts=''


SELECT
    FNT_RECEPT_HEAD.PB_CMP_CD,
    FNT_RECEPT_HEAD.FN_DOC_DATE,
    FNT_RECEPT_HEAD.IP_AN,
    FNT_RECEPT_HEAD.FN_PAID_STS,
    FNT_RECEPT_HEAD.AR_CD,
    FNT_RECEPT_HEAD.FN_PAY_CD,
    FNT_RECEPT_HEAD.FN_PAY_STS,
    FNM_PAY.FN_PAY_CD2,
    FNM_PAY.FN_PAY_DES,
    BCAR.NAME1,
    OPM_PT_LOCAL.OP_HN_LOCAL,
    OPM_PT.PB_PFX_DES,
    OPM_PT.OP_NAME,
    OPM_PT.OP_SNAME,
    Sum(FNT_RECEPT_DETAIL.FN_PAID_AMT) AS FN_PAID_AMT,
    sum(FNT_RECEPT_DETAIL.FN_DISC_AMT) AS FN_DISC_AMT
FROM FNT_RECEPT_DETAIL,
left join FNT_RECEPT_HEAD on
    FNM_PAY,
    FNM_CODE,
    OPM_PT_LOCAL,
    OPM_PT,
    FNT_RECEPT_HEAD
LEFT OUTER JOIN
    BCAR ON (FNT_RECEPT_HEAD.AR_CD = BCAR.CODE)
left join
     EMM_EMPLOYEE EMM_EMPLOYEE(FNT_RECEPT_HEAD. )
WHERE
    (
        FNT_RECEPT_HEAD.PB_CMP_CD = FNT_RECEPT_DETAIL.PB_CMP_CD
        AND FNT_RECEPT_HEAD.FN_DOC_DATE = FNT_RECEPT_DETAIL.FN_DOC_DATE
        AND FNT_RECEPT_HEAD.FN_DOC_NO = FNT_RECEPT_DETAIL.FN_DOC_NO
        AND FNT_RECEPT_HEAD.FN_DOC_TYPE = FNT_RECEPT_DETAIL.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_CD = FNM_CODE.FN_CD
        AND FNT_RECEPT_HEAD.FN_PAY_CD = FNM_PAY.FN_PAY_CD
        AND FNT_RECEPT_HEAD.OP_HN = OPM_PT_LOCAL.OP_HN
        AND FNT_RECEPT_HEAD.PB_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD
        AND OPM_PT_LOCAL.OP_HN = OPM_PT.OP_HN
    )
    AND
    (
        (
            FNT_RECEPT_HEAD.PB_CMP_CD = '{?CompanyCode}'
        )
        AND
        (
            (
                DAYS(FNT_RECEPT_HEAD.FN_DOC_DATE) BETWEEN DAYS('{?StartDate}') AND DAYS('{?EndDate}')
            )
        )
        AND
        (
            FNT_RECEPT_HEAD.FN_PAY_STS <> 'CANCEL'
        )
    )
GROUP BY FNT_RECEPT_HEAD.PB_CMP_CD,
    FNT_RECEPT_HEAD.FN_DOC_DATE,
    FNT_RECEPT_HEAD.IP_AN,
    FNT_RECEPT_HEAD.FN_PAID_STS,
    FNT_RECEPT_HEAD.AR_CD,
    FNT_RECEPT_HEAD.FN_PAY_CD,
    FNT_RECEPT_HEAD.FN_PAY_STS,
    FNM_PAY.FN_PAY_CD2,
    FNM_PAY.FN_PAY_DES,
    BCAR.NAME1,
    OPM_PT_LOCAL.OP_HN_LOCAL,
    OPM_PT.PB_PFX_DES,
    OPM_PT.OP_NAME,
    OPM_PT.OP_SNAME
    
    
SELECT
FNT_RECEPT_HEAD.PB_CMP_CD,
FNT_RECEPT_HEAD.FN_DOC_DATE,
FNT_RECEPT_HEAD.IP_AN,
FNT_RECEPT_HEAD.FN_PAID_STS,
FNT_RECEPT_HEAD.AR_CD,
FNT_RECEPT_HEAD.FN_PAY_CD,
FNT_RECEPT_HEAD.FN_PAY_STS,
FNM_PAY.FN_PAY_CD2,
FNM_PAY.FN_PAY_DES,
BCAR.NAME1,
OPM_PT_LOCAL.OP_HN_LOCAL,
OPM_PT.PB_PFX_DES,
OPM_PT.OP_NAME,
OPM_PT.OP_SNAME,
EMM_EMPLOYEE.PB_PFX_DES||' '||EMM_EMPLOYEE.EM_NAME||'   '||EMM_EMPLOYEEEM_SNAME as Sell,
Sum(FNT_RECEPT_DETAIL.FN_PAID_AMT) as FN_PAID_AMT,
sum(FNT_RECEPT_DETAIL.FN_DISC_AMT) as FN_DISC_AMT
FROM FNT_RECEPT_DETAIL
,FNM_PAY,FNM_CODE,OPM_PT_LOCAL,OPM_PT, EMM_EMPLOYEE,{oj FNT_RECEPT_HEAD LEFT OUTER JOIN BCAR ON (FNT_RECEPT_HEAD.AR_CD = BCAR.CODE) },
{ox EMM_EMPLOYEE LEFT OUTER JOIN BCAR ON (EMM_EMPLOYEE.EM_CD = BCAR.EM_CMP_SELL_CD) }
WHERE (FNT_RECEPT_HEAD.PB_CMP_CD = FNT_RECEPT_DETAIL.PB_CMP_CD AND FNT_RECEPT_HEAD.FN_DOC_DATE = FNT_RECEPT_DETAIL.FN_DOC_DATE AND FNT_RECEPT_HEAD.FN_DOC_NO = FNT_RECEPT_DETAIL.FN_DOC_NO AND FNT_RECEPT_HEAD.FN_DOC_TYPE = FNT_RECEPT_DETAIL.FN_DOC_TYPE AND FNT_RECEPT_DETAIL.FN_CD = FNM_CODE.FN_CD AND FNT_RECEPT_HEAD.FN_PAY_CD = FNM_PAY.FN_PAY_CD AND FNT_RECEPT_HEAD.OP_HN = OPM_PT_LOCAL.OP_HN AND FNT_RECEPT_HEAD.PB_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD AND OPM_PT_LOCAL.OP_HN = OPM_PT.OP_HN)
AND ((FNT_RECEPT_HEAD.PB_CMP_CD = '1') AND ((DAYS(FNT_RECEPT_HEAD.FN_DOC_DATE)
BETWEEN DAYS('2013-09-01') and DAYS('2013-09-01'))) AND (FNT_RECEPT_HEAD.FN_PAY_STS <> 'CANCEL'))
group by
FNT_RECEPT_HEAD.PB_CMP_CD,
FNT_RECEPT_HEAD.FN_DOC_DATE,
FNT_RECEPT_HEAD.IP_AN,
FNT_RECEPT_HEAD.FN_PAID_STS,
FNT_RECEPT_HEAD.AR_CD,
FNT_RECEPT_HEAD.FN_PAY_CD,
FNT_RECEPT_HEAD.FN_PAY_STS,
FNM_PAY.FN_PAY_CD2,
FNM_PAY.FN_PAY_DES,
BCAR.NAME1,
OPM_PT_LOCAL.OP_HN_LOCAL,
OPM_PT.PB_PFX_DES,
OPM_PT.OP_NAME,
OPM_PT.OP_SNAME,
EMM_EMPLOYEE.PB_PFX_DES, EMM_EMPLOYEE.EM_NAME, EMM_EMPLOYEEEM_SNAME



SELECT
    b.PB_CMP_CD,
    b.FN_DOC_DATE,
    b.IP_AN,
    b.FN_PAID_STS,
    b.AR_CD,
    b.FN_PAY_CD,
    b.FN_PAY_STS,
    e.FN_PAY_CD2,
    e.FN_PAY_DES,
    h.NAME1,
    c.OP_HN_LOCAL,
    d.PB_PFX_DES,
    d.OP_NAME,
    d.OP_SNAME,
    (j.PB_PFX_DES||' '||j.EM_NAME||'   '||j.EM_SNAME) AS Sell,
    h.code,
    h.em_sell_cd,
    l.pack_name,
    k.ar_code,
    k.mk_pack_cd,
    Sum(a.FN_PAID_AMT) AS FN_PAID_AMT,
    sum(a.FN_DISC_AMT) AS FN_DISC_AMT
FROM FNT_RECEPT_DETAIL a
LEFT JOIN
    FNT_RECEPT_HEAD b ON(a.PB_CMP_CD=b.PB_CMP_CD
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_DATE=b.FN_DOC_DATE)
LEFT JOIN
    OPM_PT_LOCAL c ON(c.PB_CMP_CD=b.PB_CMP_CD
    AND c.OP_HN=b.OP_HN)
LEFT JOIN
    OPM_PT d ON(b.OP_HN=d.OP_HN)
LEFT JOIN
    FNM_CODE f ON (f.fn_cd=a.fn_cd)
LEFT JOIN
    BCAR h ON(h.code=b.ar_cd)
LEFT JOIN
    EMM_EMPLOYEE j ON(j.em_cd=h.em_sell_cd
    AND j.em_cmp_cd=h.em_cmp_sell_cd)
LEFT JOIN
    FNM_PAY e ON(e.fn_pay_cd=b.fn_pay_cd)
LEFT JOIN
    OPT_ASSIGN k ON(k.pb_cmp_cd=b.pb_cmp_cd and k.op_vt_date=b.op_vt_date and k.op_vt_no=b.op_vt_no and k.op_asgn_date=b.op_asgn_date and k.op_asgn_no=b.op_asgn_no)
left join
    MKM_PACK_H l on(l.mk_cmp_cd=k.pb_cmp_cd and l.mk_select='AR' and l.ar_cd=k.ar_code and l.pack_cd=k.mk_pack_cd)
WHERE b.PB_CMP_CD = '1'
    AND
    (
        (
            DAYS(b.FN_DOC_DATE) BETWEEN DAYS('2013-09-01') AND DAYS('2013-09-01')
        )
    )
    AND
    (
        b.FN_PAY_STS <> 'CANCEL'
    )
    AND b.fn_doc_type='002'
    AND not h.em_sell_cd in ('.', '...', '')
GROUP BY b.PB_CMP_CD,
    b.FN_DOC_DATE,
    b.IP_AN,
    b.FN_PAID_STS,
    b.AR_CD,
    b.FN_PAY_CD,
    b.FN_PAY_STS,
    e.FN_PAY_CD2,
    e.FN_PAY_DES,
    h.NAME1,
    c.OP_HN_LOCAL,
    d.PB_PFX_DES,
    d.OP_NAME,
    d.OP_SNAME,
    j.PB_PFX_DES,
    j.EM_NAME,
    j.EM_SNAME,
    h.code,
    h.em_sell_cd,
    l.pack_name,
    k.ar_code,
    k.mk_pack_cd
    
    
select * from FNM_PAY

select *

select * from FNT_RECEPT_HEAD

select * from BCAR where EM_CMP_SELL_CD='351560'

select * from MKM_PACK_H where mk_cmp_cd='1' and mk_select='AR' and ar_cd='361260'

select * from opm_pt

select * from OPT_ASSIGN

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2013000001'

select * from "Opt_document_media"

delete from "Opt_document_media" where id in 441


select * from IPT_VISIT where ip_an='2013008183' and ip_cmp_cd='1'

select * from ipt_visit where op_hn='2005031773' and ip_cmp_cd='1'



create index IDX_FNT_IP_KEEP3 on fnt_ip_keep(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no)

select * from OPT_ASSIGN

SELECT
    count(*) AS cancel_no,
    (
    CASE
        WHEN sum(fn_paid_amt) is null
        THEN 0
        ELSE sum(fn_paid_amt)
    END
    ) AS paid,
    (
    CASE
        WHEN sum(fn_disc_amt) is null
        THEN 0
        ELSE sum(fn_disc_amt)
    END
    ) AS disc,
    (
    CASE
        WHEN sum(fn_total_amt) is null
        THEN 0
        ELSE sum(fn_total_amt)
    END
    ) AS total,
    (
    CASE
        WHEN sum(FN_CREDIT) is null
        THEN 0
        ELSE sum(FN_CREDIT)
    END
    ) AS CREDIT,
    (
    CASE
        WHEN sum(FN_PAY_DEP_AMT) is null
        THEN 0
        ELSE sum(FN_PAY_DEP_AMT)
    END
    ) AS PAY_DEP_AMT,
    ((
    CASE
        WHEN sum(fn_total_amt) is null
        THEN 0
        ELSE sum(fn_total_amt)
    END
    )-(
    CASE
        WHEN sum(FN_PAY_DEP_AMT) is null
        THEN 0
        ELSE sum(FN_PAY_DEP_AMT)
    END
    )-(
    CASE
        WHEN sum(FN_CREDIT) is null
        THEN 0
        ELSE sum(FN_CREDIT)
    END
    )) AS DEP_AMT
FROM rpt_fin_ipd_docno
WHERE 1=1
    AND ip_an<>''
    AND pb_cmp_cd='1'
    AND fn_pay_sts='CANCEL'
    AND pb_now BETWEEN '2014-09-01 00:00:00' AND '2014-09-30 23:59:59'
    
    
select * from table(f_summerry_ipd_ar_code('1', date('2014-09-01'), date('2014-09-30'))) as a order by a.ar_code

select * from table(f_summerry_ipd_ar_code('1', date('2014-09-01'), date('2014-09-30'))) as a order by a.ar_code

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

select count(*) from BCCHARTOFACCOUNT

select * from fnm_code

select * from syscat.functions where  funcname='F_SUMMERRY_IPD_AR_CODE'

select * from PBM_DEPART where pb_dep_cmp_cd='1' and pb_dep_sts='F'

select * from OPT_ASSIGN

select * from syscat.functions where funcschema='DB2ADMIN'

select * from syscat.views where viewname='V_REG_FINOPD'

select a.PB_CMP_CD, , PtName(a.OP_HN) as PtName,
from OPT_ASSIGN a

where pb_cmp_cd='1' and op_vt_date='2014-10-09'


drop view v_reg_finopd21

CREATE view v_reg_finopd21
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        ptname,
        fn_pay_des,
        op_card_date,
        op_opd_card_date,
        op_new_sts,
        OP_ASGN_DATE,
        OP_ASGN_TIME,
        OP_ASGN_NO,
        OP_VT_NO,
        fn_pay_cd,
        PB_DEP_CD,
        pb_dep_des
    ) AS
SELECT
    a.pb_cmp_cd,
    a.op_hn,
    c.op_hn_local,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    d.fn_pay_des,
    c.op_card_date,
    c.op_opd_card_date,
    c.op_new_sts,
    a.OP_ASGN_DATE,
    a.OP_ASGN_TIME,
    a.OP_ASGN_NO,
    a.OP_VT_NO,
    a.fn_pay_cd,
    a.PB_DEP_CD,
    f.pb_dep_des
FROM opt_assign a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.op_hn=a.op_hn
    AND c.PB_CMP_CD=a.pb_cmp_cd)
LEFT JOIN
    fnm_pay d ON(d.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    PBM_DEPART f ON(f.pb_dep_cmp_cd=a.pb_dep_cmp_cd and a.PB_DEP_CD=f.PB_DEP_CD)
WHERE a.OP_ASGN_STS=''

select * from v_reg_finopd21
where pb_cmp_cd='1' and op_asgn_date='2014-10-09' and OP_ASGN_TIME between '07:00:00' and '10:00:00'
and fn_pay_cd='1'
order by fn_pay_cd, OP_ASGN_TIME


select * from IPT_VISIT where ip_cmp_cd='1'  and ip_an like 'OB%'

drop view v_reg_finipd22

CREATE view v_reg_finipd22
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        IP_AN,
        ptname,
        fn_pay_des,
        op_card_date,
        op_opd_card_date,
        op_new_sts,
        IP_ADM_DATE,
        IP_ADM_TIME,
        OP_ASGN_DATE,
        OP_ASGN_TIME,
        OP_ASGN_NO,
        OP_VT_NO,
        fn_pay_cd,
        PB_DEP_CD,
        pb_dep_des
    ) AS
select a.ip_cmp_cd,
    a.op_hn,
    c.op_hn_local,
    a.IP_AN,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    d.fn_pay_des,
    c.op_card_date,
    c.op_opd_card_date,
    c.op_new_sts,
    a.IP_ADM_DATE,
    a.IP_ADM_TIME,
    a.OP_ASGN_DATE,
    a.OP_ASGN_TIME,
    a.OP_ASGN_NO,
    a.OP_VT_NO,
    a.fn_pay_cd,
    a.ip_adm_frm_dep,
    f.pb_dep_des
from IPT_VISIT a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.op_hn=a.op_hn
    AND c.PB_CMP_CD=a.ip_cmp_cd)
LEFT JOIN
    fnm_pay d ON(d.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    PBM_DEPART f ON(f.pb_dep_cmp_cd=a.ip_adm_frm_dep_cmp_cd and a.ip_adm_frm_dep=f.PB_DEP_CD)
where a.ip_an like 'OB%' --and ip_adm_date

select * from syscat.tables where tabname like '%AP%' --and TABSchema='DB2ADMIN'

select * from syscat.views where viewname='IPD_CLAIM_SERVICE'

select * from ipd_claim_service where an='2010008916' and CompanyCode='1'

select --b.ph_drug_cd, b.ph_pay_qnty, b.ph_pri,
sum(b.ph_pay_qnty*b.ph_pri) from PHT_IHREQ a
left join PHT_IDREQ b on(a.pb_cmp_cd=b.pb_cmp_cd and a.PB_DEP_CD=b.pb_dep_cd and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO)
where a.pb_cmp_cd='1' and a.ip_an='2010008916'



group by b.ph_drug_cd, b.ph_pay_qnty, b.ph_pri

select * from FNT_IP_KEEP

select * from FNT_RECEPT_DETAIL_IPD

select b.* from PHT_IHREQ a
left join PHT_IDREQ b on(a.pb_cmp_cd=b.pb_cmp_cd and a.PB_DEP_CD=b.pb_dep_cd and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO)
where a.pb_cmp_cd='1' and a.ip_an='2010008916'

select * from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='1' and ip_an='2010008916' and fn_sts=''




select --b.pb_req_type, sum(b.FN_AMT*b.pb_req_qty)
--sum(a.fn_pay+a.fn_disc_amt)
b.PB_REQ_TYPE, b.pb_req_cd, sum(b.pb_req_qty),
sum(a.fn_pay+a.fn_disc_amt) --sum(b.fn_amt/b.pb_req_qty)
from FNT_RECEPT_DETAIL_IPD a
left join FNT_IP_KEEP b on(a.PB_CMP_CD=b.pb_cmp_cd and a.IP_AN=b.ip_an and b.recno=a.ref_rec_no)
left join fnm_code c on(b.fn_cd=c.fn_cd)
where a.pb_cmp_cd='1'
and a.ip_an='2010008916'
and b.PB_MODU_CD='PHAR'
and b.PB_REQ_TYPE in ('PAYIPD', 'RETIPD')
and b.PB_REQ_NO<>'' and a.FN_STS=''
and c.fn_expgrp3_cd in ('00003', '00004')
group by b.PB_REQ_TYPE, b.pb_req_cd


drop view v_eclaim_drug

create view v_eclaim_drug(pb_cmp_cd, ip_an, PB_REQ_TYPE, pb_req_cd, pb_req_qty, pb_sum_amt)
as
select
a.pb_cmp_cd, a.ip_an, b.PB_REQ_TYPE, b.pb_req_cd, sum(b.pb_req_qty), sum(a.fn_pay+a.fn_disc_amt)
from FNT_RECEPT_DETAIL_IPD a
left join FNT_IP_KEEP b on(a.PB_CMP_CD=b.pb_cmp_cd and a.IP_AN=b.ip_an and b.recno=a.ref_rec_no)
left join fnm_code c on(b.fn_cd=c.fn_cd)
where
b.PB_MODU_CD='PHAR'
and b.PB_REQ_TYPE in ('PAYIPD', 'RETIPD')
and b.PB_REQ_NO<>'' and a.FN_STS=''
and c.fn_expgrp3_cd in ('00003', '00004')
group by a.pb_cmp_cd, a.ip_an, b.PB_REQ_TYPE, b.pb_req_cd


create view v_eclaim_opd_drug(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, PB_REQ_TYPE, pb_req_cd, pb_req_qty, pb_sum_amt)
as
select
a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no, b.PB_REQ_TYPE, b.pb_req_cd, sum(b.pb_req_qty), sum(a.fn_pay+a.fn_disc_amt)
from FNT_RECEPT_DETAIL_OPD a
left join FNT_OP_KEEP b on(a.PB_CMP_CD=b.pb_cmp_cd and a.op_hn=b.op_hn and b.recno=a.ref_rec_no)
left join fnm_code c on(b.fn_cd=c.fn_cd)
where
b.PB_MODU_CD='PHAR'
and b.PB_REQ_TYPE in ('PAYOPD', 'RETOPD')
and b.PB_REQ_NO<>'' and a.FN_STS=''
and c.fn_expgrp3_cd in ('00003', '00004')
group by a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no, b.PB_REQ_TYPE, b.pb_req_cd

select * from FNT_OP_KEEP

select
a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no, b.PB_REQ_TYPE, b.pb_req_cd, b.pb_req_qty, b.pb_req_no , sum(a.fn_pay+a.fn_disc_amt)
from FNT_RECEPT_DETAIL_OPD a
left join FNT_OP_KEEP b on(a.PB_CMP_CD=b.pb_cmp_cd and a.op_hn=b.op_hn and b.recno=a.ref_rec_no)
left join fnm_code c on(b.fn_cd=c.fn_cd)
where
b.PB_MODU_CD='PHAR'
and b.PB_REQ_TYPE in ('PAYOPD', 'RETOPD')
and b.PB_REQ_NO<>'' and a.FN_STS=''
and c.fn_expgrp3_cd in ('00003', '00004')
and a.pb_cmp_cd='1' and a.op_hn='2015000001' and a.op_vt_date='2015-01-01' and a.op_vt_no=32 and a.op_asgn_date='2015-01-01' and a.op_asgn_no=73
group by a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no, b.PB_REQ_TYPE, b.pb_req_cd, b.pb_req_qty,  b.pb_req_no

select * from pht_odreq  where pb_cmp_cd='1' and ph_doc_type='PAYOPD' and ph_doc_no='158/000003'

select * from v_eclaim_opd_drug where pb_cmp_cd='1' and op_hn='2015000001'

select * from v_eclaim_drug where pb_cmp_cd='1' and ip_an='2010008916'

select * from PHM_DRUG where ph_drug_cd='SODT-02'

select * from FNT_RECEPT_DETAIL_IPD

select * from FNT_IP_KEEP

select * from FNM_CODE

select * from FNM_EXPEND_GRP3

CREATE view ipd_claim_service
    (
        companycode,
        an,
        Code,
        Description,
        Amount
    ) AS
SELECT
    IPT_VISIT.IP_CMP_CD AS companycode,
    IPT_VISIT.IP_AN AS an,
    FNM_EXPEND_GRP3.FN_EXPGRP3_CD AS Code,
    FNM_EXPEND_GRP3.FN_EXPGRP3_DES AS Description,
    sum(FNT_RECEPT_DETAIL.FN_PAID_AMT) AS Amount
FROM FNM_CODE,
    FNM_PAY,
    FNT_RECEPT_DETAIL,
    FNT_RECEPT_HEAD,
    FNM_EXPEND_GRP3,
    OPM_PT,
    OPM_PT_LOCAL,
    FNM_EXPEND_GRP1,
    FNM_EXPEND_GRP2,
    IPT_VISIT
WHERE
    (
        FNT_RECEPT_DETAIL.PB_CMP_CD = FNT_RECEPT_HEAD.PB_CMP_CD
        AND FNT_RECEPT_DETAIL.FN_DOC_NO = FNT_RECEPT_HEAD.FN_DOC_NO
        AND FNT_RECEPT_DETAIL.FN_DOC_TYPE = FNT_RECEPT_HEAD.FN_DOC_TYPE
        AND FNM_CODE.FN_CD = FNT_RECEPT_DETAIL.FN_CD
        AND FNM_CODE.FN_EXPGRP3_CD = FNM_EXPEND_GRP3.FN_EXPGRP3_CD
        AND FNM_PAY.FN_PAY_CD = FNT_RECEPT_HEAD.FN_PAY_CD
        AND OPM_PT.OP_HN = OPM_PT_LOCAL.OP_HN
        AND FNT_RECEPT_HEAD.PB_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD
        AND FNT_RECEPT_HEAD.OP_HN = OPM_PT_LOCAL.OP_HN
        AND FNM_CODE.FN_EXPGRP1_CD = FNM_EXPEND_GRP1.FN_EXPGRP1_CD
        AND FNM_CODE.FN_EXPGRP2_CD = FNM_EXPEND_GRP2.FN_EXPGRP2_CD
        AND FNT_RECEPT_HEAD.IP_AN = IPT_VISIT.IP_AN
        AND FNT_RECEPT_HEAD.PB_CMP_CD = IPT_VISIT.IP_CMP_CD
    )
    AND
    ( --(
        --            FNT_RECEPT_HEAD.IP_AN = '2012000736'
        --        )
        --        AND
        --        (
        --            FNT_RECEPT_DETAIL.PB_CMP_CD = '1'
        --        )
        --        AND
        (
            FNT_RECEPT_HEAD.FN_PAY_STS <> 'CANCEL'
        )
        AND
        (
            IPT_VISIT.IP_DISCHR_DATE IS NOT NULL
        )
    )
GROUP BY IPT_VISIT.IP_CMP_CD,
    IPT_VISIT.IP_AN,
    FNM_EXPEND_GRP3.FN_EXPGRP3_CD,
    FNM_EXPEND_GRP3.FN_EXPGRP3_DES
    
select * from bcar where code='580024'
    
select * from OPT_ASSIGN where pb_cmp_cd='27' and op_hn='2015009217'

update OPT_ASSIGN set ar_code='580024' where pb_cmp_cd='27' and op_hn='2015009217'

select * from IPT_VISIT where ip_an like '2015%' and ip_cmp_cd='1'

update

select * from EMM_EMPLOYEE where em_cd='530244' and em_cmp_cd='1'

select * from syscat.views where viewname='SEARCH_CLAIM_OPD'

drop view SEARCH_CLAIM_OPD

CREATE view SEARCH_CLAIM_OPD
    (
        hcode,
        PB_CMP_CD,
        HN,
        HN_LOCAL,
        OP_VT_NO,
        OP_VT_DATE,
        OP_ASGN_NO,
        OP_ASGN_DATE,
        FN_DOC_TYPE,
        FN_DOC_NO,
        pt_name,
        op_id_no,
        fn_pay_des,
        FN_PAY_CD,
        doctor,
        amount
    ) AS
SELECT
    f.pb_nsho_id AS hcode,
    a.PB_CMP_CD,
    a.OP_HN AS HN,
    d.OP_HN_LOCAL AS HN_LOCAL,
    a.OP_VT_NO,
    a.OP_VT_DATE,
    a.OP_ASGN_NO,
    a.OP_ASGN_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) AS pt_name,
    c.op_id_no,
    e.fn_pay_des,
    a.FN_PAY_CD,
    GETUSER(b.dr_cmp_cd, b.dr_cd) AS doctor,
    (
    SELECT
        sum(aa.FN_PAID_AMT)
    FROM fnt_recept_detail aa
    WHERE aa.PB_CMP_CD=a.PB_CMP_CD
        AND aa.FN_DOC_TYPE=a.fn_doc_type
        AND aa.FN_DOC_NO=a.fn_doc_no
    ) AS amount
FROM fnt_recept_head a
LEFT JOIN
    opt_assign b ON(b.pb_cmp_cd=a.pb_cmp_cd
    AND b.op_vt_no=a.op_vt_no
    AND b.op_vt_date=a.op_vt_date
    AND b.op_asgn_no=a.op_asgn_no
    AND b.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local d ON(d.op_hn=a.op_hn
    AND d.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNM_PAY e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
WHERE a.FN_DOC_TYPE in ('002')
    AND a.OP_HN<>''
    AND a.FN_PAY_STS=''
    
select * from opd_claim_service

select * from syscat.views where viewname='OPD_CLAIM_SERVICE'
    
CREATE view opd_claim_service
    (
        companycode,
        op_hn,
        fn_doc_type,
        fn_doc_no,
        Code,
        Description,
        Amount
    ) AS
SELECT
    a.PB_CMP_CD AS companycode,
    a.OP_HN AS op_hn,
    a.fn_doc_type,
    a.fn_doc_no,
    c.FN_EXPGRP3_CD,
    f.FN_EXPGRP3_DES,
    sum(b.FN_PAID_AMT) AS Amount
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_TYPE=b.fn_doc_type
    AND a.FN_DOC_NO=b.fn_doc_no)
LEFT JOIN
    FNM_CODE c ON(c.FN_CD=b.FN_CD)
LEFT JOIN
    opm_pt_local d ON(a.PB_CMP_CD=d.pb_cmp_cd
    AND a.OP_HN=d.op_hn)
LEFT JOIN
    FNM_EXPEND_GRP3 f ON(f.FN_EXPGRP3_CD=c.FN_EXPGRP3_CD)
GROUP BY a.PB_CMP_CD,
    a.op_hn,
    a.fn_doc_type,
    a.fn_doc_no,
    c.FN_EXPGRP3_CD,
    f.FN_EXPGRP3_DES
    
CREATE view SEARCH_CLAIM_UC_OPD
    (
        hcode,
        PB_CMP_CD,
        HN,
        HN_LOCAL,
        OP_VT_NO,
        OP_VT_DATE,
        OP_ASGN_NO,
        OP_ASGN_DATE,
        FN_DOC_TYPE,
        FN_DOC_NO,
        pt_name,
        op_id_no,
        fn_pay_des,
        FN_PAY_CD,
        doctor,
        amount
    ) AS
SELECT
    f.pb_nsho_id AS hcode,
    a.PB_CMP_CD,
    a.OP_HN AS HN,
    d.OP_HN_LOCAL AS HN_LOCAL,
    a.OP_VT_NO,
    a.OP_VT_DATE,
    a.OP_ASGN_NO,
    a.OP_ASGN_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) AS pt_name,
    c.op_id_no,
    e.fn_pay_des,
    a.FN_PAY_CD,
    GETUSER(b.dr_cmp_cd, b.dr_cd) AS doctor,
    (
    SELECT
        sum(aa.FN_PAID_AMT)
    FROM fnt_recept_detail aa
    WHERE aa.PB_CMP_CD=a.PB_CMP_CD
        AND aa.FN_DOC_TYPE=a.fn_doc_type
        AND aa.FN_DOC_NO=a.fn_doc_no
    ) AS amount
FROM fnt_recept_head a
LEFT JOIN
    opt_assign b ON(b.pb_cmp_cd=a.pb_cmp_cd
    AND b.op_vt_no=a.op_vt_no
    AND b.op_vt_date=a.op_vt_date
    AND b.op_asgn_no=a.op_asgn_no
    AND b.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local d ON(d.op_hn=a.op_hn
    AND d.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNM_PAY e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
WHERE --a.FN_DOC_TYPE in ('002')
    --AND
    a.OP_HN<>''
    AND a.FN_PAY_STS=''
    
select * from syscat.views where viewname='OPD_CLAIM_P1'

CREATE view opd_claim_p1_uc
    (
        hcode,
        PB_CMP_CD,
        HN,
        HN_LOCAL,
        FN_DOC_TYPE,
        FN_DOC_NO,
        idtype,
        pid,
        titles,
        fname,
        lname,
        op_birth,
        sex,
        marry_status,
        nations,
        occupa,
        hmain,
        OP_VT_NO,
        OP_VT_DATE,
        OP_ASGN_NO,
        OP_ASGN_DATE,
        OP_ASGN_TIME,
        svctype,
        maininscl,
        status,
        amount
    ) AS
SELECT
    '11583 กล้วยน้ำไท,รพ.' AS hcode,
    a.PB_CMP_CD,
    a.OP_HN AS HN,
    d.OP_HN_LOCAL AS HN_LOCAL,
    a.FN_DOC_TYPE AS FN_DOC_TYPE,
    a.FN_DOC_NO AS FN_DOC_NO,
    '1' AS idtype,
    c.op_id_no AS pid,
    claim_convert_pfx(c.pb_pfx_des) AS titles,
    c.op_name AS fname,
    c.op_sname AS lname,
    c.op_birth,
    claim_convert_sex(c.op_sex) AS sex,
    claim_conv_marry(c.op_mry_sts) AS marry_status,
    '099' AS nations,
    '000' AS occupa,
    '11583 รพ.กล้วยน้ำไท' AS hmain,
    b.OP_VT_NO,
    b.OP_VT_DATE,
    b.OP_ASGN_NO,
    b.OP_ASGN_DATE,
    b.OP_ASGN_TIME,
    '2' AS svctype,
    'UCS' AS maininscl,
    '1' AS status,
    (
    SELECT
        sum(aa.FN_PAID_AMT)
    FROM fnt_recept_detail aa
    WHERE aa.PB_CMP_CD=a.PB_CMP_CD
        AND aa.FN_DOC_TYPE=a.fn_doc_type
        AND aa.FN_DOC_NO=a.fn_doc_no
    ) AS amount
FROM fnt_recept_head a
LEFT JOIN
    opt_assign b ON(b.pb_cmp_cd=a.pb_cmp_cd
    AND b.op_vt_no=a.op_vt_no
    AND b.op_vt_date=a.op_vt_date
    AND b.op_asgn_no=a.op_asgn_no
    AND b.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local d ON(d.op_hn=a.op_hn
    AND d.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNM_PAY e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
WHERE --a.FN_DOC_TYPE='002'
    a.OP_HN<>''
    AND a.FN_PAY_STS=''
    AND a.IP_AN=''
    
select * from SEARCH_CLAIM_OPD_UC where hn_local='2015000001' and pb_cmp_cd='1' and op_vt_date='2015-01-01' and FN_DOC_TYPE='002'

select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2006030877'

select --sum(pb_sum_amt)
*
from v_eclaim_opd_drug where pb_cmp_cd='1' and op_hn='2006030877' and op_vt_date='2015-01-25' and op_vt_no=492 and op_asgn_date='2015-01-25' and op_asgn_no=576

select * from PHM_DRUG where ph_drug_cd='/NSS-85'

select * from opd_claim_p1_uc where hn='2015000001' and pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2015000132'

select * from syscat.functions where funcname='CLAIM_CONVERT_PFX'

select * from opm_pt where op_hn='2015000001'

update opm_pt set op_sex='ชาย' where op_hn='2015000001'


select * from syscat.views where viewname='V_FIN_OPD_ICD10'

select * from pbm_cmp

select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW_2';

drop view V_INSOPDPAT_F13_NEW_2;

CREATE view V_INSOPDPAT_F13_NEW_2
    (
        PB_CMP_CD,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        OP_ID_NO,
        OP_ASGN_DATE,
        OP_ASGN_TIME,
        IDTYPE,
        UUC,
        OP_DEP,
        DOB,
        Sex,
        FName,
        LName,
        TITLE
        --fn_doc_type
    ) AS
SELECT
    h.PB_CMP_CD,
    h.OP_ASGN_NO,
    b.OP_HN_LOCAL,
    coalesce(a.OP_ID_NO, '') AS OP_ID_NO,
    h.OP_ASGN_DATE,
    c.OP_ASGN_TIME,
    '1' AS IDTYPE,
    '1' AS UUC,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.op_birth AS DOB,
    (
    CASE
        WHEN rtrim(ltrim(a.op_sex))='นาย'
        THEN '1'
        ELSE '2'
    END
    ) AS Sex,
    a.op_name AS FName,
    a.op_sname AS LName,
    coalesce(a.pb_pfx_des, '1') AS TITLE
    --d.fn_doc_type
FROM PBT_OPD_ICD10H h
LEFT JOIN
    OPM_PT a ON (h.OP_HN=a.op_hn)
LEFT JOIN
    OPM_PT_LOCAL b ON (b.OP_HN = a.OP_HN
    AND b.pb_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN c ON (h.PB_CMP_CD=c.PB_CMP_CD
    AND h.OP_HN = c.OP_HN
    AND h.op_vt_date = c.op_vt_date
    AND h.op_vt_no = c.op_vt_no
    AND h.op_asgn_date = c.op_asgn_date
    AND h.op_asgn_no = c.op_asgn_no)
LEFT JOIN
    FNT_RECEPT_HEAD d ON(h.pb_cmp_cd=d.pb_cmp_cd
    AND h.op_hn=d.op_hn
    AND h.op_vt_date=d.op_vt_date
    AND h.op_vt_no=d.op_vt_no
    AND h.op_asgn_no=d.op_asgn_no
    AND h.op_asgn_date=d.op_asgn_date)
LEFT JOIN
    fnm_pay f ON(d.fn_pay_cd=f.FN_PAY_CD)
WHERE --b.pb_cmp_cd='1' and c.op_asgn_date between '2013-10-01' and '2013-10-01' and
    f.fn_pay_cd2='U'
    AND d.fn_pay_sts=''
    AND d.op_hn<>''
    and d.fn_pay_cd='พก'
    AND d.fn_doc_type in ('002', '003')
    AND c.dr_cd<>'NODOC'


select * from PBM_CMP

select * from FNT_RECEPT_HEAD where pb_cmp_cd='10' and fn_pay_cd='พก' and op_vt_date between '2015-05-01' and '2015-12-31'

CREATE view V_INSOPDPAT_F13_NEW_2_test
    (
        PB_CMP_CD,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        OP_ID_NO,
        OP_ASGN_DATE,
        OP_ASGN_TIME,
        IDTYPE,
        UUC,
        OP_DEP,
        DOB,
        Sex,
        FName,
        LName,
        TITLE
        --fn_doc_type
    ) AS
    
SELECT
    h.PB_CMP_CD,
    h.OP_ASGN_NO,
    b.OP_HN_LOCAL,
    coalesce(a.OP_ID_NO, '') AS OP_ID_NO,
    h.OP_ASGN_DATE,
    c.OP_ASGN_TIME,
    '1' AS IDTYPE,
    '1' AS UUC,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.op_birth AS DOB,
    (
    CASE
        WHEN rtrim(ltrim(a.op_sex))='นาย'
        THEN '1'
        ELSE '2'
    END
    ) AS Sex,
    a.op_name AS FName,
    a.op_sname AS LName,
    coalesce(a.pb_pfx_des, '1') AS TITLE
    --d.fn_doc_type
FROM PBT_OPD_ICD10H h
LEFT JOIN
    OPM_PT a ON (h.OP_HN=a.op_hn)
LEFT JOIN
    OPM_PT_LOCAL b ON (b.OP_HN = a.OP_HN
    AND b.pb_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN c ON (h.PB_CMP_CD=c.PB_CMP_CD
    AND h.OP_HN = c.OP_HN
    AND h.op_vt_date = c.op_vt_date
    AND h.op_vt_no = c.op_vt_no
    AND h.op_asgn_date = c.op_asgn_date
    AND h.op_asgn_no = c.op_asgn_no)
LEFT JOIN
    FNT_RECEPT_HEAD d ON(h.pb_cmp_cd=d.pb_cmp_cd
    AND h.op_hn=d.op_hn
    AND h.op_vt_date=d.op_vt_date
    AND h.op_vt_no=d.op_vt_no
    AND h.op_asgn_no=d.op_asgn_no
    AND h.op_asgn_date=d.op_asgn_date)
LEFT JOIN
    fnm_pay f ON(d.fn_pay_cd=f.FN_PAY_CD)
WHERE b.pb_cmp_cd='10' and c.op_asgn_date between '2015-10-01' and '2015-10-01' and
    f.fn_pay_cd2='U'
    AND d.fn_pay_sts=''
    AND d.op_hn<>''
    and d.fn_pay_cd='พก'
    AND d.fn_doc_type='002'
    AND c.dr_cd<>'NODOC'


select * from V_INSOPDPAT_F13_NEW_2_Test where pb_cmp_cd='1' and op_asgn_date between '2015-10-01' and '2015-12-31'

select * from scm_user_detail where pb_cmp_cd='16' order by pb_user


select * from EMM_EMPLOYEE where em_cmp_cd='530155'

select * from OPT_DOCUMENT_MEDIA where pb_cmp_cd='1' and op_hn='1998014346' and op_vt_date='2016-07-22' and type_id=20;

select * from OPT_DOCUMENT_MEDIA where pb_cmp_cd='1' and op_hn='2004028076' and op_vt_date='2015-04-04' and type_id=12;


select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='2016021800' and fn_doc_type='002'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2012010972' and op_vt_date='2016-06-18' and op_vt_no=22;