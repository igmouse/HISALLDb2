drop function f_drug_opd_summery

create function f_drug_opd_summery(ipb_cmp_cd varchar(20), iop_hn varchar(20), iop_vt_date_start date, iop_vt_date_end date)
returns table (PH_DOC_DATE Date, ph_drug_cd varchar(20), ph_tradname varchar(255), PH_UNIT_DES varchar(255), ph_dir_des varchar(255), QNTY double, SUMPRI double)
BEGIN ATOMIC
  --Drug OPD Current Summerry
  return
  (select a.PH_DOC_DATE, b.ph_drug_cd,f.ph_tradname,f.PH_UNIT_DES,b.ph_dir_des
  ,sum(b.ph_pay_qnty-b.ph_ret_qnty) as QNTY
  ,sum((b.ph_pay_qnty-b.ph_ret_qnty)*b.ph_pri) as SUMPRI
  from pht_ohreq a,pht_odreq b left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd
  where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO
  and (a.PH_DOC_TYPE='PAYOPD') and (b.ph_pay_qnty-b.ph_ret_qnty)>0 and f.ph_type_cd  in ('101','W','N3')
  and a.PB_CMP_CD=ipb_cmp_cd
  and a.op_vt_date between iop_vt_date_start and iop_vt_date_end
  and a.OP_HN=iop_hn
  GROUP BY b.ph_drug_cd,f.ph_tradname,f.PH_UNIT_DES,b.ph_dir_des, a.PH_DOC_DATE
  union all
   select a.PH_DOC_DATE, b.ph_drug_cd,f.ph_tradname,f.PH_UNIT_DES,b.ph_dir_des
  ,sum(b.ph_pay_qnty-b.ph_ret_qnty) as QNTY
  ,sum((b.ph_pay_qnty-b.ph_ret_qnty)*b.ph_pri) as SUMPRI
  from pht_ihreq a,pht_idreq b left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd
  where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO
  and (a.PH_DOC_TYPE='PAYIPD') and (b.ph_pay_qnty-b.ph_ret_qnty)>0 and f.ph_type_cd  in ('101','W','N3')
  and a.PB_CMP_CD=ipb_cmp_cd and a.op_vt_date between iop_vt_date_start and iop_vt_date_end and a.OP_HN=iop_hn
  GROUP BY b.ph_drug_cd,f.ph_tradname,f.PH_UNIT_DES,b.ph_dir_des, a.PH_DOC_DATE);
end



select * from table(f_drug_opd_summery('1', '2015000001', date('2015-01-01'), date('2015-03-01'))) as a


drop function f_or_opd_summery;

create function f_or_opd_summery(ipb_cmp_cd varchar(20), iop_hn varchar(20), iop_vt_date_start date, iop_vt_date_end date)
returns table (OR_REQ_DATE date, or_comment_icd10 varchar(2000), or_comment_icd9 varchar(2000))
begin atomic
return
(SELECT
--ptl.op_hn,
--    ptl.op_hn_local AS hn_local,
--    pt.op_hn AS ghn ,
--    ipt_visit.ip_an AS an,
--    ipt_visit.ip_dischr_sts_cd,
--    CASE
--        WHEN oh.or_req_sts='Y'
--        THEN 'ปิดทำการ'
--        ELSE 'N'
--    END AS reqsts,
--    v.op_vt_sts,
--    a.op_asgn_fn_sts,
--    pay.fn_pay_sts,
--    a.op_sts AS AsgnSts,
--    a.op_asgn_sts,
--    pt.op_name,
--    pt.op_sname,
--    pt.op_birth,
--    rtrim(char(year(current timestamp-pt.op_birth)))|| ' ปี ' ||rtrim(char(month(current timestamp-pt.op_birth)))|| ' เดือน ' ||rtrim(char(day(current timestamp-pt.op_birth))) AS Age,
--    pt.pb_pfx_des ,
--    pt.pb_pfx_des||' '||pt.op_name||' '||pt.op_sname AS name,
--    ptl.op_hn_local,
--    oh.OR_ASSIS_NURSE_EM_CD,
--    oh.or_diag_cd ,
--    oh.or_diag_memo,
--    oh.or_time,
--    oh.OR_COMMENT_CD,
--    oh.or_type_sts,
--    oh.OR_CIRCULATE_EM_CD,
--    oh.or_scr_nurse2_em_cd,
--    oh.OR_SCR_NURSE_EM_CD,
--    oh.or_sore_type,
--    oh.PB_CMP_CD,
--    oh.OR_REQ_NO,
--    oh.PB_DEP_CD,
--    oh.PB_DEP_CMP_CD,
--    oh.PB_REQ_TO_DEP_CD,
--    oh.PB_REQ_TO_DEP_CMP_CD,
--    oh.OP_VT_DATE,
--    oh.OP_VT_NO,
--    oh.OP_ASGN_DATE,
--    oh.OP_ASGN_NO,
    oh.OR_REQ_DATE,
--    oh.OR_REQ_TIME,
    --oh.OR_REQ_STS,
--    oh.OP_HN,
--    ipt_visit.IP_AN,
--    oh.IP_RM_CD,
--    oh.FN_PAY_CD,
--    oh.OR_ROOM_CD,
--    oh.OR_ROOM_STS,
--    oh.OR_DATE,
--    oh.OR_TIMEROOM_STRAT,
--    oh.OR_TIMEROOM_STOP,
--    oh.OR_ROOM_PRICE,
--    oh.OR_SUM_PRICE,
--    oh.OR_ONCALL_STS,
--    oh.USER_CD,
--    oh.OR_COMMENT,
--    oh.AUTOTIME,
--    oh.OR_SAVE_STS,
--    oh.OR_STS,
--    oh.DR_CMP_CD,
--    oh.DR_CD,
--    oh.OR_ANES_CD,
--    oh.PB_USER_CREATE,
--    oh.PB_USER_LAST,
--    oh.PB_USER_NOW,
--    oh.OR_TIME_STRAR,
--    oh.OR_TIME_STOP,
    oh.or_comment_icd10,
    oh.or_comment_icd9
    --Char(oh.op_vt_no) AS VtNo,
--    Rtrim(Char(day(oh.op_vt_date)))||'/'||Rtrim(Char(month(oh.op_vt_date)))||'/'||Rtrim(Char(year(oh.op_vt_date)+543)) AS VtDate,
--    Char(oh.op_asgn_no) AS AsgnNo,
--    Rtrim(Char(day(oh.op_asgn_date)))||'/'||Rtrim(Char(month(oh.op_asgn_date)))||'/'||Rtrim(Char(year(oh.op_asgn_date)+543)) AS AsgnDate,
--    Pay.fn_pay_des,
--    Pay.fn_priopd,
--    Pay.fn_priipd,
--    emm.pb_pfx_des||' '||emm.em_name||' '||emm.em_sname AS drname,
--    Depart.pb_dep_des,
--    Cmp.pb_cmp_des,
--    Anes.Or_anes_Des,
--    oh.or_comment_icd10_cd,
--    oh.or_comment_icd9_cd,
--    oh.or_assist_em_cd,
--    oh.or_anes_em_cd,
--    oh.or_sur_em_cd,
--    oh.or_npo_time
FROM ort_head oh
LEFT JOIN
    opt_assign a ON oh.pb_cmp_cd=a.pb_cmp_cd
    AND oh.op_vt_date=a.op_vt_date
    AND oh.OP_VT_NO=a.op_vt_no
    AND oh.OP_ASGN_DATE=a.op_asgn_date
    AND oh.OP_ASGN_NO=a.op_asgn_no
LEFT JOIN
    opt_visit v ON oh.PB_CMP_CD=v.pb_cmp_cd
    AND oh.OP_VT_DATE=v.op_vt_date
    AND oh.OP_VT_NO=v.op_vt_no
LEFT JOIN
    opm_pt pt ON oh.OP_HN=pt.op_hn
LEFT JOIN
    opm_pt_local ptl ON oh.PB_CMP_CD=ptl.pb_cmp_cd
    AND oh.OP_HN=ptl.op_hn
LEFT JOIN
    fnm_pay Pay ON (oh.fn_pay_cd=Pay.fn_pay_cd)
LEFT JOIN
    emm_employee emm ON (oh.Dr_Cd=emm.em_cd)
    AND
    (
        oh.dr_cmp_cd=emm.em_cmp_cd
    )
LEFT JOIN
    pbm_depart Depart ON (oh.pb_dep_cd=Depart.pb_dep_cd)
    AND
    (
        oh.pb_dep_cmp_cd=Depart.pb_dep_cmp_cd
    )
LEFT JOIN
    pbm_cmp cmp ON (oh.pb_cmp_cd=Cmp.pb_cmp_cd)
LEFT JOIN
    orm_anes Anes ON (oh.or_anes_cd=Anes.or_anes_cd)
LEFT JOIN
    ipt_visit ON oh.pb_cmp_cd=ipt_visit.ip_cmp_cd
    AND oh.op_vt_date=ipt_visit.op_vt_date
    AND oh.op_vt_no=ipt_visit.op_vt_no
    AND oh.op_asgn_date=ipt_visit.op_asgn_date
    AND oh.op_asgn_no=ipt_visit.op_asgn_no
WHERE oh.pb_cmp_cd=ipb_cmp_cd and oh.OP_HN=iop_hn
    AND oh.or_req_date between iop_vt_date_start and iop_vt_date_end);
end


select * from ort_head where pb_cmp_cd='1' and op_vt_date='2015-09-09'

select * from table(f_or_opd_summery('1', '2004000752', date('2015-01-09'), date('2015-09-09'))) as a

drop function f_lab_opd_summery;

create function f_lab_opd_summery(ipb_cmp_cd varchar(20), iop_hn varchar(20), iop_vt_date_start date, iop_vt_date_end date)
returns table (lb_req_date date, lb_req_no varchar(20), lb_it_des varchar(250), lb_alpha_val varchar(250))
begin ATOMIC
--select lh.lb_req_date, lr.lb_req_no, lr.lb_grp, lr.lb_cd, lr.lb_it_type, lr.lb_it_des, lr.lb_alpha_val from lbt_head lh
--  left join lbt_detail ld on lh.PB_CMP_CD=ld.pb_cmp_cd and lh.LB_REQ_NO=ld.lb_req_no
--  left join lbt_result lr on ld.PB_CMP_CD=lr.pb_cmp_cd and ld.LB_REQ_NO=lr.lb_req_no and ld.lb_grp=lr.lb_grp and ld.lb_cd=lr.lb_cd
--  where  lh.pb_cmp_cd=ipb_cmp_cd
--  and lh.lb_req_date between iop_vt_date_start and iop_vt_date_end
--  and lh.op_hn=iop_hn and ld.lb_appr_sts='APPROVE'
--  order by lr.PB_CMP_CD ,lr.lb_req_no desc, lr.lb_grp, lr.lb_cd, lr.lb_it_type asc
return (select lh.lb_req_date, lr.lb_req_no, lr.lb_it_des, lr.lb_alpha_val from lbt_head lh
  left join lbt_detail ld on lh.PB_CMP_CD=ld.pb_cmp_cd and lh.LB_REQ_NO=ld.lb_req_no
  left join lbt_result lr on ld.PB_CMP_CD=lr.pb_cmp_cd and ld.LB_REQ_NO=lr.lb_req_no and ld.lb_grp=lr.lb_grp and ld.lb_cd=lr.lb_cd
  where  lh.pb_cmp_cd=ipb_cmp_cd
  and lh.lb_req_date between iop_vt_date_start and iop_vt_date_end
  and lh.op_hn=iop_hn and ld.lb_appr_sts='APPROVE');
  --order by lr.PB_CMP_CD ,lr.lb_req_no desc, lr.lb_grp, lr.lb_cd, lr.lb_it_type asc);
end

select * from table(f_lab_opd_summery('1', '2015085158', date('2015-09-09'), date('2015-09-09'))) as a

drop function f_icd10_opd_summ;

create function f_icd10_opd_summ(ipb_cmp_cd varchar(20), iop_hn varchar(20), iop_vt_date_start date, iop_vt_date_end date)
returns table (op_vt_date date, icd10_diag_cd varchar(20), pb_icd10_des varchar(250))
begin atomic
  return (select distinct a.op_vt_date, a.ICD10_DIAG_CD, b.pb_icd10_des from PBT_OPD_ICD10D a
  left join pbm_icd10 b on(a.ICD10_DIAG_CD=b.pb_icd10_cd)
  where a.pb_cmp_cd=ipb_cmp_cd and a.OP_HN=iop_hn and a.OP_VT_DATE between iop_vt_date_start and iop_vt_date_end and a.ICD10_TYPE=1);
end

select * from table(f_icd10_opd_summ('1', '2015000001', date('2015-01-01'), date('2015-09-09'))) as a

select * from pbm_icd10

select * from PBT_IPD_ICD10D

select * from ipt_visit

drop function f_icd10_ipd_summ;

create function f_icd10_ipd_summ(ipb_cmp_cd varchar(20), iop_hn varchar(20))
returns table (ip_adm_date date, ip_dischr_date date, dod int, icd10_diag_cd varchar(20), pb_icd10_des varchar(250))
begin atomic
  return (select c.ip_adm_date, c.ip_dischr_date, timestampdiff(16, char(c.ip_dischr_date-c.ip_adm_date)) as dod, a.ICD10_DIAG_CD, b.pb_icd10_des from PBT_IPD_ICD10D a
  left join pbm_icd10 b on(a.ICD10_DIAG_CD=b.pb_icd10_cd)
  left join ipt_visit c on(a.PB_CMP_CD=c.ip_cmp_cd and a.IP_AN=c.ip_an)
  where a.pb_cmp_cd=ipb_cmp_cd and c.OP_HN=iop_hn and a.ICD10_TYPE=1 order by c.ip_adm_date desc FETCH FIRST 1 ROW ONLY);
end


select * from table(f_icd10_ipd_summ('1', '2010025685')) as a


select * from LBT_HEAD where pb_cmp_cd='1' and lb_req_date='2015-09-09'


CREATE view OpdCurrSumm
    (
        PB_CMP_CD,
        OP_HN,
        OP_VT_NO,
        OP_VT_DATE,
        OP_ASGN_NO,
        OP_ASGN_DATE,
        DR_DES,
        dep_des,
        RIGTH_DES,
        OP_ASGN_DATETIME,
        PtName,
        op_hn_local_Show,
        op_hn_local,
        op_birth,
        op_birth_show,
        ToDate,
        QRCode,
        op_sex,
        ph_combname,
        op_id_no
    ) AS
SELECT
    a.PB_CMP_CD,
    a.OP_HN,
    a.OP_VT_NO,
    a.OP_VT_DATE,
    a.OP_ASGN_NO,
    a.OP_ASGN_DATE,
    F_DRDES(a.DR_CMP_CD, a.DR_CD) AS DR_DES,
    F_departDES(a.PB_DEP_CMP_CD, a.PB_DEP_CD) AS dep_des,
    F_RIGTHDES(a.FN_PAY_CD) AS RIGTH_DES,
    char(a.OP_ASGN_DATE, local)||' '||char(a.OP_ASGN_TIME, local) AS OP_ASGN_DATETIME,
    b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname AS PtName,
    F_HN_CONVERT(c.op_hn_local) AS op_hn_local_Show,
    c.op_hn_local,
    b.op_birth,
    char(date(b.op_birth), local) AS op_birth_show,
    current date AS ToDate,--b.pb_pfx_des, b.op_name, b.op_sname
    FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 16) AS QRCode,
    b.op_sex,
    f_allergy1(a.op_hn) as ph_combname,
    b.op_id_no
FROM OPT_ASSIGN a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(a.PB_CMP_CD=c.PB_CMP_CD
    AND a.OP_HN=c.op_hn)


select * from syscat.views where viewname='ASSIGNSLIP1'




select * from table(f_lab_opd_summery('1', '2005039565', date('2015-06-19 00:00:00'), date('2015-08-19 00:00:00'))) as a


select PB_DEP_CD, PB_DEP_DES from PBM_DEPART where pb_dep_cmp_cd='1' and pb_dep_sts='W'


select * from table(f_icd10_ipd_summ('1', '2000018702')) as a order by a.ip_adm_date desc


select * from PBM_DEPART where pb_dep_cmp_cd='1' and pb_dep_sts='W' order by pb_dep_cd

select * from EMM_EMPLOYEE where em_type='D' and em_dr_licno<>''

select em_dr_licno, (pb_pfx_des||' '||em_name||'  '||em_sname) as ptname  from EMM_EMPLOYEE where em_type='D' and em_dr_licno<>''
and em_cmp_cd='1' and substr(em_dr_licno, 1, 1) IN ('ว', 'ท') and length(em_dr_licno)>=3 order by em_dr_licno

select em_dr_licno, (em_name||'  '||em_sname) as ptname  from EMM_EMPLOYEE where em_type='D' and em_dr_licno<>''
and em_cmp_cd='1' and substr(em_dr_licno, 1, 1) IN ('ว', 'ท') and length(em_dr_licno)>=3 order by em_dr_licno

where pb_dep_cmp_cd='1' and pb_dep_sts='W' order by pb_dep_cd

select * from ipd_claim_p1_uc where an='2015007155' and pb_cmp_cd='1' and fn_doc_no='2015151365' --and fn_doc_type='002' and fn_doc_no='2015151365'


CREATE function f_drug_opd_summery
    (
        ipb_cmp_cd varchar(20),
        iop_hn varchar(20),
        iop_vt_date_start date,
        iop_vt_date_end date
    )
    returns table
    (
        PH_DOC_DATE Date,
        ph_drug_cd varchar(20),
        ph_tradname varchar(255),
        PH_UNIT_DES varchar(255),
        ph_dir_des varchar(255),
        QNTY double,
        SUMPRI double
    )
    BEGIN ATOMIC
    --Drug OPD Current Summerry
    return
    (
    SELECT
        a.PH_DOC_DATE,
        b.ph_drug_cd,
        f.ph_tradname,
        f.PH_UNIT_DES,
        b.ph_dir_des ,
        sum(b.ph_pay_qnty-b.ph_ret_qnty) AS QNTY ,
        sum((b.ph_pay_qnty-b.ph_ret_qnty)*b.ph_pri) AS SUMPRI
    FROM pht_ohreq a,
        pht_odreq b
    LEFT JOIN
        phm_drug f ON b.ph_drug_cd =f.ph_drug_cd
    WHERE a.PB_CMP_CD=b.PB_CMP_CD
        AND a.PB_DEP_CD=b.PB_DEP_CD
        AND a.PH_DOC_TYPE=b.PH_DOC_TYPE
        AND a.PH_DOC_NO=b.PH_DOC_NO
        AND
        (
            a.PH_DOC_TYPE='PAYOPD'
        )
        AND
        (
            b.ph_pay_qnty-b.ph_ret_qnty
        )
        >0
        AND f.ph_type_cd in ('101','W','N3')
        AND a.PB_CMP_CD=ipb_cmp_cd
        AND a.op_vt_date BETWEEN iop_vt_date_start AND iop_vt_date_end
        AND a.OP_HN=iop_hn
    GROUP BY b.ph_drug_cd,
        f.ph_tradname,
        f.PH_UNIT_DES,
        b.ph_dir_des,
        a.PH_DOC_DATE
    UNION ALL
    SELECT
        a.PH_DOC_DATE,
        b.ph_drug_cd,
        f.ph_tradname,
        f.PH_UNIT_DES,
        b.ph_dir_des ,
        sum(b.ph_pay_qnty-b.ph_ret_qnty) AS QNTY ,
        sum((b.ph_pay_qnty-b.ph_ret_qnty)*b.ph_pri) AS SUMPRI
    FROM pht_ihreq a,
        pht_idreq b
    LEFT JOIN
        phm_drug f ON b.ph_drug_cd =f.ph_drug_cd
    WHERE a.PB_CMP_CD=b.PB_CMP_CD
        AND a.PB_DEP_CD=b.PB_DEP_CD
        AND a.PH_DOC_TYPE=b.PH_DOC_TYPE
        AND a.PH_DOC_NO=b.PH_DOC_NO
        AND
        (
            a.PH_DOC_TYPE='PAYIPD'
        )
        AND
        (
            b.ph_pay_qnty-b.ph_ret_qnty
        )
        >0
        AND f.ph_type_cd in ('101','W','N3')
        AND a.PB_CMP_CD=ipb_cmp_cd
        AND a.op_vt_date BETWEEN iop_vt_date_start AND iop_vt_date_end
        AND a.OP_HN=iop_hn
    GROUP BY b.ph_drug_cd,
        f.ph_tradname,
        f.PH_UNIT_DES,
        b.ph_dir_des,
        a.PH_DOC_DATE
    )
    ;
end



select * from syscat.functions where funcname='F_DRUG_OPD_SUMMERY'


select distinct ph_drug_cd, ph_tradname, ph_dir_des from table(f_drug_opd_summery('1', '2010022130', date('2014-11-01 00:00:00'), date('2015-02-01 00:00:00'))) as a order by a.PH_DRUG_CD desc

select distinct ph_drug_cd, ph_tradname, ph_dir_des from table(f_drug_opd_summery('1', '2010022130', date('2014-11-01 00:00:00'), date('2015-02-01 00:00:00'))) as a order by a.PH_DRUG_CD desc

select distinct  from table(f_icd10_ipd_summ('1', '2010022130')) as a order by a.ip_adm_date desc

select distinct a.icd10_diag_cd, a.pb_icd10_des from table(f_icd10_opd_summ('1', '2010022130', date('2014-11-01 00:00:00'), date('2015-02-01 00:00:00'))) as a order by a.icd10_diag_cd --desc

select fn_pay_cd, fn_pay_des from FNM_PAY order by fn_pay_cd

create table m_Customer(
  id bigint identify(1, 1) primary key,
  pfx varchar(20) default '',
  fname varchar(20) default '',
  sname varchar(20) default '',
)

create table m_account(
  id bigint identify(1, 1) primary key,
  fname varchar(20) default '',
  sname varchar(20) default '',
)

create table t_account(
  id bigint identify(1, 1) primary key,
  customer_id bigint,
  account_id bigint
)


select * from FNT_IP_KEEP where pb_cmp_cd='2' and ip_an='2011000258' and fn_trn_date='2017-03-25'

select * from FNT_IP_KEEP where pb_cmp_cd='2' and ip_an='2011000258' and fn_trn_date='2017-03-25' and recno=10713168

select * from FNT_IP_KEEP where pb_cmp_cd='2' and ip_an='2011000258' and  recno=10603429

update FNT_RECEPT_DETAIL_IPD set ref_rec_no=10713168 where idx_no=23494339

select sum(fn_pay) from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='2' and ip_an='2011000258' and fn_doc_no='2017002537' and fn_doc_type='001' and fn_pay<>0

select sum(fn_pay) from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='2' and ip_an='2011000258' and fn_doc_no='2017002537' and fn_doc_type='001' and fn_pay<>0

select * from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='2' and ip_an='2011000258' and fn_doc_no='2017002537' and fn_doc_type='001' and fn_pay<>0 and fn_cd='120106'

select * from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='2' and ip_an='2011000258' and fn_doc_no='2017002537' and fn_doc_type='001' and fn_pay<>0

select * from fin_ip_balanced_m where pb_cmp_cd='2' and ip_an='2011000258' and fn_cd='120106'

select * from FNT_IP_KEEP where pb_cmp_cd='2' and ip_an='2011000258' and fn_trn_date='2017-03-25'


23494341

23494339



fin_ip_balanced_m


select * from FNT_IP_KEEP where pb_cmp_cd='2' and ip_an='2011000258' and fn_trn_date='2017-03-25' and recno=10713168

select * from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='2' and ip_an='2011000258' and fn_doc_no='2017002537' and fn_doc_type='001' and fn_pay<>0 and fn_cd='120106'

select * from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='2' and ip_an='2011000258' and fn_doc_no='2017002537' and fn_doc_type='001' and fn_pay<>0


select * from syscat.views where viewname='FIN_IP_BALANCED_M'


select * from

CREATE view fin_ip_balanced_m
    (
        recno,
        pb_cmp_cd,
        ip_an,
        op_hn,
        fn_cd,
        fn_desthi,
        fn_trn_date,
        fn_trn_time,
        fn_expgrp1_cd,
        fn_expgrp1_des,
        fn_amt_pay,
        fn_servchr_amt_pay,
        fn_disc_amt_pay,
        fn_paid,
        fn_balanced,
        pb_dep_cd,
        pb_dep_des,
        dr_cd,
        dr_des,
        df_cd,
        dr_cmp_cd,
        df_des,
        dr_wrk_type,
        df_amt,
        pb_now
    ) AS
SELECT
    a.recno,
    a.pb_cmp_cd,
    a.ip_an,
    a.op_hn,
    b.fn_cd,
    b.fn_desthi,
    a.fn_trn_date,
    a.fn_trn_time,
    b.fn_expgrp1_cd,
    c.fn_expgrp1_des,
    a.fn_amt AS fn_amt_pay,
    a.fn_servchr_amt AS fn_servchr_amt_pay,
    a.fn_disc_amt AS fn_disc_amt_pay,
    (
    SELECT
        (
        CASE
            WHEN sum(fn_pay+fn_disc_amt) is null
            THEN 0.00
            ELSE sum(fn_pay+fn_disc_amt)
        END
        )
    FROM fnt_recept_detail_ipd
    WHERE ref_rec_no=a.recno
        AND fn_sts<>'CANCEL'
    ) AS fn_paid,
    ((a.fn_amt+a.fn_servchr_amt-a.fn_disc_amt)-
    (
        (
        SELECT
            (
            CASE
                WHEN sum(fn_pay+fn_disc_amt) is null
                THEN 0.00
                ELSE sum(fn_pay+fn_disc_amt)
            END
            )
        FROM fnt_recept_detail_ipd
        WHERE ref_rec_no=a.recno
            AND fn_sts<>'CANCEL'
        )
    )
    ) AS fn_balanced,
    a.pb_dep_cd,
    d.pb_dep_des,
    a.dr_cd,
    (f.pb_pfx_des||' '||f.em_name||' '||f.em_sname) AS dr_des,
    a.df_cd,
    a.dr_cmp_cd,
    e.df_des,
    a.dr_wrk_type,
    a.df_amt,
    a.pb_now
FROM fnt_ip_keep a
LEFT JOIN
    ipt_visit g ON(g.ip_cmp_cd=a.pb_cmp_cd
    AND g.ip_an=a.ip_an)
LEFT JOIN
    fnm_code b ON(b.fn_cd=a.fn_cd)
LEFT JOIN
    fnm_expend_grp1 c ON(c.fn_expgrp1_cd=b.fn_expgrp1_cd)
LEFT JOIN
    pbm_depart d ON(d.pb_dep_cd=a.pb_dep_cd
    AND d.pb_dep_cmp_cd=a.pb_dep_cmp_cd)
LEFT JOIN
    emm_employee f ON(f.em_cmp_cd=a.dr_cmp_cd
    AND f.em_cd=a.dr_cd
    AND f.em_type='D')
LEFT JOIN
    dfm_code e ON(e.df_cd=a.df_cd)


select sum(b.fn_paid_amt) as amount from FNT_RECEPT_HEAD a
left join FNT_RECEPT_DETAIL b on (a.PB_CMP_CD=b.PB_CMP_CD and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_TYPE=b.FN_DOC_TYPE)
where a.pb_cmp_cd='1' and a.fn_doc_date between '2017-01-01' and '2017-01-31' and a.fn_doc_type='001'