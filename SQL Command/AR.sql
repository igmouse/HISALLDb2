drop table DB2ADMIN.BCARTRANSFORM;

create table DB2ADMIN.BCARTRANSFORM
(
 ROWORDER BIGINT GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
 PB_CMP_CD VARCHAR (20) not null,
 FN_CD VARCHAR (20) not null,
 FN_DOC_TYPE VARCHAR (3) not null,
 BC_CD VARCHAR (20) not null,
 CB_STS VARCHAR (1) not null,
 IO_STS VARCHAR (1) not null,
 STS VARCHAR (1) default 'T' not null,
 BC_BOOK_CD VARCHAR (20) default,
 PB_USER_CREATE VARCHAR (20) DEFAULT '',
 PB_USER_LAST VARCHAR (20) DEFAULT '',
 PB_USER_NOW VARCHAR (20) DEFAULT '',
 PB_NOW TIMESTAMP default CURRENT TIMESTAMP
);

drop table BCDepart;

create table BCDepart
(
       Id BIGINT GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_cmp_cd varchar(20) default '',
       pb_dep_cd varchar(20) default '',
       pb_dep_des varchar(255) default '',
       PB_USER_CREATE VARCHAR (20) DEFAULT '',
       PB_USER_LAST VARCHAR (20) DEFAULT '',
       PB_USER_NOW VARCHAR (20) DEFAULT '',
       PB_NOW TIMESTAMP default CURRENT TIMESTAMP
)

create unique index idx_bcdepart on BCDepart(pb_cmp_cd);

insert into BCDepart(pb_cmp_cd, pb_dep_cd, pb_dep_des)values('1', '1000', 'แผนกกล้วยน้ำไท 1');
insert into BCDepart(pb_cmp_cd, pb_dep_cd, pb_dep_des)values('2', '999', 'แผนกกล้วยน้ำไท 2');

select * from  BCDepart;

select * from  BCDepart;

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
--WHERE a.sts='Y'



create table ConnectAccount(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_cmp_cd varchar(20) default '',
       ServerName varchar(50) default '',
       DatabaseName varchar(50) default '',
       UserName varchar(50) default '',
       Password varchar(100) default '',
       pb_user_last varchar(20) default '',
       pb_user_now varchar(20) default '',
       pb_now timestamp default current timestamp
)

select * from ConnectAccount;

insert into ConnectAccount(pb_cmp_cd, ServerName, DatabaseName, UserName, Password)values('1', '192.168.200.82', 'AP_58_PRODUCTION', 'sa', 'hIs76662424');
insert into ConnectAccount(pb_cmp_cd, ServerName, DatabaseName, UserName, Password)values('2', '192.168.200.82', 'AP_58_PRODUCTION', 'sa', 'hIs76662424');

update ConnectAccount set ServerName='192.168.200.221', databasename='AP_58', password='hIs76662424' where id in (1, 2);

update ConnectAccount set ServerName='192.168.200.82', databasename='AP_58_PRODUCTION', password='hIs76662424' where id in (1, 2);


select * from BCARTransform

select * from FNM_Code


select 'insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values(''1'', ''2'', '''
||fn_cd||''', ''002'', ''101102'', ''D'', ''O'', ''Y'', ''02''); ' from  FNM_Code order by fn_cd;


select 'insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values(''1'', ''2'', '''
||fn_cd||''', ''002'', ''4002011'', ''C'', ''O'', ''Y'', ''02''); ' from  FNM_Code order by fn_cd;

select * from BCARTransform

--delete from BCARTransform


select pb_cmp_cd, pb_cmp_des from PBM_CMP order by pb_cmp_id

pb_cmp_cd, pb_cmp_des,

select * from syscat.views where viewname='V_FIN_BCAR';
select * from syscat.views where viewname='V_FIN_BCAR_PLEDGE';
select * from syscat.views where viewname='V_FIN_BCAR_EXTRA';


select * from pbm_cmp

alter table fnt_recept_head add POSTARBC_STS varchar(20) default '';

drop view V_FIN_BCAR;

CREATE view V_FIN_BCAR
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_doc_date,
        fn_doc_no,
        op_hn_local,
        op_hn,
        pt_name,
        FN_PAID,
        FN_DISC,
        FN_SEND1,
        FN_SEND2,
        FN_SEND3,
        FN_PAY_CD,
        FN_PAY_DES,
        AR_CD,
        IP_AN,
        FN_DOC_DES,
        IDX_HNO,
        PB_NOW,
        FN_PAY
    )AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_date,
    a.fn_doc_no,
    b.op_hn_local,
    a.op_hn,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS pt_name,
    (
    SELECT
        sum(FN_PAID_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_PAID,
    (
    SELECT
        sum(FN_DISC_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_DISC,
    (
    CASE
        WHEN a.POSTARBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    ) AS FN_SEND1,
    (
    CASE
        WHEN a.POSTARBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    )AS FN_SEND2,
    (
    CASE
        WHEN a.POSTARBC_STS=''
        THEN 'ยังไม่ได้ส่ง'
        ELSE 'ส่งแล้ว'
    END
    ) AS FN_SEND3,
    a.fn_pay_cd,
    e.fn_pay_des,
    a.AR_CD,
    a.IP_AN,
    d.FN_DOC_DES,
    a.IDX_HNO,
    a.PB_NOW,
    (
        (
        SELECT
            sum(FN_PAID_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
        +
        (
        SELECT
            sum(FN_DISC_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
    ) AS FN_PAY
FROM fnt_recept_head a
LEFT JOIN
    opm_pt_local b ON(b.PB_CMP_CD=a.PB_CMP_CD
    AND b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    FNM_DOCUMENT_TYPE d ON(d.FN_DOC_TYPE=a.fn_doc_type)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
WHERE a.FN_PAY_STS<>'CANCEL'

SELECT 'insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('''+
'1'', '''+fn_cd+''', '''+fn_doc_type+''', '''+bc_cd+''', '''+cb_sts+''', '''+io_sts+''', ''T'', '''+bc_book_cd+''');'
FROM BCAR


insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110101', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110102', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110103', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110104', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110105', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110106', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110107', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110201', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110202', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110203', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110204', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110300', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110301', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110302', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110303', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110400', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110401', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110402', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110403', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110501', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110502', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110503', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110504', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110505', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110600', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110601', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110602', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110603', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110604', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110605', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110606', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110607', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110608', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110700', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110701', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110702', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110703', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110704', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110705', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110706', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110707', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110708', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110709', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110800', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110801', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110802', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110900', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110901', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110902', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110903', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110904', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111000', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111001', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111100', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111200', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111201', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111202', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111203', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111204', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111205', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111206', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111207', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111208', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111209', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111210', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111211', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111212', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111300', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111400', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111401', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111402', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111403', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111404', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111405', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111406', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111407', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111408', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111409', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111410', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111411', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111412', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111413', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111414', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111415', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111416', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111500', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111501', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111502', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111503', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111504', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111505', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111506', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111507', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111508', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120101', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120102', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120103', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120104', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120105', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120106', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120107', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120108', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120109', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120110', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120111', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120112', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120113', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120135', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120136', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120200', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120201', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120301', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120302', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120303', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120304', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120305', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '160101', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '160102', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '160103', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '160104', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '160105', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170101', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170102', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170103', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170104', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170105', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170106', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170107', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170108', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170109', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170110', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170111', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170112', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170113', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170114', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170115', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170116', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170117', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170118', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170119', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170120', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170121', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170122', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170123', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170124', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170125', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170126', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170127', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170128', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170129', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170130', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170131', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170132', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170133', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170134', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170135', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '18220203', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '18260108', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '210000', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '220000', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '220201', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '220202', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '230100', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '230101', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '230200', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '230300', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '230400', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '240000', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '250000', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260000', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260001', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260002', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260003', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260004', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260005', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260006', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260007', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260008', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260009', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260010', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260011', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260012', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260013', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260014', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260015', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260016', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260017', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260018', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260019', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260020', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260021', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260022', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260023', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260024', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260025', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260026', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260027', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260028', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260029', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260030', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260031', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260032', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260033', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260034', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260035', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260036', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260037', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260038', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260039', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260040', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260041', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260042', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260043', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260044', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260045', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260046', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260047', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260048', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260049', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260050', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260051', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260052', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260053', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260054', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260055', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260056', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260057', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260058', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260101', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260102', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260103', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260104', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260105', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260106', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260107', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260108', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260109', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260110', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260111', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260112', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '290039', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '310000', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '510502', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600001', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600002', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600003', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600004', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600005', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600006', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600007', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600008', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600009', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600010', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600011', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '700001', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '700002', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '700003', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '700005', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '700006', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '80', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800001', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800002', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800003', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800004', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800005', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800006', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800007', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800008', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800009', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800010', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800011', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800012', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800013', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800014', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800015', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800016', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800017', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800018', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800019', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800020', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '81', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '82', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '83', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '84', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '85', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '86', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900001', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900002', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900003', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900004', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900005', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900006', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900007', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900008', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900009', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900010', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900011', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900012', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900013', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900014', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900015', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900016', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900017', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900018', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900019', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900020', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '91', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '92', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '93', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '94', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '95', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '96', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '97', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '98', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.1', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.2', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.3', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.4', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.5', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.6', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.7', '001', '101102', 'D', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.8', '001', '101102', 'D', 'O', 'Y', '02');



insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110101', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110102', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110103', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110104', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110105', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110106', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110107', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110201', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110202', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110203', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110204', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110300', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110301', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110302', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110303', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110400', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110401', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110402', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110403', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110501', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110502', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110503', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110504', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110505', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110600', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110601', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110602', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110603', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110604', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110605', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110606', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110607', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110608', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110700', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110701', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110702', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110703', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110704', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110705', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110706', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110707', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110708', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110709', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110800', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110801', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110802', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110900', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110901', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110902', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110903', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '110904', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111000', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111001', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111100', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111200', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111201', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111202', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111203', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111204', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111205', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111206', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111207', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111208', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111209', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111210', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111211', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111212', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111300', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111400', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111401', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111402', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111403', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111404', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111405', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111406', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111407', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111408', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111409', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111410', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111411', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111412', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111413', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111414', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111415', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111416', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111500', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111501', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111502', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111503', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111504', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111505', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111506', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111507', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '111508', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120101', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120102', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120103', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120104', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120105', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120106', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120107', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120108', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120109', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120110', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120111', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120112', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120113', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120135', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120136', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120200', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120201', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120301', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120302', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120303', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120304', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '120305', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '160101', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '160102', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '160103', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '160104', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '160105', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170101', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170102', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170103', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170104', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170105', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170106', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170107', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170108', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170109', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170110', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170111', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170112', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170113', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170114', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170115', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170116', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170117', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170118', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170119', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170120', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170121', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170122', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170123', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170124', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170125', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170126', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170127', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170128', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170129', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170130', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170131', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170132', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170133', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170134', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '170135', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '18220203', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '18260108', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '210000', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '220000', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '220201', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '220202', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '230100', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '230101', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '230200', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '230300', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '230400', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '240000', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '250000', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260000', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260001', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260002', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260003', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260004', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260005', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260006', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260007', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260008', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260009', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260010', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260011', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260012', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260013', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260014', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260015', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260016', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260017', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260018', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260019', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260020', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260021', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260022', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260023', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260024', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260025', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260026', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260027', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260028', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260029', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260030', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260031', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260032', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260033', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260034', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260035', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260036', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260037', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260038', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260039', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260040', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260041', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260042', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260043', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260044', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260045', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260046', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260047', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260048', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260049', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260050', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260051', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260052', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260053', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260054', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260055', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260056', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260057', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260058', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260101', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260102', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260103', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260104', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260105', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260106', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260107', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260108', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260109', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260110', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260111', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '260112', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '290039', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '310000', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '510502', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600001', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600002', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600003', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600004', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600005', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600006', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600007', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600008', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600009', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600010', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '600011', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '700001', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '700002', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '700003', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '700005', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '700006', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '80', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800001', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800002', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800003', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800004', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800005', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800006', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800007', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800008', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800009', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800010', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800011', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800012', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800013', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800014', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800015', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800016', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800017', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800018', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800019', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '800020', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '81', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '82', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '83', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '84', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '85', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '86', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900001', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900002', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900003', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900004', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900005', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900006', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900007', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900008', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900009', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900010', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900011', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900012', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900013', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900014', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900015', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900016', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900017', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900018', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900019', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '900020', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '91', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '92', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '93', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '94', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '95', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '96', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '97', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '98', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.1', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.2', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.3', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.4', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.5', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.6', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.7', '001', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '1', '99.8', '001', '4002011', 'C', 'O', 'Y', '02');


select * from FNT_DEPOSIT_H

select * from FNT_RECEPT_HEAD

select * from syscat.views where viewname='SEARCH_OLD_HN_MTC5_1'

CREATE view search_old_hn_mtc5_1
    (
        pb_cmp_cd,
        pb_cmp_des, --op_vt_no,
        op_vt_date,
        op_hn_local,
        op_hn, --op_hn_show,
        --op_hn_local_show,
        op_id_no,
        ptname,
        pb_dep_des,
        op_sex,
        Address,
        op_tel,
        fn_pay_des,
        op_name,
        op_sname,
        op_passport_no,
        op_opd_card_date,
        op_opd_card_time,
        op_gen_id,
        disease_sts,
        card_sts,
        op_birth,
        op_birth_local,
        pb_now,
        op_card_sts,
        op_dep_cd,
        fn_pay_cd,
        pb_rec_des,
        ip_admit_an,
        ad_sts,
        ip_admit_datetime,
        ar_code,
        op_memo,
        op_opd_card_datetime,
        FN_PAY_CD3,
        SCAN_STS,
        ss,
        start_sso_date,
        end_sso_date
    ) AS
SELECT
    pt_local.pb_cmp_cd,
    (
    SELECT
        pbm_cmp.PB_CMP_DES
    FROM pbm_cmp
    WHERE pbm_cmp.PB_CMP_CD=pt_local.PB_CMP_CD
    ) AS PB_CMP_DES, --max(visit.op_vt_no) AS op_vt_no,
    --(select op_vt_no from opt_visit where
    --  (opt_visit.PB_CMP_CD=pt_local.PB_CMP_CD and opt_visit.OP_HN=pt_local.op_hn and opt_visit.op_vt_date=max(visit.op_vt_date))) as op_vt_no,
    --max(visit.op_vt_date) AS op_vt_date,
    (
    SELECT
        max(op_vt_date)
    FROM opt_visit
    WHERE opt_visit.PB_CMP_CD=pt_local.PB_CMP_CD
        AND opt_visit.OP_HN=pt_local.op_hn
    ) AS op_vt_date,
    pt_local.op_hn_local,
    pt.op_hn, --CONVERTHN(pt.op_hn) AS op_hn_show,
    --CONVERTHN(pt_local.op_hn_local) AS op_hn_local_show,
    pt.op_id_no,
    (pt.pb_pfx_des||' '||pt.op_name||' '||pt.op_sname) AS ptname,
    dep.pb_dep_des,
    pt.op_sex,
    (pt.op_addr||' '||dist.pb_dist_des||' '||ampr.pb_ampr_des||' '||prov.pb_prov_des||' '||pt.pb_post_cd ||' '||pt.op_tel) AS Address,
    pt.op_tel,
    pay.fn_pay_des,
    pt.op_name,
    pt.op_sname,
    pt.op_passport_no,
    CHAR(pt_local.op_opd_card_date, local) AS op_opd_card_date,
    pt_local.op_opd_card_time,
    pt_local.op_gen_id,
    (
    CASE
        WHEN pt.op_disease_sts='T'
        THEN '?????'
        WHEN pt.op_disease_sts='D'
        THEN '???????????'
        ELSE ''
    END
    ) AS disease_sts,
    pt.op_card_sts AS card_sts,
    pt.op_birth,
    char(date(pt.op_birth), local) AS op_birth_local,
    pt_local.pb_now,
    pt_local.op_card_sts,
    pt_local.op_dep_cd,
    pay.fn_pay_cd,
    (
    CASE
        WHEN (pt.op_card_sts='' OR pt.op_card_sts is null)
        THEN rs.pb_rec_des
        ELSE '?????????'
    END
    ) AS pb_rec_des,
    pt_local.ip_admit_an,
    (
    CASE
        WHEN pt_local.ip_admit_an<>''
        THEN 'ADMIT'
        ELSE ''
    END
    ) AS ad_sts,
    CHAR(pt_local.ip_admit_date, local)||' '||CHAR(pt_local.ip_admit_time, local) AS ip_admit_datetime,
    pt.ar_code,
    CAST( pt_local.op_memo AS VARCHAR(3000)) AS op_memo,
    CHAR(pt_local.op_opd_card_date, local)||' '||CHAR(pt_local.op_opd_card_time, local) AS op_opd_card_datetime,
    (
    CASE
        WHEN pt_local.PB_RIGHT_CD=''
        THEN pt.FN_PAY_CD3
        ELSE pt_local.PB_RIGHT_CD
    END
    ) AS fn_pay_cd3,
    f_cardsts(pt_local.pb_cmp_cd, pt_local.op_hn) AS SCAN_STS,
    CASE
        WHEN coalesce(sso_d.ssoid, '')=''
        THEN ''
        ELSE 'S'
    END AS ss,
    sso_d.servdte AS start_sso_date,
    sso_d.servdte1 AS end_sso_date
FROM opm_pt pt
LEFT JOIN
    opm_pt_local pt_local ON (pt.OP_HN=pt_local.op_hn) --LEFT JOIN
    --opm_pt pt ON(pt_local.op_hn=pt.op_hn)
    --LEFT JOIN
    --opt_visit visit ON(visit.op_hn=pt.op_hn and visit.pb_cmp_cd=pt_local.pb_cmp_cd)
    --LEFT JOIN
    --    opt_assign asgn ON(asgn.pb_cmp_cd=pt_local.pb_cmp_cd
    --    AND asgn.op_hn=pt.op_hn)
LEFT JOIN
    pbm_dist dist ON (dist.pb_dist_cd=pt.pb_dist_cd
    AND dist.pb_ampr_cd=pt.pb_ampr_cd
    AND dist.pb_prov_cd=pt.pb_prov_cd
    AND dist.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_ampr ampr ON (ampr.pb_ampr_cd=pt.pb_ampr_cd
    AND ampr.pb_prov_cd=pt.pb_prov_cd
    AND ampr.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_prov prov ON(prov.pb_prov_cd=pt.pb_prov_cd
    AND prov.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_ctry ctry ON(ctry.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_depart dep ON(dep.pb_dep_cd=pt_local.op_dep_cd
    AND dep.pb_dep_cmp_cd=pt_local.pb_cmp_cd)
LEFT JOIN
    pbm_record_status rs ON(rs.pb_rec_cd=pt_local.op_card_sts)
LEFT JOIN
    fnm_pay pay ON(pay.fn_pay_cd=pt_local.pb_right_cd)
LEFT JOIN
    pbm_sso_head sso_h ON(sso_h.Status='')
LEFT JOIN
    pbm_sso_detail sso_d ON(sso_d.service_id=sso_h.id
    AND sso_d.ssoid=pt.op_id_no)
    
    
select * from FNM_CODE

select * from syscat.views where viewname='V_MASTER_BCARTRANSFORM'


CREATE view V_MASTER_BCARTRANSFORM
    (
        Id,
        PB_CMP_CD,
        FN_RIGTH_CD,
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
    a.Id,
    a.PB_CMP_CD,
    a.FN_RIGTH_CD,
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

drop table BCARTRANSFORM

create table DB2ADMIN.BCARTRANSFORM
(
 ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
 PB_CMP_CD VARCHAR (20) not null,
 FN_PAY_CD VARCHAR (20) not null,
 FN_CD VARCHAR (20) not null,
 FN_DOC_TYPE VARCHAR (3) not null,
 BC_CD VARCHAR (20) not null,
 CB_STS VARCHAR (1) not null,
 IO_STS VARCHAR (1) not null,
 STS VARCHAR (1) default 'Y' not null,
 BC_BOOK_CD VARCHAR (20) default '',
 PB_USER_CREATE VARCHAR (20) default '',
 PB_USER_LAST VARCHAR (20) default '',
 PB_USER_NOW VARCHAR (20) default '',
 PB_NOW TIMESTAMP default CURRENT TIMESTAMP
);

create index INX_BCARTRANSFORM on DB2ADMIN.BCARTRANSFORM (PB_CMP_CD, FN_RIGTH_CD, FN_CD, FN_DOC_TYPE);

select * from BCARTRANSFORM

select * from BCCHARTOFACCOUNT

select fn_pay_cd, fn_pay_des from FNM_PAY

select * from V_DRUG_NEW where pb_cmp_cd='1' and  fn_doc_type='002' and  fn_doc_no='2015037381'

select * from pbm_cmp where pb_nhso_id='15155'

select * from pbm_cmp where pb_cmp_cd='7'



select * from pbm_cmp where pb_cmp_cd in ('7', '4')


-- เปลียนให้นุ
update pbm_cmp set pb_nsho_id='15155', pb_bps_id='40848' where pb_cmp_cd='7';
update pbm_cmp set pb_nsho_id='15169', pb_bps_id='40813' where pb_cmp_cd='4';

-- เปลียนให้พี่นาง ;
update pbm_cmp set pb_nsho_id='40848', pb_bps_id='15155' where pb_cmp_cd='7';
update pbm_cmp set pb_nsho_id='40813', pb_bps_id='15169' where pb_cmp_cd='4';


create table DB2ADMIN.BCARTRANSFORM
(
 ROWORDER BIGINT not null,
 PB_CMP_CD VARCHAR (20) not null,
 FN_CD VARCHAR (20) not null,
 FN_DOC_TYPE VARCHAR (3) not null,
 BC_CD VARCHAR (20) not null,
 CB_STS VARCHAR (1) not null,
 IO_STS VARCHAR (1) not null,
 STS VARCHAR (1) default 'Y' not null,
 BC_BOOK_CD VARCHAR (20) default '',
 FN_PAY_CD VARCHAR (20) default '',
 PB_USER_CREATE VARCHAR (20) default '',
 PB_USER_LAST VARCHAR (20) default '',
 PB_USER_NOW VARCHAR (20) default '',
 PB_NOW TIMESTAMP default CURRENT TIMESTAMP
);

create index INX_BCARTRANSFORM on DB2ADMIN.BCARTRANSFORM (PB_CMP_CD, FN_CD, FN_DOC_TYPE);
create index SQL150112124249730 on DB2ADMIN.BCARTRANSFORM (ROWORDER);

select * from BCARTransform





select POSTBC_PB_USER from FNT_RECEPT_HEAD

alter table FNT_RECEPT_HEAD add POSTARBC_PB_USER varchar(20) default ''




select * from syscat.views where viewname='V_FIN_BCAR'


CREATE view V_FIN_BCAR
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_doc_date,
        fn_doc_no,
        op_hn_local,
        op_hn,
        pt_name,
        FN_PAID,
        FN_DISC,
        FN_SEND1,
        FN_SEND2,
        FN_SEND3,
        FN_PAY_CD,
        FN_PAY_DES,
        AR_CD,
        IP_AN,
        FN_DOC_DES,
        IDX_HNO,
        PB_NOW,
        FN_PAY
    )AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_date,
    a.fn_doc_no,
    b.op_hn_local,
    a.op_hn,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS pt_name,
    (
    SELECT
        sum(FN_PAID_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_PAID,
    (
    SELECT
        sum(FN_DISC_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_DISC,
    (
    CASE
        WHEN a.POSTARBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    ) AS FN_SEND1,
    (
    CASE
        WHEN a.POSTARBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    )AS FN_SEND2,
    (
    CASE
        WHEN a.POSTARBC_STS=''
        THEN '????????????'
        ELSE '???????'
    END
    ) AS FN_SEND3,
    a.fn_pay_cd,
    e.fn_pay_des,
    a.AR_CD,
    a.IP_AN,
    d.FN_DOC_DES,
    a.IDX_HNO,
    a.PB_NOW,
    (
        (
        SELECT
            sum(FN_PAID_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
        +
        (
        SELECT
            sum(FN_DISC_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
    ) AS FN_PAY
FROM fnt_recept_head a
LEFT JOIN
    opm_pt_local b ON(b.PB_CMP_CD=a.PB_CMP_CD
    AND b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    FNM_DOCUMENT_TYPE d ON(d.FN_DOC_TYPE=a.fn_doc_type)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
WHERE a.FN_PAY_STS<>'CANCEL'



SELECT
    b.bc_cd,
    b.cb_sts,
    b.FN_CD,
    sum(a.FN_PAID_AMT) AS FN_PAID
FROM fnt_recept_detail a
INNER JOIN
    fnt_recept_head c ON(c.FN_DOC_NO=a.fn_doc_no
    AND c.FN_DOC_TYPE=a.fn_doc_type
    AND c.PB_CMP_CD=a.PB_CMP_CD)
INNER JOIN
    BCARTransform b ON(a.FN_CD=b.FN_CD
    AND a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_type=b.fn_doc_type
    AND b.sts='Y')
WHERE a.fn_doc_no='2015018915'
    AND a.fn_doc_type='002'
    AND a.PB_CMP_CD='1'
    AND b.IO_STS='O'
    AND b.fn_pay_cd='6'
GROUP BY b.bc_cd,
    b.cb_sts,
    b.FN_CD
ORDER BY b.FN_CD,
    b.CB_STS desc
    
select * from FNM_CODE order by fn_cd

select * from FNM_PAY order by fn_cd

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2015009342' or ip_an='2015009360'

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2015009342'

update ipt_visit set ip_dischr_date='2015-10-28', ip_dischr_time='22:10:25' where ip_cmp_cd='1' and ip_an='2015009342'

select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2002010731'

select * from opt_assign where pb_cmp_cd='1' and op_hn='2002010731' and op_vt_date='2015-10-28'

select count(*) from OPT_ASSIGN where pb_cmp_cd='1' and op_vt_date between '2015-01-01' and '2015-12-31';

select a.* from fnt_recept_head a

select a.* from FNT_RECEPT_DETAIL a

select count(*) from OPT_ASSIGN where pb_cmp_cd='1' and op_vt_date between '2015-01-01' and '2015-12-31';

select sum(b.fn_paid_amt) from fnt_recept_head a
left join FNT_RECEPT_DETAIL b on(a.pb_cmp_cd=b.pb_cmp_cd and a.fn_doc_no=b.fn_doc_no and a.FN_DOC_TYPE=b.fn_doc_type)
where a.pb_cmp_cd='1' and a.op_vt_date between '2015-01-01' and '2015-12-31'; --and a.fn_pay_sts<>'CANCEL';  --339490295.24


select sum(b.fn_paid_amt) from fnt_recept_head a
left join FNT_RECEPT_DETAIL b on(a.pb_cmp_cd=b.pb_cmp_cd and a.fn_doc_no=b.fn_doc_no and a.FN_DOC_TYPE=b.fn_doc_type)
where a.pb_cmp_cd='2' and a.op_vt_date between '2015-01-01' and '2015-12-31';-- and a.fn_pay_sts<>'CANCEL';  --27474780

select * from OPT_ASSIGN

select count(*) from OPT_ASSIGN where pb_cmp_cd='2' and op_vt_date between '2015-01-01' and '2015-12-31';

select count(*) from OPT_ASSIGN where pb_cmp_cd='3' and op_vt_date between '2015-01-01' and '2015-12-31';

select * from PBM_CMP

select * from IPT_VISIT where ip_cmp_cd='16'  2015000136


SELECT
    IPT_VISIT.IP_CMP_CD AS "companyId",
    IPT_VISIT.IP_AN AS "an",
    IPT_VISIT.OP_HN AS "ghn",
    IPT_VISIT.OP_VT_DATE AS "visitDate",
    IPT_VISIT.OP_VT_NO AS "visitNo",
    IPT_VISIT.OP_ASGN_DATE AS "assignDate",
    IPT_VISIT.OP_ASGN_NO AS "assignNo",
    OPM_PT_LOCAL.OP_HN_LOCAL AS "lhn",
    OPM_PT.PB_PFX_DES AS "prefix",
    OPM_PT.OP_NAME AS "name",
    OPM_PT.OP_SNAME AS "surname",
    OPM_PT.OP_SEX AS "sex",
    rtrim(char(
    CASE year(OPM_PT.OP_BIRTH)
        WHEN 1899
        THEN null
        ELSE year(CURRENT TIMESTAMP - OPM_PT.OP_BIRTH)
    END
    ))||'y. '|| rtrim(char(
    CASE year(OPM_PT.OP_BIRTH)
        WHEN 1899
        THEN null
        ELSE month(CURRENT TIMESTAMP - OPM_PT.OP_BIRTH)
    END
    ))||'m. '|| rtrim(char(
    CASE year(OPM_PT.OP_BIRTH)
        WHEN 1899
        THEN null
        ELSE day(CURRENT TIMESTAMP - OPM_PT.OP_BIRTH)
    END
    ))||'d.' AS "age",
    FNM_PAY.FN_PAY_DES AS "eligibleName",
    IPM_ROOM_TYPE.IP_RM_TYPE_DES||' - '||IPT_VISIT.IP_ADM_TO_RM AS "roomId",
    'http://192.168.200.77/Pictures/'||IPT_VISIT.OP_HN||'/Face/Face.jpg' AS "pictureURL",
    IPT_VISIT.IP_ADM_CHIEF AS "chiefComplaint",
    GET_MEDALLERGY_GHN(IPT_VISIT.OP_HN) AS "drugAllergy",
    PBM_DEPART.PB_DEP_DES AS "departmentName",
    TIMESTAMP(IPT_VISIT.IP_ADM_DATE,IPT_VISIT.IP_ADM_TIME) AS "admitDate",
    '' AS "vitalSignStatusId",
    '' AS "vitalSignStatusName",
    '' AS "doctorStatusId",
    '' AS "doctorStatusName"
FROM IPT_VISIT
INNER JOIN
    OPM_PT ON IPT_VISIT.OP_HN = OPM_PT.OP_HN
INNER JOIN
    OPM_PT_LOCAL ON IPT_VISIT.OP_HN = OPM_PT_LOCAL.OP_HN
    AND IPT_VISIT.IP_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD
INNER JOIN
    FNM_PAY ON FNM_PAY.FN_PAY_CD = IPT_VISIT.FN_PAY_CD
INNER JOIN
    PBM_DEPART ON PBM_DEPART.PB_DEP_CMP_CD = IPT_VISIT.IP_CMP_CD
    AND PBM_DEPART.PB_DEP_CD = IPT_VISIT.IP_ADM_TO_DEP
INNER JOIN
    IPM_ROOM ON IPM_ROOM.PB_CMP_CD = IPT_VISIT.IP_CMP_CD
    AND IPM_ROOM.IP_RM_CD = IPT_VISIT.IP_ADM_TO_RM
    AND IPM_ROOM.IP_AN = IPT_VISIT.IP_AN
    AND IPM_ROOM.IP_RM_STS = 'A'
INNER JOIN
    IPM_ROOM_TYPE ON IPM_ROOM_TYPE.PB_CMP_CD = IPM_ROOM.PB_CMP_CD
    AND IPM_ROOM_TYPE.IP_RM_TYPE_CD = IPM_ROOM.IP_RM_TYPE_CD
WHERE IPT_VISIT.IP_CMP_CD = '2'
    --AND OPM_PT_LOCAL.PB_CARE_CD = :PB_CARE_CD
ORDER BY IPT_VISIT.IP_ADM_TO_RM

select * from opm_pt_local

select * from ConnectAccount






select * from BCARTransform



insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260112', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '290039', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '310000', '001', '204303', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '510502', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600001', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600002', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600003', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600004', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600005', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600006', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600007', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600008', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600009', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600010', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600011', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700001', '001', '4009014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700002', '001', '4009014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700003', '001', '4009014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700005', '001', '4009014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700006', '001', '4009014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '80', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800001', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800002', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800003', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800004', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800005', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800006', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800007', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800008', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800009', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800010', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800011', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800012', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800013', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800014', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800015', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800016', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800017', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800018', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800019', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800020', '001', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '81', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '82', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '83', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '84', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '85', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '86', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900001', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900002', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900003', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900004', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900005', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900006', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900007', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900008', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900009', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900010', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900011', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900012', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900013', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900014', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900015', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900016', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900017', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900018', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900019', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900020', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '91', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '92', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '93', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '94', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '95', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '96', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '97', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '98', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.1', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.2', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.3', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.4', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.5', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.6', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.7', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.8', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110101', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110102', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110103', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110104', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110105', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110106', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110107', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110108', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110201', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110202', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110203', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110204', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110300', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110301', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110302', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110303', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110400', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110401', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110402', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110403', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110501', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110502', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110503', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110504', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110505', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110600', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110601', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110602', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110603', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110604', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110605', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110606', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110607', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110608', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110700', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110701', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110702', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110703', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110704', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110705', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110706', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110707', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110708', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110709', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110800', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110801', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110802', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110900', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110901', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110902', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110903', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110904', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111000', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111001', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111100', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111200', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111201', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111202', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111203', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111204', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111205', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111206', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111207', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111208', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111209', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111210', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111211', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111212', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111300', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111400', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111401', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111402', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111403', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111404', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111405', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111406', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111407', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111408', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111409', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111410', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111411', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111412', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111413', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111414', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111415', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111416', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111500', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111501', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111502', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111503', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111504', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111505', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111506', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111507', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111508', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120101', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120102', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120103', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120104', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120105', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120106', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120107', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120108', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120109', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120110', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120111', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120112', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120113', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120135', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120136', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120200', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120201', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120301', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120302', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120303', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120304', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120305', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160101', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160102', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160103', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160104', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160105', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170101', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170102', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170103', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170104', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170105', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170106', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170107', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170108', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170109', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170110', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170111', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170112', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170113', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170114', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170115', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170116', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170117', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170118', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170119', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170120', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170121', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170122', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170123', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170124', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170125', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170126', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170127', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170128', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170129', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170130', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170131', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170132', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170133', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170134', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170135', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18220203', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18260108', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '210000', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220000', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220201', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220202', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230100', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230101', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230200', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230300', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230400', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '240000', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '250000', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260000', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260001', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260002', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260003', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260004', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260005', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260006', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260007', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260008', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260009', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260010', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260011', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260012', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260013', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260014', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260015', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260016', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260017', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260018', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260019', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260020', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260021', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260022', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260023', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260024', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260025', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260026', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260027', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260028', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260029', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260030', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260031', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260032', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260033', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260034', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260035', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260036', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260037', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260038', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260039', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260040', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260041', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260042', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260043', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260044', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260045', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260046', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260047', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260048', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260049', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260050', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260051', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260052', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260053', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260054', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260055', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260056', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260057', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260058', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260101', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260102', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260103', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260104', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260105', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260106', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260107', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260108', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260109', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260110', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260111', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260112', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '290039', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '310000', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '510502', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600001', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600002', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600003', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600004', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600005', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600006', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600007', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600008', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600009', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600010', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600011', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700001', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700002', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700003', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700005', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700006', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '80', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800001', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800002', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800003', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800004', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800005', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800006', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800007', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800008', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800009', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800010', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800011', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800012', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800013', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800014', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800015', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800016', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800017', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800018', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800019', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800020', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '81', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '82', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '83', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '84', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '85', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '86', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900001', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900002', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900003', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900004', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900005', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900006', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900007', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900008', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900009', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900010', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900011', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900012', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900013', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900014', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900015', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900016', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900017', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900018', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900019', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900020', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '91', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '92', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '93', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '94', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '95', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '96', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '97', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '98', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.1', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.2', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.3', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.4', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.5', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.6', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.7', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.8', '002', '101301', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110101', '002', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110102', '002', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110103', '002', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110104', '002', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110105', '002', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110106', '002', '4001025.1', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110107', '002', '4001025.1', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110108', '002', '4001025.2', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110201', '002', '4002011.1', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110202', '002', '4002011.2', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110203', '002', '4002011.3', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110204', '002', '4002011.1', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110300', '002', '4001024', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110301', '002', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110302', '002', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110303', '002', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110400', '002', '4001015', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110401', '002', '4001015', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110402', '002', '4001015', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110403', '002', '4001015', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110501', '002', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110502', '002', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110503', '002', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110504', '002', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110505', '002', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110600', '002', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110601', '002', '4001016', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110602', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110603', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110604', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110605', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110606', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110607', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110608', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110700', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110701', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110702', '002', '4001023', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110703', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110704', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110705', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110706', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110707', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110708', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110709', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110800', '002', '4001023', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110801', '002', '4001023', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110802', '002', '4001023', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110900', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110901', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110902', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110903', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110904', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111000', '002', '4001017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111001', '002', '4001017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111100', '002', '4001025.2', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111200', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111201', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111202', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111203', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111204', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111205', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111206', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111207', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111208', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111209', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111210', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111211', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111212', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111300', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111400', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111401', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111402', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111403', '002', '4001014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111404', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111405', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111406', '002', '4001014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111407', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111408', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111409', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111410', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111411', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111412', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111413', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111414', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111415', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111416', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111500', '002', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111501', '002', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111502', '002', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111503', '002', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111504', '002', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111505', '002', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111506', '002', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111507', '002', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111508', '002', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120101', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120102', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120103', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120104', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120105', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120106', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120107', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120108', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120109', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120110', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120111', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120112', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120113', '002', '4001025.2', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120135', '002', '4009024', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120136', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120200', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120201', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120301', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120302', '002', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120303', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120304', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120305', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160101', '002', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160102', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160103', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160104', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160105', '002', '202201', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170101', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170102', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170103', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170104', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170105', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170106', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170107', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170108', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170109', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170110', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170111', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170112', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170113', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170114', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170115', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170116', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170117', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170118', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170119', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170120', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170121', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170122', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170123', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170124', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170125', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170126', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170127', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170128', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170129', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170130', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170131', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170132', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170133', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170134', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170135', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18220203', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18260108', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '210000', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220000', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220201', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220202', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230100', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230101', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230200', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230300', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230400', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '240000', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '250000', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260000', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260001', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260002', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260003', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260004', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260005', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260006', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260007', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260008', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260009', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260010', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260011', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260012', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260013', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260014', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260015', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260016', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260017', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260018', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260019', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260020', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260021', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260022', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260023', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260024', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260025', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260026', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260027', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260028', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260029', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260030', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260031', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260032', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260033', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260034', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260035', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260036', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260037', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260038', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260039', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260040', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260041', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260042', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260043', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260044', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260045', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260046', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260047', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260048', '002', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260049', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260050', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260051', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260052', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260053', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260054', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260055', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260056', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260057', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260058', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260101', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260102', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260103', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260104', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260105', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260106', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260107', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260108', '002', '403510', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260109', '002', '403510', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260110', '002', '4003501', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260111', '002', '403510', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260112', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '290039', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '310000', '002', '204303', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '510502', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600001', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600002', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600003', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600004', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600005', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600006', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600007', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600008', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600009', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600010', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600011', '002', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700001', '002', '4009014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700002', '002', '4009014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700003', '002', '4009014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700005', '002', '4009014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700006', '002', '4009014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '80', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800001', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800002', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800003', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800004', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800005', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800006', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800007', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800008', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800009', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800010', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800011', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800012', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800013', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800014', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800015', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800016', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800017', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800018', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800019', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800020', '002', '403511', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '81', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '82', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '83', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '84', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '85', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '86', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900001', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900002', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900003', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900004', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900005', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900006', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900007', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900008', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900009', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900010', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900011', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900012', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900013', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900014', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900015', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900016', '002', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900017', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900018', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900019', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900020', '002', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '91', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '92', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '93', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '94', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '95', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '96', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '97', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '98', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.1', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.2', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.3', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.4', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.5', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.6', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.7', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.8', '002', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110101', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110102', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110103', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110104', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110105', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110106', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110107', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110108', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110201', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110202', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110203', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110204', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110300', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110301', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110302', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110303', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110400', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110401', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110402', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110403', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110501', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110502', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110503', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110504', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110505', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110600', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110601', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110602', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110603', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110604', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110605', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110606', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110607', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110608', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110700', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110701', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110702', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110703', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110704', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110705', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110706', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110707', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110708', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110709', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110800', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110801', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110802', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110900', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110901', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110902', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110903', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110904', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111000', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111001', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111100', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111200', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111201', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111202', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111203', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111204', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111205', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111206', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111207', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111208', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111209', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111210', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111211', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111212', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111300', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111400', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111401', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111402', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111403', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111404', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111405', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111406', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111407', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111408', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111409', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111410', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111411', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111412', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111413', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111414', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111415', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111416', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111500', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111501', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111502', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111503', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111504', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111505', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111506', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111507', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111508', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120101', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120102', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120103', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120104', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120105', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120106', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120107', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120108', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120109', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120110', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120111', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120112', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120113', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120135', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120136', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120200', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120201', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120301', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120302', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120303', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120304', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120305', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160101', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160102', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160103', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160104', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160105', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170101', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170102', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170103', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170104', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170105', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170106', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170107', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170108', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170109', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170110', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170111', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170112', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170113', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170114', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170115', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170116', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170117', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170118', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170119', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170120', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170121', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170122', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170123', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170124', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170125', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170126', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170127', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170128', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170129', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170130', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170131', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170132', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170133', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170134', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170135', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18220203', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18260108', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '210000', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220000', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220201', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220202', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230100', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230101', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230200', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230300', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230400', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '240000', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '250000', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260000', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260001', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260002', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260003', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260004', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260005', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260006', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260007', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260008', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260009', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260010', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260011', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260012', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260013', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260014', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260015', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260016', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260017', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260018', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260019', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260020', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260021', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260022', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260023', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260024', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260025', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260026', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260027', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260028', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260029', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260030', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260031', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260032', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260033', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260034', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260035', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260036', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260037', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260038', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260039', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260040', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260041', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260042', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260043', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260044', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260045', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260046', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260047', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260048', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260049', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260050', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260051', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260052', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260053', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260054', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260055', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260056', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260057', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260058', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260101', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260102', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260103', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260104', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260105', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260106', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260107', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260108', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260109', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260110', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260111', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260112', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '290039', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '310000', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '510502', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600001', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600002', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600003', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600004', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600005', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600006', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600007', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600008', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600009', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600010', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600011', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700001', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700002', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700003', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700005', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700006', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '80', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800001', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800002', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800003', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800004', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800005', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800006', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800007', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800008', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800009', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800010', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800011', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800012', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800013', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800014', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800015', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800016', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800017', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800018', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800019', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800020', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '81', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '82', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '83', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '84', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '85', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '86', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900001', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900002', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900003', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900004', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900005', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900006', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900007', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900008', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900009', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900010', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900011', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900012', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900013', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900014', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900015', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900016', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900017', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900018', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900019', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900020', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '91', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '92', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '93', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '94', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '95', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '96', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '97', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '98', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.1', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.2', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.3', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.4', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.5', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.6', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.7', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.8', '001', '101102', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110101', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110102', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110103', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110104', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110105', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110106', '001', '4002025.1', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110107', '001', '4002025.1', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110108', '001', '4002025.2', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110201', '001', '4002011.1', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110202', '001', '4002011.2', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110203', '001', '4002011.3', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110204', '001', '4002011.1', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110300', '001', '4002021', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110301', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110302', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110303', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110400', '001', '4002015', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110401', '001', '4002015', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110402', '001', '4002015', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110403', '001', '4002015', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110501', '001', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110502', '001', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110503', '001', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110504', '001', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110505', '001', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110600', '001', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110601', '001', '4002016', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110602', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110603', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110604', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110605', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110606', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110607', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110608', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110700', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110701', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110702', '001', '4002022', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110703', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110704', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110705', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110706', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110707', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110708', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110709', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110800', '001', '4002022', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110801', '001', '4002022', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110802', '001', '4002022', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110900', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110901', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110902', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110903', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110904', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111000', '001', '4002023', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111001', '001', '4002023', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111100', '001', '4002025.2', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111200', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111201', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111202', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111203', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111204', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111205', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111206', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111207', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111208', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111209', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111210', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111211', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111212', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111300', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111400', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111401', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111402', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111403', '001', '4002014', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111404', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111405', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111406', '001', '4002014', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111407', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111408', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111409', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111410', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111411', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111412', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111413', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111414', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111415', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111416', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111500', '001', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111501', '001', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111502', '001', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111503', '001', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111504', '001', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111505', '001', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111506', '001', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111507', '001', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111508', '001', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120101', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120102', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120103', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120104', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120105', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120106', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120107', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120108', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120109', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120110', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120111', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120112', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120113', '001', '4002025.2', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120135', '001', '4009024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120136', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120200', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120201', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120301', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120302', '001', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120303', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120304', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120305', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160101', '001', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160102', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160103', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160104', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160105', '001', '202201', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170101', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170102', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170103', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170104', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170105', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170106', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170107', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170108', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170109', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170110', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170111', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170112', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170113', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170114', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170115', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170116', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170117', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170118', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170119', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170120', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170121', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170122', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170123', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170124', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170125', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170126', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170127', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170128', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170129', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170130', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170131', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170132', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170133', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170134', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170135', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18220203', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18260108', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '210000', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220000', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220201', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220202', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230100', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230101', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230200', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230300', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230400', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '240000', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '250000', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260000', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260001', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260002', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260003', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260004', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260005', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260006', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260007', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260008', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260009', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260010', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260011', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260012', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260013', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260014', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260015', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260016', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260017', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260018', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260019', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260020', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260021', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260022', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260023', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260024', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260025', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260026', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260027', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260028', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260029', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260030', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260031', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260032', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260033', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260034', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260035', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260036', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260037', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260038', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260039', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260040', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260041', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260042', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260043', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260044', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260045', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260046', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260047', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260048', '001', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260049', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260050', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260051', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260052', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260053', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260054', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260055', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260056', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260057', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260058', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260101', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260102', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260103', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260104', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260105', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260106', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260107', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260108', '001', '403510', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260109', '001', '403510', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260110', '001', '4003501', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260111', '001', '403510', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260112', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '290039', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '310000', '001', '204303', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '510502', '001', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600001', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600002', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600003', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600004', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600005', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600006', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600007', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600008', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600009', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600010', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600011', '001', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700001', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700002', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700003', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700005', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700006', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '80', '001', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800001', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800002', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800003', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800004', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800005', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800006', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800007', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800008', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800009', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800010', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800011', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800012', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800013', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800014', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800015', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800016', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800017', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800018', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800019', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800020', '001', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '81', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '82', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '83', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '84', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '85', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '86', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900001', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900002', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900003', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900004', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900005', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900006', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900007', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900008', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900009', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900010', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900011', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900012', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900013', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900014', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900015', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900016', '001', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900017', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900018', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900019', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900020', '001', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '91', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '92', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '93', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '94', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '95', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '96', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '97', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '98', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.1', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.2', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.3', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.4', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.5', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.6', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.7', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.8', '001', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110101', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110102', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110103', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110104', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110105', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110106', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110107', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110108', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110201', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110202', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110203', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110204', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110300', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110301', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110302', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110303', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110400', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110401', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110402', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110403', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110501', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110502', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110503', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110504', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110505', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110600', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110601', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110602', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110603', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110604', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110605', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110606', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110607', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110608', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110700', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110701', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110702', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110703', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110704', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110705', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110706', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110707', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110708', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110709', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110800', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110801', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110802', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110900', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110901', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110902', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110903', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110904', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111000', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111001', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111100', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111200', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111201', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111202', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111203', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111204', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111205', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111206', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111207', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111208', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111209', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111210', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111211', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111212', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111300', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111400', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111401', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111402', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111403', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111404', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111405', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111406', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111407', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111408', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111409', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111410', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111411', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111412', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111413', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111414', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111415', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111416', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111500', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111501', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111502', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111503', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111504', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111505', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111506', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111507', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111508', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120101', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120102', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120103', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120104', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120105', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120106', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120107', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120108', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120109', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120110', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120111', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120112', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120113', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120135', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120136', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120200', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120201', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120301', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120302', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120303', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120304', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120305', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160101', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160102', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160103', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160104', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160105', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170101', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170102', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170103', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170104', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170105', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170106', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170107', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170108', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170109', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170110', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170111', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170112', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170113', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170114', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170115', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170116', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170117', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170118', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170119', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170120', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170121', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170122', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170123', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170124', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170125', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170126', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170127', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170128', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170129', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170130', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170131', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170132', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170133', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170134', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170135', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18220203', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18260108', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '210000', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220000', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220201', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220202', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230100', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230101', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230200', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230300', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230400', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '240000', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '250000', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260000', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260001', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260002', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260003', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260004', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260005', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260006', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260007', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260008', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260009', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260010', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260011', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260012', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260013', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260014', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260015', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260016', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260017', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260018', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260019', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260020', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260021', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260022', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260023', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260024', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260025', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260026', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260027', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260028', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260029', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260030', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260031', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260032', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260033', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260034', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260035', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260036', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260037', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260038', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260039', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260040', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260041', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260042', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260043', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260044', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260045', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260046', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260047', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260048', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260049', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260050', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260051', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260052', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260053', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260054', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260055', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260056', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260057', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260058', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260101', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260102', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260103', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260104', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260105', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260106', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260107', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260108', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260109', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260110', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260111', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260112', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '290039', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '310000', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '510502', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600001', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600002', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600003', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600004', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600005', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600006', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600007', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600008', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600009', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600010', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600011', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700001', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700002', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700003', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700005', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700006', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '80', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800001', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800002', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800003', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800004', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800005', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800006', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800007', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800008', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800009', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800010', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800011', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800012', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800013', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800014', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800015', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800016', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800017', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800018', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800019', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800020', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '81', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '82', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '83', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '84', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '85', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '86', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900001', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900002', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900003', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900004', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900005', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900006', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900007', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900008', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900009', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900010', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900011', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900012', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900013', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900014', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900015', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900016', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900017', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900018', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900019', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900020', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '91', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '92', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '93', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '94', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '95', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '96', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '97', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '98', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.1', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.2', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.3', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110101', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110102', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110103', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110104', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110105', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110106', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110107', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110108', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110201', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110202', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110203', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110204', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110300', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110301', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110302', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110303', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110400', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110401', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110402', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110403', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110501', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110502', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110503', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110504', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110505', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110600', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110601', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110602', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110603', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110604', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110605', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110606', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110607', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110608', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110700', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110701', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110702', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110703', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110704', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110705', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110706', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110707', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110708', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110709', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110800', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110801', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110802', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110900', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110901', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110902', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110903', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110904', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111000', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111001', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111100', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111200', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111201', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111202', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111203', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111204', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111205', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111206', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111207', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111208', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111209', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111210', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111211', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111212', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111300', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111400', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111401', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111402', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111403', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111404', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111405', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111406', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111407', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111408', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111409', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111410', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111411', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111412', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111413', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111414', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111415', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111416', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111500', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111501', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111502', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111503', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111504', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111505', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111506', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111507', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111508', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120101', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120102', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120103', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120104', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120105', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120106', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120107', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120108', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120109', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120110', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120111', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120112', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120113', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120135', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120136', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120200', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120201', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120301', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120302', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120303', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120304', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120305', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160101', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160102', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160103', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160104', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160105', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170101', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170102', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170103', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170104', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170105', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170106', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170107', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170108', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170109', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170110', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170111', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170112', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170113', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170114', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170115', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170116', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170117', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170118', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170119', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170120', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170121', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170122', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170123', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170124', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170125', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170126', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170127', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170128', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170129', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170130', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170131', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170132', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170133', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170134', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170135', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18220203', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18260108', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '210000', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220000', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220201', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220202', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230100', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230101', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230200', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230300', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230400', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '240000', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '250000', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260000', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260001', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260002', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260003', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260004', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260005', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260006', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260007', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260008', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260009', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260010', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260011', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260012', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260013', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260014', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260015', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260016', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260017', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260018', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260019', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260020', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260021', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260022', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260023', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260024', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260025', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260026', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260027', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260028', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260029', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260030', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260031', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260032', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260033', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260034', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260035', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260036', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260037', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260038', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260039', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260040', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260041', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260042', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260043', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260044', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260045', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260046', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260047', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260048', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260049', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260050', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260051', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260052', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260053', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260054', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260055', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260056', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260057', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260058', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260101', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260102', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260103', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260104', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260105', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260106', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260107', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260108', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260109', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260110', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260111', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260112', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '290039', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '310000', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '510502', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600001', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600002', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600003', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600004', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600005', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600006', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600007', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600008', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600009', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600010', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600011', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700001', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700002', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700003', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700005', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700006', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '80', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800001', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800002', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800003', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800004', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800005', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800006', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800007', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800008', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800009', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800010', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800011', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800012', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800013', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800014', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800015', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800016', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800017', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800018', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800019', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800020', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '81', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '82', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '83', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '84', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '85', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '86', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900001', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900002', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900003', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900004', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900005', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900006', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900007', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900008', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900009', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900010', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900011', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900012', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900013', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900014', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900015', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900016', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900017', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900018', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900019', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900020', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '91', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '92', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '93', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '94', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '95', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '96', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '97', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '98', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.1', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.2', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.3', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.4', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.5', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.6', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.7', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.8', '001', '101102', 'D', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110101', '001', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110102', '001', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110103', '001', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110104', '001', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110105', '001', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110106', '001', '4001025.1', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110107', '001', '4001025.1', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110108', '001', '4001025.2', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110201', '001', '4002011.1', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110202', '001', '4002011.2', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110203', '001', '4002011.3', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110204', '001', '4002011.1', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110300', '001', '4001024', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110301', '001', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110302', '001', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110303', '001', '4001011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110400', '001', '4001015', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110401', '001', '4001015', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110402', '001', '4001015', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110403', '001', '4001015', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110501', '001', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110502', '001', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110503', '001', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110504', '001', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110505', '001', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110600', '001', '4001013', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110601', '001', '4001016', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110602', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110603', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110604', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110605', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110606', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110607', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110608', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110700', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110701', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110702', '001', '4001023', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110703', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110704', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110705', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110706', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110707', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110708', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110709', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110800', '001', '4001023', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110801', '001', '4001023', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110802', '001', '4001023', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110900', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110901', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110902', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110903', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110904', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111000', '001', '4001017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111001', '001', '4001017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111100', '001', '4001025.2', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111200', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111201', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111202', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111203', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111204', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111205', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111206', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111207', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111208', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111209', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111210', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111211', '001', '4009020', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111212', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111300', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111400', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111401', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111402', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111403', '001', '4001014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111404', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111405', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111406', '001', '4001014', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111407', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111408', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111409', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111410', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111411', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111412', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111413', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111414', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111415', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111416', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111500', '001', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111501', '001', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111502', '001', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111503', '001', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111504', '001', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111505', '001', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111506', '001', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111507', '001', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111508', '001', '4009028', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120101', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120102', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120103', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120104', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120105', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120106', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120107', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120108', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120109', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120110', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120111', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120112', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120113', '001', '4001025.2', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120135', '001', '4009024', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120136', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120200', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120201', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120301', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120302', '001', '4001018', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120303', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120304', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120305', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160101', '001', '4001012', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160102', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160103', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160104', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160105', '001', '202201', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170101', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170102', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170103', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170104', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170105', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170106', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170107', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170108', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170109', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170110', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170111', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170112', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170113', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170114', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170115', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170116', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170117', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170118', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170119', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170120', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170121', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170122', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170123', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170124', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170125', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170126', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170127', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170128', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170129', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170130', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170131', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170132', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170133', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170134', '001', '4007011', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170135', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18220203', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18260108', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '210000', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220000', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220201', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220202', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230100', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230101', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230200', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230300', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230400', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '240000', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '250000', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260000', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260001', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260002', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260003', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260004', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260005', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260006', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260007', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260008', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260009', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260010', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260011', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260012', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260013', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260014', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260015', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260016', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260017', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260018', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260019', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260020', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260021', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260022', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260023', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260024', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260025', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260026', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260027', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260028', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260029', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260030', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260031', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260032', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260033', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260034', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260035', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260036', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260037', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260038', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260039', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260040', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260041', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260042', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260043', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260044', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260045', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260046', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260047', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260048', '001', '4001021', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260049', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260050', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260051', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260052', '001', '4009017', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260053', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260054', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260055', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260056', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260057', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260058', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260101', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260102', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260103', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260104', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260105', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260106', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260107', '001', '4001026', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260108', '001', '403510', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260109', '001', '403510', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260110', '001', '4003501', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260111', '001', '403510', 'C', 'O', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.4', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.5', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.6', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.7', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.8', '002', '101301', 'D', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110101', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110102', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110103', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110104', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110105', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110106', '002', '4002025.1', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110107', '002', '4002025.1', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110108', '002', '4002025.2', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110201', '002', '4002011.1', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110202', '002', '4002011.2', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110203', '002', '4002011.3', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110204', '002', '4002011.1', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110300', '002', '4002021', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110301', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110302', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110303', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110400', '002', '4002015', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110401', '002', '4002015', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110402', '002', '4002015', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110403', '002', '4002015', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110501', '002', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110502', '002', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110503', '002', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110504', '002', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110505', '002', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110600', '002', '4002013', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110601', '002', '4002016', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110602', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110603', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110604', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110605', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110606', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110607', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110608', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110700', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110701', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110702', '002', '4002022', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110703', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110704', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110705', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110706', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110707', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110708', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110709', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110800', '002', '4002022', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110801', '002', '4002022', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110802', '002', '4002022', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110900', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110901', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110902', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110903', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '110904', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111000', '002', '4002023', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111001', '002', '4002023', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111100', '002', '4002025.2', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111200', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111201', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111202', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111203', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111204', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111205', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111206', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111207', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111208', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111209', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111210', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111211', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111212', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111300', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111400', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111401', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111402', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111403', '002', '4002014', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111404', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111405', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111406', '002', '4002014', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111407', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111408', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111409', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111410', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111411', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111412', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111413', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111414', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111415', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111416', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111500', '002', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111501', '002', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111502', '002', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111503', '002', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111504', '002', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111505', '002', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111506', '002', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111507', '002', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '111508', '002', '4009028', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120101', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120102', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120103', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120104', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120105', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120106', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120107', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120108', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120109', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120110', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120111', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120112', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120113', '002', '4002025.2', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120135', '002', '4009024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120136', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120200', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120201', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120301', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120302', '002', '4002017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120303', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120304', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '120305', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160101', '002', '4002012', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160102', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160103', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160104', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '160105', '002', '202201', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170101', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170102', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170103', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170104', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170105', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170106', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170107', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170108', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170109', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170110', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170111', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170112', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170113', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170114', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170115', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170116', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170117', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170118', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170119', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170120', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170121', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170122', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170123', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170124', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170125', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170126', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170127', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170128', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170129', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170130', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170131', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170132', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170133', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170134', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '170135', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18220203', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '18260108', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '210000', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220000', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220201', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '220202', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230100', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230101', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230200', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230300', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '230400', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '240000', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '250000', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260000', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260001', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260002', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260003', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260004', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260005', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260006', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260007', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260008', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260009', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260010', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260011', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260012', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260013', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260014', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260015', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260016', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260017', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260018', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260019', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260020', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260021', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260022', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260023', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260024', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260025', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260026', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260027', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260028', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260029', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260030', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260031', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260032', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260033', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260034', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260035', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260036', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260037', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260038', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260039', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260040', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260041', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260042', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260043', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260044', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260045', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260046', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260047', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260048', '002', '4002020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260049', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260050', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260051', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260052', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260053', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260054', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260055', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260056', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260057', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260058', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260101', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260102', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260103', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260104', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260105', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260106', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260107', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260108', '002', '403510', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260109', '002', '403510', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260110', '002', '4003501', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260111', '002', '403510', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '260112', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '290039', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '310000', '002', '204303', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '510502', '002', '4002024', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600001', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600002', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600003', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600004', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600005', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600006', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600007', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600008', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600009', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600010', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '600011', '002', '4009020', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700001', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700002', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700003', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700005', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '700006', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '80', '002', '4002011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800001', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800002', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800003', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800004', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800005', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800006', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800007', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800008', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800009', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800010', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800011', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800012', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800013', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800014', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800015', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800016', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800017', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800018', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800019', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '800020', '002', '403511', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '81', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '82', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '83', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '84', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '85', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '86', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900001', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900002', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900003', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900004', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900005', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900006', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900007', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900008', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900009', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900010', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900011', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900012', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900013', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900014', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900015', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900016', '002', '4007011', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900017', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900018', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900019', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '900020', '002', '4001026', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '91', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '92', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '93', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '94', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '95', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '96', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '97', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '98', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.1', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.2', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.3', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.4', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.5', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.6', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.7', '002', '4009017', 'C', 'I', 'T', '02');
insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '99.8', '002', '4009017', 'C', 'I', 'T', '02');


select * from opt_assign where pb_cmp_cd='1' and op_hn='2016013999'

CREATE view V_FIN_BCAR
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_doc_date,
        fn_doc_no,
        op_hn_local,
        op_hn,
        pt_name,
        FN_PAID,
        FN_DISC,
        FN_SEND1,
        FN_SEND2,
        FN_SEND3,
        FN_PAY_CD,
        FN_PAY_DES,
        AR_CD,
        IP_AN,
        FN_DOC_DES,
        IDX_HNO,
        PB_NOW,
        FN_PAY
    )AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_date,
    a.fn_doc_no,
    b.op_hn_local,
    a.op_hn,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS pt_name,
    (
    SELECT
        sum(FN_PAID_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_PAID,
    (
    SELECT
        sum(FN_DISC_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_DISC,
    (
    CASE
        WHEN a.POSTARBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    ) AS FN_SEND1,
    (
    CASE
        WHEN a.POSTARBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    )AS FN_SEND2,
    (
    CASE
        WHEN a.POSTARBC_STS=''
        THEN 'ยังไม่ได้ส่ง'
        ELSE 'ส่งแล้ว'
    END
    ) AS FN_SEND3,
    a.fn_pay_cd,
    e.fn_pay_des,
    a.AR_CD,
    a.IP_AN,
    d.FN_DOC_DES,
    a.IDX_HNO,
    a.PB_NOW,
    (
        (
        SELECT
            sum(FN_PAID_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
        +
        (
        SELECT
            sum(FN_DISC_AMT)   ไ
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
    ) AS FN_PAY
FROM fnt_recept_head a
LEFT JOIN
    opm_pt_local b ON(b.PB_CMP_CD=a.PB_CMP_CD
    AND b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    FNM_DOCUMENT_TYPE d ON(d.FN_DOC_TYPE=a.fn_doc_type)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
WHERE a.FN_PAY_STS<>'CANCEL'


select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2015118882' and op_vt_date='2016-02-29' --and fn_cd='110103'
and pb_modu_cd='PHAR'--group by fn_cd

select fn_cd, sum(fn_amt) from fnt_op_keep where pb_cmp_cd='1' and op_hn='2015118882' and op_vt_date='2016-02-29' and op_vt_no=1011 and op_asgn_no=1242 and fn_cd='110103' group by fn_cd

select fn_cd, sum(fn_amt) from fnt_op_keep where pb_cmp_cd='1' and op_hn='2015115846' and op_vt_date='2016-03-01' and  fn_cd='110103' group by fn_cd

2015115846


select * from syscat.views where viewname='V_FIN_BCAR';


drop view V_FIN_BCAR;

CREATE view V_FIN_BCAR
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_doc_date,
        fn_doc_no,
        op_hn_local,
        op_hn,
        pb_pfx_des,
        op_name,
        op_sname,
        pt_name,
        FN_PAID,
        FN_DISC,
        FN_SEND1,
        FN_SEND2,
        FN_SEND3,
        FN_PAY_CD,
        FN_PAY_DES,
        AR_CD,
        IP_AN,
        FN_DOC_DES,
        IDX_HNO,
        PB_NOW,
        FN_PAY
    )AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_date,
    a.fn_doc_no,
    b.op_hn_local,
    a.op_hn,
    c.pb_pfx_des,
    c.op_name,
    c.op_sname,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS pt_name,
    (
    SELECT
        sum(FN_PAID_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_PAID,
    (
    SELECT
        sum(FN_DISC_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_DISC,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    ) AS FN_SEND1,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    )AS FN_SEND2,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'ยังไม่ได้เข้าบัญชี'
        ELSE 'เข้าบัญชีแล้ว'
    END
    ) AS FN_SEND3,
    a.fn_pay_cd,
    e.fn_pay_des,
    a.AR_CD,
    a.IP_AN,
    d.FN_DOC_DES,
    a.IDX_HNO,
    a.PB_NOW,
    (
        (
        SELECT
            sum(FN_PAID_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
        +
        (
        SELECT
            sum(FN_DISC_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
    ) AS FN_PAY
FROM fnt_recept_head a
LEFT JOIN
    opm_pt_local b ON(b.PB_CMP_CD=a.PB_CMP_CD
    AND b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    FNM_DOCUMENT_TYPE d ON(d.FN_DOC_TYPE=a.fn_doc_type)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
WHERE a.FN_PAY_STS<>'CANCEL'


select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='2015035874';


select * from ConnectAccount;


select * from FNM_BC_CODE

select * from V_FIN_BCAR

select * from fnt_recept_head where pb_cmp_cd='1' and fn_doc_no='2015035405';

select * from V_FIN_BCAR where pb_cmp_cd='1' and POSTARBC_STS='N' and fn_doc_type='002' and (fn_doc_date between '2015-10-01 00:00:00' and '2015-10-31 23:59:59');

select * from FNT_RECEPT_HEAD

select * from ConnectAccount;

select  * from PBM_CMP;

select * from SCM_USER_DETAIL where pb_user='341299';


drop view BC_VIEW;

create view BC_VIEW(PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts, FN_CD, FN_PAID)
as
SELECT
    a.PB_CMP_CD,
    a.fn_doc_no,
    a.fn_doc_type,
    b.IO_STS,
    b.bc_cd,
    b.cb_sts,
    b.FN_CD,
    sum(a.FN_PAID_AMT) AS FN_PAID
FROM fnt_recept_detail a
INNER JOIN
    fnt_recept_head c ON(c.FN_DOC_NO=a.fn_doc_no
    AND c.FN_DOC_TYPE=a.fn_doc_type
    AND c.PB_CMP_CD=a.PB_CMP_CD)
INNER JOIN
    BCARTransform b ON(a.FN_CD=b.FN_CD
    --AND a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_type=b.fn_doc_type
    AND b.sts='T')
--WHERE a.fn_doc_no='2016019688'
--    AND a.fn_doc_type='002'
--    AND a.PB_CMP_CD='1'
--    AND b.IO_STS='O'
GROUP BY a.PB_CMP_CD,
    a.fn_doc_no,
    a.fn_doc_type,
    b.IO_STS,
    b.bc_cd,
    b.cb_sts,
    b.FN_CD
--ORDER BY b.bc_CD,
--    b.CB_STS desc


select * from BCAR

select distinct bc_cd
 from BCARTransform where cb_sts='D';

select * from BCARTransform where cb_sts='D' and bc_cd='4002012';

select PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts, FN_PAID, fn_cd from BC_VIEW
--select PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts, FN_CD, FN_PAID from BC_VIEW
where fn_doc_no='2016019708' AND fn_doc_type='002' AND PB_CMP_CD='1'AND IO_STS='O'
--group by PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts
order by fn_cd, cb_sts desc

select PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts, sum(FN_PAID) from BC_VIEW
where fn_doc_no='2015000001' AND fn_doc_type='002' AND PB_CMP_CD='1'AND IO_STS='O'
group by PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts
order by bc_cd, cb_sts desc

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_vt_date='2015-06-10' and fn_doc_type='002'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_vt_date='2015-06-10' and fn_doc_type='002'

update FNT_RECEPT_HEAD set postbc_sts='', fn_vat=7 where pb_cmp_cd='1' and op_vt_date='2015-06-10' and fn_doc_type='002';

select PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts, sum(FN_PAID) as FN_PAID from BC_VIEW w
here fn_doc_no='2016001161' AND fn_doc_type='002' AND PB_CMP_CD='2'AND IO_STS='O' group by PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts order by bc_cd, cb_sts desc


select * from BCARTransform

select * from fnt_recept_head where fn_doc_no='2016001161' and PB_CMP_CD='2';

SELECT
    a.PB_CMP_CD,
    a.fn_doc_no,
    a.fn_doc_type,
    b.IO_STS,
    b.bc_cd,
    b.cb_sts,
    b.FN_CD,
    sum(a.FN_PAID_AMT) AS FN_PAID
FROM fnt_recept_detail a
INNER JOIN
    fnt_recept_head c ON(c.FN_DOC_NO=a.fn_doc_no
    AND c.FN_DOC_TYPE=a.fn_doc_type
    AND c.PB_CMP_CD=a.PB_CMP_CD)
INNER JOIN
    BCARTransform b ON(a.FN_CD=b.FN_CD
    --AND a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_type=b.fn_doc_type
    AND b.sts='T')
WHERE a.fn_doc_no='2016001161'
    AND a.fn_doc_type='002'
    AND a.PB_CMP_CD='2'
    AND b.IO_STS='O'
GROUP BY a.PB_CMP_CD,
    a.fn_doc_no,
    a.fn_doc_type,
    b.IO_STS,
    b.bc_cd,
    b.cb_sts,
    b.FN_CD
--ORDER BY b.bc_CD,
--    b.CB_STS desc


select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2016003587' and fn_doc_type='002';

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2016003745' and fn_doc_type='002';

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2016003827' and fn_doc_type='002';

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2016003637' and fn_doc_type='002';

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2016003636' and fn_doc_type='002';

update FNT_RECEPT_HEAD set postbc_sts='', postbc_pb_user='', postbc_pb_now = null where pb_cmp_cd='1' and ip_an='2016003587' and fn_doc_type='002';

update FNT_RECEPT_HEAD set postbc_sts='', postbc_pb_user='', postbc_pb_now = null where pb_cmp_cd='1' and ip_an='2016003745' and fn_doc_type='002';

update FNT_RECEPT_HEAD set postbc_sts='', postbc_pb_user='', postbc_pb_now = null where pb_cmp_cd='1' and ip_an='2016003827' and fn_doc_type='002';

update FNT_RECEPT_HEAD set postbc_sts='', postbc_pb_user='', postbc_pb_now = null where pb_cmp_cd='1' and ip_an='2016003637' and fn_doc_type='002';

update FNT_RECEPT_HEAD set postbc_sts='', postbc_pb_user='', postbc_pb_now = null where pb_cmp_cd='1' and ip_an='2016003636' and fn_doc_type='002';


select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='2016020995' and fn_doc_type='002';

update FNT_RECEPT_HEAD set postbc_sts='', postbc_pb_user='', postbc_pb_now = null where pb_cmp_cd='1' and fn_doc_no='2016020995' and fn_doc_type='002';

update FNT_RECEPT_HEAD set postbc_sts='', postbc_pb_user='', postbc_pb_now = null where pb_cmp_cd='1' and fn_doc_no='2016020771' and fn_doc_type='002';

update FNT_RECEPT_HEAD set postbc_sts='', postbc_pb_user='', postbc_pb_now = null where pb_cmp_cd='1' and fn_doc_no='2016020965' and fn_doc_type='002';

update FNT_RECEPT_HEAD set postbc_sts='', postbc_pb_user='', postbc_pb_now = null where pb_cmp_cd='2' and fn_doc_no='2016001486' and fn_doc_type='002';


select * from syscat.views where viewname='V_FIN_BCAR';

select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='1993034312'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='1993034312'


select * from syscat.views where viewname='V_FIN_BCAR';

CREATE view V_FIN_BCAR
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_doc_date,
        fn_doc_no,
        op_hn_local,
        op_hn,
        pb_pfx_des,
        op_name,
        op_sname,
        pt_name,
        FN_PAID,
        FN_DISC,
        FN_SEND1,
        FN_SEND2,
        FN_SEND3,
        FN_PAY_CD,
        FN_PAY_DES,
        AR_CD,
        AR_des,
        IP_AN,
        FN_DOC_DES,
        IDX_HNO,
        PB_NOW,
        FN_PAY
    )AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_date,
    a.fn_doc_no,
    b.op_hn_local,
    a.op_hn,
    c.pb_pfx_des,
    c.op_name,
    c.op_sname,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS pt_name,
    (
    SELECT
        sum(FN_PAID_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_PAID,
    (
    SELECT
        sum(FN_DISC_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_DISC,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    ) AS FN_SEND1,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    )AS FN_SEND2,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'ยังไม่ได้เข้าบัญชี'
        ELSE 'เข้าบัญชีแล้ว'
    END
    ) AS FN_SEND3,
    a.fn_pay_cd,
    e.fn_pay_des,
    a.AR_CD,
    f.name1 as AR_des,
    a.IP_AN,
    d.FN_DOC_DES,
    a.IDX_HNO,
    a.PB_NOW,
    (
        (
        SELECT
            sum(FN_PAID_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
        +
        (
        SELECT
            sum(FN_DISC_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
    ) AS FN_PAY
FROM fnt_recept_head a
LEFT JOIN
    opm_pt_local b ON(b.PB_CMP_CD=a.PB_CMP_CD
    AND b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    FNM_DOCUMENT_TYPE d ON(d.FN_DOC_TYPE=a.fn_doc_type)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
left join
    bcar f on (f.code=a.ar_cd)
WHERE a.FN_PAY_STS<>'CANCEL'

drop view V_FIN_BCAR_OPD;

CREATE view V_FIN_BCAR_OPD
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_doc_date,
        fn_doc_no,
        OP_VT_DATE,
        Start_date,
        end_date,
        op_hn_local,
        op_hn,
        pb_pfx_des,
        op_name,
        op_sname,
        pt_name,
        FN_PAID,
        FN_DISC,
        FN_SEND1,
        FN_SEND2,
        FN_SEND3,
        FN_PAY_CD,
        FN_PAY_DES,
        AR_CD,
        AR_des,
        IP_AN,
        FN_DOC_DES,
        IDX_HNO,
        PB_NOW,
        FN_PAY
    )AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_date,
    a.fn_doc_no,
    a.OP_VT_DATE,
    a.OP_VT_DATE as Start_date,
    a.OP_VT_DATE as end_date,
    b.op_hn_local,
    a.op_hn,
    c.pb_pfx_des,
    c.op_name,
    c.op_sname,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS pt_name,
    (
    SELECT
        sum(FN_PAID_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_PAID,
    (
    SELECT
        sum(FN_DISC_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_DISC,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    ) AS FN_SEND1,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    )AS FN_SEND2,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'ยังไม่ได้เข้าบัญชี'
        ELSE 'เข้าบัญชีแล้ว'
    END
    ) AS FN_SEND3,
    a.fn_pay_cd,
    e.fn_pay_des,
    a.AR_CD,
    f.name1 as AR_des,
    a.IP_AN,
    d.FN_DOC_DES,
    a.IDX_HNO,
    a.PB_NOW,
    (
        (
        SELECT
            sum(FN_PAID_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
        +
        (
        SELECT
            sum(FN_DISC_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
    ) AS FN_PAY
FROM fnt_recept_head a
LEFT JOIN
    opm_pt_local b ON(b.PB_CMP_CD=a.PB_CMP_CD
    AND b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    FNM_DOCUMENT_TYPE d ON(d.FN_DOC_TYPE=a.fn_doc_type)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
left join
    bcar f on (f.code=a.ar_cd)
WHERE a.FN_PAY_STS<>'CANCEL' and a.IP_AN=''



CREATE view V_FIN_BCAR_IPD
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_doc_date,
        fn_doc_no,
        OP_VT_DATE,
        Start_date,
        end_date,
        op_hn_local,
        op_hn,
        pb_pfx_des,
        op_name,
        op_sname,
        pt_name,
        FN_PAID,
        FN_DISC,
        FN_SEND1,
        FN_SEND2,
        FN_SEND3,
        FN_PAY_CD,
        FN_PAY_DES,
        AR_CD,
        AR_des,
        IP_AN,
        FN_DOC_DES,
        IDX_HNO,
        PB_NOW,
        FN_PAY
    )AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_date,
    a.fn_doc_no,
    g.ip_adm_date as OP_VT_DATE,
    g.ip_adm_date as Start_date,
    g.ip_dischr_date as end_date,
    b.op_hn_local,
    a.op_hn,
    c.pb_pfx_des,
    c.op_name,
    c.op_sname,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS pt_name,
    (
    SELECT
        sum(FN_PAID_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_PAID,
    (
    SELECT
        sum(FN_DISC_AMT)
    FROM FNT_RECEPT_DETAIL
    WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
        AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
        AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
    ) AS FN_DISC,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    ) AS FN_SEND1,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'N'
        ELSE 'Y'
    END
    )AS FN_SEND2,
    (
    CASE
        WHEN a.POSTBC_STS=''
        THEN 'ยังไม่ได้เข้าบัญชี'
        ELSE 'เข้าบัญชีแล้ว'
    END
    ) AS FN_SEND3,
    a.fn_pay_cd,
    e.fn_pay_des,
    a.AR_CD,
    f.name1 as AR_des,
    a.IP_AN,
    d.FN_DOC_DES,
    a.IDX_HNO,
    a.PB_NOW,
    (
        (
        SELECT
            sum(FN_PAID_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
        +
        (
        SELECT
            sum(FN_DISC_AMT)
        FROM FNT_RECEPT_DETAIL
        WHERE FNT_RECEPT_DETAIL.FN_DOC_TYPE=a.FN_DOC_TYPE
            AND FNT_RECEPT_DETAIL.FN_DOC_NO=a.fn_doc_no
            AND FNT_RECEPT_DETAIL.pb_cmp_cd=a.PB_CMP_CD
        )
    ) AS FN_PAY
FROM fnt_recept_head a
LEFT JOIN
    opm_pt_local b ON(b.PB_CMP_CD=a.PB_CMP_CD
    AND b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt c ON(c.op_hn=a.op_hn)
LEFT JOIN
    FNM_DOCUMENT_TYPE d ON(d.FN_DOC_TYPE=a.fn_doc_type)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
left join
    bcar f on (f.code=a.ar_cd)
left join IPT_VISIT g on (g.ip_cmp_cd=a.pb_cmp_cd and a.IP_AN=g.ip_an)
--left join IPT_VISIT g on (g.ip_cmp_cd=a.pb_cmp_cd and g.op_hn=a.op_hn and g.op_vt_date=a.op_vt_date
--and g.op_vt_no=a.op_vt_no and g.op_asgn_date=a.op_asgn_date and g.op_asgn_no=a.op_asgn_no)
WHERE a.FN_PAY_STS<>'CANCEL' and a.IP_AN<>''

select * from IPT_VISIT

select * from fnt_recept_head


select * from PBM_ICD9 where pb_icd9_cd='062'

update PBM_ICD9 set pb_icd9_cd='062-no' where idx_no=3728;

select * from fnt_recept_head where pb_cmp_cd='1' and fn_doc_date='2016-09-27' and fn_doc_no='2016000070'

update fnt_recept_head set postbc_sts='', postbc_pb_user='', postbc_pb_now=null where pb_cmp_cd='1' and fn_doc_date='2016-09-27' and fn_doc_no='2016000070' and fn_doc_type='009';

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_date='2016-09-27' and fn_doc_no='2016000070' and fn_doc_type='009';

update fnt_recept_detail set fn_paid_amt=49500 where pb_cmp_cd='1' and fn_doc_date='2016-09-27' and fn_doc_no='2016000070' and fn_doc_type='009';

17194598

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='009';

select * from opd_claim_p1_uc where

select * from syscat.views where viewname='OPD_CLAIM_P1_UC'

select * from syscat.views where viewname='OPD_CLAIM_P1_SS'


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
    '11583 ??????????,??.' AS hcode,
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
    '11583 ??????????,??.' AS hmain,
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
    
select * from opd_claim_p1_uc where hn='2016071301' and pb_cmp_cd='2' and fn_doc_type='003' and fn_doc_no='2016016502';



SELECT
    a.IP_DATE AS TransDate,
    a.ip_an AS EpisodeNo,
    b.ip_ward_des AS WardDesc,
    a.IP_ADM AS Admit_Flag,
    a.IP_DISCHR AS Discharge_Flag,
    a.IP_ADM-a.IP_DISCHR AS Bal_Flag ,
    CASE
        WHEN (IP_DISCHR_DATE is null)
        AND
        (
            date(IP_ADM_DATE)<a.IP_DATE
        )
        THEN 24
        WHEN (IP_DISCHR_DATE is null)
        AND IP_ADM_DATE>timestamp(a.IP_DATE,'00:00:00')
        THEN Hour(timestamp(a.IP_DATE,'23:59:59')-IP_ADM_DATE)
        WHEN (date(IP_ADM_DATE)<a.IP_DATE)
        AND
        (
            a.IP_DISCHR_DATE is not null
        )
        THEN Hour(a.IP_DISCHR_DATE-timestamp(a.IP_DATE,'00:00:00'))
        WHEN (a.IP_ADM_DATE>=timestamp(a.IP_DATE,'00:00:00'))
        AND
        (
            a.IP_DISCHR_DATE<=timestamp(a.IP_DATE,'23:59:59')
        )
        THEN Hour(a.IP_DISCHR_DATE-a.IP_ADM_DATE)
    END
    PatientHours,
    a.ip_adm_to_rm AS Wardcode ,
    b.ip_ward_des AS LocationDesc,
    a.op_hn,
    e.pb_natl_des AS Nation,
    a.ip_adm_to_dep AS DeptGroupCode ,
    i.pb_dep_des AS DeprGroupDesc,
    f.pb_prov_des AS Province,
    CASE
        WHEN rtrim(d.pb_ctry_cd)='99'
        THEN 'Thailand'
        ELSE 'International'
    END AS NationGroup,
    ' ' AS SpecDesc ,
    g.pb_pfx_des||' '||g.em_name||' '||g.em_sname AS CareProvider,
    year(current_timestamp-d.op_birth) AS AgeRange,
    CASE
        WHEN a.IP_OLDNEW_STS='N'
        THEN 'New'
        ELSE 'Old'
    END AS PatientStatus ,
    d.op_sex AS Gender,
    a.ip_adm_date AS TRAN_Start,
    a.ip_dischr_date AS TRAN_End
FROM IPT_ROOM_STATISTIC a
LEFT JOIN
    IPM_WARD b ON a.ip_cmp_cd=b.pb_cmp_cd
    AND a.ip_adm_to_ward=b.ip_ward_cd
LEFT JOIN
    OPM_PT d ON a.op_hn=d.op_hn
LEFT JOIN
    PBM_NATL e ON d.pb_natl_cd=e.pb_natl_cd
LEFT JOIN
    pbm_depart i ON a.ip_cmp_cd=i.pb_dep_cmp_cd
    AND a.ip_adm_to_dep=i.pb_dep_cd
LEFT JOIN
    PBM_PROV f ON d.pb_prov_cd=f.pb_prov_cd
    AND d.pb_ctry_cd=f.pb_ctry_cd
LEFT JOIN
    emm_employee g ON a.ip_cmp_cd=g.em_cmp_cd
    AND a.ip_att_dr1=g.em_cd
WHERE a.ip_cmp_cd='1'
    AND a.IP_DATE = '2014-02-04'
ORDER BY a.ip_cmp_cd,
    a.ip_adm_to_ward,
    a.ip_adm_to_rm
    
select * from table(F_FIN1('1', date('2016-01-04'), date('2016-01-04')))  order by Company,OrdStartDate

select * from PBM_DEPART

select * from EMM_EMPLOYEE where em_type='E' and pb_dep_cd='101'


select * from opm_pt where pb_pfx_des='เด็กชาย';

update opm_pt set op_birth='2001-01-01 00:00:00' where op_hn='00000956'

update opm_pt set pb_pfx_des='เด็กชาย' where op_hn='00000956'

select * from PBM_PFX where pb_pfx_des like '%เด็ก%'

select * from PBM_PFX where pb_pfx_des like '%นาง%'

select * from PBM_PFX where pb_pfx_des like '%M%'

select * from PBM_PFX where pb_pfx_des like '%G%'

select pb_pfx_des, timestampdiff(256,  char(current timestamp-op_birth)) from opm_pt where op_hn='00000246';

select pb_pfx_des||' '||op_name||'  '||op_sname as ptName  from opm_pt where op_hn='00000246';


select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2016107620' and op_vt_date='2016-09-30'

update FNT_RECEPT_HEAD set fn_pay_cd='1' where pb_cmp_cd='1' and op_hn='2016107620' and op_vt_date='2016-09-30';

select * from syscat.views where viewname='RPT_FIN_OPD_EXTRA_DOCNO1'

drop view rpt_fin_opd_extra_docno1;

CREATE view rpt_fin_opd_extra_docno1
    (
        FN_DOC_DATE,
        fn_doc_type,
        fn_doc_des,
        pb_now,
        pb_user_now,
        fn_doc_no,
        pb_cmp_cd,
        op_hn,
        pt_name,
        fn_paid_amt,
        fn_disc_amt,
        fn_total_amt,
        fn_pay_sts
    ) AS
SELECT
    a.FN_DOC_DATE,
    a.fn_doc_type,
    f.fn_doc_des,
    a.pb_now,
    a.pb_user_now,
    a.fn_doc_no,
    a.pb_cmp_cd,
    a.op_hn,
    rtrim(ltrim(b.op_name)) AS pt_name,
    (
    SELECT
        sum(fn_paid_amt+fn_disc_amt)
    FROM fnt_recept_detail
    WHERE fn_doc_no=a.fn_doc_no
        AND fn_doc_type=a.fn_doc_type
        AND pb_cmp_cd=a.pb_cmp_cd
    ) AS fn_paid_amt,
    (
    SELECT
        sum(fn_disc_amt)
    FROM fnt_recept_detail
    WHERE fn_doc_no=a.fn_doc_no
        AND fn_doc_type=a.fn_doc_type
        AND pb_cmp_cd=a.pb_cmp_cd
    ) AS fn_disc_amt,
    (
    SELECT
        sum(fn_paid_amt)
    FROM fnt_recept_detail
    WHERE fn_doc_no=a.fn_doc_no
        AND fn_doc_type=a.fn_doc_type
        AND pb_cmp_cd=a.pb_cmp_cd
    ) AS fn_total_amt, --(select sum(fn_paid_amt+fn_disc_amt) from fnt_recept_detail
    --where fn_doc_no=a.fn_doc_no and fn_doc_type=a.fn_doc_type) as fn_paid_amt,
    --(select sum(fn_disc_amt) from fnt_recept_detail
    --where fn_doc_no=a.fn_doc_no and fn_doc_type=a.fn_doc_type) as fn_disc_amt,
    --(select sum(fn_paid_amt) from fnt_recept_detail
    --where fn_doc_no=a.fn_doc_no and fn_doc_type=a.fn_doc_type) as fn_total_amt,
    a.fn_pay_sts
FROM fnt_recept_head a
LEFT JOIN
    fnm_extra b ON(b.op_hn=a.op_hn
    AND b.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    scm_user_detail c ON(c.pb_user=a.pb_user_now
    AND c.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    fnm_document_type f ON(f.fn_doc_type=a.fn_doc_type)
    
    
select * from BCARTransform


SELECT 'insert into BCARTransform(pb_cmp_cd,  fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('''||
'1'', '''||fn_cd||''', '''||fn_doc_type||''', '''||bc_cd||''', '''||cb_sts||''', '''||io_sts||''', ''T'', '''||bc_book_cd||''');'
FROM BCARTransform

select * from OPM_PT where op_hn='2017020517'

select * from OPM_PT where op_hn='2017020518'

update OPM_PT set op_card_sts='' where op_hn='2017020517'

select * from OPM_PT_LOCAL where op_hn_local='2017008566' and pb_cmp_cd='1'

select * from OPM_PT_LOCAL where op_hn_local='2017008561' and pb_cmp_cd='1'

update OPM_PT_LOCAL set op_card_sts='NORMAL' where op_hn_local='2017008566' and pb_cmp_cd='1'    --390193

select * from opm_pt where

select * from syscat.views where viewname='V_EXTRAACC_HEAD'

CREATE view v_extraacc_head
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        op_name,
        PB_INOUT,
        fn_doc_type,
        fn_doc_no,
        fn_doc_date,
        pb_rec_des,
        fn_doc_des,
        ar_name,
        pb_user_now,
        op_vt_no,
        op_vt_date,
        pb_user_last,
        fn_pay_sts,
        op_asgn_no,
        op_asgn_date,
        pb_now
    ) AS
SELECT DISTINCT
    rh.pb_cmp_cd,
    a.op_hn,
    a.op_hn_local,
    a.op_name,
    rh.PB_INOUT,
    rh.fn_doc_type,
    rh.fn_doc_no,
    rh.fn_doc_date,
    rs.pb_rec_des,
    dt.fn_doc_des,
    rtrim(ltrim(ar.firstname ||' '|| ar.name1)) AS ar_name,
    rh.pb_user_now,
    rh.op_vt_no,
    rh.op_vt_date,
    rh.pb_user_last,
    rh.fn_pay_sts,
    rh.op_asgn_no,
    rh.op_asgn_date,
    rh.pb_now
FROM fnt_recept_head rh
LEFT JOIN
    fnm_extraacc a ON(a.op_hn=rh.op_hn
    AND a.pb_cmp_cd=rh.pb_cmp_cd
    AND a.PB_INOUT=rh.PB_INOUT)
LEFT JOIN
    opt_assign ass ON(ass.op_hn=rh.op_hn
    AND ass.op_vt_date=rh.op_vt_date
    AND ass.op_vt_no=rh.op_vt_no
    AND ass.pb_cmp_cd=rh.pb_cmp_cd)
LEFT JOIN
    pbm_record_status rs ON(rs.pb_rec_cd=rh.fn_pay_sts)
LEFT JOIN
    fnm_document_type dt ON(dt.fn_doc_type=rh.fn_doc_type)
LEFT JOIN
    BCAR ar ON (ar.code=rh.ar_cd)
    
select * from fnm_extraacc where op_hn='2017000120'

update fnm_extraacc set op_name='ข้าวสารพาเลซ  จำกัด' where op_hn='2017000120'