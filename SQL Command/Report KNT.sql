select * from syscat.views where viewname='FNT_IP_VISIT2'  ฃ
 CREATE view fnt_ip_visit2
    (
        IP_CMP_CD,
        OP_HN_LOCAL,
        IP_AN,
        PTNAME,
        los,
        PB_DEP_DES,
        IP_ADM_TO_RM,
        IP_ADM_DATE,
        IP_ADM_TIME,
        FN_PAY_DES,
        PHAR,
        LAB,
        XRAY,
        OTHER,
        PHYSICAL,
        SERVICE,
        Total
    ) AS
SELECT
    b.IP_CMP_CD,
    d.OP_HN_LOCAL,
    b.IP_AN,
    c.PB_PFX_DES||' '||c.OP_NAME||'  '||c.OP_SNAME AS PTNAME,
    (
    CASE
        WHEN timestampdiff(16, char((current date)-b.IP_ADM_DATE))=0
        THEN 1
        ELSE timestampdiff(16, char((current date)-b.IP_ADM_DATE))
    END
    ) AS los,
    f.PB_DEP_DES,
    b.IP_ADM_TO_RM,
    b.IP_ADM_DATE,
    b.IP_ADM_TIME,
    PAY.FN_PAY_DES,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'PHAR') AS PHAR,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'LAB') AS LAB,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'XRAY') AS XRAY,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'OTHER') AS OTHER,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'PHYSICAL') AS PHYSICAL,
    fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'SERVICE') AS SERVICE,
    (fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'PHAR')+ fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'XRAY')+ fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'OTHER')+ fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'PHYSICAL')+ fn_spit_ipd(b.ip_cmp_cd, b.IP_AN, 'SERVICE')) AS Total
FROM IPT_VISIT b
LEFT JOIN
    OPM_PT c ON (c.OP_HN=b.OP_HN)
LEFT JOIN
    OPM_PT_LOCAL d ON (d.OP_HN=b.OP_HN
    AND d.pb_cmp_cd=b.ip_cmp_cd)
LEFT JOIN
    PBM_DEPART f ON (b.IP_CMP_CD=f.PB_DEP_CMP_CD
    AND b.IP_ADM_TO_DEP=f.PB_DEP_CD)
LEFT JOIN
    FNM_PAY PAY ON(pay.FN_PAY_CD=b.FN_PAY_CD)
WHERE --b.ip_cmp_cd='1' and     b.IP_DISCHR_STS_CD=''      AND b.IP_AN<>''


select * from OPM_TYPE

create view v_information_pt_name(companycode, hospitalnumber, hospitalnumberlocal, patientname)
as
select b.pb_cmp_cd as companycode, a.OP_HN as hospitalnumber, b.op_hn_local as hospitalnumberlocal,
(a.PB_PFX_DES||'  '||a.OP_NAME||'   '||a.op_sname) as patientname
from opm_pt a
left join opm_pt_local b on(a.OP_HN=b.op_hn)

ยกเลิกคนไข้ใน เนื่องจากคนไข้ยกเลิก admit.
AN: 2016005687
สุริยันต์ กันหาปล้อง
วันที่ 30-6-59

select * from opt_assign where pb_cmp_cd='1' and op_hn='2016052942' and op_vt_date='2016-06-30'

select * from FNT_op_keep

create function f_getdrbydocno (ipb_cmp_cd varchar(20), idoc_no varchar(20), idoc_type varchar(20))
returns varchar(20)
language sql
NO EXTERNAL ACTION
begin atomic
  declare r varchar(20) default '';
  set r = (select dr_cd from opt_assign a
    left join fnt_recept_head b on(b.pb_cmp_cd=a.pb_cmp_cd and a.op_hn=b.op_hn and a.op_vt_date=b.op_vt_date and a.OP_VT_NO=b.op_vt_no and a.OP_ASGN_DATE=a.op_asgn_date and a.OP_ASGN_NO=b.op_asgn_no)
   where a.pb_cmp_cd=ipb_cmp_cd and b.fn_doc_no=idoc_no and b.fn_doc_type=idoc_type);
  return r;
end

create function F_StrToDate1(iStrDate varchar(10))
returns date
LANGUAGE SQL
BEGIN ATOMIC
  declare lDate date default null;
  set lDate = date(iStrDate);
  return lDate;
end

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and fn_doc_no='2015046275' and fn_doc_type='003';

drop view v_getdetailbydocno;

create view v_getdetailbydocnowoor(pb_cmp_cd, fn_doc_no, fn_doc_type, pb_modu_cd, fn_pay)
as
select pb_cmp_cd, fn_doc_no, fn_doc_type, (select pb_modu_cd from FNT_op_keep where recno=ref_rec_no and pb_req_type<>'PAYOR'), fn_pay from FNT_RECEPT_DETAIL_OPD --where pb_cmp_cd='1' and fn_doc_no='2015046302' and fn_doc_type='003';

create view v_getdetailbydocnowor(pb_cmp_cd, fn_doc_no, fn_doc_type, pb_modu_cd, fn_pay)
as
select pb_cmp_cd, fn_doc_no, fn_doc_type, (select pb_modu_cd from FNT_op_keep where recno=ref_rec_no and pb_req_type='PAYOR'), fn_pay from FNT_RECEPT_DETAIL_OPD --where pb_cmp_cd='1' and fn_doc_no='2015046302' and fn_doc_type='003';


drop function f_listModualWOOR;

CREATE function f_listModualWOOR
    (
        ipb_cmp_cd varchar(20),
        idoc_date date,
        idoc_type varchar(20),
        ipay_cd varchar(20),
        imodu_cd varchar(20)
    )
    RETURNS TABLE
    (
        pb_cmp_cd VARCHAR(20),
        fn_doc_no varchar(20),
        fn_doc_type varchar(20),
        pb_modu_cd varchar(20),
        pay double,
        dr_cd varchar(20),
        count int
    )
    LANGUAGE SQL NO EXTERNAL ACTION NOT DETERMINISTIC BEGIN ATOMIC return
    (
    SELECT
        pb_cmp_cd,
        fn_doc_no,
        fn_doc_type,
        pb_modu_cd,
        sum(fn_pay) AS pay,
        f_getdrbydocno(pb_cmp_cd, fn_doc_no, fn_doc_type) AS dr_cd,
        1 AS count
    FROM v_getdetailbydocnowoor
    WHERE pb_cmp_cd=ipb_cmp_cd
        AND fn_doc_no in
        (
        SELECT
            fn_doc_no
        FROM FNT_RECEPT_HEAD a
        LEFT JOIN
            FNM_PAY b ON(a.fn_pay_cd=b.fn_pay_cd)
        WHERE a.pb_cmp_cd=ipb_cmp_cd
            AND a.fn_doc_date=idoc_date
            AND b.fn_pay_cd2 in (ipay_cd)
            AND a.fn_pay_sts=''
            AND a.IP_AN=''
        )
        AND fn_doc_type=idoc_type
        AND pb_modu_cd=imodu_cd
    GROUP BY pb_cmp_cd,
        fn_doc_no,
        fn_doc_type,
        pb_modu_cd
    );
end

CREATE function f_listModualWOR
    (
        ipb_cmp_cd varchar(20),
        idoc_date date,
        idoc_type varchar(20),
        ipay_cd varchar(20),
        imodu_cd varchar(20)
    )
    RETURNS TABLE
    (
        pb_cmp_cd VARCHAR(20),
        fn_doc_no varchar(20),
        fn_doc_type varchar(20),
        pb_modu_cd varchar(20),
        pay double,
        dr_cd varchar(20),
        count int
    )
    LANGUAGE SQL NO EXTERNAL ACTION NOT DETERMINISTIC BEGIN ATOMIC return
    (
    SELECT
        pb_cmp_cd,
        fn_doc_no,
        fn_doc_type,
        pb_modu_cd,
        sum(fn_pay) AS pay,
        f_getdrbydocno(pb_cmp_cd, fn_doc_no, fn_doc_type) AS dr_cd,
        1 AS count
    FROM v_getdetailbydocnowor
    WHERE pb_cmp_cd=ipb_cmp_cd
        AND fn_doc_no in
        (
        SELECT
            fn_doc_no
        FROM FNT_RECEPT_HEAD a
        LEFT JOIN
            FNM_PAY b ON(a.fn_pay_cd=b.fn_pay_cd)
        WHERE a.pb_cmp_cd=ipb_cmp_cd
            AND a.fn_doc_date=idoc_date
            AND b.fn_pay_cd2 in (ipay_cd)
            AND a.fn_pay_sts=''
            AND a.IP_AN=''
        )
        AND fn_doc_type=idoc_type
        AND pb_modu_cd=imodu_cd
    GROUP BY pb_cmp_cd,
        fn_doc_no,
        fn_doc_type,
        pb_modu_cd
    );
end


select * from FNT_RECEPT_HEAD

drop function f_sum_listModual;



create function f_sum_listModwoor(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20), imodu_cd varchar(20))
RETURNS TABLE (DR_CD varchar(20), pay double, count int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
   return (select a.DR_CD, sum(a.PAY) as pay, sum(a.count) as count from table(f_listModualWOOR(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd, imodu_cd)) a  group by a.DR_CD);
end


create function f_sum_listModwor(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20), imodu_cd varchar(20))
RETURNS TABLE (DR_CD varchar(20), pay double, count int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
   return (select a.DR_CD, sum(a.PAY) as pay, sum(a.count) as count from table(f_listModualWOR(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd, imodu_cd)) a  group by a.DR_CD);
end


drop function f_s_sum_listModul;

create function f_s_sum_listModul(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), drug_pay double, drug_count double, lab_pay double, lab_count double,
  xray_pay double, xray_count double, service_pay double, service_count double, or_pay double, or_count double)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select
(case when a.dr_cd is null
          then case when b.dr_cd is null
               then case when c.dr_cd is null
                    then case when d.dr_cd is null
                         then case when e.dr_cd is null then '' else e.dr_cd end
                    else d.dr_cd end
               else c.dr_cd end
          else b.dr_cd end
     else a.dr_cd end) as DR_CD,
--a.DR_CD, b.DR_CD, c.DR_CD, d.DR_CD, e.DR_CD, F_DRDES('1', a.DR_CD),
sum(a.pay) as DRUG_PAY, sum(a.count) as Drug_COUNT, -- (a.pay/a.count) as DRUG_AVG,
sum(b.pay) as LAB_PAY, sum(b.count) as LAB_COUNT, --(b.pay/b.count) as LAB_AVG,
sum(c.pay) as XRAY_PAY, sum(c.count) as XRAY_COUNT, --(c.pay/c.count) as XRAY_AVG,
sum(d.pay) as SERVICE_PAY, sum(d.count) as SERVICE_COUNT, --(d.pay/d.count) as SERVICE_AVG,
sum(e.pay) as OR_PAY, sum(e.count) as OR_COUNT--, (e.pay/e.count) as OR_AVG
from table(f_sum_listModwoor(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd, 'PHAR')) a
full outer join table(f_sum_listModwoor(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd, 'LAB')) b on (a.dr_cd=b.dr_cd)
full outer join table(f_sum_listModwoor(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd, 'XRAY')) c on (a.dr_cd=c.dr_cd)
full outer join table(f_sum_listModwoor(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd, 'OTHER')) d on (a.dr_cd=d.dr_cd)
full outer join table(f_sum_listModwor(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd, 'PHAR')) e on (a.dr_cd=e.dr_cd));-- group by a.dr_cd, b.dr_cd, c.dr_cd, d.dr_cd, e.dr_cd);
end


select * from FNT_RECEPT_DETAIL where pb_cmp_cd='1' and fn_doc_no='2016000001' and fn_doc_type='003';

select * from table(f_s_sum_listModul('1', date('2016-07-10'), '003', 'S')) e



select * from table(f_sum_listModwor('1', date('2016-07-10'), '003', 'S', 'PHAR')) e

select * from table(f_sum_listModwoor('1', date('2016-07-10'), '003', 'S', 'PHAR')) a

select * from table(f_sum_listModwoor('1', date('2016-07-10'), '003', 'S', 'LAB')) b

select * from table(f_sum_listModwoor('1', date('2016-07-10'), '003', 'S', 'XRAY')) c

select * from table(f_sum_listModwoor('1', date('2016-07-10'), '003', 'S', 'OTHER')) d


select * from EMM_EMPLOYEE where em_name like '%วรยศ%'


select * from OPT_ASSIGN where pb_cmp_cd='1' and op_vt_date='2016-07-10' and dr_cd='342547';

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date='2016-07-10' and pb_dep_cd='337';

select

select * from fnt_op_keep where pb_cmp_cd='1' and op_vt_date='2015-03-05'

PHYSICAL

select a.DR_CD, F_DRDES('1', a.DR_CD) as DR_DES, sum(a.PAY) as pay, sum(a.count) as count from table(f_listModual('1', date('2015-03-15'), '003', 'S', 'LAB')) a group by DR_CD;



select F_StrToDate1('2015-01-01') from opm_pt where op_hn='2016000001'

select * from sysibm

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and fn_doc_no='2015046422' and fn_doc_type='003';

select * from FNT_op_keep where recno=27725865

select sum() from FNT_op_keep where recno in (select ref_rec_no from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and fn_doc_no='2015046302' and fn_doc_type='003') and pb_modu_cd='PHAR';


select * from opt_assign

select * from FNM_PAY

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date='2015-03-15'

select* from fnt_

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and fn_doc_type='003' and
fn_doc_no in
(select fn_doc_no from FNT_RECEPT_HEAD a left join FNM_PAY b on(a.fn_pay_cd=b.fn_pay_cd)
where a.pb_cmp_cd='1' and a.fn_doc_date='2015-01-01' and b.fn_pay_cd2 in ('S') --, 'U')
and a.fn_pay_sts='' and a.IP_AN='')


select a.FN_DOC_NO from FNT_RECEPT_HEAD a left join FNM_PAY b on(a.fn_pay_cd=b.fn_pay_cd)
where a.pb_cmp_cd='1' and a.fn_doc_date='2015-03-15' and b.fn_pay_cd2 in ('S') --, 'U')
and a.fn_pay_sts='' and a.IP_AN=''


select a.fn_cd, a.fn_paid_amt from FNT_RECEPT_HEAD a left join FNM_PAY b on(a.fn_pay_cd=b.fn_pay_cd)
where a.pb_cmp_cd='1' and a.fn_doc_date='2015-01-01' and b.fn_pay_cd2 in ('S') --, 'U')
and a.fn_pay_sts='' and a.IP_AN=''


select * from FNT_RECEPT_DETAIL where pb_cmp_cd='1' and fn_doc_no='2016000001' and fn_doc_type='003';

select * from FNM_CODE

create function f_or(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20), imodu_cd varchar(20))



drop view v_or;

create view v_or(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE,dr_cd, amt, count, fn_pay_cd)
as
select a.pb_cmp_cd, a.fn_doc_date, a.FN_DOC_TYPE,
f_getdrbydocno(a.pb_cmp_cd, a.fn_doc_no, a.FN_DOC_TYPE) as dr_cd, b.fn_paid_amt as amt, 1 as count, d.fn_pay_cd2
from FNT_RECEPT_HEAD a
left join FNT_RECEPT_DETAIL b on(a.PB_CMP_CD=b.PB_CMP_CD and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_TYPE=b.fn_doc_type)
left join opt_assign e on(a.PB_CMP_CD=e.PB_CMP_CD and a.OP_VT_DATE=e.OP_VT_DATE and a.OP_VT_NO=e.OP_VT_NO and a.OP_ASGN_DATE=e.OP_ASGN_DATE and a.OP_ASGN_NO=e.OP_ASGN_NO)
left join FNM_CODE c on(c.fn_cd=b.fn_cd)
left join FNM_PAY d on(a.FN_PAY_CD=d.fn_pay_cd)
where --a.pb_cmp_cd='1' and a.fn_doc_date='2016-05-01' and
c.fn_expgrp3_cd='00011' and a.IP_AN='' and a.fn_pay_sts='' and b.fn_paid_amt>0 --and d.fn_pay_cd2='S'

drop function f_sum_or;

create function f_sum_or(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table (dr_cd varchar(20), NetAmount double, Counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (select dr_cd, sum(amt) as NetAmount, sum(count) as counts from v_or
    where pb_cmp_cd=ipb_cmp_cd and fn_doc_date=idoc_date and FN_DOC_TYPE=idoc_type and fn_pay_cd=ipay_cd group by dr_cd);
end

drop view v_drug;

create view v_drug(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE,dr_cd, amt, count, fn_pay_cd)
as
select a.pb_cmp_cd, a.fn_doc_date, a.FN_DOC_TYPE,
f_getdrbydocno(a.pb_cmp_cd, a.fn_doc_no, a.FN_DOC_TYPE) as dr_cd, b.fn_paid_amt as amt, 1 as count, d.fn_pay_cd2
from FNT_RECEPT_HEAD a
left join FNT_RECEPT_DETAIL b on(a.PB_CMP_CD=b.PB_CMP_CD and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_TYPE=b.fn_doc_type)
left join opt_assign e on(a.PB_CMP_CD=e.PB_CMP_CD and a.OP_VT_DATE=e.OP_VT_DATE and a.OP_VT_NO=e.OP_VT_NO and a.OP_ASGN_DATE=e.OP_ASGN_DATE and a.OP_ASGN_NO=e.OP_ASGN_NO)
left join FNM_CODE c on(c.fn_cd=b.fn_cd)
left join FNM_PAY d on(a.FN_PAY_CD=d.fn_pay_cd)
where --a.pb_cmp_cd='1' and a.fn_doc_date='2016-05-01' and
c.fn_expgrp3_cd in ('00002', '00003', '00004', '00005') and a.IP_AN='' and a.fn_pay_sts='' and b.fn_paid_amt>0 --and d.fn_pay_cd2='S'

drop function f_sum_drug;

create function f_sum_drug(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table (dr_cd varchar(20), NetAmount double, Counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (select dr_cd, sum(amt) as NetAmount, sum(count) as counts from v_drug
    where pb_cmp_cd=ipb_cmp_cd and fn_doc_date=idoc_date and FN_DOC_TYPE=idoc_type and fn_pay_cd=ipay_cd group by dr_cd);
end

drop view v_lab;

create view v_lab(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE,dr_cd, amt, count, fn_pay_cd)
as
select a.pb_cmp_cd, a.fn_doc_date, a.FN_DOC_TYPE,
f_getdrbydocno(a.pb_cmp_cd, a.fn_doc_no, a.FN_DOC_TYPE) as dr_cd, b.fn_paid_amt as amt, 1 as count, d.fn_pay_cd2
from FNT_RECEPT_HEAD a
left join FNT_RECEPT_DETAIL b on(a.PB_CMP_CD=b.PB_CMP_CD and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_TYPE=b.fn_doc_type)
left join opt_assign e on(a.PB_CMP_CD=e.PB_CMP_CD and a.OP_VT_DATE=e.OP_VT_DATE and a.OP_VT_NO=e.OP_VT_NO and a.OP_ASGN_DATE=e.OP_ASGN_DATE and a.OP_ASGN_NO=e.OP_ASGN_NO)
left join FNM_CODE c on(c.fn_cd=b.fn_cd)
left join FNM_PAY d on(a.FN_PAY_CD=d.fn_pay_cd)
where --a.pb_cmp_cd='1' and a.fn_doc_date='2016-05-01' and
c.fn_expgrp3_cd='00007' and a.IP_AN='' and a.fn_pay_sts='' and b.fn_paid_amt>0 --and d.fn_pay_cd2='S'

drop function f_sum_lab;

create function f_sum_lab(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table (dr_cd varchar(20), NetAmount double, Counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (select dr_cd, sum(amt) as NetAmount, sum(count) as counts from v_lab
    where pb_cmp_cd=ipb_cmp_cd and fn_doc_date=idoc_date and FN_DOC_TYPE=idoc_type and fn_pay_cd=ipay_cd group by dr_cd);
end

drop view v_xray;

create view v_xray(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE,dr_cd, amt, count, fn_pay_cd)
as
select a.pb_cmp_cd, a.fn_doc_date, a.FN_DOC_TYPE,
f_getdrbydocno(a.pb_cmp_cd, a.fn_doc_no, a.FN_DOC_TYPE) as dr_cd, b.fn_paid_amt as amt, 1 as count, d.fn_pay_cd2
from FNT_RECEPT_HEAD a
left join FNT_RECEPT_DETAIL b on(a.PB_CMP_CD=b.PB_CMP_CD and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_TYPE=b.fn_doc_type)
left join opt_assign e on(a.PB_CMP_CD=e.PB_CMP_CD and a.OP_VT_DATE=e.OP_VT_DATE and a.OP_VT_NO=e.OP_VT_NO and a.OP_ASGN_DATE=e.OP_ASGN_DATE and a.OP_ASGN_NO=e.OP_ASGN_NO)
left join FNM_CODE c on(c.fn_cd=b.fn_cd)
left join FNM_PAY d on(a.FN_PAY_CD=d.fn_pay_cd)
where --a.pb_cmp_cd='1' and a.fn_doc_date='2016-05-01' and
c.fn_expgrp3_cd in ('00008', '00009') and a.IP_AN='' and a.fn_pay_sts='' and b.fn_paid_amt>0 --and d.fn_pay_cd2='S'

drop function f_sum_xray;

create function f_sum_xray(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table (dr_cd varchar(20), NetAmount double, Counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (select dr_cd, sum(amt) as NetAmount, sum(count) as counts from v_xray
    where pb_cmp_cd=ipb_cmp_cd and fn_doc_date=idoc_date and FN_DOC_TYPE=idoc_type and fn_pay_cd=ipay_cd group by dr_cd);
end

drop view v_service;

create view v_service(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE,dr_cd, amt, count, fn_pay_cd)
as
select a.pb_cmp_cd, a.fn_doc_date, a.FN_DOC_TYPE,
f_getdrbydocno(a.pb_cmp_cd, a.fn_doc_no, a.FN_DOC_TYPE) as dr_cd, b.fn_paid_amt as amt, 1 as count, d.fn_pay_cd2
from FNT_RECEPT_HEAD a
left join FNT_RECEPT_DETAIL b on(a.PB_CMP_CD=b.PB_CMP_CD and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_TYPE=b.fn_doc_type)
left join opt_assign e on(a.PB_CMP_CD=e.PB_CMP_CD and a.OP_VT_DATE=e.OP_VT_DATE and a.OP_VT_NO=e.OP_VT_NO and a.OP_ASGN_DATE=e.OP_ASGN_DATE and a.OP_ASGN_NO=e.OP_ASGN_NO)
left join FNM_CODE c on(c.fn_cd=b.fn_cd)
left join FNM_PAY d on(a.FN_PAY_CD=d.fn_pay_cd)
where --a.pb_cmp_cd='1' and a.fn_doc_date='2016-05-01' and
c.fn_expgrp3_cd in ('00001', '00006', '00010', '00012', '00013', '00014', '00015', '00016', '00017', '00018') and a.IP_AN='' and a.fn_pay_sts='' and b.fn_paid_amt>0 --and d.fn_pay_cd2='S'


drop function f_sum_service;

create function f_sum_service(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table (dr_cd varchar(20), NetAmount double, Counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (select dr_cd, sum(amt) as NetAmount, sum(count) as counts from v_service
    where pb_cmp_cd=ipb_cmp_cd and fn_doc_date=idoc_date and FN_DOC_TYPE=idoc_type and fn_pay_cd=ipay_cd group by dr_cd);
end


--drop function f_s_sum_listModul1;

--create function f_s_sum_listModul1(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
--returns table(dr_cd varchar(20), drug_pay double, drug_count double, lab_pay double, lab_count double,
--  xray_pay double, xray_count double, service_pay double, service_count double, or_pay double, or_count double)
--LANGUAGE SQL
--NO EXTERNAL ACTION
--NOT DETERMINISTIC
--BEGIN ATOMIC
-- return (select
--        (case when a.dr_cd is null
--          then case when b.dr_cd is null
--               then case when c.dr_cd is null
--                    then case when d.dr_cd is null
--                         then case when e.dr_cd is null then '' else e.dr_cd end
--                    else d.dr_cd end
--               else c.dr_cd end
--          else b.dr_cd end
--     else a.dr_cd end) as DR_CD,
--a.DR_CD, b.DR_CD, c.DR_CD, d.DR_CD, e.DR_CD, F_DRDES('1', a.DR_CD),
--sum(a.NetAmount) as DRUG_PAY, sum(a.counts) as Drug_COUNT, -- (a.pay/a.count) as DRUG_AVG,
--sum(b.NetAmount) as LAB_PAY, sum(b.counts) as LAB_COUNT, --(b.pay/b.count) as LAB_AVG,
--sum(c.NetAmount) as XRAY_PAY, sum(c.counts) as XRAY_COUNT, --(c.pay/c.count) as XRAY_AVG,
--sum(d.NetAmount) as SERVICE_PAY, sum(d.counts) as SERVICE_COUNT, --(d.pay/d.count) as SERVICE_AVG,
--sum(e.NetAmount) as OR_PAY, sum(e.counts) as OR_COUNT--, (e.pay/e.count) as OR_AVG
--from table(f_sum_drug(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a
--full outer join table(f_sum_lab(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) b on (a.dr_cd=b.dr_cd)
--full outer join table(f_sum_xray(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) c on (a.dr_cd=c.dr_cd)
--full outer join table(f_sum_service(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) d on (a.dr_cd=d.dr_cd)
--full outer join table(f_sum_or(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) e on (a.dr_cd=e.dr_cd) group by a.dr_cd, b.dr_cd, c.dr_cd, d.dr_cd, e.dr_cd);
--end

drop function f_s_sum_listModul2;

create function f_s_sum_listModul2(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), drug_pay double, drug_count double, lab_pay double, lab_count double,
  xray_pay double, xray_count double, service_pay double, service_count double, or_pay double, or_count double)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select
        (case when a.dr_cd is null
          then case when b.dr_cd is null
               then case when c.dr_cd is null
                    then case when d.dr_cd is null
                         then case when e.dr_cd is null then '' else e.dr_cd end
                    else d.dr_cd end
               else c.dr_cd end
          else b.dr_cd end
     else a.dr_cd end) as DR_CD,
--a.DR_CD, b.DR_CD, c.DR_CD, d.DR_CD, e.DR_CD, F_DRDES('1', a.DR_CD),
a.NetAmount as DRUG_PAY, a.counts as Drug_COUNT, -- (a.pay/a.count) as DRUG_AVG,
b.NetAmount as LAB_PAY, b.counts as LAB_COUNT, --(b.pay/b.count) as LAB_AVG,
c.NetAmount as XRAY_PAY, c.counts as XRAY_COUNT, --(c.pay/c.count) as XRAY_AVG,
d.NetAmount as SERVICE_PAY, d.counts as SERVICE_COUNT, --(d.pay/d.count) as SERVICE_AVG,
e.NetAmount as OR_PAY, e.counts as OR_COUNT--, (e.pay/e.count) as OR_AVG
from table(f_sum_drug(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a
full outer join table(f_sum_lab(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) b on (a.dr_cd=b.dr_cd)
full outer join table(f_sum_xray(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) c on (a.dr_cd=c.dr_cd)
full outer join table(f_sum_service(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) d on (a.dr_cd=d.dr_cd)
full outer join table(f_sum_or(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) e on (a.dr_cd=e.dr_cd)); --group by a.dr_cd, b.dr_cd, c.dr_cd, d.dr_cd, e.dr_cd);
end


drop function f_s_sum_listModul3;

create function f_s_sum_listModul3(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), drug_pay double, drug_count double, lab_pay double, lab_count double,
  xray_pay double, xray_count double, service_pay double, service_count double, or_pay double, or_count double)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select a.dr_cd, sum(a.DRUG_PAY) as DRUG_PAY, sum(a.Drug_COUNT) as Drug_COUNT, sum(a.LAB_PAY) as LAB_PAY, sum(a.LAB_COUNT) as LAB_COUNT,
sum(a.XRAY_PAY) as XRAY_PAY, sum(a.XRAY_COUNT) as XRAY_COUNT, sum(a.SERVICE_PAY) as SERVICE_PAY, sum(a.SERVICE_COUNT) as SERVICE_COUNT,
sum(a.OR_PAY) as OR_PAY, sum(a.OR_COUNT) as OR_COUNT
from table(f_s_sum_listModul2(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a group by a.dr_cd);
end

drop function f_s_sum_listModul4;

create function f_s_sum_listModul4(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), dr_sess varchar(255), dr_des varchar(255),drug_pay double, drug_count double, lab_pay double, lab_count double,
  xray_pay double, xray_count double, service_pay double, service_count double, or_pay double, or_count double)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select a.dr_cd, F_DRSession(ipb_cmp_cd, a.dr_cd) as dr_sess, f_drdes1(ipb_cmp_cd, a.dr_cd) as dr_des,
 sum(a.DRUG_PAY) as DRUG_PAY, sum(a.Drug_COUNT) as Drug_COUNT, sum(a.LAB_PAY) as LAB_PAY, sum(a.LAB_COUNT) as LAB_COUNT,
sum(a.XRAY_PAY) as XRAY_PAY, sum(a.XRAY_COUNT) as XRAY_COUNT, sum(a.SERVICE_PAY) as SERVICE_PAY, sum(a.SERVICE_COUNT) as SERVICE_COUNT,
sum(a.OR_PAY) as OR_PAY, sum(a.OR_COUNT) as OR_COUNT
from table(f_s_sum_listModul2(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a group by a.dr_cd);
end

drop function f_s_sum_listModul5;

create function f_s_sum_listModul5(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), dr_sess varchar(255), dr_des varchar(255),
  drug_pay double, drug_count double, drug_avg double,
  lab_pay double, lab_count double, lab_avg double,
  or_pay double, or_count double, or_avg double,
  service_pay double, service_count double, service_avg double,
  xray_pay double, xray_count double, xray_avg double,
  total double, counts int, avg double)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select a.dr_cd, a.dr_sess, a.dr_des,
        a.drug_pay, a.drug_count, a.drug_pay/a.drug_count as drug_avg,
        a.lab_pay, a.lab_count, a.lab_pay/a.lab_count as lab_avg,
        a.or_pay, a.or_count, a.or_pay/a.or_count as or_avg,
        a.service_pay, a.service_count, a.service_pay/a.service_count as service_avg,
        a.xray_pay, a.xray_count, a.xray_pay/a.xray_count as xray_avg,
        (coalesce(a.drug_pay, 0)+coalesce(a.lab_pay, 0)+coalesce(a.or_pay, 0)+coalesce(a.service_pay, 0)+coalesce(a.xray_pay, 0)) as total,
        (coalesce(a.drug_count, 0)+coalesce(a.lab_count, 0)+coalesce(a.or_count, 0)+coalesce(a.service_count, 0)+coalesce(a.xray_count, 0)) as counts,
        (coalesce(a.drug_pay, 0)+coalesce(a.lab_pay, 0)+coalesce(a.or_pay, 0)+coalesce(a.service_pay, 0)+coalesce(a.xray_pay, 0))/
        (coalesce(a.drug_count, 0)+coalesce(a.lab_count, 0)+coalesce(a.or_count, 0)+coalesce(a.service_count, 0)+coalesce(a.xray_count, 0)) as AVG
        from table(f_s_sum_listModul4(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a );
end


select * from table(f_s_sum_listModul5('1', f_Dateminusone(1), '003', 'S')) a

select * from table(f_s_sum_listModul5('1', f_Dateminusone(1), '003', 'U')) a

create function f_Dateminusone(iday int)
returns Date
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (current date - iday day);
end

select current date - 1 day from opm_pt where op_hn='2015000001'

drop function f_complete_listModul;

create function f_complete_listModul(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), drug_pay double, drug_count double, lab_pay double, lab_count double,
  xray_pay double, xray_count double, service_pay double, service_count double, or_pay double, or_count double)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC



select a.dr_cd, dr_sess, dr_des,
a.drug_pay, a.drug_count, a.drug_pay/a.drug_count as drug_avg,
a.lab_pay, a.lab_count, a.lab_pay/a.lab_count as lab_avg,
a.or_pay, a.or_count, a.or_pay/a.or_count as or_avg,
a.service_pay, a.service_count, a.service_pay/a.service_count as service_avg,
a.xray_pay, a.xray_count, a.xray_pay/a.xray_count as xray_avg,
(a.drug_pay+a.lab_pay+a.or_pay+a.service_pay+a.xray_pay) as total,
(a.drug_count+a.lab_count+a.or_count+a.service_count+a.xray_count) as counts,
(a.drug_pay+a.lab_pay+a.or_pay+a.service_pay+a.xray_pay)/(a.drug_count+a.lab_count+a.or_count+a.service_count+a.xray_count) as AVG
from table(f_s_sum_listModul4('1', f_Dateminusone(1), '003', 'S')) a order by dr_sess

select a.dr_cd, F_DRSession('1', , a.dr_cd) as dr_sess, f_drdes('1', a.dr_cd) as dr_des,
a.drug_pay, a.drug_count, a.drug_pay/a.drug_count as drug_avg,
a.lab_pay, a.lab_count, a.lab_pay/a.lab_count as lab_avg,
a.or_pay, a.or_count, a.or_pay/a.or_count as or_avg,
a.service_pay, a.service_count, a.service_pay/a.service_count as service_avg,
a.xray_pay, a.xray_count, a.xray_pay/a.xray_count as xray_avg
from table(f_s_sum_listModul3('1', date('2016-05-01'), '003', 'U')) a

select * from EMM_EMPLOYEE where em_type='D'

select * from PBM_SECTION

create function F_DRDES1(aDR_CMP_CD varchar(20), adr_cd varchar(20))
returns varchar(255)
begin atomic
  return (select em_name||'   '||em_sname from EMM_EMPLOYEE where em_cmp_cd=aDR_CMP_CD and em_cd=adr_cd);
end

drop function F_DRSession;

create function F_DRSession(aDR_CMP_CD varchar(20), adr_cd varchar(20))
returns varchar(255)
begin atomic
  return (select PB_SEC_DES from EMM_EMPLOYEE a
    left join PBM_SECTION b on(a.PB_SEC_CD=b.pb_sec_cd and b.pb_sec_cmp_cd=a.em_cmp_cd)
     where a.em_cmp_cd=aDR_CMP_CD and a.em_cd=adr_cd);
end



select * from syscat.functions where funcname='F_DRDES'

select
(case when a.dr_cd is null
          then case when b.dr_cd is null
               then case when c.dr_cd is null
                    then case when d.dr_cd is null
                         then case when e.dr_cd is null then '' else e.dr_cd end
                    else d.dr_cd end
               else c.dr_cd end
          else b.dr_cd end
     else a.dr_cd end) as DR_CD,
sum(a.NetAmount) as DRUG_PAY, sum(a.counts) as Drug_COUNT, -- (a.pay/a.count) as DRUG_AVG,
sum(b.NetAmount) as LAB_PAY, sum(b.counts) as LAB_COUNT, --(b.pay/b.count) as LAB_AVG,
sum(c.NetAmount) as XRAY_PAY, sum(c.counts) as XRAY_COUNT, --(c.pay/c.count) as XRAY_AVG,
sum(d.NetAmount) as SERVICE_PAY, sum(d.counts) as SERVICE_COUNT, --(d.pay/d.count) as SERVICE_AVG,
sum(e.NetAmount) as OR_PAY, sum(e.counts) as OR_COUNT--, (e.pay/e.count) as OR_AVG
from table(f_sum_drug(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a
full outer join table(f_sum_lab(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) b on (a.dr_cd=b.dr_cd)
full outer join table(f_sum_xray(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) c on (a.dr_cd=c.dr_cd)
full outer join table(f_sum_service(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) d on (a.dr_cd=d.dr_cd)
full outer join table(f_sum_or(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) e on (a.dr_cd=e.dr_cd)



select (case when a.dr_cd is null
          then case when b.dr_cd is null
               then case when c.dr_cd is null
                    then case when d.dr_cd is null
                         then case when e.dr_cd is null then '' else e.dr_cd end
                    else d.dr_cd end
               else c.dr_cd end
          else b.dr_cd end
     else a.dr_cd end) as DR_CD, sum(a.NetAmount) as DRUG_PAY, sum(a.counts) as Drug_COUNT, -- (a.pay/a.count) as DRUG_AVG,
sum(b.NetAmount) as LAB_PAY, sum(b.counts) as LAB_COUNT, --(b.pay/b.count) as LAB_AVG,
sum(c.NetAmount) as XRAY_PAY, sum(c.counts) as XRAY_COUNT, --(c.pay/c.count) as XRAY_AVG,
sum(d.NetAmount) as SERVICE_PAY, sum(d.counts) as SERVICE_COUNT, --(d.pay/d.count) as SERVICE_AVG,
sum(e.NetAmount) as OR_PAY, sum(e.counts) as OR_COUNT--, (e.pay/e.count) as OR_AVG
from table(f_sum_drug('1', date('2016-05-01'), '003', 'S')) a
left join table(f_sum_lab('1', date('2016-05-01'), '003', 'S')) b on(a.dr_cd=b.dr_cd)
left join table(f_sum_xray('1', date('2016-05-01'), '003', 'S')) c on(a.dr_cd=c.dr_cd)
left join table(f_sum_service('1', date('2016-05-01'), '003', 'S')) d on(a.dr_cd=d.dr_cd)
left join table(f_sum_or('1', date('2016-05-01'), '003', 'S')) e on(a.dr_cd=e.dr_cd) group by a.dr_cd, b.dr_cd, c.dr_cd, d.dr_cd, e.dr_cd

select * from table(f_sum_drug('1', date('2016-05-01'), '003', 'S')) a;

select * from table(f_sum_lab('1', date('2016-05-01'), '003', 'S')) a;

select * from table(f_sum_xray('1', date('2016-05-01'), '003', 'S')) a;

select * from table(f_sum_service('1', date('2016-05-01'), '003', 'S')) a;

select * from table(f_sum_or('1', date('2016-05-01'), '003', 'S')) a;

select fn_expgrp3_cd from FNM_CODE

group by a.pb_cmp_cd, a.fn_doc_no, a.FN_DOC_TYPE


select * from FNT_RECEPT_HEAD

select * from FNM_PAY

select * from EMM_EMPLOYEE where em_type='D' and em_name='ขนิษฐา'

------------  Report function---------------

--drop view v_lab1;

--create view v_lab1(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN,
--                  dr_cd, amt, fn_pay_cd2)
--as
--select a.pb_cmp_cd, a.fn_doc_date, a.FN_DOC_TYPE, a.op_vt_date, a.op_vt_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.OP_HN,
--f_getdrbydocno(a.pb_cmp_cd, a.fn_doc_no, a.FN_DOC_TYPE) as dr_cd, sum(b.fn_paid_amt) as amt, d.fn_pay_cd2
--from FNT_RECEPT_HEAD a
--left join FNT_RECEPT_DETAIL b on(a.PB_CMP_CD=b.PB_CMP_CD and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_TYPE=b.fn_doc_type)
--left join opt_assign e on(a.PB_CMP_CD=e.PB_CMP_CD and a.OP_VT_DATE=e.OP_VT_DATE and a.OP_VT_NO=e.OP_VT_NO and a.OP_ASGN_DATE=e.OP_ASGN_DATE and a.OP_ASGN_NO=e.OP_ASGN_NO)
--left join FNM_CODE c on(c.fn_cd=b.fn_cd)
--left join FNM_PAY d on(a.FN_PAY_CD=d.fn_pay_cd)
--where-- a.pb_cmp_cd='1' and a.fn_doc_date='2016-07-14' and
--c.fn_expgrp3_cd='00007' and a.IP_AN='' and a.fn_pay_sts='' and b.fn_paid_amt>0 --and d.fn_pay_cd2='U' --and dr_cd='342778'
--group by a.pb_cmp_cd, a.fn_doc_date, a.FN_DOC_TYPE, a.op_vt_date, a.op_vt_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.OP_HN, a.fn_doc_no, d.fn_pay_cd2
--order by a.op_asgn_no, a.OP_ASGN_DATE
-- --and d.fn_pay_cd2='S'

drop view v_general_depart;
 
create view v_general_depart(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, fn_expgrp3_cd,
                  dr_cd, amt, fn_pay_cd2)
as
select a.pb_cmp_cd, a.fn_doc_date, a.FN_DOC_TYPE, a.op_vt_date, a.op_vt_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.OP_HN, c.fn_expgrp3_cd,
f_getdrbydocno(a.pb_cmp_cd, a.fn_doc_no, a.FN_DOC_TYPE) as dr_cd, sum(b.fn_paid_amt) as amt, d.fn_pay_cd2
from FNT_RECEPT_HEAD a
left join FNT_RECEPT_DETAIL b on(a.PB_CMP_CD=b.PB_CMP_CD and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_TYPE=b.fn_doc_type)
left join opt_assign e on(a.PB_CMP_CD=e.PB_CMP_CD and a.OP_VT_DATE=e.OP_VT_DATE and a.OP_VT_NO=e.OP_VT_NO and a.OP_ASGN_DATE=e.OP_ASGN_DATE and a.OP_ASGN_NO=e.OP_ASGN_NO)
left join FNM_CODE c on(c.fn_cd=b.fn_cd)
left join FNM_PAY d on(a.FN_PAY_CD=d.fn_pay_cd)
where-- a.pb_cmp_cd='1' and a.fn_doc_date='2016-07-14' and c.fn_expgrp3_cd='00007' and
a.IP_AN='' and a.fn_pay_sts='' and b.fn_paid_amt>0 --and d.fn_pay_cd2='U' --and dr_cd='342778'
group by a.pb_cmp_cd, a.fn_doc_date, a.FN_DOC_TYPE, a.op_vt_date, a.op_vt_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.OP_HN, c.fn_expgrp3_cd, a.fn_doc_no, d.fn_pay_cd2
 
drop view v_total;
 
create view v_total(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, amt, count, fn_pay_cd)
as
select pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, sum(amt), 1 as count, fn_pay_cd2
from v_general_depart where
fn_expgrp3_cd in ('00001', '00002', '00003', '00004', '00005', '00006', '00007', '00008', '00009', '00010', '00011','00012', '00013', '00014', '00015', '00016', '00017', '00018')
group by pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, fn_pay_cd2

drop function f_sum_total;

create function f_sum_total(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table (dr_cd varchar(20), NetAmount double, Counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (select dr_cd, sum(amt) as NetAmount, sum(count) as counts from v_total
    where pb_cmp_cd=ipb_cmp_cd and fn_doc_date=idoc_date and FN_DOC_TYPE=idoc_type and fn_pay_cd=ipay_cd group by dr_cd);
end

 -----------------------
 
select * from v_total where pb_cmp_cd='1' and fn_doc_date='2016-07-14' and fn_doc_type='003' and fn_pay_cd='U' and dr_cd='342778';

select * from table(f_sum_total('1', date('2016-07-14'), '003', 'U')) a;

select * from v_general_depart where pb_cmp_cd='1' and fn_doc_date='2016-07-14' and fn_doc_type='003'
and fn_pay_cd2='U' and dr_cd='342778' and fn_expgrp3_cd in ('00001', '00002', '00003', '00004', '00005', '00006', '00007', '00008', '00009', '00010', '00011','00012', '00013', '00014', '00015', '00016', '00017', '00018')
 
 ------------------------
 
drop view v_drug;

create view v_drug(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, amt, count, fn_pay_cd)
as
select pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, sum(amt), 1 as count, fn_pay_cd2
from v_general_depart where fn_expgrp3_cd in ('00002', '00003', '00004', '00005')
group by pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, fn_pay_cd2

drop function f_sum_drug;

create function f_sum_drug(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table (dr_cd varchar(20), NetAmount double, Counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (select dr_cd, sum(amt) as NetAmount, sum(count) as counts from v_drug
    where pb_cmp_cd=ipb_cmp_cd and fn_doc_date=idoc_date and FN_DOC_TYPE=idoc_type and fn_pay_cd=ipay_cd group by dr_cd);
end
 
drop view v_lab;
 
create view v_lab(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, amt, count, fn_pay_cd)
as
select pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, sum(amt), 1 as count, fn_pay_cd2
from v_general_depart where fn_expgrp3_cd='00007'
group by pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, fn_pay_cd2

drop function f_sum_lab;

create function f_sum_lab(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table (dr_cd varchar(20), NetAmount double, Counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (select dr_cd, sum(amt) as NetAmount, sum(count) as counts from v_lab
    where pb_cmp_cd=ipb_cmp_cd and fn_doc_date=idoc_date and FN_DOC_TYPE=idoc_type and fn_pay_cd=ipay_cd group by dr_cd);
end


drop view v_or;

create view v_or(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, amt, count, fn_pay_cd)
as
select pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, sum(amt), 1 as count, fn_pay_cd2
from v_general_depart where fn_expgrp3_cd='00011'
group by pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, fn_pay_cd2

drop function f_sum_or;

create function f_sum_or(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table (dr_cd varchar(20), NetAmount double, Counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (select dr_cd, sum(amt) as NetAmount, sum(count) as counts from v_or
    where pb_cmp_cd=ipb_cmp_cd and fn_doc_date=idoc_date and FN_DOC_TYPE=idoc_type and fn_pay_cd=ipay_cd group by dr_cd);
end

drop view v_service;

create view v_service(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, amt, count, fn_pay_cd)
as
select pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, sum(amt), 1 as count, fn_pay_cd2
from v_general_depart where fn_expgrp3_cd in ('00001', '00006', '00010', '00012', '00013', '00014', '00015', '00016', '00017', '00018')
group by pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, fn_pay_cd2

drop function f_sum_service;

create function f_sum_service(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table (dr_cd varchar(20), NetAmount double, Counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (select dr_cd, sum(amt) as NetAmount, sum(count) as counts from v_service
    where pb_cmp_cd=ipb_cmp_cd and fn_doc_date=idoc_date and FN_DOC_TYPE=idoc_type and fn_pay_cd=ipay_cd group by dr_cd);
end

drop view v_xray;

create view v_xray(pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, amt, count, fn_pay_cd)
as
select pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, sum(amt), 1 as count, fn_pay_cd2
from v_general_depart where
fn_expgrp3_cd in ('00008', '00009')
group by pb_cmp_cd, fn_doc_date, FN_DOC_TYPE, op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, OP_HN, dr_cd, fn_pay_cd2

drop function f_sum_xray;

create function f_sum_xray(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table (dr_cd varchar(20), NetAmount double, Counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
  return (select dr_cd, sum(amt) as NetAmount, sum(count) as counts from v_xray
    where pb_cmp_cd=ipb_cmp_cd and fn_doc_date=idoc_date and FN_DOC_TYPE=idoc_type and fn_pay_cd=ipay_cd group by dr_cd);
end


drop function f_s_sum_listModul2;

create function f_s_sum_listModul2(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), drug_pay double, drug_count int, lab_pay double, lab_count int,
  xray_pay double, xray_count int, service_pay double, service_count int, or_pay double, or_count int, total double, COUNTs int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select
        (case when a.dr_cd is null
          then case when b.dr_cd is null
               then case when c.dr_cd is null
                    then case when d.dr_cd is null
                         then case when e.dr_cd is null
                              then case when f.dr_cd is null then '' else f.dr_cd end
                         else e.dr_cd end
                    else d.dr_cd end
               else c.dr_cd end
          else b.dr_cd end
     else a.dr_cd end) as DR_CD,
---a.DR_CD, b.DR_CD, c.DR_CD, d.DR_CD, e.DR_CD, F_DRDES('1', a.DR_CD),
a.NetAmount as DRUG_PAY, a.counts as Drug_COUNT, -- (a.pay/a.count) as DRUG_AVG,
b.NetAmount as LAB_PAY, b.counts as LAB_COUNT, --(b.pay/b.count) as LAB_AVG,
c.NetAmount as XRAY_PAY, c.counts as XRAY_COUNT, --(c.pay/c.count) as XRAY_AVG,
d.NetAmount as SERVICE_PAY, d.counts as SERVICE_COUNT, --(d.pay/d.count) as SERVICE_AVG,
e.NetAmount as OR_PAY, e.counts as OR_COUNT,--, (e.pay/e.count) as OR_AVG
f.NetAmount as total, f.counts as COUNTs--, (e.pay/e.count) as OR_AVG
from table(f_sum_drug(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a
full outer join table(f_sum_lab(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) b on (a.dr_cd=b.dr_cd)
full outer join table(f_sum_xray(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) c on (a.dr_cd=c.dr_cd)
full outer join table(f_sum_service(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) d on (a.dr_cd=d.dr_cd)
full outer join table(f_sum_or(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) e on (a.dr_cd=e.dr_cd)
full outer join table(f_sum_total(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) f on (a.dr_cd=f.dr_cd)) ; --group by a.dr_cd, b.dr_cd, c.dr_cd, d.dr_cd, e.dr_cd);
end

-------------------------------------------

select
        (case when a.dr_cd is null
          then case when b.dr_cd is null
               then case when c.dr_cd is null
                    then case when d.dr_cd is null
                         then case when e.dr_cd is null then '' else e.dr_cd end
                    else d.dr_cd end
               else c.dr_cd end
          else b.dr_cd end
     else a.dr_cd end) as DR_CD,
--a.DR_CD, b.DR_CD, c.DR_CD, d.DR_CD, e.DR_CD, F_DRDES('1', a.DR_CD),
coalesce(a.NetAmount, 0)+
coalesce(b.NetAmount, 0)+
coalesce(c.NetAmount, 0)+
coalesce(d.NetAmount, 0)+
coalesce(e.NetAmount, 0) as AMT
from table(f_sum_drug('1', date('2016-07-14'), '003', 'U')) a
full outer join table(f_sum_lab('1', date('2016-07-14'), '003', 'U')) b on (a.dr_cd=b.dr_cd)
full outer join table(f_sum_xray('1', date('2016-07-14'), '003', 'U')) c on (a.dr_cd=c.dr_cd)
full outer join table(f_sum_service('1', date('2016-07-14'), '003', 'U')) d on (a.dr_cd=d.dr_cd)
full outer join table(f_sum_or('1', date('2016-07-14'), '003', 'U')) e on (a.dr_cd=e.dr_cd)

-------------------------------------------

drop function f_s_sum_listModul3;

create function f_s_sum_listModul3(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), drug_pay double, drug_count int, lab_pay double, lab_count int,
  xray_pay double, xray_count int, service_pay double, service_count int, or_pay double, or_count int, total double, counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select a.dr_cd, sum(a.DRUG_PAY) as DRUG_PAY, sum(a.Drug_COUNT) as Drug_COUNT, sum(a.LAB_PAY) as LAB_PAY, sum(a.LAB_COUNT) as LAB_COUNT,
sum(a.XRAY_PAY) as XRAY_PAY, sum(a.XRAY_COUNT) as XRAY_COUNT, sum(a.SERVICE_PAY) as SERVICE_PAY, sum(a.SERVICE_COUNT) as SERVICE_COUNT,
sum(a.OR_PAY) as OR_PAY, sum(a.OR_COUNT) as OR_COUNT, sum(a.total) as total, sum(counts) as counts
from table(f_s_sum_listModul2(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a group by a.dr_cd);
end

drop function f_s_sum_listModul4;

create function f_s_sum_listModul4(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), dr_sess varchar(255), dr_des varchar(255),drug_pay double, drug_count int, lab_pay double, lab_count int,
  xray_pay double, xray_count int, service_pay double, service_count int, or_pay double, or_count int, total double, counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select a.dr_cd, F_DRSession(ipb_cmp_cd, a.dr_cd) as dr_sess, f_drdes1(ipb_cmp_cd, a.dr_cd) as dr_des,
 sum(a.DRUG_PAY) as DRUG_PAY, sum(a.Drug_COUNT) as Drug_COUNT, sum(a.LAB_PAY) as LAB_PAY, sum(a.LAB_COUNT) as LAB_COUNT,
sum(a.XRAY_PAY) as XRAY_PAY, sum(a.XRAY_COUNT) as XRAY_COUNT, sum(a.SERVICE_PAY) as SERVICE_PAY, sum(a.SERVICE_COUNT) as SERVICE_COUNT,
sum(a.OR_PAY) as OR_PAY, sum(a.OR_COUNT) as OR_COUNT, sum(a.total) as total, sum(counts) as counts
from table(f_s_sum_listModul2(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a group by a.dr_cd );
end

drop function f_s_sum_listModul5;

create function f_s_sum_listModul5(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), dr_sess varchar(255), dr_des varchar(255),
  drug_pay double, drug_count int, drug_avg double,
  lab_pay double, lab_count int, lab_avg double,
  or_pay double, or_count int, or_avg double,
  service_pay double, service_count int, service_avg double,
  xray_pay double, xray_count int, xray_avg double,
  total double, counts int, avg double)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select a.dr_cd, a.dr_sess, a.dr_des,
        a.drug_pay, a.drug_count, a.drug_pay/a.drug_count as drug_avg,
        a.lab_pay, a.lab_count, a.lab_pay/a.lab_count as lab_avg,
        a.or_pay, a.or_count, a.or_pay/a.or_count as or_avg,
        a.service_pay, a.service_count, a.service_pay/a.service_count as service_avg,
        a.xray_pay, a.xray_count, a.xray_pay/a.xray_count as xray_avg,
        a.total as total, a.counts as counts, a.total/ a.counts as AVG
        from table(f_s_sum_listModul4(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a order by a.total/a.counts desc );
end

select * from


select * from opm_pt_local where pb_cmp_cd='6' and op_hn_local='2008014328'

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_hn='2008211338' and op_vt_date='2016-05-10' and op_vt_no=4

update PBT_OPD_ICD10D set icd10_diag_cd='K219' where pb_cmp_cd='6' and op_hn='2008211338' and op_vt_date='2016-05-10' and op_vt_no=4      --U6670

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_hn='2016040847' and op_vt_date='2016-05-23' and op_vt_no=3

update PBT_OPD_ICD10D set icd10_diag_cd='R42' where pb_cmp_cd='6' and op_hn='2016040847' and op_vt_date='2016-05-23' and op_vt_no=3      --U6670

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_hn='2016040847' and op_vt_date='2016-05-23' and op_vt_no=3


select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_hn='2016041561' and op_vt_date='2016-05-26' and op_vt_no=22

update PBT_OPD_ICD10D set icd10_diag_cd='A099' where pb_cmp_cd='6' and op_hn='2016041561' and op_vt_date='2016-05-26' and op_vt_no=22      --U6670

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_hn='2016040847' and op_vt_date='2016-05-23' and op_vt_no=3


select * from ipt_visit where ip_cmp_cd='1' and ip_an='2016005172'

update ipt_visit set ip_dischr_type_cd='A', ip_dischr_sts_cd='B' where ip_cmp_cd='1' and ip_an='2016005172';