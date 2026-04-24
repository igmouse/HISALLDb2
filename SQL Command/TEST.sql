select * from syscat.views where viewname='V_CHAD_F13_NEW_1_2_1';

select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_1';

select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1';

select * from syscat.views where viewname='V_CHAD_F13_NEW_1_2'



select * from V_CHAD_F13_NEW_1_2 where pb_cmp_cd='13' and op_asgn_date between '2016-01-01' and '2016-02-28'

CREATE view V_CHAD_F13_NEW_1_2
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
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
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    f.pb_req_cd AS itemcode--,
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.fn_doc_type=b.fn_doc_type)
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
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='002'
    AND a.FN_PAY_CD='พก'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    AND
    ( ------- -
        f.fn_ref_no<>'' --OR f.fn_ref_no is null
        OR f.pb_req_type<>''-- OR f.pb_req_type is null
        OR f.pb_req_no<>''
    ) --and f.op_hn='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no


select * from syscat.views where viewname='V_CHACHT_F13_NEW_2_1';

select * from syscat.views where viewname='V_CHACHT_F13_NEW_2';

2003004130  02/01/2016

select * from V_CHACHT_F13_NEW_2 where pb_cmp_cd='1' and op_asgn_date between '2016-01-01' and '2016-02-28' and op_hn_local='2003004130'


select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW_2';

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


select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW_2';
select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW';
select * from syscat.views where viewname='V_ODX_F13_NEW_2';

select * from syscat.views where viewname='V_OOP_F13_NEW_2';

select * from V_INSOPDPAT_F13_NEW_2 where pb_cmp_cd='1' and OP_ASGN_DATE between '2016-01-01' and '2016-01-31';

CREATE view V_OOP_F13_NEW_2
    (
        PB_CMP_CD,
        OP_HN_LOCAL,
        OP_ASGN_DATE,
        OP_DEP,
        OP_ASGN_NO,
        ICD9_DIAG_CD,
        OP_ID_NO,
        SERVPRICE,
        LICNO
    ) AS
    
SELECT
    a.PB_CMP_CD,
    f.OP_HN_LOCAL,
    a.OP_ASGN_DATE,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.OP_ASGN_NO,
    a.ICD9_DIAG_CD,
    b.OP_ID_NO,
    (GetORSumLab(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)) AS SERVPRICE,
    a.ICD9_DR_CD AS LICNO
FROM PBT_OPD_ICD9 a
LEFT JOIN
    OPM_PT b ON (a.op_hn=b.op_hn)
LEFT JOIN
    OPM_PT_LOCAL f ON (a.OP_HN=f.op_hn
    AND a.PB_CMP_CD=f.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN c ON (a.PB_CMP_CD = c.PB_CMP_CD
    AND a.OP_VT_NO = c.OP_VT_NO
    AND a.OP_VT_DATE = c.OP_VT_DATE
    AND a.OP_ASGN_DATE = c.OP_ASGN_DATE
    AND a.OP_ASGN_NO = c.OP_ASGN_NO
    AND a.OP_HN = c.OP_HN)
LEFT JOIN
    fnt_recept_head d ON (d.pb_cmp_cd=a.pb_cmp_cd
    AND d.op_hn=a.op_hn
    AND d.op_vt_no=a.op_vt_no
    AND d.op_vt_date=a.op_vt_date
    AND d.op_asgn_no=a.op_asgn_no
    AND d.op_asgn_date=a.op_asgn_date
    AND d.fn_pay_sts='')
INNER JOIN
    fnm_pay f ON(f.FN_PAY_CD=d.fn_pay_cd)
WHERE f.FN_PAY_CD2='U' --F.PB_CMP_STS=''
    AND d.fn_doc_type='002'
    and d.fn_pay_cd='พก'
    and a.pb_cmp_cd='13' and a.op_asgn_date between '2016-01-01' and '2016-01-31'


CREATE view V_ODX_F13_NEW_2
    (
        pb_cmp_cd,
        op_asgn_date,
        op_asgn_no,
        op_hn_local, --ip_an,
        ICD10TYPE,
        ICD10_DIAG_CD,
        OP_ID_NO,
        LICNO,
        CLINIC,
        fn_pay_cd
    ) AS
    
SELECT DISTINCT
    a.pb_cmp_cd,
    a.op_asgn_date,
    a.op_asgn_no,
    c.op_hn_local, --'' AS ip_an,
    (
    CASE
        WHEN a.ICD10_TYPE = 1
        THEN '1'
        WHEN a.ICD10_TYPE = 2
        THEN '2'
        WHEN a.ICD10_TYPE = 3
        THEN '3'
        WHEN a.ICD10_TYPE = 4
        THEN '5'
        ELSE '4'
    END
    ) AS ICD10TYPE,
    a.ICD10_DIAG_CD,
    b.OP_ID_NO,
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) AS LICNO, --dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --'0'||dr_dep_no(f.pb_cmp_cd, f.icd10_dr_cd)||'2' as CLINIC,
    --'0011' AS CLINIC,
    fn_clinic_nhso(e.PB_DEP_CD) AS CLINIC,
    h.fn_pay_cd
FROM pbt_opd_icd10d a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON (c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=a.op_hn)
LEFT JOIN
    opt_assign e ON (e.pb_cmp_cd=a.pb_cmp_cd
    AND e.op_hn=a.op_hn
    AND e.op_vt_no=a.op_vt_no
    AND e.op_vt_date=a.op_vt_date
    AND e.op_asgn_no=a.op_asgn_no
    AND e.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    pbt_opd_icd10h f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.op_hn=a.op_hn
    AND f.op_vt_no=a.op_vt_no
    AND f.op_vt_date=a.op_vt_date
    AND f.op_asgn_no=a.op_asgn_no
    AND f.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    fnt_recept_head h ON (h.pb_cmp_cd=a.pb_cmp_cd
    AND h.op_hn=a.op_hn
    AND h.op_vt_no=a.op_vt_no
    AND h.op_vt_date=a.op_vt_date
    AND h.op_asgn_no=a.op_asgn_no
    AND h.op_asgn_date=a.op_asgn_date
    AND h.fn_pay_sts='')
LEFT JOIN
    fnm_pay g ON(g.fn_pay_cd=h.fn_pay_cd)
WHERE h.fn_pay_cd<>''
    AND g.fn_pay_cd2='U' --AND G.PB_CMP_sts=''
    AND f.op_hn<>''
    AND h.fn_doc_type in ('002', '003')
    and h.fn_pay_cd='พก'
    and a.pb_cmp_cd='13' and a.op_asgn_date between '2016-01-01' and '2016-01-31'

select * from fnt_recept_head where pb_cmp_cd='13' and op_asgn_date between '2013-10-01' and '2013-10-01'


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
    AND d.fn_doc_type='002'
    AND c.dr_cd<>'NODOC'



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
WHERE b.pb_cmp_cd='13' and c.op_asgn_date between '2016-01-01' and '2016-01-31' and
    f.fn_pay_cd2='U'
    AND d.fn_pay_sts=''
    AND d.op_hn<>''
    and d.fn_pay_cd='พก'
    AND d.fn_doc_type='002'
    --AND d.fn_doc_type in ('002', '003')
    AND c.dr_cd<>'NODOC'



select * from syscat.views where viewname='V_ODX_F13_NEW_2';

CREATE view V_ODX_F13_NEW_2
    (
        pb_cmp_cd,
        op_asgn_date,
        op_asgn_no,
        op_hn_local, --ip_an,
        ICD10TYPE,
        ICD10_DIAG_CD,
        OP_ID_NO,
        LICNO,
        CLINIC,
        fn_pay_cd
    ) AS
    
SELECT DISTINCT
    a.pb_cmp_cd,
    a.op_asgn_date,
    a.op_asgn_no,
    c.op_hn_local, --'' AS ip_an,
    (
    CASE
        WHEN a.ICD10_TYPE = 1
        THEN '1'
        WHEN a.ICD10_TYPE = 2
        THEN '2'
        WHEN a.ICD10_TYPE = 3
        THEN '3'
        WHEN a.ICD10_TYPE = 4
        THEN '5'
        ELSE '4'
    END
    ) AS ICD10TYPE,
    a.ICD10_DIAG_CD,
    b.OP_ID_NO,
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) AS LICNO, --dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --'0'||dr_dep_no(f.pb_cmp_cd, f.icd10_dr_cd)||'2' as CLINIC,
    --'0011' AS CLINIC,
    fn_clinic_nhso(e.PB_DEP_CD) AS CLINIC,
    h.fn_pay_cd
FROM pbt_opd_icd10d a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON (c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=a.op_hn)
LEFT JOIN
    opt_assign e ON (e.pb_cmp_cd=a.pb_cmp_cd
    AND e.op_hn=a.op_hn
    AND e.op_vt_no=a.op_vt_no
    AND e.op_vt_date=a.op_vt_date
    AND e.op_asgn_no=a.op_asgn_no
    AND e.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    pbt_opd_icd10h f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.op_hn=a.op_hn
    AND f.op_vt_no=a.op_vt_no
    AND f.op_vt_date=a.op_vt_date
    AND f.op_asgn_no=a.op_asgn_no
    AND f.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    fnt_recept_head h ON (h.pb_cmp_cd=a.pb_cmp_cd
    AND h.op_hn=a.op_hn
    AND h.op_vt_no=a.op_vt_no
    AND h.op_vt_date=a.op_vt_date
    AND h.op_asgn_no=a.op_asgn_no
    AND h.op_asgn_date=a.op_asgn_date
    AND h.fn_pay_sts='')
LEFT JOIN
    fnm_pay g ON(g.fn_pay_cd=h.fn_pay_cd)
WHERE h.fn_pay_cd<>''
    AND g.fn_pay_cd2='U' --AND G.PB_CMP_sts=''
    AND f.op_hn<>''
    AND h.fn_doc_type='002'
    and h.fn_pay_cd='พก'
    and a.pb_cmp_cd='13'
    and a.op_asgn_date between '2016-01-01' and '2016-01-31'


select * from syscat.views where viewname='FNT_IP_VISIT2'

select * from syscat.views where viewname='FN_EXTRACT_CODE1'

select * from syscat.functions where funcname='FN_SPIT_IPD'

select * from syscat.functions where funcname='FN_EXTRACT_CODE1'

select * from FN_EXTRACT_CODE1

select * from pbm_oparation

CREATE view fn_extract_code1
    (
        pb_cmp_cd,
        op_hn,
        ip_an,
        op_grp_cd,
        amount
    ) AS
SELECT
    a.pb_cmp_cd,
    a.op_hn,
    a.ip_an,
    b.op_grp_cd,
    sum(a.FN_AMT) AS amount
FROM fnt_ip_keep a
LEFT JOIN
    pbm_oparation b ON(b.op_cd=a.pb_modu_cd) --where pb_cmp_cd='1' and ip_an='2012001003'
GROUP BY a.pb_cmp_cd,
    a.op_hn,
    a.ip_an,
    b.op_grp_cd
    
select * from fnt_ip_keep


select * from SVM_CODE

create function fn_spit_ipd(ipb_cmp_cd varchar(20), iip_an varchar(20), iop_grp_cd varchar(20))
returns double
begin atomic
  declare result double default 0;
  set result=(SELECT AMOUNT FROM FN_EXTRACT_CODE1 WHERE OP_GRP_CD=iop_grp_cd AND PB_CMP_CD=ipb_cmp_cd AND IP_AN=iip_an);
  if result is null then
--  begin
    set result = 0;
  end if;
  return result;
end



CREATE view fnt_ip_visit2
    (
        IP_CMP_CD,
        OP_HN_LOCAL,
        IP_AN,
        PTNAME,
        los,
        PB_DEP_DES,
        IP_ADM_TO_RM,
        IP_ADM_DATE,
        IP_ADM_TIME,
        FN_PAY_DES,
        PHAR,
        LAB,
        XRAY,
        OTHER,
        PHYSICAL,
        SERVICE,
        Total
    ) AS
SELECT
    b.IP_CMP_CD,
    d.OP_HN_LOCAL,
    b.IP_AN,
    c.PB_PFX_DES||' '||c.OP_NAME||'  '||c.OP_SNAME AS PTNAME,
    (
    CASE
        WHEN timestampdiff(16, char((current date)-b.IP_ADM_DATE))=0
        THEN 1
        ELSE timestampdiff(16, char((current date)-b.IP_ADM_DATE))
    END
    ) AS los,
    f.PB_DEP_DES,
    b.IP_ADM_TO_RM,
    b.IP_ADM_DATE,
    b.IP_ADM_TIME,
    PAY.FN_PAY_DES,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'PHAR') AS PHAR,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'LAB') AS LAB,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'XRAY') AS XRAY,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'OTHER') AS OTHER,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'PHYSICAL') AS PHYSICAL,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'SERVICE') AS SERVICE,
    (fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'PHAR')+ fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'XRAY')+ fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'OTHER')+ fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'PHYSICAL')+ fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'SERVICE')) AS Total
FROM IPT_VISIT b
LEFT JOIN
    OPM_PT c ON (c.OP_HN=b.OP_HN)
LEFT JOIN
    OPM_PT_LOCAL d ON (d.OP_HN=b.OP_HN
    AND d.pb_cmp_cd=b.ip_cmp_cd)
LEFT JOIN
    PBM_DEPART f ON (b.IP_CMP_CD=f.PB_DEP_CMP_CD
    AND b.IP_ADM_TO_DEP=f.PB_DEP_CD)
LEFT JOIN
    FNM_PAY PAY ON(pay.FN_PAY_CD=b.FN_PAY_CD)
WHERE --b.ip_cmp_cd='1' and
    b.IP_DISCHR_STS_CD=''
    AND b.IP_AN<>''
    
select * from FNM_PAY

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date='2015-03-15'

select* from fnt_

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and fn_doc_type='003' and
fn_doc_no in
(select fn_doc_no from FNT_RECEPT_HEAD a left join FNM_PAY b on(a.fn_pay_cd=b.fn_pay_cd) where a.pb_cmp_cd='1' and a.fn_doc_date='2015-01-01' and b.fn_pay_cd2 in ('S') --, 'U')
and a.fn_pay_sts='' and a.IP_AN='')




SELECT
    xh.PB_CMP_CD,
    xh.XR_REQ_NO,
    xh.xr_req_type,
    xd.xr_grp,
    xd.XR_CD,
    res.xr_res_des,
    xd.PB_REC_CD,
    xc.XR_DES,
    xd.xr_pacs_sts,
    xd.xr_pacs_id,
    GetDateformateThai(xh.op_asgn_date) AS asgnDate,
    getpIDText(xh.pb_cmp_cd, ptl.op_hn_local) AS patientId,
    GetDateformateThai(xd.xr_recive_date) AS recivedDate,
    xd.xr_recive_date,
    xd.xr_recive_time,
    GetDateformateThai(xh.xr_req_date) AS reqDate,
    pt.pb_pfx_des||' '||pt.op_name||' '||pt.op_sname AS ptName
FROM opt_assign asgn
INNER JOIN
    opt_visit vt ON asgn.PB_CMP_CD=vt.pb_cmp_cd
    AND asgn.OP_VT_DATE=vt.op_vt_date
    AND asgn.op_vt_no=vt.op_vt_no
INNER JOIN
    xrt_head xh ON asgn.pb_cmp_cd=xh.pb_cmp_cd
    AND asgn.OP_VT_DATE=xh.op_vt_date
    AND asgn.op_vt_no=xh.op_vt_no
    AND asgn.OP_asgn_DATE=xh.op_asgn_date
    AND asgn.op_asgn_no=xh.op_asgn_no
INNER JOIN
    xrt_detail xd ON xh.pb_cmp_cd=xd.pb_cmp_cd
    AND xh.xr_req_no=xd.xr_req_no
INNER JOIN
    xrm_code xc ON xd.xr_grp=xc.xr_grp
    AND xd.xr_cd=xc.xr_cd
LEFT JOIN
    xrt_result res ON xd.pb_cmp_cd=res.pb_cmp_cd
    AND xd.xr_req_no=res.xr_req_no
    AND xd.xr_grp=res.xr_grp
    AND xd.xr_cd=res.xr_cd
LEFT JOIN
    opm_pt pt ON xh.op_hn=pt.op_hn
LEFT JOIN
    opm_pt_local ptl ON xh.pb_cmp_cd=ptl.pb_cmp_cd
    AND xh.op_hn=ptl.op_hn
WHERE xh.pb_cmp_cd='1'
    AND xh.op_vt_date='2016-07-13'
    AND xh.op_vt_no=253
    AND xh.op_asgn_date='2016-07-13'
    AND xh.op_asgn_no=311
ORDER BY xh.pb_cmp_cd,
    xh.xr_req_no


drop view v_patientinfo;

create view v_patientinfo(companycode, Id, hospitalnumber, patientname, ages, op_hn_local, op_hn, op_name, op_sname)
as
SELECT
    b.pb_cmp_cd as companycode, b.pb_cmp_cd||'-'||a.op_hn AS Id,
    b.op_hn_local AS hospitalnumber,
    (a.PB_PFX_DES||' '||a.op_name||'  '||a.op_sname) AS patientname,
    CASE
        WHEN a.OP_BIRTH is null
        THEN 'ไม่ได้ระบุ'
        ELSE rtrim(char(coalesce(timestampdiff(256, char(current timestamp-a.OP_BIRTH)), 1)))|| ' ปี'
    END AS ages, b.op_hn_local, a.op_hn, a.op_name, a.op_sname
FROM opm_pt a
LEFT JOIN
    opm_pt_local b ON(a.OP_HN=b.op_hn)
    
select ID, HOSPITALNUMBER, PATIENTNAME, AGES, 'http://192.168.200.77/'||op_hn||'/face/face.jpg' from v_patientinfo
WHERE companycode='1'
    AND (op_hn_local like '%ชน%' OR op_name like '%ชน%' OR op_sname like '%ชน%')
    
select * from FNM_CODE

select * from XRM_CODE

select * from syscat.views where viewname='V_LAB_NEW';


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


select * from LBM_CODE

select * from syscat.views where viewname='SEARCH_OPREFER'

CREATE view search_oprefer
    (
        pb_cmp_cd,
        fn_doc_no,
        fn_doc_type,
        op_hn_oprefer,
        op_hn_local,
        op_hn,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        OP_asgn_no,
        op_asgn_time,
        ptname,
        doctor,
        fn_pay_des,
        op_id_no,
        pb_pfx_des,
        op_name,
        op_sname,
        op_birth,
        op_sex,
        op_chief
    ) AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type,
    substr(c.op_hn_local, 1, 4)||substr(c.op_hn_local, 6, 5) AS op_hn_oprefer,
    c.op_hn_local,
    a.op_hn,
    a.op_vt_date,
    a.op_vt_no,
    a.op_asgn_date,
    a.OP_asgn_no,
    ltrim(rtrim(char(e.op_asgn_time, local))) AS op_asgn_time,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.dr_cd) AS doctor,
    d.fn_pay_des,
    b.op_id_no,
    b.pb_pfx_des,
    b.op_name,
    b.op_sname,
    b.op_birth,
    CASE
        WHEN b.op_sex='ชาย'
        THEN 1
        ELSE 2
    END AS op_sex,
    e.op_chief --f.pb_nsho_id--, sum(f.fn_paid_amt) as fn_paid_amt
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=b.op_hn)
LEFT JOIN
    fnm_pay d ON(d.fn_pay_cd=a.FN_PAY_CD)-- and d.fn_pay_cd2='U')
LEFT JOIN
    pbm_cmp f ON(f.pb_cmp_cd=d.pb_cmp_cd)
LEFT JOIN
    opt_assign e ON(e.pb_cmp_cd=a.pb_cmp_cd
    AND e.op_hn=a.op_hn
    AND e.op_vt_date=a.op_vt_date
    AND e.op_vt_no=a.op_vt_no
    AND a.OP_ASGN_DATE=e.op_asgn_date
    AND a.OP_ASGN_NO=e.op_asgn_no) --left join fnt_recept_detail f on (f.pb_cmp_cd=a.pb_cmp_cd and f.fn_doc_type=a.fn_doc_type and f.fn_doc_no=f.fn_doc_no)
WHERE --a.PB_CMP_CD='1' and a.OP_VT_DATE='2012-03-30' and
    a.fn_doc_type='003'
    AND a.FN_PAY_STS<>'CANCEL'
    AND d.fn_pay_cd2='U' --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no
    
select * from LBT_DETAIL;

select * from LBT_HEAD;

select * from opm_pt;

select * from FNM_PAY;

select * from OPT_ASSIGN;

select * from LBM_CODE


create view v_rep_lab_200
as
SELECT
    a.PB_CMP_CD as CompanyCode,
    e.op_hn_local as LocalHospitalNumber,
--    c.OP_VT_DATE,
--    c.OP_VT_NO,
    c.OP_ASGN_DATE as AssignDate,
    c.OP_ASGN_NO as AssignNumber,
    (d.pb_pfx_des||' '||d.op_name||'  '||d.op_sname) AS PatientName,
    h.lb_des as Description,
    b1.lb_pri as Price
FROM OPT_ASSIGN a
LEFT JOIN
    LBT_HEAD b ON(a.PB_CMP_CD=b.PB_CMP_CD
    AND a.OP_HN=b.op_hn
    AND a.OP_VT_DATE=b.OP_VT_DATE
    AND a.OP_VT_NO=b.OP_VT_NO
    AND a.OP_ASGN_DATE=b.OP_ASGN_DATE
    AND a.OP_ASGN_NO=b.op_asgn_no)
LEFT JOIN
    LBT_DETAIL b1 ON(a.PB_CMP_CD=b1.pb_cmp_cd
    AND b.lb_req_type=b1.lb_req_type
    AND b.lb_req_no=b1.lb_req_no)
LEFT JOIN
    OPT_ASSIGN c ON(a.PB_CMP_CD=c.PB_CMP_CD
    AND a.OP_HN=c.op_hn
    AND a.OP_VT_DATE=c.OP_VT_DATE
    AND a.OP_VT_NO=c.OP_VT_NO
    AND a.OP_ASGN_DATE=c.OP_ASGN_DATE
    AND a.OP_ASGN_NO=c.op_asgn_no)
LEFT JOIN
    opm_pt d ON(a.OP_HN=d.op_hn)
LEFT JOIN
    opm_pt_local e ON(a.PB_CMP_CD=e.pb_cmp_cd
    AND a.OP_HN=e.op_hn)
LEFT JOIN
    FNM_PAY f ON(c.fn_pay_cd=f.fn_pay_cd)
LEFT JOIN
    LBM_CODE h ON(h.lb_grp=b1.lb_grp
    AND h.lb_cd=b1.lb_cd)
WHERE a.pb_cmp_cd='1'
    --AND a.OP_ASGN_DATE BETWEEN '2016-10-18' AND '2016-10-18'
    AND b.ip_an=''
    AND f.fn_pay_cd2='U'
    AND not h.lb_des is null
    AND b1.lb_pri>0
    --and e.op_hn_local='2003011784' --and b1.lb_pri>=3000 --and f.fn_pay_cd2='U' --and
    
ORDER BY c.OP_ASGN_DATE,
    c.OP_ASGN_NO, e.op_hn_local,
    h.lb_des


create view v_rep_xray_200
as
SELECT
    a.PB_CMP_CD as CompanyCode,
    e.op_hn_local as LocalHospitalNumber,
--    c.OP_VT_DATE,
--    c.OP_VT_NO,
    c.OP_ASGN_DATE as AssignDate,
    c.OP_ASGN_NO as AssignNumber,
    (d.pb_pfx_des||' '||d.op_name||'  '||d.op_sname) AS  PatientName,
    h.xr_des as Description,
    b1.xr_pri  as Price
FROM OPT_ASSIGN a
LEFT JOIN
    XRT_HEAD b ON(a.PB_CMP_CD=b.PB_CMP_CD
    AND a.OP_HN=b.op_hn
    AND a.OP_VT_DATE=b.OP_VT_DATE
    AND a.OP_VT_NO=b.OP_VT_NO
    AND a.OP_ASGN_DATE=b.OP_ASGN_DATE
    AND a.OP_ASGN_NO=b.op_asgn_no)
LEFT JOIN
    XRT_DETAIL b1 ON(a.PB_CMP_CD=b1.pb_cmp_cd
    AND b.xr_req_type=b1.xr_req_type
    AND b.xr_req_no=b1.xr_req_no)
LEFT JOIN
    OPT_ASSIGN c ON(a.PB_CMP_CD=c.PB_CMP_CD
    AND a.OP_HN=c.op_hn
    AND a.OP_VT_DATE=c.OP_VT_DATE
    AND a.OP_VT_NO=c.OP_VT_NO
    AND a.OP_ASGN_DATE=c.OP_ASGN_DATE
    AND a.OP_ASGN_NO=c.op_asgn_no)
LEFT JOIN
    opm_pt d ON(a.OP_HN=d.op_hn)
LEFT JOIN
    opm_pt_local e ON(a.PB_CMP_CD=e.pb_cmp_cd
    AND a.OP_HN=e.op_hn)
LEFT JOIN
    FNM_PAY f ON(c.fn_pay_cd=f.fn_pay_cd)
LEFT JOIN
    XRM_CODE h ON(h.xr_grp=b1.xr_grp
    AND h.xr_cd=b1.xr_cd)
WHERE a.pb_cmp_cd='1'
    --AND a.OP_ASGN_DATE BETWEEN '2016-10-18' AND '2016-10-18'
    AND b.ip_an=''
    AND f.fn_pay_cd2='U'
    AND not h.xr_des is null
    AND b1.xr_pri>0
    --and e.op_hn_local='2003011784' --and b1.lb_pri>=3000 --and f.fn_pay_cd2='U' --and
    
ORDER BY c.OP_ASGN_DATE,
    c.OP_ASGN_NO, e.op_hn_local,
    h.xr_des



select * from IPT_VISIT where ip_cmp_cd='1' and ip_an='2016009601'

update IPT_VISIT set show_sts='Y' where ip_cmp_cd='1' and ip_an='2016009601';

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2013013144' and op_vt_date='2016-10-28';
select * from OPT_Visit where pb_cmp_cd='1' and op_hn='2013013144' and op_vt_date='2016-10-28';

update OPT_ASSIGN set ad_sts='', op_asgn_fn_sts='' where pb_cmp_cd='1' and op_hn='2013013144' and op_vt_date='2016-10-28';

update OPT_Visit set op_vt_sts='' where pb_cmp_cd='1' and op_hn='2013013144' and op_vt_date='2016-'

select * from RISK_INCIDENT where incidentid='2017070010';

select * from RISK_DETAIL where incidentid='2017070010' -- year(

insert into RISK_DETAIL (incidentid, pb_cmp_cd)values('2017070012', '1');

insert into RISK_DETAIL (incidentid, pb_cmp_cd)values('2017070013', '1');

select * from RISK_DETAIL where incidentid='2017070010' -- year(createddate)=2017                 2017060035

select * from RISK_INCIDENT_VIEW where incidentid='2017070010';

select * from RISK_INCIDENT_VIEW where incidentid='2017070010';

select * from RISK_DETAIL where incidentid='2017060035' -- year(createddate)=2017                 2017060035

select * from RISK_INCIDENT  where incidentid='2017060035'

--delete from RISK_INCIDENT where incidentid='2017070011' and pb_cmp_cd='1';
--delete from RISK_DETAIL where incidentid='2017070011' and pb_cmp_cd='1';

select * from RISK_INCIDENT where incidentid='2017070014';

select * from RISK_INCIDENT where incidentid='2017070012';
select * from RISK_INCIDENT where incidentid='2017070013';
select * from RISK_DETAIL where incidentid='2017070012';

update RISK_INCIDENT set

--delete from RISK_DETAIL where incidentid='2017070012' and pb_cmp_cd='1';

select * from RISK_DETAIL where incidentid='2017070013' -- year(

select * from RISK_DETAIL where incidentid='2017070012' -- year(


update RISK_DETAIL set incidentid='2017070013' where incidentid='2017070012' and rmcdetial<>'เนื่องจากกล้วยน้ำไท2 ได้โทรมาแจ้งจะส่งศพมากล้วยน้ำไท1 เพื่อทำการฉีดและแช่ ตั้งแต่เวลา 21.40 น. 9/7/60  แต่เมื่อเวลาผ่านไป จน 01.00 10/7/60 ยังไม่มีจนท.จากกล้วยน้ำไท2 มาติดต่อ จึงได้โทรไปตามแจ้งว่าศพไปถึงนานแล้ว ส่งเรื่องไว้กับเวรแปล ซึ่งโทรไปถามเวรแปลแล้วไม่มีใครทราบข้อมูลใดๆ ศพอยู่ที่ใด เข้าตู้แช่หรือยัง เอกสารที่มาจากกล้วยน้ำไท2 ก็ไม่มี และจนท.เวรแปลก็หากุญแจห้องเฟื่องฟ้าไม่เจอ ซึ่งถ้าเกิดศพหายไปจะเป็นอย่างไร';


select incidentid, pb_cmp_cd from RISK_DETAIL group by incidentid, pb_cmp_cd order by incidentid


select * from FNT_RECEPT_DETAIL where pb_cmp_cd='1' and fn_doc_no='2017121332' and fn_doc_type='003'

select * from PBM_CMP

select * from FNT_RECEPT_HEAD where pb_cmp_cd='8' and fn_doc_no='2017006842' and fn_doc_type='003';

select * from FNT_RECEPT_DETAIL where pb_cmp_cd='8' and fn_doc_no='2017006842' and fn_doc_type='003';

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='8' and fn_doc_no='2017006842' and fn_doc_type='003';


select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_pay_sts='CANCEL'

select * from SCM_USER_DETAIL where pb_cmp_cd='8'

select * from SCM_USER where pb_user='khs1'

select * from EMM_EMPLOYEE where em_cmp_cd='1' and em_name='ชนะ'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_vt_date='2017-07-14' and op_vt_no=649 and op_hn='2017055117' --570262

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_vt_date='2017-07-14' and op_vt_no=664 and op_hn='2017055122' --570262

update FNT_RECEPT_HEAD set ar_cd='570263' where pb_cmp_cd='1' and op_vt_date='2017-07-14' and op_vt_no=649 and op_hn='2017055117'

update FNT_RECEPT_HEAD set ar_cd='570263' where pb_cmp_cd='1' and op_vt_date='2017-07-14' and op_vt_no=664 and op_hn='2017055122'