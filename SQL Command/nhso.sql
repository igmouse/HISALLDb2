select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1_2';

create view V_CHAD_F13_NEW_2_1_1_L1_2
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
--(case fn_changeitem_cd when '01200' then  '01500'
--when '01500' then '01500'
--when '00100' then '01500'
--when '01100' then '01500'
--else fn_changeitem_cd end) as
fn_changeitem_cd, op_id_no, qty,
clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_1_1_L1_1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, qty, clinic, itemcode


select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1_1';

create view V_CHAD_F13_NEW_2_1_1_L1_1
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
--(case fn_changeitem_cd when '01200' then  '01500'
--when '01500' then '01500'
--when '00100' then '01500'
--when '01100' then '01500'
--else fn_changeitem_cd end) as
fn_changeitem_cd, op_id_no, qty,
(case clinic when '01200' then  '01500'
when '01500' then '01500'
when '00100' then '01500'
when '01100' then '01500'
else clinic end) as clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_1_1_L1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, qty, clinic, itemcode

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1';

create view V_CHAD_F13_NEW_2_1_1_L1
as
select * from V_CHAD_F13_NEW_2_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_L1';


select * from V_CHAD_F13_NEW_2_1_1_L1_2 where pb_cmp_cd='1' and op_hn_local='2013003594' and op_vt_date='2017-10-10';

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1_2';

drop view V_CHAD_F13_NEW_2_1_1_L1_2;

create view V_CHAD_F13_NEW_2_1_1_L1_2
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
--(case fn_changeitem_cd when '01200' then  '01500'
--when '01500' then '01500'
--when '00100' then '01500'
--when '01100' then '01500'
--else fn_changeitem_cd end) as
fn_changeitem_cd, op_id_no, sum(qty) as qty,
clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_1_1_L1_1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, clinic, itemcode


select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1_1';

create view V_CHAD_F13_NEW_2_1_1_L1_1
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
--(case fn_changeitem_cd when '01200' then  '01500'
--when '01500' then '01500'
--when '00100' then '01500'
--when '01100' then '01500'
--else fn_changeitem_cd end) as
fn_changeitem_cd, op_id_no, qty,
(case clinic when '01200' then  '01500'
when '01500' then '01500'
when '00100' then '01500'
when '01100' then '01500'
else clinic end) as clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_1_1_L1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, qty, clinic, itemcode

select * from  syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1';


create view V_CHAD_F13_NEW_2_1_1_L1
as
select * from V_CHAD_F13_NEW_2_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_L1';

CREATE view V_CHAD_F13_NEW_2_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        --fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
--    distinct
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    --case (g.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    --a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    --when '111204' then 'A0064'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    --when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    --when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    --when '111401' then 'OPD401'
    when '111203' then '55020'
    when '120101' then 'OPD200'
    --when '111407' then 'OPD407'
          --when '120102' then '120101'
      --when '111209' then '120101'
      --when '120103' then '120101'
      --when '120136' then '120101'
    else f_chad_item_nhso61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd) end AS itemcode--,
    --d.fn_cd
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.fn_doc_type=b.fn_doc_type)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and not g.fn_cd in ('111402', '111407')
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no,
    f.pb_req_cd,
    f.pb_req_type-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0



select * from syscat.views where viewname like 'V_CHAD_F13_NEW_2_%';

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_2_1_L1_1';

create view V_CHAD_F13_NEW_2_2_1_L1_1
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
fn_changeitem_cd, op_id_no, qty,
(case clinic when '01200' then  '01500'
when '01500' then '01500'
when '00100' then '01500'
when '01100' then '01500'
else clinic end) as clinic,
itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_2_1_L1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, qty, clinic, itemcode

create view V_CHAD_F13_NEW_2_2_1_L1_2
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
--(case fn_changeitem_cd when '01200' then  '01500'
--when '01500' then '01500'
--when '00100' then '01500'
--when '01100' then '01500'
--else fn_changeitem_cd end) as
fn_changeitem_cd, op_id_no, sum(qty) as qty,
clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_2_1_L1_1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, clinic, itemcode


select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date='2017-01-01'