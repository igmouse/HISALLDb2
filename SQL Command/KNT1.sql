select * from FNT_IP_VISIT4 where IP_CMP_CD='1' order by  ip_cmp_cd, PB_DEP_DES, ip_an


select * from ipt_visit

drop view fnt_ip_visit4;

CREATE view fnt_ip_visit4
    (
        IP_CMP_CD,
        PTNAME,
        IP_AN,
        op_hn_local,
        IP_ADM_DATETIME,
        IP_ADM_DATE,
        fn_pay_des,
        pb_dep_des,
        doctor,
        IP_ADM_CHIEF,
        los,
        Amount,
        ip_adm_to_rm
    ) AS
SELECT
    a.IP_CMP_CD,
    e.PB_PFX_DES||' '||e.OP_NAME||'  '||e.OP_SNAME AS PTNAME,
    a.IP_AN,
    d.op_hn_local,
    timestamp(a.IP_ADM_DATE, a.IP_ADM_TIME) AS IP_ADM_DATETIME,
    a.IP_ADM_DATE,
    f.fn_pay_des,
    c.pb_dep_des,
    GETUSER(a.ip_adm_dr_cmp_cd, a.ip_att_dr1) AS doctor,
    a.IP_ADM_CHIEF,
    (
    CASE
        WHEN timestampdiff(16, char((current date)-a.IP_ADM_DATE))=0
        THEN 1
        ELSE timestampdiff(16, char((current date)-a.IP_ADM_DATE))
    END
    ) AS los,
    sum(b.fn_amt) AS Amount,
    a.ip_adm_to_rm
FROM IPT_VISIT a
LEFT JOIN
    fnt_ip_keep b ON(b.PB_CMP_CD=a.ip_cmp_cd
    AND b.ip_an=a.ip_an)
LEFT JOIN
    PBM_DEPART c ON (c.PB_DEP_CMP_CD=a.IP_CMP_CD
    AND c.PB_DEP_CD=a.IP_ADM_TO_DEP)
LEFT JOIN
    OPM_PT_LOCAL d ON (d.OP_HN=a.OP_HN
    AND d.pb_cmp_cd=a.ip_cmp_cd)
LEFT JOIN
    OPM_PT e ON (e.OP_HN=a.OP_HN)
LEFT JOIN
    fnm_pay f ON(f.fn_pay_cd=a.fn_pay_cd)
WHERE a.IP_DISCHR_STS_CD='' --where a.ip_cmp_cd='1' and a.ip_an='2012000001'
GROUP BY a.IP_CMP_CD,
    e.PB_PFX_DES,
    e.OP_NAME,
    e.OP_SNAME,
    a.IP_AN,
    d.op_hn_local,
    a.IP_ADM_DATE,
    a.IP_ADM_TIME,
    f.fn_pay_des,
    c.pb_dep_des,
    a.ip_adm_dr_cmp_cd,
    a.ip_att_dr1,
    a.IP_ADM_CHIEF,
    a.ip_adm_to_rm
    
    
select * from PBT_IPD_ICD10H

select * from PBT_OPD_ICD10H

drop table pbm_doctorwriter_link;

create table pbm_doctorwriter_link
(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       IP_UpLink varchar(15) not null,
       MAC_UpLink varchar(12) not null,
       IP_DownLink varchar(15) not null,
       MAC_DownLink varchar(12) not null,
       Status varchar(20) default ''
)

B4-B5-2F-D5-8A-95

select * from pbm_doctorwriter_link

create unique index pk_doctorwriter on pbm_doctorwriter_link(IP_UpLink, MAC_UpLink)

insert into pbm_doctorwriter_link(IP_UpLink, MAC_UpLink, IP_DownLink, MAC_DownLink, Status)values('172.16.16.135', '4487FCA9B274', '172.16.16.156', '9C2A707B0933', '');

insert into pbm_doctorwriter_link(IP_UpLink, MAC_UpLink, IP_DownLink, MAC_DownLink, Status)values('172.16.16.135', '4487FCA9B274', '172.16.16.80', '9C2A707B0933', '');

select * from pbm_doctorwriter_link


SELECT this_.Id as Id0_0_, this_.IP_UpLink as IP2_0_0_, this_.MAC_UpLink as MAC3_0_0_, this_.IP_DownLink as IP4_0_0_, this_.MAC_DownLink as MAC5_0_0_, this_.Status as Status0_0_ FROM "pbm_doctorwriter_link" this_


select * from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='1' and ip_an='2013005016' and fn_doc_no='2013018153'

select * from "DocumentInfo"

select * from pbm_doctorwriter_link

select * from "DocumentInfo" where ghn ='2001028015'

select o2.op_hn from opm_pt_local o1
left join opm_pt o2 on(o1.op_hn=o2.op_hn)
where o1.pb_cmp_cd='1' and o1.op_hn_local='2012024594'

select * from pbt_requestcard where op_hn='2012079349'

select * from pbt_requestcard where op_hn='2013016862'

select * from opm_pt_local where op_hn_local='2001014527' and pb_cmp_cd='1'

select * from pbt_requestcard where id=23746 --and pb_depart_cd='352'

select * from pbt_requestcard where pb_received_date is null and op_hn='2001014527'
--and pb_receive_date is null

select * from

select * from opm_pt_local where op_hn_local='2008010247' and pb_cmp_cd='1';
select * from opm_pt_local where op_hn_local='2013015229' and pb_cmp_cd='1';
select * from opm_pt_local where op_hn_local='2009009703' and pb_cmp_cd='1';
select * from opm_pt_local where op_hn_local='2013006922' and pb_cmp_cd='1';

select * from opm_pt_local where op_hn_local='2014005827' and pb_cmp_cd='1';

select * from opm_pt_local where op_hn_local='2012001335' and pb_cmp_cd='1';

select * from opm_pt_local where op_hn_local='2010016244' and pb_cmp_cd='1';


select * from opm_pt_local where op_hn_local='2012029119' and pb_cmp_cd='1';


2008010247      2008011671
2013015229
2009009703
2013006922

update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=233

update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=2049

update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=3067

update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=4873

update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=11276
update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=8340
update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=7743

update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=22398
update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=23425
update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=23746
update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=23807
update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=24765


update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=26226;
update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=35979;
update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=41814;

update pbt_requestcard set pb_depart_cd='352', PB_Status='RECEIVED', pb_search_date=pb_request_date, pb_receiving_date=pb_request_date, pb_received_date=pb_request_date where id=41814;



23425


2010010300

select * from EMM_EMPLOYEE where em_cd='53383'

select * from fnt_recept_head where pb_cmp_cd='1' and fn_doc_no='2010153220' and fn_doc_type='003'


pb_cmp_cd='1' and fn_doc_no='2010153220' and fn_doc_type='003'

select * from fnt_op_keep where op_hn='2006023630' and pb_cmp_cd='1' and op_vt_date='2010-11-17'

select * from opm_pt where op_hn='2006038050'

select * from opm_pt_local where pb_cmp_cd='1' and op_hn='2006038050'

select CompanyCode , LocalHospitalNumber , HospitalNumber, Name , Surname, disease from v_PtName where CompanyCode='1' and LocalHospitalNumber='2000000260';

select count(*) from opm_pt where length(op_hn)>10


select * from opt_visit where op_hn='2006037118' and length(op_hn)=12

select * from OPM_PT_LOCAL where pb_cmp_cd='1' and op_hn_local='2013016758'

select * from OPM_PT where op_hn='2008215360'

select * from opt_visit where pb_cmp_cd='1' and op_hn='2008215360' and op_vt_date='2013-07-18' and op_vt_no=720

--update opt_visit set OP_VT_STS='ADMIT' where pb_cmp_cd='1' and op_hn='2008215360' and op_vt_date='2013-07-18' and op_vt_no=720


select * from PHT_IHREQ where pb_cmp_cd='1' and ip_an='2013006395' --and op_hn='2011019936'


select count(*) as cancel_no, (case when sum(fn_paid_amt) is null then 0 else sum(fn_paid_amt) end) as paid, (case when sum(fn_disc_amt) is null then 0 else sum(fn_disc_amt) end) as disc, (case when sum(fn_total_amt) is null then 0 else sum(fn_total_amt) end) as total from rpt_fin_opd_docno where 1=1  and ip_an='' and pb_cmp_cd='4'  and fn_pay_sts='CANCEL' and pb_now between '2013-06-17 00:00:00' and '2013-06-17 23:59:59'   and fn_doc_type='001'


insert into fnt_recept_head(PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, FN_PAID_STS, FN_PAY_CD, AR_CD, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW, FN_VAT, FN_VAT_EXTENT)values('1','2013-09-17 00:00:00','2013004189','001','2013000001','2013-09-17 00:00:00',1,'2013-09-17 00:00:00',1,'PAY','1','450007','khs','khs','khs',0.00,'N');
insert into fnt_recept_detail(PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('1','2013-09-17 00:00:00','2013004189','001','260012',200.00,0.00,0.00,'khs','khs','khs');
insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('1',17982381,'260012','2013000001',200.00,'2013-09-17 00:00:00',1,'2013-09-17 00:00:00',1,'2013004189','','','','',0.00,'001',0.00);
insert into fnt_recept_detail(PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values('1','2013-09-17 00:00:00','2013004189','001','260014',210.00,0.00,0.00,'khs','khs','khs');
insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values ('1',17982382,'260014','2013000001',210.00,'2013-09-17 00:00:00',1,'2013-09-17 00:00:00',1,'2013004189','','','','',0.00,'001',0.00);

'insert into fnt_recept_detail(PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values(''1'',''2013-09-17 00:00:00'',''2013004189'',''001'',''260012'',200.00,0.00,0.00,''khs'',''khs'',''khs'')'
'insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values (''1'',17982381,''260012'',''2013000001'',200.00,''2013-09-17 00:00:00'',1,''2013-09-17 00:00:00'',1,''2013004189'','''','''','''','''',0.00,''001'',0.00)'
'insert into fnt_recept_detail(PB_CMP_CD, FN_DOC_DATE, FN_DOC_NO, FN_DOC_TYPE, FN_CD, FN_PAID_AMT, FN_DISC_AMT, FN_SERVCHR_AMT, PB_USER_CREATE, PB_USER_LAST, PB_USER_NOW)values(''1'',''2013-09-17 00:00:00'',''2013004189'',''001'',''260014'',210.00,0.00,0.00,''khs'',''khs'',''khs'')'
'insert into fnt_recept_detail_opd(pb_cmp_cd, ref_rec_no, fn_cd, op_hn, fn_pay, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, fn_doc_no, dr_cmp_cd, dr_cd, df_cd, dr_wrk_type, df_amt, fn_doc_type, fn_disc_amt) values (''1'',17982382,''260014'',''2013000001'',210.00,''2013-09-17 00:00:00'',1,''2013-09-17 00:00:00'',1,''2013004189'','''','''','''','''',0.00,''001'',0.00)'

select * from EMM_EMPLOYEE where em_name like '%ธิดา%'

select * from PBM_DEPART where pb_dep_cd='331'

select * from SCM_USER_DETAIL

select * from syscat.views where viewname='V_OBSOLETE1'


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
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=b.fn_pay_cd)
WHERE a.OP_CARD_STS<>'CANCEL' and a.PB_CMP_CD='2' and timestampdiff(256,char(current timestamp- TIMESTAMP(rtrim(ltrim(char(year(a.OP_OPD_CARD_DATE))))|| '-'||rtrim(ltrim(char(month(a.OP_OPD_CARD_DATE))))|| '-'||rtrim(ltrim(char(day(a.OP_OPD_CARD_DATE))))||' 00:00:00')))>5


select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2009015469' and op_vt_date='2014-01-03'

update OPT_ASSIGN set ad_sts='' where pb_cmp_cd='1' and op_hn='2009015469' and op_vt_date='2014-01-03'

select * from OPT_VISIT where pb_cmp_cd='1' and  op_hn='2009015469' and op_vt_date='2014-01-02' and op_vt_no=622


update OPT_VISIT set op_vt_sts='' where pb_cmp_cd='1' and op_hn='2009015469' and op_vt_date='2014-01-03'


select * from fin_op_search3 where pb_cmp_cd='1' and op_vt_date='2014-01-03 00:00:00' and op_hn_local = '2009008185' and  op_asgn_sts<>'CANCEL' order by op_vt_no, op_asgn_no

select * from syscat.views where viewname='FIN_OP_SEARCH3'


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
    
    
select * from ipt_visit where ip_cmp_cd='1' and  op_hn='2009015469' and op_vt_date='2014-01-02' and op_vt_no=622