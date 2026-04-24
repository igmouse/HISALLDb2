drop table FNM_DEFAULT_PAY;
drop table FNT_DEFAULT_PAY;

create table FNM_DEFAULT_PAY
(
       id bigint GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, CACHE 20) primary key,
       fn_pay_cd2 varchar(20) not null,
       fn_pay_des2 varchar(200) not null,
       fn_sts varchar(20) default '',
       pb_user_create varchar(20) default '',
       pb_user_last varchar(20) default '',
       pb_user_now varchar(20) default '',
       pb_now timestamp default current timestamp
);

select * from FNM_DEFAULT_PAY

create unique index pk_FNM_DEF_PAY on FNM_DEFAULT_PAY(fn_pay_cd2);

create table FNT_DEFAULT_PAY
(
       id bigint GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, CACHE 20) primary key,
       fn_pay_cd2 varchar(20) not null,
       fn_cd varchar(20) not null,
       fn_amt float not null,
       fn_sts varchar(20) default '',
       pb_user_create varchar(20) default '',
       pb_user_last varchar(20) default '',
       pb_user_now varchar(20) default '',
       pb_now timestamp default current timestamp
)

create unique index pk_FNT_DEF_PAY1 on FNT_DEFAULT_PAY(fn_pay_cd2, fn_cd);

insert into FNM_DEFAULT_PAY(fn_pay_cd2, fn_pay_des2, pb_user_create, pb_user_last, pb_user_now)values
('C', 'เงินสด', 'Create by Admin', 'Create by Admin', 'Create by Admin'),
('R', 'เครดิตประกันชิวิต', 'Create by Admin', 'Create by Admin', 'Create by Admin'),
('S', 'ประกันสังคม', 'Create by Admin', 'Create by Admin', 'Create by Admin'),
('U', 'UC', 'Create by Admin', 'Create by Admin', 'Create by Admin')


insert into PBT_DEFAULT_PAY(pb_pay_cd2, pb_pay_des2, pb_user_create, pb_user_last, pb_user_now)values

select * from fnm_pay;
select * from fnm_code;


insert into FNT_DEFAULT_PAY(fn_pay_cd2, fn_cd, fn_amt, pb_user_create, pb_user_last, pb_user_now)
values('R','110105',100.00,'khs','khs','khs','khs')


select * from FNT_DEFAULT_PAY

select * from EMM_EMPLOYEE where pb_dep_cd='352'  450145

select * from PBM_DEPART


create view fin_op_search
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
        op_memo
    ) as
select
    a.pb_cmp_cd,
    round
    (
        (
        select
            (
            case
                when (sum(fn_amt-fn_disc_amt+fn_servchr_amt) is null)
                then 0.00
                else sum(fn_amt-fn_disc_amt+fn_servchr_amt)
            end
            )
        from fnt_op_keep
        where pb_cmp_cd=a.pb_cmp_cd
            and op_vt_no=a.op_vt_no
            and op_vt_date=a.op_vt_date
            and op_asgn_no=a.op_asgn_no
            and op_asgn_date=a.op_asgn_date
            and fn_paid_sts<>'CANCEL'
        )
        , 0
    )as fn_pay,
    round
    (
        (
        select
            (
            case
                when (sum(fn_pay+fn_disc_amt) is null)
                then 0.00
                else sum(fn_pay+fn_disc_amt)
            end
            )
        from fnt_recept_detail_opd
        where pb_cmp_cd=a.pb_cmp_cd
            and op_vt_no=a.op_vt_no
            and op_vt_date=a.op_vt_date
            and op_asgn_no=a.op_asgn_no
            and op_asgn_date=a.op_asgn_date
            and fn_sts<>'CANCEL'
        )
        , 0
    ) as fn_paid,
    round
    (
        (
        select
            (
            case
                when (sum(fn_disc_amt) is null)
                then 0.00
                else sum(fn_disc_amt)
            end
            )
        from fnt_recept_detail_opd
        where pb_cmp_cd=a.pb_cmp_cd
            and op_vt_no=a.op_vt_no
            and op_vt_date=a.op_vt_date
            and op_asgn_no=a.op_asgn_no
            and op_asgn_date=a.op_asgn_date
            and fn_sts<>'CANCEL'
        )
        , 0
    ) as fn_disc_amt,
    a.op_asgn_date,
    a.op_hn,
    f.op_hn_local,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) as ptname,
    c.op_name,
    c.op_sname,
    a.dr_cd,
    a.op_vt_date,
    b.op_vt_no,
    a.op_asgn_no,
    a.op_asgn_sts,
    j.pb_rec_des as op_asgn_sts_pb_rec_des,
    j.pb_rec_des as ph_sts_pb_rec_des,
    e.fn_pay_des,
    (h.pb_pfx_des||' '||h.em_name||'  '||h.em_sname) as dr_name,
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
    k.pb_rec_des as op_vt_sts_des,
    b.op_vt_fn_sts,
    a.op_asgn_fn_sts,
    g.ip_an,
    f.op_memo
from opt_assign a
left join
    opt_visit b on (a.PB_CMP_CD=b.PB_CMP_CD
    and a.OP_VT_NO=b.OP_VT_NO
    and a.OP_VT_DATE=b.OP_VT_DATE)
left join
    ipt_visit g on(g.ip_cmp_cd=a.pb_cmp_cd
    and g.op_hn=a.op_hn
    and g.op_vt_no=a.op_vt_no
    and g.op_vt_date=a.op_vt_date)
left join
    opm_pt_local f on (f.pb_cmp_cd=a.pb_cmp_cd
    and f.op_hn=a.op_hn)
left join
    opm_pt c on(a.PB_CMP_CD=b.PB_CMP_CD
    and a.op_hn=c.op_hn) --left join pbm_pfx d on(c.pb_pfx_des=d.pb_pfx_des)
left join
    fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd)
left join
    emm_employee h on(h.em_cmp_cd=a.pb_cmp_cd
    and h.em_cd=a.dr_cd
    and h.em_type='D')
left join
    pbm_record_status j on(j.pb_rec_cd=a.op_asgn_sts)
left join
    pbm_record_status i on(i.pb_rec_cd=a.ph_sts)
left join
    pbm_record_status k on(k.pb_rec_cd=b.op_vt_sts)

select '1' as pb_cmp_cd, fn_pay_cd2 as fn_pay_cd, fn_cd, fn_amt, pb_user_create, pb_user_last, pb_user_now from FNT_DEFAULT_pay

FNM_DEFAULT_PAID

drop table FNM_DEFAULT_PAID

create table FNM_DEFAULT_PAID
(
       id bigint GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, CACHE 20) primary key,
       pb_cmp_cd varchar(20) not null,
       fn_pay_cd varchar(20) not null,
       fn_cd varchar(20) not null,
       fn_amt float not null,
       fn_sts varchar(20) default '',
       pb_user_create varchar(20) default '',
       pb_user_last varchar(20) default '',
       pb_user_now varchar(20) default '',
       pb_now timestamp default current timestamp
)

create unique index pk_FNM_DEFAULT_P1 on FNM_DEFAULT_PAID(pb_cmp_cd, fn_pay_cd, fn_cd);

drop table FNT_DEFAULT_PAID

select * from FNM_DEFAULT_PAID

select * from FNM_DEFAULT_pay

insert into FNM_DEFAULT_PAID (PB_CMP_CD, FN_PAY_CD, FN_CD, FN_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)
values ('1', 'C', '111407', 30, 'khs', 'khs', 'khs');
insert into FNM_DEFAULT_PAID (PB_CMP_CD, FN_PAY_CD, FN_CD, FN_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)
values ('1', 'C', '111200', 100, 'khs', 'khs', 'khs');
insert into FNM_DEFAULT_PAID (PB_CMP_CD, FN_PAY_CD, FN_CD, FN_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)
values ('1', 'R', '111407', 30, 'khs', 'khs', 'khs');
insert into FNM_DEFAULT_PAID (PB_CMP_CD, FN_PAY_CD, FN_CD, FN_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)
values ('1', 'R', '111200', 100, 'khs', 'khs', 'khs');
insert into FNM_DEFAULT_PAID (PB_CMP_CD, FN_PAY_CD, FN_CD, FN_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)
values ('1', 'S', '111407', 30, 'khs', 'khs', 'khs');
insert into FNM_DEFAULT_PAID (PB_CMP_CD, FN_PAY_CD, FN_CD, FN_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)
values ('1', 'S', '111200', 50, 'khs', 'khs', 'khs');
insert into FNM_DEFAULT_PAID (PB_CMP_CD, FN_PAY_CD, FN_CD, FN_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)
values ('1', 'U', '111407', 30, 'khs', 'khs', 'khs');
insert into FNM_DEFAULT_PAID (PB_CMP_CD, FN_PAY_CD, FN_CD, FN_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)
values ('1', 'U', '111200', 50, 'khs', 'khs', 'khs');

drop view v_FNM_DEFAULT_PAID

create view v_FNM_DEFAULT_PAID
(pb_cmp_id, pb_cmp_cd, pb_cmp_des, fn_pay_cd, fn_pay_des, fn_cd, fn_des, fn_amt)
as
select b.pb_cmp_id, a.pb_cmp_cd, b.pb_cmp_des, a.fn_pay_cd, c.fn_pay_des2 as fn_pay_des, a.fn_cd, d.fn_desthi as fn_des, a.fn_amt
from FNM_DEFAULT_PAID a
left join pbm_cmp b on(a.pb_cmp_cd=b.pb_cmp_cd)
left join FNM_DEFAULT_pay c on(c.fn_pay_cd2=a.fn_pay_cd)
left join FNM_CODE d on(d.fn_cd=a.fn_cd)
where a.fn_sts=''

select * from FNM_CODE

select * from pbm_cmp where pb_cmp_id

select * from v_FNM_DEFAULT_PAID

select * from opm_pt


select fn_cd, fn_amt from FNM_DEFAULT_PAID where pb_cmp_cd='1' and fn_pay_cd='R' and fn_sts='';


select fn_cd, fn_amt from FNM_DEFAULT_PAID where pb_cmp_cd='1' and fn_pay_cd='U' and fn_sts=''

alter table fnm_pay add fn_pay_grp varchar(20) default ''


select * from fnm_pay


select * from fnm_code


select a.FN_CD, FN_CD_DES, a.FN_DESTHI, a.fn_deseng, b.fn_expgrp1_des, c.fn_expgrp2_des, e.fn_expgrp3_des, c.fn_expgrp2_des as fn_expgrp2_ipd_des, a.fn_summary_cd
from fnm_code a
left join FNM_EXPEND_GRP1 b on (b.FN_EXPGRP1_CD=a.fn_expgrp1_cd)
left join FNM_EXPEND_GRP2 c on (c.FN_EXPGRP2_CD=a.fn_expgrp2_cd)
left join FNM_EXPEND_GRP3 e on (e.FN_EXPGRP3_CD=a.fn_expgrp3_cd)
left join FNM_EXPEND_GRP2 d on (d.FN_EXPGRP2_CD=a.fn_expgrp2_ipd_cd)
left join FNM_SUMMARY f on (f.FN_SUMMARY_CD=a.fn_summary_cd)
order by a.FN_CD

select * from V_FIN_DEPOSITPAYOUT_SEARCH1

CREATE VIEW V_FIN_DEPOSITPAYOUT_SEARCH1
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
        FN_VAT,
        PAYOUT_DOC_TYPE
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
    ((SUM(B.FN_PAID_AMT)-(
    CASE
        WHEN SUM(F.FN_PAID_AMT) IS NULL
        THEN 0.00
        ELSE SUM(F.FN_PAID_AMT)
    END
    )+(SUM(B.FN_PAID_AMT)-(
    CASE
        WHEN SUM(F.FN_PAID_AMT) IS NULL
        THEN 0.00
        ELSE SUM(F.FN_PAID_AMT)
    END
    ))*A.FN_VAT/100)) AS FN_PAY_AMT,
    a.AR_CD,
    a.FN_PAY_CD,
    g.name1 AS ar_des,
    a.PAYOUT_DOC_NO,
    A.FN_VAT,
    a.PAYOUT_DOC_TYPE
FROM FNT_RECEPT_HEAD A
LEFT JOIN
    FNT_RECEPT_DETAIL B ON(B.PB_CMP_CD=A.PB_CMP_CD
    AND B.FN_DOC_NO=A.FN_DOC_NO
    AND B.FN_DOC_TYPE=A.FN_DOC_TYPE)
LEFT JOIN
    FNT_RECEPT_DETAIL F ON(F.PB_CMP_CD=A.PB_CMP_CD
    AND F.FN_DOC_NO=A.PAYOUT_DOC_NO
    AND F.FN_DOC_TYPE='006')
LEFT JOIN
    OPM_PT C ON(C.OP_HN=A.OP_HN)
LEFT JOIN
    OPM_PT_LOCAL D ON(D.PB_CMP_CD=A.PB_CMP_CD
    AND D.OP_HN=A.OP_HN)
LEFT JOIN
    bcar g ON (g.code=a.ar_cd)
WHERE A.FN_PAY_STS<>'CANCEL'
--    AND A.FN_DOC_TYPE in ('001', '002', '003')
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
    A.FN_VAT,
    a.PAYOUT_DOC_TYPE
    
    
select * from fnm_document_type where fn_doc_type in ('001', '002', '003')


select * from V_FIN_DEPOSITPAYOUT_DETAIL2 where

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
    bcar g on (g.code=a.ar_cd)
--WHERE A.FN_DOC_TYPE='006' and a.FN_DOC_NO='2008080100' and a.PB_CMP_CD='1'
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
    
select * from V_FIN_DEPOSITPAYOUT_DETAIL2 where PAYOUT_DOC_NO='2012000995' and fn_doc_type='006' AND PB_CMP_CD='1'

select * from opt_assign a

select * from OPT_VISIT

drop view v_reg_finopd

create view v_reg_finopd(pb_cmp_cd, op_hn, op_hn_local, ptname,
fn_pay_des, op_opd_card_date, op_new_sts, OP_ASGN_DATE, OP_ASGN_TIME, OP_ASGN_NO, OP_VT_NO)
as
select
a.pb_cmp_cd, a.op_hn, c.op_hn_local, (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) as ptname,
d.fn_pay_des, c.op_opd_card_date, c.op_new_sts, a.OP_ASGN_DATE, a.OP_ASGN_TIME, a.OP_ASGN_NO, a.OP_VT_NO
from opt_assign a
left join opm_pt b on(b.op_hn=a.op_hn)
left join opm_pt_local c on(c.op_hn=a.op_hn and c.PB_CMP_CD=a.pb_cmp_cd)
left join fnm_pay d on(d.fn_pay_cd=a.fn_pay_cd)


select * from pbm_cmp

create table DB2ADMIN.FNT_IP_KEEP
(
 RECNO BIGINT not null,
 PB_CMP_CD VARCHAR (20) not null,
 FN_TRN_DATE DATE default CURRENT DATE not null,
 FN_TRN_TIME TIME (3) default CURRENT TIME not null,
 IP_AN VARCHAR (20) not null,
 OP_HN VARCHAR (20) not null,
 PB_DEP_CD VARCHAR (20) default '' not null,
 PB_DEP_CMP_CD VARCHAR (20) not null,
 FN_PAY_CD VARCHAR (20) default '',
 FN_PAID_STS VARCHAR (20) default '',
 FN_CD VARCHAR (20) not null,
 FN_AMT DOUBLE (8) default 0,
 FN_DISC_PERC INTEGER default 0,
 FN_DISC_AMT DOUBLE (8) default 0,
 FN_DISC_TYPE VARCHAR (20) default '',
 FN_SERVCHR_PERC INTEGER default 0,
 FN_SERVCHR_AMT DOUBLE (8) default 0,
 FN_SERVCHR_TYPE VARCHAR (20),
 FN_AMT_REAL DOUBLE (8) default 0,
 FN_AMT_ROUND DOUBLE (8) default 0,
 FN_DISC_ROUND DOUBLE (8) default 0,
 FN_REF_NO VARCHAR (20) default '',
 FN_REPT_NO VARCHAR (20) default '',
 OP_VT_DATE DATE,
 OP_VT_NO INTEGER default 0,
 OP_ASGN_DATE DATE,
 OP_ASGN_NO INTEGER default 0,
 DR_CD VARCHAR (20) default '',
 DR_CMP_CD VARCHAR (20) default '',
 FN_STS CHARACTER (1) default '',
 FN_ACCEPT_STS CHARACTER (1) default '',
 FN_PAY_AMT DOUBLE (8) default 0,
 FN_BAL_AMT DOUBLE (8) default 0,
 FN_PAID_AMT DOUBLE (8) default 0,
 FN_PAY_DATE TIMESTAMP,
 PALM_STS CHARACTER (1) default '',
 DR_WRK_TYPE VARCHAR (20) default '',
 DF_CD VARCHAR (20) default '',
 DF_AMT DOUBLE (8) default 0,
 DF_STS CHARACTER (1) default '',
 NOTE_STS CHARACTER (1) default '',
 EXTRA_STS CHARACTER (1) default '',
 PB_USER_CREATE VARCHAR (20) default '',
 PB_USER_LAST VARCHAR (20),
 PB_USER_NOW VARCHAR (20),
 PB_NOW TIMESTAMP default CURRENT TIMESTAMP,
 DF_REF_RECNO BIGINT default 0,
 FN_GFM_AMT DOUBLE (8) default 0,
 PB_MODU_CD VARCHAR (20) default '',
 PB_REQ_TYPE VARCHAR (20) default '',
 PB_REQ_NO VARCHAR (20) default '',
 PB_REQ_CD VARCHAR (20) default '',
 PB_REQ_QTY DOUBLE (8) default 0
);
create index IDX_FNT_IP_KEEP1 on DB2ADMIN.FNT_IP_KEEP (PB_CMP_CD, OP_HN, RECNO);
create index IDX_FNT_IP_KEEP2 on DB2ADMIN.FNT_IP_KEEP (IP_AN, OP_HN, PB_CMP_CD);
create index SQL060805205614350 on DB2ADMIN.FNT_IP_KEEP (RECNO);


drop function f_check_icd10_ipd;

create function f_check_icd10_ipd(apb_cmp_cd varchar(20), ab_admit_date date, an_admit_date date)
returns table(PB_CMP_CD varchar(20),
    OP_HN varchar(20), ip_admit_date date, op_hn_local varchar(20), ip_an varchar(20), ip_adm_datetime varchar(20),
ip_dischr_datetime varchar(20), ptname varchar(150), fn_pay_des varchar(100), pb_dep_des varchar(100))
--LANGUAGE SQL CONTAINS SQL NO EXTERNAL ACTION DETERMINISTIC
BEGIN ATOMIC
return (select
    a.PB_CMP_CD,
    a.OP_HN,
    h.ip_adm_date,
    b.op_hn_local,
    h.ip_an,
    char(h.ip_adm_date, local)||' '||char(h.ip_adm_time, local) as ip_adm_datetime,
    char(h.ip_dischr_date, local)||' '||char(h.ip_dischr_time, local) as ip_dischr_datetime,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) as ptname,
    e.fn_pay_des,
    f.pb_dep_des
from fnt_recept_head a
left join
    opm_pt c on(c.op_hn=a.op_hn)
left join
    opm_pt_local b on(b.pb_cmp_cd=a.pb_cmp_cd
    and b.op_hn=a.op_hn)
left join
    fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd)
left join
    ipt_visit h on(h.ip_cmp_cd=a.pb_cmp_cd and h.ip_an=a.IP_AN)
left join
    pbm_depart f on(f.pb_dep_cmp_cd=a.pb_cmp_cd
    and f.pb_dep_cd=h.ip_adm_to_ward)
--left join
--    pbt_ipd_icd10h g on(g.pb_cmp_cd=h.ip_cmp_cd
--    and g.ip_an=a.ip_an)
where a.pb_cmp_cd=apb_cmp_cd and h.ip_adm_date between ab_admit_date and an_admit_date
    --and a.FN_DOC_DATE between '2012-01-01' and '2012-01-25'
    and a.FN_PAY_STS='' and a.IP_AN<>''
except
select
    a.PB_CMP_CD,
    a.OP_HN,
    h.ip_adm_date,
    b.op_hn_local,
    h.ip_an,
    char(h.ip_adm_date, local)||' '||char(h.ip_adm_time, local) as ip_adm_datetime,
    char(h.ip_dischr_date, local)||' '||char(h.ip_dischr_time, local) as ip_dischr_datetime,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) as ptname,
    e.fn_pay_des,
    f.pb_dep_des
from fnt_recept_head a
left join
    opm_pt c on(c.op_hn=a.op_hn)
left join
    opm_pt_local b on(b.pb_cmp_cd=a.pb_cmp_cd
    and b.op_hn=a.op_hn)
left join
    fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd)
left join
    ipt_visit h on(h.ip_cmp_cd=a.pb_cmp_cd and h.ip_an=a.IP_AN)
left join
    pbm_depart f on(f.pb_dep_cmp_cd=a.pb_cmp_cd
    and f.pb_dep_cd=h.ip_adm_to_ward)
left join
    pbt_ipd_icd10h g on(g.pb_cmp_cd=h.ip_cmp_cd
    and g.ip_an=a.ip_an)
where a.pb_cmp_cd=apb_cmp_cd and h.ip_adm_date between ab_admit_date and an_admit_date
    --and a.FN_DOC_DATE between '2012-01-01' and '2012-01-25'
    and a.FN_PAY_STS='' and a.IP_AN<>'' and g.ip_an<>'');
end


select * from opt_assign where pb_cmp_cd='1' and op_hn='2011000001'

select * from pbt_opd_icd10h;
drop function f_check_icd10_opd;

create function f_check_icd10_opd(apb_cmp_cd varchar(20), ab_op_date date, an_op_date date)
returns table(PB_CMP_CD varchar(20),
    OP_HN varchar(20),
    op_hn_local varchar(20),
    op_vt_date date,
    op_asgn_date date,
    op_vt_no int,
    OP_ASGN_NO int,
    ptname varchar(150),
    fn_pay_des varchar(200),
    pb_dep_des varchar(200))
BEGIN ATOMIC
return (
select
    a.PB_CMP_CD,
    a.OP_HN,
    b.op_hn_local,
    a.op_vt_date,
    a.op_asgn_date,
    a.op_vt_no,
    a.OP_ASGN_NO,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) as ptname,
    e.fn_pay_des,
    f.pb_dep_des
from fnt_recept_head a
left join
    opm_pt c on(c.op_hn=a.op_hn)
left join
    opm_pt_local b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn)
left join
    fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd)
left join
    opt_assign h on(h.pb_cmp_cd=a.pb_cmp_cd and h.op_hn=a.op_hn and
    h.op_vt_date=a.op_vt_date and h.op_asgn_date=a.op_asgn_date and
    h.op_vt_no=a.op_vt_no and h.op_asgn_no=a.op_asgn_no)
left join
    pbm_depart f on(f.pb_dep_cmp_cd=a.pb_cmp_cd
    and f.pb_dep_cd=h.PB_DEP_CD)
where a.pb_cmp_cd=apb_cmp_cd and a.op_vt_date between ab_op_date and an_op_date
and a.FN_PAY_STS='' and a.IP_AN='' and a.FN_DOC_TYPE in ('001', '002', '003')
except
select
    a.PB_CMP_CD,
    a.OP_HN,
    b.op_hn_local,
    a.op_vt_date,
    a.op_asgn_date,
    a.op_vt_no,
    a.OP_ASGN_NO,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) as ptname,
    e.fn_pay_des,
    f.pb_dep_des
from fnt_recept_head a
left join
    opm_pt c on(c.op_hn=a.op_hn)
left join
    opm_pt_local b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn)
left join
    fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd)
left join
    opt_assign h on(h.pb_cmp_cd=a.pb_cmp_cd and h.op_hn=a.op_hn and
    h.op_vt_date=a.op_vt_date and h.op_asgn_date=a.op_asgn_date and
    h.op_vt_no=a.op_vt_no and h.op_asgn_no=a.op_asgn_no)
left join
    pbm_depart f on(f.pb_dep_cmp_cd=a.pb_cmp_cd
    and f.pb_dep_cd=h.PB_DEP_CD)
left join
    pbt_opd_icd10h g on(g.pb_cmp_cd=h.pb_cmp_cd and g.op_hn=a.op_hn and
    g.op_vt_date=a.op_vt_date and g.op_vt_no=a.op_vt_no and
    g.op_asgn_date=a.op_asgn_date and g.op_asgn_no=a.op_asgn_no)
where a.pb_cmp_cd=apb_cmp_cd and a.op_vt_date between ab_op_date and an_op_date
    and a.FN_PAY_STS='' and a.IP_AN='' and a.FN_DOC_TYPE in ('001', '002', '003') and g.op_hn<>'');
end

select * from pbt_opd_icd10h a where a.pb_cmp_cd='1' and a. between '2011-01-01' and '2011-01-01'

select
    a.PB_CMP_CD,
    a.OP_HN,
    h.ip_adm_date,
    b.op_hn_local,
    h.ip_an,
    char(h.ip_adm_date, local)||' '||char(h.ip_adm_time, local) as ip_adm_datetime,
    char(h.ip_dischr_date, local)||' '||char(h.ip_dischr_time, local) as ip_dischr_datetime,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) as ptname,
    e.fn_pay_des,
    f.pb_dep_des
from fnt_recept_head a
left join
    opm_pt c on(c.op_hn=a.op_hn)
left join
    opm_pt_local b on(b.pb_cmp_cd=a.pb_cmp_cd
    and b.op_hn=a.op_hn)
left join
    fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd)
left join
    ipt_visit h on(h.ip_cmp_cd=a.pb_cmp_cd and h.ip_an=a.IP_AN)
left join
    pbm_depart f on(f.pb_dep_cmp_cd=a.pb_cmp_cd
    and f.pb_dep_cd=h.ip_adm_to_ward)
left join
    pbt_opd_icd10h g on(g.pb_cmp_cd=h.pb_cmp_cd and g.ip_an=a.ip_an)
where a.pb_cmp_cd=apb_cmp_cd and h.ip_adm_date between ab_admit_date and an_admit_date
    --and a.FN_DOC_DATE between '2012-01-01' and '2012-01-25'
    and a.FN_PAY_STS='' and a.IP_AN=''

    ;
end


select * from pbt_opd_icd10h where pb_cmp_cd='1' and op_hn='2009002055'

convert

select * from table(f_check_icd10_ipd('1', '2012-01-01', '2012-01-30')) as ipd order by ip_admit_date


select * from pbt_opd_icd10h where

select * from pbm_cmp


select * from fnm_code where fn_cd_des='2.6.52'


select * from FNT_DEPOSIT_D

select * from opm_pt_local where op_hn='2010016123'

select sum(FN_DEPOSIT_AMT) as SUM_DEPOSIT_AMT from FNT_DEPOSIT_D where FN_DOC_NO='2012000034' and pb_cmp_cd='1'

select * from FNT_DEPOSIT_D where FN_DOC_NO='2011000144' and pb_cmp_cd='1'