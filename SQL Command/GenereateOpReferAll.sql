select *from syscat.views where viewname='V_OTHER_CHADETAIL1_1_61';

drop view V_OTHER_CHADETAIL1_1_61;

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
    --else f_chad_item(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no, f.pb_req_cd) end AS itemcode,
    else f_chad_item_nhso61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd) end AS itemcode,--,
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
    g.fn_cd,
    f.pb_modu_cd, f.pb_req_type,
    f.pb_cmp_cd, f.pb_req_no, f.pb_req_cd --    f.pb_req_type,
    --  f.fn_ref_no


select * from opm_type

select * from