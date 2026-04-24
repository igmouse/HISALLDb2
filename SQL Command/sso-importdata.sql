
drop table pbm_sso_head

create table pbm_sso_head
(
       Id    bigint     GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       ServiceDate Date not null,
       Status varchar(20) default '',
       create_date timestamp default current timestamp
)

create index pk_pbm_sso_head1 on pbm_sso_head(Status)

drop table pbm_sso_detail

create table pbm_sso_detail
(
       Id    bigint     GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       Service_id bigint not null,
       SSOId varchar(20) not null,
       PName varchar(50) not null,
       FName varchar(255) not null,
       LName varchar(255) not null,
       NId varchar(20) not null,
       HOSVPN varchar(20) not null,
       VPNBRAN varchar(20) not null,
       HOSId varchar(20) not null,
       ServDTE1 Date not null,
       ServDTE Date not null,
       Birthday Date not null
)

create index pk_sso_mkk on pbm_sso_detail(Service_id, ssoid)

select count(*) from pbm_sso_detail group by ssoid having count(*)=1 order by ssoid

select * from pbm_sso_head

select * from PBM_SSO_DETAIL

servdte
servdte1

select count(*) from pbm_sso

select count(*) from FNT_RECEPT_HEAD

select count(*) from FNT_RECEPT_DETAIL_OPD

select * from pbm_sso_head;
select count(*) from pbm_sso_detail;
where Service_id=2;

delete from pbm_sso

select * from FNT_OP_KEEP where pb_cmp_cd='8' and op_hn='2013074291' and op_vt_date='2013-09-23' order by fn_cd

SEARCH_OLD_HN_MTC3

select * from syscat.views where viewschema='DB2ADMIN' and viewname='SEARCH_OLD_HN_MTC3'

drop view search_old_hn_mtc4

CREATE view search_old_hn_mtc4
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
        ss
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
        THEN 'âÃ¤äµ'
        WHEN pt.op_disease_sts='D'
        THEN 'âÃ¤àÃ×éÍÃÑ§'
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
        ELSE 'àÊÕÂªÔÇÕµ'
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
    pt.OP_SCAN_STS,
    case when coalesce(sso_d.ssoid, '')='' then '' else 'S' end as ss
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
left join
    pbm_sso_detail sso_d ON(sso_d.service_id=sso_h.id and sso_d.ssoid=pt.op_id_no)

select * from opm_pt

select sum(fn_amt) from FNT_OP_KEEP where pb_cmp_cd='8' and op_hn='2013074291' and op_vt_date='2013-09-23'


select sum(fn_amt) from FNT_OP_KEEP where pb_cmp_cd='8' and op_hn='2013074291' and fn_cd='110301';
select sum(fn_amt) from FNT_OP_KEEP where pb_cmp_cd='8' and op_hn='2013074291' and fn_cd='111200';
select sum(fn_amt) from FNT_OP_KEEP where pb_cmp_cd='8' and op_hn='2013074291' and fn_cd='111407';

select sum(fn_amt) from FNT_OP_KEEP where pb_cmp_cd='8' and op_hn='2013074291' and fn_cd='110103';
select sum(fn_amt) from FNT_OP_KEEP where pb_cmp_cd='8' and op_hn='2013074291' and fn_cd='110103';

select * from fnt_recept_detail


select * from PHM_DRUG

select * from PHM_DRUG_PRICE


select * from OPM_PT_LOCAL

select * from OPM_PT where op_hn='2013088114'

select * from OPM_PT_local where op_hn='2013088114' and pb_cmp_cd='1'


create function DateNow()
returns date
LANGUAGE SQL
begin ATOMIC
      declare XDate date default current date;
     return XDate;
end

select length(ssoid) from pbm_sso_detail where ssoid='3300101533251'--fname='ª¹Ð' --ssoid='3300101533251'

select * from opm_pt where op_id_no='3300101533251'

3300101533251

select * from search_old_hn_mtc3 where 1=1 and  pb_cmp_cd='1' and  op_name like 'ª¹Ð%' and  op_sname like '¨Ñ¹%' order by op_hn, op_vt_date desc


select * from syscat.views where viewname='V_OBSOLETE'

select * from fnm_pay

drop view v_Obsolete1

CREATE view v_Obsolete1
    (
        PB_CMP_CD,
        OP_HN,
        OP_HN_LOCAL,
        OP_OPD_CARD_DATE,
        ob,
        pt_name,
        fn_pay_cd
    ) AS
SELECT
    a.PB_CMP_CD,
    a.OP_HN,
    a.OP_HN_LOCAL,
    a.OP_OPD_CARD_DATE,
    timestampdiff(256,char(current timestamp- TIMESTAMP(rtrim(ltrim(char(year(a.OP_OPD_CARD_DATE))))|| '-'||rtrim(ltrim(char(month(a.OP_OPD_CARD_DATE))))|| '-'||rtrim(ltrim(char(day(a.OP_OPD_CARD_DATE))))||' 00:00:00'))) AS ob,
    (b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname) AS pt_name,
    c.fn_pay_cd2
FROM opm_pt_local a
LEFT JOIN
    opm_pt b ON(b.OP_HN=a.op_hn)
left join
    fnm_pay c on(c.fn_pay_cd=b.fn_pay_cd)
WHERE a.OP_CARD_STS<>'CANCEL'

select * from FNT_PAY_DEPOSIT where op_hn='2013042452'    2013000119    2013003300   2013042452

select * from fin_ip_search_rpt1 where ip_cmp_cd ='2' and ip_an = '2013000119'  order by ip_an

select * from syscat.views where viewname='FIN_IP_SEARCH_RPT1'

select * from fnt_head_deposit where op_hn='2013042452' and pb_cmp_cd='2'

update fnt_head_deposit set fn_deposit_sts='' where op_hn='2013042452' and pb_cmp_cd='2'

CREATE view fin_ip_search_rpt1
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
        THEN '????????'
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


select * from pbt_ipd_icd10d

select * from opm_pt

drop view  v_appointment1

create view v_appointment1(PB_CMP_CD, am_to_dr_cd, am_req_no, am_req_date, op_hn_local, am_xcaption, ptname, drname, em_dr_mobi, am_xstart, am_xmessage, pb_dep_des,
fn_pay_des, ages, op_tel)
as

select a.PB_CMP_CD, a.am_to_dr_cd, a.am_req_no, a.am_req_date, d.op_hn_local, a.am_xcaption, (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) as ptname,
(f.pb_pfx_des||' '||f.em_name||' '||f.em_sname) as drname, f.em_dr_mobi, a.am_xstart, a.am_xmessage, e.pb_dep_des, g.fn_pay_des,
timestampdiff(256, char((current timestamp)-c.op_birth)) as ages, c.op_tel, c.
from amt_head a
left join amt_detail b on(b.am_req_no=a.am_req_no)
left join opm_pt c on(c.op_hn=a.op_hn)
left join opm_pt_local d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn)
left join emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd and f.em_cd=a.am_to_dr_cd and f.em_type='D')
left join pbm_depart e on(e.pb_dep_cd=a.am_to_dep_cd and e.pb_dep_cmp_cd=a.pb_cmp_cd)
left join fnm_pay g on(g.fn_pay_cd=a.fn_pay_cd)
where a.am_sts<>'CANCEL'

and a.pb_cmp_cd='1' and a.am_xstart between '2013-10-09 00:00:00' and '2013-10-09 23:59:59'
order by a.am_to_dr_cd, d.op_hn_local, a.am_req_no


select * from opm_pt where op_hn='2000009035'

select * from search_old_hn_mtc4 where 1=1 and  pb_cmp_cd='1' and  op_hn_local = '2013012795' order by op_hn, op_vt_date desc

select * from opm_pt where op_hn='2013036092'

update opm_pt set op_id_no=op_ssn_no where  op_hn='2013036092'


update opm_pt set op_id_no='6014006283628' where  op_hn='1998007060'


select * from  syscat.views where viewname='SEARCH_OLD_HN_MTC4'

select * from SEARCH_OLD_HN_MTC4 where 1=1 and  pb_cmp_cd='1' and  op_name like 'ª¹Ð%' and  op_sname like '¨Ñ¹·Ãìâ¾¸Ôì%' order by op_hn, op_vt_date desc


drop view search_old_hn_mtc4

CREATE view search_old_hn_mtc5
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
        THEN 'âÃ¤äµ'
        WHEN pt.op_disease_sts='D'
        THEN 'âÃ¤àÃ×éÍÃÑ§'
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
        ELSE 'àÊÕÂªÔÇÕµ'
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
    pt.OP_SCAN_STS,
    CASE
        WHEN coalesce(sso_d.ssoid, '')=''
        THEN ''
        ELSE 'S'
    END AS ss,
    sso_d.servdte as start_sso_date,
    sso_d.servdte1 as end_sso_date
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
    
    
create view v_fin_sum_h()

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2006027034'

select * from FNT_RECEPT_DETAIL

select * from opm_pt where op_hn='2010015302'

drop function f_hn_convert

create function f_hn_convert(hn varchar(20))
returns varchar(20) -- varchar(20)
LANGUAGE SQL
begin atomic
  --declare year_ varchar(20);

  --set year_ = cast(substr(char(int(int(substr(AN, 1, 4))+543)), 3, 2));-- cast(int(int(substring(AN, 1, 4))+543), 3, 2);
  return substr(hn, 1, 4)||'-'||substr(hn, 5, 6);
end

select f_hn_convert('2013000001') from pbm_cmp where pb_cmp_cd='1'


select * from syscat.functions where funcschema='DB2ADMIN'

drop function f_address

create function f_address(HN varchar(20))
returns varchar(250)
LANGUAGE SQL
begin atomic
  return
  (select (coalesce(pt.op_addr, '')||' '||coalesce(dist.pb_dist_des, '')||' '||
  coalesce(ampr.pb_ampr_des, '')||' '||coalesce(prov.pb_prov_des, '')||' '||coalesce(pt.pb_post_cd, '')) AS Address
  from opm_pt pt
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
  where pt.op_hn=HN);
  --return (select pb_pfx_des||' '||op_name||'  '||op_sname from opm_pt where op_hn=HN);
end

drop view v_fn_summery_h

create view v_fn_summery_h(ip_cmp_cd, pb_cmp_des, ip_an, ip_an_show, op_hn, op_hn_local, ptname, address, op_tel)
as
select a.ip_cmp_cd, c.pb_cmp_des, a.ip_an, f_hn_convert(a.ip_an) as ip_an_show,
f_hn_convert(a.OP_HN) as op_hn,
(a.OP_HN_LOCAL) as op_hn_local,
ptname(b.op_hn) as ptname, f_address(b.op_hn) as address, b.op_tel
from ipt_visit a
left join OPM_PT b on(a.op_hn=b.op_hn)
left join PBM_CMP c on(c.pb_cmp_cd=a.ip_cmp_cd)
left join OPM_PT_LOCAL d on(a.op_hn=d.op_hn and a.IP_CMP_CD=d.pb_cmp_cd)
--where a.ip_cmp_cd='17' and a.ip_an='2012000002'

select * from v_fn_summery_h where ip_cmp_cd='17' and ip_an='2010000045'

select * from PBM_CMP

drop view v_fn_summery_d

create view v_fn_summery_d(pb_cmp_cd, ip_an, fn_doc_date, fn_doc_no, fn_doc_type, fn_doc_des, fn_paid_amt, fn_disc_amt)
as
select a.pb_cmp_cd, a.ip_an, b.fn_doc_date, f_hn_convert(b.fn_doc_no) as fn_doc_no, b.fn_doc_type, c.fn_doc_des, sum(b.fn_paid_amt) as fn_paid_amt, sum(b.fn_disc_amt) as fn_disc_amt
from fnt_recept_head a
left join FNT_RECEPT_DETAIL b on(b.pb_cmp_cd=a.pb_cmp_cd and b.FN_DOC_NO=a.fn_doc_no and b.FN_DOC_TYPE=a.fn_doc_type)
left join FNM_DOCUMENT_TYPE c on (c.fn_doc_type=a.fn_doc_type)
where --a.pb_cmp_cd='17' and a.fn_doc_type='001' and a.ip_an='2012000002' and
a.fn_pay_sts=''
group by a.pb_cmp_cd, a.fn_doc_type, a.ip_an, b.fn_doc_date, b.fn_doc_no, c.fn_doc_des, b.fn_doc_type
--order by b.fn_doc_date, b.fn_doc_no

select * from FNM_DOCUMENT_TYPE

select * from v_fn_summery_d where pb_cmp_cd='17' and fn_doc_type='001' and ip_an='2012000002'

--FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2006027033'

select * from v_fn_summery_h where ip_cmp_cd='17' and ip_an='2010000045'

select * from v_fn_summery_h where ip_cmp_cd='17' and ip_an='2010000045'


select * from syscat.views where viewname='FIN_IP_SEARCH_RPT1'


drop view v_fin_ip_search_rpt1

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
GROUP BY
    a.ip_cmp_cd,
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
    
drop view v_fin_ip_search_rpt1_1
    
create view v_fin_ip_search_rpt1_1(ip_cmp_cd,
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
        ip_adn_to_ward_des)
as
select  ip_cmp_cd,
        ip_an,
        op_hn,
        op_hn_local,
        ptname,
        show_sts,
        fn_pay,
        fn_disc_amt,
        fn_paid_amt,
        (fn_pay-fn_disc_amt-fn_paid_amt) as Arrears,
        ip_dischr_sts_cd,
        ip_adn_to_ward_des
from
v_fin_ip_search_rpt1
        

select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd ='17' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an

select * from pbm_cmp

select * from pbt_opd_icd10h where pb_cmp_cd='2' and op_vt_date='2013-01-01'

select * from pbt_ipd_icd10d where pb_cmp_cd='2' and op_vt_date='2013-01-01'

select * from pbt_ipd_icd10d where pb_cmp_cd='1'

create

left join pbt_

SELECT
    a.icd10_diag_cd,
    count(a.icd10_diag_cd) AS xcount,
    a.icd10_type,
    b.pb_icd10_des
FROM pbt_ipd_icd10d a
left join ipt_visit c on(c.ip_cmp_cd=a.pb_cmp_cd and c.ip_an=a.ip_an)
LEFT JOIN
    pbm_icd10 b ON (b.pb_icd10_cd=a.icd10_diag_cd)
WHERE a.pb_cmp_cd='1'
    AND c.op_vt_date BETWEEN '2013-01-01 00:00:00' AND '2013-01-01 00:00:00'
GROUP BY a.icd10_diag_cd,
    a.icd10_type,
    b.pb_icd10_des
HAVING a.icd10_type=1
ORDER BY count(a.icd10_diag_cd) desc

select * from PBT_OPD_ICD10H where pb_cmp_cd='1' order by op_asgn_date desc FETCH FIRST 1 ROW ONLY

select * from PBT_OPD_ICD10H where pb_chronic_disease<>'' and
op_hn='2012075736'
order by op_asgn_date desc FETCH FIRST 1 ROW ONLY



select * from OPM_PT_LOCAL where op_hn_local='2012023379' and pb_cmp_cd='1'


insert into OPD7010(PERSON_ID, HN, CLINIC, DATEOPD, TIMEOPD, SEQ, UUC, DETAIL, OPTYPE, TYPEIN, TYPEOUT)values
('3440300230142', '2013016789', '0011', '2556-10-01', '3440300230142', '1');

select * from OPT_ASSIGN

select * from FNT_RECEPT_HEAD where fn_doc_no='2013029185' and fn_doc_type='002'

update FNT_RECEPT_HEAD set fn_pay_cd='N' where fn_doc_no='2013029185' and fn_doc_type='002'

create table OPD1310(PERSON_ID varchar(13), HN varchar(15), CLINIC varchar(4), DATEOPD Date, TIMEOPD varchar(4), SEQ varchar(15), UUC varchar(1), DETAIL varchar(254), OPTYPE varchar(2), TYPEIN varchar(1), TYPEOUT varchar(1));

insert into OPD1310(PERSON_ID, HN, CLINIC, DATEOPD, TIMEOPD, SEQ, UUC, DETAIL, OPTYPE, TYPEIN, TYPEOUT)values
('3440300230142', '2013016789', '0011', '2013-10-01', '0247', '016789131001079', '1', '', '5', '1', '1');

insert into ODX(HN, DATEDX, CLINIC, DIAG, DXTYPE, DRDX, PERSON_ID, SEQ)values('2013016789', CtoD([01/10/2013]), '0011', 'R074', '1', '22446', '3440300230142', '016789131001079');

select * from odx_f13 as OPT_ASSIGN where OPT_ASSIGN.OP_ASGN_DATE BETWEEN '2013-10-01' AND '2013-10-01'  AND OPT_ASSIGN.PB_CMP_CD ='1'  AND (OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD= '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?%' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '??'  OR OPT_ASSIGN.FN_PAY_CD = '??' OR OPT_ASSIGN.FN_PAY_CD = '??' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = 'L'  OR OPT_ASSIGN.FN_PAY_CD = 'K' OR OPT_ASSIGN.FN_PAY_CD = 'J' OR OPT_ASSIGN.FN_PAY_CD = 'F' OR OPT_ASSIGN.FN_PAY_CD = 'C'  OR OPT_ASSIGN.FN_PAY_CD = 'B' OR OPT_ASSIGN.FN_PAY_CD = '18' OR OPT_ASSIGN.FN_PAY_CD = '17' OR OPT_ASSIGN.FN_PAY_CD = '16'  OR OPT_ASSIGN.FN_PAY_CD = '15' OR OPT_ASSIGN.FN_PAY_CD = '14' OR OPT_ASSIGN.FN_PAY_CD = '12' OR OPT_ASSIGN.FN_PAY_CD = '13'  OR OPT_ASSIGN.FN_PAY_CD = 'M' OR OPT_ASSIGN.FN_PAY_CD = 'N') ORDER BY OPT_ASSIGN.OP_ASGN_DATE, OPT_ASSIGN.OP_ASGN_NO


select * from syscat.views where viewname='ODX_F13'


CREATE view odx_f13
    (
        pb_cmp_cd,
        op_asgn_date,
        op_asgn_no,
        op_hn_local,
        ip_an,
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
    c.op_hn_local,
    '' AS ip_an,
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
    '0011' AS CLINIC,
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
WHERE h.fn_pay_cd<>''
    AND
    (
        e.op_asgn_fn_sts='LOCKED' OR e.op_asgn_fn_sts<>'TRN'
    )
UNION ALL
SELECT DISTINCT
    a.pb_cmp_cd,
    j.op_asgn_date,
    j.op_asgn_no,
    c.op_hn_local,
    a.ip_an,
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
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) AS LICNO, --case when(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) is null) then ''
    --else REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', '') end
    --as LICNO,
    --REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', '') as LICNO,
    --rtrim(ltrim(REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', ''))) as LICNO,
    '1011' AS CLINIC,
    h.fn_pay_cd
FROM pbt_ipd_icd10d a
LEFT JOIN
    ipt_visit j ON(j.ip_cmp_cd=a.pb_cmp_cd
    AND j.ip_an=a.ip_an)
LEFT JOIN
    opm_pt b ON(b.op_hn=j.op_hn)
LEFT JOIN
    opm_pt_local c ON (c.pb_cmp_cd=j.ip_cmp_cd
    AND c.op_hn=j.op_hn)
LEFT JOIN
    opt_assign e ON (e.pb_cmp_cd=j.ip_cmp_cd
    AND e.op_hn=j.op_hn
    AND e.op_vt_no=j.op_vt_no
    AND e.op_vt_date=j.op_vt_date
    AND e.op_asgn_no=j.op_asgn_no
    AND e.op_asgn_date=j.op_asgn_date)
LEFT JOIN
    pbt_ipd_icd10h f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.ip_an=a.ip_an)
LEFT JOIN
    fnt_recept_head h ON (h.pb_cmp_cd=j.ip_cmp_cd
    AND h.ip_an=j.ip_an
    AND h.fn_pay_sts='')
WHERE h.fn_pay_cd<>''



SELECT
    OPT_ASSIGN.PB_CMP_CD,
    OPM_PT_LOCAL.OP_HN_LOCAL,
    OPT_ASSIGN.OP_ASGN_DATE,
    CASE
        WHEN OPT_ASSIGN.PB_DEP_CD='850'
        THEN '0011'
        WHEN OPT_ASSIGN.PB_DEP_CD='332'
        THEN '0011'
        WHEN OPT_ASSIGN.PB_DEP_CD='333'
        THEN '0011'
        WHEN OPT_ASSIGN.PB_DEP_CD='317'
        THEN '0111'
        ELSE '0121'
    END AS OP_DEP ,
    OPT_ASSIGN.OP_ASGN_NO,
    PBT_OPD_ICD9.ICD9_DIAG_CD,
    OPM_PT.OP_ID_NO
FROM DB2ADMIN.OPM_PT OPM_PT
INNER JOIN
    DB2ADMIN.PBT_OPD_ICD9 PBT_OPD_ICD9 ON OPM_PT.OP_HN = PBT_OPD_ICD9.OP_HN
INNER JOIN
    DB2ADMIN.OPT_ASSIGN OPT_ASSIGN ON PBT_OPD_ICD9.PB_CMP_CD = OPT_ASSIGN.PB_CMP_CD
    AND PBT_OPD_ICD9.OP_VT_NO = OPT_ASSIGN.OP_VT_NO
    AND PBT_OPD_ICD9.OP_VT_DATE = OPT_ASSIGN.OP_VT_DATE
    AND PBT_OPD_ICD9.OP_ASGN_DATE = OPT_ASSIGN.OP_ASGN_DATE
    AND PBT_OPD_ICD9.OP_ASGN_NO = OPT_ASSIGN.OP_ASGN_NO
    AND PBT_OPD_ICD9.OP_HN = OPT_ASSIGN.OP_HN
INNER JOIN
    DB2ADMIN.OPM_PT_LOCAL OPM_PT_LOCAL ON OPT_ASSIGN.OP_HN=OPM_PT_LOCAL.OP_HN
    AND OPM_PT_LOCAL.pb_cmp_cd=OPT_ASSIGN.pb_cmp_cd
WHERE OPT_ASSIGN.OP_ASGN_DATE BETWEEN '2013-10-01' AND '2013-10-01'
    AND OPT_ASSIGN.PB_CMP_CD ='1'
    AND
    (
        OPT_ASSIGN.FN_PAY_CD = 'Í' OR OPT_ASSIGN.FN_PAY_CD = 'Á' OR OPT_ASSIGN.FN_PAY_CD = 'À' OR OPT_ASSIGN.FN_PAY_CD = '¿' OR OPT_ASSIGN.FN_PAY_CD = '¾' OR OPT_ASSIGN.FN_PAY_CD = '»' OR OPT_ASSIGN.FN_PAY_CD = 'º' OR OPT_ASSIGN.FN_PAY_CD= '¹' OR OPT_ASSIGN.FN_PAY_CD = '¸' OR OPT_ASSIGN.FN_PAY_CD = '·' OR OPT_ASSIGN.FN_PAY_CD = '¶' OR OPT_ASSIGN.FN_PAY_CD = 'µ' OR OPT_ASSIGN.FN_PAY_CD = '´' OR OPT_ASSIGN.FN_PAY_CD = '³' OR OPT_ASSIGN.FN_PAY_CD = '²%' OR OPT_ASSIGN.FN_PAY_CD = '±' OR OPT_ASSIGN.FN_PAY_CD = '°' OR OPT_ASSIGN.FN_PAY_CD = '¯' OR OPT_ASSIGN.FN_PAY_CD = '­' OR OPT_ASSIGN.FN_PAY_CD = '«' OR OPT_ASSIGN.FN_PAY_CD = 'ª' OR OPT_ASSIGN.FN_PAY_CD = '©' OR OPT_ASSIGN.FN_PAY_CD = '¨' OR OPT_ASSIGN.FN_PAY_CD = '§' OR OPT_ASSIGN.FN_PAY_CD = '¦' OR OPT_ASSIGN.FN_PAY_CD = '¤' OR OPT_ASSIGN.FN_PAY_CD = '¢' OR OPT_ASSIGN.FN_PAY_CD = '¡¤' OR OPT_ASSIGN.FN_PAY_CD = '¡¢' OR OPT_ASSIGN.FN_PAY_CD = '¡¡' OR OPT_ASSIGN.FN_PAY_CD = '¡' OR OPT_ASSIGN.FN_PAY_CD = 'L' OR OPT_ASSIGN.FN_PAY_CD = 'K' OR OPT_ASSIGN.FN_PAY_CD = 'J' OR OPT_ASSIGN.FN_PAY_CD = 'F' OR OPT_ASSIGN.FN_PAY_CD = 'C' OR OPT_ASSIGN.FN_PAY_CD = 'B' OR OPT_ASSIGN.FN_PAY_CD = '18' OR OPT_ASSIGN.FN_PAY_CD = '17' OR OPT_ASSIGN.FN_PAY_CD = '16' OR OPT_ASSIGN.FN_PAY_CD = '15' OR OPT_ASSIGN.FN_PAY_CD = '14' OR OPT_ASSIGN.FN_PAY_CD = '12' OR OPT_ASSIGN.FN_PAY_CD = '13' OR OPT_ASSIGN.FN_PAY_CD = 'M' OR OPT_ASSIGN.FN_PAY_CD = 'N'
    )
ORDER BY OPT_ASSIGN.OP_ASGN_DATE,
    OPT_ASSIGN.OP_ASGN_NO
    
select * from opt_assign

select * from ipt_visit

select * from cha_f13_1 where OP_ASGN_DATE between '2013-10-01' and '2013-10-01' and pb_cmp_cd='1'

fn_paid_amt
fn_expgrp4_cd

select * from F13_DRUG_1 as OPT_ASSIGN where OPT_ASSIGN.OP_ASGN_DATE BETWEEN '2013-10-01' and '2013-10-01' and pb_cmp_cd='1'

drop view F13_DRUG_3

CREATE view F13_DRUG_3
    (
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
        OP_ID_NO
    ) AS
SELECT
    a.PB_CMP_CD ,
    a.OP_ASGN_DATE ,
    a.OP_ASGN_NO ,
    f.OP_HN_LOCAL ,
    c.PH_DRUG_OPPP ,
    b.PH_DRUG_CD ,
    sum(
    CASE
        WHEN b.PH_DOC_TYPE='PAYOPD'
        THEN b.PH_PAY_QNTY
        WHEN b.PH_DOC_TYPE='RETOPD'
        THEN -b.PH_RET_QNTY
    END
    ) AS PH_PAY_QNTY ,
    avg(
    CASE
        WHEN b.PH_DOC_TYPE='PAYOPD'
        THEN b.PH_PRI
        WHEN b.PH_DOC_TYPE='RETOPD'
        THEN b.PH_PRI
    END
    ) AS PH_PRI ,
    c.PH_UNIT_DES ,
    c.PH_TRADNAME,
    d.FN_PAY_CD,
    h.OP_ID_NO
FROM pht_ohreq a
LEFT JOIN
    opt_assign d ON a.PB_CMP_CD=d.PB_CMP_CD
    AND a.OP_VT_DATE=d.OP_VT_DATE
    AND a.OP_VT_NO=d.OP_VT_NO
    AND a.OP_ASGN_DATE=d.OP_ASGN_DATE
    AND a.OP_ASGN_NO=d.OP_ASGN_NO
LEFT JOIN
    pbm_cmp e ON(a.PB_CMP_CD=e.pb_cmp_cd)
LEFT JOIN
    opm_pt_local f ON(f.PB_CMP_CD=a.pb_cmp_cd
    AND a.OP_HN=f.op_hn)
LEFT JOIN
    opm_pt h ON(h.op_hn=f.op_hn)
    ,
    pht_odreq b,
    PHM_DRUG c
WHERE a.PB_CMP_CD=b.PB_CMP_CD
    AND a.PB_DEP_CD=b.PB_DEP_CD
    AND a.PH_DOC_TYPE=b.PH_DOC_TYPE
    AND a.PH_DOC_NO=b.PH_DOC_NO
    AND b.PH_DRUG_CD=c.PH_DRUG_CD
    AND c.PH_TYPE_CD in ('101','W')
    --AND a.PB_CMP_CD ='1' -- and a.OP_ASGN_DATE= '2012-02-01' and a.OP_ASGN_NO=24
GROUP BY a.PB_CMP_CD,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    f.OP_HN_LOCAL,
    c.PH_DRUG_OPPP,
    b.PH_DRUG_CD,
    c.PH_UNIT_DES,
    c.PH_TRADNAME,
    d.FN_PAY_CD,
    h.OP_ID_NO
HAVING sum(
    CASE
        WHEN b.PH_DOC_TYPE='PAYOPD'
        THEN b.PH_PAY_QNTY
        WHEN b.PH_DOC_TYPE='RETOPD'
        THEN -b.PH_RET_QNTY
    END
    )>0

select * from syscat.views where viewname='F13_DRUG_2'

select * from PBM_DEPART where pb_dep_cmp_cd='1' and pb_dep_cd='315'

select pb_dep_cd from OPT_ASSIGN where pb_cmp_cd='1' and op_vt_date between '2013-10-01' and '2013-10-31' group by pb_dep_cd

SELECT
    OPT_ASSIGN.pb_cmp_cd,
    OPT_ASSIGN.op_hn_local,
    OPT_ASSIGN.op_asgn_date,
    OPT_ASSIGN.op_asgn_no,
    sum(OPT_ASSIGN.fn_paid_amt) AS fn_paid_amt,
    OPT_ASSIGN.op_id_no,
    OPT_ASSIGN.ip_an,
    OPT_ASSIGN.fn_pay_cd
FROM cha_f13_1 AS OPT_ASSIGN
WHERE OPT_ASSIGN.OP_ASGN_DATE BETWEEN '2013-10-01' AND '2013-10-01'
    AND OPT_ASSIGN.pb_cmp_cd='1'
GROUP BY OPT_ASSIGN.pb_cmp_cd,
    OPT_ASSIGN.op_hn_local,
    OPT_ASSIGN.op_asgn_date,
    OPT_ASSIGN.op_asgn_no,
    OPT_ASSIGN.op_id_no,
    OPT_ASSIGN.ip_an,
    OPT_ASSIGN.fn_pay_cd
    
select * from cha_f13_1 as OPT_ASSIGN where OPT_ASSIGN.OP_ASGN_DATE BETWEEN '2013-10-01' AND '2013-10-01'
    AND OPT_ASSIGN.pb_cmp_cd='1'
    
select * from FNT_OP_KEEP where op_hn='2006036251' and pb_cmp_cd='2' and op_vt_date='2013-10-05'

create function fn_clinic_nhso(dep_ varchar(20))
RETURNS varchar(5)
LANGUAGE SQL
BEGIN ATOMIC
  declare dep varchar(20);
  declare result varchar(5);
  set dep = rtrim(ltrim(dep_));
  set result = '09900';
  if dep='332'
     then
         set result = '00100';
     elseif dep='313' then
         set result = '00200';
     elseif dep='334' then
         set result = '00300';
     elseif dep='310' then
         set result = '00500';
     elseif dep='314' then
         set result = '00700';
     elseif dep='312' then
         set result = '00800';
     elseif dep='315' then
         set result = '01000';
     elseif dep='317' then
         set result = '01100';
     elseif dep='333' then
         set result = '01200';
     elseif dep='316' then
         set result = '01300';
     elseif dep='850' then
         set result = '01500';
     elseif dep='311' then
         set result = '01900';
     else
         set result = '09900';
  end if;
  return result;
end



select * from syscat.views where viewname='ODX_F13'



CREATE view odx_f13_2
    (
        pb_cmp_cd,
        op_asgn_date,
        op_asgn_no,
        op_hn_local,
        --ip_an,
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
    c.op_hn_local,
    --'' AS ip_an,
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
    fn_clinic_nhso(e.PB_DEP_CD) as CLINIC,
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
WHERE h.fn_pay_cd<>''
    AND
    (
        e.op_asgn_fn_sts='LOCKED' OR e.op_asgn_fn_sts<>'TRN'
    )
    
    
UNION ALL
SELECT DISTINCT
    a.pb_cmp_cd,
    j.op_asgn_date,
    j.op_asgn_no,
    c.op_hn_local,
    a.ip_an,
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
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) AS LICNO, --case when(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) is null) then ''
    --else REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', '') end
    --as LICNO,
    --REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', '') as LICNO,
    --rtrim(ltrim(REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', ''))) as LICNO,
    fn_clinic_nhso(e.PB_DEP_CD) as CLINIC,
    --'1011' AS CLINIC,
    h.fn_pay_cd
FROM pbt_ipd_icd10d a
LEFT JOIN
    ipt_visit j ON(j.ip_cmp_cd=a.pb_cmp_cd
    AND j.ip_an=a.ip_an)
LEFT JOIN
    opm_pt b ON(b.op_hn=j.op_hn)
LEFT JOIN
    opm_pt_local c ON (c.pb_cmp_cd=j.ip_cmp_cd
    AND c.op_hn=j.op_hn)
LEFT JOIN
    opt_assign e ON (e.pb_cmp_cd=j.ip_cmp_cd
    AND e.op_hn=j.op_hn
    AND e.op_vt_no=j.op_vt_no
    AND e.op_vt_date=j.op_vt_date
    AND e.op_asgn_no=j.op_asgn_no
    AND e.op_asgn_date=j.op_asgn_date)
LEFT JOIN
    pbt_ipd_icd10h f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.ip_an=a.ip_an)
LEFT JOIN
    fnt_recept_head h ON (h.pb_cmp_cd=j.ip_cmp_cd
    AND h.ip_an=j.ip_an
    AND h.fn_pay_sts='')
WHERE h.fn_pay_cd<>'' and


select * from odx_f13_2 where pb_cmp_cd='1' and op_asgn_date between '2013-10-01' and '2013-10-01'

select pb_nsho_id from pbm_cmp where pb_cmp_cd='1'

SELECT
    OPT_ASSIGN.pb_cmp_cd,
    OPT_ASSIGN.op_hn_local,
    OPT_ASSIGN.op_asgn_date,
    OPT_ASSIGN.op_asgn_no,
    sum(OPT_ASSIGN.fn_paid_amt) AS fn_paid_amt,
    OPT_ASSIGN.op_id_no,
    OPT_ASSIGN.fn_pay_cd
FROM cha_f13_1 AS OPT_ASSIGN
WHERE OPT_ASSIGN.OP_ASGN_DATE BETWEEN '2013-10-01' AND '2013-10-01'
    AND OPT_ASSIGN.PB_CMP_CD ='1'
GROUP BY OPT_ASSIGN.pb_cmp_cd,
    OPT_ASSIGN.op_hn_local,
    OPT_ASSIGN.op_asgn_date,
    OPT_ASSIGN.op_asgn_no,
    OPT_ASSIGN.op_id_no,
    OPT_ASSIGN.fn_pay_cd
ORDER BY OPT_ASSIGN.OP_ASGN_DATE,
    OPT_ASSIGN.OP_ASGN_NO
    
    
insert into DRU1310(HCODE, HN, CLINIC, PERSON_ID, DATESERV, DID, DIDNAME, DIDSTD, TMTCODE, AMOUNT, DRUGPRICE, PRICE_EXT, DRUGCOST, UNIT, UNIT_PACK, SEQ, PROVIDER)
values('11583', '2002012800', '00100', '3100902301563', CToD([01/10/2013]), '#LEX-03', 'NORFLOXACIN TAB 400 MG(1*400)[A07/55]', '100179000004410220381113', '', '6', 7, 0, null, '????', '', '012800131001084');


select * from FNM_EXPEND_GRP1

select * from FNT_RECEPT_ where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'

select * from FNT_RECEPT_DETAIL_opd

a.pb_cmp_cd,
    c.op_hn_local,
    b.op_asgn_date,
    d.fn_changeitem_cd,
    sum(a.FN_AMT) AS FN_PAID_AMT,
    e.op_id_no,
    b.op_asgn_no,
    b.fn_pay_cd

select a.pb_cmp_cd,
       s.op_hn_local,
       h.op_id_no,
       a.op_asgn_no,
       a.fn_pay_cd,
       a.op_asgn_date,
       g.fn_changeitem_cd,
       sum(b.fn_pay) as fn_pay
from FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
left join FNT_RECEPT_DETAIL_opd b on(a.PB_CMP_CD=b.pb_cmp_cd and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_NO=b.fn_doc_no)
left join fnm_pay c on(c.fn_pay_cd=a.fn_pay_cd)
left join fnm_code d on(d.fn_pay_cd=a.fn_pay_cd)
left join FNT_OP_KEEP f on(f.recno=b.ref_rec_no)
left join fnm_code g on(g.fn_cd=b.fn_cd)
left join opm_pt h on(h.op_hn=a.op_hn)
left join opm_pt_local s on(s.op_hn=a.op_hn and s.pb_cmp_cd=a.pb_cmp_cd)
where a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and a.fn_pay_sts='' and a.FN_DOC_TYPE='003' and c.fn_pay_cd2='U'
group by a.pb_cmp_cd,
       s.op_hn_local,
       h.op_id_no,
       a.op_asgn_no,
       a.fn_pay_cd,
       a.op_asgn_date,
       g.fn_changeitem_cd

select * from fnm_code

select sum(fn_pay) from FNT_RECEPT_DETAIL_OPD
where  pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2013153203'


select * from syscat.views where viewname='F13_DRUG_3'

drop view V_INS_OPD_PAT_NEW

CREATE view V_INSOPDPAT_F13_NEW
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
        WHEN a.op_sex='ªÒÂ'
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
    and d.fn_doc_type='003'
    

create view v_f_oop(PB_CMP_CD, OP_HN_LOCAL, OP_ASGN_DATE, OP_DEP, OP_ASGN_NO, ICD9_DIAG_CD, OP_ID_NO, SERVPRICE, LICNO)  as  SELECT      a.PB_CMP_CD,      f.OP_HN_LOCAL,      a.OP_ASGN_DATE,      fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,      a.OP_ASGN_NO,      a.ICD9_DIAG_CD,      b.OP_ID_NO,      (GetORSumLab(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+      GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+      GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+      GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+      GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)) as SERVPRICE,      a.ICD9_DR_CD as LICNO  FROM PBT_OPD_ICD9 a  left JOIN      OPM_PT b on (a.op_hn=b.op_hn)  left JOIN      OPM_PT_LOCAL f ON (a.OP_HN=f.op_hn and a.PB_CMP_CD=f.pb_cmp_cd)  left JOIN      OPT_ASSIGN c ON (a.PB_CMP_CD = c.PB_CMP_CD      AND a.OP_VT_NO = c.OP_VT_NO      AND a.OP_VT_DATE = c.OP_VT_DATE      AND a.OP_ASGN_DATE = c.OP_ASGN_DATE      AND a.OP_ASGN_NO = c.OP_ASGN_NO      AND a.OP_HN = c.OP_HN)  left join      fnt_recept_head d ON (d.pb_cmp_cd=a.pb_cmp_cd      AND d.op_hn=a.op_hn      AND d.op_vt_no=a.op_vt_no      AND d.op_vt_date=a.op_vt_date      AND d.op_asgn_no=a.op_asgn_no      AND d.op_asgn_date=a.op_asgn_date      AND d.fn_pay_sts='')  inner join      fnm_pay f on(f.FN_PAY_CD=d.fn_pay_cd)  WHERE f.FN_PAY_CD2='U'


CREATE view odx_f13_2      (          pb_cmp_cd,          op_asgn_date,          op_asgn_no,          op_hn_local, --ip_an,
        ICD10TYPE,          ICD10_DIAG_CD,          OP_ID_NO,          LICNO,          CLINIC,          fn_pay_cd      ) AS  SELECT DISTINCT      a.pb_cmp_cd,      a.op_asgn_date,      a.op_asgn_no,      c.op_hn_local, --'' AS ip_an,
    (      CASE          WHEN a.ICD10_TYPE = 1          THEN '1'          WHEN a.ICD10_TYPE = 2          THEN '2'          WHEN a.ICD10_TYPE = 3          THEN '3'          WHEN a.ICD10_TYPE = 4          THEN '5'          ELSE '4'      END      ) AS ICD10TYPE,      a.ICD10_DIAG_CD,      b.OP_ID_NO,      Repz(f.pb_cmp_cd, f.icd10_dr_cd) AS LICNO, --dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --'0'||dr_dep_no(f.pb_cmp_cd, f.icd10_dr_cd)||'2' as CLINIC,
    --'0011' AS CLINIC,
    fn_clinic_nhso(e.PB_DEP_CD) AS CLINIC,      h.fn_pay_cd  FROM pbt_opd_icd10d a  LEFT JOIN      opm_pt b ON(b.op_hn=a.op_hn)  LEFT JOIN      opm_pt_local c ON (c.pb_cmp_cd=a.pb_cmp_cd      AND c.op_hn=a.op_hn)  LEFT JOIN      opt_assign e ON (e.pb_cmp_cd=a.pb_cmp_cd      AND e.op_hn=a.op_hn      AND e.op_vt_no=a.op_vt_no      AND e.op_vt_date=a.op_vt_date      AND e.op_asgn_no=a.op_asgn_no      AND e.op_asgn_date=a.op_asgn_date)  LEFT JOIN      pbt_opd_icd10h f ON (f.pb_cmp_cd=a.pb_cmp_cd      AND f.op_hn=a.op_hn      AND f.op_vt_no=a.op_vt_no      AND f.op_vt_date=a.op_vt_date      AND f.op_asgn_no=a.op_asgn_no      AND f.op_asgn_date=a.op_asgn_date)  LEFT JOIN      fnt_recept_head h ON (h.pb_cmp_cd=a.pb_cmp_cd      AND h.op_hn=a.op_hn      AND h.op_vt_no=a.op_vt_no      AND h.op_vt_date=a.op_vt_date      AND h.op_asgn_no=a.op_asgn_no      AND h.op_asgn_date=a.op_asgn_date      AND h.fn_pay_sts='')  left join      fnm_pay g on(g.fn_pay_cd=h.fn_pay_cd)  WHERE h.fn_pay_cd<>'' and g.fn_pay_cd2='U' and f.op_hn<>''