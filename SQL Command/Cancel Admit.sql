                                                                                                                                                                                                                                                                ยกเลิกคนไข้ใน เนื่องจากคนไข้ยกเลิก admit.
AN: 2016005687
สุริยันต์ กันหาปล้อง
วันที่ 30-6-59

select * from opt_assign where pb_cmp_cd='1' and op_hn='2016052942' and op_vt_date='2016-06-30'

select * from opt_visit where pb_cmp_cd='1' and op_hn='2016052942' and op_vt_date='2016-06-30'

update opt_assign set ad_sts='' where pb_cmp_cd='1' and op_hn='2016052942' and op_vt_date='2016-06-30'

update opt_visit set op_vt_sts='' where pb_cmp_cd='1' and op_hn='2016052942' and op_vt_date='2016-06-30'


select * from syscat.views where viewname='AUTO_FINANCE_SEARCH1'


select * from syscat.views where viewname='FINANCE2'


select * from opt_assign where pb_cmp_cd='1' and op_vt_date='2016-07-20' and op_hn='2016033271'

select * from FNT_RECEPT_HEAD  where pb_cmp_cd='1' and op_vt_date='2016-07-20' and op_hn='2016033271'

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
