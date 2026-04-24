create function f_chad_item(ipb_cm_cd varchar(20), imodule varchar(20), ireq_no varchar(20), ireq varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(20) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  if (imodule='XRAY') then
    set req = (select b.pb_reimburse_cd
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='LAB') then
    set req = (select b.pb_reimburse_cd
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    set req = ireq;
    --set req = (select b.ph_ptucode
--      from PHT_ODREQ a
--      left join PHM_DRUG b on (b.ph_drug_cd=a.ph_drug_cd)
--      where a.ph_doc_no=ireq_no and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='DENTAL') then
    set req = (select b.pb_reimburse_cd
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER') then
    set req = (select b.pb_reimburse_cd
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.pb_reimburse_cd
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;
  if (req='') then
    set req = ireq;
  end if;
  return req;
end


select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1_1';


select * from syscat.views where viewname='V_CHAD_F13_NEW_2_2_1_L1_1';

create view V_CHAD_F13_NEW_2_2_1_L1_2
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


drop view V_CHAD_F13_NEW_2_2_1_L1_1;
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



select * from V_CHAD_F13_NEW_2_1_1_L1_2 where pb_cmp_cd='1' and op_hn_local='2014005979' and op_vt_date='2017-10-17';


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


drop view V_CHAD_F13_NEW_2_1_1_L1_1;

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
    else v_chad_item(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no, f.pb_req_cd) end AS itemcode--,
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
    and a.FN_PAY_CD<>'æ°'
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
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0

select * from syscat.views where viewname='V_OTHER_CHADETAIL1_1';

select * from syscat.views where viewname='V_OTHER_CHADETAIL1';


CREATE view V_OTHER_CHADETAIL1_1 AS
SELECT
    pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    sum(fn_paid_amt) as fn_paid_amt,
    op_id_no,
    fn_pay_cd,
    sum(qty) as qty,
    clinic,
    itemcode,
    procress
FROM V_OTHER_CHADETAIL1
GROUP by pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    op_id_no,
    fn_pay_cd,
    clinic,
    itemcode,
    procress


CREATE view V_OTHER_CHADETAIL1
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        op_asgn_date,
        op_vt_date,
        op_vt_no,
        chageitem,
        fn_chageitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        --itemcode,
        qty,
        clinic,
        itemcode,
        procress
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    g.fn_changeitem_cd AS chageitem,
    f_Change_citem(g.fn_changeitem_cd) AS fn_chageitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(f.PB_DEP_CD) AS clinic,
    --f.pb_req_cd AS itemcode,--,
    case (g.fn_cd) when '111200' then '55020'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    when '111401' then 'OPD401'
    when '111203' then '55020'
    when '120101' then 'OPD200'
    else f.pb_req_cd end AS itemcode,
    f.pb_modu_cd as procress
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    and g.fn_cd<>'111402'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'
GROUP BY a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    f.PB_DEP_CD,
    f.pb_req_cd,
    g.fn_cd,
    f.pb_modu_cd --    f.pb_req_type,
    --  f.fn_ref_no


select * from syscat.views where viewname='V_DRUG_NEW';

CREATE view V_DRUG_NEW
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        PH_PRI,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        PH_DRUG_CD,
        PH_PAY_QNTY,
        clinic,
        ph_tradname,
        ph_unit_des,
        PH_DRUG_OPPP,
        price,
        TMTCODE
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd, --sum(round(f.fn_amt, 0)) AS PH_PRI,
    sum(f.fn_amt) AS PH_PRI,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd AS PH_DRUG_CD,
    sum(f.pb_req_qty) AS PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    sum(f.fn_amt)/sum(f.pb_req_qty) AS price,
    q.PH_PTUCODE as TMTCODE
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_type=b.FN_DOC_type)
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
    phm_drug q ON (q.ph_drug_cd=f.pb_req_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2010064515' and a.op_asgn_date='2013-10-10' and
    a.fn_pay_sts='' --AND a.FN_DOC_TYPE='002'
    --AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31' --and a.FN_DOC_NO='2013028933'
GROUP BY a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd, --f.pb_req_qty,
    x.PB_DEP_CD,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE


select * from syscat.views where viewname='V_LAB_NEW';

CREATE view V_LAB_NEW
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        op_id_no,
        op_asgn_no,
        pb_req_no,
        lb_nhso_cd,
        LB_ALPHA_VAL,
        op_hn,
        OP_VT_DATE,
        OP_VT_NO
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    a.op_asgn_no,
    f.pb_req_no,
    q.lb_nhso_cd,
    z.LB_ALPHA_VAL,
    a.op_hn,
    a.OP_VT_DATE,
    a.OP_VT_NO
FROM FNT_RECEPT_HEAD a
LEFT JOIN
FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_type=b.FN_DOC_type)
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
    lbm_code q ON (q.lb_cd=f.pb_req_cd)
left join
    LBT_RESULT z on (z.pb_cmp_cd=a.pb_cmp_cd and z.lb_req_no=f.pb_req_no and z.lb_req_type=f.pb_modu_cd and z.lb_cd=q.lb_cd)--f.pb_req_cd)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2004005524' and a.op_vt_date='2015-10-01'
    f.pb_modu_cd='LAB'
    AND g.fn_changeitem_cd='71'
    and q.lb_nhso_cd<>''
    and z.lb_it_type like '%1'
    --and not lb_lis_date is null
--order by q.lb_nhso_cd


select * from lbm_code;

select * from syscat.views where viewname='V_DRUG_NEW';

CREATE view V_DRUG_NEW
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        PH_PRI,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        PH_DRUG_CD,
        PH_PAY_QNTY,
        clinic,
        ph_tradname,
        ph_unit_des,
        PH_DRUG_OPPP,
        price,
        TMTCODE
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd, --sum(round(f.fn_amt, 0)) AS PH_PRI,
    sum(f.fn_amt) AS PH_PRI,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd AS PH_DRUG_CD,
    sum(f.pb_req_qty) AS PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    sum(f.fn_amt)/sum(f.pb_req_qty) AS price,
    q.PH_PTUCODE as TMTCODE
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_type=b.FN_DOC_type)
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
    phm_drug q ON (q.ph_drug_cd=f.pb_req_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2010064515' and a.op_asgn_date='2013-10-10' and
    a.fn_pay_sts='' --AND a.FN_DOC_TYPE='002'
    --AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31' --and a.FN_DOC_NO='2013028933'
GROUP BY a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd, --f.pb_req_qty,
    x.PB_DEP_CD,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp,
    q.PH_PTUCODE


select * from syscat.views where viewname='V_OTHER_CHADETAIL1_1';

CREATE view V_OTHER_CHADETAIL1_1 AS
SELECT
    pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    sum(fn_paid_amt) as fn_paid_amt,
    op_id_no,
    fn_pay_cd,
    sum(qty) as qty,
    clinic,
    itemcode,
    procress
FROM V_OTHER_CHADETAIL1
GROUP by pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    op_id_no,
    fn_pay_cd,
    clinic,
    itemcode,
    procress
    
select * from syscat.views where viewname='V_OTHER_CHADETAIL1';

select * from V_OTHER_CHADETAIL1 where pb_cmp_cd='1' and op_vt_date='2017-10-17';

CREATE view V_OTHER_CHADETAIL1
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        op_asgn_date,
        op_vt_date,
        op_vt_no,
        chageitem,
        fn_chageitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        --itemcode,
        qty,
        clinic,
        itemcode,
        procress
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    g.fn_changeitem_cd AS chageitem,
    f_Change_citem(g.fn_changeitem_cd) AS fn_chageitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(f.PB_DEP_CD) AS clinic,
    --f.pb_req_cd AS itemcode,--,
    case (g.fn_cd) when '111200' then '55020'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    when '111401' then 'OPD401'
    when '111203' then '55020'
    when '120101' then 'OPD200'
    else f.pb_req_cd end AS itemcode,
    f.pb_modu_cd as procress
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    and g.fn_cd<>'111402'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'
GROUP BY a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    f.PB_DEP_CD,
    f.pb_req_cd,
    g.fn_cd,
    f.pb_modu_cd --    f.pb_req_type,
    --  f.fn_ref_no

select * from PBM_DEPART;

select * from ipt_visit

select a.IP_AN, a.IP_ADM_TO_DEP, f.pd_dep_des,
from ipt_visit a
left join PBT_ipd_ICD10D b on (a.IP_CMP_CD=b.pb_cmp_cd and a.IP_AN=b.ip_an)
left join opm_pt c on (a.op_hn=c.op_hn)
left join opm_pt_local d on (a.IP_CMP_CD=d.op_cmp_cd and d.op_hn=a.op_hn)
left join PBM_DEPART f on(a.IP_ADM_TO_DEP=f.pb_dep_cd)
where a.IP_CMP_CD='1' and a.IP_ADM_DATE between '2017-01-01' and '2017-01-01' and a.SHOW_STS='N'


where
select * from PBT_ipd_ICD10D where pb_cmp_cd='1' and icd10_type=1



select * from syscat.views where viewname='V_OTHER_CHADETAIL1_1';

CREATE view V_OTHER_CHADETAIL1_1 AS
SELECT
    pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    sum(fn_paid_amt) as fn_paid_amt,
    op_id_no,
    fn_pay_cd,
    sum(qty) as qty,
    clinic,
    itemcode,
    procress
FROM V_OTHER_CHADETAIL1
GROUP by pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    op_id_no,
    fn_pay_cd,
    clinic,
    itemcode,
    procress
    
select * from syscat.views where viewname='V_OTHER_CHADETAIL1';

CREATE view V_OTHER_CHADETAIL1
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        op_asgn_date,
        op_vt_date,
        op_vt_no,
        chageitem,
        fn_chageitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        --itemcode,
        qty,
        clinic,
        itemcode,
        procress
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    g.fn_changeitem_cd AS chageitem,
    f_Change_citem(g.fn_changeitem_cd) AS fn_chageitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(f.PB_DEP_CD) AS clinic,
    --f.pb_req_cd AS itemcode,--,
    case (g.fn_cd) when '111200' then '55020'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    when '120102' then 'OPD200'
    when '120104' then 'OPD104'
    when '111203' then '55020'
    when '120101' then 'OPD200'
    else f.pb_req_cd end AS itemcode,
    f.pb_modu_cd as procress
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    and g.fn_cd<>'111402'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'
GROUP BY a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    f.PB_DEP_CD,
    f.pb_req_cd,
    g.fn_cd,
    f.pb_modu_cd --    f.pb_req_type,
    --  f.fn_ref_no



select * from syscat.functions where funcname='V_CHAD_ITEM';

select * from syscat.functions where funcname='F_CHAD_ITEM';

drop function f_chad_item;

create function f_chad_item(in ipb_cm_cd varchar(20), in imodule varchar(20), in ireq_no varchar(20), in ireq varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(20) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  if (imodule='XRAY') then
    set req = (select b.pb_reimburse_cd
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='LAB') then
    set req = (select b.pb_reimburse_cd
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    --set req = ireq;
    set req = (select b.ph_ptucode
      from PHT_ODREQ a
      left join PHM_DRUG b on (b.ph_drug_cd=a.ph_drug_cd)
      where a.ph_doc_no=ireq_no and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='DENTAL') then
    set req = (select b.pb_reimburse_cd
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER') then
    set req = (select b.pb_reimburse_cd
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.pb_reimburse_cd
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;
  if (req='') then
    set req = ireq;
  end if;
  return req;
end

select * from syscat.views where viewname='V_OTHER_CHADETAIL1_1';

select * from table(f_chad_item('1', 'PHAR', '149/231264', ''));

(select b.pb_reimburse_cd
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
           
select b.ph_ptucode from PHT_ODREQ a
left join PHM_DRUG b on (b.ph_drug_cd=a.ph_drug_cd)

select * from PHT_ODREQ

select * from PHT_OHREQ

select * from PHM_DRUG

select b.ph_ptucode
      from PHT_ODREQ a
      left join PHM_DRUG b on (b.ph_drug_cd=a.ph_drug_cd)
      where a.ph_doc_no='149/231264' and a.pb_cmp_cd='1' fetch first 1 rows only;
      
select * from EMM_EMPLOYEE where em_type='D' and em_name='«‘√—µπÏ'

drop function f_chad_item;

create function f_chad_item(ipb_cm_cd varchar(20), imodule varchar(20), ireq_no varchar(20), ireq varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(20) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  if (imodule='XRAY') then
    set req = (select b.pb_reimburse_cd
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='LAB') then
    set req = (select b.pb_reimburse_cd
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    --set req = ireq;
    set req = (select b.ph_ptucode
      from PHT_ODREQ a
      left join PHM_DRUG b on (b.ph_drug_cd=a.ph_drug_cd)
      where a.ph_doc_no=ireq_no and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='DENTAL') then
    set req = (select b.pb_reimburse_cd
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER') then
    set req = (select b.pb_reimburse_cd
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.pb_reimburse_cd
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;
  if (req='') then
    set req = ireq;
  end if;
  return req;
end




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
    else v_chad_item(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no, f.pb_req_cd) end AS itemcode--,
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
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0


select * from syscat.functions where funcname='F_CHAD_ITEM'

create function f_chad_item(ipb_cm_cd varchar(20), imodule varchar(20), ireq_no varchar(20), ireq varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(20) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  if (imodule='XRAY') then
    set req = (select b.pb_reimburse_cd
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='LAB') then
    set req = (select b.pb_reimburse_cd
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    --set req = ireq;
    set req = (select b.ph_ptucode
      from PHT_ODREQ a
      left join PHM_DRUG b on (b.ph_drug_cd=a.ph_drug_cd)
      where a.ph_doc_no=ireq_no and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='DENTAL') then
    set req = (select b.pb_reimburse_cd
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER') then
    set req = (select b.pb_reimburse_cd
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.pb_reimburse_cd
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;
  if (req='') then
    set req = ireq;
  end if;
  return req;
end


select * from syscat.views where viewname='V_OTHER_CHADETAIL1_1';

CREATE view V_OTHER_CHADETAIL1_1 AS
SELECT
    pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    sum(fn_paid_amt) as fn_paid_amt,
    op_id_no,
    fn_pay_cd,
    sum(qty) as qty,
    clinic,
    itemcode,
    procress
FROM V_OTHER_CHADETAIL1
GROUP by pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    op_id_no,
    fn_pay_cd,
    clinic,
    itemcode,
    procress


select * from syscat.views where viewname='V_OTHER_CHADETAIL1';

CREATE view V_OTHER_CHADETAIL1_61
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        op_asgn_date,
        op_vt_date,
        op_vt_no,
        chageitem,
        fn_chageitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        --itemcode,
        qty,
        clinic,
        itemcode,
        procress
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    g.fn_changeitem_cd AS chageitem,
    f_Change_citem(g.fn_changeitem_cd) AS fn_chageitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(f.PB_DEP_CD) AS clinic,
    --f.pb_req_cd AS itemcode,--,
    --case (g.fn_cd) when '111200' then '55020'
--    when '111204' then 'OPD204'
--    when '120200' then 'OPD200'
--    when '120111' then 'OPD200'
--    when '120101' then 'OPD200'
--    when '111203' then '55020'
--    when '111200' then '55020'
--    when '111404' then 'OPD404'
--    when '120102' then 'OPD200'
--    when '220000' then 'OPD220'
--    when '120104' then 'OPD104'
--    when '111401' then 'OPD401'
--    when '111203' then '55020'
--    when '120101' then 'OPD200'
    --else f.pb_req_cd end AS itemcode,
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
    else f_chad_item(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no, f.pb_req_cd) end AS itemcode,
    f.pb_modu_cd as procress
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    and g.fn_cd<>'111402'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'
GROUP BY a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    f.PB_DEP_CD,
    f.pb_req_cd,
    g.fn_cd,
    f.pb_modu_cd,
    f.pb_cmp_cd, f.pb_req_no, f.pb_req_cd --    f.pb_req_type,
    --  f.fn_ref_no


CREATE view V_OTHER_CHADETAIL1_1_61 AS
SELECT
    pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    sum(fn_paid_amt) as fn_paid_amt,
    op_id_no,
    fn_pay_cd,
    sum(qty) as qty,
    clinic,
    itemcode,
    procress
    
FROM V_OTHER_CHADETAIL1_61
GROUP by pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    op_id_no,
    fn_pay_cd,
    clinic,
    itemcode,
    procress
    
select * from PYM_CODE

select * from FNT_OP_KEEP

select distinct pb_req_type from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date between '2017-01-01' and '2017-03-30'
group by pb_req_type;

select distinct pb_modu_cd, pb_req_type  from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date between '2017-01-01' and '2017-03-30'
group by pb_modu_cd, pb_req_type;

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date between '2017-01-01' and '2017-03-30' and pb_modu_cd='PHYSICAL' and pb_req_type='PHYSICAL';


-- new  2018-01-30

select * from syscat.functions where funcname='F_CHAD_ITEM';

-- old
create function f_chad_item(ipb_cm_cd varchar(20), imodule varchar(20), ireq_no varchar(20), ireq varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(20) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  if (imodule='XRAY') then
    set req = (select b.pb_reimburse_cd
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='LAB') then
    set req = (select b.pb_reimburse_cd
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    --set req = ireq;
    set req = (select b.ph_ptucode
      from PHT_ODREQ a
      left join PHM_DRUG b on (b.ph_drug_cd=a.ph_drug_cd)
      where a.ph_doc_no=ireq_no and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='DENTAL') then
    set req = (select b.pb_reimburse_cd
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER') then
    set req = (select b.pb_reimburse_cd
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.pb_reimburse_cd
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;
  if (req='') then
    set req = ireq;
  end if;
  return req;
end

-- old
create function v_chad_item(ipb_cm_cd varchar(20), imodule varchar(20), ireq_no varchar(20), ireq varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(20) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  if (imodule='XRAY') then
    set req = (select b.pb_reimburse_cd
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='LAB') then
    set req = (select b.pb_reimburse_cd
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    set req = ireq;
  elseif (imodule='DENTAL') then
    set req = (select b.pb_reimburse_cd
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER') then
    set req = (select b.pb_reimburse_cd
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.pb_reimburse_cd
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;
  if (req='') then
    set req = ireq;
  end if;
  return req;
end

--end old

--drop function f_chad_item_nhso61;

create function f_chad_item_nhso61(ipb_cm_cd varchar(20), imodule varchar(20), ireq_type varchar(20), ireq_no varchar(20), ireq varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(20) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  --if (imodule='XRAY') then
  if (ireq_type='XRAY' or imodule='XRAY') then
    set req = (select b.pb_reimburse_cd
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (ireq_type='LAB') then
    set req = (select b.pb_reimburse_cd
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    set req = ireq;
  elseif (imodule='DENTAL') then
    set req = (select b.pb_reimburse_cd
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER' or ireq_type='SERVICE') then
    set req = (select b.pb_reimburse_cd
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.pb_reimburse_cd
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (ireq_type='PHYSICAL') then
    set req = (select b.pb_reimburse_cd
           from PYT_DETAIL a
           left join PYM_CODE b on (a.pY_CD=b.pY_cd and a.pY_GRP=b.pY_grp)
           where a.PY_REQ_NO=ireq_no and a.PY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;
  if (req='' or req is null) then
    set req = ireq;
  end if;
  return req;
end


--new

--select * from syscat.functions where funcname='V_CHAD_ITEM';



--DROP FUNCTION F_CHAD_ITEM1;

--CREATE FUNCTION F_CHAD_ITEM1(IPB_CM_CD VARCHAR(20), IMODULE VARCHAR(20), IREQ_TYPE VARCHAR(20), IREQ_NO VARCHAR(20), IREQ VARCHAR(20))
--RETURNS VARCHAR(20)
--LANGUAGE SQL
--BEGIN ATOMIC
--  DECLARE REQ VARCHAR(20) DEFAULT '';
  IF (IMODULE='PHAR') THEN
    SET REQ = IREQ;
--  IF (IREQ_TYPE='XRAY' OR IMODULE='XRAY') THEN
--    SET REQ = (SELECT B.PB_REIMBURSE_CD
--           FROM XRT_DETAIL A
--           LEFT JOIN XRM_CODE B ON (A.XR_CD=B.XR_CD AND A.XR_GRP=B.XR_GRP)
--           WHERE A.XR_REQ_NO=IREQ_NO AND A.XR_CD=IREQ AND A.PB_CMP_CD=IPB_CM_CD FETCH FIRST 1 ROWS ONLY);
--  ELSEIF (IREQ_TYPE='LAB') THEN
--    SET REQ = (SELECT B.PB_REIMBURSE_CD
--           FROM LBT_DETAIL A
--           LEFT JOIN LBM_CODE B ON (A.LB_CD=B.LB_CD AND A.LB_GRP=B.LB_GRP)
--           WHERE A.LB_REQ_NO=IREQ_NO AND A.LB_CD=IREQ AND A.PB_CMP_CD=IPB_CM_CD FETCH FIRST 1 ROWS ONLY);
--  ELSEIF (IMODULE='PHAR') THEN
--    --SET REQ = IREQ;
--    SET REQ = (SELECT B.PH_PTUCODE
--      FROM PHT_ODREQ A
--      LEFT JOIN PHM_DRUG B ON (B.PH_DRUG_CD=A.PH_DRUG_CD)
--      WHERE A.PH_DOC_NO=IREQ_NO AND A.PB_CMP_CD=IPB_CM_CD FETCH FIRST 1 ROWS ONLY);
--  ELSEIF (IMODULE='DENTAL') THEN
--    SET REQ = (SELECT B.PB_REIMBURSE_CD
--           FROM DTT_DETAIL A
--           LEFT JOIN DTM_CODE B ON (A.DT_CD=B.DT_CD AND A.DT_GRP=B.DT_GRP)
--           WHERE A.DT_REQ_NO=IREQ_NO AND A.DT_CD=IREQ AND A.PB_CMP_CD=IPB_CM_CD FETCH FIRST 1 ROWS ONLY);
--  ELSEIF (IMODULE='OTHER' OR IREQ_TYPE='SERVICE') THEN
--    SET REQ = (SELECT B.PB_REIMBURSE_CD
--           FROM SVT_DETAIL A
--           LEFT JOIN SVM_CODE B ON (A.SV_CD=B.SV_CD AND A.SV_GRP_CD=B.SV_GRP_CD)
--           WHERE A.SV_REQ_NO=IREQ_NO AND A.SV_CD=IREQ AND A.PB_CMP_CD=IPB_CM_CD FETCH FIRST 1 ROWS ONLY);
--  ELSEIF (IREQ_TYPE='HEMO') THEN
--    SET REQ = (SELECT B.PB_REIMBURSE_CD
--           FROM KYT_DETAIL A
--           LEFT JOIN KYM_CODE B ON (A.KY_CD=B.KY_CD AND A.KY_GRP=B.KY_GRP)
--           WHERE A.KY_REQ_NO=IREQ_NO AND A.KY_CD=IREQ AND A.PB_CMP_CD=IPB_CM_CD FETCH FIRST 1 ROWS ONLY);
--  ELSEIF (IREQ_TYPE='PHYSICAL') THEN
--    SET REQ = (SELECT B.PB_REIMBURSE_CD
--           FROM PYT_DETAIL A
--           LEFT JOIN PYM_CODE B ON (A.PY_CD=B.PY_CD AND A.PY_GRP=B.PY_GRP)
--           WHERE A.PY_REQ_NO=IREQ_NO AND A.PY_CD=IREQ AND A.PB_CMP_CD=IPB_CM_CD FETCH FIRST 1 ROWS ONLY);
--  END IF;
--  IF (REQ='') THEN
--    SET REQ = IREQ;
--  END IF;
--  RETURN REQ;
--END

select b.pb_reimburse_cd
           from PYT_DETAIL a
           left join PYM_CODE b on (a.pY_CD=b.pY_cd and a.pY_GRP=b.pY_grp)
           where a.PY_REQ_NO='2017000478' and a.PY_cd='PHY011' and a.pb_cmp_cd='1' fetch first 1 rows only

select * from PYT_DETAIL

select * from PYM_CODE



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
fn_changeitem_cd, op_id_no, qty,
clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_1_1_L1_1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, qty, clinic, itemcode

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1_1';
drop view V_CHAD_F13_NEW_2_1_1_L1_1;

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
drop view V_CHAD_F13_NEW_2_1_1_L1;

create view V_CHAD_F13_NEW_2_1_1_L1
as
select * from V_CHAD_F13_NEW_2_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_L1';

drop view V_CHAD_F13_NEW_2_1_L1;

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


----- V_CHAD_F13_NEW_2_2_1_L1_2

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_2_1_L1_2';
drop view V_CHAD_F13_NEW_2_2_1_L1_2;

create view V_CHAD_F13_NEW_2_2_1_L1_2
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
drop view V_CHAD_F13_NEW_2_1_1_L1_1;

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
drop view V_CHAD_F13_NEW_2_1_1_L1;

create view V_CHAD_F13_NEW_2_1_1_L1
as
select * from V_CHAD_F13_NEW_2_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_L1';
drop view V_CHAD_F13_NEW_2_1_L1;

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


--V_OTHER_CHADETAIL1_1_61

select * from syscat.views where viewname='V_OTHER_CHADETAIL1_1_61';

CREATE view V_OTHER_CHADETAIL1_1_61 AS
SELECT
    pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    sum(fn_paid_amt) as fn_paid_amt,
    op_id_no,
    fn_pay_cd,
    sum(qty) as qty,
    clinic,
    itemcode,
    procress
FROM V_OTHER_CHADETAIL1_61
GROUP by pb_cmp_cd,
    fn_doc_no,
    fn_doc_type,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_vt_date,
    op_vt_no,
    chageitem,
    fn_chageitem_cd,
    op_id_no,
    fn_pay_cd,
    clinic,
    itemcode,
    procress
    
select * from syscat.views where viewname='V_OTHER_CHADETAIL1_61';
drop view V_OTHER_CHADETAIL1_61;

CREATE view V_OTHER_CHADETAIL1_61
    (
        pb_cmp_cd,
        FN_DOC_NO,
        FN_DOC_TYPE,
        op_hn_local,
        op_asgn_date,
        op_vt_date,
        op_vt_no,
        chageitem,
        fn_chageitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        --itemcode,
        qty,
        clinic,
        itemcode,
        procress
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    g.fn_changeitem_cd AS chageitem,
    f_Change_citem(g.fn_changeitem_cd) AS fn_chageitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(f.PB_DEP_CD) AS clinic,
    --f.pb_req_cd AS itemcode,--,
    --case (g.fn_cd) when '111200' then '55020'
--    when '111204' then 'OPD204'
--    when '120200' then 'OPD200'
--    when '120111' then 'OPD200'
--    when '120101' then 'OPD200'
--    when '111203' then '55020'
--    when '111200' then '55020'
--    when '111404' then 'OPD404'
--    when '120102' then 'OPD200'
--    when '220000' then 'OPD220'
--    when '120104' then 'OPD104'
--    when '111401' then 'OPD401'
--    when '111203' then '55020'
--    when '120101' then 'OPD200'
    --else f.pb_req_cd end AS itemcode,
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
    else f_chad_item(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no, f.pb_req_cd) end AS itemcode,
    f.pb_modu_cd as procress
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    and g.fn_cd<>'111402'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'
GROUP BY a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    f.PB_DEP_CD,
    f.pb_req_cd,
    g.fn_cd,
    f.pb_modu_cd,
    f.pb_cmp_cd, f.pb_req_no, f.pb_req_cd --    f.pb_req_type,
    --  f.fn_ref_no


select * from V_CHAD_F13_NEW_2_1_1_L1_2 where OP_VT_DATE BETWEEN '2018-01-29' AND '2018-01-29'  AND PB_CMP_CD ='1'   ORDER BY op_hn_local, OP_VT_DATE, OP_VT_NO;

select * from V_CHAD_F13_NEW_2_2_1_L1_2


select * from syscat.functions where funcname='V_CHAD_F13_NEW_2_2_1_L1_2';

select * from syscat.functions where funcname='F_CHAD_ITEM';