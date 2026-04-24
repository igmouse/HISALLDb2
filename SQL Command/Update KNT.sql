update fnt_op_keep set fn_amt=0 where pb_cmp_cd='1' and op_hn='2015082874' and op_vt_date='2015-09-02' and recno=29994043 -- fn_amt=19500
--2015007464       fn_amt=24050

OPD;

  select
--  case when a.PH_DOC_TYPE='PAYOPD' then 'จ่าย'  when a.PH_DOC_TYPE='RETOPD' then 'คืน' end as DES
  b.ph_drug_cd,f.ph_tradname --,f.PH_UNIT_DES --,b.ph_dir_des
  ,sum(case when a.PH_DOC_TYPE='PAYOPD'  then (b.ph_pay_qnty*b.ph_pri) else 0 end)-sum(case when a.PH_DOC_TYPE='RETOPD'  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri
  ,sum(case when a.PH_DOC_TYPE='PAYOPD'  then (b.ph_pay_qnty) else 0 end)-sum(case when a.PH_DOC_TYPE='RETOPD'  then (b.ph_RET_qnty) else 0 end) qnty
  from pht_ohreq a,pht_odreq b left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd
  where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO
  and ((a.PH_DOC_TYPE='PAYOPD')or(a.PH_DOC_TYPE='RETOPD'))
  and ((a.PB_REC_CD<>'CANCEL')or(coalesce(a.PB_REC_CD,'')<>''))
  and a.PB_CMP_CD='1' and a.op_vt_date between '2015-01-01' and '2015-01-30' and a.OP_HN='2015000015'
  GROUP BY b.ph_drug_cd,f.ph_tradname,f.PH_UNIT_DES,b.ph_dir_des,a.PH_DOC_TYPE
  order by b.ph_drug_cd,a.PH_DOC_TYPE

  select  b.ph_drug_cd,f.ph_tradname,f.PH_UNIT_DES,b.ph_dir_des
  ,sum((b.ph_pay_qnty-b.ph_ret_qnty) *b.ph_pri) sumpri
  ,sum(b.ph_pay_qnty-b.ph_ret_qnty) as qnty
  from pht_ohreq a,pht_odreq b left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd
  where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO
  and (a.PH_DOC_TYPE='PAYOPD')or(a.PH_DOC_TYPE='RETOPD')
  and ((a.PB_REC_CD<>'CANCEL')or(coalesce(a.PB_REC_CD,'')<>''))
  and (b.ph_pay_qnty-b.ph_ret_qnty)>0
  and a.PB_CMP_CD='1' and a.op_vt_date between '2015-01-01' and '2015-01-30' and a.OP_HN='2015000015'
  GROUP BY b.ph_drug_cd,f.ph_tradname,f.PH_UNIT_DES,b.ph_dir_des,a.PH_DOC_TYPE
  order by b.ph_drug_cd,a.PH_DOC_TYPE

  select *
  from pht_ohreq a,pht_odreq b left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd
  where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO
  and ((a.PB_REC_CD<>'CANCEL')or(coalesce(a.PB_REC_CD,'')<>''))
  and a.PB_CMP_CD='1' and a.op_vt_date between '2015-01-01' and '2015-01-30' and a.OP_HN='2015000015'
  order by b.ph_drug_cd,a.PH_DOC_TYPE



IPD
  select
  case when a.PH_DOC_TYPE='PAYIPD' then '????'  when a.PH_DOC_TYPE='RETIPD' then '???' end as DES
  ,b.ph_drug_cd,f.ph_tradname,f.PH_UNIT_DES,b.ph_dir_des
  ,sum(case when a.PH_DOC_TYPE='PAYIPD'  then (b.ph_pay_qnty*b.ph_pri) else 0 end)-sum(case when a.PH_DOC_TYPE='RETIPD'  then (b.ph_RET_qnty*b.ph_pri) else 0 end) sumpri
  ,sum(case when a.PH_DOC_TYPE='PAYIPD'  then (b.ph_pay_qnty) else 0 end)-sum(case when a.PH_DOC_TYPE='RETIPD'  then (b.ph_RET_qnty) else 0 end) qnty
  from pht_ihreq a,pht_idreq b left join phm_drug f on b.ph_drug_cd =f.ph_drug_cd
  where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO
  and ((a.PH_DOC_TYPE='PAYIPD')or(a.PH_DOC_TYPE='RETIPD'))
  and ((a.PB_REC_CD<>'CANCEL')or(coalesce(a.PB_REC_CD,'')<>''))
  and a.PB_CMP_CD='1' and a.IP_AN='XXXXXX'
  GROUP BY b.ph_drug_cd,f.ph_tradname,f.PH_UNIT_DES,b.ph_dir_des,a.PH_DOC_TYPE
  order by b.ph_drug_cd,a.PH_DOC_TYPE

select * from PBM_CMP

select * from FNT_RECEPT_HEAD where pb_cmp_cd='16' and ip_an='2015000012'

update FNT_RECEPT_HEAD set ar_cd='20150000012' where pb_cmp_cd='16' and ip_an='2015000012' and fn_doc_no in ('2015000495', '2015000558')


select * from FNM_DOCUMENT_TYPE

select * from V_MASTER_BCARTRANSFORM;


select * from syscat.views where viewname='V_MASTER_BCARTRANSFORM'

drop view V_MASTER_BCARTRANSFORM;

CREATE view V_MASTER_BCARTRANSFORM
    (
        ROWORDER,
        PB_CMP_CD,
        FN_CD,
        FN_DOC_TYPE,
        BC_CD,
        BC_DES,
        cb_sts,
        IO_STS,
        sts,
        BC_BOOK_CD
    ) AS
SELECT
    a.ROWORDER,
    a.PB_CMP_CD,
    a.fn_cd,
    --(
--    CASE
--        WHEN FN_DOC_TYPE='001'
--        THEN 'ใบเสร็จรับเงิน'
--        WHEN FN_DOC_TYPE='002'
--        THEN 'ใบแจ้งหนี้'
--        ELSE 'ใบแจ้งค่าใช้จ่าย'
--    END
    FN_DOC_TYPE,
    a.BC_CD,
    b.name1 AS BC_DES,
    (
    CASE
        WHEN a.cb_sts='C'
        THEN 'CREDIT'
        ELSE 'DEBIT'
    END
    ) AS cb_sts,
    (
    CASE
        WHEN a.IO_STS='I'
        THEN 'คนไข้ใน'
        ELSE 'คนไข้นอก'
    END
    ) AS IO_STS,
    sts,
    a.bc_book_cd
FROM BCARTRANSFORM a
LEFT JOIN
    BCCHARTOFACCOUNT b ON(b.code=a.BC_CD and b.pb_cmp_cd=a.pb_cmp_cd)
--WHERE a.sts='Y'
