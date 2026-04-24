alter table FNT_RECEPT_HEAD add

select * from fnt_recept_head


select * from FNT_RECEPT_DETAIL_OPD

select count(*) from FNT_RECEPT_DETAIL_OPD
11147787

select count(*) from FNT_RECEPT_DETAIL_IPD
9430111


select count(*) from lbt_
7223289

select * from lbt_result

FNT_RECEPT_DETAIL_IPD


CREATE VIEW V_FIN_DEPOSITPAYOUT_DETAIL2
    (
        PB_CMP_CD,
        FN_DOC_DATE,
        FN_DOC_NO,
        FN_DOC_TYPE,
        OP_HN,
        OP_HN_LOCAL,
        IP_AN,
        PTNAME,
        OP_NAME,
        OP_SNAME,
        FN_PAY_AMT,
        AR_CD,
        FN_PAY_CD,
        ar_des,
        PAYOUT_DOC_NO,
        PB_USER_LAST,
        PB_USER_NOW,
        FN_PAY_STS
    ) AS
SELECT
    A.PB_CMP_CD,
    A.FN_DOC_DATE,
    A.FN_DOC_NO,
    A.FN_DOC_TYPE,
    A.OP_HN,
    D.OP_HN_LOCAL,
    A.IP_AN,
    (C.PB_PFX_DES||' '||C.OP_NAME||' '||C.OP_SNAME) AS PTNAME,
    C.OP_NAME,
    C.OP_SNAME, --SUM(B.FN_PAID_AMT) AS FN_PAY_AMT, (CASE WHEN SUM(F.FN_PAID_AMT) IS NULL THEN 0.00 ELSE SUM(F.FN_PAID_AMT) END) AS FN_PAID_AMT,
    (SUM(B.FN_PAID_AMT)-(
    CASE
        WHEN SUM(F.FN_PAID_AMT) IS NULL
        THEN 0.00
        ELSE SUM(F.FN_PAID_AMT)
    END
    )) AS FN_PAY_AMT,
    a.AR_CD,
    a.FN_PAY_CD,
    g.name1 as ar_des,
    a.PAYOUT_DOC_NO,
    A.PB_USER_LAST,
    A.PB_USER_NOW,
    A.FN_PAY_STS
FROM FNT_RECEPT_HEAD A
LEFT JOIN
    FNT_RECEPT_DETAIL B ON(B.PB_CMP_CD=A.PB_CMP_CD
    AND B.FN_DOC_NO=A.FN_DOC_NO
    AND B.FN_DOC_TYPE=A.FN_DOC_TYPE)
LEFT JOIN
    FNT_RECEPT_DETAIL F ON(F.PB_CMP_CD=A.PB_CMP_CD
    AND F.FN_DOC_NO=A.PAYOUT_DOC_NO
    AND F.FN_DOC_TYPE=A.FN_DOC_TYPE)
LEFT JOIN
    OPM_PT C ON(C.OP_HN=A.OP_HN)
LEFT JOIN
    OPM_PT_LOCAL D ON(D.PB_CMP_CD=A.PB_CMP_CD
    AND D.OP_HN=A.OP_HN)
left join
    bcar g on (g.code=a.ar_cd) --WHERE A.FN_DOC_TYPE='006' and a.FN_DOC_NO='2008080100' and a.PB_CMP_CD='1'
GROUP BY A.PB_CMP_CD,
    A.FN_DOC_DATE,
    A.FN_DOC_NO,
    A.FN_DOC_TYPE,
    A.OP_HN,
    D.OP_HN_LOCAL,
    A.IP_AN,
    C.PB_PFX_DES,
    C.OP_NAME,
    C.OP_SNAME,
    a.AR_CD,
    a.FN_PAY_CD,
    g.name1,
    a.PAYOUT_DOC_NO,
    A.PB_USER_LAST,
    A.FN_PAY_STS,
    A.PB_USER_NOW
    
create index fnt_recept_head_p1 on fnt_recept_head(pb_cmp_cd, fn_doc_type, PAYOUT_DOC_NO)


select * from fnt_recept_head where pb_cmp_cd='27' and fn_doc_type='009'