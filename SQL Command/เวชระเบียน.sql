select * from opm_pt_local where pb_cmp_cd='1' and op_hn = '2004030314'


01019200603647118111208911811121072OLAB|2018098475|B01|B003

select length('01019200603647118111208911811121072') xx from sysibm.sysdummy1


OLAB|2018097186|B01|B001

a   01019200603647118111208911811121072
b   OLAB
c   2018097186
d   B01|B001

select * from opt_document_media where type_id = 019

SELECT
  NAME,
  COLTYPE,
  LENGTH,
  SCALE
FROM
  SYSIBM.SYSCOLUMNS
WHERE
  TBNAME =  'OPT_DOCUMENT_MEDIA'
  
  
  
01019200603647118111208911811121072OLAB|2018098475|B01|B003


select * from opm_pt_implant



select '38 ปี 10 เดือน 13 วัน' as Ages, '1' as Assign_No, '1' AssignNoReal, 'ประกันสังคม' as Pay_des,a.*
from AssignSlip1 a
where a.pb_cmp_cd='1' and a.op_hn='2004030314' and a.op_vt_no=1 and a.op_vt_date='2018-11-13 00:00:00'
and a.op_asgn_no=1 and a.op_asgn_date='2018-11-13 00:00:00'




select * from OPT_VISIT where pb_cmp_cd='1' and op_vt_date='2018-11-15';


select * from scm_user



select * from pbm_pfx order by pb_pfx_des

select * from PBM_CTRL_DETAIL

select * from PBM_CTRL_DETAIL where pb_cmp_cd='1' and pb_run_cd like '%VISIT%'

update PBM_CTRL_DETAIL set pb_run_no=2000 where pb_cmp_cd='1' and pb_run_cd='VISIT';

select * from PBM_CTRL_DETAIL where pb_cmp_cd='1' and pb_run_cd like '%ASSIGN%'

update PBM_CTRL_DETAIL set pb_run_no=2000 where pb_cmp_cd='1' and pb_run_cd='ASSIGN';


v_sum_finance_asgn

SELECT
    sum(fn_paid_amt)
FROM v_sum_finance_asgn
WHERE pb_cmp_cd='1'
    AND ar_cd='610624'
    AND fn_doc_type='002'
    AND OP_ASGN_DATE BETWEEN '2019-03-01 00:00:00' AND '2019-05-31 00:00:00'
ORDER BY ar_cd,
    op_asgn_date,
    fn_doc_type
    
    
SELECT
    sum(fn_paid_amt) AS fn_paid_amt
FROM v_sum_finance_asgn
WHERE pb_cmp_cd='1'
    AND ar_cd='610624'
    AND fn_doc_type='002'
    AND OP_ASGN_DATE BETWEEN '2019-03-01 00:00:00' AND '2019-05-31 00:00:00'


                                         SELECT * FROM PBM_TOKEN




SELECT
    a.fn_doc_date,
    a.pb_cmp_cd,
    a.op_hn,
    l.op_hn_local,
    a.ip_an,
    a.fn_doc_no,
    d.ip_adm_date,
    d.ip_adm_time,
    a.fn_doc_type,
    x.fn_doc_des,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS pt_name,
    (f.pb_pfx_des||' '||f.em_name||' '||f.em_sname) AS now_name,
    (h.firstname||' '||h.name2||' '||h.code) AS ar,
    k.fn_pay_des,
    s.pb_cmp_des,
    (s.pb_cmp_addr1||' '||s.pb_cmp_addr2) AS pb_cmp_addr,
    '( One Hundred
    AND Twenty Seven Thousand
    AND Sixty Four Baht )' AS CurStr,
    'Miss. . .' AS user_name,
    (g.pb_pfx_des||' '||g.em_name||' '||g.em_sname||' ['||g.em_cd||']') AS DR_DES,
    a.fn_pay_sts,
    (v.pb_pfx_des||' '||v.em_name||' '||v.em_sname) AS fn_user,
    a.pb_now,
    h.billaddress,
    x.PB_DEP_DES,
    d.IP_ADM_TO_RM,
    d.ip_dischr_date,
    d.ip_dischr_time,
    a.pb_now,
    (
    CASE
        WHEN (d.ip_dischr_date-d.ip_adm_date)=0
        THEN 1
        ELSE timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date))
    END
    ) AS hos_date,
    d.ip_misc_memo,
    b.op_id_no,
    h.taxno,
    GetUser(a.pb_cmp_cd, a.op_sale) AS sale
FROM fnt_recept_head a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local l ON(l.op_hn=a.op_hn
    AND l.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    fnm_document_type x ON(x.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    ipt_visit d ON(d.ip_cmp_cd=a.pb_cmp_cd
    AND d.op_hn=a.op_hn
    AND d.ip_an=a.ip_an)
LEFT JOIN
    emm_employee f ON(f.em_cmp_cd=a.pb_cmp_cd
    AND f.em_cd=a.pb_user_now)
LEFT JOIN
    bcar h ON(h.code=a.ar_cd)
LEFT JOIN
    fnm_pay k ON(k.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    pbm_cmp s ON(s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    emm_employee g ON(g.em_cmp_cd=d.ip_cmp_cd
    AND g.em_cd=d.ip_att_dr1)
LEFT JOIN
    scm_user_detail u ON(u.pb_user=a.pb_user_now
    AND u.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    emm_employee v ON(v.em_cmp_cd=u.pb_cmp_cd
    AND v.em_cd=u.em_cd)
LEFT JOIN
    pbm_depart x ON(x.PB_DEP_CD=d.IP_ADM_TO_WARD
    AND x.PB_DEP_CMP_CD=a.pb_cmp_cd)
WHERE a.pb_cmp_cd='1'
    AND a.fn_doc_no='2019024719'
    AND a.fn_doc_type='001'
ORDER BY a.fn_doc_no