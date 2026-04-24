select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW_L1'

select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW_2_L1'

CREATE view V_INSOPDPAT_F13_NEW_L1
    (
        PB_CMP_CD,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        OP_ID_NO,
        OP_VT_DATE,
        OP_VT_NO,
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
    ) AS
SELECT
    h.PB_CMP_CD,
    c.OP_ASGN_NO,
    b.OP_HN_LOCAL,
    coalesce(a.OP_ID_NO, '') AS OP_ID_NO,
    v.OP_VT_DATE,
    v.OP_VT_NO,
    c.OP_ASGN_DATE,
    c.OP_ASGN_TIME,
    '1' AS IDTYPE,
    '1' AS UUC,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.op_birth AS DOB,
    (
    CASE
        WHEN rtrim(ltrim(a.op_sex))='¹ÒÂ'
        THEN '1'
        ELSE '2'
    END
    ) AS Sex,
    a.op_name AS FName,
    a.op_sname AS LName,
    coalesce(a.pb_pfx_des, '1') AS TITLE
FROM PBT_OPD_ICD10H h
LEFT JOIN
    OPM_PT a ON (h.OP_HN=a.op_hn)
LEFT JOIN
    OPM_PT_LOCAL b ON (b.OP_HN = a.OP_HN
    AND b.pb_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    OPT_VISIT v on (h.PB_CMP_CD=v.PB_CMP_CD
    AND h.OP_HN = v.OP_HN
    AND h.op_vt_date = v.op_vt_date
    AND h.op_vt_no = v.op_vt_no)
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
    fnm_pay f ON(d.fn_pay_cd=f.FN_PAY_CD) --left join
    --    PBT_OPD_ICD10H h on(c.pb_cmp_cd=h.pb_cmp_cd
    --     and c.op_hn=h.op_hn
    --     and c.op_vt_date=h.op_vt_date
    --     and c.op_vt_no=h.op_vt_no
    --     and c.op_asgn_no=h.op_asgn_no
    --     and c.op_asgn_date=h.op_asgn_date)
WHERE --b.pb_cmp_cd='1' and c.op_asgn_date between '2013-10-01' and '2013-10-01' and
    f.fn_pay_cd2='U'
    AND d.fn_pay_sts=''
    AND d.op_hn<>''
    AND d.fn_doc_type='003'
    AND c.dr_cd<>'NODOC'


CREATE view V_INSOPDPAT_F13_NEW_2_L1
    (
        PB_CMP_CD,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        OP_ID_NO,
        OP_VT_DATE,
        OP_VT_NO,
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
    ) AS
    
    
SELECT
    h.PB_CMP_CD,
    c.OP_ASGN_NO,
    b.OP_HN_LOCAL,
    coalesce(a.OP_ID_NO, '') AS OP_ID_NO,
    v.OP_VT_DATE,
    d.fn_doc_type,
    v.OP_VT_NO,
    c.OP_ASGN_DATE,
    c.OP_ASGN_TIME,
    '1' AS IDTYPE,
    '1' AS UUC,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.op_birth AS DOB,
    (
    CASE
        WHEN rtrim(ltrim(a.op_sex))='¹ÒÂ'
        THEN '1'
        ELSE '2'
    END
    ) AS Sex,
    a.op_name AS FName,
    a.op_sname AS LName,
    coalesce(a.pb_pfx_des, '1') AS TITLE
FROM PBT_OPD_ICD10H h
LEFT JOIN
    OPM_PT a ON (h.OP_HN=a.op_hn)
LEFT JOIN
    OPM_PT_LOCAL b ON (b.OP_HN = a.OP_HN
    AND b.pb_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    OPT_VISIT v on (h.PB_CMP_CD=v.PB_CMP_CD
    AND h.OP_HN = v.OP_HN
    AND h.op_vt_date = v.op_vt_date
    AND h.op_vt_no = v.op_vt_no)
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
    fnm_pay f ON(d.fn_pay_cd=f.FN_PAY_CD) --left join
    --    PBT_OPD_ICD10H h on(c.pb_cmp_cd=h.pb_cmp_cd
    --     and c.op_hn=h.op_hn
    --     and c.op_vt_date=h.op_vt_date
    --     and c.op_vt_no=h.op_vt_no
    --     and c.op_asgn_no=h.op_asgn_no
    --     and c.op_asgn_date=h.op_asgn_date)
WHERE --b.pb_cmp_cd='1' and c.op_asgn_date between '2013-10-01' and '2013-10-01' and
    f.fn_pay_cd2='U'
    AND d.fn_pay_sts=''
    AND d.op_hn<>''
    and d.fn_pay_cd='¾¡'
    --AND d.fn_doc_type='002'
    --AND c.dr_cd<>'NODOC'
    and h.PB_CMP_CD='13'
    and v.OP_VT_DATE='2016-09-03'
    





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
        price,
        TMTCODE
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
    sum(f.fn_amt)/sum(f.pb_req_qty) AS price,
    q.PH_PTUCODE as TMTCODE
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
    q.PH_drug_oppp,
    q.PH_PTUCODE

--drop view V_LAB_NEW;

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_vt_date='2015-10-01'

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
    and not lb_lis_date is null
--order by q.lb_nhso_cd
    
drop view V_LAB_f13_1;
    
CREATE view V_LAB_f13_1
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    and z.lb_it_type like '%1'
    and not lb_lis_date is null
    and w.fn_pay_cd1='003'
    and w.fn_pay_cd2='U'
--order by q.lb_nhso_cd


select * from V_LAB_f13_1 where pb_cmp_cd='1' and op_vt_date='2015-10-01'

select * from FNM_PAY

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_vt_date='2015-10-01'

select * from V_LAB_NEW a where a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_asgn_date='2015-10-01'
    
--GROUP BY a.pb_cmp_cd,
--    a.FN_DOC_NO,
--    a.FN_DOC_TYPE,
--    s.op_hn_local,
--    a.op_asgn_date,
--    g.fn_changeitem_cd,
--    h.op_id_no,
--    a.op_asgn_no,
--    a.fn_pay_cd,
--    f.pb_req_cd, --f.pb_req_qty,
--    x.PB_DEP_CD
    --q.ph_tradname,
    --q.ph_unit_des,
    --q.PH_drug_oppp,
    --q.PH_PTUCODE


select * from LBM_CODE where lb_nhso_cd<>''

select * from LBT_RESULT where pb_cmp_cd='1' and lb_req_no='2015066547' and lb_req_type='LAB' and lb_it_type like '%1'


select * from LBM_CODE where lb_nhso_cd<>'' order by lb_cd;

select * from fnm_code where fn_changeitem_cd='71'

select * from fnt_op_keep where pb_cmp_cd='1' and op_vt_date='2015-10-02' and pb_modu_cd='LAB' and pb_req_cd='B002'

select * from opm_pt_local where pb_cmp_cd='1' and op_hn='2010080511'

CREATE view search_oprefer      (          pb_cmp_cd,          fn_doc_no,          fn_doc_type,          op_hn_oprefer,          op_hn_local,          op_hn,          op_vt_date,          op_vt_no,          op_asgn_date,          OP_asgn_no,          op_asgn_time,          ptname,          doctor,          fn_pay_des,          op_id_no,          pb_pfx_des,          op_name,          op_sname,          op_birth,          op_sex,          op_chief      ) AS  SELECT      a.pb_cmp_cd,      a.fn_doc_no,      a.fn_doc_type,      substr(c.op_hn_local, 1, 4)||substr(c.op_hn_local, 6, 5) AS op_hn_oprefer,      c.op_hn_local,      a.op_hn,      a.op_vt_date,      a.op_vt_no,      a.op_asgn_date,      a.OP_asgn_no,      ltrim(rtrim(char(e.op_asgn_time, local))) as op_asgn_time,      (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,      GETUSER(a.pb_cmp_cd, e.dr_cd) AS doctor,      d.fn_pay_des,      b.op_id_no,      b.pb_pfx_des,      b.op_name,      b.op_sname,      b.op_birth,      case when b.op_sex='ªÒÂ' then 1 else 2 end as op_sex,      e.op_chief --f.pb_nsho_id--, sum(f.fn_paid_amt) as fn_paid_amt
FROM FNT_RECEPT_HEAD a  LEFT JOIN      opm_pt b ON(a.OP_HN=b.op_hn)  LEFT JOIN      opm_pt_local c ON(c.pb_cmp_cd=a.pb_cmp_cd      AND c.op_hn=b.op_hn)  LEFT JOIN      fnm_pay d ON(d.fn_pay_cd=a.FN_PAY_CD)-- and d.fn_pay_cd2='U')
LEFT JOIN      pbm_cmp f ON(f.pb_cmp_cd=d.pb_cmp_cd)  LEFT JOIN      opt_assign e ON(e.pb_cmp_cd=a.pb_cmp_cd      AND e.op_hn=a.op_hn      AND e.op_vt_date=a.op_vt_date      AND e.op_vt_no=a.op_vt_no      AND a.OP_ASGN_DATE=e.op_asgn_date      AND a.OP_ASGN_NO=e.op_asgn_no) --left join fnt_recept_detail f on (f.pb_cmp_cd=a.pb_cmp_cd and f.fn_doc_type=a.fn_doc_type and f.fn_doc_no=f.fn_doc_no)
WHERE --a.PB_CMP_CD='1' and a.OP_VT_DATE='2012-03-30' and
    a.fn_doc_type='003'      AND a.FN_PAY_STS<>'CANCEL'      AND d.fn_pay_cd2='U' --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no


select * from syscat.views where viewname='SEARCH_OPREFER'

select * from syscat.views where viewname='SEARCH_OPREFER1'

CREATE view search_oprefer1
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
        WHEN b.op_sex='ªÒÂ'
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
    a.fn_doc_type='002'
    AND a.FN_PAY_STS<>'CANCEL' --AND a.ar_cd='480389' --and a.OP_VT_DATE='2012-09-24'
    --AND d.fn_pay_cd2='U' --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no


select * from syscat.views where viewname='CHA_F13_1'


CREATE view cha_f13_1
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd
    ) AS
SELECT
    a.pb_cmp_cd,
    c.op_hn_local,
    b.op_asgn_date,
    d.fn_changeitem_cd,
    sum(a.FN_AMT) AS FN_PAID_AMT,
    e.op_id_no,
    b.op_asgn_no,
    b.fn_pay_cd
FROM fnt_op_keep a
LEFT JOIN
    fnt_recept_head b ON(b.pb_cmp_cd=a.pb_cmp_cd
    AND b.op_hn=a.op_hn
    AND b.op_vt_date = a.OP_VT_DATE
    AND b.op_vt_no = a.OP_VT_no
    AND b.op_asgn_date = a.OP_VT_date
    AND b.op_asgn_no = a.OP_ASGN_NO)
LEFT JOIN
    opm_pt_local c ON(c.op_hn=a.op_hn
    AND c.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    fnm_code d ON(d.fn_cd=a.fn_cd)
LEFT JOIN
    opm_pt e ON (e.op_hn=a.op_hn)
LEFT JOIN
    fnm_pay f ON(f.fn_pay_cd=b.FN_PAY_CD)
LEFT JOIN
    PBT_OPD_ICD10H g ON(g.pb_cmp_cd=a.pb_cmp_cd
    AND g.op_hn=a.op_hn
    AND g.op_vt_date=a.op_vt_date
    AND g.op_vt_no=a.op_vt_no
    AND g.op_asgn_no=a.op_asgn_no
    AND g.op_asgn_date=a.op_asgn_date)
WHERE f.fn_pay_cd2='U'
    AND g.op_hn<>''
    AND b.fn_pay_sts=''
    AND b.fn_doc_type='003' --and a.pb_cmp_cd='1' and b.op_asgn_date between '2013-10-01' and '2013-10-01'
GROUP BY --a.FN_CD,
    a.pb_cmp_cd,
    c.op_hn_local,
    b.op_asgn_date, --k.FN_EXPGRP4_CD,
    d.fn_changeitem_cd,
    e.op_id_no,
    b.op_asgn_no,
    b.fn_pay_cd
    
select * from opm_pt where op_hn='2010004476'

select * from opm_pt_Local where pb_cmp_cd='2' and op_hn_local='2010004476'

select * from v_lab_f13_1 as lab where lab.OP_ASGN_DATE BETWEEN '2015-10-01' AND '2015-10-07'  AND lab.PB_CMP_CD ='1' ORDER BY lab.OP_ASGN_DATE, lab.OP_ASGN_NO

select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW'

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
        WHEN rtrim(ltrim(a.op_sex))='¹ÒÂ'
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
    and d.fn_pay_cd='¾¡'
    AND d.fn_doc_type='002'
    AND c.dr_cd<>'NODOC'
    
    
select * from syscat.views where viewname='V_LAB_F13_1'

CREATE view V_LAB_f13_2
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    and z.lb_it_type like '%1'
    and not lb_lis_date is null
    and w.fn_pay_cd1='002'
    and w.fn_pay_cd2='U'
    and a.fn_pay_cd='¾¡'
--order by q.lb_nhso_cd



select * from syscat.views where viewname='V_OOP_F13_NEW'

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
    and d.fn_pay_cd='¾¡'
    
select * from syscat.views where viewname='V_CHACHT_F13_NEW'


CREATE view V_CHACHT_F13_NEW_2
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd--,
        --FN_DOC_TYPE,
        --pb_cmp_sts
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='002'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and a.FN_PAY_CD='¾¡'
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd
    
select * from syscat.views where viewname='V_CHAD_F13_NEW'

CREATE view V_CHAD_F13_NEW_2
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
    g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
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
    AND a.FN_PAY_CD='¾¡'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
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


select * from syscat.views where viewname='V_ODX_F13_NEW'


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
    and h.fn_pay_cd='¾¡'
    


select * from syscat.views where viewname='V_DRUG_F13_NEW'

CREATE view V_DRUG_F13_NEW_2
    (
        pb_cmp_cd,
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
        TMTCODE
    ) AS
SELECT
    a.pb_cmp_cd,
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
    q.PH_PTUCODE as TMTCODE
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
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='002'
    AND a.FN_PAY_CD='¾¡'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
GROUP BY a.pb_cmp_cd,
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
    q.PH_drug_oppp,
    q.PH_PTUCODE


select * from syscat.views where viewname='V_LAB_F13_1'

drop view V_LAB_f13_2

drop view V_LAB_f13_1

CREATE view V_LAB_f13_1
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='003'
    and w.fn_pay_cd2='U'
--order by q.lb_nhso_cd


CREATE view V_LAB_f13_2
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='002'
    and w.fn_pay_cd2='U'
    and a.fn_pay_cd='¾¡'
--order by q.lb_nhso_cd


select * from FNT_OP_KEEP a where a.pb_cmp_cd='14' and a.op_hn='2011004073' and a.op_vt_date='2015-10-23' --and

select * from syscat.views where viewname='V_MASTER_BCARTRANSFORM'

select fn_pay_cd, fn_pay_des from FNM_PAY


select * from syscat.views where viewname='V_LAB_F13_1'

CREATE view V_LAB_f13_2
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='002'
    and w.fn_pay_cd2='U'
    and a.fn_pay_cd='¾¡'
--order by q.lb_nhso_cd


CREATE view V_LAB_f13_1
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='003'
    and w.fn_pay_cd2='U'
--order by q.lb_nhso_cd


select * from PBM_DEPART where pb_dep_cmp_cd='1'

select * from v_lab_f13_1 as lab where lab.OP_ASGN_DATE BETWEEN '2016-01-08' AND '2016-01-08'  AND lab.PB_CMP_CD ='8' and op_hn_local='2009000627' ORDER BY lab.OP_ASGN_DATE, lab.OP_ASGN_NO

select * from v_lab_f13_1 as lab where lab.OP_ASGN_DATE BETWEEN '2016-01-08' AND '2016-01-08'  AND lab.PB_CMP_CD ='8' ORDER BY lab.OP_ASGN_DATE, lab.OP_ASGN_NO

select count(*) from v_lab_f13_1 as lab where lab.OP_ASGN_DATE BETWEEN '2016-01-08' AND '2016-01-08'  AND lab.PB_CMP_CD ='8' --ORDER BY lab.OP_ASGN_DATE, lab.OP_ASGN_NO

select * from V_OTHER_CHADETAIL1 where pb_cmp_cd='1' and  fn_doc_no='2016021087' and  fn_doc_type='003' order by fn_chageitem_cd

select * from V_INSOPDPAT_F13_NEW where pb_cmp_cd='1' and op_asgn_date between '2016-02-17' and '2016-02-17' and op_hn_local='2004023910' order by op_asgn_date, op_asgn_no


select * from syscat.views where viewname='V_LAB_F13_1';
select * from syscat.views where viewname='V_LAB_F13_2';


select * from v_lab_f13_1 as lab where lab.OP_ASGN_DATE BETWEEN '2016-02-17' AND '2016-02-17'  AND lab.PB_CMP_CD ='1' and op_hn_local='2004023910' ORDER BY lab.OP_ASGN_DATE, lab.OP_ASGN_NO

-- Original  2016-02-18
CREATE view V_LAB_f13_1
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='003'
    and w.fn_pay_cd2='U'
--order by q.lb_nhso_cd

drop view V_LAB_f13_2

CREATE view V_LAB_f13_2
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    --and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='002'
    and w.fn_pay_cd2='U'
    and a.fn_pay_cd='¾¡'
--order by q.lb_nhso_cd



drop view V_LAB_f13_1

--modify 2016-02-18
CREATE view V_LAB_f13_1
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    --and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='003'
    and w.fn_pay_cd2='U'
--order by q.lb_nhso_cd





CREATE view V_LAB_f13_1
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
    a.OP_VT_NO,
    z.lb_req_no,
    z.lb_it_type,
    z.lb_lis_date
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    --and lb_nhso_type
    --and q.lb_nhso_cd<>''
    --and z.lb_it_type like '%1'
    --and not z.lb_lis_date is null
    and z.lb_alpha_val<>''
    and w.fn_pay_cd1='003'
    and w.fn_pay_cd2='U'
    and
    a.OP_ASGN_DATE BETWEEN '2016-02-17' AND '2016-02-17'  AND a.PB_CMP_CD ='1' and s.op_hn_local='2004023910'
--order by q.lb_nhso_cd


select * from LBT_RESULT


select * from SVM_CODE where sv_cd='OPD099'

select * from fnt_op_keep where pb_cmp_cd='1' and op_vt_date='2016-02-01' and pb_req_cd='OPD099'

select * from SVM_CODE where fn_cdopd='111401'





select * from syscat.views where viewname='V_CHACHT_F13_NEW';

select * from syscat.views where viewname='V_CHACHT_F13_NEW_2'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2015000001'

drop view V_CHACHT_F13_NEW

CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd--,
        --FN_DOC_TYPE,
        --pb_cmp_sts
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd,
    f.pb_req_cd

--2002034594


drop view V_CHACHT_F13_NEW_2

CREATE view V_CHACHT_F13_NEW_2
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd--,
        --FN_DOC_TYPE,
        --pb_cmp_sts
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='002'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and a.FN_PAY_CD='¾¡'
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd,
    f.pb_req_cd



select * from syscat.views where viewname='V_LAB_F13_1';
select * from syscat.views where viewname='V_LAB_F13_2';

CREATE view V_LAB_f13_1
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    --and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='003'
    and w.fn_pay_cd2='U'
--order by q.lb_nhso_cd


CREATE view V_LAB_f13_2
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    --and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='002'
    and w.fn_pay_cd2='U'
    and a.fn_pay_cd='¾¡'
--order by q.lb_nhso_cd


select * from FNM_CODE order by fn_cd

select * from FNT_OP_KEEP where pb_cmp_cd='1'

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date between '2009-01-01' and '2009-12-31'



select sum(fn_amt) from FNT_OP_KEEP where pb_cmp_cd='1' and fn_cd in ('110103', '110101', '110102') and op_vt_date between '2011-01-01' and '2011-12-31'

select * from V_CHACHT_F13_NEW where OP_ASGN_DATE BETWEEN '2016-02-01' and '2016-02-24' AND
PB_CMP_CD ='1' and fn_changeitem_cd='91'
ORDER BY OP_ASGN_DATE, OP_ASGN_NO

select * from syscat.views where viewname='V_CHAD_F13_NEW'

drop view V_CHAD_F13_NEW;

drop view V_CHAD_F13_NEW_1_1;

CREATE view V_CHAD_F13_NEW_1_1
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
    AND a.FN_DOC_TYPE='003'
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
    
    
select * from syscat.views where viewname='V_CHAD_F13_NEW_2'
    
create view V_CHAD_F13_NEW_1_1_1
as
select * from V_CHAD_F13_NEW_1_1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')



SELECT
    PB_CMP_CD,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    OP_HN_LOCAL,
    PH_DRUG_OPPP,
    PH_DRUG_CD,
    PH_PAY_QNTY,
    PH_PRI,
    PH_UNIT_DES,
    PH_TRADNAME,
    FN_PAY_CD,
    OP_ID_NO,
    TMTCODE
FROM V_DRUG_F13_NEW
WHERE OP_ASGN_DATE BETWEEN '2016-09-01' AND '2016-09-05'
    AND PB_CMP_CD ='1'
ORDER BY OP_ASGN_DATE,
    OP_ASGN_NO

SELECT
    pb_cmp_cd,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    sum(fn_paid_amt) AS fn_paid_amt,
    op_id_no,
    fn_pay_cd
FROM V_CHACHT_F13_NEW
WHERE OP_ASGN_DATE BETWEEN '2016-09-01' AND '2016-09-05'
    AND PB_CMP_CD ='1'
GROUP BY pb_cmp_cd,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_id_no,
    fn_pay_cd
ORDER BY OP_ASGN_DATE,
    OP_ASGN_NO;
    
    
SELECT
    *
FROM V_CHACHT_F13_NEW_1
WHERE OP_ASGN_DATE BETWEEN '2016-09-01' AND '2016-09-05'
    AND PB_CMP_CD ='1'
ORDER BY OP_ASGN_DATE,
    OP_ASGN_NO
    
    
CREATE view V_CHACHT_F13_NEW_L1
    (
        pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        op_vt_no,
        --op_asgn_date,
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
    a.op_vt_date,
    a.op_vt_no,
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd,
    f.pb_req_cd

select * from syscat.views where viewname='V_LAB_F13_1_L1'

select * from syscat.views where viewname='V_LAB_F13_2'


CREATE view V_LAB_f13_2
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    --and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='002'
    and w.fn_pay_cd2='U'
    and a.fn_pay_cd='¾¡'
--order by q.lb_nhso_cd


CREATE view V_LAB_f13_2_L1
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        --op_asgn_date,
        fn_changeitem_cd,
        op_id_no,
        --op_asgn_no,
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
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    --a.op_asgn_no,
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    --and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='002'
    and w.fn_pay_cd2='U'
    and a.fn_pay_cd='¾¡'
--order by q.lb_nhso_cd


    
create view V_CHACHT_F13_NEW_1(pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no)
as
select pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        op_asgn_no
        from V_CHACHT_F13_NEW
        group by pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        op_id_no,
        op_asgn_no
        
create view V_CHACHT_F13_NEW_1_L1(pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_vt_no)
as
select pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        op_vt_no
        from V_CHACHT_F13_NEW_L1
        group by pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        op_id_no,
        op_vt_no


v_lab_f13_1

select * from syscat.views where viewname='V_CHACHT_F13_NEW';
    
select * from syscat.views where viewname='V_CHACHT_F13_NEW_1';
    
select * from syscat.views where viewname='V_CHACHT_F13_NEW';

select * from syscat.views where viewname='V_CHACHT_F13_NEW_L1';

select * from v_lab_f13_1 as lab where lab.OP_ASGN_DATE BETWEEN '2016-09-01' AND '2016-09-05'  AND lab.PB_CMP_CD ='1' ORDER BY lab.OP_ASGN_DATE, lab.OP_ASGN_NO;

select * from v_lab_f13_1_L1 as lab where lab.OP_VT_DATE BETWEEN '2016-09-01' AND '2016-09-05'  AND lab.PB_CMP_CD ='1' and lb_alpha_val<>'' ORDER BY lab.OP_VT_DATE, lab.OP_VT_NO;

select * from syscat.views where viewname='V_LAB_F13_1';

select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_1';
select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1';

drop view V_CHAD_F13_NEW_1_1_1_1;

create view V_CHAD_F13_NEW_1_1_1_L1
as
select * from V_CHAD_F13_NEW_1_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')


create view V_CHAD_F13_NEW_1_2_1_L1
as
select * from V_CHAD_F13_NEW_1_2_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')

select * from V_CHAD_F13_NEW_1_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')

select * from PBM_CMP

select * from FNT_RECEPT_HEAD where pb_cmp_cd='13' and fn_pay_cd='¾¡'


select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_L1';

CREATE view V_CHAD_F13_NEW_1_2_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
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
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and a.FN_PAY_CD='¾¡'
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
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no


CREATE view V_CHAD_F13_NEW_1_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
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
    AND a.FN_DOC_TYPE='003'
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
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no


create view V_CHAD_F13_NEW_1_1_1
as
select * from V_CHAD_F13_NEW_1_1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')

CREATE view V_LAB_f13_1_L1
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        --op_asgn_date,
        fn_changeitem_cd,
        op_id_no,
        --op_asgn_no,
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
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    --a.op_asgn_no,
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
left join fnm_pay w on (w.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    --and z.lb_it_type like '%1'
    --and not lb_lis_date is null
    and w.fn_pay_cd1='003'
    and w.fn_pay_cd2='U'
--order by q.lb_nhso_cd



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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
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




    
select * from syscat.views where viewname='V_DRUG_F13_NEW';

CREATE view V_DRUG_F13_NEW_L1
    (
        pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        OP_VT_NO,
        --op_asgn_date,
        fn_changeitem_cd,
        PH_PRI,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        PH_DRUG_CD,
        PH_PAY_QNTY,
        clinic,
        ph_tradname,
        ph_unit_des,
        PH_DRUG_OPPP,
        TMTCODE
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    g.fn_changeitem_cd, --sum(round(f.fn_amt, 0)) AS PH_PRI,
    sum(f.fn_amt) AS PH_PRI,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd AS PH_DRUG_CD,
    sum(f.pb_req_qty) AS PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE as TMTCODE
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
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd, --f.pb_req_qty,
    x.PB_DEP_CD,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE



SELECT
    *
FROM V_ODX_F13_NEW_L1 AS OPT_VISIT
WHERE OPT_VISIT.OP_VT_DATE BETWEEN '2016-09-01' AND '2016-09-30'
    AND OPT_VISIT.PB_CMP_CD='1'
ORDER BY OPT_VISIT.OP_VT_DATE,
    OPT_VISIT.OP_VT_NO, OPT_VISIT.OP_ASGN_DATE, OPT_VISIT.OP_ASGN_NO;
    
select * from V_OOP_F13_NEW_L1
WHERE OP_VT_DATE BETWEEN '2016-09-01' AND '2016-09-05'
    AND PB_CMP_CD='1'
    and servprice>0
ORDER BY OP_VT_DATE, OP_VT_NO;
    
    
select * from syscat.views where viewname='V_OOP_F13_NEW';

drop view V_OOP_F13_NEW_L1;

CREATE view V_OOP_F13_NEW_L1
    (
        PB_CMP_CD,
        OP_HN_LOCAL,
        OP_VT_DATE,
        OP_VT_NO,
        OP_ASGN_DATE,
        OP_ASGN_NO,
        OP_DEP,
        ICD9_DIAG_CD,
        OP_ID_NO,
        SERVPRICE,
        LICNO
    ) AS
SELECT
    a.PB_CMP_CD,
    f.OP_HN_LOCAL,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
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
    AND d.fn_doc_type='003'
    
    
select * from syscat.views where viewname='V_ODX_F13_NEW';

SELECT
    *
FROM V_ODX_F13_NEW_L1 AS OPT_VISIT
WHERE OPT_VISIT.OP_VT_DATE BETWEEN '2016-09-01' AND '2016-09-05'
    AND OPT_VISIT.PB_CMP_CD ='1'
ORDER BY OPT_VISIT.OP_VT_DATE,
    OPT_VISIT.OP_VT_NO,
    OPT_VISIT.OP_ASGN_DATE,
    OPT_VISIT.OP_ASGN_NO;
    

drop view V_ODX_F13_NEW_L1;

CREATE view V_ODX_F13_NEW_L1
    (
        pb_cmp_cd,
        OP_VT_DATE,
        OP_VT_NO,
        OP_ASGN_DATE,
        OP_ASGN_NO,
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
    a.OP_VT_DATE,
    a.OP_VT_NO,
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
    AND h.fn_doc_type='003'
                      
                      
CREATE view V_ODX_F13_NEW_2_L1
    (
        pb_cmp_cd,
        OP_VT_DATE,
        OP_VT_NO,
        OP_ASGN_DATE,
        OP_ASGN_NO,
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
    a.OP_VT_DATE,
    a.OP_VT_NO,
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
    AND h.FN_DOC_TYPE='002'
    AND h.FN_PAY_CD='¾¡'



select * from syscat.views where viewname='V_ODX_F13_NEW_2'; -- where pb_cmp_cd='1' and
                      
select * from syscat.views where viewname='V_ODX_F13_NEW_2'; -- where pb_cmp_cd='1' and
                      
V_CHAD_F13_NEW_1_1_2

drop view V_CHAD_F13_NEW_1_1_2;

V_INSOPDPAT_F13_NEW_2
                      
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
    AND a.FN_PAY_CD='¾¡'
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

    V_INSOPDPAT_F13_NEW_2


create view V_CHAD_F13_NEW_1_2_1
as
select * from V_CHAD_F13_NEW_1_2 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')

select * from syscat.views where viewname='V_CHAD_F13_NEW_1_2';

select * from syscat.views where viewname='V_CHACHT_F13_NEW_2_1';

select * from syscat.views where viewname='V_CHACHT_F13_NEW_1';

select * from syscat.views where viewname='V_CHACHT_F13_NEW';

select * from PBM_CMP where pb_cmp_cd='13';

select * from V_CHACHT_F13_NEW_1 where pb_cmp_cd='13' and OP_ASGN_DATE between '2016-01-01' and '2016-02-28'

select * from V_CHAD_F13_NEW_1_2_test where pb_cmp_cd='13' and OP_ASGN_DATE between '2016-01-01' and '2016-02-28'

select * from FNT_RECEPT_HEAD wher pb_cmp_cd='13' and FN_DOC_TYPE='003'

select * from syscat.views where viewname='V_CHAD_F13_NEW_1_2';

drop view V_CHAD_F13_NEW_1_2_test;

CREATE view V_CHAD_F13_NEW_1_2_test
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
    AND a.FN_DOC_TYPE='003'
    AND a.FN_PAY_CD='¾¡'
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



CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd--,
        --FN_DOC_TYPE,
        --pb_cmp_sts
    ) AS
    
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd,
    f.pb_req_cd


create view V_CHACHT_F13_NEW_1(pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no)
as
select pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        op_asgn_no
        from V_CHACHT_F13_NEW
        group by pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        op_id_no,
        op_asgn_no



create view V_CHAD_F13_NEW_1_2_1
as
select * from V_CHAD_F13_NEW_1_2 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')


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
    AND a.FN_PAY_CD='¾¡'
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



create function GET_DOCOFCASH(company varchar(20), visitdate date, visitno integer) returns varchar(100)
 language sql
 NO EXTERNAL ACTION
begin atomic
  DECLARE docno varchar(100);
  set docno = '';
  FOR row AS (
    select fn_doc_no
    from fnt_recept_head
    where pb_cmp_cd = company
    and op_vt_date = visitdate
    and op_vt_no = visitno
    and fn_doc_type = '001'
    and fn_doc_sts <> 'CANCEL')
  DO
    if (docno <> '') then
      SET docno = rtrim(docno) || ',';
    end if;
    SET docno = rtrim(docno) || row.fn_doc_no;
  END FOR;
  return docno;
end

select distinct op_vt_date, OP_ID_NO from V_INSOPDPAT_F13_NEW_L1 where pb_cmp_cd='1' and op_vt_date between '2016-10-01' and '2016-10-10'; --order by op_vt_date, op_asgn_date, op_asgn_no;


drop view V_INSOPDPAT_F13_NEW_L1;

CREATE view V_INSOPDPAT_F13_NEW_L1
    (
        PB_CMP_CD,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        OP_ID_NO,
        OP_VT_DATE,
        OP_VT_NO,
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
    ) AS
SELECT
    h.PB_CMP_CD,
    c.OP_ASGN_NO,
    b.OP_HN_LOCAL,
    coalesce(a.OP_ID_NO, '') AS OP_ID_NO,
    v.OP_VT_DATE,
    v.OP_VT_NO,
    c.OP_ASGN_DATE,
    c.OP_ASGN_TIME,
    '1' AS IDTYPE,
    '1' AS UUC,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.op_birth AS DOB,
    (
    CASE
        WHEN rtrim(ltrim(a.op_sex))='¹ÒÂ'
        THEN '1'
        ELSE '2'
    END
    ) AS Sex,
    a.op_name AS FName,
    a.op_sname AS LName,
    coalesce(a.pb_pfx_des, '1') AS TITLE
FROM PBT_OPD_ICD10H h
LEFT JOIN
    OPM_PT a ON (h.OP_HN=a.op_hn)
LEFT JOIN
    OPM_PT_LOCAL b ON (b.OP_HN = a.OP_HN
    AND b.pb_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    OPT_VISIT v on (h.PB_CMP_CD=v.PB_CMP_CD
    AND h.OP_HN = v.OP_HN
    AND h.op_vt_date = v.op_vt_date
    AND h.op_vt_no = v.op_vt_no)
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
    fnm_pay f ON(d.fn_pay_cd=f.FN_PAY_CD) --left join
    --    PBT_OPD_ICD10H h on(c.pb_cmp_cd=h.pb_cmp_cd
    --     and c.op_hn=h.op_hn
    --     and c.op_vt_date=h.op_vt_date
    --     and c.op_vt_no=h.op_vt_no
    --     and c.op_asgn_no=h.op_asgn_no
    --     and c.op_asgn_date=h.op_asgn_date)
WHERE --b.pb_cmp_cd='1' and c.op_asgn_date between '2013-10-01' and '2013-10-01' and
    f.fn_pay_cd2='U'
    AND d.fn_pay_sts=''
    AND d.op_hn<>''
    AND d.fn_doc_type='003'
    AND c.dr_cd<>'NODOC'
    

CREATE view V_INSOPDPAT_F13_NEW_2_L1
    (
        PB_CMP_CD,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        OP_ID_NO,
        OP_VT_DATE,
        OP_VT_NO,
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
    ) AS
SELECT
    h.PB_CMP_CD,
    c.OP_ASGN_NO,
    b.OP_HN_LOCAL,
    coalesce(a.OP_ID_NO, '') AS OP_ID_NO,
    v.OP_VT_DATE,
    v.OP_VT_NO,
    c.OP_ASGN_DATE,
    c.OP_ASGN_TIME,
    '1' AS IDTYPE,
    '1' AS UUC,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.op_birth AS DOB,
    (
    CASE
        WHEN rtrim(ltrim(a.op_sex))='¹ÒÂ'
        THEN '1'
        ELSE '2'
    END
    ) AS Sex,
    a.op_name AS FName,
    a.op_sname AS LName,
    coalesce(a.pb_pfx_des, '1') AS TITLE
FROM PBT_OPD_ICD10H h
LEFT JOIN
    OPM_PT a ON (h.OP_HN=a.op_hn)
LEFT JOIN
    OPM_PT_LOCAL b ON (b.OP_HN = a.OP_HN
    AND b.pb_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    OPT_VISIT v on (h.PB_CMP_CD=v.PB_CMP_CD
    AND h.OP_HN = v.OP_HN
    AND h.op_vt_date = v.op_vt_date
    AND h.op_vt_no = v.op_vt_no)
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
    fnm_pay f ON(d.fn_pay_cd=f.FN_PAY_CD) --left join
    --    PBT_OPD_ICD10H h on(c.pb_cmp_cd=h.pb_cmp_cd
    --     and c.op_hn=h.op_hn
    --     and c.op_vt_date=h.op_vt_date
    --     and c.op_vt_no=h.op_vt_no
    --     and c.op_asgn_no=h.op_asgn_no
    --     and c.op_asgn_date=h.op_asgn_date)
WHERE --b.pb_cmp_cd='1' and c.op_asgn_date between '2013-10-01' and '2013-10-01' and
    f.fn_pay_cd2='U'
    AND d.fn_pay_sts=''
    AND d.op_hn<>''
    and d.fn_pay_cd='¾¡'
    AND d.fn_doc_type='002'
    AND c.dr_cd<>'NODOC'

    
    
select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW_2_L1';




CREATE view V_INSOPDPAT_F13_NEW_2_L1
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
        WHEN rtrim(ltrim(a.op_sex))='¹ÒÂ'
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
    and d.fn_pay_cd='¾¡'
    AND d.fn_doc_type='002'
    AND c.dr_cd<>'NODOC'
    and



select * from fnm_pay

SELECT DISTINCT
    op_hn_local,
    op_id_no,
    op_vt_date
FROM V_INSOPDPAT_F13_NEW_L1
WHERE pb_cmp_cd='1'
    AND op_vt_date BETWEEN '2016-09-01' AND '2016-09-05'
ORDER BY op_hn_local,
    op_vt_date;


CREATE function F_INSOPDPAT_F13_NEW_L1
    (
        ipb_cmp_cd varchar(20),
        iop_date_begin date,
        iop_date_end date
    )
    returns table
    (
        PB_CMP_CD varchar(20),
        OP_ASGN_NO int,
        OP_HN_LOCAL varchar(20),
        OP_ID_NO varchar(20),
        OP_VT_DATE date,
        OP_VT_NO int,
        OP_ASGN_DATE ,
        OP_ASGN_TIME,
        IDTYPE,
        UUC,
        OP_DEP,
        DOB,
        Sex,
        FName,
        LName,
        TITLE
    )
    begin atomic return
       for row as (SELECT DISTINCT op_hn_local, op_id_no, op_vt_date
               FROM V_INSOPDPAT_F13_NEW_L1 WHERE pb_cmp_cd=ipb_cmp_cd
               AND op_vt_date BETWEEN iop_date_begin AND iop_date_end
               ORDER BY op_hn_local, op_vt_date
       )
       do

       end for;
       
    end;


select count(*) from V_INSOPDPAT_F13_NEW_L1 where pb_cmp_cd='1' and op_vt_date between '2016-09-01' and '2016-09-30';-- order by op_id_no, op_vt_date;  6478

select distinct op_id_no, op_vt_date from V_INSOPDPAT_F13_NEW_L1 where pb_cmp_cd='1' and op_vt_date between '2016-09-01' and '2016-09-30';-- order by op_id_no, op_vt_date;  5892



select * from syscat.views where viewname='V_OOP_F13_NEW_L1'

select * from syscat.views where viewname='V_OOP_F13_NEW_2'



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
    (GetORSumLab(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)) AS SERVPRICE,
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
    and d.fn_pay_cd='¾¡'
    
drop view V_OOP_F13_NEW_2_L1;

CREATE view V_OOP_F13_NEW_2_L1
    (
        PB_CMP_CD,
        OP_HN_LOCAL,
        OP_VT_DATE,
        OP_VT_NO,
        OP_ASGN_DATE,
        OP_ASGN_NO,
        OP_DEP,
        ICD9_DIAG_CD,
        OP_ID_NO,
        SERVPRICE,
        LICNO
    ) AS
SELECT
    a.PB_CMP_CD,
    f.OP_HN_LOCAL,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.ICD9_DIAG_CD,
    b.OP_ID_NO,
    (GetORSumLab(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)) AS SERVPRICE,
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
    and d.fn_pay_cd='¾¡'



CREATE view V_OOP_F13_NEW_L1
    (
        PB_CMP_CD,
        OP_HN_LOCAL,
        OP_VT_DATE,
        OP_VT_NO,
        OP_ASGN_DATE,
        OP_ASGN_NO,
        OP_DEP,
        ICD9_DIAG_CD,
        OP_ID_NO,
        SERVPRICE,
        LICNO
    ) AS
SELECT
    a.PB_CMP_CD,
    f.OP_HN_LOCAL,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.ICD9_DIAG_CD,
    b.OP_ID_NO,
    (GetORSumLab(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)) AS SERVPRICE,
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
    AND d.fn_doc_type='003'


select * from syscat.views where viewname='V_DRUG_F13_NEW_2';

select * from syscat.views where viewname='V_DRUG_F13_NEW_L1';

select * from syscat.views where viewname='V_CHACHT_F13_NEW_2_1';


select * from syscat.views where viewname='V_CHACHT_F13_NEW_1_L1';

select * from syscat.views where viewname='V_CHACHT_F13_NEW_L1';

select * from syscat.views where viewname='V_CHACHT_F13_NEW_2_1';

CREATE view V_CHACHT_F13_NEW_2_L1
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='002'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND a.FN_PAY_CD='¾¡'
    AND x.dr_cd<>'NODOC'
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


create view V_CHACHT_F13_NEW_2_1_L1(pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        OP_VT_NO)
as
select pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        OP_VT_NO
        from V_CHACHT_F13_NEW_2_L1
        group by pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        fn_changeitem_cd,
        op_id_no,
        OP_VT_NO



create view V_CHACHT_F13_NEW_1_L1(pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_vt_no)
as
select pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        op_vt_no
        from V_CHACHT_F13_NEW_L1
        group by pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        op_id_no,
        op_vt_no


CREATE view V_DRUG_F13_NEW_2_L1
    (
        pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        OP_VT_NO,
        --op_asgn_date,
        fn_changeitem_cd,
        PH_PRI,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        PH_DRUG_CD,
        PH_PAY_QNTY,
        clinic,
        ph_tradname,
        ph_unit_des,
        PH_DRUG_OPPP,
        TMTCODE
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    g.fn_changeitem_cd, --sum(round(f.fn_amt, 0)) AS PH_PRI,
    sum(f.fn_amt) AS PH_PRI,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd AS PH_DRUG_CD,
    sum(f.pb_req_qty) AS PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE as TMTCODE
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
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='002'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    AND a.FN_PAY_CD='¾¡'
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd, --f.pb_req_qty,
    x.PB_DEP_CD,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE


select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_1_L1';

select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_L1'

CREATE view V_CHAD_F13_NEW_1_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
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
    AND a.FN_DOC_TYPE='003'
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
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no


create view V_CHAD_F13_NEW_1_1_1_L1
as
select * from V_CHAD_F13_NEW_1_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')



CREATE view V_DRUG_F13_NEW_2
    (
        pb_cmp_cd,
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
        TMTCODE
    ) AS
SELECT
    a.pb_cmp_cd,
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
    q.PH_PTUCODE as TMTCODE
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
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='002'
    AND a.FN_PAY_CD='¾¡'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
GROUP BY a.pb_cmp_cd,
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
    q.PH_drug_oppp,
    q.PH_PTUCODE




select * from OPT_ASSIGN a where pb_cmp_cd='1' and op_hn

drop function f_ref_drug_date;

create function f_ref_drug_date(ipb_cmp_cd varchar(20), iop_hn varchar(20), iop_vt_date date, iop_vt_no int)
returns timestamp
LANGUAGE SQL
BEGIN ATOMIC
  return (select pay_now from PHT_OHREQ
    where pb_cmp_cd=ipb_cmp_cd and op_hn=iop_hn and op_vt_date=iop_vt_date
    and op_vt_no=iop_vt_no and (not pay_now is null) order by pay_now asc FETCH FIRST 1 ROWS ONLY);
end

select * from OPT_ASSIGN


drop view v_diff_drug_opd_time;

create view v_diff_drug_opd_time
as
select distinct a.PB_CMP_CD, a.op_asgn_date, a.OP_HN, c.op_hn_local, b.pb_pfx_des||' '|| b.op_name||'  '||b.op_sname as pt_name,
--a.AD_STS, f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO) as drug,
--a.PB_NOW,
abs(timestampdiff(8, char(f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO)-a.pb_now))) as hours,
abs(timestampdiff(4, char(f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO)-a.pb_now))-
timestampdiff(8, char(f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO)-a.pb_now)) * 60) as times,
GENERATE_STRING0(rtrim(char(abs(timestampdiff(8, char(f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO)-a.pb_now))))), 2, '0')||':'||
GENERATE_STRING0(rtrim(char(abs(timestampdiff(4, char(f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO)-a.pb_now))-
timestampdiff(8, char(f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO)-a.pb_now)) * 60))), 2, '0') as difftime, GETUSERDR(a.PB_CMP_CD, a.DR_CD) as dr_des,
d.am_xstart--, GETUSERDR(d.PB_CMP_CD, d.am_to_dr_cd) as dr_des1
--rtrim(char(abs(timestampdiff(8, char(f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO)-a.pb_now)))))
--timestampdiff(8, char(f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO)-a.pb_now)) * 60,
--timestampdiff(4, char(f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO)-a.pb_now))
from OPT_ASSIGN a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join opm_pt_local c on(a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
left join amt_head d on (d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn)
where --a.pb_cmp_cd='1' and a.op_asgn_date='2016-11-01' and
date(d.am_xstart)=a.op_vt_date and
not f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO) is null
and (abs(timestampdiff(4, char(f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO)-a.pb_now))-
timestampdiff(8, char(f_ref_drug_date(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO)-a.pb_now)) * 60))>0

order by hours desc, times desc

select * from amt_head

select * from v_diff_drug_opd_time where pb_cmp_cd='1' and op_asgn_date='2016-11-01' order by dr_des desc, hours desc, times desc


select * from PBM_CMP


select * from syscat.functions where funcschema='DB2ADMIN'

select * from opm_pt_local where op_hn_local='2016035521' and pb_cmp_cd='1'

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2016121273' --and ''

select * from FNM_CODE where fn_cd='111200'

select * from FNM_CODE where fn_cd='111402'

select * from LBM_CODE where upper(lb_des) like '%CT BRAIN NC%'

select * from XRM_CODE where pb_reimburse_cd='44101'

select * from XRM_CODE where xr_opr_cd<>'' and pb_reimburse_cd=''

select * from XRM_CODE where xr_opr_cd='' and pb_reimburse_cd<>''

create table PBM_UC(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       GROUP_CODE varchar(20) default '',
       CODE varchar(20) default ''
)




select * from PBM_UC


insert into PBM_UC(Group_code, code)values('XRAY', '44101');
insert into PBM_UC(Group_code, code)values('XRAY', '44102');
insert into PBM_UC(Group_code, code)values('XRAY', '44111');
insert into PBM_UC(Group_code, code)values('XRAY', '44140');
insert into PBM_UC(Group_code, code)values('XRAY', '44201');
insert into PBM_UC(Group_code, code)values('XRAY', '44210');
insert into PBM_UC(Group_code, code)values('XRAY', '44223');
insert into PBM_UC(Group_code, code)values('XRAY', '44230');
insert into PBM_UC(Group_code, code)values('XRAY', '44231');
insert into PBM_UC(Group_code, code)values('XRAY', '44233');
insert into PBM_UC(Group_code, code)values('XRAY', '44240');
insert into PBM_UC(Group_code, code)values('XRAY', '44250');
insert into PBM_UC(Group_code, code)values('XRAY', '44252');
insert into PBM_UC(Group_code, code)values('XRAY', '44260');
insert into PBM_UC(Group_code, code)values('XRAY', '44261');
insert into PBM_UC(Group_code, code)values('XRAY', '44301');
insert into PBM_UC(Group_code, code)values('XRAY', '44501');
insert into PBM_UC(Group_code, code)values('XRAY', '44502');
insert into PBM_UC(Group_code, code)values('XRAY', '44503');
insert into PBM_UC(Group_code, code)values('XRAY', '44611');
insert into PBM_UC(Group_code, code)values('XRAY', '44701');
insert into PBM_UC(Group_code, code)values('XRAY', '45010');
insert into PBM_UC(Group_code, code)values('XRAY', '45101');
insert into PBM_UC(Group_code, code)values('XRAY', '45110');
insert into PBM_UC(Group_code, code)values('XRAY', '45140');
insert into PBM_UC(Group_code, code)values('XRAY', '45141');
insert into PBM_UC(Group_code, code)values('XRAY', '45211');
insert into PBM_UC(Group_code, code)values('XRAY', '45230');
insert into PBM_UC(Group_code, code)values('XRAY', '45231');
insert into PBM_UC(Group_code, code)values('XRAY', '45250');
insert into PBM_UC(Group_code, code)values('XRAY', '45261');
insert into PBM_UC(Group_code, code)values('XRAY', '45310');
insert into PBM_UC(Group_code, code)values('XRAY', '45330');
insert into PBM_UC(Group_code, code)values('XRAY', '45501');
insert into PBM_UC(Group_code, code)values('XRAY', '45502');
insert into PBM_UC(Group_code, code)values('XRAY', '45504');
insert into PBM_UC(Group_code, code)values('XRAY', '45613');
insert into PBM_UC(Group_code, code)values('XRAY', '45640');
insert into PBM_UC(Group_code, code)values('XRAY', '45701');
insert into PBM_UC(Group_code, code)values('XRAY', '45901');



select * from XRM_CODE where xr_des like '%CT PITUITARY%';




select * from XRM_CODE where pb_reimburse_cd='44101';
select * from XRM_CODE where pb_reimburse_cd='44102';
select * from XRM_CODE where pb_reimburse_cd='44111'; --;
select * from XRM_CODE where pb_reimburse_cd='44140';
select * from XRM_CODE where pb_reimburse_cd='44201'; --;
select * from XRM_CODE where pb_reimburse_cd='44210';
select * from XRM_CODE where pb_reimburse_cd='44223'; --;
select * from XRM_CODE where pb_reimburse_cd='44230'; --;
select * from XRM_CODE where pb_reimburse_cd='44231';
select * from XRM_CODE where pb_reimburse_cd='44233';
select * from XRM_CODE where pb_reimburse_cd='44240'; --;
select * from XRM_CODE where pb_reimburse_cd='44250';
select * from XRM_CODE where pb_reimburse_cd='44252'; --;
select * from XRM_CODE where pb_reimburse_cd='44260';
select * from XRM_CODE where pb_reimburse_cd='44261';
select * from XRM_CODE where pb_reimburse_cd='44301';
select * from XRM_CODE where pb_reimburse_cd='44501';
select * from XRM_CODE where pb_reimburse_cd='44502';
select * from XRM_CODE where pb_reimburse_cd='44503';
select * from XRM_CODE where pb_reimburse_cd='44611'; --;
select * from XRM_CODE where pb_reimburse_cd='44701'; --;
select * from XRM_CODE where pb_reimburse_cd='45010'; --;
select * from XRM_CODE where pb_reimburse_cd='45101';
select * from XRM_CODE where pb_reimburse_cd='45110';
select * from XRM_CODE where pb_reimburse_cd='45140'; --;
select * from XRM_CODE where pb_reimburse_cd='45141';
select * from XRM_CODE where pb_reimburse_cd='45211';
select * from XRM_CODE where pb_reimburse_cd='45230';
select * from XRM_CODE where pb_reimburse_cd='45231';
select * from XRM_CODE where pb_reimburse_cd='45250';
select * from XRM_CODE where pb_reimburse_cd='45261'; --;
select * from XRM_CODE where pb_reimburse_cd='45310';
select * from XRM_CODE where pb_reimburse_cd='45330';
select * from XRM_CODE where pb_reimburse_cd='45501'; --;
select * from XRM_CODE where pb_reimburse_cd='45502'; --;
select * from XRM_CODE where pb_reimburse_cd='45504'; --;
select * from XRM_CODE where pb_reimburse_cd='45613';
select * from XRM_CODE where pb_reimburse_cd='45640';
select * from XRM_CODE where pb_reimburse_cd='45701'; --;
select * from XRM_CODE where pb_reimburse_cd='45901'; --;

select * from XRM_CODE where xr_opr_cd='44101';
select * from XRM_CODE where xr_opr_cd='44102';
select * from XRM_CODE where xr_opr_cd='44111'; --;
select * from XRM_CODE where xr_opr_cd='44140';
select * from XRM_CODE where xr_opr_cd='44201';
select * from XRM_CODE where xr_opr_cd='44210';
select * from XRM_CODE where xr_opr_cd='44223';
select * from XRM_CODE where xr_opr_cd='44230';
select * from XRM_CODE where xr_opr_cd='44231';
select * from XRM_CODE where xr_opr_cd='44233';
select * from XRM_CODE where xr_opr_cd='44240';
select * from XRM_CODE where xr_opr_cd='44250';
select * from XRM_CODE where xr_opr_cd='44252';
select * from XRM_CODE where xr_opr_cd='44260';
select * from XRM_CODE where xr_opr_cd='44261';
select * from XRM_CODE where xr_opr_cd='44301';
select * from XRM_CODE where xr_opr_cd='44501';
select * from XRM_CODE where xr_opr_cd='44502';
select * from XRM_CODE where xr_opr_cd='44503';
select * from XRM_CODE where xr_opr_cd='44611';
select * from XRM_CODE where xr_opr_cd='44701';
select * from XRM_CODE where xr_opr_cd='45010';
select * from XRM_CODE where xr_opr_cd='45101';
select * from XRM_CODE where xr_opr_cd='45110';
select * from XRM_CODE where xr_opr_cd='45140';
select * from XRM_CODE where xr_opr_cd='45141';
select * from XRM_CODE where xr_opr_cd='45211';
select * from XRM_CODE where xr_opr_cd='45230';
select * from XRM_CODE where xr_opr_cd='45231';
select * from XRM_CODE where xr_opr_cd='45250';
select * from XRM_CODE where xr_opr_cd='45261';
select * from XRM_CODE where xr_opr_cd='45310';
select * from XRM_CODE where xr_opr_cd='45330';
select * from XRM_CODE where xr_opr_cd='45501';
select * from XRM_CODE where xr_opr_cd='45502';
select * from XRM_CODE where xr_opr_cd='45504';
select * from XRM_CODE where xr_opr_cd='45613';
select * from XRM_CODE where xr_opr_cd='45640';
select * from XRM_CODE where xr_opr_cd='45701';
select * from XRM_CODE where xr_opr_cd='45901';

select * from syscat.views where viewname='V_REP_XRAY_200'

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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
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

select * from V_CHACHT_F13_NE    W_L1 where pb_cmp_cd='1' and OP_VT_DATE='2016-01-01'

select * from V_CHACHT_F13_NEW_1_L1 where pb_cmp_cd='1' and OP_VT_DATE='2016-01-01'

select * from syscat.views where viewname='V_CHACHT_F13_NEW_1_L1'


create view V_CHACHT_F13_NEW_1_L1(pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_vt_no)
as
select pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        op_vt_no
        from V_CHACHT_F13_NEW_L1
        group by pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        op_id_no,
        op_vt_no


select * from syscat.views where viewname='V_CHACHT_F13_NEW_L1';
select * from syscat.views where viewname='V_CHACHT_F13_NEW_2_L1';
select * from syscat.views where viewname='V_CHACHT_F13_NEW_2_1_L1';


drop view V_CHACHT_F13_NEW_L1;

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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
    and not g.fn_cd in ('111402')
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
    
    
    
    
create view V_CHACHT_F13_NEW_2_1_L1(pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        OP_VT_NO)
as
select pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        OP_VT_NO
        from V_CHACHT_F13_NEW_2_L1
        group by pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        fn_changeitem_cd,
        op_id_no,
        OP_VT_NO

    
drop view V_CHACHT_F13_NEW_2_L1;
    
CREATE view V_CHACHT_F13_NEW_2_L1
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='002'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND a.FN_PAY_CD='¾¡'
    AND x.dr_cd<>'NODOC'
    and not g.fn_cd in ('111402')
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


    
drop view V_CHAD_F13_NEW_1_1_1_L1;
    
create view V_CHAD_F13_NEW_1_1_1_L1
as
select * from V_CHAD_F13_NEW_1_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1')


select * from V_CHAD_F13_NEW_1_1_L1 where pb_cmp_cd='1' and op_vt_date='2016-10-25';

--- OLD 24-11-2016 V_CHAD_F13_NEW_1_1_L1

CREATE view V_CHAD_F13_NEW_1_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    AND
    ( ------- -
        f.fn_ref_no<>'' --OR f.fn_ref_no is null
        OR f.pb_req_type<>''-- OR f.pb_req_type is null
        OR f.pb_req_no<>''
    )
    --and f.op_hn='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no

drop view V_CHAD_F13_NEW_1_1_L1;

-- new 24-11-2016 V_CHAD_F13_NEW_1_1_L1
CREATE view V_CHAD_F13_NEW_1_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    case (d.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
      --when '120101' then '120101'
      --when '120102' then '120101'
      --when '111209' then '120101'
      --when '120103' then '120101'
      --when '120136' then '120101'
    else f.pb_req_cd end AS itemcode--,
    --d.fn_cd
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no


SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    case (d.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
      when '120101' then '120101'
      when '120102' then '120101'
      when '111209' then '120101'
      when '120103' then '120101'
      when '120136' then '120101'
      else f.pb_req_cd end AS itemcode--,
    --d.fn_cd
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    and a.pb_cmp_cd='1'
    and a.op_vt_date='2016-10-25'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no



select * from FNT_RECEPT_DETAIL_opd where fn_cd='111200' and pb_cmp_cd='1' and op_vt_date='2016-10-01'

V_CHAD_F13_NEW_1_1_1_L1

    
select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_L1';
    
select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_1_L1'

V_CHAD_F13_NEW_1_1_1_L1
    
select * from fnm_code where fn_cd='111200';

select * from fnm_code where fn_cd='111402';

select * from fnm_code where fn_changeitem_cd='H1';

select * from fnt_op_keep where recno = 35626897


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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
    and not g.fn_cd in ('111402')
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


create view V_CHACHT_F13_NEW_1_L1(pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_vt_no)
as
select pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        op_vt_no
        from V_CHACHT_F13_NEW_L1
        group by pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        op_id_no,
        op_vt_no



drop view V_CHAD_F13_NEW_1_1_1_L1;

create view V_CHAD_F13_NEW_1_1_1_L1
as
select * from V_CHAD_F13_NEW_1_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')

drop view V_CHAD_F13_NEW_1_1_L1;

CREATE view V_CHAD_F13_NEW_1_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    --case (g.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    --when '111204' then 'A0064'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    when '111401' then 'OPD401'
    --when '111407' then 'OPD407'
          --when '120102' then '120101'
      --when '111209' then '120101'
      --when '120103' then '120101'
      --when '120136' then '120101'
    else f.pb_req_cd end AS itemcode--,
    --d.fn_cd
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0
    
    
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_HN,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    case (g.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    --case (g.fn_cd) when '111204' then 'A0064'
      --when '120101' then '120101'
      --when '120102' then '120101'
      --when '111209' then '120101'
      --when '120103' then '120101'
      --when '120136' then '120101'
    else f.pb_req_cd end AS itemcode--,
    ,g.fn_cd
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    and a.pb_cmp_cd='1'
    and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
    and s.op_hn_local='2014023314'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    a.OP_HN,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
    
    
select * from fnm_code where fn_cd='111204'


select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2014000227' and op_vt_date='2016-10-01'

select * from


2004001271

select * from opm_pt_local where op_hn_local='2016031915' and pb_cmp_cd='1';

select * from fnt_op_keep where op_hn='2016108223' and pb_cmp_cd='1' and op_vt_date='2016-10-01' and fn_cd='110201';

select b.sv_pri6, a.* from SVM_CODE a
left join SVM_PRI b on(a.SV_GRP_CD=b.SV_GRP_CD and a.SV_CD=b.sv_cd)
 where a.sv_grp_cd in ('G03', 'G04', 'G07') and b.pb_cmp_cd='1' order by a.sv_grp_cd, a.SV_CD

select * from SVM_PRI

select a.fn_cd, a.fn_changeitem_cd, a.* from fnm_code a


select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2015064658' and op_vt_date='2016-10-04'

select * from opm_pt

select OP_CKUP_EMP_CD from opm_pt where op_hn='2004028635' --  244970F2

select * from opm_pt where op_hn='1999003398' --  244970F2

update opm_pt set OP_CKUP_EMP_CD='244970F2' where op_hn='2004028635';

select b.op_hn_local from opm_pt a
left join opm_pt_local b on(a.OP_HN=b.op_hn) where a.OP_CKUP_EMP_CD='244970F2' and b.pb_cmp_cd='50';

select b.op_hn_local from opm_pt a left join opm_pt_local b on(a.OP_HN=b.op_hn) where a.OP_CKUP_EMP_CD='244970F2' and b.pb_cmp_cd='50'

update opm_pt set OP_CKUP_EMP_CD='244970F2' where op_hn='2004028635';

update opm_pt set OP_CKUP_EMP_CD='844770F2' where op_hn='1999003398';

update opm_pt set OP_CKUP_EMP_CD='B44670F2' where op_hn='1994013995';  -- ¢ÇÑ­ã¨


update opm_pt set OP_CKUP_EMP_CD='B46970F2' where op_hn='1993032930';  -- ·ÔÇÒ

update opm_pt set OP_CKUP_EMP_CD='B46970F2' where op_hn='2002027201';  -- ·ÔÇÒ


update opm_pt set OP_CKUP_EMP_CD='BE201794' where op_hn='2013009920';  -- »ÃÕªÒ

update opm_pt set OP_CKUP_EMP_CD='B425A4F2' where op_hn='2008007820';  -- Êà¡¹

update opm_pt set OP_CKUP_EMP_CD='B425A4F2' where op_hn='1997021241';  -- Êà¡¹

select * from EMM_EMPLOYEE where em_cmp_cd='30' and em_name='¢ÇÑ­ã¨' and em_sname='ÊØ¢¡Ô¨¾§Éì'

select * from EMM_EMPLOYEE where em_cmp_cd='30' and em_name='·ÔÇÒ' and em_sname='ÊÕÁèÇ§¤Ó'

select * from EMM_EMPLOYEE where em_cmp_cd='30' and em_name='»ÃÕªÒ' and em_sname='áÊ¹â«é§'  -- BE201794

select * from EMM_EMPLOYEE where em_cmp_cd='30' and em_name='Êà¡¹'   -- B425A4F2

select * from OPM_PT where op_name='¢ÇÑ­ã¨' and op_sname='ÊØ¢¡Ô¨¾§Éì'

select * from OPM_PT where op_name='·ÔÇÒ' and op_sname='ÊÕÁèÇ§¤Ó'



tselect * from OPM_PT where op_name='»ÃÕªÒ' and op_sname='áÊ¹â«é§'

select * from OPM_PT where op_name='Êà¡¹' and op_sname='·ÃÑ¾Âì¸¹ÐÍØ´Á'

select * from FNT_RECEPT_HEAD where fn_doc_no='2016014341' and fn_doc_type='002'

update FNT_RECEPT_HEAD set fn_pay_cd='Î' where fn_doc_no='2016014341' and fn_doc_type='002';


select * from FNT_RECEPT_HEAD where fn_doc_no='2016015948' and fn_doc_type='002'

update FNT_RECEPT_HEAD set fn_pay_cd='Î' where fn_doc_no='2016015948' and fn_doc_type='002';


select * from serach_req_card_ipd where  pb_cmp_cd='1'  and OP_REQ_DATE between '2016-11-30' and '2016-11-30' and br_sts='' order by br_doc_no, op_hn_local

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2002003783' and op_vt_date='2016-10-04'

select * from syscat.views where viewname='V_CHACHT_F13_NEW_1_L1';


select * from syscat.views where viewname='V_CHACHT_F13_NEW_L1';

drop view V_CHACHT_F13_NEW_L1;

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
    AND x.op_vt_no=a.op_vt_no)
    --AND x.op_asgn_date=a.op_asgn_date
    --AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
    and not g.fn_cd in ('111402')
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



CREATE view V_CHACHT_F13_NEW_L1_TEST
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
    AND x.op_vt_no=a.op_vt_no)
    --AND x.op_asgn_date=a.op_asgn_date
    --AND x.op_asgn_no=a.op_asgn_no)
WHERE a.pb_cmp_cd='1' and s.op_hn_local='2002003783' and a.op_asgn_date='2016-10-04' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
    and not g.fn_cd in ('111402')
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


-----------------------------------------

select * from syscat.views where viewname='V_CHACHT_F13_NEW_L1';

drop view V_CHACHT_F13_NEW_L1;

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
    AND x.op_vt_no=a.op_vt_no)
    --AND x.op_asgn_date=a.op_asgn_date
    --AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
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


select * from syscat.views where viewname='V_CHACHT_F13_NEW_1_L1';

create view V_CHACHT_F13_NEW_1_L1(pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_vt_no)
as
select pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        op_vt_no
        from V_CHACHT_F13_NEW_L1
        group by pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        op_id_no,
        op_vt_no


select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_1_L1';

create view V_CHAD_F13_NEW_1_1_1_L1
as
select * from V_CHAD_F13_NEW_1_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')


select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_L1';

drop view V_CHAD_F13_NEW_1_1_L1;

CREATE view V_CHAD_F13_NEW_1_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        --fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    distinct
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    --case (g.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    --a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    --when '111204' then 'A0064'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    when '111401' then 'OPD401'
    --when '111407' then 'OPD407'
          --when '120102' then '120101'
      --when '111209' then '120101'
      --when '120103' then '120101'
      --when '120136' then '120101'
    else f.pb_req_cd end AS itemcode--,
    --d.fn_cd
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
    AND x.op_vt_no=a.op_vt_no)
    --AND x.op_asgn_date=a.op_asgn_date
    --AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and not g.fn_cd in ('111402', '111407')
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0



select * from syscat.views where viewname='V_CHAD_F13_NEW_1_2_1_L1';

create view V_CHAD_F13_NEW_1_2_1_L1
as
select * from V_CHAD_F13_NEW_1_2_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')

--- Test
SELECT
    distinct
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    --case (g.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    --a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    --when '111204' then 'A0064'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    when '111401' then 'OPD401'
    --when '111407' then 'OPD407'
          --when '120102' then '120101'
      --when '111209' then '120101'
      --when '120103' then '120101'
      --when '120136' then '120101'
    else f.pb_req_cd end AS itemcode--,
    --d.fn_cd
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
    AND x.op_vt_no=a.op_vt_no)
    --AND x.op_asgn_date=a.op_asgn_date
    --AND x.op_asgn_no=a.op_asgn_no)
WHERE a.pb_cmp_cd='1' and s.op_hn_local='2009028027' and a.op_asgn_date='2016-11-10' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and not g.fn_cd in ('111402', '111407')
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0


select * from SCM_USER_DETAIL where pb_user like 'E47%'

select * from SCM_USER where pb_user like 'E47%'


select * from FNT_DEPOSIT_H

select * from OPT_ASSIGN


alter table FNT_DEPOSIT_H add op_vt_no int;

alter table FNT_DEPOSIT_H add op_vt_date date;

alter table FNT_DEPOSIT_H add op_asgn_no int;

alter table FNT_DEPOSIT_H add op_asgn_date date;

alter table FNT_DEPOSIT_H add fn_pay_cd varchar(20) default '';

alter table FNT_DEPOSIT_H add dr_cmp_cd varchar(20) default '';

alter table FNT_DEPOSIT_H add dr_cd varchar(20) default '';

alter table FNT_DEPOSIT_H add ar_code varchar(20) default '';

select * from syscat.functions where funcschema='DB2ADMIN';

select * from FNT_DEPOSIT_D;


select * from FNT_DEPOSIT_H;

select * from FNM_PAY;

select * from BCAR;

select *from syscat.views where  viewname='FIN_OP_SEARCH3';


------------------- OLD 12-12-2016
CREATE view fin_op_search3
    (
        pb_cmp_cd,
        fn_pay,
        fn_paid,
        fn_disc_amt,
        op_asgn_date,
        op_hn,
        op_hn_local,
        ptname,
        op_name,
        op_sname,
        dr_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_no,
        op_asgn_sts,
        op_asgn_sts_pb_rec_des,
        ph_sts_pb_rec_des,
        fn_pay_des,
        dr_name,
        op_ph_date,
        ph_sts,
        lb_sts,
        xr_sts,
        df_sts,
        ad_sts,
        phy_sts,
        kny_sts,
        den_sts,
        othr_sts,
        or_sts,
        fn_pay_cd,
        op_vt_sts,
        op_vt_sts_des,
        op_vt_fn_sts,
        op_asgn_fn_sts,
        ip_an,
        op_memo,
        pb_now_cd,
        pb_dep_des,
        pb_now_type,
        pb_now_comname,
        pb_now_stamp,
        pb_frm_cd,
        pb_frm_stamp,
        PB_FRM_DES,
        PACK_NAME
    ) AS
SELECT
    a.pb_cmp_cd,
    round
    (
        (
        SELECT
            (
            CASE
                WHEN (sum(fn_amt-fn_disc_amt+fn_servchr_amt) is null)
                THEN 0.00
                ELSE sum(fn_amt-fn_disc_amt+fn_servchr_amt)
            END
            )
        FROM fnt_op_keep
        WHERE pb_cmp_cd=a.pb_cmp_cd
            AND op_vt_no=a.op_vt_no
            AND op_vt_date=a.op_vt_date
            AND op_asgn_no=a.op_asgn_no
            AND op_asgn_date=a.op_asgn_date
            AND op_hn=a.op_hn
            AND fn_paid_sts<>'CANCEL'
        )
        , 0
    )AS fn_pay,
    (
    SELECT
        (
        CASE
            WHEN (sum(FNT_RECEPT_DETAIL.fn_paid_amt) is null)
            THEN 0.00
            ELSE sum(FNT_RECEPT_DETAIL.fn_paid_amt)
        END
        )
    FROM fnt_recept_head
    LEFT JOIN
        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.pb_cmp_cd=fnt_recept_head.pb_cmp_cd
        AND FNT_RECEPT_DETAIL.fn_doc_type=fnt_recept_head.fn_doc_type
        AND FNT_RECEPT_DETAIL.fn_doc_no=fnt_recept_head.fn_doc_no
        AND fnt_recept_head.fn_pay_sts<>'CANCEL')
    WHERE fnt_recept_head.PB_CMP_CD=a.PB_CMP_CD
        AND fnt_recept_head.OP_VT_DATE=a.op_vt_date
        AND fnt_recept_head.OP_VT_no=a.op_vt_no
        AND fnt_recept_head.OP_asgn_DATE=a.op_asgn_date
        AND fnt_recept_head.OP_asgn_no=a.op_asgn_no
        AND fnt_recept_head.op_hn=a.op_hn
        AND fnt_recept_head.FN_DOC_TYPE in ('001', '002', '003')
    ) AS fn_paid,
    (
    SELECT
        (
        CASE
            WHEN (sum(FNT_RECEPT_DETAIL.fn_disc_amt) is null)
            THEN 0.00
            ELSE sum(FNT_RECEPT_DETAIL.fn_disc_amt)
        END
        )
    FROM fnt_recept_head
    LEFT JOIN
        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.pb_cmp_cd=fnt_recept_head.pb_cmp_cd
        AND FNT_RECEPT_DETAIL.fn_doc_type=fnt_recept_head.fn_doc_type
        AND FNT_RECEPT_DETAIL.fn_doc_no=fnt_recept_head.fn_doc_no
        AND fnt_recept_head.fn_pay_sts<>'CANCEL')
    WHERE fnt_recept_head.PB_CMP_CD=a.PB_CMP_CD
        AND fnt_recept_head.OP_VT_DATE=a.op_vt_date
        AND fnt_recept_head.OP_VT_no=a.op_vt_no
        AND fnt_recept_head.OP_asgn_DATE=a.op_asgn_date
        AND fnt_recept_head.OP_asgn_no=a.op_asgn_no
        AND fnt_recept_head.op_hn=a.op_hn
        AND fnt_recept_head.FN_DOC_TYPE in ('001', '002', '003')
    ) AS fn_disc_amt,
    a.op_asgn_date,
    a.op_hn,
    f.op_hn_local,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS ptname,
    c.op_name,
    c.op_sname,
    a.dr_cd,
    a.op_vt_date,
    b.op_vt_no,
    a.op_asgn_no,
    a.op_asgn_sts,
    j.pb_rec_des AS op_asgn_sts_pb_rec_des,
    j.pb_rec_des AS ph_sts_pb_rec_des,
    e.fn_pay_des,
    (h.pb_pfx_des||' '||h.em_name||' '||h.em_sname) AS dr_name,
    a.op_ph_date,
    a.ph_sts,
    a.lb_sts,
    a.xr_sts,
    a.df_sts,
    a.ad_sts,
    a.phy_sts,
    a.kny_sts,
    a.den_sts,
    a.othr_sts,
    a.or_sts,
    a.fn_pay_cd,
    b.op_vt_sts,
    k.pb_rec_des AS op_vt_sts_des,
    b.op_ vt_fn_sts,
    a.op_asgn_fn_sts,
    g.ip_an,
    f.op_memo,
    a.pb_now_cd,
    l.pb_dep_des,
    a.pb_now_type,
    a.pb_now_comname,
    a.pb_now_stamp,
    a.PB_FRM_CD,
    a.pb_frm_stamp,
    m.pb_dep_des AS PB_FRM_DES,
    n.PACK_NAME
FROM opt_assign a
LEFT JOIN
    opt_visit b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.OP_VT_NO=b.OP_VT_NO
    AND a.OP_VT_DATE=b.OP_VT_DATE)
LEFT JOIN
    ipt_visit g ON(g.ip_cmp_cd=a.pb_cmp_cd
    AND g.op_hn=a.op_hn
    AND g.op_vt_no=a.op_vt_no
    AND g.op_vt_date=a.op_vt_date)
LEFT JOIN
    opm_pt_local f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(a.PB_CMP_CD=b.PB_CMP_CD
    AND a.op_hn=c.op_hn)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    emm_employee h ON(h.em_cmp_cd=a.pb_cmp_cd
    AND h.em_cd=a.dr_cd
    AND h.em_cmp_cd=a.pb_cmp_cd
    AND h.em_type='D')
LEFT JOIN
    pbm_record_status j ON(j.pb_rec_cd=a.op_asgn_sts)
LEFT JOIN
    pbm_record_status i ON(i.pb_rec_cd=a.ph_sts)
LEFT JOIN
    pbm_record_status k ON(k.pb_rec_cd=b.op_vt_sts)
LEFT JOIN
    pbm_depart l ON(l.pb_dep_cd=a.pb_now_cd
    AND l.pb_dep_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    pbm_depart m ON(m.PB_DEP_CD=a.PB_FRM_CD
    AND m.pb_dep_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    MKM_PACK_H n ON(n.AR_CD=a.ar_code
    AND n.PACK_CD=a.mk_pack_cd
    AND n.mk_cmp_cd=a.pb_cmp_cd)

-------end

drop view fin_op_search3;


-------------- new 12-12-2016
CREATE view fin_op_search5
    (
        pb_cmp_cd,
        fn_pay,
        fn_paid,
        fn_disc_amt,
        op_asgn_date,
        op_hn,
        op_hn_local,
        ptname,
        op_name,
        op_sname,
        DR_CMP_CD,
        dr_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_no,
        op_asgn_sts,
        op_asgn_sts_pb_rec_des,
        ph_sts_pb_rec_des,
        fn_pay_des,
        dr_name,
        op_ph_date,
        ph_sts,
        lb_sts,
        xr_sts,
        df_sts,
        ad_sts,
        phy_sts,
        kny_sts,
        den_sts,
        othr_sts,
        or_sts,
        fn_pay_cd,
        op_vt_sts,
        op_vt_sts_des,
        op_vt_fn_sts,
        op_asgn_fn_sts,
        ip_an,
        op_memo,
        pb_now_cd,
        pb_dep_des,
        pb_now_type,
        pb_now_comname,
        pb_now_stamp,
        pb_frm_cd,
        pb_frm_stamp,
        PB_FRM_DES,
        PACK_NAME,
        AR_CODE
    ) AS
SELECT
    a.pb_cmp_cd,
    round
    (
        (
        SELECT
            (
            CASE
                WHEN (sum(fn_amt-fn_disc_amt+fn_servchr_amt) is null)
                THEN 0.00
                ELSE sum(fn_amt-fn_disc_amt+fn_servchr_amt)
            END
            )
        FROM fnt_op_keep
        WHERE pb_cmp_cd=a.pb_cmp_cd
            AND op_vt_no=a.op_vt_no
            AND op_vt_date=a.op_vt_date
            AND op_asgn_no=a.op_asgn_no
            AND op_asgn_date=a.op_asgn_date
            AND op_hn=a.op_hn
            AND fn_paid_sts<>'CANCEL'
        )
        , 0
    )AS fn_pay,
    (
    SELECT
        (
        CASE
            WHEN (sum(FNT_RECEPT_DETAIL.fn_paid_amt) is null)
            THEN 0.00
            ELSE sum(FNT_RECEPT_DETAIL.fn_paid_amt)
        END
        )
    FROM fnt_recept_head
    LEFT JOIN
        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.pb_cmp_cd=fnt_recept_head.pb_cmp_cd
        AND FNT_RECEPT_DETAIL.fn_doc_type=fnt_recept_head.fn_doc_type
        AND FNT_RECEPT_DETAIL.fn_doc_no=fnt_recept_head.fn_doc_no
        AND fnt_recept_head.fn_pay_sts<>'CANCEL')
    WHERE fnt_recept_head.PB_CMP_CD=a.PB_CMP_CD
        AND fnt_recept_head.OP_VT_DATE=a.op_vt_date
        AND fnt_recept_head.OP_VT_no=a.op_vt_no
        AND fnt_recept_head.OP_asgn_DATE=a.op_asgn_date
        AND fnt_recept_head.OP_asgn_no=a.op_asgn_no
        AND fnt_recept_head.op_hn=a.op_hn
        AND fnt_recept_head.FN_DOC_TYPE in ('001', '002', '003')
    ) AS fn_paid,
    (
    SELECT
        (
        CASE
            WHEN (sum(FNT_RECEPT_DETAIL.fn_disc_amt) is null)
            THEN 0.00
            ELSE sum(FNT_RECEPT_DETAIL.fn_disc_amt)
        END
        )
    FROM fnt_recept_head
    LEFT JOIN
        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.pb_cmp_cd=fnt_recept_head.pb_cmp_cd
        AND FNT_RECEPT_DETAIL.fn_doc_type=fnt_recept_head.fn_doc_type
        AND FNT_RECEPT_DETAIL.fn_doc_no=fnt_recept_head.fn_doc_no
        AND fnt_recept_head.fn_pay_sts<>'CANCEL')
    WHERE fnt_recept_head.PB_CMP_CD=a.PB_CMP_CD
        AND fnt_recept_head.OP_VT_DATE=a.op_vt_date
        AND fnt_recept_head.OP_VT_no=a.op_vt_no
        AND fnt_recept_head.OP_asgn_DATE=a.op_asgn_date
        AND fnt_recept_head.OP_asgn_no=a.op_asgn_no
        AND fnt_recept_head.op_hn=a.op_hn
        AND fnt_recept_head.FN_DOC_TYPE in ('001', '002', '003')
    ) AS fn_disc_amt,
    a.op_asgn_date,
    a.op_hn,
    f.op_hn_local,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS ptname,
    c.op_name,
    c.op_sname,
    a.DR_CMP_CD,
    a.dr_cd,
    a.op_vt_date,
    b.op_vt_no,
    a.op_asgn_no,
    a.op_asgn_sts,
    j.pb_rec_des AS op_asgn_sts_pb_rec_des,
    j.pb_rec_des AS ph_sts_pb_rec_des,
    e.fn_pay_des,
    (h.pb_pfx_des||' '||h.em_name||' '||h.em_sname) AS dr_name,
    a.op_ph_date,
    a.ph_sts,
    a.lb_sts,
    a.xr_sts,
    a.df_sts,
    a.ad_sts,
    a.phy_sts,
    a.kny_sts,
    a.den_sts,
    a.othr_sts,
    a.or_sts,
    a.fn_pay_cd,
    b.op_vt_sts,
    k.pb_rec_des AS op_vt_sts_des,
    b.op_vt_fn_sts,
    a.op_asgn_fn_sts,
    g.ip_an,
    f.op_memo,
    a.pb_now_cd,
    l.pb_dep_des,
    a.pb_now_type,
    a.pb_now_comname,
    a.pb_now_stamp,
    a.PB_FRM_CD,
    a.pb_frm_stamp,
    m.pb_dep_des AS PB_FRM_DES,
    n.PACK_NAME,
    a.AR_CODE
FROM opt_assign a
LEFT JOIN
    opt_visit b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.OP_VT_NO=b.OP_VT_NO
    AND a.OP_VT_DATE=b.OP_VT_DATE)
LEFT JOIN
    ipt_visit g ON(g.ip_cmp_cd=a.pb_cmp_cd
    AND g.op_hn=a.op_hn
    AND g.op_vt_no=a.op_vt_no
    AND g.op_vt_date=a.op_vt_date)
LEFT JOIN
    opm_pt_local f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(a.PB_CMP_CD=b.PB_CMP_CD
    AND a.op_hn=c.op_hn)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    emm_employee h ON(h.em_cmp_cd=a.pb_cmp_cd
    AND h.em_cd=a.dr_cd
    AND h.em_cmp_cd=a.pb_cmp_cd
    AND h.em_type='D')
LEFT JOIN
    pbm_record_status j ON(j.pb_rec_cd=a.op_asgn_sts)
LEFT JOIN
    pbm_record_status i ON(i.pb_rec_cd=a.ph_sts)
LEFT JOIN
    pbm_record_status k ON(k.pb_rec_cd=b.op_vt_sts)
LEFT JOIN
    pbm_depart l ON(l.pb_dep_cd=a.pb_now_cd
    AND l.pb_dep_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    pbm_depart m ON(m.PB_DEP_CD=a.PB_FRM_CD
    AND m.pb_dep_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    MKM_PACK_H n ON(n.AR_CD=a.ar_code
    AND n.PACK_CD=a.mk_pack_cd
    AND n.mk_cmp_cd=a.pb_cmp_cd)
    
---- end new 2016-12-12


select * from opm_pt;


---- end new 2016-12-12
drop view v_lending_products;

create view v_lending_products
as
select a.FN_DOC_NO, a.OP_HN, c.op_hn_local, a.FN_DOC_DATE, a.pb_cmp_cd,
       (b.PB_PFX_DES||' '||b.OP_NAME||'  '||b.OP_SNAME) as ptname,
       (case when a.fn_sts='T' then '¤×¹à§Ô¹ÁÑ´¨Ó' else 'ãºÃÑºà§Ô¹ÁÑ´¨Ó' end) as fn_sts,
       (f.PB_PFX_DES||' '||f.EM_NAME||'  '||f.EM_SNAME) as pb_user_name,
       a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date, b.op_id_no,
       g.fn_pay_des, F_DRDES(a.DR_CMP_CD, a.DR_CD) as dr_des, h.name1 as ar_name, h.billaddress
       from FNT_DEPOSIT_H a
       left join opm_pt b on(a.op_hn=b.op_hn)
       left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.pb_cmp_cd)
       left join scm_user_detail d on(d.pb_user=a.pb_user_create and
       d.pb_cmp_cd=a.pb_cmp_cd and d.em_cmp_cd=a.pb_cmp_cd)
       left join EMM_EMPLOYEE f on (f.EM_CD=d.em_cd and f.EM_CMP_CD=d.em_cmp_cd)
       left join FNM_PAY g on (g.fn_pay_cd=a.fn_pay_cd)
       left join BCAR h on (h.code=a.ar_code)
       
       where a.FN_DOC_NO='2015000184' and a.pb_cmp_cd='1'


--select a.*, '( ?????????????? )' as SUM_AMT_STR  from v_lending_products a where a.FN_DOC_NO='2016000001' and a.pb_cmp_cd='1'

select * from syscat.views where viewname like 'FIN_IP%'


CREATE view fin_ip_search_rpt_TEST
    (
        ip_cmp_cd,
        ip_an,
        op_hn,
        op_hn_local,
        op_vt_no,
        op_vt_date,
        OP_ASGN_DATE,
        OP_ASGN_NO,
        ptname,
        op_name,
        op_sname,
        fn_pay_cd,
        show_sts,
        fn_pay_des,
        fn_pay,
        fn_disc_amt,
        fn_paid_amt,
        fn_deposit_amt,
        fn_paid_deposit,
        ip_dischr_sts_cd,
        dischr_sts,
        dr_name,
        ip_adm_to_rm,
        ip_adm_datetime,
        ip_att_dr1,
        ip_adn_to_ward_des,
        IP_DISCHR_DATE,
        IP_DISCHR_DATE_CHAR
    ) AS
SELECT
    a.ip_cmp_cd,
    a.ip_an,
    a.op_hn,
    f.op_hn_local,
    a.op_vt_no,
    a.op_vt_date,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS ptname,
    c.op_name,
    c.op_sname,
    a.fn_pay_cd,
    a.show_sts,
    e.fn_pay_des,
    round( (
    CASE
        WHEN sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt) is null
        THEN 0
        ELSE sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt)
    END
    ), 0) AS fn_pay,
    (select (CASE
            WHEN (SUM(FNT_RECEPT_DETAIL_IPD.FN_DISC_AMT) IS NULL)
            THEN 0.00
            ELSE SUM(FNT_RECEPT_DETAIL_IPD.FN_DISC_AMT)
            END)
        from FNT_RECEPT_DETAIL_IPD where
        (FNT_RECEPT_DETAIL_IPD.PB_CMP_CD=a.IP_CMP_CD
        and FNT_RECEPT_DETAIL_IPD.IP_AN=a.ip_an
        and FNT_RECEPT_DETAIL_IPD.FN_STS<>'CANCEL'
        AND FNT_RECEPT_DETAIL_IPD.FN_DOC_TYPE<>'006')
    ) AS fn_disc_amt,
    --(
    --SELECT
--        (
--        CASE
--            WHEN (SUM(FNT_RECEPT_DETAIL.FN_DISC_AMT) IS NULL)
--            THEN 0.00
--            ELSE SUM(FNT_RECEPT_DETAIL.FN_DISC_AMT)
--        END
--        )
--    FROM FNT_RECEPT_HEAD
--    LEFT JOIN
--        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.PB_CMP_CD=FNT_RECEPT_HEAD.PB_CMP_CD
--        AND FNT_RECEPT_DETAIL.FN_DOC_TYPE=FNT_RECEPT_HEAD.FN_DOC_TYPE
--        AND FNT_RECEPT_DETAIL.FN_DOC_NO=FNT_RECEPT_HEAD.FN_DOC_NO
--        AND FNT_RECEPT_HEAD.FN_PAY_STS<>'CANCEL' )
--    WHERE FNT_RECEPT_HEAD.PB_CMP_CD=G.PB_CMP_CD
--        AND FNT_RECEPT_HEAD.IP_AN=G.IP_AN
--        AND FNT_RECEPT_HEAD.FN_DOC_TYPE<>'006'
--    ) AS FN_DISC_AMT,
    --(
--    SELECT
--        (
--        CASE
--            WHEN (SUM(FNT_RECEPT_DETAIL.FN_PAID_AMT) IS NULL)
--            THEN 0.00
--            ELSE SUM(FNT_RECEPT_DETAIL.FN_PAID_AMT)
--        END
--        )
--    FROM FNT_RECEPT_HEAD
--    LEFT JOIN
--        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.PB_CMP_CD=FNT_RECEPT_HEAD.PB_CMP_CD
--        AND FNT_RECEPT_DETAIL.FN_DOC_TYPE=FNT_RECEPT_HEAD.FN_DOC_TYPE
--        AND FNT_RECEPT_DETAIL.FN_DOC_NO=FNT_RECEPT_HEAD.FN_DOC_NO
--        AND FNT_RECEPT_DETAIL.FN_DOC_DATE=FNT_RECEPT_HEAD.FN_DOC_DATE
--        AND FNT_RECEPT_HEAD.FN_PAY_STS<>'CANCEL')
--    WHERE FNT_RECEPT_HEAD.PB_CMP_CD=G.PB_CMP_CD
--        AND FNT_RECEPT_HEAD.IP_AN=G.IP_AN
--        AND FNT_RECEPT_HEAD.FN_DOC_TYPE<>'006'
--    ) AS FN_PAID_AMT,
    (select (CASE
            WHEN (SUM(FNT_RECEPT_DETAIL_IPD.FN_PAY) IS NULL)
            THEN 0.00
            ELSE SUM(FNT_RECEPT_DETAIL_IPD.FN_PAY)
            END)
        from FNT_RECEPT_DETAIL_IPD where
        (FNT_RECEPT_DETAIL_IPD.PB_CMP_CD=a.IP_CMP_CD
        and FNT_RECEPT_DETAIL_IPD.IP_AN=a.ip_an
        and FNT_RECEPT_DETAIL_IPD.FN_STS<>'CANCEL'
        AND FNT_RECEPT_DETAIL_IPD.FN_DOC_TYPE<>'006')
    ) AS FN_PAID_AMT,
    (
    SELECT
        (
        CASE
            WHEN sum(fn_deposit_amt) is null
            THEN 0
            ELSE sum(fn_deposit_amt)
        END
        )
    FROM fnt_detail_deposit
    WHERE fn_deposit_no=z.fn_deposit_no
        AND pb_cmp_cd=a.ip_cmp_cd
    ) AS fn_deposit_amt,
    (
    SELECT
        (
        CASE
            WHEN sum(fn_deposit_amt) is null
            THEN 0
            ELSE sum(fn_deposit_amt)
        END
        )
    FROM fnt_pay_deposit
    WHERE fn_deposit_no=z.fn_deposit_no
        AND pb_cmp_cd=a.ip_cmp_cd
        AND fn_deposit_sts=''
    ) AS fn_paid_deposit,
    a.ip_dischr_sts_cd,
    (
    CASE a.ip_dischr_sts_cd
        WHEN ''
        THEN '¤¹ã¢é¹Í¹'
        ELSE 'Discharge'
    END
    ) AS dischr_sts,
    (v.pb_pfx_des||' '||v.em_name||'  '||v.em_sname) AS dr_name,
    a.ip_adm_to_rm,
    (char(a.ip_adm_date, local)||'  '||char(a.ip_adm_time, local)) AS ip_adm_datetime,
    a.ip_att_dr1, --a.IP_CMP_CD,
    l.ip_ward_des,
    a.IP_DISCHR_DATE,
    char(a.IP_DISCHR_DATE, local) AS IP_DISCHR_DATE_CHAR -- a.IP_DISCHR_DATE
FROM ipt_visit a
LEFT JOIN
    fnt_ip_keep g ON(g.pb_cmp_cd=a.ip_cmp_cd
    AND g.ip_an=a.ip_an)
LEFT JOIN
    fnt_head_deposit z ON(z.op_hn=a.op_hn
    AND z.ip_an=a.ip_an
    AND a.IP_CMP_CD=z.pb_cmp_cd
    AND z.fn_deposit_sts='')
INNER JOIN
    opm_pt_local f ON (f.pb_cmp_cd=a.ip_cmp_cd
    AND f.op_hn=a.op_hn)
INNER JOIN
    opm_pt c ON(a.op_hn=c.op_hn)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    emm_employee v ON(v.em_cmp_cd=a.ip_att_dr1_cmp_cd
    AND v.em_cd=a.ip_att_dr1 )
LEFT JOIN
    ipm_ward l ON (l.pb_cmp_cd=a.IP_CMP_CD
    AND l.ip_ward_cd=a.IP_ADM_TO_WARD)
--where a.IP_AN='2014000023' and a.IP_CMP_CD='2'
GROUP BY a.ip_cmp_cd,
    a.ip_an,
    a.op_hn,
    f.op_hn_local,
    a.op_vt_no,
    a.op_vt_date,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    c.pb_pfx_des,
    c.op_name,
    c.op_sname,
    g.pb_cmp_cd,
    g.ip_an,
    a.fn_pay_cd,
    a.show_sts,
    e.fn_pay_des,
    a.ip_dischr_sts_cd,
    z.fn_deposit_no,
    v.pb_pfx_des,
    v.em_name,
    v.em_sname,
    a.ip_adm_to_rm,
    a.ip_adm_date,
    a.ip_adm_time,
    a.ip_att_dr1,
    a.IP_CMP_CD,
    l.ip_ward_des,
    a.IP_DISCHR_DATE



select * from fnt_detail_deposit;

select * from fnt_head_deposit where fn_deposit_no='2016000001';


select * from syscat.functions where funcschema='DB2ADMIN'

select * from syscat.functions where funcschema='DB2ADMIN'

select * from ipt_visit

select * from PBM_CMP

select * from bcar where code='450007';

select * from syscat.functions where funcschema='DB2ADMIN'

drop view v_visit_deposit_h;

create view v_visit_deposit_h
as
select a.IP_CMP_CD, PTNAME(a.OP_HN) as ptname, c.op_hn_local, a.ip_an, GETPAYDES(a.FN_PAY_CD) as fn_pay_des,
GetARDes(a.AR_CODE) as ar_des, a.IP_ADM_DATE, a.IP_ADM_TIME, pb_cmp_des, GETUSERDR(a.IP_ATT_DR1_CMP_CD, a.IP_ATT_DR1) as DR_DES
from ipt_visit a
left join opm_pt b on(b.op_hn=a.op_hn)
left join OPM_PT_LOCAL c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.ip_cmp_cd)
left join PBM_CMP d on (d.pb_cmp_cd=a.ip_cmp_cd)



create view v_detail_deposit
as
select FN_DEPOSIT_DT,
FN_DEPOSIT_NO,
OP_HN,
FN_DEPOSIT_AMT,
FN_DEPSIT_STS,
OP_DOC_NO,
OP_DOC_TYPE,
PB_USER_CREATE,
PB_NOW,
PB_CMP_CD,
IP_AN,
STS,
GETUSER(PB_CMP_CD, PB_USER_CREATE) as user_name
 from  fnt_detail_deposit

where a.ip_cmp_cd='1' and a.IP_AN='2015000100'


--       fn_deposit_dt;
select * from fnt_detail_deposit where  --where

fin_deposit

select a.*, '( ????????????????????? )' as SUM_DEPOSIT_AMT from v_visit_deposit_h a where a.ip_an='2015004429' and a.IP_CMP_CD='1'


select * from fnt_detail_deposit where fn_deposit_dt='2015-04-10 15:27:35' --and ip_an='2015004429' and pb_cmp_cd='1'


select * from fnt_detail_deposit where ip_an='2015004429' and pb_cmp_cd='1'

select a.*, '( ????????????????????? )' as SUM_DEPOSIT_AMT from v_visit_deposit_h a where a.ip_an='2015004429' and a.ip_cmp_cd='1'

select * from fnt_detail_deposit where date(fn_deposit_dt)=date('2015-10-04 15:27:35') and time(fn_deposit_dt)=time('2015-10-04 15:27:35') and ip_an='2015004429' and pb_cmp_cd='1'

select a.*, '( á»´ËÁ×è¹á»´¾Ñ¹ºÒ·¶éÇ¹ )' as SUM_DEPOSIT_AMT from v_visit_deposit_h a where a.ip_an='2015004429' and a.ip_cmp_cd='1'


select * from fnt_detail_deposit where date(fn_deposit_dt)=date('2015-10-04 15:27:35') and time(fn_deposit_dt)= time('2015-10-04 15:27:35') and ip_an='2015004429' and pb_cmp_cd='1'




select * from v_detail_deposit where date(fn_deposit_dt)=date('2015-10-04 15:31:55') and time(fn_deposit_dt)=time('2015-10-04 15:31:55') and ip_an='2015004429' and pb_cmp_cd='1'


select a.*, '( ????????????????????? )' as SUM_DEPOSIT_AMT from v_visit_deposit_h a where a.ip_an='2015004429' and a.ip_cmp_cd='1'

select * from   fin_op_search6



--- CHA
select * from syscat.views where viewname='V_CHACHT_F13_NEW_1_L1';

create view V_CHACHT_F13_NEW_1_L1(pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_vt_no)
as
select pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        op_vt_no
        from V_CHACHT_F13_NEW_L1
        group by pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        op_id_no,
        op_vt_no

--- end CHA



--- CHT
select * from syscat.views where viewname='V_CHACHT_F13_NEW_L1';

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
    AND x.op_vt_no=a.op_vt_no)
    --AND x.op_asgn_date=a.op_asgn_date
    --AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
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


--- CHAD
select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_1_L1';


create view V_CHAD_F13_NEW_1_1_1_L1
as
select * from V_CHAD_F13_NEW_1_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')


select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_L1';

--------------------------------------

select * from syscat.views where viewname='V_CHACHT_F13_NEW_1_L1';

select * from syscat.views where viewname='V_CHACHT_F13_NEW_L1';

select * from syscat.views where viewname='V_DRUG_F13_NEW_L1';

select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_1_L1';

select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_L1'

-- CHAD

create view V_CHAD_F13_NEW_1_1_1_L1
as
select * from V_CHAD_F13_NEW_1_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')

-- SUB CHAD
drop view V_CHAD_F13_NEW_1_1_L1;

CREATE view V_CHAD_F13_NEW_1_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        --fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    distinct
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    --case (g.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    --a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    --when '111204' then 'A0064'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    when '111401' then 'OPD401'
    --when '111407' then 'OPD407'
          --when '120102' then '120101'
      --when '111209' then '120101'
      --when '120103' then '120101'
      --when '120136' then '120101'
    else f.pb_req_cd end AS itemcode--,
    --d.fn_cd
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and not g.fn_cd in ('111402', '111407')
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0



-- CHA

create view V_CHACHT_F13_NEW_1_L1(pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_vt_no)
as
select pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        op_vt_no
        from V_CHACHT_F13_NEW_L1
        group by pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        op_id_no,
        op_vt_no

--- CHA SUB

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
    AND x.op_vt_no=a.op_vt_no)
    --AND x.op_asgn_date=a.op_asgn_date
    --AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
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
    

-GRU

CREATE view V_DRUG_F13_NEW_L1
    (
        pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        OP_VT_NO,
        --op_asgn_date,
        fn_changeitem_cd,
        PH_PRI,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        PH_DRUG_CD,
        PH_PAY_QNTY,
        clinic,
        ph_tradname,
        ph_unit_des,
        PH_DRUG_OPPP,
        TMTCODE
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    g.fn_changeitem_cd, --sum(round(f.fn_amt, 0)) AS PH_PRI,
    sum(f.fn_amt) AS PH_PRI,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd AS PH_DRUG_CD,
    sum(f.pb_req_qty) AS PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE as TMTCODE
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
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd, --f.pb_req_qty,
    x.PB_DEP_CD,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE


--- new  2016-12-21 CHA SUB

drop view V_CHACHT_F13_NEW_L1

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

    
-------------- Code

select * from V_CHACHT_F13_NEW_L1 where pb_cmp_cd='1' and op_hn_local='2002011589' and op_vt_date='2016-11-01' and op_vt_no=12

select * from V_CHACHT_F13_NEW_L1 where pb_cmp_cd='1' and op_hn_local='2009016626' and op_vt_date='2016-11-01' and op_vt_no=44

select * from V_CHACHT_F13_NEW_L1 where pb_cmp_cd='1' and op_hn_local='2016034710' and op_vt_date='2016-11-01' and op_vt_no=341




SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    --f.fn_amt,
    --f.fn_amt,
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
    AND a.FN_DOC_Type=b.FN_DOC_Type and b.fn_sts<>'CANCEL')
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
WHERE a.pb_cmp_cd='1' and a.op_hn='2009031036' and a.op_asgn_date='2016-11-01' and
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

    
select * from fnm_code

select * from FNM_PAY
    
2009016626 2009031036
    
select * from V_CHACHT_F13_NEW_L1 where pb_cmp_cd='1' and op_hn_local='2009016626' and op_vt_date='2016-11-01' --and op_vt_no=44
    
select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2002011589' and op_vt_date='2016-11-01'

select * from FNT_RECEPT_Detail where pb_cmp_cd='1' and fn_doc_no='2016221204' and fn_doc_type='003';

select * from FNT_RECEPT_DETAIL_opd where pb_cmp_cd='1' and op_hn='2002011589' and op_vt_date='2016-11-01' and op_vt_no=12 and fn_doc_type='003'

select * from FNT_RECEPT_DETAIL_opd where pb_cmp_cd='1'
    

select * from fnt_op_keep where recno=36092318;
select * from fnt_op_keep where recno=36090711;
select * from fnt_op_keep where recno=36090712;
select * from fnt_op_keep where recno=36110247;


SELECT
    B.*
    --a.pb_cmp_cd,
    --s.op_hn_local,
    --a.OP_VT_DATE,
    --a.OP_VT_NO,
    --a.op_asgn_date,
    --case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    --sum(f.fn_amt) AS FN_PAID_AMT,
    --h.op_id_no,
    --a.op_asgn_no,
    --a.fn_pay_cd
    --x.dr_cd--,
    --a.FN_DOC_TYPE,
    --c.pb_cmp_sts
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_Type=b.FN_DOC_Type)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
where a.pb_cmp_cd='1' and a.op_hn='2002011589' and a.op_vt_date='2016-11-01' and a.op_vt_no=12 and a.FN_DOC_TYPE='003'

select * from V_DRUG_F13_NEW_L1 where pb_cmp_cd='1' and op_hn_local='2016034710' and op_vt_date='2016-11-01' and op_vt_no=341


select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_L1';


drop view V_CHAD_F13_NEW_1_1_L1;

CREATE view V_CHAD_F13_NEW_1_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        --fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    distinct
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    --case (g.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    --a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    --when '111204' then 'A0064'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    when '111401' then 'OPD401'
    when '111203' then '55020'
    when '120101' then 'OPD200'
    --when '111407' then 'OPD407'
          --when '120102' then '120101'
      --when '111209' then '120101'
      --when '120103' then '120101'
      --when '120136' then '120101'
    else f.pb_req_cd end AS itemcode--,
    --d.fn_cd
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and not g.fn_cd in ('111402', '111407')
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0

select (pb_pfx_des||' '||op_name||'  '||op_sname) as pt_name, op_birth  from opm_pt

select (pb_pfx_des||' '||op_name||'  '||op_sname) as pt_name, op_birth from opm_pt FETCH FIRST 200 ROWS ONLY;


select * from syscat.views where viewname='V_DRUG_NEW';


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
        price,
        TMTCODE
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
    sum(f.fn_amt)/sum(f.pb_req_qty) AS price,
    q.PH_PTUCODE as TMTCODE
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
    q.PH_drug_oppp,
    q.PH_PTUCODE


select * from syscat.views where  viewname='V_DRUG_F13_NEW_L1'

CREATE view V_DRUG_F13_NEW_L1
    (
        pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        OP_VT_NO,
        --op_asgn_date,
        fn_changeitem_cd,
        PH_PRI,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        PH_DRUG_CD,
        PH_PAY_QNTY,
        clinic,
        ph_tradname,
        ph_unit_des,
        PH_DRUG_OPPP,
        TMTCODE
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    g.fn_changeitem_cd, --sum(round(f.fn_amt, 0)) AS PH_PRI,
    sum(f.fn_amt) AS PH_PRI,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd AS PH_DRUG_CD,
    sum(f.pb_req_qty) AS PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE as TMTCODE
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
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd, --f.pb_req_qty,
    x.PB_DEP_CD,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE


------  HN »¡µÔ
----------------------------------------------------------------------------------------------------------------
------------- CHT New
----------------------------------------------------------------------------------------------------------------

select * from syscat.views where viewname='V_CHACHT_F13_NEW_L1';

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


----------------------------------------------------------------------------------------------------------------
------------- CHA New
----------------------------------------------------------------------------------------------------------------

select * from syscat.views where viewname='V_CHACHT_F13_NEW_1_L1';

create view V_CHACHT_F13_NEW_1_L1(pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_vt_no)
as
select pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        op_vt_no
        from V_CHACHT_F13_NEW_L1
        group by pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        op_id_no,
        op_vt_no


----------------------------------------------------------------------------------------------------------------
------------- CHAD New
----------------------------------------------------------------------------------------------------------------
select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_1_L1';

create view V_CHAD_F13_NEW_1_1_1_L1
as
select * from V_CHAD_F13_NEW_1_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')


select * from syscat.views where viewname='V_CHAD_F13_NEW_1_1_L1';

CREATE view V_CHAD_F13_NEW_1_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    distinct
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    when '111401' then 'OPD401'
    when '111203' then '55020'
    when '120101' then 'OPD200'
    --when '111407' then 'OPD407'
          --when '120102' then '120101'
      --when '111209' then '120101'
      --when '120103' then '120101'
      --when '120136' then '120101'
    else f.pb_req_cd end AS itemcode--,
    --d.fn_cd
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and not g.fn_cd in ('111402', '111407')
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0


------  HN ¾Ô¡ÒÃ
----------------------------------------------------------------------------------------------------------------
------------- CHT New
----------------------------------------------------------------------------------------------------------------

select * from syscat.views where viewname='V_CHACHT_F13_NEW_2_L1';

drop view V_CHACHT_F13_NEW_2_L1;

CREATE view V_CHACHT_F13_NEW_2_L1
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='002'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND a.FN_PAY_CD='¾¡'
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

----------------------------------------------------------------------------------------------------------------
------------- CHA New
----------------------------------------------------------------------------------------------------------------

select * from syscat.views where viewname='V_CHACHT_F13_NEW_2_1_L1';

create view V_CHACHT_F13_NEW_2_1_L1(pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        OP_VT_NO)
as
select pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        OP_VT_NO
        from V_CHACHT_F13_NEW_2_L1
        group by pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        fn_changeitem_cd,
        op_id_no,
        OP_VT_NO


select * from syscat.views where viewname='V_CHACHT_F13_NEW_2_L1';

CREATE view V_CHACHT_F13_NEW_2_L1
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='002'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND a.FN_PAY_CD='¾¡'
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

----------------------------------------------------------------------------------------------------------------
------------- CHAD New
----------------------------------------------------------------------------------------------------------------
select * from syscat.views where viewname='V_CHAD_F13_NEW_1_2_1_L1';

drop view V_CHAD_F13_NEW_1_2_1_L1;

create view V_CHAD_F13_NEW_1_2_1_L1
as
select * from V_CHAD_F13_NEW_1_2_L1 where fn_changeitem_cd in --('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')
('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')


select * from syscat.views where viewname='V_CHAD_F13_NEW_1_2_L1';

drop view V_CHAD_F13_NEW_1_2_L1;

CREATE view V_CHAD_F13_NEW_1_2_L1
    (
        pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    distinct
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    when '111401' then 'OPD401'
    when '111203' then '55020'
    when '120101' then 'OPD200'
    else f.pb_req_cd end AS itemcode--,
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
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and a.FN_PAY_CD='¾¡'
    and not g.fn_cd in ('111402', '111407')
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0


select * from opt_

--------------------------------------------


select * from syscat.views where viewname='V_DRUG_NEW';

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
        price,
        TMTCODE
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
    sum(f.fn_amt)/sum(f.pb_req_qty) AS price,
    q.PH_PTUCODE as TMTCODE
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
    q.PH_drug_oppp,
    q.PH_PTUCODE


select * from V_DRUG_NEW where pb_cmp_cd='1 ' and op_hn_local='2008008808' and op_asgn_date='2016-12-08';

select * from syscat.views where viewname='V_DRUG_F13_NEW_L1';

CREATE view V_DRUG_F13_NEW_L1
    (
        pb_cmp_cd,
        op_hn_local,
        OP_VT_DATE,
        OP_VT_NO,
        --op_asgn_date,
        fn_changeitem_cd,
        PH_PRI,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        PH_DRUG_CD,
        PH_PAY_QNTY,
        clinic,
        ph_tradname,
        ph_unit_des,
        PH_DRUG_OPPP,
        TMTCODE
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    g.fn_changeitem_cd, --sum(round(f.fn_amt, 0)) AS PH_PRI,
    sum(f.fn_amt) AS PH_PRI,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd AS PH_DRUG_CD,
    sum(f.pb_req_qty) AS PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE as TMTCODE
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
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd, --f.pb_req_qty,
    x.PB_DEP_CD,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE


--select * from  V_DRUG_F13_NEW_L1

select * from V_DRUG_F13_NEW_L1 where pb_cmp_cd='1 ' and op_hn_local='2008008808' and op_vt_date='2016-12-08';

select * from V_OTHER_CHADETAIL1 where pb_cmp_cd='1 ' and op_hn_local='2008008808' and op_vt_date='2016-12-08';

select * from prt_reg_card where pb_cmp_cd='1 ' and pt_op_hn='2008008808'; --and op_vt_date='2016-12-08';


create view v_patient_health_me
as
select b.pb_cmp_cd, a.op_hn, b.op_hn_local,  (a.pb_pfx_des||' '||a.op_name||'  '||a.op_sname) as ptname
from opm_pt a
left join opm_pt_local b on(b.op_hn=a.op_hn)
where b.op_hn_local='2008025504'

select * from opm_pt

select * from opt_visit

drop view v_patient_health_me;

create view v_patient_health_me
as
select a.pb_cmp_cd, a.OP_VT_NO, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE, a.op_hn, b.op_hn_local, (d.pb_pfx_des||' '||d.op_name||'  '||d.op_sname) as ptname,
d.op_id_no, b.op_bld_up, b.op_bld_dn, b.op_weight, b.op_hight, d.op_tel
from opt_assign a
left join opt_visit b on (a.PB_CMP_CD=b.pb_cmp_cd and a.OP_HN=b.op_hn and a.OP_VT_DATE=b.op_vt_date and a.OP_VT_NO=b.op_vt_no)
left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
left join opm_pt d on(a.op_hn=d.op_hn)


select * from prt_reg_opd where pb_cmp_cd='1' and pt_op_hn='2004028635'

select * from syscat.views where viewname='PRT_REG_OPD'

select * from v_pat_health_me where op_hn='2004028635'

drop view v_pat_health_me;

select * from opm_pt where op_hn='2004028635'

CREATE view v_pat_health_me
    (
        op_hn,
        op_tel,
        op_addr,
        pb_dist_des,
        pb_ampr_des,
        pb_prov_des,
        pb_post_cd,
        PB_STREET_DES
    ) AS
SELECT
    a.op_hn,
    a.op_tel,
    a.op_addr,
    c.pb_dist_des,
    d.pb_ampr_des,
    g.pb_prov_des,
    a.pb_post_cd,
    a.PB_STREET_DES
FROM opm_pt a
--LEFT JOIN
--    opm_pt_local b ON(b.op_hn=a.op_hn)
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
    pbm_reli k ON(k.pb_reli_cd=a.pb_reli_cd)
LEFT JOIN
    pbm_occp l ON(l.pb_occp_cd=a.pb_occp_cd)
    
where a.op_hn='2004028635'


select * from opm_pt where op_hn='2004028635'

select op_addr, op_tel from opm_pt where op_hn='2004028635'

where a.pb_cmp_cd='1' and b.op_hn_local='2008025504'

select * from LBT_DETAIL

select * from LBT_HEAD a

select * from LBM_CODE

drop view v_lab_health_me;

create view v_lab_health_me
as

select a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.lb_req_date as req_date, c.lb_des as des
from LBT_HEAD a
left join LBT_DETAIL b on (a.PB_CMP_CD=b.pb_cmp_cd and a.lb_req_no=a.lb_req_no and a.LB_REQ_TYPE=b.LB_REQ_TYPE)
left join LBM_CODE c on (b.lb_cd=c.lb_cd and b.lb_grp=c.lb_grp)
where a.pb_cmp_cd='1' and a.op_hn='2015065759' and a.OP_VT_DATE='2017-01-10'

select * from v_lab_health_me where pb_cmp_cd='1' and op_hn='2015065759' and op_vt_date='2017-01-10' and op_vt_no=315 and op_asgn_date='2017-01-10' and op_asgn_no=380

where a.PB_CMP_CD='1' and op_hn='1997002325'

select * from XRT_DETAIL

select * from XRT_HEAD a

select * from XRM_CODE

drop view v_xr_health_me

create view v_xr_health_me
as
select a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.xr_req_date as req_date, c.xr_des as des
from XRT_HEAD a
left join XRT_DETAIL b on (a.PB_CMP_CD=b.pb_cmp_cd and a.xr_req_no=a.xr_req_no and a.XR_REQ_TYPE=b.XR_REQ_TYPE)
left join XRM_CODE c on (b.xr_cd=c.xr_cd and b.xr_grp=c.xr_grp)

where a.PB_CMP_CD='1' and a.op_hn='1997002325'

select * from PBM_CMP

select pb_cmp_cd, pb_cmp_des from PBM_CMP order by pb_cmp_id

select * from OPT_VISIT where pb_cmp_cd='1' and op_vt_date='2017-01'


select * from syscat.views where viewname='V_CHAD_F13_NEW_1_2_L1'

select * from syscat.views where viewname='V_CHAD_F13_NEW_1_2_1_L1'


CREATE view V_CHAD_F13_NEW_1_2_L1
    (
        pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    distinct
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    when '111401' then 'OPD401'
    when '111203' then '55020'
    when '120101' then 'OPD200'
    else f.pb_req_cd end AS itemcode--,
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
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and a.FN_PAY_CD='¾¡'
    and not g.fn_cd in ('111402', '111407')
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0



select * from syscat.views where viewname='V_CHAD_F13_NEW_1_2_L1';


select * from  syscat.views where viewname='V_CHAD_F13_NEW_1_1_1_L1';


select * from  syscat.views where viewname='V_CHAD_F13_NEW_1_1_L1'


create view V_CHAD_F13_NEW_1_1_1_L1
as
select * from V_CHAD_F13_NEW_1_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')


select * from fnt_ip_keep a where  a.pb_cmp_cd='2' and a.ip_an in ('2016000029') and date(pb_now) between '2017-03-06' and '2017-04-10' and pb_modu_cd='PHAR'


select * from fnt_ip_keep a where  a.pb_cmp_cd='2' and a.ip_an in ('2016000029') and pb_modu_cd='PHAR' and  fn_cd='110101' and fn_amt=64


select sum(a.fn_amt) from fnt_ip_keep a where  a.pb_cmp_cd='2' and a.ip_an in ('2016000029') and date(pb_now) between '2017-03-06' and '2017-04-10' and pb_modu_cd='PHAR'
--and fn_amt<0

369-9-9-100

select * from

select sum(a.FN_AMT) from fnt_ip_keep a where  a.pb_cmp_cd='2' and a.ip_an in ('2016000029') and date(pb_now) between '2017-03-06' and '2017-04-10' and pb_modu_cd='PHAR'
order by recno

select * from PHM_DRUG where ph_drug_cd='///T-190' and fncd_ipd='110201'

select * from FNT_IP_KEEP where pb_cmp_cd='2' and ip_an='2014000207' order by recno desc

select * from PHM_DRUG where ph_drug_cd='/ALC-01'

select * from PHM_DRUG where ph_drug_cd='///T-190' --and fncd_ipd='110201'

and a.pb_req_type ='RETIPD'




select sum(fn_pay) from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='2' and ip_an='2016000029' and fn_doc_type='001' and fn_doc_no='2017002565' and fn_pay<>0 and fn_cd='110101'

select * from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='2' and ip_an='2016000029' and fn_doc_type='001' and fn_doc_no='2017002565' and fn_pay<>0 and fn_cd='110101'


CREATE view search_ssdata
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
    timestamp(a.op_asgn_date, e.op_asgn_time) AS op_asgn_date,
    a.OP_asgn_no,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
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

--------- IPD Claim

CREATE view search_ssdata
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
    a.fn_doc_type,
    substr(c.op_hn_local, 3, 2)||'-'||substr(c.op_hn_local, 5, 6) AS op_hn_ssdata,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    a.op_vt_date,
    a.op_vt_no,
    timestamp(a.op_asgn_date, e.op_asgn_time) AS op_asgn_date,
    a.OP_asgn_no,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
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
    
    
select * from pbt_ipd_icd10h


select * from ipt_visit

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an like '2017%'
    
drop view search_ipd_claim;
    
create view search_ipd_claim
as
select a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type,
    substr(c.op_hn_local, 3, 2)||'-'||substr(c.op_hn_local, 5, 6) AS op_hn_ssdata,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    e.ip_an,
    (b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.ip_att_dr1) AS doctor,
    d.fn_pay_des,
    f.pb_nsho_id as PB_SSO_ID,
    sum(g.fn_paid_amt) AS Amount,
    h.icd10_dr_cd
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
    h.icd10_dr_cd

select * from search_ipd_claim where  pb_cmp_cd='1' and (op_id_no<>'' or not op_id_no is null)  and ip_an='2017000003' order by ip_an

select * from FNT_RECEPT_HEAD where  pb_cmp_cd='1' and ip_an='2017000003' order by ip_an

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


CREATE view CHA_expssdata_ipd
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

    
select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2017000003'  -- 2017000232   --2017000763


select * from CHA_expssdata where pb_cmp_cd='1' and fn_doc_no='2017000763' and fn_doc_type='003'
    

2017000003
    
select * from opm_pt where op_hn=''

ª¹Ð ¨Ñ¹¹·ìâ¾¸Ôì

select * from opm_pt_local where pb_cmp_cd= '1' and op_hn_local='2016028389'

select * from opm_pt where op_hn='2016072073'

update opm_pt set op_id_no='6015901258397' where op_hn='2016072073'

select * from syscat.views where viewname='CHA_IPD_EXPSSDATA'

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
    
select * from fnm_code where fn_cd='110102'

update patient set hn='12-011734' where pidpat='3102000553480' --hn='11-011734' and OCCUPATION='02' and pidpat='3102000553480'

select * from patient

ALTER TABLE patient ADD PRIMARY KEY hn

select * from OPT_VISIT