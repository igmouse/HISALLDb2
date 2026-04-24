select * from syscat.views where viewname='V_LAB_NEW'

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
    --g.fn_changeitem_cd,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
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
    --and z.lb_it_type like '%1'    ---- 2016-02-18
    --and not lb_lis_date is null
--order by q.lb_nhso_cd



select * from SCM_USER_DETAIL where pb_user='510084'

select * from SCM_USER where pb_user='480075'

update SCM_USER_DETAIL set pb_mas_fn_sts='1' where pb_cmp_cd='1' and pb_user='480075';
update SCM_USER_DETAIL set pb_mas_fn_sts='1' where pb_cmp_cd='1' and pb_user='530150'