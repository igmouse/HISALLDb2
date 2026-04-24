select * from BCARTRANSFORM

create table BCARTRANSFORM
(
 ROWORDER BIGINT GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
 PB_CMP_CD VARCHAR (20) not null,
 FN_CD VARCHAR (20) not null,
 FN_DOC_TYPE VARCHAR (3) not null,
 BC_CD VARCHAR (20) not null,
 CB_STS VARCHAR (1) not null,
 IO_STS VARCHAR (1) not null,
 STS VARCHAR (1) default 'Y' not null,
 BC_BOOK_CD VARCHAR (20) default '',
 PB_USER_CREATE VARCHAR (20),
 PB_USER_LAST VARCHAR (20),
 PB_USER_NOW VARCHAR (20),
 PB_NOW TIMESTAMP default CURRENT TIMESTAMP
)

create index inx_BCARTRANSFORM on BCARTRANSFORM(PB_CMP_CD, FN_CD, FN_DOC_TYPE)

drop view V_MASTER_BCARTRANSFORM

CREATE view V_MASTER_BCARTRANSFORM
    (
        ROWORDER,
        PB_CMP_CD,
        FN_CD,
        FN_DOC_TYPE,
        BC_CD,
        BC_DES,
        cb_sts,
        IO_STS,
        sts,
        BC_BOOK_CD
    ) AS
SELECT
    a.ROWORDER,
    a.PB_CMP_CD,
    a.fn_cd,
    (
    CASE
        WHEN FN_DOC_TYPE='001'
        THEN 'ใบเสร็จรับเงิน'
        WHEN FN_DOC_TYPE='002'
        THEN 'ใบแจ้งหนี้'
        ELSE 'ใบแจ้งค่าใช้จ่าย'
    END
    ) AS FN_DOC_TYPE,
    a.BC_CD,
    b.name1 AS BC_DES,
    (
    CASE
        WHEN a.cb_sts='C'
        THEN 'CREDIT'
        ELSE 'DEBIT'
    END
    ) AS cb_sts,
    (
    CASE
        WHEN a.IO_STS='I'
        THEN 'คนไข้ใน'
        ELSE 'คนไข้นอก'
    END
    ) AS IO_STS,
    sts,
    a.bc_book_cd
FROM BCARTRANSFORM a
LEFT JOIN
    BCCHARTOFACCOUNT b ON(b.code=a.BC_CD and b.pb_cmp_cd=a.pb_cmp_cd)
WHERE a.sts='Y'