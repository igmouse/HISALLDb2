                              --
-- ER/Studio 7.1 SQL Code Generation
-- Company :      KHS
-- Project :      DATA MODEL
-- Author :       KHS
--
-- Date Created : Friday, October 07, 2011 15:35:43
-- Target DBMS : IBM DB2 UDB 8.x
--

--CREATE DISTINCT TYPE DB2SECURITYLABEL AS VARCHAR(128) WITH COMPARISONS
--;

--
-- TABLE: FNT_RECEPT_DETAIL
--

drop table FNT_RECEPT_DETAIL;
drop table FNT_RECEPT_HEAD;
drop table FNT_RECEPT_DETAIL_IPD;
drop table FNT_RECEPT_DETAIL_OPD;
drop table FNT_OP_KEEP;

CREATE TABLE FNT_OP_KEEP(
    RECNO               BIGINT         GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, CACHE 20),
    PB_CMP_CD           VARCHAR(20)    NOT NULL,
    FN_TRN_DATE         DATE           NOT NULL WITH DEFAULT CURRENT DATE,
    FN_TRN_TIME         TIME           NOT NULL WITH DEFAULT CURRENT TIME,
    OP_VT_DATE          DATE           NOT NULL,
    OP_VT_NO            INTEGER        NOT NULL,
    OP_ASGN_DATE        DATE           NOT NULL,
    OP_ASGN_NO          INTEGER        NOT NULL,
    OP_HN               VARCHAR(20)    NOT NULL,
    PB_DEP_CD           VARCHAR(20)    NOT NULL WITH DEFAULT '',
    PB_DEP_CMP_CD       VARCHAR(20)    NOT NULL,
    FN_CD               VARCHAR(20)    NOT NULL,
    FN_REF_NO           VARCHAR(20)    WITH DEFAULT '',
    FN_AMT              DOUBLE         WITH DEFAULT 0,
    FN_DISC_PERC        INTEGER        WITH DEFAULT 0,
    FN_DISC_TYPE        VARCHAR(20)    WITH DEFAULT '',
    FN_DISC_AMT         DOUBLE         WITH DEFAULT 0,
    FN_AMT_REAL         DOUBLE         WITH DEFAULT 0,
    FN_PAY_STS          VARCHAR(20)    WITH DEFAULT '',
    FN_REPT_NO          CHAR(10)       WITH DEFAULT '',
    FN_PAY_DATE         TIMESTAMP,
    DR_CMP_CD           VARCHAR(20)    WITH DEFAULT '',
    DR_CD               VARCHAR(20)    WITH DEFAULT '',
    FN_PAID_STS         CHAR(1)        WITH DEFAULT '',
    FN_PAID_FLG         CHAR(1)        WITH DEFAULT '',
    FN_AMT_ROUND        DOUBLE         WITH DEFAULT 0,
    FN_DISC_ROUND       DOUBLE         WITH DEFAULT 0,
    FN_STS              CHAR(1)        WITH DEFAULT '',
    FN_TRF_STS          VARCHAR(20)    WITH DEFAULT '',
    FN_SERVCHR_PERC     DOUBLE         WITH DEFAULT 0,
    FN_SERVCHR_AMT      DOUBLE         WITH DEFAULT 0,
    FN_SERVCHR_TYPE     VARCHAR(20)    WITH DEFAULT '',
    FN_PAY_AMT          DOUBLE         WITH DEFAULT 0,
    FN_BAL_AMT          DOUBLE         WITH DEFAULT 0,
    FN_PAID_AMT         DOUBLE         WITH DEFAULT 0,
    DR_WRK_TYPE         VARCHAR(20)    WITH DEFAULT '',
    DF_CD               VARCHAR(20)    WITH DEFAULT '',
    DF_AMT              DOUBLE         WITH DEFAULT 0,
    DF_STS              VARCHAR(20)    WITH DEFAULT '',
    PB_USER_CREATE      VARCHAR(20)    WITH DEFAULT '',
    PB_USER_LAST        VARCHAR(20)    WITH DEFAULT '',
    PB_USER_NOW         VARCHAR(20)    WITH DEFAULT '',
    PB_NOW              TIMESTAMP      WITH DEFAULT CURRENT TIMESTAMP,
    FN_REFER_DOC        VARCHAR(20)    WITH DEFAULT '',
    FN_REFER_DOC_NO     VARCHAR(20)    WITH DEFAULT '',
    FN_ARREAR_DOC_NO    VARCHAR(20)    WITH DEFAULT '',
    DF_REF_RECNO        BIGINT         WITH DEFAULT 0,
    FN_GFM_AMT          DOUBLE         WITH DEFAULT 0,
    PB_MODU_CD          VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_TYPE         VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_NO           VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_CD           VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_QTY          DOUBLE         WITH DEFAULT 0,
    CONSTRAINT PKFNT_OP_KEEP PRIMARY KEY (RECNO)
)
;



--
-- INDEX: IDX_FNT_OP_KEEP1
--

CREATE UNIQUE INDEX IDX_FNT_OP_KEEP1 ON FNT_OP_KEEP(PB_CMP_CD, OP_VT_NO, OP_VT_DATE, OP_ASGN_NO, OP_ASGN_DATE, RECNO)
;
--
-- INDEX: IDX_FNT_OP_KEEP2
--

CREATE INDEX IDX_FNT_OP_KEEP2 ON FNT_OP_KEEP(PB_CMP_CD, OP_HN, OP_VT_NO, OP_VT_DATE, OP_ASGN_NO, OP_ASGN_DATE)
;


CREATE TABLE FNT_RECEPT_DETAIL(
    IDX_DNO           BIGINT         GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, NO CACHE),
    PB_CMP_CD         VARCHAR(20)    NOT NULL,
    FN_DOC_DATE       DATE           NOT NULL,
    FN_DOC_NO         VARCHAR(10)    NOT NULL,
    FN_DOC_TYPE       VARCHAR(3)     NOT NULL,
    FN_CD             VARCHAR(10)    NOT NULL,
    FN_PAID_AMT       DOUBLE         WITH DEFAULT 0,
    FN_DISC_AMT       DOUBLE         WITH DEFAULT 0,
    FN_SERVCHR_AMT    DOUBLE         WITH DEFAULT 0,
    DF_STS            VARCHAR(20)    WITH DEFAULT '',
    FN_PAID_CD        VARCHAR(20)    WITH DEFAULT '',
    PB_USER_CREATE    VARCHAR(20)    WITH DEFAULT '',
    PB_USER_LAST      VARCHAR(20),
    PB_USER_NOW       VARCHAR(20),
    PB_NOW            TIMESTAMP      WITH DEFAULT CURRENT TIMESTAMP,
    CONSTRAINT PKFNT_RECEPT_DETAI PRIMARY KEY (IDX_DNO)
)
;

--
-- TABLE: FNT_RECEPT_DETAIL_IPD
--

CREATE TABLE FNT_RECEPT_DETAIL_IPD(
    IDX_NO            BIGINT         GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, CACHE 20),
    FN_CD             VARCHAR(20)    NOT NULL,
    REF_REC_NO        BIGINT         NOT NULL,
    OP_HN             VARCHAR(20)    NOT NULL,
    IP_AN             VARCHAR(20)    NOT NULL,
    OP_VT_NO          INTEGER,
    OP_VT_DATE        DATE,
    OP_ASGN_NO        INTEGER,
    OP_ASGN_DATE      DATE,
    FN_DOC_NO         VARCHAR(20)    NOT NULL,
    FN_PAY            DOUBLE         WITH DEFAULT 0,
    FN_DISC_AMT       DOUBLE         WITH DEFAULT 0,
    FN_SERVCHR_AMT    DOUBLE         WITH DEFAULT 0,
    FN_STS            VARCHAR(20)    WITH DEFAULT '',
    PB_CMP_CD         VARCHAR(20)    WITH DEFAULT '',
    DR_CD             VARCHAR(20)    WITH DEFAULT '',
    DF_CD             VARCHAR(20)    WITH DEFAULT '',
    DR_WRK_TYPE       VARCHAR(20)    WITH DEFAULT '',
    FN_DOC_TYPE       VARCHAR(3)     WITH DEFAULT '',
    DF_AMT            DOUBLE         WITH DEFAULT 0,
    DR_CMP_CD         VARCHAR(20)    WITH DEFAULT '',
    PB_MODU_CD        VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_TYPE       VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_NO         VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_CD         VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_QTY        DOUBLE         WITH DEFAULT 0,
    CONSTRAINT PKFNT_OP_KEEP_D_1 PRIMARY KEY (IDX_NO)
)
;

--
-- TABLE: FNT_RECEPT_DETAIL_OPD
--
CREATE TABLE FNT_RECEPT_DETAIL_OPD(
    IDX_NO            BIGINT         GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, CACHE 20),
    FN_CD             VARCHAR(20)    NOT NULL,
    REF_REC_NO        BIGINT         NOT NULL,
    OP_HN             VARCHAR(20),
    IP_AN             VARCHAR(20),
    OP_VT_NO          INTEGER,
    OP_VT_DATE        DATE,
    OP_ASGN_NO        INTEGER,
    OP_ASGN_DATE      DATE,
    FN_DOC_NO         VARCHAR(20)    NOT NULL,
    FN_PAY            DOUBLE         WITH DEFAULT 0,
    FN_DISC_AMT       DOUBLE         WITH DEFAULT 0,
    FN_SERVCHR_AMT    DOUBLE         WITH DEFAULT 0,
    FN_STS            VARCHAR(20)    WITH DEFAULT '',
    PB_CMP_CD         VARCHAR(20)    WITH DEFAULT '',
    DR_CD             VARCHAR(20)    WITH DEFAULT '',
    DF_CD             VARCHAR(20)    WITH DEFAULT '',
    DR_WRK_TYPE       VARCHAR(20)    WITH DEFAULT '',
    FN_DOC_TYPE       VARCHAR(3)     WITH DEFAULT '',
    DF_AMT            DOUBLE         WITH DEFAULT 0,
    DR_CMP_CD         VARCHAR(20)    WITH DEFAULT '',
    PB_MODU_CD        VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_TYPE       VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_NO         VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_CD         VARCHAR(20)    WITH DEFAULT '',
    PB_REQ_QTY        DOUBLE         WITH DEFAULT 0,
    CONSTRAINT PKFNT_OP_KEEP_D PRIMARY KEY (IDX_NO)
)
;



--
-- TABLE: FNT_RECEPT_HEAD
--

CREATE TABLE FNT_RECEPT_HEAD(
    IDX_HNO            BIGINT          GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, CACHE 20),
    PB_CMP_CD          VARCHAR(20)     NOT NULL,
    FN_DOC_DATE        DATE            NOT NULL,
    FN_DOC_NO          VARCHAR(10)     NOT NULL WITH DEFAULT '',
    FN_DOC_TYPE        VARCHAR(3)      NOT NULL,
    OP_HN              VARCHAR(20)     NOT NULL,
    OP_VT_DATE         DATE,
    OP_VT_NO           INTEGER         WITH DEFAULT 0,
    OP_ASGN_DATE       DATE,
    OP_ASGN_NO         INTEGER         WITH DEFAULT 0,
    IP_AN              VARCHAR(20)     WITH DEFAULT '',
    IP_AN_CMP_CD       VARCHAR(20)     WITH DEFAULT '',
    IP_RM_CD           VARCHAR(20)     WITH DEFAULT '',
    FN_TOTAL           DOUBLE          WITH DEFAULT 0,
    FN_PAID_STS        VARCHAR(20)     WITH DEFAULT '',
    PB_DEP_CD          VARCHAR(20)     WITH DEFAULT '',
    FN_DOC_STS         VARCHAR(20)     WITH DEFAULT '',
    PROCESS_STS        VARCHAR(20)     WITH DEFAULT '',
    PROCESS_DATE       TIMESTAMP,
    AR_CD              VARCHAR(20)     WITH DEFAULT '',
    FN_DISC_AMT        DOUBLE          WITH DEFAULT 0,
    OP_ASGN_STS        VARCHAR(20)     WITH DEFAULT '',
    FN_PAY_CD          VARCHAR(20)     NOT NULL WITH DEFAULT '',
    DF_DOC_NO          VARCHAR(20)     WITH DEFAULT '',
    DF_DOC_TYPE        VARCHAR(20)     WITH DEFAULT '',
    FN_DIAGNOSIS       VARCHAR(255)    WITH DEFAULT '',
    IP_RM_TYPE_CD      VARCHAR(20)     WITH DEFAULT '',
    USER_DOC_CANCEL    VARCHAR(20)     WITH DEFAULT '',
    DATE_DOC_CANCEL    TIMESTAMP,
    PROCESS_DATE2      TIMESTAMP,
    FN_PAID_DES        VARCHAR(70)     WITH DEFAULT '',
    FN_PAID_CD         VARCHAR(20)     WITH DEFAULT '',
    PB_USER_CREATE     VARCHAR(20)     WITH DEFAULT '',
    PB_USER_LAST       VARCHAR(20),
    PB_USER_NOW        VARCHAR(20),
    PB_NOW             TIMESTAMP       WITH DEFAULT CURRENT TIMESTAMP,
    FN_PAY_STS         VARCHAR(20)     WITH DEFAULT '',
    POSTBC_STS         VARCHAR(1)      WITH DEFAULT '',
    POSTBC_PB_USER     VARCHAR(20)     WITH DEFAULT '',
    POSTBC_PB_NOW      TIMESTAMP,
    PAYOUT_DOC_NO      VARCHAR(20)     WITH DEFAULT '',
    FN_VAT             DOUBLE          WITH DEFAULT 0,
    FN_VAT_EXTENT      VARCHAR(1)      WITH DEFAULT 'N',
    PAYOUT_DOC_TYPE    VARCHAR(20)     WITH DEFAULT '',
    PB_INOUT           VARCHAR(20)     WITH DEFAULT '',
    CONSTRAINT PKFNT_RECEPT_HEAD PRIMARY KEY (IDX_HNO)
)
;



--
-- INDEX: PK_DETAIL
--

CREATE INDEX PK_DETAIL ON FNT_RECEPT_DETAIL(PB_CMP_CD, FN_DOC_NO, FN_DOC_DATE, FN_DOC_TYPE, FN_CD)
;
--
-- INDEX: IDX_RECEPT_D_IPD1
--

CREATE INDEX IDX_RECEPT_D_IPD1 ON FNT_RECEPT_DETAIL_IPD(PB_CMP_CD, IP_AN, FN_STS)
;
--
-- INDEX: IDX_FNT_RECDE_I1
--

CREATE INDEX IDX_FNT_RECDE_I1 ON FNT_RECEPT_DETAIL_IPD(REF_REC_NO, FN_STS)
;
--
-- INDEX: IDX_FNT_DETAIL_I2
--

CREATE UNIQUE INDEX IDX_FNT_DETAIL_I2 ON FNT_RECEPT_DETAIL_IPD(PB_CMP_CD, IP_AN, FN_STS, IDX_NO)
;
--
-- INDEX: IDX_FNT_DETAIL_I3
--

CREATE UNIQUE INDEX IDX_FNT_DETAIL_I3 ON FNT_RECEPT_DETAIL_IPD(PB_CMP_CD, FN_DOC_TYPE, FN_DOC_NO, FN_STS, IDX_NO)
;
--
-- INDEX: IDX_FNT_REC_D_O1
--

CREATE UNIQUE INDEX IDX_FNT_REC_D_O1 ON FNT_RECEPT_DETAIL_OPD(PB_CMP_CD, OP_VT_NO, OP_VT_DATE, OP_ASGN_NO, OP_ASGN_DATE, FN_STS, IDX_NO)
;
--
-- INDEX: IDX_FNT_REC_D_OPD1
--

CREATE INDEX IDX_FNT_REC_D_OPD1 ON FNT_RECEPT_DETAIL_OPD(PB_CMP_CD, OP_HN, OP_VT_NO, OP_VT_DATE, OP_ASGN_NO, OP_ASGN_DATE, FN_STS)
;
--
-- INDEX: IDX_FNT_DETAIL_O1
--

CREATE INDEX IDX_FNT_DETAIL_O1 ON FNT_RECEPT_DETAIL_OPD(OP_HN, OP_VT_NO, OP_VT_DATE, OP_ASGN_NO, OP_ASGN_DATE)
;
--
-- INDEX: IDX_FNT_RECDE_O1
--

CREATE INDEX IDX_FNT_RECDE_O1 ON FNT_RECEPT_DETAIL_OPD(REF_REC_NO, FN_STS)
;
--
-- INDEX: IDX_FNT_REC_D_OPD2
--

CREATE INDEX IDX_FNT_REC_D_OPD2 ON FNT_RECEPT_DETAIL_OPD(PB_CMP_CD, FN_DOC_NO, FN_DOC_TYPE, FN_STS)
;
--
-- INDEX: PRT_DOCNO
--

CREATE INDEX PRT_DOCNO ON FNT_RECEPT_HEAD(OP_HN, OP_VT_NO, OP_VT_DATE, OP_ASGN_NO, OP_ASGN_DATE, IP_AN)
;
--
-- INDEX: IDX_FNT_REP_H1
--

CREATE INDEX IDX_FNT_REP_H1 ON FNT_RECEPT_HEAD(PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE)
;
--
-- INDEX: PK_FNT_RECEPT_H
--

CREATE INDEX PK_FNT_RECEPT_H ON FNT_RECEPT_HEAD(FN_DOC_NO, FN_DOC_TYPE, PB_CMP_CD)
;
--
-- INDEX: PK_FNT_RECEPT_H1
--

CREATE INDEX PK_FNT_RECEPT_H1 ON FNT_RECEPT_HEAD(PB_NOW, FN_PAY_STS, FN_DOC_TYPE, OP_HN, IP_AN, PB_CMP_CD)
;
--
-- INDEX: IDX_FNT_RET_HEAD1
--

CREATE INDEX IDX_FNT_RET_HEAD1 ON FNT_RECEPT_HEAD(PB_CMP_CD, IP_AN, FN_DOC_TYPE)
;
--
-- INDEX: IDX_FNT_RECEPT_H
--

CREATE INDEX IDX_FNT_RECEPT_H ON FNT_RECEPT_HEAD(PB_NOW, FN_DOC_TYPE, IP_AN, PB_CMP_CD)
;
--
-- INDEX: FNT_HEAD_PB_NOW
--

CREATE INDEX FNT_HEAD_PB_NOW ON FNT_RECEPT_HEAD(PB_NOW)
;
--
-- INDEX: FNT_RECEPT_HEAD3
--

CREATE INDEX FNT_RECEPT_HEAD3 ON FNT_RECEPT_HEAD(FN_DOC_TYPE, FN_DOC_DATE, IP_AN, FN_PAY_STS)
;
--
-- INDEX: IDX_REPORT_LABOUT
--

CREATE INDEX IDX_REPORT_LABOUT ON FNT_RECEPT_HEAD(PB_CMP_CD, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO)
;
--
-- INDEX: PK_FNT_RECEPT_H2
--

CREATE INDEX PK_FNT_RECEPT_H2 ON FNT_RECEPT_HEAD(PB_CMP_CD, OP_HN, OP_VT_NO, OP_VT_DATE, OP_ASGN_NO, OP_ASGN_DATE, FN_PAY_CD, FN_PAY_STS)
;
--
-- INDEX: PK_FNT_RECEPT_H3
--

CREATE INDEX PK_FNT_RECEPT_H3 ON FNT_RECEPT_HEAD(PB_CMP_CD, IP_AN, FN_PAY_CD, FN_PAY_STS)
;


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
        and fnt_recept_head.FN_DOC_TYPE<>'006'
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
        and fnt_recept_head.FN_DOC_TYPE<>'006'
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
;

CREATE view fin_balanced_m1
    (
        recno,
        pb_cmp_cd,
        op_hn,
        op_vt_no,
        op_vt_date,
        op_asgn_no,
        op_asgn_date,
        fn_cd,
        fn_desthi,
        fn_refer_doc_no,
        fn_trn_date,
        fn_trn_time,
        fn_expgrp1_cd,
        fn_expgrp1_des,
        fn_amt_pay,
        fn_disc_amt_pay,
        fn_servchr_amt_pay,
        fn_paid,
        fn_balanced,
        pb_dep_cd,
        pb_dep_des,
        dr_cd,
        dr_des,
        df_cd,
        dr_cmp_cd,
        df_des,
        dr_wrk_type,
        df_amt,
        pb_now
    ) AS
SELECT
    a.recno,
    a.pb_cmp_cd,
    a.op_hn,
    a.op_vt_no,
    a.op_vt_date,
    a.op_asgn_no,
    a.op_asgn_date,
    b.fn_cd,
    b.fn_desthi,
    a.fn_refer_doc_no,
    a.fn_trn_date,
    fn_trn_time,
    b.fn_expgrp1_cd,
    c.fn_expgrp1_des,
    a.fn_amt AS fn_amt_pay,
    a.fn_disc_amt AS fn_disc_amt_pay,
    a.fn_servchr_amt AS fn_servchr_amt_pay,
    (
    SELECT
        (
        CASE
            WHEN sum(fn_pay+fn_disc_amt) is null
            THEN 0.00
            ELSE sum(fn_pay+fn_disc_amt)
        END
        )
    FROM fnt_recept_detail_opd
    WHERE ref_rec_no=a.recno
        AND fn_sts<>'CANCEL'
    ) AS fn_paid,
    ((a.fn_amt+a.fn_servchr_amt-a.fn_disc_amt)-
    (
        (
        SELECT
            (
            CASE
                WHEN sum(fn_pay+fn_disc_amt) is null
                THEN 0.00
                ELSE sum(fn_pay+fn_disc_amt)
            END
            )
        FROM fnt_recept_detail_opd
        WHERE ref_rec_no=a.recno
            AND fn_sts<>'CANCEL'
        )
    )
    ) AS fn_balanced,
    a.pb_dep_cd,
    d.pb_dep_des,
    a.dr_cd,
    (f.pb_pfx_des||' '||f.em_name||' '||f.em_sname) AS dr_des,
    a.df_cd,
    a.dr_cmp_cd,
    e.df_des,
    a.dr_wrk_type,
    a.df_amt,
    a.pb_now
FROM fnt_op_keep a
LEFT JOIN
    fnm_code b ON(b.fn_cd=a.fn_cd)
LEFT JOIN
    fnm_expend_grp1 c ON(c.fn_expgrp1_cd=b.fn_expgrp1_cd)
LEFT JOIN
    pbm_depart d ON (d.pb_dep_cd=a.pb_dep_cd
    AND d.pb_dep_cmp_cd=a.pb_dep_cmp_cd)
LEFT JOIN
    emm_employee f ON (f.em_cd=a.dr_cd
    and f.em_cmp_cd=a.pb_cmp_cd
    AND f.em_cmp_cd=a.dr_cmp_cd
    AND f.em_type='D')
LEFT JOIN
    dfm_code e ON(e.df_cd=a.df_cd)
;

create view fin_pay_balanced
    (
        recno,
        op_hn,
        op_vt_no,
        op_vt_date,
        op_asgn_no,
        op_asgn_date,
        fn_cd,
        total_pay,
        total_paid,
        total_balanced,
        dr_cmp_cd,
        dr_cd,
        df_cd,
        dr_wrk_type,
        df_amt
    ) as
select
    a.recno,
    a.op_hn,
    a.op_vt_no,
    a.op_vt_date,
    a.op_asgn_no,
    a.op_asgn_date,
    a.fn_cd,
    ((a.fn_amt)-(
    case
        when a.fn_disc_type='%'
        then (a.fn_amt*a.fn_disc_amt/100)
        else (a.fn_disc_amt)
    end
    )+(
    case
        when a.fn_servchr_type='%'
        then (a.fn_amt*a.fn_servchr_amt/100)
        else (a.fn_servchr_amt)
    end
    )) as total_pay,
    (
    select
        (
        case
            when sum(fn_pay) is null
            then 0.00
            else sum(fn_pay)
        end
        )
    from fnt_recept_detail_opd
    where ref_rec_no=a.recno
        and fn_sts=''
    ) as total_paid,
    (((a.fn_amt)-(
    case
        when a.fn_disc_type='%'
        then (a.fn_amt*a.fn_disc_amt/100)
        else (a.fn_disc_amt)
    end
    )+(
    case
        when a.fn_servchr_type='%'
        then (a.fn_amt*a.fn_servchr_amt/100)
        else (a.fn_servchr_amt)
    end
    ))-
    (
    select
        (
        case
            when sum(fn_pay) is null
            then 0.00
            else sum(fn_pay)
        end
        )
    from fnt_recept_detail_opd
    where ref_rec_no=a.recno
        and fn_sts=''
    )
    ) as total_balanced,
    a.dr_cmp_cd,
    a.dr_cd,
    a.df_cd,
    a.dr_wrk_type,
    a.df_amt
from fnt_op_keep a
;

CREATE view check_opd_bal_group1
    (
        pb_cmp_cd,
        op_hn,
        op_vt_no,
        op_vt_date,
        check_balanced
    ) AS
SELECT
    a.pb_cmp_cd,
    a.op_hn,
    a.op_vt_no,
    a.op_vt_date,
    round((
    CASE
        WHEN sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) is null
        THEN 0
        ELSE sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt)
    END
    )-
    (
    SELECT
        (
        CASE
            WHEN sum(b.fn_pay+b.fn_disc_amt+b.fn_servchr_amt) is null
            THEN 0
            ELSE sum(b.fn_pay+b.fn_disc_amt+b.fn_servchr_amt)
        END
        )
    FROM fnt_recept_detail_opd b
    WHERE b.pb_cmp_cd=a.pb_cmp_cd
        AND b.op_hn=a.op_hn
        AND b.op_vt_no=a.op_vt_no
        AND b.op_vt_date=a.op_vt_date
        AND b.fn_sts=''
    )
    , 0) AS check_balanced
FROM fnt_op_keep a
GROUP BY a.pb_cmp_cd,
    a.op_hn,
    a.op_vt_no,
    a.op_vt_date
;

CREATE view check_opd_bal_ungroup1
    (
        pb_cmp_cd,
        op_hn,
        op_vt_no,
        op_vt_date,
        op_asgn_no,
        op_asgn_date,
        check_balanced
    ) AS
SELECT
    a.pb_cmp_cd,
    a.op_hn,
    a.op_vt_no,
    a.op_vt_date,
    a.op_asgn_no,
    a.op_asgn_date,
    round((
    CASE
        WHEN sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt) is null
        THEN 0
        ELSE sum(a.fn_amt-a.fn_disc_amt+a.fn_servchr_amt)
    END
    )-
    (
    SELECT
        (
        CASE
            WHEN sum(b.fn_pay+b.fn_disc_amt+b.fn_servchr_amt) is null
            THEN 0
            ELSE sum(b.fn_pay+b.fn_disc_amt+b.fn_servchr_amt)
        END
        )
    FROM fnt_recept_detail_opd b
    WHERE b.pb_cmp_cd=a.pb_cmp_cd
        AND b.op_hn=a.op_hn
        AND b.op_vt_no=a.op_vt_no
        AND b.op_vt_date=a.op_vt_date
        AND b.op_asgn_no=a.op_asgn_no
        AND b.op_asgn_date=a.op_asgn_date
        AND b.fn_sts=''
    )
    , 0) AS check_balanced
FROM fnt_op_keep a
GROUP BY a.pb_cmp_cd,
    a.op_hn,
    a.op_vt_no,
    a.op_vt_date,
    a.op_asgn_no,
    a.op_asgn_date
;

update pbm_cmp set pb_def_prt='KNT REPORTS\' where pb_cmp_cd='50';

update PBM_CTRL_DETAIL set pb_run_no=800001 where pb_cmp_cd='50' and pb_run_cd='FN_RECEIVE';

update SCM_USER set pb_user_pwd='khs' where pb_user='khs';

update bcar set firstname='' where firstname is null;


select * from  PBM_CTRL_DETAIL where pb_cmp_cd='50'

DETAILFINIPD

drop view DetailFinOPD;
drop view DetailFinIPD;

create view DetailFinOPD
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_doc_no,
        FN_TRN_DATE,
        FN_TRN_TIME,
        fn_pay,
        FN_DISC_AMT,
        fn_cd,
        pb_dep_cd,
        fn_desthi,
        pb_dep_des,
        total
    ) as
select
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_no,
    b.FN_TRN_DATE,
    b.FN_TRN_TIME,
    int(sum(a.fn_pay)) as fn_pay,
    int(sum(a.FN_DISC_AMT)) as FN_DISC_AMT,
    a.fn_cd,
    b.pb_dep_cd,
    c.fn_desthi,
    case
        when d.pb_dep_des is null
        then 'ไม่กำหนดแผนก'
        else d.pb_dep_des
    end as pb_dep_des,
    int(sum(a.fn_pay))+int(sum(a.FN_DISC_AMT)) as total
from fnt_recept_detail_opd a
left join
    fnt_op_keep b on(a.pb_cmp_cd=b.pb_cmp_cd
    and b.recno=a.ref_rec_no)
left join
    fnm_code c on(c.fn_cd=a.fn_cd)
left join
    pbm_depart d on(d.pb_dep_cd=b.pb_dep_cd
    and d.pb_dep_cmp_cd=a.pb_cmp_cd) --where a.pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2011000143' --and a.FN_STS=''
group by a.fn_cd,
    b.pb_dep_cd,
    c.fn_desthi,
    d.pb_dep_des,
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_no,
    b.FN_TRN_DATE,
    b.FN_TRN_TIME
    
    
    
create view DetailFinIPD
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_doc_no,
        FN_TRN_DATE,
        FN_TRN_TIME,
        fn_pay,
        FN_DISC_AMT,
        fn_cd,
        pb_dep_cd,
        fn_desthi,
        pb_dep_des,
        total
    ) as
select
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_no,
    b.FN_TRN_DATE,
    b.FN_TRN_TIME,
    int(sum(a.fn_pay)) as fn_pay,
    int(sum(a.FN_DISC_AMT)) as FN_DISC_AMT,
    a.fn_cd,
    b.pb_dep_cd,
    c.fn_desthi,
    case
        when d.pb_dep_des is null
        then 'ไม่กำหนดแผนก'
        else d.pb_dep_des
    end as pb_dep_des,
    int(sum(a.fn_pay))+int(sum(a.FN_DISC_AMT)) as total
from fnt_recept_detail_ipd a
left join
    fnt_ip_keep b on(a.pb_cmp_cd=b.pb_cmp_cd
    and b.recno=a.ref_rec_no)
left join
    fnm_code c on(c.fn_cd=a.fn_cd)
left join
    pbm_depart d on(d.pb_dep_cd=b.pb_dep_cd
    and d.pb_dep_cmp_cd=a.pb_cmp_cd) --where a.pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2011000143' --and a.FN_STS=''
group by a.fn_cd,
    b.pb_dep_cd,
    c.fn_desthi,
    d.pb_dep_des,
    a.pb_cmp_cd,
    a.fn_doc_type,
    a.fn_doc_no,
    b.FN_TRN_DATE,
    b.FN_TRN_TIME