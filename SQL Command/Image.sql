select * from syscat.views where viewname='SEARCH_OLD_HN_MTC5'

select * from search_old_hn_mtc5

select * from opm_type



select * from DocumentInfo

select count(*) from opt_document_media

select * from SCM_USER

select * from EMM_EMPLOYEE where em_cd='400031'

select * from opt_document_media where pb_cmp_cd='1' and op_hn='2014000004'

select * from opt_document_media where pb_cmp_cd='1' and type_id=11

update opt_document_media set type_id=12 where type_id=11

select * from "DocumentInfo"


select * from "DocumentTopic"

select * from DocumentTopic

update DocumentTopic set rootpath='c:\ImageTest' where id=1

update DocumentTopic set rootpath='d:\images' where id=1

create table DocumentTopic
(
    ID int GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
    COMPANYID VARCHAR (20),
    TOPICNAME VARCHAR (100),
    ROOTPATH VARCHAR (254),
    ISENCRYPTED int default 0
);

insert into DocumentTopic(COMPANYID, TOPICNAME, ROOTPATH, ISENCRYPTED)values('1', 'root', 'c:\Images', 0);

select * from DocumentTopic

update DocumentTopic set rootpath='d:\Images' where topicname='root'

select * from DocumentInfo

create table DocumentInfo
(
    ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
    DOCUMENTID VARCHAR (50) not null,
    GHN VARCHAR (20) not null,
    FILEPATH VARCHAR (254) not null,
    DOCUMENTTYPE VARCHAR (20) not null,
    CREATEDATE TIMESTAMP default current timestamp,
    MODIFYDATE TIMESTAMP default current timestamp,
    DOCUMENTTOPIC_ID int not null
);

create unique index uix_DocumentInfo1 on DocumentInfo(DOCUMENTID);

select * from DocumentInfo


op_hn=2007030434

select * from


select * from opm_pt_local where pb_cmp_cd='1' and op_hn= '2013086947'

select * from opm_pt where op_hn= '2013086947'

select * from OPM_TYPE

insert into OPM_TYPE(description, description1, order_number)values('NurseNote - OPD', 'Nurse Note - OPD', 10);
insert into OPM_TYPE(description, description1, order_number)values('NurseNote - IPD', 'Nurse Note - IPD', 11);

select * from opt_document_media where op_hn='2013086947' and type_id=8

select * from opm_pt_local where op_hn='2013086947' and pb_cmp_cd='1' -- 2013022713;
select * from opm_pt_local where op_hn='2005023405' and pb_cmp_cd='1' -- 2005023405;
select * from opm_pt_local where op_hn='2005023636' and pb_cmp_cd='1' -- 2005023636;
select * from opm_pt_local where op_hn='2005022757' and pb_cmp_cd='1' -- 2005022757;
select * from opm_pt_local where op_hn='2005023020' and pb_cmp_cd='1' -- 2005023020;
select * from opm_pt_local where op_hn='2006002126' and pb_cmp_cd='1' -- 2006002126;
select * from opm_pt_local where op_hn='1996041792' and pb_cmp_cd='1' -- 1996041792;
select * from opm_pt_local where op_hn='2006002062' and pb_cmp_cd='1' -- 2006002062;

--update opt_document_media set where op_hn='2007030434' and pb_cmp_cd='1'

select * from OPM_PT_LOCAL where op_hn_local='2013022713' and pb_cmp_cd='1'

drop table opt_document_media

create table opt_document_media
(
       id int GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       type_id int not null default 0,
       page_no int default 0,
       pb_cmp_cd varchar(20) not null default '',
       op_hn varchar(20) not null default '',
       ip_an varchar(20) not null default '',
       op_vt_no int default null,
       op_vt_date date default null,
       op_asgn_no int default null,
       op_asgn_date date default null,
       media_id varchar(50) not null,
       media_type varchar(20) not null,
       pb_memo LONG VARCHAR,
       pb_user_create varchar(20) not null,
       pb_user_last varchar(20) not null,
       pb_user_now varchar(20) not null,
       version int default 0,
       CREATEDATE TIMESTAMP default current timestamp,
       MODIFYDATE TIMESTAMP default current timestamp
);

--drop index pk_opt_doc_media1;
select * from  opt_document_media

create index pk_opt_doc_media1 on opt_document_media(pb_cmp_cd, type_id, op_hn, ip_an, op_vt_no, op_vt_date, op_asgn_no, op_asgn_date);

select * from opt_document_media

drop view prt_reg_scancard

CREATE view prt_reg_scancard
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        pt_name,
        op_addr
    ) AS
SELECT
    b.pb_cmp_cd,
    a.op_hn AS op_hn,
    b.op_hn_local AS op_hn_local,
    (a.pb_pfx_des||' '|| a.op_name||'  '||a.op_sname) AS pt_name,
    (a.op_addr ||' '||c.pb_dist_des||' '||d.pb_ampr_des||'  '|| g.pb_prov_des||' '|| a.pb_post_cd ||'  '||a.op_tel) AS op_addr
FROM opm_pt a
LEFT JOIN
    opm_pt_local b ON(b.op_hn=a.op_hn)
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
    
CREATE view prt_reg_scancard1
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        Patientinfo
    ) AS
SELECT
pb_cmp_cd,
op_hn,
op_hn_local,pt_name||' '|| op_addr as Patientinfo from prt_reg_scancard


drop table opm_type;

create table opm_type
(
       id int GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       description varchar(255) not null default '',
       description1 varchar(255) not null default '',
       --description varchar(255) not null default '',
       status varchar(1) not null default '',
       order_number int default 0,
       pb_user_create varchar(20) default '',
       pb_user_last varchar(20) default '',
       pb_user_now varchar(20) default '',
       pb_now timestamp default current timestamp
)

select * from opm_type

update opm_type set Description1='ºŸÈªË«¬∑’Ë¡“ 2557' where id=2

insert into opm_type(description, status, description1, order_number)values('OPD Card', 'T', 'OPD', 1);
insert into opm_type(description, description1, order_number)values('VISIT', 'VISIT', 2);
insert into opm_type(description, description1, order_number)values('Phar', 'Phar', 3);
insert into opm_type(description, description1, order_number)values('Xray', 'Xray', 4);
insert into opm_type(description, description1, order_number)values('Lab', 'Lab', 5);

insert into opm_type(description, status, description1, order_number)values('VN 2557', 'T', 'VN57', 6);
insert into opm_type(description, status, description1, order_number)values('VN 2556-2557', 'T', 'VN56-57', 7);
insert into opm_type(description, description1, order_number)values('Summary report - OPD', 'SR-OPD', 8);
insert into opm_type(description, description1, order_number)values('Summary report - IPD', 'SR-IPD', 9);

select * from PBM_ICD10

select * from opm_type

select * from o

select * from opt_document_media

select op_hn from opt_document_media group by op_hn

select * from opt_document_media where op_hn='2013000203'


select * from syscat.views where viewname='RPT_FIN_OPD_DOCNO1'

select * from SYSCAT.FUNCTIONS where funcschema='DB2ADMIN'

where viewname='RPT_FIN_OPD_DOCNO1'


CREATE view rpt_fin_opd_docno1
    (
        fn_doc_type,
        fn_doc_des,
        op_hn_local,
        pb_now,
        OP_VT_DATE,
        OP_VT_NO,
        OP_ASGN_DATE,
        OP_ASGN_NO,
        PHARDiffDate,
        Time,
        pb_user_now,
        fn_doc_no,
        pb_cmp_cd,
        op_hn,
        pt_name,
        fn_paid_amt,
        fn_disc_amt,
        fn_total_amt,
        fn_pay_cd,
        FN_PAY_DES,
        ar_cd,
        ar_name,
        fn_pay_sts,
        ip_an,
        user_name,
        depertment,
        PHAR_DATE,
        PHAR_OPD_COUNT
    ) AS
SELECT
    a.fn_doc_type,
    f.fn_doc_des,
    g.op_hn_local,
    a.pb_now,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    (
    CASE
        WHEN f_PHAR_DATE(a.PB_CMP_CD, A.OP_HN, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date) is null
        THEN null
        ELSE f_timediff(a.pb_now, f_PHAR_DATE(a.PB_CMP_CD, A.OP_HN, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date))
    END
    ) AS PHARDiffDate,
    Time(a.pb_now) AS Time,
    a.pb_user_now,
    a.fn_doc_no,
    a.pb_cmp_cd,
    a.op_hn,
    rtrim(ltrim(b.pb_pfx_des||' '||b.op_name||' '||b.op_sname)) AS pt_name,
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
    ) AS fn_total_amt,
    a.fn_pay_cd,
    h.FN_PAY_DES,
    a.ar_cd,
    l.name1 AS ar_name,
    a.fn_pay_sts,
    a.ip_an,
    (d.pb_pfx_des||'  '||d.em_name||' '||d.em_sname) AS user_name,
    z.pb_dep_des AS depertment,
    f_PHAR_DATE(a.PB_CMP_CD, A.OP_HN, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date) AS PHAR_DATE,
    f_PHAR_OPD_COUNT(a.PB_CMP_CD, A.OP_HN, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date) AS PHAR_OPD_COUNT
FROM fnt_recept_head a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    scm_user_detail c ON(c.pb_user=a.pb_user_now
    AND c.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    emm_employee d ON(d.em_cd=c.em_cd
    AND d.em_cmp_cd=c.em_cd)
LEFT JOIN
    fnm_document_type f ON(f.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    opm_pt_local g ON(g.pb_cmp_cd=a.pb_cmp_cd
    AND g.op_hn=a.op_hn)
LEFT JOIN
    fnm_pay h ON(h.FN_PAY_CD=a.FN_PAY_CD)
LEFT JOIN
    bcar l ON(l.code=a.ar_cd)
LEFT JOIN
    OPT_ASSIGN P ON(P.PB_CMP_CD=A.PB_CMP_CD
    AND P.OP_HN=A.OP_HN
    AND P.OP_VT_NO=A.OP_VT_NO
    AND P.OP_VT_DATE=A.OP_VT_DATE
    AND P.OP_ASGN_NO=A.OP_ASGN_NO
    AND P.OP_ASGN_DATE=A.OP_ASGN_DATE)
LEFT JOIN
    PBM_DEPART Z ON(Z.PB_DEP_CD=P.PB_DEP_CD
    AND Z.PB_DEP_CMP_CD=A.PB_CMP_CD)


select * from scm_user

select * from scm_user where pb_user='490144'

select * from scm_user where pb_user='virtual'

drop table opt_document_media;

create table opt_document_media
(
       id int GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       type_id int not null default 0,
       page_no int default 0,
       pb_cmp_cd varchar(20) not null default '',
       op_hn varchar(20) not null default '',
       ip_an varchar(20) not null default '',
       op_vt_no int default null,
       op_vt_date date default null,
       op_asgn_no int default null,
       op_asgn_date date default null,
       media_id varchar(50) not null,
       media_type varchar(20) not null,
       pb_memo LONGVARCHAR,
       pb_user_create varchar(20) not null,
       pb_user_last varchar(20) not null,
       pb_user_now varchar(20) not null,
       version int default 0
       
)

drop index pk_opt_doc_media1;

create index pk_opt_doc_media1 on opt_document_media(pb_cmp_cd, type_id, op_hn, ip_an, op_vt_no, op_vt_date, op_asgn_no, op_asgn_date);
--create index pk_opt_doc_media2 on opt_document_media(media_id);

select * from opm_type


20130612-133858-675460-kjmqgU7690GRdrmlObz1kA


select * from SCM_USER_DETAIL where em_cd='490200'

update SCM_USER_DETAIL set pb_icd109_sts='1' where em_cd='490200' and pb_cmp_cd='1'

select * from opt_document_media where id=2655

select * from opt_document_media where Media_id='140106153207060907STGENCCJKUB5ORRAB4BCPAAA'

select * from "DocumentInfo" where id=2655


select * from syscat.views where viewname='V_REG_FINOPD'

drop view v_reg_finopd

CREATE view v_reg_finopd
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        ptname,
        fn_pay_des,
        op_card_date,
        op_opd_card_date,
        op_new_sts,
        OP_ASGN_DATE,
        OP_ASGN_TIME,
        OP_ASGN_NO,
        OP_VT_NO
    ) AS
SELECT
    a.pb_cmp_cd,
    a.op_hn,
    c.op_hn_local,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    d.fn_pay_des,
    c.op_card_date,
    c.op_opd_card_date,
    c.op_new_sts,
    a.OP_ASGN_DATE,
    a.OP_ASGN_TIME,
    a.OP_ASGN_NO,
    a.OP_VT_NO
FROM opt_assign a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.op_hn=a.op_hn
    AND c.PB_CMP_CD=a.pb_cmp_cd)
LEFT JOIN
    fnm_pay d ON(d.fn_pay_cd=a.fn_pay_cd)
where a.op_asgn_sts<>'CANCEL'

select * from  opt_assign where pb_cmp_cd='1' and op_vt_date='2013-01-15' and op_asgn_sts='CANCEL'


alter table opt_document_media add pb_memo LONG VARCHAR


select * from opt_document_media

select * from opm_type

select * from PBT_OPD_ICD10D

select * from opt_assign

select * from OPM_PT

select * from pbm_icd10

drop view v_opdpt

create view v_opdpt(PB_CMP_CD, OP_VT_DATE, op_hn_local, pt_name, op_id_no, icd10_diag_cd, pb_icd10_des)
as
SELECT
    a.PB_CMP_CD, a.OP_VT_DATE, d.op_hn_local, (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) as pt_name, c.op_id_no, b.icd10_diag_cd, e.pb_icd10_des
FROM opt_assign a
LEFT JOIN
    PBT_OPD_ICD10D b ON(a.pb_cmp_cd=b.pb_cmp_cd
    AND a.op_hn=a.op_hn
    AND a.op_vt_date=b.op_vt_date
    AND a.op_vt_no=b.op_vt_no
    AND a.op_asgn_date=a.op_asgn_date
    AND a.op_asgn_no=a.op_asgn_no)
LEFT JOIN
  opm_pt c on(c.op_hn=a.op_hn)
LEFT JOIN
  opm_pt_local d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn)
LEFT JOIN
  pbm_icd10 e on(e.pb_icd10_cd=b.icd10_diag_cd)
left join
  fnm_pay f on(f.fn_pay_cd=a.fn_pay_cd)
WHERE --a.pb_cmp_cd='1'
    b.icd10_type=1
    and a.op_asgn_sts=''
    and f.fn_pay_cd2='S'
    --and a.OP_VT_DATE='2013-12-01'

select * from syscat.views where viewname='V_REG_FINOPD'

drop view v_reg_finopd

select * from fnm_pay

 CREATE view v_reg_finopd
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        ptname,
        fn_pay_des,
        op_card_date,
        op_opd_card_date,
        op_new_sts,
        OP_ASGN_DATE,
        OP_ASGN_TIME,
        OP_ASGN_NO,
        OP_VT_NO
    ) AS
SELECT
    a.pb_cmp_cd,
    a.op_hn,
    c.op_hn_local,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    d.fn_pay_des,
    c.op_card_date,
    c.op_opd_card_date,
    c.op_new_sts,
    a.OP_ASGN_DATE,
    a.OP_ASGN_TIME,
    a.OP_ASGN_NO,
    a.OP_VT_NO
FROM opt_assign a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.op_hn=a.op_hn
    AND c.PB_CMP_CD=a.pb_cmp_cd)
LEFT JOIN
    fnm_pay d ON(d.fn_pay_cd=a.fn_pay_cd)
where
a.OP_ASGN_STS=''


select id as TypeId, description, status from opm_type order by id


select '0'||ltrim(rtrim(char(id))) as TypeId, description, status from opm_type order by id


select * from PBM_DEPART where pb_dep_cmp_cd='2'

select * from SCM_USER_DETAIL where pb_cmp_cd='2'

select * from search_oprefer1 where pb_cmp_cd='2' and op_vt_date='2013-10-06' and op_hn_local='2007009317' order by op_vt_date, op_vt_no, op_asgn_date, op_asgn_no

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
        WHEN b.op_sex='???'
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



select * from fnm_pay order by pb_rec_no

select * from opt_document_media

select * from opt_assign where pb_cmp_cd='1' and op_hn='2006041587'

select * from "DocumentInfo"      --4424

select op_hn from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2006040999'


select op_hn from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2006041587'

select b.pb_pfx_des|| (b.op_name||'' ''||b.op_sname) as ptname, a.op_hn
from opm_pt_local a
left join opm_pt b on(a.OP_HN=b.op_hn)   Ch



select pb_icd10_des from PBM_ICD10


select * from opm_pt


select * from syscat.views where viewname= 'PRT_REG_CARD'


drop view prt_reg_scancard

CREATE view prt_reg_scancard
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        pt_name,
        op_addr
    ) AS
SELECT
    b.pb_cmp_cd,
    a.op_hn AS op_hn,
    b.op_hn_local AS op_hn_local,
    (a.pb_pfx_des||' '|| a.op_name||'  '||a.op_sname) AS pt_name,
    (a.op_addr ||' '||c.pb_dist_des||' '||d.pb_ampr_des||'  '|| g.pb_prov_des||' '|| a.pb_post_cd ||'  '||a.op_tel) AS op_addr
FROM opm_pt a
LEFT JOIN
    opm_pt_local b ON(b.op_hn=a.op_hn)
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
    
select * from prt_reg_scancard where pb_cmp_cd='1' and op_hn_local='2006041587'


select pb_icd10_des from PBM_ICD10

select * from PHM_DRUG

select (pt_name||' '||op_addr) as Patientinfo from prt_reg_scancard where pb_cmp_cd='1' and op_hn_local='2013000001'


select * from PBT_OPD_ICD10D where pb_cmp_cd='1' and op_vt_date='2013-01-01' and op_vt_no=42

select pb_icd9_cd, pb_icd9_des from pbm_icd9


select * from PBT_OPD_ICD10D

select * from FNM_PAY


select * from opt_assign


select * from v_opdpt where pb_cmp_cd='1' and op_vt_date between '2014-02-01 00:00:00' and '2014-02-01 00:00:00'

select * from syscat.views where viewname='V_FIN_IP_SEARCH_RPT1_1'

select * from syscat.views where viewname='V_FIN_IP_SEARCH_RPT1'

select * from

CREATE view v_fin_ip_search_rpt1
    (
        ip_cmp_cd,
        ip_an,
        op_hn,
        op_hn_local,
        ptname,
        show_sts,
        fn_pay,
        fn_disc_amt,
        fn_paid_amt,
        ip_dischr_sts_cd,
        ip_adn_to_ward_des
    ) AS
SELECT
    a.ip_cmp_cd,
    a.ip_an,
    a.op_hn,
    f.op_hn_local,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS ptname,
    a.show_sts,
    round( (
    CASE
        WHEN sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt) is null
        THEN 0
        ELSE sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt)
    END
    ), 0) AS fn_pay,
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
        AND fnt_recept_head.fn_pay_sts<>'CANCEL' )
    WHERE fnt_recept_head.PB_CMP_CD=g.PB_CMP_CD
        AND fnt_recept_head.IP_AN=g.ip_an
        AND fnt_recept_head.FN_DOC_TYPE<>'006'
    ) AS fn_disc_amt,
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
    WHERE fnt_recept_head.PB_CMP_CD=g.PB_CMP_CD
        AND fnt_recept_head.IP_AN=g.ip_an
        AND fnt_recept_head.FN_DOC_TYPE<>'006'
    ) AS fn_paid_amt,
    a.ip_dischr_sts_cd,
    l.ip_ward_des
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
    emm_employee v ON(v.em_cmp_cd=a.ip_att_dr1_cmp_cd
    AND v.em_cd=a.ip_att_dr1 )
LEFT JOIN
    ipm_ward l ON (l.pb_cmp_cd=a.IP_CMP_CD
    AND l.ip_ward_cd=a.IP_ADM_TO_WARD)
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
    a.ip_dischr_sts_cd,
    z.fn_deposit_no,
    v.pb_pfx_des,
    a.ip_adm_to_rm,
    l.ip_ward_des

CREATE view v_fin_ip_search_rpt1_1
    (
        ip_cmp_cd,
        ip_an,
        op_hn,
        op_hn_local,
        ptname,
        show_sts,
        fn_pay,
        fn_disc_amt,
        fn_paid_amt,
        Arrears,
        ip_dischr_sts_cd,
        ip_adn_to_ward_des
    ) AS
SELECT
    ip_cmp_cd,
    ip_an,
    op_hn,
    op_hn_local,
    ptname,
    show_sts,
    fn_pay,
    fn_disc_amt,
    fn_paid_amt,
    (fn_pay-fn_disc_amt-fn_paid_amt) AS Arrears,
    ip_dischr_sts_cd,
    ip_adn_to_ward_des
FROM v_fin_ip_search_rpt1

select * from

drop view v_detail_summary

create view v_detail_summary(pb_cmp_cd, ip_an, fn_doc_no, fn_cd, fn_doc_type, fn_desthi,
paid, disc)
as
select a.pb_cmp_cd, a.ip_an, b.fn_doc_no, b.fn_cd, b.fn_doc_type, c.fn_desthi,
sum(b.fn_paid_amt) as paid, sum(b.fn_disc_amt) as disc from FNT_RECEPT_HEAD a
left join FNT_RECEPT_DETAIL b on(b.pb_cmp_cd=a.pb_cmp_cd and a.FN_DOC_NO=b.fn_doc_no and a.FN_DOC_TYPE=b.fn_doc_type)
left join FNM_CODE c on(c.fn_cd=b.fn_cd)
where --a.pb_cmp_cd='17' and a.ip_an='2010000237' and
a.FN_PAY_STS=''
group by a.pb_cmp_cd, a.ip_an, b.fn_doc_no, b.fn_cd, b.fn_doc_type, c.fn_desthi


select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd ='17' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an

select * from v_detail_summary1 where pb_cmp_cd='17' and ip_an='2013000179' order by fn_cd

create view v_detail_summary1(pb_cmp_cd, ip_an, fn_cd, fn_desthi, paid, disc)
as
select pb_cmp_cd, ip_an, fn_cd, fn_desthi, sum(paid) as paid, sum(disc) as disc from v_detail_summary --where pb_cmp_cd='17' and ip_an='2010000237'
group by pb_cmp_cd, ip_an, fn_cd, fn_desthi

select * from FNT_RECEPT_HEAD where pb_cmp_cd='17' and ip_an='2010000082'

select * from FNM_CODE

select * from FNT_RECEPT_DETAIL where pb_cmp_cd='17' and FNT_RECEPT_DETAIL.FN_DOC_NO='2010000052' and FNT_RECEPT_DETAIL.FN_DOC_TYPE='001'

select * from PBM_CMP

update PBM_CMP set pb_def_prt='KNT REPORTS\' where pb_cmp_cd='15'

select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd='17' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an

select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and ar_cd='560294' and fn_doc_date='2013-12-26'

update FNT_RECEPT_HEAD set fn_pay_sts='CANCEL' where pb_cmp_cd='50' and ar_cd='560294' and fn_doc_date='2013-12-26'

A010 Typhoid fever
A039 Shigellosis, unspecified


select * from syscat.views where viewname='V_DETAIL_SUMMARY1'

select * from syscat.views where viewname='V_DETAIL_SUMMARY'

drop view v_detail_summary

CREATE view v_detail_summary
    (
        pb_cmp_cd,
        ip_an,
        fn_doc_no,
        fn_cd,
        fn_doc_type,
        fn_desthi,
        paid,
        disc
    ) AS
SELECT
    a.pb_cmp_cd,
    a.ip_an,
    b.fn_doc_no,
    b.fn_cd,
    b.fn_doc_type,
    c.fn_desthi,
    sum(b.fn_paid_amt) AS paid,
    sum(b.fn_disc_amt) AS disc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON(b.pb_cmp_cd=a.pb_cmp_cd
    AND a.FN_DOC_NO=b.fn_doc_no
    AND a.FN_DOC_TYPE=b.fn_doc_type)
LEFT JOIN
    FNM_CODE c ON(c.fn_cd=b.fn_cd)
WHERE --a.pb_cmp_cd='17' and a.ip_an='2010000237' and
    a.FN_PAY_STS='' and a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.pb_cmp_cd,
    a.ip_an,
    b.fn_doc_no,
    b.fn_cd,
    b.fn_doc_type,
    c.fn_desthi
    
drop view v_detail_summary1

CREATE view v_detail_summary1
    (
        pb_cmp_cd,
        ip_an,
        fn_cd,
        fn_desthi,
        paid,
        disc
    ) AS
SELECT
    pb_cmp_cd,
    ip_an,
    fn_cd,
    fn_desthi,
    sum(paid) AS paid,
    sum(disc) AS disc
FROM v_detail_summary --where pb_cmp_cd='17' and ip_an='2010000237'
GROUP BY pb_cmp_cd,
    ip_an,
    fn_cd,
    fn_desthi
    
    
    
select * from v_detail_summary1 where pb_cmp_cd='17' and ip_an='2012000096'

select * from v_detail_summary where pb_cmp_cd='17' and ip_an='2012000096'



select * from PBM_CMP


select b.pb_icd10_cd from PBT_OPD_ICD10D a left join PBM_ICD10 b on(b.pb_icd10_cd=a.icd10_diag_cd) where a.pb_cmp_cd='2' and a.op_hn='2014002212' and a.op_vt_date='2014-01-12' and a.OP_VT_NO=95 and a.OP_ASGN_DATE='2014-01-12' and a.OP_ASGN_NO=96

select * from PBT_OPD_ICD10D where --pb_cmp_cd='1' and
op_vt_date between '2014-01-01' and '2014-01-31' and icd10_diag_cd='A09'

update PBT_OPD_ICD10D set icd10_diag_cd='A099' where op_vt_date between '2014-01-01' and '2014-01-31' and icd10_diag_cd='A09'

update PBT_OPD_ICD10D set icd10_diag_cd='A099' where op_vt_date between '2014-02-01' and '2014-02-28' and icd10_diag_cd='A09'

update PBT_OPD_ICD10D set icd10_diag_cd='A099' where op_vt_date between '2014-03-01' and '2014-03-21' and icd10_diag_cd='A09'


update PBT_OPD_ICD10D set icd10_diag_cd='M545' where op_vt_date between '2014-01-01' and '2014-01-31' and icd10_diag_cd='M5456'

update PBT_OPD_ICD10D set icd10_diag_cd='M545' where op_vt_date between '2014-02-01' and '2014-02-28' and icd10_diag_cd='M5456'

update PBT_OPD_ICD10D set icd10_diag_cd='M545' where op_vt_date between '2014-03-01' and '2014-03-21' and icd10_diag_cd='M5456'


select * from PBT_OPD_ICD10H

select * from PBT_OPD_ICD10D where pb_cmp_cd='1' and
op_vt_date between '2014-01-01' and '2014-01-31' and icd10_diag_cd like '%A09%'

select * from PBT_IPD_ICD10D where pb_cmp_cd='1' and
op_vt_date between '2014-01-01' and '2014-01-31' and icd10_diag_cd like '%A09%'


select * from PBT_OPD_ICD10D where pb_cmp_cd='2' and
op_vt_date between '2014-01-01' and '2014-01-31' and icd10_diag_cd like '%A09%'

select ICD9_DIAG_CD from PBT_OPD_ICD9

select * from PBM_ICD9

select b.pb_icd9_cd from PBT_OPD_ICD9 a left join PBM_ICD9 b on(b.pb_icd9_cd=a.icd9_diag_cd)
where a.pb_cmp_cd='1' and a.op_hn='2003005918' and a.op_vt_date='2014-03-17' and a.OP_VT_NO=832 and a.OP_ASGN_DATE='2014-03-17' and a.OP_ASGN_NO=1042

select * from OPT_ASSIGN a where a.pb_cmp_cd='1' and a.op_hn='2003005918' and a.op_vt_date='2014-03-17' and a.OP_VT_NO=832 and a.OP_ASGN_DATE='2014-03-17' and a.OP_ASGN_NO=1042

select * from PBM_ICD10 where pb_icd10_cd='A090'

select * from PBM_ICD10 where pb_icd10cd_old<>''

update PBM_ICD10 set pb_icd10cd_old='' where pb_icd10cd_old<>''


select * from PBM_ICD9 where pb_icd9cd_old<>''

update PBM_ICD9 set pb_icd9cd_old='' where pb_icd9cd_old<>''

NHibernate.SQL: 2014-03-21 15:44:04,891 [80] DEBUG NHibernate.SQL [(null)] -
SELECT
    this_.Id AS Id37_0_,
    this_.Version AS Version37_0_,
    this_.pb_cmp_cd AS pb3_37_0_,
    this_.op_hn AS op4_37_0_,
    this_.ip_an AS ip5_37_0_,
    this_.Page_no AS Page6_37_0_,
    this_.Type_Id AS Type7_37_0_,
    this_.op_vt_no AS op8_37_0_,
    this_.op_vt_date AS op9_37_0_,
    this_.op_asgn_no AS op10_37_0_,
    this_.op_asgn_date AS op11_37_0_,
    this_.media_id AS media12_37_0_,
    this_.media_type AS media13_37_0_,
    this_.pb_user_create AS pb14_37_0_,
    this_.pb_user_last AS pb15_37_0_,
    this_.pb_user_now AS pb16_37_0_,
    this_.pb_memo AS pb17_37_0_
FROM opt_document_media this_
WHERE this_.pb_cmp_cd = ?
    AND this_.op_hn = ?
    AND this_.op_vt_date = ?
ORDER BY this_.Type_Id asc,
    this_.op_asgn_date desc,
    this_.op_asgn_no desc,
    this_.Id desc;
    p0 = '1' [Type: String (1)],
    p1 = '2013000001' [Type: String (10)],
    p2 = 5/01/2014 12:00:00 AM [Type: DateTime (16)]
    
    
select count(*) from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570006';

update FNT_RECEPT_HEAD set ar_cd='570007' where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570006';

select count(*) from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570008';

update FNT_RECEPT_HEAD set ar_cd='570007' where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570008';

select count(*) from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570009';

update FNT_RECEPT_HEAD set ar_cd='570007' where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570009';

select count(*) from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570010';

update FNT_RECEPT_HEAD set ar_cd='570007' where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570010';

select count(*) from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570011';

update FNT_RECEPT_HEAD set ar_cd='570007' where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570011';

select count(*) from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570012';

update FNT_RECEPT_HEAD set ar_cd='570007' where pb_cmp_cd='50' and fn_doc_type='002' and ar_cd='570012';



select * from FNT_OP_KEEP

select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002' and op_vt_date='2013-09-16'

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='50' and fn_doc_type='002'
and fn_doc_no = (select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002' and op_vt_date='2013-09-16')

select fn_doc_no from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='50' and fn_doc_type='002'
and fn_doc_no in (select fn_doc_no from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002' and op_vt_date='2013-09-16')
and fn_sts<>'CANCEL' and op_vt_no between 1 and 200
--group by fn_doc_no FETCH FIRST 1000 ROW ONLY


select * from where pb_cmp_cd='50' and op_hn in (select fn_doc_no from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002'
and op_vt_date='2013-09-16')

update FNT_RECEPT_DETAIL_OPD set fn_sts='CANCEL' where pb_cmp_cd='50' and fn_doc_type='002' and fn_sts<>'CANCEL'
and (fn_doc_no in
(select fn_doc_no from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002'
and op_vt_date='2013-09-16' and op_vt_no between 1 and 200))

update FNT_RECEPT_DETAIL_OPD set fn_sts='CANCEL' where pb_cmp_cd='50' and fn_doc_type='002' and fn_sts<>'CANCEL'
and (fn_doc_no in
(select fn_doc_no from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002'
and op_vt_date='2013-09-16' and op_vt_no between 200 and 400))


update FNT_RECEPT_DETAIL_OPD set fn_sts='CANCEL' where pb_cmp_cd='50' and fn_doc_type='002' and fn_sts<>'CANCEL'
and (fn_doc_no in
(select fn_doc_no from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002'
and op_vt_date='2013-09-16' )

update FNT_RECEPT_DETAIL_OPD set fn_sts='CANCEL' where pb_cmp_cd='50' and fn_doc_type='002' and fn_sts<>'CANCEL'
and (fn_doc_no in
(select fn_doc_no from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002'
and op_vt_date='2013-09-16' and op_vt_no between 600 and 800))

update FNT_RECEPT_DETAIL_OPD set fn_sts='CANCEL' where pb_cmp_cd='50' and fn_doc_type='002' and fn_sts<>'CANCEL'
and (fn_doc_no in
(select fn_doc_no from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002'
and op_vt_date='2013-09-16' and op_vt_no between 800 and 1000))

update FNT_RECEPT_DETAIL_OPD set fn_sts='CANCEL' where pb_cmp_cd='50' and fn_doc_type='002' and fn_sts<>'CANCEL'
and (fn_doc_no in
(select fn_doc_no from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002'
and op_vt_date='2013-09-16' and op_vt_no between 1000 and 1200))

update FNT_RECEPT_DETAIL_OPD set fn_sts='CANCEL' where pb_cmp_cd='50' and fn_doc_type='002' and fn_sts<>'CANCEL'
and (fn_doc_no in
(select fn_doc_no from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002'
and op_vt_date='2013-09-16' and op_vt_no between 1200 and 1400))

update FNT_RECEPT_DETAIL_OPD set fn_sts='CANCEL' where pb_cmp_cd='50' and fn_doc_type='002' and fn_sts<>'CANCEL'
and fn_doc_no='2013022352'


select count(op_hn) from OPT_ASSIGN where pb_cmp_cd='50' and op_asgn_fn_sts='LOCKED' and  op_hn in
(select op_hn from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002' and op_vt_date='2013-09-16')


update OPT_ASSIGN set op_asgn_fn_sts='' where pb_cmp_cd='50' and op_asgn_fn_sts='LOCKED' and  op_hn in
(select op_hn from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002' and op_vt_date='2013-09-16')

update OPT_ASSIGN set op_asgn_fn_sts='' where pb_cmp_cd='50' and op_asgn_fn_sts='LOCKED' and  op_hn in
(select op_hn from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002' and op_vt_date='2013-09-24')

select count(op_hn) from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002'
and op_vt_date='2013-09-16'

select * from OPT_ASSIGN where pb_cmp_cd='50' and op_vt_date='2013-09-16'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002' and op_vt_date='2013-09-24'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_pay_sts='CANCEL'

update FNT_RECEPT_HEAD set fn_pay_sts='CANCEL' where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002' and op_vt_date='2013-09-16'



update FNT_RECEPT_HEAD set fn_pay_sts='CANCEL' where pb_cmp_cd='50' and fn_doc_date='2013-12-26' and fn_doc_type='002' and op_vt_date='2013-09-24'

select * from   FNT_RECEPT_HEAD  where pb_cmp_cd='50' and fn_doc_no='2014000089'


select char(date(pb_now), local)||' '||char(time(pb_now), local) from opm_pt

select * from fnm_code

alter table fnm_code add fn_extgrpdoc_cd varchar(20) default ''

select * from fnm_code

select * from opm_pt_local where pb_cmp_cd='23'

select * from PBM_CMP

select * from IPT_VISIT where ip_cmp_cd='23' and ip_an='2014000007'


select * from IPT_VISIT where ip_cmp_cd='23' and ip_an='2014000007'

select pb_prov_cd, pb_prov_des from pbm_prov


select * from PBM_AMPR

select * from PBM_DIST

select pb_ampr_cd, pb_ampr_des, pb_prov_cd from PBM_AMPR

update IPT_VISIT set fn_pay_cd='2' where ip_cmp_cd='23' and ip_an='2014000007' and fn_pay_cd='1'


select * from OPT_ASSIGN where pb_cmp_cd='50' and op_hn='2014025480'

select * from EMM_EMPLOYEE where em_cd='510147'

select * from  scm_user where pb_user='510147'

insert into fnt_reg_contract (pb_cmp_cd, op_hn, op_reg_no, op_ar_cd, op_expire_date, op_reg_date, op_pay_ipd, op_pay_opd, pb_user_create, pb_user_last, pb_user_now, op_pay_er, op_pay_room, op_pay_df, op_pay_summary)values (''1'', ''00000156'', ''1234567890'', '',n-008'', ''2014-04-30 00:00:00'', ''2014-04-10 00:00:00'', ''0.00'', ''255.00'', ''mrh'', ''mrh'', ''mrh'', ''0.00'', ''0.00'', ''0.00'', ''0.00'')

select pb_icd10_cd, pb_icd10_des from pbm_icd10

select * from PBM_DEPART

select * from EMM_EMPLOYEE

select pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='00000156' order by op_asgn_date, op_asgn_no

select '' as PH_COMBNAME, '5ª’ 6‡¥◊Õπ 9«—π' as ages, a.* from prt_COMBNAME a where a.op_hn='00000156' and a.pb_cmp_cd='1' and a.op_vt_date='2014-04-18 00:00:00' and a.op_asgn_date='2014-04-18 00:00:00' and a.op_vt_no=1 and a.op_asgn_no=1



select * from PBM_CMP

select sum(fn_amt) from FNT_OP_KEEP where pb_cmp_cd='32' and op_hn='2012061012' and op_vt_date='2014-04-23' --and pb_req_cd='/SUC-01K'

select * from opm_pt


select * from amt_head where pb_cmp_cd='9' and

select * from PBT_OPD_ICD10H

select * from PBT_OPD_ICD10D

icd10_daig_cd

select * from PBM_ICD10

pb_icd10_cd

select char(op_birth, local) from OPM_PT where op_hn='2013000001'

select char(date(op_birth), local) from OPM_PT where op_hn='2013000001'

select * from


CREATE TABLE record(id INT, record XML)

drop TABLE record;

create table LockRecord(id int,  XML)

select * from PBM_CMP

select * from OPM_PT_LOCAL where pb_cmp_cd='9' and op_hn_local='2011000958'

select * from OPM_PT_LOCAL where pb_cmp_cd='1' and op_hn='2011026151'

select * from OPM_PT_LOCAL where op_hn='2011026151'

select * from opm_pt where op_hn='2011026151'

select * from scm_user

select * from pbm_cmp

select * from SCM_USER_DETAIL where pb_cmp_cd='22' and pb_user='320128'

update SCM_USER_DETAIL set pb_mas_fn_sts='1' where pb_cmp_cd='22' and pb_user='320128'


select * from EMM_EMPLOYEE where em_name='πæ«√√≥' and em_sname = 'æ√À¡π–'


lStatus


select * from FNT_IP_KEEP where  pb_cmp_cd='23' and ip_an='2013000009'

update FNT_IP_KEEP set fn_amt=0 where pb_cmp_cd='23' and ip_an='2013000009' and recno=6873195  and fn_amt=380

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2014004889'


update fnt_ip_keep set fn_amt=8050 where recno=6896940


SELECT
    row_number() over(PARTITION BY OPT_ASSIGN.PB_NOW_CD
ORDER BY OPT_VISIT.OP_VT_DATE DESC, OPT_ASSIGN.PB_FRM_STAMP ) Q,
    OPT_VISIT.PB_CMP_CD,
    PBM_CMP.PB_CMP_DES,
    OPT_VISIT.OP_VT_DATE,
    OPT_VISIT.OP_VT_NO,
    OPT_VISIT.OP_VT_TIME,
    OPT_ASSIGN.OP_ASGN_DATE,
    OPT_ASSIGN.OP_ASGN_NO,
    OPT_ASSIGN.OP_ASGN_TIME,
    OPT_VISIT.OP_HN,
    OPM_PT_LOCAL.OP_HN_LOCAL,
    OPT_VISIT.OP_WEIGHT,
    OPT_VISIT.OP_BMI,
    OPT_VISIT.OP_PULSE,
    OPT_VISIT.OP_RESPI,
    OPT_VISIT.OP_BLD_UP,
    OPT_VISIT.OP_BLD_DN,
    OPT_VISIT.OP_TEMP,
    OPT_VISIT.OP_HIGHT,
    OPT_VISIT.OP_CRIME_FLG,
    OPT_VISIT.OP_VT_STS,
    OPT_VISIT.OP_PATIENT_TYPE,
    OPT_VISIT.PB_USER_NOW,
    OPT_VISIT.OP_ER_STS,
    (OPM_PT.PB_PFX_DES||' '||OPM_PT.OP_NAME||' '||OPM_PT.OP_SNAME) AS PT_NAME,
    OPM_PT.FN_PAY_CD FN_PAY_CD1,
    OPM_PT.FN_PAY_CD2,
    OPM_PT.FN_PAY_CD3,
    FNM_PAY_BIND.FN_PAY_DES FN_PAY_DES_BIND,
    FNM_PAY_JOIN.FN_PAY_DES FN_PAY_DES_JOIN,
    FNM_PAY_LAST.FN_PAY_DES FN_PAY_DES_LAST,
    OPM_PT.OP_BIRTH,
    EMM_EMPLOYEE.EM_DR_LICNO,
    CASE year(OPM_PT.OP_BIRTH)
        WHEN 1899
        THEN null
        ELSE year(CURRENT TIMESTAMP - OPM_PT.OP_BIRTH)
    END
    AGE_YEAR,
    CASE year(OPM_PT.OP_BIRTH)
        WHEN 1899
        THEN null
        ELSE month(CURRENT TIMESTAMP - OPM_PT.OP_BIRTH)
    END
    AGE_MONTH,
    CASE year(OPM_PT.OP_BIRTH)
        WHEN 1899
        THEN null
        ELSE day(CURRENT TIMESTAMP - OPM_PT.OP_BIRTH)
    END
    AGE_DAY,
    OPM_PT.OP_SEX,
    OPM_PT.OP_BLD_GRP,
    OPM_PT.OP_MRY_STS,
    PBM_RECORD_STATUS.PB_REC_DES_ENG AS VISIT_REC_DES,
    OPT_ASSIGN.DR_CD,
    (EMM_EMPLOYEE.PB_PFX_DES||' '||EMM_EMPLOYEE.EM_NAME||' '||EMM_EMPLOYEE.EM_SNAME) DR_NAME,
    OPT_ASSIGN.PB_DEP_CD,
    PBM_DEPART.PB_DEP_DES,
    OPT_ASSIGN.PB_SEC_CD,
    PBM_SECTION.PB_SEC_DES,
    OPT_ASSIGN.FN_PAY_CD,
    FNM_PAY.FN_PAY_DES,
    FNM_PAY.FN_PAY_STS,
    FNM_PAY.FN_PRIOPD,
    OPT_ASSIGN.OP_ASGN_FN_STS,
    OPT_ASSIGN.AR_CODE,
    ASGNFNSTS.PB_REC_DES AS ASGN_FN_STS,
    OPT_ASSIGN.LB_STS,
    OPT_ASSIGN.XR_STS,
    OPT_ASSIGN.PH_STS,
    OPT_ASSIGN.DF_STS,
    OPT_ASSIGN.APT_STS,
    OPT_ASSIGN.DEN_STS,
    OPT_ASSIGN.OTHR_STS,
    OPT_ASSIGN.OP_ASGN_STS,
    ASGN_RECORD_STATUS.PB_REC_DES_ENG AS ASGN_REC_DES,
    OPT_ASSIGN.PB_USER_NOW,
    OPT_ASSIGN.PB_NOW_IP,
    OPT_ASSIGN.LB_REQ_NO,
    OPT_ASSIGN.LB_REC_CD,
    OPT_ASSIGN.XR_REQ_NO,
    OPT_ASSIGN.XR_REC_CD
FROM OPT_VISIT
INNER JOIN
    OPT_ASSIGN ON (OPT_VISIT.PB_CMP_CD = OPT_ASSIGN.PB_CMP_CD)
    AND
    (
        OPT_VISIT.OP_VT_DATE = OPT_ASSIGN.OP_VT_DATE
    )
    AND
    (
        OPT_VISIT.OP_VT_NO = OPT_ASSIGN.OP_VT_NO
    )
INNER JOIN
    OPM_PT ON ( OPT_VISIT.OP_HN = OPM_PT.OP_HN )
INNER JOIN
    OPM_PT_LOCAL ON ( OPT_VISIT.OP_HN = OPM_PT_LOCAL.OP_HN )
    AND
    (
        OPT_VISIT.PB_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD
    )
INNER JOIN
    PBM_CMP ON ( OPT_VISIT.PB_CMP_CD = PBM_CMP.PB_CMP_CD)
LEFT JOIN
    PBM_RECORD_STATUS ON ( OPT_VISIT.OP_VT_STS = PBM_RECORD_STATUS.PB_REC_CD )
LEFT JOIN
    PBM_RECORD_STATUS ASGNFNSTS ON ( OPT_ASSIGN.OP_ASGN_FN_STS = ASGNFNSTS.PB_REC_CD )
INNER JOIN
    FNM_PAY ON (OPT_ASSIGN.FN_PAY_CD = FNM_PAY.FN_PAY_CD)
LEFT JOIN
    FNM_PAY FNM_PAY_BIND ON (OPM_PT.FN_PAY_CD = FNM_PAY_BIND.FN_PAY_CD)
LEFT JOIN
    FNM_PAY FNM_PAY_JOIN ON (OPM_PT.FN_PAY_CD2 = FNM_PAY_JOIN.FN_PAY_CD)
LEFT JOIN
    FNM_PAY FNM_PAY_LAST ON (OPM_PT.FN_PAY_CD3 = FNM_PAY_LAST.FN_PAY_CD)
INNER JOIN
    EMM_EMPLOYEE ON ( OPT_ASSIGN.DR_CMP_CD = EMM_EMPLOYEE.EM_CMP_CD)
    AND
    (
        OPT_ASSIGN.DR_CD = EMM_EMPLOYEE.EM_CD
    )
INNER JOIN
    PBM_DEPART ON ( OPT_ASSIGN.PB_DEP_CMP_CD = PBM_DEPART.PB_DEP_CMP_CD)
    AND
    (
        OPT_ASSIGN.PB_DEP_CD = PBM_DEPART.PB_DEP_CD
    )
LEFT JOIN
    PBM_SECTION ON ( OPT_ASSIGN.PB_SEC_CMP_CD = PBM_SECTION.PB_SEC_CMP_CD)
    AND
    (
        OPT_ASSIGN.PB_SEC_CD = PBM_SECTION.PB_SEC_CD
    )
LEFT JOIN
    BCAR ON ( OPT_ASSIGN.AR_CODE = BCAR.CODE )
LEFT JOIN
    PBM_RECORD_STATUS ASGN_RECORD_STATUS ON ( OPT_ASSIGN.OP_ASGN_STS = ASGN_RECORD_STATUS.PB_REC_CD)
WHERE OPT_VISIT.PB_CMP_CD = '1'
    AND OPT_VISIT.OP_VT_DATE = '2014-06-10'
    AND OPT_ASSIGN.DR_CD = '341299'
ORDER BY opt_visit.OP_VT_DATE DESC,
    opt_visit.OP_VT_NO DESC,
    OPT_ASSIGN.OP_ASGN_DATE DESC,
    OPT_ASSIGN.OP_ASGN_NO DESC
    
    
    
SELECT
    row_number() over(PARTITION BY OPT_ASSIGN.PB_NOW_CD
ORDER BY OPT_VISIT.OP_VT_DATE DESC, OPT_ASSIGN.PB_FRM_STAMP ) Q,
    OPT_VISIT.PB_CMP_CD,
    PBM_CMP.PB_CMP_DES,
    OPT_VISIT.OP_VT_DATE,
    OPT_VISIT.OP_VT_NO,
    OPT_VISIT.OP_VT_TIME,
    OPT_ASSIGN.OP_ASGN_DATE,
    OPT_ASSIGN.OP_ASGN_NO,
    OPT_ASSIGN.OP_ASGN_TIME,
    OPT_VISIT.OP_HN,
    OPM_PT_LOCAL.OP_HN_LOCAL,
    OPT_VISIT.OP_WEIGHT,
    OPT_VISIT.OP_BMI,
    OPT_VISIT.OP_PULSE,
    OPT_VISIT.OP_RESPI,
    OPT_VISIT.OP_BLD_UP,
    OPT_VISIT.OP_BLD_DN,
    OPT_VISIT.OP_TEMP,
    OPT_VISIT.OP_HIGHT,
    OPT_VISIT.OP_CRIME_FLG,
    OPT_VISIT.OP_VT_STS,
    OPT_VISIT.OP_PATIENT_TYPE,
    OPT_VISIT.PB_USER_NOW,
    OPT_VISIT.OP_ER_STS,
    (OPM_PT.PB_PFX_DES||' '||OPM_PT.OP_NAME||' '||OPM_PT.OP_SNAME) AS PT_NAME,
    OPM_PT.FN_PAY_CD FN_PAY_CD1,
    OPM_PT.FN_PAY_CD2,
    OPM_PT.FN_PAY_CD3,
    FNM_PAY_BIND.FN_PAY_DES FN_PAY_DES_BIND,
    FNM_PAY_JOIN.FN_PAY_DES FN_PAY_DES_JOIN,
    FNM_PAY_LAST.FN_PAY_DES FN_PAY_DES_LAST,
    OPM_PT.OP_BIRTH,
    EMM_EMPLOYEE.EM_DR_LICNO,
    CASE year(OPM_PT.OP_BIRTH)
        WHEN 1899
        THEN null
        ELSE year(CURRENT TIMESTAMP - OPM_PT.OP_BIRTH)
    END
    AGE_YEAR,
    CASE year(OPM_PT.OP_BIRTH)
        WHEN 1899
        THEN null
        ELSE month(CURRENT TIMESTAMP - OPM_PT.OP_BIRTH)
    END
    AGE_MONTH,
    CASE year(OPM_PT.OP_BIRTH)
        WHEN 1899
        THEN null
        ELSE day(CURRENT TIMESTAMP - OPM_PT.OP_BIRTH)
    END
    AGE_DAY,
    OPM_PT.OP_SEX,
    OPM_PT.OP_BLD_GRP,
    OPM_PT.OP_MRY_STS,
    PBM_RECORD_STATUS.PB_REC_DES_ENG AS VISIT_REC_DES,
    OPT_ASSIGN.DR_CD,
    (EMM_EMPLOYEE.PB_PFX_DES||' '||EMM_EMPLOYEE.EM_NAME||' '||EMM_EMPLOYEE.EM_SNAME) DR_NAME,
    OPT_ASSIGN.PB_DEP_CD,
    PBM_DEPART.PB_DEP_DES,
    OPT_ASSIGN.PB_SEC_CD,
    PBM_SECTION.PB_SEC_DES,
    OPT_ASSIGN.FN_PAY_CD,
    FNM_PAY.FN_PAY_DES,
    FNM_PAY.FN_PAY_STS,
    FNM_PAY.FN_PRIOPD,
    OPT_ASSIGN.OP_ASGN_FN_STS,
    OPT_ASSIGN.AR_CODE,
    ASGNFNSTS.PB_REC_DES AS ASGN_FN_STS,
    OPT_ASSIGN.LB_STS,
    OPT_ASSIGN.XR_STS,
    OPT_ASSIGN.PH_STS,
    OPT_ASSIGN.DF_STS,
    OPT_ASSIGN.APT_STS,
    OPT_ASSIGN.DEN_STS,
    OPT_ASSIGN.OTHR_STS,
    OPT_ASSIGN.OP_ASGN_STS,
    ASGN_RECORD_STATUS.PB_REC_DES_ENG AS ASGN_REC_DES,
    OPT_ASSIGN.PB_USER_NOW,
    OPT_ASSIGN.PB_NOW_IP,
    OPT_ASSIGN.LB_REQ_NO,
    OPT_ASSIGN.LB_REC_CD,
    OPT_ASSIGN.XR_REQ_NO,
    OPT_ASSIGN.XR_REC_CD
FROM OPT_VISIT
INNER JOIN
    OPT_ASSIGN ON (OPT_VISIT.PB_CMP_CD = OPT_ASSIGN.PB_CMP_CD)
    AND
    (
        OPT_VISIT.OP_VT_DATE = OPT_ASSIGN.OP_VT_DATE
    )
    AND
    (
        OPT_VISIT.OP_VT_NO = OPT_ASSIGN.OP_VT_NO
    )
INNER JOIN
    OPM_PT ON ( OPT_VISIT.OP_HN = OPM_PT.OP_HN )
INNER JOIN
    OPM_PT_LOCAL ON ( OPT_VISIT.OP_HN = OPM_PT_LOCAL.OP_HN )
    AND
    (
        OPT_VISIT.PB_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD
    )
INNER JOIN
    PBM_CMP ON ( OPT_VISIT.PB_CMP_CD = PBM_CMP.PB_CMP_CD)
LEFT JOIN
    PBM_RECORD_STATUS ON ( OPT_VISIT.OP_VT_STS = PBM_RECORD_STATUS.PB_REC_CD )
LEFT JOIN
    PBM_RECORD_STATUS ASGNFNSTS ON ( OPT_ASSIGN.OP_ASGN_FN_STS = ASGNFNSTS.PB_REC_CD )
INNER JOIN
    FNM_PAY ON (OPT_ASSIGN.FN_PAY_CD = FNM_PAY.FN_PAY_CD)
LEFT JOIN
    FNM_PAY FNM_PAY_BIND ON (OPM_PT.FN_PAY_CD = FNM_PAY_BIND.FN_PAY_CD)
LEFT JOIN
    FNM_PAY FNM_PAY_JOIN ON (OPM_PT.FN_PAY_CD2 = FNM_PAY_JOIN.FN_PAY_CD)
LEFT JOIN
    FNM_PAY FNM_PAY_LAST ON (OPM_PT.FN_PAY_CD3 = FNM_PAY_LAST.FN_PAY_CD)
INNER JOIN
    EMM_EMPLOYEE ON ( OPT_ASSIGN.DR_CMP_CD = EMM_EMPLOYEE.EM_CMP_CD)
    AND
    (
        OPT_ASSIGN.DR_CD = EMM_EMPLOYEE.EM_CD
    )
INNER JOIN
    PBM_DEPART ON ( OPT_ASSIGN.PB_DEP_CMP_CD = PBM_DEPART.PB_DEP_CMP_CD)
    AND
    (
        OPT_ASSIGN.PB_DEP_CD = PBM_DEPART.PB_DEP_CD
    )
LEFT JOIN
    PBM_SECTION ON ( OPT_ASSIGN.PB_SEC_CMP_CD = PBM_SECTION.PB_SEC_CMP_CD)
    AND
    (
        OPT_ASSIGN.PB_SEC_CD = PBM_SECTION.PB_SEC_CD
    )
LEFT JOIN
    BCAR ON ( OPT_ASSIGN.AR_CODE = BCAR.CODE )
LEFT JOIN
    PBM_RECORD_STATUS ASGN_RECORD_STATUS ON ( OPT_ASSIGN.OP_ASGN_STS = ASGN_RECORD_STATUS.PB_REC_CD)
WHERE OPT_VISIT.PB_CMP_CD = '1'
    AND OPT_VISIT.OP_VT_DATE = '2014-06-10'
    AND OPT_ASSIGN.DR_CD = '341299'
ORDER BY opt_visit.OP_VT_DATE DESC,
    opt_visit.OP_VT_NO DESC,
    OPT_ASSIGN.OP_ASGN_DATE DESC,
    OPT_ASSIGN.OP_ASGN_NO DESC


select * from syscat

select * from PBM_ICD10

drop function ShowICD10

create function ShowICD10(icd10_cd varchar(20))
returns varchar(255)
begin atomic
	declare icd varchar(255) default '';
	set icd = (select pb_icd10_des from PBM_ICD10 where pb_icd10_cd=icd10_cd);
	return icd;
end

select * from OPM_PT_LOCAL where pb_cmp_cd='1' and op_hn_local='2011031548'

select * from OPM_PT where op_hn='2011031548'

select * from IPT_VISIT where ip_cmp_cd='1' and op_hn='2011031548'

select * from XRM_PRI where xr_cd='CTS HD'

                      CTS HD    018

select * from XRT_HEAD where pb_cmp_cd='1' and op_hn='2011031548'

select * from XRT_DETAIL where pb_cmp_cd='1' and xr_req_no='2014018659'


select PATIENTINFO from prt_reg_scancard1 where pb_cmp_cd=1 and op_hn_local='2013022713'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='9' and op_vt_date='2014-06-09' and fn_doc_type='002'


select pb_diag_cd, char(pb_diag_des) as pb_diag_des from DRM_DIAGNOSIS

select pb_diag_cd, PB_DIAG_DES from DRM_DIAGNOSIS;

select * from DRM_HISTORY;

select * from

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2014074901' and op_vt_date='2014-07-02'

update FNT_RECEPT_HEAD set fn_pay_cd='5' where pb_cmp_cd='1' and op_hn='2014074901' and op_vt_date='2014-07-02'

select Max(op_vt_date)
from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2008006215' group by op_hn

select * from opt_document_media where pb_cmp_cd='1' and op_hn='2008006215' --group by op_hn

select Max(op_vt_date) from opt_document_media where pb_cmp_cd='1' and op_hn='2008006215' group by op_hn

select current date from opt_document_media

drop function f_cardsts;

create function f_cardsts(apb_cmp_cd varchar(20), aop_hn varchar(20))
returns varchar(1)
BEGIN ATOMIC
      declare A, B Date;
      declare result varchar(1);
      set a = (select Max(op_vt_date) from OPT_ASSIGN where pb_cmp_cd=apb_cmp_cd and op_hn=aop_hn group by op_hn);
      set b = (select Max(op_vt_date) from opt_document_media where pb_cmp_cd=apb_cmp_cd and op_hn=aop_hn group by op_hn);

      set result = 'F';
      if a=b then
        set result = 'T';
      end if;
      
      if result='F' then
        if b=current date then
          set result = 'T';
        end if;
      end if;
      if b is null then
        set result = 'F';
      end if;
      return result;
end

select Max(op_vt_date) from opt_document_media where pb_cmp_cd='1' and op_hn='2008006215' group by op_hn

drop view search_old_hn_mtc5_1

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
        THEN '‚√§‰µ'
        WHEN pt.op_disease_sts='D'
        THEN '‚√§‡√◊ÈÕ√—ß'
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
        ELSE '‡ ’¬™‘«’µ'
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
    f_cardsts(pt_local.pb_cmp_cd, pt_local.op_hn) as SCAN_STS,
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
    
    
    
select max(op_vt_date) from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2005028823'

2005023209 15-05-2014 change 2005028823 2011-09-07

update opt_document_media set op_hn='2005028823', op_vt_date='2011-09-07' where pb_cmp_cd='1' and op_hn='2005023209' and type_id=2

select * from opt_document_media where pb_cmp_cd='1' and op_hn='2005023209'

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_vt_date='2014-07-01' and dr_cd='.'


select * from prt_reg_card where pb_cmp_cd='1' and pt_op_hn='2014000001'

select * from prt_reg_card where pb_cmp_cd='1' and pt_op_hn='2014000001'

select * from OPM_PT where op_hn='2014000001'


select * from syscat.functions where funcschema='DB2ADMIN' and type='T'

select F_FmtYYMMDD(current date), GENERATE_STRING0('10', 5, '0') from PBM_CMP

drop function F_FmtYYMMDDx

create function F_FmtYYMMDD(d Date)
returns varchar(6)
begin atomic
  return ltrim(rtrim(substr(ltrim(rtrim(char(year(d)))), 3, 4)))
         ||GENERATE_STRING0(ltrim(rtrim(char(Month(d)))), 2, '0')
         ||GENERATE_STRING0(ltrim(rtrim(char(day(d)))), 2, '0');
end



--           (a.pb_cmp_cd, c.op_hn_local,  (b.pb_pfx_des||' '||b.op_name||'   '||b.op_sname) as PatientName, 'xx' as QRCode
--           GENERATE_STRING0(a.PB_CMP_CD, 2, '0')||GENERATE_STRING0(ltrim(rtrim(char(atype))), 3, '0')
--           ||GENERATE_STRING0(ltrim(rtrim(char(atype))), 10, '0')
--           ||GENERATE_STRING0(ltrim(rtrim(F_FmtYYMMDD(a.OP_VT_DATE))), 6, '0')
--           ||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_no))), 4, '0')
--           ||GENERATE_STRING0(ltrim(rtrim(F_FmtYYMMDD(a.OP_ASGN_DATE))), 6, '0')
--           ||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0') as QRCode

--where a.pb_cmp_cd=apb_cmp_cd
--    and a.op_hn='2014075418'
--    and a.OP_VT_DATE=current date
--    and a.OP_VT_NO=1
--    and a.OP_ASGN_DATE=current date --'2014-07-04'
--    and a.OP_ASGN_NO=1;

drop function FCreateQRCode;

create function FCreateQRCode(apb_cmp_cd varchar(20), aop_hn_local varchar(20), aop_vt_date date,
aop_vt_no int, aop_asgn_date date, aop_asgn_no int, atype int)
returns varchar(100)-- table(pb_cmp_cd varchar(20), op_hn_local varchar(20), PatientName varchar(255), QRCode varchar(100))
LANGUAGE SQL
BEGIN ATOMIC
    return (GENERATE_STRING0(apb_cmp_cd, 2, '0')||GENERATE_STRING0(ltrim(rtrim(char(atype))), 3, '0')
           ||GENERATE_STRING0(ltrim(rtrim(char(aop_hn_local))), 10, '0')||GENERATE_STRING0(ltrim(rtrim(F_FmtYYMMDD(aOP_VT_DATE))), 6, '0')
           ||GENERATE_STRING0(ltrim(rtrim(char(aOP_VT_no))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(F_FmtYYMMDD(aOP_ASGN_DATE))), 6, '0')
           ||GENERATE_STRING0(ltrim(rtrim(char(aOP_ASGN_NO))), 4, '0'));
    --(select
--          a.pb_cmp_cd, c.op_hn_local,  (b.pb_pfx_des||' '||b.op_name||'   '||b.op_sname) as PatientName, 'xx' as QRCode
--    from OPT_ASSIGN a
--    left join OPM_PT b on (b.OP_HN=a.op_hn)
--    left join OPM_PT_LOCAL c on (c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
--    where a.pb_cmp_cd=apb_cmp_cd
--    and a.op_hn=aop_hn
--    and a.OP_VT_DATE=aop_vt_date
--    and a.OP_VT_NO=aop_vt_no
--    and a.OP_ASGN_DATE=aop_asgn_date
--    and a.OP_ASGN_NO=aop_asgn_no);
end


select FCreateQRCode('1', '2014075418', '2014-07-04', 1, '2014-07-04', 1, 1) from PBM_CMP

select x1.* from table(FCreateQRCode('1', '2014075418', '2014-07-04', 1, '2014-07-04', 1, 1)) as X1

select F_FmtYYMMDD('2014-04-01') from PBM_CMP

select
           c.pb_cmp_cd as pb_cmp_cd, c.op_hn_local as op_hn_local,  (b.pb_pfx_des||' '||b.op_name||'   '||b.op_sname) as PatientName,
           (GENERATE_STRING0(a.PB_CMP_CD, 2, '0')||GENERATE_STRING0(ltrim(rtrim(char(1))), 3, '0')
           ||GENERATE_STRING0(ltrim(rtrim(char(c.op_hn_local))), 10, '0')||GENERATE_STRING0(ltrim(rtrim(F_FmtYYMMDD(Date(a.OP_VT_DATE)))), 6, '0')
           ||GENERATE_STRING0(ltrim(rtrim(char(a.OP_VT_no))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(F_FmtYYMMDD(date(a.OP_ASGN_DATE)))), 6, '0')
           ||GENERATE_STRING0(ltrim(rtrim(char(a.OP_ASGN_NO))), 4, '0'))
            as QRCode
    from OPT_ASSIGN a
    left join OPM_PT b on (b.OP_HN=a.op_hn)
    left join OPM_PT_LOCAL c on (c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
    where a.pb_cmp_cd='1'
    and a.op_hn='2014075418'
    and a.OP_VT_DATE='2014-07-04'
    and a.OP_VT_NO=1
    and a.OP_ASGN_DATE='2014-07-04'
    and a.OP_ASGN_NO=1



select * from table(f_check_icd10_opd('1', '2014-01-01', '2014-01-01')) as xxx where xxx.op_hn='2013000001'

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

select * from DRM_DIAGNOSIS

delete from DRM_DIAGNOSIS

insert into DRM_DIAGNOSIS(pb_cmp_cd, dr_cd, pb_diag_cd, pb_diag_des)
select '1', '341299', pb_icd10_cd, pb_icd10_des from PBM_ICD10 where pb_icd10_cd in (
select Icd10_diag_cd from PBT_OPD_ICD10D where pb_cmp_cd='1' and op_vt_date between '2013-01-01' and '2013-12-31' group by Icd10_diag_cd)

select * from opm_pt where op_name='Õÿ‰√»√’'

select count(*) from PBT_IPD_ICD10D where ip_an like '2013%' and icd10_diag_cd='K358'

select count(*) from PBT_IPD_ICD10D where ip_an like '2013%' and icd10_diag_cd='K352'

select count(*) from PBT_IPD_ICD10D where ip_an like '2013%' and icd10_diag_cd='K409'

select count(*) from PBT_IPD_ICD10D where ip_an like '2013%' and icd10_diag_cd='N63'

select * from opm_pt

select * from syscat.views

select * from opm_pt

drop view search_pt

CREATE view search_pt
    (
       OP_HN,
       Address,
       op_tel,
       op_ref_name,
       ref_addr,
       ref_tel
    ) AS
SELECT
    pt.OP_HN,
    (pt.op_addr||' '||dist.pb_dist_des||' '||ampr.pb_ampr_des||' '||prov.pb_prov_des||' '||pt.pb_post_cd) AS Address,
    pt.op_tel,
    pt.op_ref_name,
    pt.op_ref_addr1||' '||pt.op_ref_addr2 as ref_addr,
    pt.OP_REF_TEL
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
--LEFT JOIN
--    pbm_depart dep ON(dep.pb_dep_cd=pt_local.op_dep_cd
--    AND dep.pb_dep_cmp_cd=pt_local.pb_cmp_cd)
--LEFT JOIN
--    pbm_record_status rs ON(rs.pb_rec_cd=pt_local.op_card_sts)
--LEFT JOIN
--    fnm_pay pay ON(pay.fn_pay_cd=pt_local.pb_right_cd)
--LEFT JOIN
--    pbm_sso_head sso_h ON(sso_h.Status='')
--LEFT JOIN
--    pbm_sso_detail sso_d ON(sso_d.service_id=sso_h.id
--    AND sso_d.ssoid=pt.op_id_no)


select * from search_pt where op_hn=

select * from prt_reg_scancard1 where pb_cmp_cd='1' and op_hn_local='2013003613'

select * from prt_reg_scancard where pb_cmp_cd='1' and op_hn_local='2013003613'

SELECT
    *
FROM syscat.views
WHERE viewname='PRT_REG_SCANCARD1'

drop view prt_reg_scancard1

CREATE view prt_reg_scancard1
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        Patientinfo
    ) AS
SELECT
    pb_cmp_cd,
    op_hn,
    op_hn_local,
    pt_name||' '|| coalesce(op_addr, '') AS Patientinfo
FROM prt_reg_scancard


select * from PBT_OPD_ICD10H where pb_cmp_cd='1' and op_vt_date = '2013-01-01'

select * from FNM_PAY where fn_pay_cd2='S'

select * from FNT_RECEPT_HEAD

select count(*) from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='' and op_vt_date between '2013-01-01' and '2014-07-22' and fn_pay_cd in ('19', '22', '26', '3', '79', '9', 'P', '§§', '«', '…', ' ', 'À')

select * from PBT_OPD_ICD10D

select * from opm_pt

select * from PBT_IPD_ICD10D a

select b.op_hn, b.fn_doc_no, d.op_hn_local, c.op_id_no, c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname,
a.ICD10_DIAG_CD, a.ICD10_TYPE from PBT_IPD_ICD10D a
left join FNT_RECEPT_HEAD b on(a.PB_CMP_CD=b.PB_CMP_CD and a.IP_AN=b.ip_an)
left join opm_pt c on (c.op_hn=b.op_hn)
left join opm_pt_local d on (d.op_hn=b.op_hn and d.pb_cmp_cd=a.pb_cmp_cd)
where a.pb_cmp_cd='1' and b.ip_an='2014000025' and b.fn_doc_type='003'
--and b.fn_doc_type='003'
and
--b.fn_pay_cd in ('19', '22', '26', '3', '79', '9', 'P', '§§', '«', '…', ' ', 'À') and
b.ip_an<>''

select * from FNT_RECEPT_DeTAIL

select a.fn_cd, b.fn_cd_des, b.fn_desthi, a.FN_PAID_AMT from FNT_RECEPT_DeTAIL a
left join FNM_CODE b on (a.fn_cd=b.fn_cd) where a.PB_CMP_CD='1' and a.FN_DOC_TYPE='003' and a.FN_DOC_NO='2014001885'

select a.fn_cd, b.fn_cd_des, b.fn_desthi, a.FN_PAID_AMT from FNT_RECEPT_DeTAIL a
left join FNM_CODE b on (a.fn_cd=b.fn_cd) where a.PB_CMP_CD='1' and a.FN_DOC_TYPE='003' and a.FN_DOC_NO='2014000935'

select d.op_hn_local, c.op_id_no, c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname, a.op_vt_date, a.OP_VT_NO, a.OP_ASGN_DATE, a.op_asgn_no, a.ICD10_DIAG_CD, a.ICD10_TYPE
from FNT_RECEPT_HEAD a
left join FNT_RECEPT_HEAD b on(a.PB_CMP_CD=b.PB_CMP_CD
and a.OP_HN=b.OP_HN
and a.OP_VT_DATE=b.OP_VT_DATE
and a.OP_VT_NO=b.OP_VT_NO
and a.OP_ASGN_DATE=b.OP_ASGN_DATE
and a.OP_ASGN_NO=b.OP_ASGN_NO)
left join FNT_RECEPT_DeTAIL e on (e.pb_cmp_cd=a.)
left join opm_pt c on (c.op_hn=a.op_hn)
left join opm_pt_local d on (d.op_hn=a.op_hn and d.pb_cmp_cd=a.pb_cmp_cd)
where a.pb_cmp_cd='1' and a.op_vt_date between '2014-01-05' and '2014-01-05' and b.fn_doc_type='003' and


select * from opm_pt

select * from syscat.views where viewname='SEARCH_CLAIM'

CREATE view SEARCH_CLAIM_OPD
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
WHERE a.FN_DOC_TYPE in ('002')
    AND a.OP_HN<>''
    AND a.FN_PAY_STS=''
    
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
    b.IP_ADM_DATE, --b.IP_ADM_TIME, b.IP_DISCHR_DATE,  a.FN_DOC_TYPE,  a.FN_DOC_NO,  --b.IP_DISCHR_TIME,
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



select * from SEARCH_CLAIM_OPD where hn_local='2013000001' and pb_cmp_cd='1'

select op_ref_addr1, op_ref_name from OPM_PT

select * from syscat.views where viewname='V_STICKER_PPITEM'

drop view v_Sticker_ppitem

CREATE view v_Sticker_ppitem
    (
        pb_cmp_cd,
        op_hn_local,
        op_hn, --op_hn_show,
        --op_hn_local_show,
        op_id_no,
        ptname,
        Ages,
        shoolname,
        class
    ) AS
SELECT
    pt_local.pb_cmp_cd,
    pt_local.op_hn_local,
    pt.op_hn,
    pt.op_id_no,
    (pt.pb_pfx_des||' '||pt.op_name||' '||pt.op_sname) AS ptname,
    (
    CASE
        WHEN timestampdiff(256, char(current timestamp-pt.op_birth)) is null
        THEN null
        ELSE 'Õ“¬ÿ '||ltrim(rtrim(char(timestampdiff(256, char(current timestamp-pt.op_birth)))))||' ª’'
    END
    ) AS Ages,
    pt.op_ref_name as shoolname,
    pt.op_ref_addr1 as class
FROM opm_pt pt
LEFT JOIN
    opm_pt_local pt_local ON (pt.OP_HN=pt_local.op_hn) --LEFT JOIN LEFT JOIN      pbm_dist dist ON (dist.pb_dist_cd=pt.pb_dist_cd      AND dist.pb_ampr_cd=pt.pb_ampr_cd      AND dist.pb_prov_cd=pt.pb_prov_cd      AND dist.pb_ctry_cd=pt.pb_ctry_cd)  LEFT JOIN      pbm_ampr ampr ON (ampr.pb_ampr_cd=pt.pb_ampr_cd      AND ampr.pb_prov_cd=pt.pb_prov_cd      AND ampr.pb_ctry_cd=pt.pb_ctry_cd)  LEFT JOIN      pbm_prov prov ON(prov.pb_prov_cd=pt.pb_prov_cd      AND prov.pb_ctry_cd=pt.pb_ctry_cd)  LEFT JOIN      pbm_ctry ctry ON(ctry.pb_ctry_cd=pt.pb_ctry_cd)  LEFT JOIN      pbm_depart dep ON(dep.pb_dep_cd=pt_local.op_dep_cd      AND dep.pb_dep_cmp_cd=pt_local.pb_cmp_cd)
    
    
 INSERT INTO opm_pt
    (
        pb_race_cd,
        op_hn,
        pb_pfx_des,
        op_name,
        op_sname,
        op_name_eng,
        op_sname_eng,
        op_alias_name,
        op_nick_name,
        op_bld_grp,
        op_bld_rh,
        op_id_no,
        op_ssn_no,
        op_id30_no,
        op_passport_no,
        op_car_licence_no,
        op_other_no,
        op_other_no1,
        op_birth,
        op_sex,
        op_mry_sts,
        pb_natl_cd,
        pb_reli_cd,
        pb_occp_cd,
        op_addr,
        pb_dist_cd,
        pb_ampr_cd,
        pb_prov_cd,
        pb_ctry_cd,
        pb_post_cd,
        op_tel,
        op_ref_name,
        op_ref_addr1,
        op_ref_addr2,
        op_ref_tel,
        ar_code,
        op_allergy,
        op_food,
        op_sounddex,
        op_thai_sts,
        fn_pay_cd,
        fn_pay_cd2,
        fn_pay_cd3,
        pb_user_create,
        pb_street_des,
        op_email,
        op_addr1,
        pb_dist_cd1,
        pb_ampr_cd1,
        pb_prov_cd1,
        pb_ctry_cd1,
        pb_post_cd1,
        op_tel1,
        op_father_name,
        op_mother_name,
        op_id_home,
        op_id_home1,
        pb_street_des1,
        op_disease_sts,
        pb_user_last,
        pb_user_now,
        op_ref_name,
        op_ref_addr1
    )
    VALUES
    (
        '∑01',
        '2014039078',
        '‡¥Á°À≠‘ß',
        '‡π™‘≠“',
        '∫√‘ ÿ∑∏‘Ï',
        null,
        null,
        null,
        null,
        '.',
        ',
        ',
        '1111111111111',
        '1111111111111',
        '1111111111111',
        null,
        null,
        null,
        null,
        '2009-01-01 00:00:00',
        'À≠‘ß',
        '‚ ¥',
        '∑01',
        'æ∏',
        '√®',
        null,
        '®ª«',
        '¡',
        'æ¬',
        '∑01',
        '10110',
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        'THAI',
        '1',
        '1',
        '1',
        'khs',
        '.',
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        null,
        'khs',
        'khs',
        '°ƒµ»‘≈ªÏ',
        'Õ.1/1'
    )
    
    
select * from IPT_VISIT
    
select * from opm_pt where op_hn='2014039087'

select * from PBT_OPD_ICD10H where pb_cmp_cd='1' and op_vt_date='2013-01-01' and pb_

select * from OPT_DOCUMENT_MEDIA

drop table OPT_DOCUMENT_MEDIA
--------------------

CREATE TABLE OPT_DOCUMENT_MEDIA(
    ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	TYPE_ID INT NOT NULL,
    PAGE_NO INT,
    RECORD_NO int,
	PB_CMP_CD VARCHAR(20) NOT NULL,
	OP_HN VARCHAR(20) NOT NULL,
	OP_VT_NO INT,
	OP_VT_DATE DATE,
	OP_ASGN_NO INT,
	OP_ASGN_DATE DATE,
	IP_AN VARCHAR(20),
	IP_DISCHANGE_DATE DATE,
	IP_ADMIT_DATE DATE,
	MEDIA_ID VARCHAR(50) NOT NULL,
	MEDIA_TYPE VARCHAR(20) NOT NULL,
	PB_MEMO LONG VARCHAR,
	PB_USER_CONTROL INT default 0,
	PB_USER_CREATE VARCHAR(20) not NULL,
	PB_USER_LAST VARCHAR(20) not NULL,
	PB_USER_NOW VARCHAR(20) not NULL,
	CREATEDATE timestamp default current timestamp,
	MODIFYDATE timestamp default current timestamp,
	VERSION INT default 0
)

create table DocumentTopic
(
    ID int GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
    COMPANYID VARCHAR (20),
    TOPICNAME VARCHAR (100),
    ROOTPATH VARCHAR (254),
    ISENCRYPTED int default 0
);


insert into DocumentTopic(COMPANYID, TOPICNAME, ROOTPATH, ISENCRYPTED)values('1', 'root', 'c:\Images', 0);

--update DocumentTopic set rootpath='d:\Images';
drop TABLE opm_type;

CREATE TABLE opm_type(
	id bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
	code varchar(20),
	description varchar(255) NOT NULL,
	description1 varchar(255) NOT NULL,
	Typestatus varchar(20) not null default '',
	order_number int,
	CancelStatus varchar(20) default '',
	Status varchar(20) default '',
	pb_user_create varchar(20),
	pb_user_last varchar(20),
	pb_user_now varchar(20),
	pb_now timestamp default current timestamp,
	version int default 0
)

insert into opm_type(code, description, description1, order_number, Status, Typestatus)values('500', 'OPD', 'OPD', 1, 'T', 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('640', 'OPD-History', 'IPD-History', 2, 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('650', 'OPD-PE', 'IPD-PE', 3, 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('660', 'OPD-Progress Notes', 'IPD-Progress Notes', 4, 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('670', 'OPD-Order Sheet', 'IPD-Order Sheet', 5, 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('680', 'OPD-OR', 'IPD-OR', 6, 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('720', 'OPD-PATHO', 'IPD-PATHO', 7, 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('810', 'OPD-LR', 'IPD-LR', 8, 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('820', 'OPD-Xray', 'IPD-Xray', 9, 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('830', 'OPD-Lab', 'IPD-Lab', 10, 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('840', 'OPD-Medication', 'OIPD-Medication', 11, 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('860', 'OPD-Vital Sign', 'IPD-Vital Sign', 12, 'OPD');
insert into opm_type(code, description, description1, order_number, Typestatus)values('990', 'OPD Other', 'OPD Õ◊ËπÊ', 13, 'OPD');

select * from opm_type

select * from OPT_DOCUMENT_MEDIA;

select * from DocumentTopic

select pb_cmp_cd as CompanyCode, pb_cmp_des as CompanyDescription from PBM_CMP order by pb_cmp_id

--v_admissionprofile

select * from EMM_EMPLOYEE

select * from SCM_USER

select * from SCM_USER_detail

CREATE view v_admissionprofile(CompanyCode, AdmissionNumber, AdmissionDateTime,
DischargeDateTime, HospitalNumber, VisitDate, AssignDate, VisitNumber, AssignNumber, LocalHospitalNumber)
as
select a.ip_cmp_cd as CompanyCode, a.ip_an as AdmissionNumber,
  a.IP_ADM_DATE as AdmissionDateTime,
  a.IP_DISCHR_DATE as DischargeDateTime,
  a.op_hn as HospitalNumber, a.op_vt_date as VisitDate,
a.op_asgn_date as AssignDate, a.op_vt_no as VisitNumber, a.OP_ASGN_NO as AssignNumber, b.OP_HN_LOCAL as LocalHospitalNumber
from ipt_visit a
left join OPM_PT_LOCAL b on(a.IP_CMP_CD=b.PB_CMP_CD and a.OP_HN=b.OP_HN)

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2014007318'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2006024847' and op_vt_date='2014-08-29' and op_vt_no=69 and op_asgn_date='2014-08-29' and op_asgn_no=103

update fnt_op_keep set fn_amt=8050 where recno=25016990

update fnt_ip_keep set fn_amt=8050 where recno=7187511

select * from xrt_head where pb_cmp_cd='1' and xr_req_no='2014027704'

select * from xrt_detail where pb_cmp_cd='1' and xr_req_no='2014027704' and xr_req_type='XRAY' and xr_cd='CTS HD' and xr_grp='018'

update xrt_detail set xr_pri=8050 where pb_cmp_cd='1' and xr_req_no='2014027704' and xr_req_type='XRAY' and xr_cd='CTS HD' and xr_grp='018'

select * from syscat.functions  where funcschema='DB2ADMIN' and funcname like 'GET%'

select * from FNT_OP_KEEP where pb_cmp_cd='1' and fn_trn_date='2008-01-01'

-------------------

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2016002189'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2016021427' and op_vt_date='2016-03-07'

update fnt_op_keep set fn_amt=8050 where recno=32506348  --10465

update fnt_ip_keep set fn_amt=10 where recno=9240234  --10465 9240234

select * from fnm_pay


select * from opt_assign where pb_cmp_cd='1' and op_hn='2016021427' and op_vt_date='2016-03-07'

update opt_assign set fn_pay_cd='6' where pb_cmp_cd='1' and op_hn='2016021427' and op_vt_date='2016-03-07'


select * from  2003022884

update fnt_op_keep set fn_amt=10 where recno=9240234  --10465 9240234

select * from fnt_op_keep where recno=9240234  --10465 9240234

select * from xrt_detail where pb_cmp_cd='1' and xr_req_no='2016008749' and xr_req_type='XRAY' and xr_cd='CTS HD' and xr_grp='018'

update xrt_detail set xr_pri=8050 where pb_cmp_cd='1' and xr_req_no='2016008749' and xr_req_type='XRAY' and xr_cd='CTS HD' and xr_grp='018'


select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2014008601'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2012062297' and op_vt_date='2014-10-09' and op_vt_no=740 and op_asgn_date='2014-10-09'

update fnt_op_keep set fn_amt=8050 where recno=25670767

update fnt_ip_keep set fn_amt=8050 where recno=7333196

select * from xrt_head where pb_cmp_cd='1' and xr_req_no='2014032649'

select * from xrt_detail where pb_cmp_cd='1' and xr_req_no='2014032649' and xr_req_type='XRAY' and xr_cd='CTS HD' and xr_grp='018'

update xrt_detail set xr_pri=8050 where pb_cmp_cd='1' and xr_req_no='2014032649' and xr_req_type='XRAY' and xr_cd='CTS HD' and xr_grp='018'

select * from syscat.functions  where funcschema='DB2ADMIN' and funcname like 'GET%'

select * from FNT_OP_KEEP where pb_cmp_cd='1' and fn_trn_date='2008-01-01'

select * from FNM_CODE where fn_cd='111200'

select * from PBM_DEPART where pb_dep_cd='332'

select *--sum(fn_amt)
from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='1994014547' and op_vt_date='2014-09-24' order by recno

select sum(fn_amt)
from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='1994014547' and op_vt_date='2014-09-24' and op_vt_no=241 and op_asgn_no=617

339

340

617

select sum(fn_amt)
from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='1994014547' and op_vt_date='2014-09-24' and op_vt_no=241 --and op_asgn_no=339


select * from PBM_DEPART

select * from PBM_SECTION

select * from EMM_EMPLOYEE


select * from PBM_DEPART where pb_dep_cd='332'

select * from op_ 111200

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='1994014547' and op_vt_date='2014-09-24'

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and op_hn='1994014547' and op_vt_date='2014-09-24'

select * from pbt_requestcard


select * from opm_pt

CREATE view prt_reg_opd
    (
        pb_cmp_cd,
        pt_op_hn,
        op_hn,
        op_hn_local,
        op_opd_card_date,
        pt_name,
        op_birth,
        pb_natl_des,
        op_addr,
        pb_ctry_des,
        op_ref_name,
        Addess,
        op_ref_addr1,
        op_ref_addr2,
        op_ref_tel,
        op_id_no,
        user_name,
        pb_user_create,
        user_name_now,
        pb_user_now,
        ar_name,
        ar_tel,
        op_sex,
        op_mry_sts,
        pb_reli_des,
        pb_occp_des,
        op_tel,
        op_bld_grp,
        op_bld_rh,
        op_allergy,
        pb_cmp_des,
        pb_cmp_des_eng,
        pb_cmp_addr1,
        pb_cmp_addr2,
        pb_cmp_addr1_eng,
        pb_cmp_addr2_eng,
        pb_cmp_tel,
        pb_cmp_fax,
        PT_NAME_ENG,
        OP_PASSPORT_NO
    ) AS
SELECT
    b.pb_cmp_cd,
    a.op_hn AS pt_op_hn,
    substr(b.op_hn, 1, 4)||'-'||substr(b.op_hn, 5, 10) AS op_hn,
    substr(b.op_hn_local, 1, 4)||'-'||substr(b.op_hn_local, 5, 10) AS op_hn_local,
    (char(b.op_card_date, local)) AS op_opd_card_date,
    (a.pb_pfx_des||' '||a.op_name||' '||a.op_sname) AS pt_name,
    (char(date(a.op_birth), local)) AS op_birth,
    (
    SELECT
        pb_natl_des
    FROM pbm_natl
    WHERE pb_natl_cd=a.pb_natl_cd
    ) AS pb_natl_des,
    (a.op_addr ||' '||c.pb_dist_des||' '||d.pb_ampr_des||'  '|| g.pb_prov_des||' '|| a.pb_post_cd) AS op_addr,
    f.pb_ctry_des,
    a.op_ref_name,
    (a.op_ref_addr1 ||' '||a.OP_REF_ADDR2) AS Addess,
    a.op_ref_addr1,
    a.OP_REF_ADDR2,
    a.OP_REF_TEL,
    a.op_id_no, --(i.pb_pfx_des||' '||i.em_name||' '||i.em_sname) AS user_name,
    f_user_now(b.pb_user_create, b.pb_cmp_cd) AS user_name,
    a.pb_user_create, --(s.pb_pfx_des||' '||s.em_name||' '||s.em_sname) AS user_name_now,
    CASE
        WHEN (rtrim(ltrim(b.pb_user_now))='' OR b.pb_user_now is null)
        THEN f_user_now(a.pb_user_now, b.pb_cmp_cd)
        ELSE f_user_now(b.pb_user_now, b.pb_cmp_cd)
    END AS user_name_now,
    a.pb_user_now,
    (j.name1) AS ar_name,
    (j.TELEPHONE)AS ar_tel,
    a.op_sex,
    a.op_mry_sts,
    k.pb_reli_des,
    l.pb_occp_des,
    a.op_tel,
    a.op_bld_grp,
    a.op_bld_rh,
    a.op_allergy,
    q.pb_cmp_des,
    q.pb_cmp_des_eng,
    q.pb_cmp_addr1,
    q.pb_cmp_addr2,
    q.pb_cmp_addr1_eng,
    q.pb_cmp_addr2_eng,
    q.pb_cmp_tel,
    q.pb_cmp_fax,
    (a.OP_NAME_ENG||'  '||a.OP_SNAME_ENG) AS PT_NAME_ENG,
    a.OP_PASSPORT_NO
FROM opm_pt a
LEFT JOIN
    opm_pt_local b ON(b.op_hn=a.op_hn)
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
    scm_user_detail h ON(h.pb_user=a.pb_user_create
    AND h.pb_cmp_cd=b.pb_cmp_cd)
LEFT JOIN
    emm_employee i ON(i.em_cd=h.em_cd
    AND i.em_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    scm_user_detail n ON(n.pb_user=a.pb_user_now
    AND n.pb_cmp_cd=b.pb_cmp_cd)
LEFT JOIN
    emm_employee s ON(s.em_cd=n.em_cd
    AND s.em_cmp_cd=n.pb_cmp_cd)
LEFT JOIN
    bcar j ON(j.code=a.ar_code)
LEFT JOIN
    pbm_reli k ON(k.pb_reli_cd=a.pb_reli_cd)
LEFT JOIN
    pbm_occp l ON(l.pb_occp_cd=a.pb_occp_cd)
LEFT JOIN
    pbm_cmp q ON(q.pb_cmp_cd=b.pb_cmp_cd)

select * from PBM_DEPART

select * from syscat.views where viewname='PRT_REG_OPD'

drop view prt_reg_opd

CREATE view prt_reg_opd
    (
        pb_cmp_cd,
        pt_op_hn,
        op_hn,
        op_hn_local,
        op_opd_card_date,
        pt_name,
        op_birth,
        pb_natl_des,
        op_addr,
        pb_ctry_des,
        op_ref_name,
        Addess,
        op_ref_addr1,
        op_ref_addr2,
        op_ref_tel,
        op_id_no,
        user_name,
        pb_user_create,
        user_name_now,
        pb_user_now,
        ar_name,
        ar_tel,
        op_sex,
        op_mry_sts,
        pb_reli_des,
        pb_occp_des,
        op_tel,
        op_bld_grp,
        op_bld_rh,
        op_allergy,
        pb_cmp_des,
        pb_cmp_des_eng,
        pb_cmp_addr1,
        pb_cmp_addr2,
        pb_cmp_addr1_eng,
        pb_cmp_addr2_eng,
        pb_cmp_tel,
        pb_cmp_fax,
        PT_NAME_ENG,
        OP_PASSPORT_NO,
        op_email,
        op_tel1,
        op_addr1,
        pb_ctry_des1
    ) AS
SELECT
    b.pb_cmp_cd,
    a.op_hn AS pt_op_hn,
    substr(b.op_hn, 1, 4)||'-'||substr(b.op_hn, 5, 10) AS op_hn,
    substr(b.op_hn_local, 1, 4)||'-'||substr(b.op_hn_local, 5, 10) AS op_hn_local,
    (char(b.op_card_date, local)) AS op_opd_card_date,
    (a.pb_pfx_des||' '||a.op_name||' '||a.op_sname) AS pt_name,
    (char(date(a.op_birth), local)) AS op_birth,
    (
    SELECT
        pb_natl_des
    FROM pbm_natl
    WHERE pb_natl_cd=a.pb_natl_cd
    ) AS pb_natl_des,
    (a.op_addr ||' '||c.pb_dist_des||' '||d.pb_ampr_des||'  '|| g.pb_prov_des||' '|| a.pb_post_cd) AS op_addr,
    f.pb_ctry_des,
    a.op_ref_name,
    (a.op_ref_addr1 ||' '||a.OP_REF_ADDR2) AS Addess,
    a.op_ref_addr1,
    a.OP_REF_ADDR2,
    a.OP_REF_TEL,
    a.op_id_no, --(i.pb_pfx_des||' '||i.em_name||' '||i.em_sname) AS user_name,
    f_user_now(b.pb_user_create, b.pb_cmp_cd) AS user_name,
    a.pb_user_create, --(s.pb_pfx_des||' '||s.em_name||' '||s.em_sname) AS user_name_now,
    CASE
        WHEN (rtrim(ltrim(b.pb_user_now))='' OR b.pb_user_now is null)
        THEN f_user_now(a.pb_user_now, b.pb_cmp_cd)
        ELSE f_user_now(b.pb_user_now, b.pb_cmp_cd)
    END AS user_name_now,
    a.pb_user_now,
    (j.name1) AS ar_name,
    (j.TELEPHONE)AS ar_tel,
    a.op_sex,
    a.op_mry_sts,
    k.pb_reli_des,
    l.pb_occp_des,
    a.op_tel,
    a.op_bld_grp,
    a.op_bld_rh,
    a.op_allergy,
    q.pb_cmp_des,
    q.pb_cmp_des_eng,
    q.pb_cmp_addr1,
    q.pb_cmp_addr2,
    q.pb_cmp_addr1_eng,
    q.pb_cmp_addr2_eng,
    q.pb_cmp_tel,
    q.pb_cmp_fax,
    (a.OP_NAME_ENG||'  '||a.OP_SNAME_ENG) AS PT_NAME_ENG,
    a.OP_PASSPORT_NO,
    a.op_email,
    a.op_tel1,
    (a.op_addr1 ||' '||cc.pb_dist_des||' '||dd.pb_ampr_des||'  '|| gg.pb_prov_des||' '|| a.pb_post_cd1) AS op_addr1,
    ff.pb_ctry_des as pb_ctry_des1
FROM opm_pt a
LEFT JOIN
    opm_pt_local b ON(b.op_hn=a.op_hn)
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
    scm_user_detail h ON(h.pb_user=a.pb_user_create
    AND h.pb_cmp_cd=b.pb_cmp_cd)
LEFT JOIN
    emm_employee i ON(i.em_cd=h.em_cd
    AND i.em_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    scm_user_detail n ON(n.pb_user=a.pb_user_now
    AND n.pb_cmp_cd=b.pb_cmp_cd)
LEFT JOIN
    emm_employee s ON(s.em_cd=n.em_cd
    AND s.em_cmp_cd=n.pb_cmp_cd)
LEFT JOIN
    bcar j ON(j.code=a.ar_code)
LEFT JOIN
    pbm_reli k ON(k.pb_reli_cd=a.pb_reli_cd)
LEFT JOIN
    pbm_occp l ON(l.pb_occp_cd=a.pb_occp_cd)
LEFT JOIN
    pbm_cmp q ON(q.pb_cmp_cd=b.pb_cmp_cd)
LEFT JOIN
    pbm_dist cc ON(cc.pb_dist_cd=a.pb_dist_cd1
    AND cc.pb_ampr_cd=a.pb_ampr_cd1
    AND cc.pb_prov_cd=a.pb_prov_cd1
    AND cc.pb_ctry_cd=a.pb_ctry_cd1)
LEFT JOIN
    pbm_ampr dd ON(dd.pb_ampr_cd=a.pb_ampr_cd1
    AND dd.pb_prov_cd=a.pb_prov_cd1
    AND dd.pb_ctry_cd=a.pb_ctry_cd1)
LEFT JOIN
    pbm_prov gg ON(gg.pb_prov_cd=a.pb_prov_cd1
    AND gg.pb_ctry_cd=a.pb_ctry_cd1)
LEFT JOIN
    pbm_ctry ff ON(ff.pb_ctry_cd=a.pb_ctry_cd1)
    
select * from opm_pt where op_hn='2004028635'


select * from PHM_DRUG

select * from syscat.views where  SEARCH_CLAIM_OPD

select * from OPT_VISIT where pb_cmp_cd='1' and op_vt_date='2015-02-01' and op_vt_no=466

update OPT_VISIT set op_vt_sts='ADMIT' where pb_cmp_cd='1' and op_vt_date='2015-02-01' and op_vt_no=466

and op_vt_no=06

 and op_vt_date='2015-01'
 
select * from V_DRUG_NEW where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2015000132'



select * from SCM_USER where pb_user='knt'

select * from XRM_CODE where xr_cd='SPC GI'

SELECT
    a.pb_cmp_cd,
    a.ph_doc_no,
    a.ph_doc_type,
    a.ph_doc_date,
    b.pb_dep_des
FROM pht_othhreq a
LEFT JOIN
    pbm_depart b ON(b.pb_dep_cd=a.pb_dep_cd
    AND b.pb_dep_cmp_cd=a.pb_cmp_cd)
WHERE a.pb_cmp_cd='1'
    AND a.op_hn='1998005201'
    AND a.ip_an=''
    AND a.op_vt_no=87
    AND a.op_vt_date='2016-05-16 00:00:00'
    AND op_asgn_no=127
    AND
    (
        a.pb_rec_cd<>'' OR a.pb_rec_cd<>'CANCEL')
        
        
SELECT
    a.ph_doc_type,
    (
    CASE
        WHEN a.ph_doc_type='PAYOR'
        THEN '????'
        ELSE '???'
    END
    ) AS ph_doc_type,
    a.ph_drug_cd,
    (
    CASE
        WHEN a.ph_doc_type='PAYOR'
        THEN ph_pay_qnty
        ELSE ph_ret_qnty
    END
    ) AS ph_pay_qnty,
    (
    CASE
        WHEN a.ph_doc_type='PAYOR'
        THEN ph_pay_qnty
        ELSE ph_ret_qnty
    END
    )*a.ph_pri AS sumpri,
    a.ph_pri,
    a.ph_unit_des,
    b.ph_tradname,
    c.fn_desthi,
    a.pb_now
FROM pht_othdreq a
LEFT JOIN
    phm_drug b ON(b.ph_drug_cd=a.ph_drug_cd)
LEFT JOIN
    fnm_code c ON(c.fn_cd=a.fn_cd)
WHERE a.pb_cmp_cd='1'
    AND a.ph_doc_no='159/000024'
    and a.ph_doc_type= 'RETOR'

    
select * from opm_pt where op_hn='2006036072';



select * from opm_pt_local where op_hn='2006036072' and pb_cmp_cd='1';

select * from PHM_DRUG where ph_drug_cd='#URI-01'

select * from PHT_ODREQ where ph_drug_cd='#URI-01' and pb_now between '2017-01-01 00:00:00' and '2017-01-31 00:00:00'


select * from FNT_OP_KEEP where pb_cmp_cd='1'  160/011813