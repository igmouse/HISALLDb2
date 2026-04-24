select * from V_CHADETAIL where pb_cmp_cd='1' and fn_doc_no='2013171224' and fn_doc_type='003'

select * from V_CHADETAIL where pb_cmp_cd='1' and fn_doc_no='2013029089' and fn_doc_type='002'

select * from V_CHADETAIL where pb_cmp_cd='1' and op_hn_local='2013012821' and op_vt_date='2013-10-01' and op_vt_no=163 and op_asgn_date='2013-10-01' and op_asgn_no=227


select * from syscat.views where viewname='V_CHAD_F13_NEW'

select * from PHM_DRUG


select * from fnt_op_keep  where pb_cmp_cd='1' and op_vt_date='2013-10-10'

select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2003019341'

select * from FNT_RECEPT_HEAD where 2003019341

drop function f_Change_citem

create function f_Change_citem(chage varchar(20))
returns varchar(20)
BEGIN ATOMIC
    declare result varchar(20) default '';
    set result = (case
           when chage='21' then '02'
           when chage='61' then '06'
           when chage='71' then '07'
           when chage='81' then '08'
           when chage='91' then '09'
           when chage='A1' then '10'
           when chage='D1' then '13'
           when chage='E1' then '14'
           when chage='31' then '03'
           when chage='51' then '05'
           when chage='H1' then '18'
           when chage='C1' then '12'
           when chage='J1' then '12'
           end);
           
    return  result;
end


drop view V_OTHER_CHADETAIL

CREATE view V_OTHER_CHADETAIL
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
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    s.op_hn_local,
    a.op_asgn_date,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    g.fn_changeitem_cd as chageitem,
    f_Change_citem(g.fn_changeitem_cd) as fn_chageitem_cd,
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
    f.pb_req_cd AS itemcode--,
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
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
    --and g.fn_changeitem_cd<>'31'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
   -- AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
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
    f.pb_req_cd
    --    f.pb_req_type,
    --  f.fn_ref_no





select * from V_CHADETAIL where pb_cmp_cd='1' and op_hn_local='2012101161' and op_vt_date='2013-10-01' and op_vt_no=577 and op_asgn_date='2013-10-01' and op_asgn_no=705

select * from V_CHADETAIL where pb_cmp_cd='1' and  fn_doc_no='2013028551' and  fn_doc_type='002'

select * from V_CHADETAIL where pb_cmp_cd='1' and  fn_doc_no='2013028564' and  fn_doc_type='002';

select * from V_CHADETAIL where pb_cmp_cd='1' and  fn_doc_no='2013028509' and  fn_doc_type='002';

select * from V_CHADETAIL where pb_cmp_cd='1' and  fn_doc_no='2013028680' and  fn_doc_type='002';

select * from V_CHADETAIL where pb_cmp_cd='1' and  fn_doc_no='2013028680' and  fn_doc_type='002'

select * from PBT_OPD_ICD10H where pb_cmp_cd='1' and op_vt_date='2013-10-01'

 select dr_lic_no('1', ICD10_DR_CD) as lic_dr
 from PBT_OPD_ICD10H
 where pb_cmp_cd='1'
 and op_hn=''
 and op_vt_date=" + selected.VisitDate.ToSQL()
 and op_vt_no=" + selected.VisitNumber.ToSQL()
 and op_asgn_date=" + selected.AssignDate.ToSQL()
 and op_asgn_no=" +selected.AssignNumber.ToSQL();
                                      
select * from pbm_cmp

select * from pbm_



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
        price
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
    sum(f.fn_amt)/sum(f.pb_req_qty) as price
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
    a.fn_pay_sts=''
    --AND a.FN_DOC_TYPE='002'
    --AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
    --and a.FN_DOC_NO='2013028933'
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
    q.PH_drug_oppp


select * from syscat.views where viewname='SEARCH_OPREFER1'

drop view search_oprefer1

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
        WHEN b.op_sex='ชาย'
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
    AND a.FN_PAY_STS<>'CANCEL'
    --AND a.ar_cd='480389' --and a.OP_VT_DATE='2012-09-24'
    --AND d.fn_pay_cd2='U' --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no
    
select * from opt_assign where pb_cmp_cd='1' and op_vt_date='2013-10-16' and op_hn='2013005822'


select * from IPT_VISIT where ip_cmp_cd='1' and op_vt_date='2013-10-16' and op_hn='2013005822'

select * from syscat.views where viewname='SEARCH_OPREFER1'

select * from opt_assign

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
        WHEN b.op_sex='ชาย'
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


select * from opm_pt_local where pb_cmp_Cd='1' and op_hn_local='2009008726'

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2009016461' and op_vt_date='2013-10-01'

select * from opt_visit where pb_cmp_cd='1' and op_vt_date='2013-12-16' and op_vt_no=746

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_vt_date='2013-12-16' and op_vt_no=746

select * from PBM_DEPART where pb_dep_cmp_cd='1' and pb_dep_cd='332'

select * from PBM_DEPART where pb_dep_cmp_cd='1' and pb_dep_cd='850'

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
    --g.ip_an,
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
--LEFT JOIN
--    IPT_VISIT G ON(G.IP_CMP_CD=A.PB_CMP_CD
--    AND G.OP_HN=A.OP_HN
--    AND G.OP_VT_NO=A.OP_VT_NO
--    AND G.OP_VT_DATE=A.OP_VT_DATE)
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
where a.pb_cmp_cd='1' and a.OP_HN='2013013773' and a.OP_VT_DATE='2013-12-16'


select * from ipt_visit where ip_cmp_cd='1' and op_hn='2013013773'

delete from  ipt_visit where ip_cmp_cd='1' and ip_an='2013010350'


SELECT
    *
FROM "Opt_document_media"

select * from opm_type


select * from "DocumentTopic"

select * from "DocumentInfo"







alter table "Opt_document_media" add TypeId varchar(20) default ''

alter table "Opt_document_media" drop column TypeId

alter column "Opt_document_media"

alter table "Opt_document_media" add Version int default 0


select * from syscat.tables where tabname like '%OPT%'


SELECT
    dr_lic_no('1', a.ICD10_DR_CD) AS lic_dr,
    fn_clinic_nhso(b.PB_DEP_CD) AS PB_DEP_CD
FROM PBT_OPD_ICD10H a
LEFT JOIN
    opt_assign b ON(a.pb_cmp_cd=b.pb_cmp_cd
    AND a.op_hn=b.op_hn
    AND a.op_vt_date=b.op_vt_date
    AND a.op_vt_no=b.op_vt_no
    AND a.op_asgn_date=b.op_asgn_date
    AND a.op_asgn_no=b.op_asgn_no)
WHERE a.pb_cmp_cd='1'
    AND a.op_hn='2011010556'
    AND a.op_vt_date='2013-10-28'
    AND a.op_vt_no=299
    AND a.op_asgn_date='2013-10-28'
    AND a.op_asgn_no=364
    
select * from PBM_CMP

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
    (a.OP_NAME_ENG||'  '||a.OP_SNAME_ENG) as PT_NAME_ENG,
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
left join pbm_cmp q on(q.pb_cmp_cd=b.pb_cmp_cd)


select * from V_OTHER_CHADETAIL where pb_cmp_cd='1' and  fn_doc_no='2013035621' and  fn_doc_type='002' order by fn_chageitem_cd


SELECT
    dr_lic_no('1', a.ICD10_DR_CD) AS lic_dr,
    fn_clinic_nhso(b.PB_DEP_CD) AS PB_DEP_CD
FROM PBT_OPD_ICD10H a
LEFT JOIN
    opt_assign b ON(a.pb_cmp_cd=b.pb_cmp_cd
    AND a.op_hn=b.op_hn
    AND a.op_vt_date=b.op_vt_date
    AND a.op_vt_no=b.op_vt_no
    AND a.op_asgn_date=b.op_asgn_date
    AND a.op_asgn_no=b.op_asgn_no)
WHERE a.pb_cmp_cd='1'
    AND a.op_hn='2002012172'
    AND a.op_vt_date='2013-12-06'
    AND a.op_vt_no=251
    AND a.op_asgn_date='2013-12-06'
    AND a.op_asgn_no=301
    
    
SELECT
    ICD10_DIAG_CD,
    ICD10_TYPE
FROM PBT_OPD_ICD10D
WHERE pb_cmp_cd='1'
    AND op_hn='2002012172'
    AND op_vt_date='2013-12-06'
    AND op_vt_no=251
    AND op_asgn_date='2013-12-06'
    AND op_asgn_no=301
ORDER BY ICD10_TYPE

select * from opt_assign where op_hn='2003016253' and pb_cmp_cd='1' and op_vt_date='2014-01-07'

update opt_assign set op_asgn_fn_sts='' where op_hn='2003016253' and pb_cmp_cd='1' and op_vt_date='2014-01-07'


select * from PBM_ICD10 where pb_icd10cd_old<>''

select * from PBM_ICD9

select * from PBM_ICD10 where pb_icd10_grp_cd=''




select 'update PBM_ICD10 set pb_icd10cd_old='''||pb_icd10cd_old||''' where pb_icd10_cd='''||pb_icd10_cd||''' go' from PBM_ICD10 where pb_icd10cd_old<>''

select 'update PBM_ICD9 set pb_icd9cd_old='''||pb_icd9cd_old||''' where pb_icd9_cd='''||pb_icd9_cd||''' go' from PBM_ICD9 where pb_icd9cd_old<>''


select pb_cmp_cd, pb_cmp_des from PBM_CMP order by pb_cmp_id

select * from opm_pt_local

select op_hn from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2013000001'

select * from prt_reg_opd where pb_cmp_cd='1' and op_hn_local='2013000001'

select * from PBM_CMP