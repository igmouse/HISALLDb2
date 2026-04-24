select * from auto_finance_search where pb_cmp_cd='1' and op_vt_date= '2016-01-01'

select * from syscat.views where viewname='AUTO_FINANCE_SEARCH'

select * from syscat.views where viewname='FINANCE1'

select * from syscat.views where viewsc

drop view AUTO_FINANCE_SEARCH;

CREATE view AUTO_FINANCE_SEARCH
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        Amount,
        ptname,
        fn_pay_des,
        FN_PAY_CD,
        AR_CODE,
        AR_DES
    )AS
SELECT
    pb_cmp_cd,
    op_hn,
    op_hn_local,
    op_vt_date,
    op_vt_no,
    op_asgn_date,
    op_asgn_no,
    fn_pay AS Amount,
    ptname,
    fn_pay_des,
    FN_PAY_CD,
    AR_CODE,
    AR_DES
FROM finance1
WHERE fn_pay>0
    AND fn_paid=0

drop view finance1;

CREATE view finance1
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        fn_pay,
        fn_paid,
        ptname,
        fn_pay_des,
        FN_PAY_CD,
        AR_CODE,
        AR_DES
    )AS
SELECT
    a.pb_cmp_cd,
    a.op_hn,
    f.op_hn_local,
    a.op_vt_date,
    b.op_vt_no,
    a.op_asgn_date,
    a.op_asgn_no,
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
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS ptname,
    e.fn_pay_des,
    a.FN_PAY_CD,
    a.AR_CODE,
    j.Name1 AS AR_DES
FROM opt_assign a
LEFT JOIN
    opt_visit b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.OP_VT_NO=b.OP_VT_NO
    AND a.OP_VT_DATE=b.OP_VT_DATE)
LEFT JOIN
    opm_pt_local f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(a.op_hn=c.op_hn)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    emm_employee h ON(h.em_cmp_cd=a.pb_cmp_cd
    AND h.em_cd=a.dr_cd
    AND h.em_cmp_cd=a.pb_cmp_cd
    AND h.em_type='D')
LEFT JOIN
    bcar j ON(j.Code=a.ar_code)
WHERE a.OP_ASGN_FN_STS='' and a.OP_ASGN_STS=''


CREATE view AUTO_FINANCE_SEARCH
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        Amount,
        ptname,
        fn_pay_des,
        FN_PAY_CD,
        AR_CODE,
        AR_DES
    )AS
SELECT
    pb_cmp_cd,
    op_hn,
    op_hn_local,
    op_vt_date,
    op_vt_no,
    op_asgn_date,
    op_asgn_no,
    fn_pay AS Amount,
    ptname,
    fn_pay_des,
    FN_PAY_CD,
    AR_CODE,
    AR_DES
FROM finance1
WHERE fn_pay>0
    AND fn_paid=0
    
    
select * from syscat.views where viewname='FINANCE1'

drop view AUTO_FINANCE_SEARCH1;

drop view finance2;

CREATE view finance2
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        fn_pay,
        fn_paid,
        ptname,
        fn_pay_des,
        FN_PAY_CD,
        AR_CODE,
        AR_DES,
        doctor
    )AS
SELECT
    a.pb_cmp_cd,
    a.op_hn,
    f.op_hn_local,
    a.op_vt_date,
    b.op_vt_no,
    a.op_asgn_date,
    a.op_asgn_no,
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
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS ptname,
    e.fn_pay_des,
    a.FN_PAY_CD,
    a.AR_CODE,
    j.Name1 AS AR_DES,
    GETUSERDR(a.DR_CMP_CD, a.DR_CD) as doctor
FROM opt_assign a
LEFT JOIN
    opt_visit b ON (a.PB_CMP_CD=b.PB_CMP_CD
    AND a.OP_VT_NO=b.OP_VT_NO
    AND a.OP_VT_DATE=b.OP_VT_DATE)
LEFT JOIN
    opm_pt_local f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(a.op_hn=c.op_hn)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    emm_employee h ON(h.em_cmp_cd=a.pb_cmp_cd
    AND h.em_cd=a.dr_cd
    AND h.em_cmp_cd=a.pb_cmp_cd
    AND h.em_type='D')
LEFT JOIN
    bcar j ON(j.Code=a.ar_code)
WHERE a.OP_ASGN_FN_STS='' and a.op_asgn_sts=''

select * from syscat.functions where funcschema='DB2ADMIN'  and funcname like '%DR%';

select GETUSERDR('1', '341299') from opm_pt where op_hn='2016000001'

select * from opt_assign where pb_cmp_cd='1' and op_vt_date='2015-09-01' and op_vt_no=770

select * from opt_assign where pb_cmp_cd='1' and op_vt_date='2015-10-05' and op_vt_no=45

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_vt_date='2015-09-01' and op_vt_no=770



CREATE view AUTO_FINANCE_SEARCH1
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        Amount,
        ptname,
        fn_pay_des,
        FN_PAY_CD,
        AR_CODE,
        AR_DES,
        doctor
    )AS
SELECT
    pb_cmp_cd,
    op_hn,
    op_hn_local,
    op_vt_date,
    op_vt_no,
    op_asgn_date,
    op_asgn_no,
    fn_pay AS Amount,
    ptname,
    fn_pay_des,
    FN_PAY_CD,
    AR_CODE,
    AR_DES,
    doctor
FROM finance2
WHERE fn_pay>0
    AND fn_paid=0

CREATE view AUTO_FINANCE_SEARCH
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        Amount,
        ptname,
        fn_pay_des,
        FN_PAY_CD,
        AR_CODE,
        AR_DES
    )AS
SELECT
    pb_cmp_cd,
    op_hn,
    op_hn_local,
    op_vt_date,
    op_vt_no,
    op_asgn_date,
    op_asgn_no,
    fn_pay AS Amount,
    ptname,
    fn_pay_des,
    FN_PAY_CD,
    AR_CODE,
    AR_DES
FROM finance1
WHERE fn_pay>0
    AND fn_paid=0



select * from syscat.views where viewname='AUTO_FINANCE_SEARCH'


select * from OPT_ASSIGN where pb_cmp_cd='1' and op_vT_date='2015-09-03' and op_vt_no=610;


select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vT_date='2015-09-03' and op_vt_no=610;

SELECT
    idx_hno
FROM fnt_recept_head
WHERE pb_cmp_cd='1'
    AND op_hn='2015095612'
    AND op_vt_date='2015-10-05 00:00:00'
    AND op_vt_no=45
    AND op_asgn_date='2015-10-05 00:00:00'
    AND op_asgn_no=85
    AND fn_pay_sts<>'CANCEL'
    
    
'insert into FNT_RECEPT_HEAD (PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, AR_CD, FN_PAY_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values(''1'',''2016-06-20 00:00:00'',''2016000010'',''003'',''2015064146'',''2015-09-03 00:00:00'',610,''2015-09-03 00:00:00'',747,''PAY'',''GENERAL'',''1'',''khs'',''khs'',''khs'')'

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and op_vt_no=610 and op_vt_date='2015-09-03';

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and op_vt_no=19 and op_vt_date='2015-10-15';

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_no=428 and op_vt_date='2015-10-03';


select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW_2';