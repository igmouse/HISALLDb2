create view v_CheckItems
as
SELECT
    c.pb_cmp_cd,
    e.pb_cmp_des,
    b.op_hn,
    b.op_hn_local,
    c.ip_an,
    a.op_name||'  '||a.op_sname as ptname,
    c.sv_req_no,
    c.sv_req_date,
    c.pb_dep_cd,
    d.sv_pri*sv_qty AS sv_pri,
    d.sv_qty,
    d.pb_rec_cd,
    i.sv_grp_cd,
    i.sv_grp_des,
    g.sv_cd,
    g.sv_des,
    f.pb_dep_cmp_cd,
    f.pb_dep_des,
    k.fn_pay_cd,
    k.fn_pay_des
FROM opm_pt a
LEFT JOIN
    opm_pt_local b ON (b.op_hn=a.op_Hn)
LEFT JOIN
    svt_head c ON (c.op_hn=a.op_hn and c.pb_cmp_cd=b.pb_cmp_cd)
LEFT JOIN
    svt_detail d ON (d.pb_cmp_cd=b.pb_cmp_cd AND d.sv_req_no=c.sv_req_no)
LEFT JOIN
    pbm_cmp e ON (e.pb_cmp_cd = b.pb_cmp_cd)
LEFT JOIN
    pbm_depart f ON (b.pb_cmp_cd=f.pb_dep_cmp_cd AND f.pb_dep_cd = c.pb_dep_cd)
LEFT JOIN
    svm_code g ON (d.sv_grp_cd=g.sv_grp_cd AND d.sv_cd = g.sv_cd)
LEFT JOIN
    svm_pri h ON (d.pb_cmp_cd = h.pb_cmp_cd
    AND d.sv_grp_cd = h.sv_grp_cd
    AND d.sv_cd = h.sv_cd)
LEFT JOIN
    svm_grp i ON (d.sv_grp_cd = i.sv_grp_cd)
LEFT JOIN
    OPT_ASSIGN j ON (j.pb_cmp_cd=c.pb_cmp_cd and j.op_hn=c.op_hn and j.op_vt_date=c.op_vt_date and j.op_vt_no=c.op_vt_no and j.op_asgn_date=c.op_asgn_date and j.op_asgn_no=c.op_asgn_no)
left join
    fnm_pay k on (k.fn_pay_cd=j.fn_pay_cd)
    
WHERE B.PB_CMP_CD='1'
    AND D.SV_GRP_CD='G06'
    AND D.SV_CD = 'ICU004'
    AND D.PB_REC_CD <> 'CANCEL'
    AND C.SV_REQ_DATE BETWEEN '2017-06-01' AND '2017-06-20'
ORDER BY C.PB_CMP_CD,
    C.SV_REQ_DATE,
    F.PB_DEP_CD,
    A.OP_HN,
    D.SV_CD



SELECT
    *
FROM v_CheckItems
WHERE PB_CMP_CD='1'
    AND sv_grp_cd='G06'
    AND sv_cd = 'ICU004'
    AND pb_rec_cd <> 'CANCEL'
    AND sv_req_date BETWEEN '2017-06-01' AND '2017-06-20'
ORDER BY pb_cmp_cd,
    sv_req_date,
    pb_dep_cd,
    op_hn_local,
    sv_cd
    
    
    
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


select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2016106761' and op_vt_date='2018-01-29';

select * from LBT_DETAIL where pb_cmp_cd='1' and lb_req_no='2018008254';

select * from lbm_code where lb_cd='QOF03';

   QOF
   
create function f_chad_item_test(ipb_cm_cd varchar(20), imodule varchar(20), ireq_type varchar(20), ireq_no varchar(20), ireq varchar(20))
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
    else f_chad_item_test(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd) end AS itemcode--,
    ,
    f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd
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
    and a.OP_HN='2016106761'
    and a.OP_VT_DATE='2018-01-29'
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


select * from V_CHACHT_F13_NEW_2_1_L1 where OP_VT_DATE BETWEEN '2018-01-29' AND '2018-01-29'  AND PB_CMP_CD ='5' ORDER BY OP_VT_DATE, OP_VT_NO;

select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2017034654';

select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2016029401';

select * from OPT_DOCUMENT_MEDIA where pb_cmp_cd='1' and op_vt_date='2018-02-07' and op_hn='2016016346';

select * from OPT_DOCUMENT_MEDIA where pb_cmp_cd='1' and op_vt_date='2017-11-08' and op_hn='2016093151';

select * from opt_assign where pb_cmp_cd='1' and op_vt_date='2018-02-07' and op_hn='2016016346';

select * from opt_assign where pb_cmp_cd='1' and op_vt_date='2017-11-08' and op_hn='2016093151';

select * from EMM_EMPLOYEE where em_cd='341111';
select * from EMM_EMPLOYEE where em_cd='530206';

update OPT_DOCUMENT_MEDIA set op_status='F' where id=4705824;

select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_no='2017031087' and fn_doc_type='002' and ar_cd='530209';

select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_no='2017031087' and fn_doc_type='002' and ar_cd='470703';
select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_no='2017031088' and fn_doc_type='002' and ar_cd='470703';
select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_no='2017031089' and fn_doc_type='002' and ar_cd='470703';
select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_no='2017031090' and fn_doc_type='002' and ar_cd='470703';
select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_no='2017031091' and fn_doc_type='002' and ar_cd='470703';
select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_no='2017031092' and fn_doc_type='002' and ar_cd='470703';
select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_no='2017031093' and fn_doc_type='002' and ar_cd='470703';
select * from FNT_RECEPT_HEAD where pb_cmp_cd='50' and fn_doc_no='2017031309' and fn_doc_type='002' and ar_cd='470703';


update FNT_RECEPT_HEAD set ar_cd='530209' where pb_cmp_cd='50' and fn_doc_no='2017031087' and fn_doc_type='002' and ar_cd='470703';
update FNT_RECEPT_HEAD set ar_cd='530209' where pb_cmp_cd='50' and fn_doc_no='2017031088' and fn_doc_type='002' and ar_cd='470703';
update FNT_RECEPT_HEAD set ar_cd='530209' where pb_cmp_cd='50' and fn_doc_no='2017031089' and fn_doc_type='002' and ar_cd='470703';
update FNT_RECEPT_HEAD set ar_cd='530209' where pb_cmp_cd='50' and fn_doc_no='2017031090' and fn_doc_type='002' and ar_cd='470703';
update FNT_RECEPT_HEAD set ar_cd='530209' where pb_cmp_cd='50' and fn_doc_no='2017031091' and fn_doc_type='002' and ar_cd='470703';
update FNT_RECEPT_HEAD set ar_cd='530209' where pb_cmp_cd='50' and fn_doc_no='2017031092' and fn_doc_type='002' and ar_cd='470703';
update FNT_RECEPT_HEAD set ar_cd='530209' where pb_cmp_cd='50' and fn_doc_no='2017031093' and fn_doc_type='002' and ar_cd='470703';
update FNT_RECEPT_HEAD set ar_cd='530209' where pb_cmp_cd='50' and fn_doc_no='2017031309' and fn_doc_type='002' and ar_cd='470703';

select * from scm_user where pb_user='341111'