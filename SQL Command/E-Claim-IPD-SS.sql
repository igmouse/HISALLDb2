select * from syscat.views where viewname='SEARCH_CLAIM'

select * from syscat.views where viewname='SEARCH_CLAIM_OPD'

drop view SEARCH_CLAIM_OPD_SS

CREATE view SEARCH_CLAIM_OPD_SS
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
WHERE a.FN_DOC_TYPE in ('003')
    AND a.OP_HN<>''
    AND a.FN_PAY_STS=''
    
select * from syscat.views where viewname='OPD_CLAIM_P1'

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

CREATE view opd_claim_p1_ss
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
    '11583 กล้วยน้ำไท,รพ.' AS hmain,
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
WHERE a.FN_DOC_TYPE='003'
    AND a.OP_HN<>''
    AND a.FN_PAY_STS=''
    AND a.IP_AN=''
    
select * from SEARCH_CLAIM_OPD_SS where hn_local='2013024380' and pb_cmp_cd='1' and op_vt_date='2014-06-01'

select * from opd_claim_p1 where hn='1997009366' and pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2014094056'

CREATE view Search_claim
    (
        hcode,
        PB_CMP_CD,
        HN,
        HN_LOCAL,
        AN,
        IP_ADM_DATE,
        IP_DISCHR_DATE,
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
    a.IP_AN AS AN,
    b.IP_ADM_DATE,
    b.IP_DISCHR_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) AS pt_name,
    c.op_id_no,
    e.fn_pay_des,
    a.FN_PAY_CD,
    GETUSER(b.ip_att_dr1_cmp_cd, b.ip_att_dr1) AS doctor,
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
    ipt_visit b ON(b.ip_an=a.ip_an
    AND b.ip_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local d ON(d.op_hn=a.op_hn
    AND d.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNM_PAY e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
WHERE a.FN_DOC_TYPE='003'


drop view Search_claim_SS

CREATE view Search_claim
    (
        hcode,
        PB_CMP_CD,
        HN,
        HN_LOCAL,
        AN,
        IP_ADM_DATE,
        IP_DISCHR_DATE,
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
    a.IP_AN AS AN,
    b.IP_ADM_DATE, --b.IP_ADM_TIME,
    b.IP_DISCHR_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO, --b.IP_DISCHR_TIME,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) AS pt_name,
    c.op_id_no,
    e.fn_pay_des,
    a.FN_PAY_CD,
    GETUSER(b.ip_att_dr1_cmp_cd, b.ip_att_dr1) AS doctor,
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
    ipt_visit b ON(b.ip_an=a.ip_an
    AND b.ip_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local d ON(d.op_hn=a.op_hn
    AND d.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNM_PAY e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
WHERE a.FN_DOC_TYPE='003'

select * from FNM_PAY

select * from ipt_visit a
left join FNM_PAY b on(b.fn_pay_cd=a.fn_pay_cd)
where b.fn_pay_cd2='S' and a.OP_VT_DATE='2014-01-01'
                                                                    OWNRIGHTPID


CREATE view Search_claim_SS
    (
        hcode,
        PB_CMP_CD,
        HN,
        HN_LOCAL,
        AN,
        IP_ADM_DATE,
        IP_DISCHR_DATE,
        pt_name,
        op_id_no,
        fn_pay_des,
        FN_PAY_CD,
        doctor
    ) AS
select e.pb_nsho_id AS hcode,
    a.IP_CMP_CD as PB_CMP_CD,
    a.OP_HN AS HN,
    c.OP_HN_LOCAL AS HN_LOCAL,
    a.IP_AN AS AN,
    a.IP_ADM_DATE,
    a.IP_DISCHR_DATE,
    (b.pb_pfx_des||' '||b.op_name||'   '||b.op_sname) AS pt_name,
    b.op_id_no,
    d.fn_pay_des,
    a.FN_PAY_CD,
    GETUSER(a.ip_att_dr1_cmp_cd, a.ip_att_dr1) AS doctor
from ipt_visit a
left join opm_pt b on (a.OP_HN=b.op_hn)
left join opm_pt_local c on (a.OP_HN=c.op_hn and a.IP_CMP_CD=c.pb_cmp_cd)
left join FNM_PAY d on(a.FN_PAY_CD=d.FN_PAY_CD)
LEFT JOIN PBM_CMP e ON(e.pb_cmp_cd=a.ip_cmp_cd)

where a.IP_CMP_CD='1' and a.IP_AN='2014000011' and d.fn_pay_cd2='S'

select * from syscat.views where viewname='IPD_CLAIM_SERVICE'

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
    
    
select * from EMM_EMPLOYEE where em_type='D'

drop view Search_claim

CREATE view Search_claim
    (
        hcode,
        PB_CMP_CD,
        HN,
        HN_LOCAL,
        AN,
        IP_ADM_DATE,
        IP_DISCHR_DATE,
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
    a.IP_AN AS AN,
    b.IP_ADM_DATE, --b.IP_ADM_TIME,
    b.IP_DISCHR_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO, --b.IP_DISCHR_TIME,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) AS pt_name,
    c.op_id_no,
    e.fn_pay_des,
    a.FN_PAY_CD,
    GETUSER(b.ip_att_dr1_cmp_cd, b.ip_att_dr1) AS doctor,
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
    ipt_visit b ON(b.ip_an=a.ip_an
    AND b.ip_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local d ON(d.op_hn=a.op_hn
    AND d.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNM_PAY e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
WHERE a.FN_DOC_TYPE='003' and a.fn_pay_sts<>'CANCEL'

select * from fnt_recept_head

select * from FNT_IP_KEEP where pb_cmp_cd='1' andi fn_cd='' and fn_trn_date between '2013-01-01' and '2013-02-01'

select * from E560104

select * from EMM_EMPLOYEE where em_cd='E560104'

select * from EMM_EMPLOYEE where em_cd='E560104'


select * from tranfer_hn_d1 where pb_cmp_cd='1' and op_vt_date='2014-01-01'

select * from FNM_PAY

select a.OP_VT_DATE, c.op_hn_local from FNT_RECEPT_HEAD a
left join FNM_PAY b on(a.FN_PAY_CD=b.fn_pay_cd)
left join OPM_PT_LOCAL c on(a.OP_HN=c.op_hn and a.PB_CMP_CD=c.pb_cmp_cd)
where a.pb_cmp_cd='1' and a.OP_VT_DATE='2014-01-01' and b.fn_pay_cd2='S'

select * from syscat.views where viewname='OPD_CLAIM_ICD10'

select * from opd_claim_icd10 where op_hn='2001009525' and pb_cmp_cd='1' and op_vt_date='2014-01-01' and op_vt_no=56 and op_asgn_date='2014-01-01' and op_asgn_no=104


select * from EMM_EMPLOYEE where em_cd='341940' and em_cmp_cd='1'

CREATE view opd_claim_icd10
    (
        PB_CMP_CD,
        OP_HN,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        ICD10_DIAG_CD,
        ICD10_TYPE,
        doc_lic_no
    ) AS
    
SELECT
    a.PB_CMP_CD,
    a.OP_HN,
    a.op_vt_date,
    a.op_vt_no,
    a.op_asgn_date,
    a.op_asgn_no,
    b.ICD10_DIAG_CD,
    b.ICD10_TYPE,
    DR_LIC_NO(a.pb_cmp_cd, a.icd10_dr_cd) AS doc_lic_no,
    a.icd10_dr_cd
FROM PBT_OPD_ICD10H a
LEFT JOIN
    PBT_OPD_ICD10D b ON(b.pb_cmp_cd=a.pb_cmp_cd
    AND b.OP_HN=a.OP_HN
    AND b.op_vt_date=a.op_vt_date
    AND b.op_vt_no=a.op_vt_no
    AND b.op_asgn_date=a.op_asgn_date
    AND b.op_asgn_no=a.op_asgn_no)
where a.op_hn='2001009525' and a.pb_cmp_cd='1' and a.op_vt_date='2014-01-01' and a.op_vt_no=56 and a.op_asgn_date='2014-01-01' and a.op_asgn_no=104

select * from EMM_EMPLOYEE where em_name='วัชราภรณ์'


select DR_LIC_NO('1', '342258') AS doc_lic_no, GETUSER('1', '342258') AS doctor from pbm_cmp


select pb_icd10_cd, pb_icd10_des from PBM_ICD10

select pb_icd9_cd, pb_icd9_des from PBM_ICD9

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2014058744' and op_vt_date='2014-06-08' and op_asgn_no=315


select * from syscat.views where viewname='V_DRUG_NEW'

CREATE view V_DRUG_NEW
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        PH_PRI,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        PH_DRUG_CD,
        PH_PAY_QNTY,
        clinic,
        ph_tradname,
        ph_unit_des,
        PH_DRUG_OPPP,
        price
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd, --sum(round(f.fn_amt, 0)) AS PH_PRI,
    sum(f.fn_amt) AS PH_PRI,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd AS PH_DRUG_CD,
    sum(f.pb_req_qty) AS PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    sum(f.fn_amt)/sum(f.pb_req_qty) AS price
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_type=b.FN_DOC_type)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
    phm_drug q ON (q.ph_drug_cd=f.pb_req_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2010064515' and a.op_asgn_date='2013-10-10' and
    a.fn_pay_sts='' --AND a.FN_DOC_TYPE='002'
    --AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31' --and a.FN_DOC_NO='2013028933'
GROUP BY a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd, --f.pb_req_qty,
    x.PB_DEP_CD,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp
    
select * from phm_drug      100558000000920910181597


select * from IPT_VISIT where ip_cmp_cd='1' and ip_an='2014006544'


select * from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2014006544'

select * from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2014006609'

update FNT_IP_KEEP set fn_amt=8050 where recno=7091850


update FNT_IP_KEEP set fn_amt=8050 where recno=7099394

select * from op 2006038221

select * from XRT_DETAIL where pb_cmp_cd='1' and xr_req_no='2014025076'

update XRT_DETAIL set xr_pri=8050 where pb_cmp_cd='1' and xr_req_no='2014025076'


select * from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2014006533'

select * from IPT_ROOM where pb_cmp_cd='1' and ip_an='2014006635'

select * from IPT_ROOM where pb_cmp_cd='1' and ip_an in ('2014006635', '2014006629')

select * from IPT_ROOM_STATISTIC where ip_cmp_cd='1' and ip_an in ('2014006635', '2014006629')

2012023233

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2014006635'

select * from IPM_ROOM where pb_cmp_cd='1' and ip_an in ('2014006635', '2014006629')

select * from IPM_ROOM where pb_cmp_cd='1' and ip_rm_cd='KW5B_CHI-6' --and ip_an in ('2014006635', '2014006629')   6/8/2014 14:39:35

update IPM_ROOM set ip_adm_ophn='2012023233', ip_adm_date='2014-08-06 14:39:35',ip_an='2014006635', ip_rm_sts='A' where pb_cmp_cd='1' and ip_rm_cd='KW5B_CHI-6'

update IPT_ROOM set ip_chk_out_sts='', ip_chk_out_date=null, ip_chk_out_user=''  where recno=147357

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2014091615' and op_vt_date='2014-08-17' and op_vt_no=475

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2014091615' and fn_doc_no='2014029078'

select * from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='1' and ip_an='2014006492' and fn_doc_no='2014029078'

update FNT_RECEPT_HEAD set fn_pay_sts='' where pb_cmp_cd='1' and ip_an='2014006492' and fn_doc_no='2014029078'

update FNT_RECEPT_DETAIL_IPD set fn_sts='' where pb_cmp_cd='1' and ip_an='2014006492' and fn_doc_no='2014029078'

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2014091615' and op_vt_date='2014-08-17' and op_vt_no=475

update OPT_Assign set op_asgn_fn_sts='' where pb_cmp_cd='1' and op_hn='2014091615' and op_vt_date='2014-08-17' and op_vt_no=475


select * from syscat.views where viewname='V_CHECK_FINANCE'

select * from OPT_ASSIGN

select * from syscat.functions where funcname like '%GET%'

SELECT
  a.PB_CMP_CD, a.OP_HN, a.OP_VT_NO, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE, sum(a.fn_pay) AS fn_pay, GETUSERDR(a.pb_cmp_cd, c.dr_cd) as drNAme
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
    OPT_ASSIGN c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_VT_NO=c.op_vt_no
    AND a.OP_HN=c.op_hn
    AND a.OP_VT_date=c.op_vt_date
    AND a.OP_asgn_NO=c.OP_asgn_NO
    AND a.OP_asgn_date=c.op_asgn_date)
left join
    phm_drug d on (b.pb_req_cd=d.ph_drug_cd)
left join
    fnm_pay e on (c.fn_pay_cd= e.fn_pay_cd)
WHERE

    AND a.pb_cmp_cd='1'
    AND c.op_asgn_date BETWEEN '2014-05-01' AND '2014-05-10'
    AND a.fn_doc_type='001'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS=''
group by a.PB_CMP_CD, a.OP_HN, a.OP_VT_NO, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE, c.dr_cd


create view v_drug_except1(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, FN_DOC_NO, FN_DOC_TYPE,
OP_HN, op_hn_local, PTNAME, fn_pay_cd2, fn_cd,  fn_pay, dr_cd, DR_Name, pay5per)
as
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
    (sum(a.fn_pay)*5)/100 AS pay5per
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
    opm_pt g ON a.OP_HN=g.OP_HN ,
    phm_drug d,
    fnm_pay e
WHERE b.pb_req_cd= d.ph_drug_cd
    AND c.fn_pay_cd= e.fn_pay_cd
    AND a.fn_doc_type='001'
    AND b.pb_modu_cd='PHAR'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS=''
--    AND a.pb_cmp_cd='1'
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
    a.fn_cd
    

create view v_drug_exceptbydr1(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, FN_DOC_NO, FN_DOC_TYPE,
OP_HN, op_hn_local, PTNAME, fn_pay_cd2, fn_cd,  fn_pay, dr_cd, DR_Name, pay5per)
as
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
    (sum(a.fn_pay)*5)/100 AS pay5per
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
    opm_pt g ON a.OP_HN=g.OP_HN ,
    phm_drug d,
    fnm_pay e
WHERE b.pb_req_cd= d.ph_drug_cd
    AND c.fn_pay_cd= e.fn_pay_cd
    AND a.fn_doc_type='001'
    AND b.pb_modu_cd='PHAR'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS=''
--    AND a.pb_cmp_cd='1'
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
    a.fn_cd


create view v_drug_exceptMonth1(pb_cmp_cd, op_vt_date, fn_pay, pay5per)
as
SELECT
    c.pb_cmp_cd,
    c.op_vt_date,
    sum(a.fn_pay) AS fn_pay,
    (sum(a.fn_pay)*5)/100 AS pay5per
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
    opm_pt g ON a.OP_HN=g.OP_HN ,
    phm_drug d,
    fnm_pay e
WHERE b.pb_req_cd= d.ph_drug_cd
    AND c.fn_pay_cd= e.fn_pay_cd
    AND a.fn_doc_type='001'
    AND b.pb_modu_cd='PHAR'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS=''
--    AND a.pb_cmp_cd='1'
--    AND c.op_asgn_date BETWEEN '2014-09-01' AND '2014-09-15'
GROUP BY c.pb_cmp_cd,
    c.op_vt_date


ORDER BY c.pb_cmp_cd,
    c.op_vt_date,
    c.op_vt_no,
    c.op_asgn_date,
    c.op_asgn_no
    
select * from syscat.triggers

drop TRIGGER DB2ADMIN.TRG_VISIT;

CREATE TRIGGER DB2ADMIN.TRG_VISIT
BEFORE update ON DB2ADMIN.opt_visit REFERENCING NEW AS NEWROW OLD AS OLDROW
FOR EACH ROW MODE DB2SQL
--WHEN (OLDROW.OP_VT_STS='ADMIT' and NEWROW.OP_VT_STS='RECEIVE')
BEGIN atomic
  ---if OLDROW.OP_VT_STS='ADMIT' and NEWROW.OP_VT_STS='RECEIVE' then
  ---    set NEWROW.OP_VT_STS='ADMIT';
  ---end if;
  -- IPD
  if NEWROW.OP_VT_STS='RECEIVE' and OLDROW.OP_VT_STS='ADMIT' then
    set NEWROW.OP_VT_STS='ADMIT';
    --return;
  -- OPD
  elseif NEWROW.OP_VT_STS='RECEIVE' then
    set NEWROW.OP_VT_STS=OLDROW.OP_VT_STS;
    --return;
  end if;
  --if NEWROW.OP_VT_STS='RECEIVE' and OLDROW.OP_VT_STS='ADMIT' then
END


select * from pbm_cmp

select * from LBT_HEAD

select * from syscat.functions where funcschema='DB2ADMIN'

select pc.pb_cmp_cd as "CompanyCode", pc.pb_cmp_des as "CompanyName", PtName(lh.op_hn) as "PatientName" , lh.op_hn as "HospitalNumber",  ptl.op_hn_local as "LocalHospitalNumber", lh.op_vt_no as "VisitNumber", lh.op_vt_date as "VisitDate" from lbt_head lh left join opm_pt pt on (lh.OP_HN=pt.op_hn) left join opm_pt_local ptl on (lh.pb_cmp_cd=ptl.pb_cmp_cd and lh.OP_HN=ptl.op_hn)left join pbm_cmp pc on lh.pb_cmp_cd=pc.pb_cmp_cd left join opt_assign asgn on lh.PB_CMP_CD=asgn.pb_cmp_cd and lh.OP_VT_DATE=asgn.op_vt_date and lh.OP_VT_NO=asgn.op_vt_no and lh.OP_ASGN_DATE=asgn.op_asgn_date and lh.OP_ASGN_NO=asgn.op_asgn_no where lh.pb_cmp_cd='1' and lh.lb_req_no='2015056431'

select * from PBM_CTRL_DETAIL where pb_run_yr=2015

update PBM_CTRL_DETAIL set pb_run_no=100000 where pb_run_cd in ('FN_RECEIVE', 'FN_INVT', 'FN_EXPENSES', 'TRANFER2IPD')

update PBM_CTRL_DETAIL set pb_run_no=100000 where pb_run_cd = 'DEPOSIT' and pb_cmp_cd='GLOBAL'

select * from OPT_VISIT where pb_cmp_Cd='1' and op_hn='2004028635'

select * from PYT_HEAD where pb_cmp_cd='1' and ip_an='2015006265'

select * from PYT_detail where pb_cmp_cd='1' and py_req_no in ('2015001967', '2015001973')



SELECT
    a.py_cd AS cd,
    b.py_des AS deseng,
    c.fn_desthi AS desthai,
    a.py_req_no AS no,
    f.py_req_date AS date,
    CASE WHEN coalesce(a.pb_rec_cd, '')='CANCEL'
        then -a.py_pri
        ELSE a.py_pri
    END AS pri,
    CASE WHEN coalesce(a.pb_rec_cd, '')='CANCEL'
        then -(a.py_qty*a.py_pri)
        ELSE (a.py_qty*a.py_pri)
    END AS sumpri
FROM pyt_detail a
LEFT JOIN
    pym_code b ON(b.py_cd=a.py_cd
    AND a.py_grp=b.py_grp)
LEFT JOIN
    fnm_code c ON(c.fn_cd=a.fn_cd)
LEFT JOIN
    pyt_head f ON(f.py_req_no=a.py_req_no
    AND f.pb_cmp_cd=a.pb_cmp_cd)
WHERE a.pb_cmp_cd='1'
    AND f.ip_an='2015006265'
    AND f.op_hn='2015072030'
    AND f.op_vt_date='2015-07-28 00:00:00'
    AND f.op_vt_no=979
    AND f.op_asgn_date='2015-07-28 00:00:00'
    AND f.op_asgn_no=1161
ORDER BY a.py_req_no,
    f.py_req_date

      select * from PYT_detail where pb_cmp_cd='1' and py_req_no='2015001973'
    
SELECT
    a.ky_cd,
    b.ky_des,
    a.fn_cd,
    a.ky_cd,
    c.fn_desthi,
    a.ky_qty AS qty,
    CASE
        WHEN coalesce(a.pb_rec_cd, '')='CANCEL'
        THEN -a.Ky_pri
        ELSE a.Ky_pri
    END AS pri,
    CASE
        WHEN coalesce(a.pb_rec_cd, '')='CANCEL'
        THEN -(a.Ky_qty*a.ky_pri)
        ELSE (a.Ky_qty*a.ky_pri)
    END AS sumpri
FROM kyt_detail a
LEFT JOIN
    kym_code b ON(b.ky_cd=a.ky_cd
    AND a.ky_grp=b.ky_grp)
LEFT JOIN
    fnm_code c ON(c.fn_cd=a.fn_cd)
WHERE a.pb_cmp_cd=:pb_cmp_cd
    AND a.ky_req_no=:ky_req_no
    
    
select * from ipt_VITALSIGN where ip_cmp_cd='2' and ip_an='2015000014' order by ip_measure_datetime;

27/08/2015 17:52:23

update ipt_VITALSIGN set ip_measure_datetime='2015-08-27 17:00:00' where id=172028

select * from ipt_VITALSIGN where ip_cmp_cd='2' and ip_an='2010000237' order by ip_measure_datetime;

select * from XRM_CODE

select * from XRM_GRP


select * from syscat.views where viewname='V_OTHER_CHADETAIL'


create table pbm_codetouc
(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_procress varchar(20) default '',
       pb_grp varchar(20) default '',
       pb_code varchar(20) default '',
       pb_uc_code varchar(20) default '',
       pb_uc_pri double default 0,
       pb_status     varchar(20) not null default '',
       pb_user_create varchar(20) not null default '',
       pb_user_last varchar(20) not null default '',
       pb_user_now varchar(20) not null default '',
       pb_now timestamp default current timestamp
)



select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date='2016-02-01'

select * from fnm_code

CREATE view V_OTHER_CHADETAIL1
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        op_asgn_date,
        op_vt_date,
        op_vt_no,
        chageitem,
        fn_chageitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        qty,
        clinic,
        itemcode,
        procress
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    g.fn_changeitem_cd AS chageitem,
    f_Change_citem(g.fn_changeitem_cd) AS fn_chageitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(f.PB_DEP_CD) AS clinic,
    f.pb_req_cd AS itemcode,--,
    f.pb_modu_cd as procress
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    -- AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'
GROUP BY a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    f.PB_DEP_CD,
    f.pb_req_cd,
    f.pb_modu_cd --    f.pb_req_type,
    --  f.fn_ref_no





insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','BB002',' 23101', 720);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23102',' 23102', 1860);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','BB002',' 23151', 700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23152',' 23152', 1200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23153',' 23153', 700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','BB003',' 23201', 580);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','BB14',' 23202', 660);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23204',' 23204', 1800);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23205',' 23205', 2640);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23206',' 23206', 1800);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23207',' 23207', 2640);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23251',' 23251', 480);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','BB003',' 23252', 780);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','BB14',' 23253', 550);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','BB16',' 23254', 850);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','BBLDPRC',' 23255', 1650);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23256',' 23256', 1950);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23301',' 23301', 400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23302',' 23302', 4800);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23303',' 23303', 5520);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23304',' 23304', 7200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23305',' 23305', 9000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','BB004',' 23351', 380);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23352',' 23352', 4500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23353',' 23353', 6300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23354',' 23354', 7000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23355',' 23355', 8500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23356',' 23356', 7500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','BB006',' 23401', 400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23402',' 23402', 330);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','BB006',' 23451', 370);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23452',' 23452', 670);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23453',' 23453', 695);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23454',' 23454', 400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','b23455',' 23455', 370);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB','BB1','B23456',' 23456', 7000);


insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS HD',' 44101', 3100);

-- Test


insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS HD',' 44102', 3500);


update pbm_codetouc set pb_code='CTS HD', pb_uc_code='44102'  where id=56

insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS NS',' 44231', 5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS NC',' 44250', 5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS CH',' 44301', 5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS UA',' 44501', 5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS LA',' 44502', 5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS WA',' 44503', 9500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS OB',' 44210', 4000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS OTT',' 44220', 5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS OTI',' 44222', 5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS OTP',' 44233', 5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS OTO',' 44243', 5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS OTL',' 44260', 5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS OTTH',' 44261', 5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS OTPA',' 44511', 5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','18','CTS KD',' 44610', 5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','2','SPC IV',' 42601', 1950);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','1','ULT COLOR DROPPLER',' 43005', 1000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY','1','MRI- KNEE','45701', 8000);


select * from pbm_codetouc where pb_code='CTS HD'

delete from pbm_codetouc where id=56

update  pbm_codetouc set pb_code='MRI- KNEE' where id=55

select count(*) from pbm_codetouc --where pb_code='BB003'

update pbm_codetouc set pb_uc_code=rtrim(ltrim(pb_uc_code))





SELECT 'insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('''+Special+''', '''+Group+''', '''+Code1+''', '''+Code+''', '+Price+');'
FROM Sheet1;


select * from pbm_codetouc

delete from pbm_codetouc

insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '002', 'SPC ES', '42501',  1350);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '002', 'SPC ES', '42502',  1350);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '002', 'SPC ES', '42503',  1350);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '002', 'SPC GI', '42504',  1400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '002', 'SPC GT', '42505',  1700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '002', 'SPC BE', '42506',  1750);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '002', 'SPC BE', '42507',  2300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '002', 'SPC CY', '42603',  1800);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '001', 'ULT OT', '43004',  650);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '001', 'ULT UA', '43501',  650);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '001', 'ULT UP', '43501',  650);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '001', 'ULT LA', '43501',  650);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '001', 'ULT WHO', '43502',  650);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '001', 'ULT WA', '43502',  650);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '51310', '51310',  30);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '51311', '51311',  300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '51312', '51312',  400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '51313', '51313',  1000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '51314', '51314',  1500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '51410', '51410',  200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('PHAR', 'Z1', '///T-108', '51410',  200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('PHAR', 'Z1', '///T-82', '51410',  200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '51460', '51460',  500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '51461', '51461',  700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('PHAR', 'Z1', '///T-132', '71011',  900);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'B0058', '71011',  900);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G01', 'ORGA12', '71011',  900);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'A0038', '71011',  900);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'SET008', '71121',  200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'SUP007', '71121',  200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71211', '71210',  70);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71220', '71211',  90);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71230', '71220',  50);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71240', '71230',  100);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71240', '71240',  120);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71242', '71242',  1000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71260', '71260',  120);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'SUP005', '71340',  200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'B0035', '71340',  200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'SET006', '71340',  200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G07', 'SUP009', '71341',  400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G07', 'SET010', '71341',  400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('PHAR', 'Z1', '///T-37', '71341',  400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('PHAR', 'Z1', '///T-35', '71341',  400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G15', 'IPD001', '71341',  400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'SET006', '71341',  400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'B0035', '71341',  400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'P01', 'PAT083', '71342',  300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'SET007', '71510',  200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G07', 'SUP006', '71510',  200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G07', 'SUP010', '71511',  250);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'P01', 'PAT080', '71512',  250);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71532', '71532',  450);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'A0052', '71550',  40);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71552', '71552',  250);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '72940', '72940',  1700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23153', '23101',  720);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23102', '23102',  1860);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB002A', '23151',  700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB002B', '23151',  700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB002C', '23151',  700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB002D', '23151',  700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB002E', '23151',  700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB002', '23151',  700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23152', '23152',  1200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23153', '23153',  700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23251', '23201',  580);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB14', '23202',  660);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB15A', '23202',  660);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB15B', '23202',  660);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BBLDPRC', '23203',  1710);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23204', '23204',  1800);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23205', '23205',  2640);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23206', '23206',  1800);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23207', '23207',  2640);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23251', '23251',  480);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB003', '23252',  780);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB003A', '23252',  780);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB003B', '23252',  780);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB003C', '23252',  780);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB003D', '23252',  780);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB003E', '23252',  780);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB14', '23253',  550);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB16', '23254',  850);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BBLDPRC', '23255',  1650);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23256', '23256',  1950);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23301', '23301',  400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23302', '23302',  4800);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23303', '23303',  5520);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23304', '23304',  7200);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B2357', '23305',  9000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB004', '23351',  380);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB004A', '23351',  380);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB004B', '23351',  380);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB004C', '23351',  380);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB004D', '23351',  380);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB004E', '23351',  380);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23352', '23352',  4500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23353', '23353',  6300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23354', '23354',  7000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23355', '23355',  8500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23356', '23356',  7500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23305', '23357',  9500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB006', '23401',  400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23402', '23402',  330);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB10', '23403',  330);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB11', '23403',  330);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB12', '23403',  330);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB13', '23403',  330);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB18', '23403',  330);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB006A', '23451',  370);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB006B', '23451',  370);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB006C', '23451',  370);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB006D', '23451',  370);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB006E', '23451',  370);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'BB006', '23452',  670);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23453', '23453',  695);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23454', '23454',  400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23455', '23455',  370);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('LAB', 'BB1', 'B23456', '23456',  700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '1434', '1434',  2000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '1454', '1454',  2000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '002', 'SPC IV', '42601',  1950);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '001', 'ULT COLOR DROPPLER', '43005',  1000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS HD', '44101',  3100);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS HP', '44102',  4600);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OT', '44110',  4000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OT', '44111',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OT', '44140',  5350);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OT', '44201',  4000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OB', '44210',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OTT', '44220',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OTI', '44221',  3100);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OTI', '44222',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OT', '44223',  5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '022', 'CT NASO', '44230',  4000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS NS', '44230',  4000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '022', 'CT NASO', '44231',  5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS NS', '44231',  5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OTP', '44232',  2500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OTP', '44233',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OT', '44240',  5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS MAX', '44241',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OT', '44242',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OTO', '44243',  5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OT', '44243',  5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS NC', '44250',  5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS NC', '44252',  5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OTL', '44260',  5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OTTH', '44261',  5700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS CH', '44301',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS CH', '44310',  12000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS CH', '44302',  4000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS UA', '44501',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS LA', '44502',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS WA', '44503',  9500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OPTA', '44511',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS KD', '44610',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS ADRE', '44612',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', '018', 'CTS OT', '44701',  5000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI- MRA+MRV BRAIN', '45022',  15000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI-BRAIN', '45101',  8000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI PG', '45110',  8000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI BRAIN+CRANIAL', '45130',  4000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI L-S+SCREENING', '45141',  16000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI T-M  JOINT', '45201',  8000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI-ORBIT', '45211',  8000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI-IAC', '45220',  4000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI-NASOPHARYNX/NECK', '45230',  8000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI-SINUS', '45231',  8000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRA', 'MRA CALOTID', '45250',  12000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI CHEST', '45301',  8000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRA', 'MRA PUMONARY', '45310',  12000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI BREAST', '45330',  8000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI BREAST', '45331',  12000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRA', 'MRA-THORACIC', '45420',  12000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI-PELVIS', '45601',  4000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRA', 'MRA RENAL ARTERY', '45613',  12000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI-PROSTATF', '45640',  8000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'MRI-PROSTATF', '45642',  12000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('XRAY', 'MRI', 'Using Ferucabotran', '45901',  2500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G03', 'OPD099', '51212',  1000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '51411', '51411',  1500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '51412', '51412',  2000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G03', 'OPD088', '514420',  2000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G03', 'OPD066', '71530',  1300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G01', 'ORGA07', '71530',  1300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71531', '71531',  1400);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G01', 'ORGS01', '71540',  1300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G03', 'OPD043', '71540',  1300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G03', 'OPD057', '71540',  1300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G03', 'OPD055', '71540',  1300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71541', '71541',  1500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71542', '71542',  1900);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71543', '71543',  1600);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71544', '71544',  2900);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G01', 'ORGA04', '71551',  1000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', 'A0042', '71551',  1000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G03', 'OPD056', '71560',  2300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71561', '71561',  2500);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '71562', '71562',  3300);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G04', '72940', '72940',  1700);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G01', 'ORGA03', '5732',  2000);
insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G03', 'OPD064', '5732',  2000);































insert into pbm_codetouc(pb_procress, pb_grp, pb_code,pb_uc_code, pb_uc_pri)values('OTHER', 'G03', 'OPD055', '4413',  1300);