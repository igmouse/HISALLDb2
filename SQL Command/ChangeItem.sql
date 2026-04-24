select * from FNM_EXPEND_GRP1

create table fnm_changeItem
(
       pb_rec_no           bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       fn_changeitem_cd    varchar(20) not null,
       fn_changeitem_des    varchar(250) not null,
       pb_user_create       varchar(20) default '',
       pb_user_last       varchar(20) default '',
       pb_user_now       varchar(20) default '',
       pb_now            timestamp default current timestamp
)

select * from fnm_code

alter table fnm_code add fn_changeitem_cd varchar(20) default ''


select * from fnm_changeItem

select '11583' as hcode, '' as provider, em_dr_licno as registerno,  '01' as council, '' as PID, em_name as FNAME,
em_sname as SNAME, '01' as providertype from EMM_EMPLOYEE where em_type='D' --and em_paytype='B'
and em_cmp_cd='1' and em_dr_licno<>''

select * from FNT_RECEPT_HEAD where pb_cmp_cd ='2' and op_hn='2006036251' and op_vt_date='2013-10-05'

select '11583' as HCODE, fn_changeitem_cd as item_type, fn_code as item_code, fn_des as item_descr, unit from fnm_code

select * from FNT_RECEPT_DETAIL where pb_cmp_cd ='2' and fn_doc_no='2013024041' and fn_doc_type='003' and fn_cd='111200'

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd ='2' and fn_doc_no='2013024041' and fn_doc_type='003' and fn_cd='111200'

update FNT_RECEPT_DETAIL set fn_paid_amt=50 where pb_cmp_cd ='2' and fn_doc_no='2013024041' and fn_doc_type='003' and fn_cd='111200'

select * from LBM_CODE
select * from LBM_PRI

select * from SVM_PRI

update FNT_RECEPT_DETAIL_OPD set fn_pay=50, fn_disc_amt=0 where pb_cmp_cd ='2' and fn_doc_no='2013024041' and fn_doc_type='003' and fn_cd='111200'



SELECT OPT_ASSIGN.PB_CMP_CD,OPM_PT_LOCAL.OP_HN_LOCAL,OPT_ASSIGN.OP_ASGN_DATE, fn_clinic_nhso(OPT_ASSIGN.PB_DEP_CD) as OP_DEP,  OPT_ASSIGN.OP_ASGN_NO, PBT_OPD_ICD9.ICD9_DIAG_CD, OPM_PT.OP_ID_NO  From  DB2ADMIN.OPM_PT OPM_PT  INNER JOIN DB2ADMIN.PBT_OPD_ICD9 PBT_OPD_ICD9 ON OPM_PT.OP_HN = PBT_OPD_ICD9.OP_HN INNER JOIN DB2ADMIN.OPT_ASSIGN OPT_ASSIGN ON PBT_OPD_ICD9.PB_CMP_CD = OPT_ASSIGN.PB_CMP_CD AND PBT_OPD_ICD9.OP_VT_NO = OPT_ASSIGN.OP_VT_NO AND PBT_OPD_ICD9.OP_VT_DATE = OPT_ASSIGN.OP_VT_DATE AND PBT_OPD_ICD9.OP_ASGN_DATE = OPT_ASSIGN.OP_ASGN_DATE AND PBT_OPD_ICD9.OP_ASGN_NO = OPT_ASSIGN.OP_ASGN_NO AND PBT_OPD_ICD9.OP_HN = OPT_ASSIGN.OP_HN  INNER JOIN DB2ADMIN.OPM_PT_LOCAL OPM_PT_LOCAL ON OPT_ASSIGN.OP_HN=OPM_PT_LOCAL.OP_HN and OPM_PT_LOCAL.pb_cmp_cd=OPT_ASSIGN.pb_cmp_cd  Where OPT_ASSIGN.OP_ASGN_DATE BETWEEN '2013-10-01' AND '2013-10-01'  AND OPT_ASSIGN.PB_CMP_CD ='1'  AND (OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD= '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?%' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?'  OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = '??'  OR OPT_ASSIGN.FN_PAY_CD = '??' OR OPT_ASSIGN.FN_PAY_CD = '??' OR OPT_ASSIGN.FN_PAY_CD = '?' OR OPT_ASSIGN.FN_PAY_CD = 'L'  OR OPT_ASSIGN.FN_PAY_CD = 'K' OR OPT_ASSIGN.FN_PAY_CD = 'J' OR OPT_ASSIGN.FN_PAY_CD = 'F' OR OPT_ASSIGN.FN_PAY_CD = 'C'  OR OPT_ASSIGN.FN_PAY_CD = 'B' OR OPT_ASSIGN.FN_PAY_CD = '18' OR OPT_ASSIGN.FN_PAY_CD = '17' OR OPT_ASSIGN.FN_PAY_CD = '16'  OR OPT_ASSIGN.FN_PAY_CD = '15' OR OPT_ASSIGN.FN_PAY_CD = '14' OR OPT_ASSIGN.FN_PAY_CD = '12' OR OPT_ASSIGN.FN_PAY_CD = '13'  OR OPT_ASSIGN.FN_PAY_CD = 'M' OR OPT_ASSIGN.FN_PAY_CD = 'N') ORDER BY OPT_ASSIGN.OP_ASGN_DATE, OPT_ASSIGN.OP_ASGN_NO

drop function GetORSumLab;

create function GetORSumLab(company varchar(20), vtDate date, vtNO int, asngdate date, asgnNo int)
RETURNS double
LANGUAGE SQL
READS SQL DATA
NO EXTERNAL ACTION
DETERMINISTIC
BEGIN ATOMIC
   declare rFloat double;
    set  rFloat=0;
    set rFloat=(select sum(ld.lb_pri)	from lbt_head lh
	inner join lbt_detail ld on lh.PB_CMP_CD=ld.pb_cmp_cd and lh.LB_REQ_NO=ld.lb_req_no
	and coalesce(lh.PB_REC_CD,'') <> 'CANCEL' and coalesce(ld.pb_rec_cd,'')<>'CANCEL'
	where lh.PB_CMP_CD=company
	and lh.OP_VT_DATE=vtDate
	and lh.OP_VT_NO=vtNO
	and lh.OP_ASGN_DATE=asngdate
	and lh.OP_ASGN_NO=asgnNo);
   if (rFloat is null) then
    set rFloat=0;
  end if;
   RETURN rFloat;

end

drop function  GetORSumXRAY

create function  GetORSumXRAY(company varchar(20), vtDate date, vtNO int, asngdate date, asgnNo int)
RETURNS double
LANGUAGE SQL
READS SQL DATA
NO EXTERNAL ACTION
DETERMINISTIC
BEGIN ATOMIC
   declare rFloat double;
    set  rFloat=0;
    set rFloat=(select sum(ld.xr_pri)	from xrt_head lh
	inner join xrt_detail ld on lh.PB_CMP_CD=ld.pb_cmp_cd and lh.XR_REQ_NO=ld.xr_req_no
	and coalesce(lh.PB_REC_CD,'') <> 'CANCEL' and coalesce(ld.pb_rec_cd,'')<>'CANCEL'
	where lh.PB_CMP_CD=company
	and lh.OP_VT_DATE=vtDate
	and lh.OP_VT_NO=vtNO
	and lh.OP_ASGN_DATE=asngdate
	and lh.OP_ASGN_NO=asgnNo);
   if (rFloat is null) then
    set rFloat=0;
  end if;
   RETURN rFloat;

end

drop function  GetORSumService

create function  GetORSumService(company varchar(20), vtDate date, vtNO int, asngdate date, asgnNo int)
RETURNS double
LANGUAGE SQL
READS SQL DATA
NO EXTERNAL ACTION
DETERMINISTIC
BEGIN ATOMIC
   declare rFloat double;
    set  rFloat=0;
    set rFloat=(select sum(ld.sv_pri)
	from svt_head lh
	inner join svt_detail ld on lh.PB_CMP_CD=ld.pb_cmp_cd and lh.sv_REQ_NO=ld.sv_req_no
	and coalesce(lh.PB_REC_CD,'') <> 'CANCEL' and coalesce(ld.pb_rec_cd,'')<>'CANCEL'
	where lh.PB_CMP_CD=company
	and lh.OP_VT_DATE=vtDate
	and lh.OP_VT_NO=vtNO
	and lh.OP_ASGN_DATE=asngdate
	and lh.OP_ASGN_NO=asgnNo);
   if (rFloat is null) then
    set rFloat=0;
  end if;
   RETURN rFloat;

end



select GetORSumLab(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date,op_asgn_no )+value(GetORSumXRAY(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date,op_asgn_no ), 0)+GetORSumService(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date,op_asgn_no ) from ort_head where pb_cmp_Cd='1' and op_vt_date='2013-11-05' and op_vt_no=222;
select GetORSumXRAY(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date,op_asgn_no ) from ort_head where pb_cmp_Cd='1' and op_vt_date='2013-11-05' and op_vt_no=222;
select GetORSumService(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date,op_asgn_no ) from ort_head where pb_cmp_Cd='1' and op_vt_date='2013-11-05' and op_vt_no=222;
GetORSumPhamacy
drop function GetORSumPhamacy

create function GetORSumPhamacy(pb_cmp_cd_ varchar(20), OP_vt_DATE_ date, OP_vt_no_ int, OP_ASGN_DATE_ date, OP_ASGN_no_ int)
returns double
LANGUAGE SQL
BEGIN ATOMIC
  declare result double;
  set result = (select
         sum(case when
         a.PH_DOC_TYPE='PAYOR'  then (b.ph_pay_qnty*b.ph_pri) else 0 end)-sum(case when a.PH_DOC_TYPE='RETOR'  then (b.ph_RET_qnty*b.ph_pri) else 0
         end) sumpri
         from pht_othhreq a left join opm_pt_local  g on  a.PB_CMP_CD=g.pb_cmp_CD and a.OP_HN=g.OP_HN
         ,pht_othdreq b
         where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO
         and ((a.PH_DOC_TYPE='PAYOR')or(a.PH_DOC_TYPE='RETOR'))
         and a.pb_CMP_CD=pb_cmp_cd_
         and a.OP_vt_DATE=OP_vt_DATE_
         and a.OP_vt_no=OP_vt_no_
         and a.OP_ASGN_DATE=OP_ASGN_DATE_
         and a.OP_ASGN_no=OP_ASGN_no_);
  if (result is null) then
    set result=0;
  end if;
  return result;
end

select * from syscat.views where viewname='CHA_F13_1'

drop view cha_f13_1

CREATE view cha_f13_1
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        FN_EXPGRP4_CD,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        ip_an,
        fn_pay_cd
    ) AS
SELECT --a.FN_CD,
    a.pb_cmp_cd,
    c.op_hn_local, --h.op_asgn_date,
    l.ip_adm_date,
    k.FN_EXPGRP4_CD,
    sum(a.FN_AMT) AS FN_PAID_AMT,
    j.op_id_no,
    l.op_asgn_no,
    h.ip_an,
    h.fn_pay_cd
FROM fnt_ip_keep a
LEFT JOIN
    fnt_recept_head h ON(h.pb_cmp_cd=a.pb_cmp_cd
    AND h.ip_an=a.ip_an)
LEFT JOIN
    opm_pt_local c ON(c.op_hn=h.op_hn
    AND c.pb_cmp_cd=h.pb_cmp_cd) --left join
    --    opt_assign e on (e.pb_cmp_cd=h.pb_cmp_cd
    --    and e.op_hn=h.op_hn
    --    and e.op_vt_no=h.op_vt_no
    --    and e.op_vt_date=h.op_vt_date
    --    and e.op_asgn_no=h.op_asgn_no
    --    and e.op_asgn_date=h.op_asgn_date)
LEFT JOIN
    fnm_code k ON(k.fn_cd=a.fn_cd)
LEFT JOIN
    opm_pt j ON (h.op_hn=j.op_hn)
LEFT JOIN
    ipt_visit l ON (l.ip_an=a.ip_an
    AND l.ip_cmp_cd=a.pb_cmp_cd)
WHERE h.ip_an<>'' --and h.ip_an='2012000001' and h.pb_cmp_cd='1'
    AND h.fn_pay_sts=''
GROUP BY --a.FN_CD,
    a.pb_cmp_cd,
    c.op_hn_local,
    h.ip_an, --h.op_asgn_date,
    l.ip_adm_date,
    k.FN_EXPGRP4_CD,
    j.op_id_no,
    l.op_asgn_no,
    h.fn_pay_cd
    
    
CREATE view cha_f13_1
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        ip_an,
        fn_pay_cd
    ) AS
SELECT --a.FN_CD,
    a.pb_cmp_cd,
    c.op_hn_local,
    h.op_asgn_date,
    --k.FN_EXPGRP4_CD,
    k.fn_changeitem_cd,
    sum(a.FN_AMT) AS FN_PAID_AMT,
    j.op_id_no,
    h.op_asgn_no,
    '' AS ip_an,
    h.fn_pay_cd
FROM fnt_op_keep a
LEFT JOIN
    fnt_recept_head h ON(h.pb_cmp_cd=a.pb_cmp_cd
    AND h.op_hn=a.op_hn
    AND h.op_vt_date = a.OP_VT_DATE
    AND h.op_vt_no = a.OP_VT_no
    AND h.op_asgn_date = a.OP_VT_date
    AND h.op_asgn_no = a.OP_ASGN_NO)
LEFT JOIN
    opm_pt_local c ON(c.op_hn=h.op_hn
    AND c.pb_cmp_cd=h.pb_cmp_cd) --left join
    --    opt_assign e on (e.pb_cmp_cd=h.pb_cmp_cd
    --    and e.op_hn=h.op_hn
    --    and e.op_vt_no=h.op_vt_no
    --    and e.op_vt_date=h.op_vt_date
    --    and e.op_asgn_no=h.op_asgn_no
    --    and e.op_asgn_date=h.op_asgn_date)
LEFT JOIN
    fnm_code k ON(k.fn_cd=a.fn_cd)
LEFT JOIN
    opm_pt j ON (h.op_hn=j.op_hn)
WHERE h.ip_an='' --and h.op_hn='2010062798' and h.pb_cmp_cd='1' and h.op_vt_date='2011-12-01'
    AND h.fn_pay_sts=''
GROUP BY --a.FN_CD,
    a.pb_cmp_cd,
    c.op_hn_local,
    h.op_asgn_date,
    k.fn_changeitem_cd,
    j.op_id_no,
    h.op_asgn_no,
    h.fn_pay_cd
    
select * from fnm_code

select '11583' as HCode,c.fn_changeitem_cd as item_type, a.fncd_opd as item_code,
--a.ph_drug_cd as item_code,
a.ph_tradname as item_descr,a.ph_unit_des as unit,b.ph_pri1 as unit_price
from phm_drug a left join phm_drug_price b on b.pb_cmp_cd='1' and a.ph_drug_cd=b.ph_drug_cd
,fnm_code c
where a.fncd_opd=c.fn_cd and a.ph_type_cd in('101','102','105','268','303','A15','N3','P5','P6','SHOP','W','Z1','Z2','Z3')

and c.fn_changeitem_cd in ('61', '71', '81', '91', 'A1', 'D1', 'E1')
order by c.fn_changeitem_cd,a.fncd_opd


select * from fnm_code where fn_cd='260111'

update FNM_CODE set fn_changeitem_cd='51' where fn_cd='260111'

select * from  c.fn_cd in ('61', '71', '81', '91', 'A1', 'D1', 'E1')

select '11583' as hcode, c.fn_changeitem_cd as item_type, a.SV_CD as item_code, a.SV_DES as item_descr,
a.SV_UNIT as unit,
--'ครั้ง' as unit,
b.sv_pri1 as unit_price
from SVM_CODE a
left join SVM_PRI b on(a.SV_GRP_CD=b.SV_GRP_CD and a.SV_CD=b.SV_CD)
left join fnm_code c on(a.FN_CDOPD=c.fn_cd)
where b.pb_cmp_cd='1' and c.fn_changeitem_cd in ('61', '71', '81', '91', 'A1', 'D1', 'E1')

select c.fn_changeitem_cd
from SVM_CODE a
left join SVM_PRI b on(a.SV_GRP_CD=b.SV_GRP_CD and a.SV_CD=b.SV_CD)
left join fnm_code c on(a.FN_CDOPD=c.fn_cd)
where b.pb_cmp_cd='1' group by c.fn_changeitem_cd

--and c.fn_changeitem_cd in ('61', '71', '81', '91', 'A1', 'D1', 'E1')


select * from V_INSOPDPAT_F13_NEW where pb_cmp_cd='5' and op_asgn_date between '2013-10-01' and '2013-10-01' order by op_asgn_date, op_asgn_no
and a.SV_CD like 'OPD%'--and c.fn_changeitem_cd in ('61', '71', '81', '91', 'A1', 'D1', 'E1')


select '11583' as hcode, c.fn_changeitem_cd as item_type, c.fn_cd as item_code, a.LB_DES as item_descr,
--a.LB_UNIT as unit,
'ครั้ง' as unit,
b.lb_pri1 as unit_price
from LBM_CODE a
left join LBM_PRI b on(a.LB_GRP=b.LB_GRP and a.LB_CD=b.LB_CD)
left join fnm_code c on(a.FN_CDOPD=c.fn_cd)
where b.pb_cmp_cd='1' and


select * from LBM_CODE



select * from SVM_CODE

select * from SVM_PRI

select pb_dep_cd, pb_dep_des from pbm_depart where pb_dep_cmp_cd='1' order by pb_dep_cd


select * from opm_pt
colect


SELECT
    OPT_ASSIGN.PB_CMP_CD,
    OPT_ASSIGN.OP_ASGN_NO,
    OPT_ASSIGN.OP_HN_LOCAL,
    coalesce(OPM_PT.OP_ID_NO, '') AS OP_ID_NO,
    OPT_ASSIGN.OP_ASGN_DATE,
    OPT_ASSIGN.OP_ASGN_TIME,
    '1' AS IDTYPE,
    '1' AS UUC,
    fn_clinic_nhso(OPT_ASSIGN.PB_DEP_CD) AS OP_DEP,
    OPM_PT.op_birth AS DOB,
    (
    CASE
        WHEN opm_pt.op_sex='ชาย'
        THEN '1'
        ELSE '2'
    END
    ) AS Sex,
    opm_pt.op_name AS FName,
    opm_pt.op_sname AS LName,
    coalesce(opm_pt.pb_pfx_des, '1') AS TITLE,
    '1' AS IDTYPE
FROM DB2ADMIN.OPM_PT OPM_PT
INNER JOIN
    DB2ADMIN.OPM_PT_LOCAL OPM_PT_LOCAL ON OPM_PT.OP_HN = OPM_PT_LOCAL.OP_HN
INNER JOIN
    DB2ADMIN.OPT_ASSIGN OPT_ASSIGN ON OPM_PT_LOCAL.PB_CMP_CD = OPT_ASSIGN.PB_CMP_CD
    AND OPM_PT_LOCAL.OP_HN = OPT_ASSIGN.OP_HN
    AND OPM_PT_LOCAL.OP_HN_LOCAL = OPT_ASSIGN.OP_HN_LOCAL
WHERE
    (
        OPT_ASSIGN.OP_ASGN_FN_STS='LOCKED' OR OPT_ASSIGN.OP_ASGN_FN_STS='TRN'
    )
    AND OPT_ASSIGN.OP_VT_DATE BETWEEN '2013-10-01' AND '2013-10-01'
    AND OPT_ASSIGN.PB_CMP_CD ='1'
    AND
    (
        OPT_ASSIGN.FN_PAY_CD = 'อ' OR OPT_ASSIGN.FN_PAY_CD = 'ม' OR OPT_ASSIGN.FN_PAY_CD = 'ภ' OR OPT_ASSIGN.FN_PAY_CD = 'ฟ' OR OPT_ASSIGN.FN_PAY_CD = 'พ' OR OPT_ASSIGN.FN_PAY_CD = 'ป' OR OPT_ASSIGN.FN_PAY_CD = 'บ' OR OPT_ASSIGN.FN_PAY_CD= 'น' OR OPT_ASSIGN.FN_PAY_CD = 'ธ' OR OPT_ASSIGN.FN_PAY_CD = 'ท' OR OPT_ASSIGN.FN_PAY_CD = 'ถ' OR OPT_ASSIGN.FN_PAY_CD = 'ต' OR OPT_ASSIGN.FN_PAY_CD = 'ด' OR OPT_ASSIGN.FN_PAY_CD = 'ณ' OR OPT_ASSIGN.FN_PAY_CD = 'ฒ%' OR OPT_ASSIGN.FN_PAY_CD = 'ฑ' OR OPT_ASSIGN.FN_PAY_CD = 'ฐ' OR OPT_ASSIGN.FN_PAY_CD = 'ฏ' OR OPT_ASSIGN.FN_PAY_CD = 'ญ' OR OPT_ASSIGN.FN_PAY_CD = 'ซ' OR OPT_ASSIGN.FN_PAY_CD = 'ช' OR OPT_ASSIGN.FN_PAY_CD = 'ฉ' OR OPT_ASSIGN.FN_PAY_CD = 'จ' OR OPT_ASSIGN.FN_PAY_CD = 'ง' OR OPT_ASSIGN.FN_PAY_CD = 'ฆ' OR OPT_ASSIGN.FN_PAY_CD = 'ค' OR OPT_ASSIGN.FN_PAY_CD = 'ข' OR OPT_ASSIGN.FN_PAY_CD = 'กค' OR OPT_ASSIGN.FN_PAY_CD = 'กข' OR OPT_ASSIGN.FN_PAY_CD = 'กก' OR OPT_ASSIGN.FN_PAY_CD = 'ก' OR OPT_ASSIGN.FN_PAY_CD = 'L' OR OPT_ASSIGN.FN_PAY_CD = 'K' OR OPT_ASSIGN.FN_PAY_CD = 'J' OR OPT_ASSIGN.FN_PAY_CD = 'F' OR OPT_ASSIGN.FN_PAY_CD = 'C' OR OPT_ASSIGN.FN_PAY_CD = 'B' OR OPT_ASSIGN.FN_PAY_CD = '18' OR OPT_ASSIGN.FN_PAY_CD = '17' OR OPT_ASSIGN.FN_PAY_CD = '16' OR OPT_ASSIGN.FN_PAY_CD = '15' OR OPT_ASSIGN.FN_PAY_CD = '14' OR OPT_ASSIGN.FN_PAY_CD = '12' OR OPT_ASSIGN.FN_PAY_CD = '13' OR OPT_ASSIGN.FN_PAY_CD = 'M' OR OPT_ASSIGN.FN_PAY_CD = 'N'
    )
ORDER BY OPT_ASSIGN.OP_ASGN_DATE,
    OPT_ASSIGN.OP_ASGN_NO
    
select * from FNM_PAY

drop view v_f_ins

create view v_f_ins(PB_CMP_CD, OP_ASGN_NO, OP_HN_LOCAL, OP_ID_NO, OP_ASGN_DATE, OP_ASGN_TIME, IDTYPE, UUC, OP_DEP, DOB, Sex, FName, LName, TITLE)
as
SELECT
    h.PB_CMP_CD,
    h.OP_ASGN_NO,
    b.OP_HN_LOCAL,
    coalesce(a.OP_ID_NO, '') AS OP_ID_NO,
    h.OP_ASGN_DATE,
    c.OP_ASGN_TIME,
    '1' AS IDTYPE,
    '1' AS UUC,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.op_birth AS DOB,
    (
    CASE
        WHEN a.op_sex='นาย'
        THEN '1'
        ELSE '2'
    END
    ) AS Sex,
    a.op_name AS FName,
    a.op_sname AS LName,
    coalesce(a.pb_pfx_des, '1') AS TITLE
FROM PBT_OPD_ICD10H h
left join
    OPM_PT a on (h.OP_HN=a.op_hn)
LEFT JOIN
    OPM_PT_LOCAL b ON (b.OP_HN = a.OP_HN and b.pb_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN c ON (h.PB_CMP_CD=c.PB_CMP_CD
    and h.OP_HN = c.OP_HN
    and h.op_vt_date = c.op_vt_date
    and h.op_vt_no = c.op_vt_no
    and h.op_asgn_date = c.op_asgn_date
    and h.op_asgn_no = c.op_asgn_no)
LEFT JOIN FNT_RECEPT_HEAD d on(h.pb_cmp_cd=d.pb_cmp_cd
     and h.op_hn=d.op_hn
     and h.op_vt_date=d.op_vt_date
     and h.op_vt_no=d.op_vt_no
     and h.op_asgn_no=d.op_asgn_no
     and h.op_asgn_date=d.op_asgn_date)
LEFT JOIN
    fnm_pay f ON(d.fn_pay_cd=f.FN_PAY_CD)
--left join
--    PBT_OPD_ICD10H h on(c.pb_cmp_cd=h.pb_cmp_cd
--     and c.op_hn=h.op_hn
--     and c.op_vt_date=h.op_vt_date
--     and c.op_vt_no=h.op_vt_no
--     and c.op_asgn_no=h.op_asgn_no
--     and c.op_asgn_date=h.op_asgn_date)
where
    --b.pb_cmp_cd='1' and c.op_asgn_date between '2013-10-01' and '2013-10-01' and
    f.fn_pay_cd2='U' and d.fn_pay_sts=''
    and d.op_hn<>''
    
    
select * from syscat.views where viewname='CHA_F13_1'
    
ORDER BY c.OP_ASGN_DATE,
    c.OP_ASGN_NO
    


SELECT count(*)
FROM OPM_PT a
LEFT JOIN
    OPM_PT_LOCAL b ON (b.OP_HN = a.OP_HN)
LEFT JOIN
    OPT_ASSIGN c ON (b.PB_CMP_CD = c.PB_CMP_CD AND b.OP_HN = c.OP_HN AND b.OP_HN_LOCAL = c.OP_HN_LOCAL)
LEFT JOIN FNT_RECEPT_HEAD d on(c.pb_cmp_cd=d.pb_cmp_cd
     and c.op_hn=d.op_hn
     and c.op_vt_date=d.op_vt_date
     and c.op_vt_no=d.op_vt_no
     and c.op_asgn_no=d.op_asgn_no
     and c.op_asgn_date=d.op_asgn_date)
LEFT JOIN
    fnm_pay f ON(d.fn_pay_cd=f.FN_PAY_CD)
left join
    PBT_OPD_ICD10H h on(c.pb_cmp_cd=h.pb_cmp_cd
     and c.op_hn=h.op_hn
     and c.op_vt_date=h.op_vt_date
     and c.op_vt_no=h.op_vt_no
     and c.op_asgn_no=h.op_asgn_no
     and c.op_asgn_date=h.op_asgn_date)
where
    b.pb_cmp_cd='1' and c.op_asgn_date between '2013-10-01' and '2013-10-01' and f.fn_pay_cd2='U' and d.fn_pay_sts=''
    and h.op_hn<>''
ORDER BY c.OP_ASGN_DATE,
    c.OP_ASGN_NO





select * from fnm_pay
    

select a.op_hn
--count(*)
from FNT_RECEPT_HEAD a
left join fnm_pay b on(a.FN_PAY_CD=b.fn_pay_cd)
where a.pb_cmp_cd='1' and a.op_asgn_date between '2013-10-01' and '2013-10-01' and b.fn_pay_cd1='003' and a.fn_pay_sts=''


select * from PBT_OPD_ICD10H

select * from syscat.views where viewname='CHA_F13_1'

drop view cha_f13_1

CREATE view cha_f13_1
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd
    ) AS
SELECT
    a.pb_cmp_cd,
    c.op_hn_local,
    b.op_asgn_date,
    d.fn_changeitem_cd,
    sum(a.FN_AMT) AS FN_PAID_AMT,
    e.op_id_no,
    b.op_asgn_no,
    b.fn_pay_cd
FROM fnt_op_keep a
LEFT JOIN
    fnt_recept_head b ON(b.pb_cmp_cd=a.pb_cmp_cd
    AND b.op_hn=a.op_hn
    AND b.op_vt_date = a.OP_VT_DATE
    AND b.op_vt_no = a.OP_VT_no
    AND b.op_asgn_date = a.OP_VT_date
    AND b.op_asgn_no = a.OP_ASGN_NO
    and b.fn_doc_type='003')
LEFT JOIN
    opm_pt_local c ON(c.op_hn=a.op_hn
    AND c.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    fnm_code d ON(d.fn_cd=a.fn_cd)
LEFT JOIN
    opm_pt e ON (e.op_hn=a.op_hn)
LEFT JOIN
    fnm_pay f ON(f.fn_pay_cd=b.FN_PAY_CD)
LEFT JOIN
    PBT_OPD_ICD10H g ON(g.pb_cmp_cd=a.pb_cmp_cd
    AND g.op_hn=a.op_hn
    AND g.op_vt_date=a.op_vt_date
    AND g.op_vt_no=a.op_vt_no
    AND g.op_asgn_no=a.op_asgn_no
    AND g.op_asgn_date=a.op_asgn_date)
WHERE f.fn_pay_cd2='U'
    AND g.op_hn<>''
    AND b.fn_pay_sts=''
    and a.pb_cmp_cd='1' and c.op_hn_local='2007025771' and b.op_asgn_date between '2013-10-05' and '2013-10-05'
GROUP BY --a.FN_CD,
    a.pb_cmp_cd,
    c.op_hn_local,
    b.op_asgn_date, --k.FN_EXPGRP4_CD,
    d.fn_changeitem_cd,
    e.op_id_no,
    b.op_asgn_no,
    b.fn_pay_cd



    
SELECT
    pb_cmp_cd,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    sum(fn_paid_amt) AS fn_paid_amt,
    op_id_no,
    fn_pay_cd
FROM cha_f13_1
WHERE OP_ASGN_DATE BETWEEN '2013-10-01' AND '2013-10-01'
    AND PB_CMP_CD ='1'
group by pb_cmp_cd,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_id_no,
    fn_pay_cd
ORDER BY OP_ASGN_DATE,
    OP_ASGN_NO
    
select * from fnm_pay

SELECT
    pb_cmp_cd,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    sum(fn_paid_amt) AS fn_paid_amt,
    op_id_no,
    fn_pay_cd
FROM cha_f13_1
WHERE OP_ASGN_DATE BETWEEN '2013-10-01' AND '2013-10-01'
    AND PB_CMP_CD ='1'
GROUP BY pb_cmp_cd,
    op_hn_local,
    op_asgn_date,
    op_asgn_no,
    op_id_no,
    fn_pay_cd
ORDER BY OP_ASGN_DATE,
    OP_ASGN_NO
    
    
    
select * from syscat.views where viewname='ODX_F13_2'

drop view odx_f13_2

CREATE view odx_f13_2
    (
        pb_cmp_cd,
        op_asgn_date,
        op_asgn_no,
        op_hn_local, --ip_an,
        ICD10TYPE,
        ICD10_DIAG_CD,
        OP_ID_NO,
        LICNO,
        CLINIC,
        fn_pay_cd
    ) AS
SELECT DISTINCT
    a.pb_cmp_cd,
    a.op_asgn_date,
    a.op_asgn_no,
    c.op_hn_local, --'' AS ip_an,
    (
    CASE
        WHEN a.ICD10_TYPE = 1
        THEN '1'
        WHEN a.ICD10_TYPE = 2
        THEN '2'
        WHEN a.ICD10_TYPE = 3
        THEN '3'
        WHEN a.ICD10_TYPE = 4
        THEN '5'
        ELSE '4'
    END
    ) AS ICD10TYPE,
    a.ICD10_DIAG_CD,
    b.OP_ID_NO,
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) AS LICNO, --dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --'0'||dr_dep_no(f.pb_cmp_cd, f.icd10_dr_cd)||'2' as CLINIC,
    --'0011' AS CLINIC,
    fn_clinic_nhso(e.PB_DEP_CD) AS CLINIC,
    h.fn_pay_cd
FROM pbt_opd_icd10d a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON (c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=a.op_hn)
LEFT JOIN
    opt_assign e ON (e.pb_cmp_cd=a.pb_cmp_cd
    AND e.op_hn=a.op_hn
    AND e.op_vt_no=a.op_vt_no
    AND e.op_vt_date=a.op_vt_date
    AND e.op_asgn_no=a.op_asgn_no
    AND e.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    pbt_opd_icd10h f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.op_hn=a.op_hn
    AND f.op_vt_no=a.op_vt_no
    AND f.op_vt_date=a.op_vt_date
    AND f.op_asgn_no=a.op_asgn_no
    AND f.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    fnt_recept_head h ON (h.pb_cmp_cd=a.pb_cmp_cd
    AND h.op_hn=a.op_hn
    AND h.op_vt_no=a.op_vt_no
    AND h.op_vt_date=a.op_vt_date
    AND h.op_asgn_no=a.op_asgn_no
    AND h.op_asgn_date=a.op_asgn_date
    AND h.fn_pay_sts='')
left join
    fnm_pay g on(g.fn_pay_cd=h.fn_pay_cd)
WHERE h.fn_pay_cd<>'' and g.fn_pay_cd2='U' and f.op_hn<>'' and h.fn_doc_no='003'


CREATE view odx_f13_2
    (
        pb_cmp_cd,
        op_asgn_date,
        op_asgn_no,
        op_hn_local, --ip_an,
        ICD10TYPE,
        ICD10_DIAG_CD,
        OP_ID_NO,
        LICNO,
        CLINIC,
        fn_pay_cd
    ) AS
SELECT DISTINCT
    a.pb_cmp_cd,
    a.op_asgn_date,
    a.op_asgn_no,
    c.op_hn_local, --'' AS ip_an,
    (
    CASE
        WHEN a.ICD10_TYPE = 1
        THEN '1'
        WHEN a.ICD10_TYPE = 2
        THEN '2'
        WHEN a.ICD10_TYPE = 3
        THEN '3'
        WHEN a.ICD10_TYPE = 4
        THEN '5'
        ELSE '4'
    END
    ) AS ICD10TYPE,
    a.ICD10_DIAG_CD,
    b.OP_ID_NO,
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) AS LICNO, --dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --'0'||dr_dep_no(f.pb_cmp_cd, f.icd10_dr_cd)||'2' as CLINIC,
    --'0011' AS CLINIC,
    fn_clinic_nhso(e.PB_DEP_CD) AS CLINIC,
    h.fn_pay_cd
FROM pbt_opd_icd10d a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON (c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=a.op_hn)
LEFT JOIN
    opt_assign e ON (e.pb_cmp_cd=a.pb_cmp_cd
    AND e.op_hn=a.op_hn
    AND e.op_vt_no=a.op_vt_no
    AND e.op_vt_date=a.op_vt_date
    AND e.op_asgn_no=a.op_asgn_no
    AND e.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    pbt_opd_icd10h f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.op_hn=a.op_hn
    AND f.op_vt_no=a.op_vt_no
    AND f.op_vt_date=a.op_vt_date
    AND f.op_asgn_no=a.op_asgn_no
    AND f.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    fnt_recept_head h ON (h.pb_cmp_cd=a.pb_cmp_cd
    AND h.op_hn=a.op_hn
    AND h.op_vt_no=a.op_vt_no
    AND h.op_vt_date=a.op_vt_date
    AND h.op_asgn_no=a.op_asgn_no
    AND h.op_asgn_date=a.op_asgn_date
    AND h.fn_pay_sts='')
LEFT JOIN
    fnm_pay g ON(g.fn_pay_cd=h.fn_pay_cd)
WHERE h.fn_pay_cd<>''
    AND g.fn_pay_cd2='U'
    AND f.op_hn<>''
    and h.fn_doc_type='003'


select * from syscat.views where viewname='ODX_F13_2'



create view v_f_oop(PB_CMP_CD, OP_HN_LOCAL, OP_ASGN_DATE, OP_DEP, OP_ASGN_NO, ICD9_DIAG_CD, OP_ID_NO, SERVPRICE, LICNO)
as
SELECT
    a.PB_CMP_CD,
    f.OP_HN_LOCAL,
    a.OP_ASGN_DATE,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.OP_ASGN_NO,
    a.ICD9_DIAG_CD,
    b.OP_ID_NO,
    (GetORSumLab(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)) as SERVPRICE,
    a.ICD9_DR_CD as LICNO
FROM PBT_OPD_ICD9 a
left JOIN
    OPM_PT b on (a.op_hn=b.op_hn)
left JOIN
    OPM_PT_LOCAL f ON (a.OP_HN=f.op_hn and a.PB_CMP_CD=f.pb_cmp_cd)
left JOIN
    OPT_ASSIGN c ON (a.PB_CMP_CD = c.PB_CMP_CD
    AND a.OP_VT_NO = c.OP_VT_NO
    AND a.OP_VT_DATE = c.OP_VT_DATE
    AND a.OP_ASGN_DATE = c.OP_ASGN_DATE
    AND a.OP_ASGN_NO = c.OP_ASGN_NO
    AND a.OP_HN = c.OP_HN)
left join
    fnt_recept_head d ON (d.pb_cmp_cd=a.pb_cmp_cd
    AND d.op_hn=a.op_hn
    AND d.op_vt_no=a.op_vt_no
    AND d.op_vt_date=a.op_vt_date
    AND d.op_asgn_no=a.op_asgn_no
    AND d.op_asgn_date=a.op_asgn_date
    AND d.fn_pay_sts='')
inner join
    fnm_pay f on(f.FN_PAY_CD=d.fn_pay_cd)
WHERE f.FN_PAY_CD2='U', d.fn_doc_type='003'

--and

select * from v_f_oop where
pb_cmp_cd='1' and OP_ASGN_DATE='2013-10-01'

ORDER BY OPT_ASSIGN.OP_ASGN_DATE,
    OPT_ASSIGN.OP_ASGN_NO
    

select GetORSumLab(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date,op_asgn_no )+value(GetORSumXRAY(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date,op_asgn_no ), 0)+GetORSumService(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date,op_asgn_no ) from ort_head where pb_cmp_Cd='1' and op_vt_date='2013-11-05' and op_vt_no=222;
select GetORSumXRAY(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date,op_asgn_no ) from ort_head where pb_cmp_Cd='1' and op_vt_date='2013-11-05' and op_vt_no=222;
select GetORSumService(pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date,op_asgn_no ) from ort_head where pb_cmp_Cd='1' and op_vt_date='2013-11-05' and op_vt_no=222;
GetORSumPhamacy
    
select * from PBT_OPD_ICD9

select * from syscat.views where viewname='F13_DRUG_3'

CREATE view F13_DRUG_3
    (
        PB_CMP_CD,
        OP_ASGN_DATE,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        PH_DRUG_OPPP,
        PH_DRUG_CD,
        PH_PAY_QNTY,
        PH_PRI,
        PH_UNIT_DES,
        PH_TRADNAME,
        FN_PAY_CD,
        OP_ID_NO
    ) AS
SELECT
    a.PB_CMP_CD ,
    a.OP_ASGN_DATE ,
    a.OP_ASGN_NO ,
    f.OP_HN_LOCAL ,
    c.PH_DRUG_OPPP ,
    b.PH_DRUG_CD ,
    sum(
    CASE
        WHEN b.PH_DOC_TYPE='PAYOPD'
        THEN b.PH_PAY_QNTY
        WHEN b.PH_DOC_TYPE='RETOPD'
        THEN -b.PH_RET_QNTY
    END
    ) AS PH_PAY_QNTY ,
    avg(
    CASE
        WHEN b.PH_DOC_TYPE='PAYOPD'
        THEN b.PH_PRI
        WHEN b.PH_DOC_TYPE='RETOPD'
        THEN b.PH_PRI
    END
    ) AS PH_PRI ,
    c.PH_UNIT_DES ,
    c.PH_TRADNAME,
    d.FN_PAY_CD,
    h.OP_ID_NO
FROM pht_ohreq a
LEFT JOIN
    opt_assign d ON a.PB_CMP_CD=d.PB_CMP_CD
    AND a.OP_VT_DATE=d.OP_VT_DATE
    AND a.OP_VT_NO=d.OP_VT_NO
    AND a.OP_ASGN_DATE=d.OP_ASGN_DATE
    AND a.OP_ASGN_NO=d.OP_ASGN_NO
LEFT JOIN
    pbm_cmp e ON(a.PB_CMP_CD=e.pb_cmp_cd)
LEFT JOIN
    opm_pt_local f ON(f.PB_CMP_CD=a.pb_cmp_cd
    AND a.OP_HN=f.op_hn)
LEFT JOIN
    opm_pt h ON(h.op_hn=f.op_hn) ,
    pht_odreq b,
    PHM_DRUG c
WHERE a.PB_CMP_CD=b.PB_CMP_CD
    AND a.PB_DEP_CD=b.PB_DEP_CD
    AND a.PH_DOC_TYPE=b.PH_DOC_TYPE
    AND a.PH_DOC_NO=b.PH_DOC_NO
    AND b.PH_DRUG_CD=c.PH_DRUG_CD
    AND c.PH_TYPE_CD in ('101','W') --AND a.PB_CMP_CD ='1' -- and a.OP_ASGN_DATE= '2012-02-01' and a.OP_ASGN_NO=24
GROUP BY a.PB_CMP_CD,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    f.OP_HN_LOCAL,
    c.PH_DRUG_OPPP,
    b.PH_DRUG_CD,
    c.PH_UNIT_DES,
    c.PH_TRADNAME,
    d.FN_PAY_CD,
    h.OP_ID_NO
HAVING sum(
    CASE
        WHEN b.PH_DOC_TYPE='PAYOPD'
        THEN b.PH_PAY_QNTY
        WHEN b.PH_DOC_TYPE='RETOPD'
        THEN -b.PH_RET_QNTY
    END
    )>0
    
select * from  fnt_recept_head where pb_cmp_cd='1' and op_hn='2002037246' and op_vt_date='2013-10-01';
select * from fnt_recept_head where pb_cmp_cd='1' and op_vt_date='2013-10-01'

select * from fnm_pay where fn_pay_cd='ฝ'


drop view cha_f13_New

CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd
    ) AS
select a.pb_cmp_cd,
       s.op_hn_local,
       a.op_asgn_date,
       g.fn_changeitem_cd,
       sum(b.fn_pay) as FN_PAID_AMT,
       h.op_id_no,
       a.op_asgn_no,
       a.fn_pay_cd
from FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
left join FNT_RECEPT_DETAIL_opd b on(a.PB_CMP_CD=b.pb_cmp_cd and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_NO=b.fn_doc_no)
left join fnm_pay c on(c.fn_pay_cd=a.fn_pay_cd)
left join fnm_code d on(d.fn_pay_cd=a.fn_pay_cd)
left join FNT_OP_KEEP f on(f.recno=b.ref_rec_no)
left join fnm_code g on(g.fn_cd=b.fn_cd)
left join opm_pt h on(h.op_hn=a.op_hn)
left join opm_pt_local s on(s.op_hn=a.op_hn and s.pb_cmp_cd=a.pb_cmp_cd)
where --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
      a.fn_pay_sts='' and a.FN_DOC_TYPE='003' and c.fn_pay_cd2='U'
group by a.pb_cmp_cd,
       s.op_hn_local,
       h.op_id_no,
       a.op_asgn_no,
       a.fn_pay_cd,
       a.op_asgn_date,
       g.fn_changeitem_cd



select * from cha_f13_New where pb_cmp_cd='1' and  op_hn_local='2007025771' and op_asgn_date='2013-10-05'


select a.* from pbt_opd_icd10h a
--select * from
left join
FNT_RECEPT_HEAD b on(a.pb_cmp_cd=b.pb_cmp_cd
    AND a.op_hn=b.op_hn
    AND a.op_vt_no=b.op_vt_no
    AND a.op_vt_date=b.op_vt_date
    AND a.op_asgn_no=b.op_asgn_no
    AND a.op_asgn_date=b.op_asgn_date)
left join fnm_pay c on(c.fn_pay_cd=b.fn_pay_cd)
where a.pb_cmp_cd='1' and a.op_asgn_date='2013-10-05' and c.fn_pay_cd2='U' and b.fn_doc_type='003'

select * from fnm_pay



CREATE view V_OOP_F13_NEW
    (
        PB_CMP_CD,
        OP_HN_LOCAL,
        OP_ASGN_DATE,
        OP_DEP,
        OP_ASGN_NO,
        ICD9_DIAG_CD,
        OP_ID_NO,
        SERVPRICE,
        LICNO
    ) AS
SELECT
    a.PB_CMP_CD,
    f.OP_HN_LOCAL,
    a.OP_ASGN_DATE,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.OP_ASGN_NO,
    a.ICD9_DIAG_CD,
    b.OP_ID_NO,
    (GetORSumLab(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)) AS SERVPRICE,
    a.ICD9_DR_CD AS LICNO
FROM PBT_OPD_ICD9 a
LEFT JOIN
    OPM_PT b ON (a.op_hn=b.op_hn)
LEFT JOIN
    OPM_PT_LOCAL f ON (a.OP_HN=f.op_hn
    AND a.PB_CMP_CD=f.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN c ON (a.PB_CMP_CD = c.PB_CMP_CD
    AND a.OP_VT_NO = c.OP_VT_NO
    AND a.OP_VT_DATE = c.OP_VT_DATE
    AND a.OP_ASGN_DATE = c.OP_ASGN_DATE
    AND a.OP_ASGN_NO = c.OP_ASGN_NO
    AND a.OP_HN = c.OP_HN)
LEFT JOIN
    fnt_recept_head d ON (d.pb_cmp_cd=a.pb_cmp_cd
    AND d.op_hn=a.op_hn
    AND d.op_vt_no=a.op_vt_no
    AND d.op_vt_date=a.op_vt_date
    AND d.op_asgn_no=a.op_asgn_no
    AND d.op_asgn_date=a.op_asgn_date
    AND d.fn_pay_sts='')
INNER JOIN
    fnm_pay f ON(f.FN_PAY_CD=d.fn_pay_cd)
WHERE f.FN_PAY_CD2='U' and
 d.fn_doc_type='003'
 
 
 CREATE view V_ODX_F13_NEW
    (
        pb_cmp_cd,
        op_asgn_date,
        op_asgn_no,
        op_hn_local, --ip_an,
        ICD10TYPE,
        ICD10_DIAG_CD,
        OP_ID_NO,
        LICNO,
        CLINIC,
        fn_pay_cd
    ) AS
SELECT DISTINCT
    a.pb_cmp_cd,
    a.op_asgn_date,
    a.op_asgn_no,
    c.op_hn_local, --'' AS ip_an,
    (
    CASE
        WHEN a.ICD10_TYPE = 1
        THEN '1'
        WHEN a.ICD10_TYPE = 2
        THEN '2'
        WHEN a.ICD10_TYPE = 3
        THEN '3'
        WHEN a.ICD10_TYPE = 4
        THEN '5'
        ELSE '4'
    END
    ) AS ICD10TYPE,
    a.ICD10_DIAG_CD,
    b.OP_ID_NO,
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) AS LICNO, --dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --'0'||dr_dep_no(f.pb_cmp_cd, f.icd10_dr_cd)||'2' as CLINIC,
    --'0011' AS CLINIC,
    fn_clinic_nhso(e.PB_DEP_CD) AS CLINIC,
    h.fn_pay_cd
FROM pbt_opd_icd10d a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON (c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=a.op_hn)
LEFT JOIN
    opt_assign e ON (e.pb_cmp_cd=a.pb_cmp_cd
    AND e.op_hn=a.op_hn
    AND e.op_vt_no=a.op_vt_no
    AND e.op_vt_date=a.op_vt_date
    AND e.op_asgn_no=a.op_asgn_no
    AND e.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    pbt_opd_icd10h f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.op_hn=a.op_hn
    AND f.op_vt_no=a.op_vt_no
    AND f.op_vt_date=a.op_vt_date
    AND f.op_asgn_no=a.op_asgn_no
    AND f.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    fnt_recept_head h ON (h.pb_cmp_cd=a.pb_cmp_cd
    AND h.op_hn=a.op_hn
    AND h.op_vt_no=a.op_vt_no
    AND h.op_vt_date=a.op_vt_date
    AND h.op_asgn_no=a.op_asgn_no
    AND h.op_asgn_date=a.op_asgn_date
    AND h.fn_pay_sts='')
LEFT JOIN
    fnm_pay g ON(g.fn_pay_cd=h.fn_pay_cd)
WHERE h.fn_pay_cd<>''
    AND g.fn_pay_cd2='U'
    AND f.op_hn<>''
    and h.fn_doc_type='003'
    
    
CREATE view V_DRUG_F13_NEW
    (
        PB_CMP_CD,
        OP_ASGN_DATE,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        PH_DRUG_OPPP,
        PH_DRUG_CD,
        PH_PAY_QNTY,
        PH_PRI,
        PH_UNIT_DES,
        PH_TRADNAME,
        FN_PAY_CD,
        OP_ID_NO
    ) AS
SELECT
    a.PB_CMP_CD ,
    a.OP_ASGN_DATE ,
    a.OP_ASGN_NO ,
    f.OP_HN_LOCAL ,
    c.PH_DRUG_OPPP ,
    b.PH_DRUG_CD ,
    sum(
    CASE
        WHEN b.PH_DOC_TYPE='PAYOPD'
        THEN b.PH_PAY_QNTY
        WHEN b.PH_DOC_TYPE='RETOPD'
        THEN -b.PH_RET_QNTY
    END
    ) AS PH_PAY_QNTY ,
    avg(
    CASE
        WHEN b.PH_DOC_TYPE='PAYOPD'
        THEN b.PH_PRI
        WHEN b.PH_DOC_TYPE='RETOPD'
        THEN b.PH_PRI
    END
    ) AS PH_PRI ,
    c.PH_UNIT_DES ,
    c.PH_TRADNAME,
    d.FN_PAY_CD,
    h.OP_ID_NO
FROM pht_ohreq a
LEFT JOIN
    opt_assign d ON a.PB_CMP_CD=d.PB_CMP_CD
    AND a.OP_VT_DATE=d.OP_VT_DATE
    AND a.OP_VT_NO=d.OP_VT_NO
    AND a.OP_ASGN_DATE=d.OP_ASGN_DATE
    AND a.OP_ASGN_NO=d.OP_ASGN_NO
LEFT JOIN
    pbm_cmp e ON(a.PB_CMP_CD=e.pb_cmp_cd)
LEFT JOIN
    opm_pt_local f ON(f.PB_CMP_CD=a.pb_cmp_cd
    AND a.OP_HN=f.op_hn)
LEFT JOIN
    opm_pt h ON(h.op_hn=f.op_hn) ,
    pht_odreq b,
    PHM_DRUG c
WHERE a.PB_CMP_CD=b.PB_CMP_CD
    AND a.PB_DEP_CD=b.PB_DEP_CD
    AND a.PH_DOC_TYPE=b.PH_DOC_TYPE
    AND a.PH_DOC_NO=b.PH_DOC_NO
    AND b.PH_DRUG_CD=c.PH_DRUG_CD
    AND c.PH_TYPE_CD in ('101','W') --AND a.PB_CMP_CD ='1' -- and a.OP_ASGN_DATE= '2012-02-01' and a.OP_ASGN_NO=24
GROUP BY a.PB_CMP_CD,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    f.OP_HN_LOCAL,
    c.PH_DRUG_OPPP,
    b.PH_DRUG_CD,
    c.PH_UNIT_DES,
    c.PH_TRADNAME,
    d.FN_PAY_CD,
    h.OP_ID_NO
HAVING sum(
    CASE
        WHEN b.PH_DOC_TYPE='PAYOPD'
        THEN b.PH_PAY_QNTY
        WHEN b.PH_DOC_TYPE='RETOPD'
        THEN -b.PH_RET_QNTY
    END
    )>0
    
select * from PBM_SSO_HEAD


select * from pbm_cmp


select * from V_INSOPDPAT_F13_NEW where pb_cmp_cd='5' and op_asgn_date between '2013-10-01' and '2013-10-01' order by op_asgn_date, op_asgn_no

select * from V_CHACHT_F13_NEW where
                    OP_ASGN_DATE BETWEEN '2013-10-01' and '2013-10-01'
                    AND PB_CMP_CD='1' ORDER BY OP_ASGN_DATE, OP_ASGN_NO
                    
                    
select * from syscat.views where viewname='V_CHACHT_F13_NEW'

drop view V_CHAD_F13_NEW

CREATE view V_CHAD_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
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
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(b.fn_pay) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_qty as qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    f.pb_req_cd as itemcode
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
    opm_pt_local s ON(s.op_hn=a.op_hn AND s.pb_cmp_cd=a.pb_cmp_cd)
left join
    OPT_ASSIGN x on(x.pb_cmp_cd=a.pb_cmp_cd and x.op_hn=a.op_hn and x.op_vt_date=a.op_vt_date and x.op_vt_no=x.op_vt_no and x.op_asgn_date=a.op_asgn_date and x.op_asgn_no=x.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2010064515' and a.op_asgn_date='2013-10-10' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U'
    and g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')
    and f.pb_req_qty<>0
    --and a.PB_CMP_CD='1'
    --and f.op_hn='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd
    
select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2010025880'
    
select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2010064515' and op_vt_date='2013-10-10'

select * from OPT_ASSIGN



select * from syscat.views where viewname='V_CHACHT_F13_NEW'

drop view V_CHACHT_F13_NEW

select * from V_CHACHT_F13_NEW where pb_cmp_cd='1' and  op_hn_local='2010025880' and op_asgn_date='2013-10-10'

CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd
    ) AS
    
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    --sum(b.fn_pay) AS FN_PAID_AMT,
    b.fn_pay,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.FN_DOC_NO,
    f.
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
WHERE a.pb_cmp_cd='1' and  s.op_hn_local='2010025880' and a.op_asgn_date='2013-10-10' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U'
    
    --and f.pb_req_qty<>0
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd
    
    
select * from syscat.views where viewname='V_CHACHT_F13_NEW'

drop view V_DRUG_F13_NEW

CREATE view V_DRUG_F13_NEW
    (
        pb_cmp_cd,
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
        PH_DRUG_OPPP
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    round(f.fn_amt, 0) as PH_PRI,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd as PH_DRUG_CD,
    f.pb_req_qty as PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
left join
    phm_drug q on (q.ph_drug_cd=f.pb_req_cd)
left join
     OPT_ASSIGN x on(x.pb_cmp_cd=a.pb_cmp_cd and x.op_hn=a.op_hn and x.op_vt_date=a.op_vt_date and x.op_vt_no=a.op_vt_no and x.op_asgn_date=a.op_asgn_date and x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2010064515' and a.op_asgn_date='2013-10-10' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    and f.pb_req_qty<>0
    and f.pb_modu_cd='PHAR'
    and g.fn_changeitem_cd='31'
    
    
select * from FNT_RECEPT_HEAD
    
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_cd,
    f.pb_req_qty
    
    
select * from opm_pt

select * from FNT_OP_KEEP where pb_cmp_cd='1' --and op_hn='2010064515'
and op_vt_date='2013-10-10'
    
select * from FNT_RECEPT_DETAIL_opd  where fn_doc_no='2013156565' and fn_doc_type='003' and pb_cmp_cd='1'

select * from syscat.views where viewname='V_DRUG_F13_NEW'

select * from syscat.views where viewname='V_CHACHT_F13_NEW'

--CREATE view V_DRUG_F13_NEW
--    (
--        PB_CMP_CD,
--        OP_ASGN_DATE,
--        OP_ASGN_NO,
--        OP_HN_LOCAL,
--        PH_DRUG_OPPP,
--        PH_DRUG_CD,
--        PH_PAY_QNTY,
--        PH_PRI,
--        PH_UNIT_DES,
--        PH_TRADNAME,
--        FN_PAY_CD,
--        OP_ID_NO
--    ) AS
--SELECT
--    a.PB_CMP_CD ,
--    a.OP_ASGN_DATE ,
--    a.OP_ASGN_NO ,
--    f.OP_HN_LOCAL ,
--    c.PH_DRUG_OPPP ,
--    b.PH_DRUG_CD ,
--    sum(
--    CASE
--        WHEN b.PH_DOC_TYPE='PAYOPD'
--        THEN b.PH_PAY_QNTY
--        WHEN b.PH_DOC_TYPE='RETOPD'
--        THEN -b.PH_RET_QNTY
--    END
--    ) AS PH_PAY_QNTY ,
--    avg(
--    CASE
--        WHEN b.PH_DOC_TYPE='PAYOPD'
--        THEN b.PH_PRI
--        WHEN b.PH_DOC_TYPE='RETOPD'
--        THEN b.PH_PRI
--    END
--    ) AS PH_PRI ,
--    c.PH_UNIT_DES ,
--    c.PH_TRADNAME,
--    d.FN_PAY_CD,
--    h.OP_ID_NO
--FROM pht_ohreq a
--LEFT JOIN
--    opt_assign d ON a.PB_CMP_CD=d.PB_CMP_CD
--    AND a.OP_VT_DATE=d.OP_VT_DATE
--    AND a.OP_VT_NO=d.OP_VT_NO
--    AND a.OP_ASGN_DATE=d.OP_ASGN_DATE
--    AND a.OP_ASGN_NO=d.OP_ASGN_NO
--LEFT JOIN
--    pbm_cmp e ON(a.PB_CMP_CD=e.pb_cmp_cd)
--LEFT JOIN
--    opm_pt_local f ON(f.PB_CMP_CD=a.pb_cmp_cd
--    AND a.OP_HN=f.op_hn)
--LEFT JOIN
--    opm_pt h ON(h.op_hn=f.op_hn) ,
--    pht_odreq b,
--    PHM_DRUG c
--WHERE a.PB_CMP_CD=b.PB_CMP_CD
--    AND a.PB_DEP_CD=b.PB_DEP_CD
--    AND a.PH_DOC_TYPE=b.PH_DOC_TYPE
--    AND a.PH_DOC_NO=b.PH_DOC_NO
--    AND b.PH_DRUG_CD=c.PH_DRUG_CD
--    AND c.PH_TYPE_CD in ('101','W') --AND a.PB_CMP_CD ='1' -- and a.OP_ASGN_DATE= '2012-02-01' and a.OP_ASGN_NO=24
--GROUP BY a.PB_CMP_CD,
--    a.OP_ASGN_DATE,
--    a.OP_ASGN_NO,
--    f.OP_HN_LOCAL,
--    c.PH_DRUG_OPPP,
--    b.PH_DRUG_CD,
--    c.PH_UNIT_DES,
--    c.PH_TRADNAME,
--    d.FN_PAY_CD,
--    h.OP_ID_NO
--HAVING sum(
--    CASE
--        WHEN b.PH_DOC_TYPE='PAYOPD'
--        THEN b.PH_PAY_QNTY
--        WHEN b.PH_DOC_TYPE='RETOPD'
--        THEN -b.PH_RET_QNTY
--    END
--    )>0

    
    
select * from phm_drug_price where pb_cmp_cd='1' and ph_drug_cd='/NSS-85'

select * from phm_drug



select * from fnt_op_keep where op_hn='2007023526' and pb_cmp_cd='1' and op_asgn_date='2013-10-10'


select * from syscat.views where viewname='V_OOP_F13_NEW'

CREATE view V_OOP_F13_NEW
    (
        PB_CMP_CD,
        OP_HN_LOCAL,
        OP_ASGN_DATE,
        OP_DEP,
        OP_ASGN_NO,
        ICD9_DIAG_CD,
        OP_ID_NO,
        SERVPRICE,
        LICNO
    ) AS
SELECT
    a.PB_CMP_CD,
    f.OP_HN_LOCAL,
    a.OP_ASGN_DATE,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.OP_ASGN_NO,
    a.ICD9_DIAG_CD,
    b.OP_ID_NO,
    (GetORSumLab(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+
    GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)) AS SERVPRICE,
    a.ICD9_DR_CD AS LICNO
FROM PBT_OPD_ICD9 a
LEFT JOIN
    OPM_PT b ON (a.op_hn=b.op_hn)
LEFT JOIN
    OPM_PT_LOCAL f ON (a.OP_HN=f.op_hn
    AND a.PB_CMP_CD=f.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN c ON (a.PB_CMP_CD = c.PB_CMP_CD
    AND a.OP_VT_NO = c.OP_VT_NO
    AND a.OP_VT_DATE = c.OP_VT_DATE
    AND a.OP_ASGN_DATE = c.OP_ASGN_DATE
    AND a.OP_ASGN_NO = c.OP_ASGN_NO
    AND a.OP_HN = c.OP_HN)
LEFT JOIN
    fnt_recept_head d ON (d.pb_cmp_cd=a.pb_cmp_cd
    AND d.op_hn=a.op_hn
    AND d.op_vt_no=a.op_vt_no
    AND d.op_vt_date=a.op_vt_date
    AND d.op_asgn_no=a.op_asgn_no
    AND d.op_asgn_date=a.op_asgn_date
    AND d.fn_pay_sts='')
INNER JOIN
    fnm_pay f ON(f.FN_PAY_CD=d.fn_pay_cd)
WHERE f.FN_PAY_CD2='U'
    AND d.fn_doc_type='003'
    
drop view V_CHACHT_F13_NEW
    
CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(b.fn_pay) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    x.dr_cd
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
left join
     OPT_ASSIGN x on(x.pb_cmp_cd=a.pb_cmp_cd and x.op_hn=a.op_hn and x.op_vt_date=a.op_vt_date and x.op_vt_no=a.op_vt_no and x.op_asgn_date=a.op_asgn_date and x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    and x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd
    
select * from V_CHACHT_F13_NEW where pb_cmp_cd='1' and op_hn_local='2003031469' and op_asgn_date='2013-10-10'
    
select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2003031469' and op_vt_date='2013-10-10'


select V_INSOPDPAT_F13_NEW

select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW'

drop view V_INSOPDPAT_F13_NEW

CREATE view V_INSOPDPAT_F13_NEW
    (
        PB_CMP_CD,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        OP_ID_NO,
        OP_ASGN_DATE,
        OP_ASGN_TIME,
        IDTYPE,
        UUC,
        OP_DEP,
        DOB,
        Sex,
        FName,
        LName,
        TITLE
    ) AS
SELECT
    h.PB_CMP_CD,
    h.OP_ASGN_NO,
    b.OP_HN_LOCAL,
    coalesce(a.OP_ID_NO, '') AS OP_ID_NO,
    h.OP_ASGN_DATE,
    c.OP_ASGN_TIME,
    '1' AS IDTYPE,
    '1' AS UUC,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.op_birth AS DOB,
    (
    CASE
        WHEN a.op_sex='นาย'
        THEN '1'
        ELSE '2'
    END
    ) AS Sex,
    a.op_name AS FName,
    a.op_sname AS LName,
    coalesce(a.pb_pfx_des, '1') AS TITLE
FROM PBT_OPD_ICD10H h
LEFT JOIN
    OPM_PT a ON (h.OP_HN=a.op_hn)
LEFT JOIN
    OPM_PT_LOCAL b ON (b.OP_HN = a.OP_HN
    AND b.pb_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN c ON (h.PB_CMP_CD=c.PB_CMP_CD
    AND h.OP_HN = c.OP_HN
    AND h.op_vt_date = c.op_vt_date
    AND h.op_vt_no = c.op_vt_no
    AND h.op_asgn_date = c.op_asgn_date
    AND h.op_asgn_no = c.op_asgn_no)
LEFT JOIN
    FNT_RECEPT_HEAD d ON(h.pb_cmp_cd=d.pb_cmp_cd
    AND h.op_hn=d.op_hn
    AND h.op_vt_date=d.op_vt_date
    AND h.op_vt_no=d.op_vt_no
    AND h.op_asgn_no=d.op_asgn_no
    AND h.op_asgn_date=d.op_asgn_date)
LEFT JOIN
    fnm_pay f ON(d.fn_pay_cd=f.FN_PAY_CD) --left join
    --    PBT_OPD_ICD10H h on(c.pb_cmp_cd=h.pb_cmp_cd
    --     and c.op_hn=h.op_hn
    --     and c.op_vt_date=h.op_vt_date
    --     and c.op_vt_no=h.op_vt_no
    --     and c.op_asgn_no=h.op_asgn_no
    --     and c.op_asgn_date=h.op_asgn_date)
WHERE --b.pb_cmp_cd='1' and c.op_asgn_date between '2013-10-01' and '2013-10-01' and
    f.fn_pay_cd2='U'
    AND d.fn_pay_sts=''
    AND d.op_hn<>''
    AND d.fn_doc_type='003'
    and c.dr_cd<>'NODOC'
    
select * from fnt_op_keep where op_hn='2011007929' and pb_cmp_cd='1' and op_asgn_date='2013-10-10'   2011004129

select * from 2013021974

select * from syscat.views where viewname='V_CHAD_F13_NEW'

drop view V_CHAD_F13_NEW

CREATE view V_CHAD_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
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
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(b.fn_pay) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_qty AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    f.pb_req_cd AS itemcode
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
WHERE a.pb_cmp_cd='1' and a.op_hn='2013082858' and a.op_asgn_date='2013-10-10' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U'
    AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')
    --AND f.pb_req_qty<>0 --and a.PB_CMP_CD='1'
    --and f.op_hn='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd
    
    2013021974
    
select * from FNT_RECEPT_DETAIL_opd where pb_cmp_cd='1' and op_hn='2013082858' and op_asgn_date='2013-10-10' and op_asgn_no=244

select * from fnt_op_keep where recno=20956959
    
select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2013082858' and op_asgn_date='2013-10-10'
    
select a.* from fnt_op_keep a
left join FNM_CODE b on(a.FN_CD=b.FN_CD) where a.pb_cmp_cd='1' and a.op_hn='2008009103' and a.op_asgn_date='2013-10-10' and b.fn_changeitem_cd='91'

select * from FNM_CODE
    
    
select * from PBM_DEPART where pb_dep_cmp_cd='1'

select count(*) from OPT_ASSIGN where pb_cmp_cd='1' and pb_dep_cd='399' and op_vt_date between '2013-10-01' and '2013-10-30'

select * from search_oprefer1 where pb_cmp_cd='1' and op_vt_date='2013-10-10'

select * from syscat.views where viewname='SEARCH_OPREFER'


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
        ptname,
        doctor,
        fn_pay_des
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
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.dr_cd) AS doctor,
    d.fn_pay_des --f.pb_nsho_id--, sum(f.fn_paid_amt) as fn_paid_amt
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
    AND a.ar_cd='480389' --and a.OP_VT_DATE='2012-09-24'
    --AND d.fn_pay_cd2='U' --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no
    
CREATE view search_oprefer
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
        ptname,
        doctor,
        fn_pay_des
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
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.dr_cd) AS doctor,
    d.fn_pay_des --f.pb_nsho_id--, sum(f.fn_paid_amt) as fn_paid_amt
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
    a.fn_doc_type='003'
    AND a.FN_PAY_STS<>'CANCEL'
    AND d.fn_pay_cd2='U' --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no


select * from bcar where code='480389'

select * from bcar

select * from opm_pt

select * from syscat.views where viewname='V_DRUG_F13_NEW'

CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(b.fn_pay) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    x.dr_cd
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd

CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(b.fn_pay) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    x.dr_cd
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd
    
select * from FNM_PAY where fn_pay_cd2='NU'


CREATE view V_DRUG_F13_NEW
    (
        pb_cmp_cd,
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
        PH_DRUG_OPPP
    ) AS
    
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    round(f.fn_amt, 0) AS PH_PRI,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd AS PH_DRUG_CD,
    f.pb_req_qty AS PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
WHERE a.pb_cmp_cd='1' and a.op_hn='2002013945' and a.op_asgn_date='2013-10-01' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
    
group by
      a.pb_cmp_cd,
      s.op_hn_local,
      a.op_asgn_date,
      g.fn_changeitem_cd,
      h.op_id_no,
      a.op_asgn_no,
      a.fn_pay_cd,
      f.pb_req_cd,
      --f.pb_req_qty,
      x.PB_DEP_CD,
      q.ph_tradname,
      q.ph_unit_des,
      q.PH_drug_oppp
      
select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2002013945' and op_asgn_date='2013-10-01'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2002013945' and op_asgn_date='2013-10-01'

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and op_hn='2002013945' and op_asgn_date='2013-10-01'
      
select * from syscat.views where viewname='V_DRUG_F13_NEW'

drop view V_DRUG_F13_NEW

CREATE view V_DRUG_F13_NEW
    (
        pb_cmp_cd,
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
        PH_DRUG_OPPP
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(round(f.fn_amt, 0)) AS PH_PRI,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd AS PH_DRUG_CD,
    sum(f.pb_req_qty) AS PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
group by
      a.pb_cmp_cd,
      s.op_hn_local,
      a.op_asgn_date,
      g.fn_changeitem_cd,
      h.op_id_no,
      a.op_asgn_no,
      a.fn_pay_cd,
      f.pb_req_cd,
      --f.pb_req_qty,
      x.PB_DEP_CD,
      q.ph_tradname,
      q.ph_unit_des,
      q.PH_drug_oppp
      
select * from PBM_ICD10 where  pb_icd10_cd='W4658'--idx_no>=37352
      
select 'insert into PBM_ICD10(pb_icd10_cd, pb_icd10_des, pb_grp_des, pb_user_create, pb_icd10cd_old, pb_icd10_grp_cd)values('''||
 coalesce(pb_icd10_cd, '')||''', '''||coalesce(pb_icd10_des, '')||''', '''||
 coalesce(pb_grp_des, '')||''', '''||coalesce(pb_user_create, '')||''', '''||
 coalesce(pb_icd10cd_old, '')||''', '''||coalesce(pb_icd10_grp_cd, '')||''') go'
 from PBM_ICD10 where length(pb_icd10_cd)>=6





select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW'

CREATE view V_INSOPDPAT_F13_NEW
    (
        PB_CMP_CD,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        OP_ID_NO,
        OP_ASGN_DATE,
        OP_ASGN_TIME,
        IDTYPE,
        UUC,
        OP_DEP,
        DOB,
        Sex,
        FName,
        LName,
        TITLE
    ) AS
    
SELECT
    h.PB_CMP_CD,
    h.OP_ASGN_NO,
    b.OP_HN_LOCAL,
    coalesce(a.OP_ID_NO, '') AS OP_ID_NO,
    h.OP_ASGN_DATE,
    c.OP_ASGN_TIME,
    '1' AS IDTYPE,
    '1' AS UUC,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.op_birth AS DOB,
    (
    CASE
        WHEN a.op_sex='???'
        THEN '1'
        ELSE '2'
    END
    ) AS Sex,
    a.op_name AS FName,
    a.op_sname AS LName,
    coalesce(a.pb_pfx_des, '1') AS TITLE
FROM PBT_OPD_ICD10H h
LEFT JOIN
    OPM_PT a ON (h.OP_HN=a.op_hn)
LEFT JOIN
    OPM_PT_LOCAL b ON (b.OP_HN = a.OP_HN
    AND b.pb_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN c ON (h.PB_CMP_CD=c.PB_CMP_CD
    AND h.OP_HN = c.OP_HN
    AND h.op_vt_date = c.op_vt_date
    AND h.op_vt_no = c.op_vt_no
    AND h.op_asgn_date = c.op_asgn_date
    AND h.op_asgn_no = c.op_asgn_no)
LEFT JOIN
    FNT_RECEPT_HEAD d ON(h.pb_cmp_cd=d.pb_cmp_cd
    AND h.op_hn=d.op_hn
    AND h.op_vt_date=d.op_vt_date
    AND h.op_vt_no=d.op_vt_no
    AND h.op_asgn_no=d.op_asgn_no
    AND h.op_asgn_date=d.op_asgn_date)
LEFT JOIN
    fnm_pay f ON(d.fn_pay_cd=f.FN_PAY_CD) --left join
    --    PBT_OPD_ICD10H h on(c.pb_cmp_cd=h.pb_cmp_cd
    --     and c.op_hn=h.op_hn
    --     and c.op_vt_date=h.op_vt_date
    --     and c.op_vt_no=h.op_vt_no
    --     and c.op_asgn_no=h.op_asgn_no
    --     and c.op_asgn_date=h.op_asgn_date)
WHERE --b.pb_cmp_cd='1' and c.op_asgn_date between '2013-10-01' and '2013-10-01' and
    f.fn_pay_cd2='U'
    AND d.fn_pay_sts=''
    AND d.op_hn<>''
    AND d.fn_doc_type='003'
    AND c.dr_cd<>'NODOC'
    and b.OP_HN_LOCAL='2009016542'
    and h.PB_CMP_CD='1'
    and h.OP_ASGN_DATE between '2013-10-25' and '2013-10-25'
    
drop view V_INSOPDPAT_F13_NEW
    
CREATE view V_INSOPDPAT_F13_NEW
    (
        PB_CMP_CD,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        OP_ID_NO,
        OP_ASGN_DATE,
        OP_ASGN_TIME,
        IDTYPE,
        UUC,
        OP_DEP,
        DOB,
        Sex,
        FName,
        LName,
        TITLE
    ) AS
SELECT
    h.PB_CMP_CD,
    h.OP_ASGN_NO,
    b.OP_HN_LOCAL,
    coalesce(a.OP_ID_NO, '') AS OP_ID_NO,
    h.OP_ASGN_DATE,
    c.OP_ASGN_TIME,
    '1' AS IDTYPE,
    '1' AS UUC,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.op_birth AS DOB,
    (
    CASE
        WHEN rtrim(ltrim(a.op_sex))='นาย'
        THEN '1'
        ELSE '2'
    END
    ) AS Sex,
    a.op_name AS FName,
    a.op_sname AS LName,
    coalesce(a.pb_pfx_des, '1') AS TITLE
FROM PBT_OPD_ICD10H h
LEFT JOIN
    OPM_PT a ON (h.OP_HN=a.op_hn)
LEFT JOIN
    OPM_PT_LOCAL b ON (b.OP_HN = a.OP_HN
    AND b.pb_cmp_cd=h.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN c ON (h.PB_CMP_CD=c.PB_CMP_CD
    AND h.OP_HN = c.OP_HN
    AND h.op_vt_date = c.op_vt_date
    AND h.op_vt_no = c.op_vt_no
    AND h.op_asgn_date = c.op_asgn_date
    AND h.op_asgn_no = c.op_asgn_no)
LEFT JOIN
    FNT_RECEPT_HEAD d ON(h.pb_cmp_cd=d.pb_cmp_cd
    AND h.op_hn=d.op_hn
    AND h.op_vt_date=d.op_vt_date
    AND h.op_vt_no=d.op_vt_no
    AND h.op_asgn_no=d.op_asgn_no
    AND h.op_asgn_date=d.op_asgn_date)
LEFT JOIN
    fnm_pay f ON(d.fn_pay_cd=f.FN_PAY_CD) --left join
    --    PBT_OPD_ICD10H h on(c.pb_cmp_cd=h.pb_cmp_cd
    --     and c.op_hn=h.op_hn
    --     and c.op_vt_date=h.op_vt_date
    --     and c.op_vt_no=h.op_vt_no
    --     and c.op_asgn_no=h.op_asgn_no
    --     and c.op_asgn_date=h.op_asgn_date)
WHERE --b.pb_cmp_cd='1' and c.op_asgn_date between '2013-10-01' and '2013-10-01' and
    f.fn_pay_cd2='U'
    AND d.fn_pay_sts=''
    AND d.op_hn<>''
    AND d.fn_doc_type='003'
    AND c.dr_cd<>'NODOC'
    
    
    
    
select * from syscat.views where viewname='V_CHAD_F13_NEW'

DROP view V_CHAD_F13_NEW

CREATE view V_CHAD_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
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
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(b.fn_pay) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_qty AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    f.pb_req_cd AS itemcode
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2013016955' and a.op_asgn_date='2013-10-10' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U'
    AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')
    AND f.pb_req_qty<>0 --and a.PB_CMP_CD='1'
    --and f.op_hn='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd
    
SELECT * from fnt_op_keep where pb_cmp_cd='1' and op_hn='1992004271' and op_asgn_date='2013-10-01'

select * from   pbm_depart where pb_dep_cd='337'

select k.RECNO, k.fn_ref_no, k.* from lbt_detail  ld
left join fnt_op_keep k on ld.PB_CMP_CD=k.pb_cmp_cd and ld.LB_REQ_NO=k.fn_ref_no
and ld.lb_pri=k.fn_amt
where ld.pb_cmp_cd='1' and ld.lb_req_no='2013062357'
 
 
 select * from ipt_visit where ip_cmp_cd='1' and ip_an='2013009550'
 
 
select * from PBM_ICD10 where length(pb_icd10_cd)=6;
select * from OPT_ASSIGN where pb_cmp_Cd='1' and op_hn='2006026504' and op_vt_date='2013-11-12' and op_vt_no=163 and op_asgn_no=212
 
select * from OPT_ASSIGN where pb_cmp_Cd='1' and op_hn='2006026504' and op_vt_date='2013-11-12' and op_vt_no=163 and op_asgn_no=212

update OPT_ASSIGN set op_asgn_fn_sts='' where pb_cmp_Cd='1' and op_hn='2006026504' and op_vt_date='2013-11-12' and op_vt_no=163 and op_asgn_no=212

select * from search_oprefer where pb_cmp_cd='1' and op_vt_date='2013-10-01'


select * from syscat.views where viewname='V_CHACHT_F13_NEW'

select * from syscat.views where viewname='V_DRUG_F13_NEW'

drop view V_CHACHT_F13_NEW

CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    x.dr_cd
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd
    
drop view V_DRUG_F13_NEW

select * from FNT_OP_KEEP
    
CREATE view V_DRUG_F13_NEW
    (
        pb_cmp_cd,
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
        PH_DRUG_OPPP
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    --sum(round(f.fn_amt, 0)) AS PH_PRI,
    sum(f.fn_amt) AS PH_PRI,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    f.pb_req_cd AS PH_DRUG_CD,
    sum(f.pb_req_qty) AS PH_PAY_QNTY,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    q.ph_tradname,
    q.ph_unit_des,
    q.PH_drug_oppp
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
GROUP BY a.pb_cmp_cd,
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
    
select round(10.23, 2) from pbm_cmp where pb_cmp_cd='1'

select * from PBM_CMP

select * from fnt_op_keep where pb_cmp_cd='10' and op_hn='2008301057' and op_vt_date='2013-10-29'

select * from syscat.views where viewname='V_OOP_F13_NEW'


CREATE view V_OOP_F13_NEW
    (
        PB_CMP_CD,
        OP_HN_LOCAL,
        OP_ASGN_DATE,
        OP_DEP,
        OP_ASGN_NO,
        ICD9_DIAG_CD,
        OP_ID_NO,
        SERVPRICE,
        LICNO
    ) AS
SELECT
    a.PB_CMP_CD,
    f.OP_HN_LOCAL,
    a.OP_ASGN_DATE,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.OP_ASGN_NO,
    a.ICD9_DIAG_CD,
    b.OP_ID_NO,
    (GetORSumLab(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)) AS SERVPRICE,
    a.ICD9_DR_CD AS LICNO
FROM PBT_OPD_ICD9 a
LEFT JOIN
    OPM_PT b ON (a.op_hn=b.op_hn)
LEFT JOIN
    OPM_PT_LOCAL f ON (a.OP_HN=f.op_hn
    AND a.PB_CMP_CD=f.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN c ON (a.PB_CMP_CD = c.PB_CMP_CD
    AND a.OP_VT_NO = c.OP_VT_NO
    AND a.OP_VT_DATE = c.OP_VT_DATE
    AND a.OP_ASGN_DATE = c.OP_ASGN_DATE
    AND a.OP_ASGN_NO = c.OP_ASGN_NO
    AND a.OP_HN = c.OP_HN)
LEFT JOIN
    fnt_recept_head d ON (d.pb_cmp_cd=a.pb_cmp_cd
    AND d.op_hn=a.op_hn
    AND d.op_vt_no=a.op_vt_no
    AND d.op_vt_date=a.op_vt_date
    AND d.op_asgn_no=a.op_asgn_no
    AND d.op_asgn_date=a.op_asgn_date
    AND d.fn_pay_sts='')
INNER JOIN
    fnm_pay f ON(f.FN_PAY_CD=d.fn_pay_cd)
WHERE f.FN_PAY_CD2='U'
    AND d.fn_doc_type='003'
    
    
select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='1992004271' and op_vt_date='2013-10-01'

select * from syscat.views where viewname='V_CHAD_F13_NEW'

drop view V_CHAD_F13_NEW

CREATE view V_CHAD_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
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
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    --sum(b.fn_pay) AS FN_PAID_AMT,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    (case when f.pb_req_qty=0 then 1 else f.pb_req_qty end) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    f.pb_req_cd AS itemcode
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2013016955' and a.op_asgn_date='2013-10-10' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U'
    AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')
    --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    and (f.fn_ref_no<>'' or f.fn_ref_no is null or f.pb_req_type<>'' or f.pb_req_type is null)
    --and f.op_hn='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd


SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    --sum(b.fn_pay) AS FN_PAID_AMT,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    (case when f.pb_req_qty=0 then 1 else f.pb_req_qty end) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    f.pb_req_cd AS itemcode,
    f.fn_ref_no,
    f.pb_req_type,
    f.fn_cd
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
WHERE a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U'
    AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')
    --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --and (coalesce(f.fn_ref_no, '')<>'' or coalesce(f.pb_req_type, '')<>'')
    --and f.op_hn='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd,
    f.fn_ref_no,
    f.pb_req_type,
    f.fn_cd
    
drop view V_CHAD_F13_NEW
    
CREATE view V_CHAD_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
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
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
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
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    f.pb_req_cd AS itemcode--,
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
    AND c.fn_pay_cd2='U'
    AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    AND
    (                         ------- -
        f.fn_ref_no<>'' --OR f.fn_ref_no is null
        OR f.pb_req_type<>''-- OR f.pb_req_type is null
        or f.pb_req_no<>''
    ) --and f.op_hn='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd-- ,
--    f.pb_req_type,
  --  f.fn_ref_no

select * from syscat.views where viewname='V_CHAD_F13_NEW'

    
select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2013061089' and op_vt_date='2013-10-01'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2002013945' and op_vt_date='2013-10-01'


select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2006027368' and op_vt_date='2013-10-01'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2002009658' and op_vt_date='2013-10-29'



select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2002033912' and op_vt_date='2013-10-23'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2004036684' and op_vt_date='2013-10-31'

select * from LBT_HEAD where lb_req_no='2013062357' and pb_cmp_cd='1' and op_hn='1992004271' and op_vt_date='2013-10-01'

select * from LBT_DETAIL where lb_req_no='2013062357' and pb_cmp_cd='1'



CREATE TABLE opbkk_accident
(
  txid character varying(23),
  datetime_ae character varying(14),
  aetype character varying(2),
  aeplace character varying(2),
  typein_ae character varying(1),
  traffic character varying(1),
  vehicle character varying(2),
  alcohol character varying(1),
  nacrotic_drug character varying(1),
  belt character varying(1),
  helmet character varying(1),
  airway character varying(1),
  stopbleed character varying(1),
  splint character varying(1),
  fluid character varying(1),
  urgency character varying(1),
  coma_eye character varying(1),
  coma_speak character varying(1),
  coma_movement character varying(1),
  last_update character varying(14) DEFAULT to_char(now(), 'YYYYMMDDHH24MISS'::text),
  user_update integer DEFAULT 0,
  rfcar_fromhcode character varying(5),
  rfcar_tohcode character varying(5),
  rfcar_distance double precision,
  rfcar_charge double precision,
  status_id integer,
  CONSTRAINT unique_opbkk_accident UNIQUE (txid, aetype, datetime_ae, status_id)
)


CREATE TABLE opbkk_attachfile
(
  txid character varying(50) NOT NULL,
  file_name character varying(200) NOT NULL,
  file_type integer,
  date_send character varying(255),
  status_id integer NOT NULL,
  last_update character varying(14) NOT NULL DEFAULT to_char(now(), 'YYYYMMDDHH24MISS'::text),
  user_update integer NOT NULL DEFAULT 0,
  CONSTRAINT unique_opbkk_attach UNIQUE (txid, file_name, status_id)
)

CREATE TABLE opbkk_cha
(
  txid character varying(50) NOT NULL,
  chrgitem character varying(2) NOT NULL,
  amount double precision NOT NULL,
  status_id integer NOT NULL,
  last_update character varying(14) NOT NULL DEFAULT to_char(now(), 'YYYYMMDDHH24MISS'::text),
  user_update integer NOT NULL DEFAULT 0,
  price_ext double precision,
  CONSTRAINT unique_opbkk_cha UNIQUE (txid, chrgitem, status_id)
)

CREATE TABLE opbkk_chadetail
(
  txid character varying(50),
  clinic character varying(5),
  item_type character varying(2),
  item_code character varying(30),
  qty integer,
  price_total double precision,
  price_ext double precision,
  unitprice double precision,
  provider character varying(15),
  status_id integer,
  last_update character varying(14) DEFAULT to_char(now(), 'YYYYMMDDHH24MISS'::text),
  item_src integer,
  CONSTRAINT unique_chadetail UNIQUE (txid, item_code, item_type, status_id)
)

CREATE TABLE opbkk_diag
(
  txid character varying(50) NOT NULL,
  dxtype character varying(1) NOT NULL,
  diag character varying(7) NOT NULL,
  provider character varying(15),
  status_id integer NOT NULL,
  last_update character varying(14) NOT NULL DEFAULT to_char(now(), 'YYYYMMDDHH24MISS'::text),
  user_update integer NOT NULL DEFAULT 0,
  clinic character varying(5),
  CONSTRAINT unique_opbkk_diag UNIQUE (txid, diag, status_id)
)

CREATE TABLE opbkk_drug
(
  txid character varying(50) NOT NULL,
  qty double precision,
  price numeric(10,2),
  status_id integer,
  last_update character varying(14) DEFAULT to_char(now(), 'YYYYMMDDHH24MISS'::text),
  user_update integer DEFAULT 0,
  total_price numeric(10,2),
  unit character varying(30),
  provider character varying(15),
  clinic character varying(5),
  wcode character varying(30),
  didstd character varying(30),
  tmtcode character varying(30),
  price_ext double precision,
  CONSTRAINT unique_opbkk_drug UNIQUE (txid, wcode, status_id)
)

CREATE TABLE opbkk_labfu
(
  txid character varying(23) NOT NULL,
  labtest character varying(7),
  labresult numeric(7,2),
  last_update character varying(14) DEFAULT to_char(now(), 'YYYYMMDDHH24MISS'::text),
  status_id numeric(1,0),
  CONSTRAINT unique_opbkk_labfu UNIQUE (txid, labtest, status_id)
)

CREATE TABLE opbkk_proced
(
  txid character varying(50) NOT NULL,
  oper character varying(7) NOT NULL,
  provider character varying(15),
  status_id integer NOT NULL,
  last_update character varying(14) NOT NULL DEFAULT to_char(now(), 'YYYYMMDDHH24MISS'::text),
  user_update integer NOT NULL DEFAULT 0,
  serviceprice numeric(11,2),
  clinic character varying(5),
  CONSTRAINT unique_opbkk_proced UNIQUE (txid, oper, status_id)
)

CREATE TABLE opbkk_service
(
  autoid integer NOT NULL DEFAULT nextval('seq_opd_autoid'::regclass),
  txid character varying(50) NOT NULL, -- ตัวเลขอ้างอิงเคส
  hcode character varying(5) NOT NULL, -- รหัสสถานพยาบาลที่ให้การรักษา
  hn character varying(15) NOT NULL, -- เลขประจำตัวผู้ป่วย
  is_ae integer, -- ประเภทบริการ
  refer character varying(5) NOT NULL, -- รหัสสถานบริการที่ส่งผู้ป่วยมา
  refer_date character varying(14), -- วันเวลาที่ส่งต่อ
  dateopd character varying(14) NOT NULL,
  person_id character varying(13) NOT NULL, -- เลขประจำตัวประชาชน
  title character varying(30) NOT NULL,
  fname character varying(50) NOT NULL,
  lname character varying(50) NOT NULL,
  sex integer,
  dob character varying(14),
  hospmain character varying(5) NOT NULL,
  hospsub character varying(5) NOT NULL,
  hospmain_nhso character varying(5),
  hospsub_nhso character varying(5),
  detail character varying(200),
  approved integer NOT NULL,
  appeal_date character varying(255),
  clinic_approved_by character varying(100),
  clinic_approve_date character varying(255),
  nhso_approved_by character varying(100),
  nhso_approve_date character varying(255),
  err_code character varying(5),
  status_id integer NOT NULL,
  lot_no character varying(20),
  date_send character varying(14),
  clinic_reason text,
  nhso_reason text,
  create_date character varying(255),
  last_update character varying(14) NOT NULL,
  user_update integer NOT NULL,
  stma character varying(4),
  stmp character varying(4),
  stms character varying(4),
  refer_doc character varying(50), -- เลขที่เอกสารใบส่งตัว
  refer_nhso character varying(5),
  opd_memo text,
  require_doc_appeal double precision,
  edit_reference double precision,
  require_doc_memo text,
  cha_temp text,
  cha9_temp text,
  clinic_reason_id double precision,
  appeal_no double precision, -- ครั้งที่อุทธรณ์
  edit_appeal double precision,
  discount_type integer,
  discount_value double precision,
  vs_temp numeric(3,1), -- อุณหภูมิร่างกายขณะแรกรับ (เซลเซียส)...
  vs_sbp numeric(3,0), -- ความดันโลหิตซิสโตลิก (mmHg)...
  vs_dbp numeric(3,0), -- ความดันโลหิตไดแอสโตลิก (mmHg)...
  vs_pr numeric(3,0), -- อัตราการเต้นของชีพจร (ครั้งต่อนาที)...
  vs_rr numeric(3,0), -- อัตราการหายใจ (ครั้งต่อนาที)...
  hsubop character varying(5), -- หน่วยบริการปฐมภูมิ
  intime character varying(1), -- ช่วงเวลาการมารับบริการ
  typein character varying(1), -- ประเภทการมารับบริการ
  causein character varying(1), -- สาเหตุการส่งตัวผู้ป่วยมารับบริการ
  weight integer, -- น้ำหนัก ณ วันรับบริการ (กิโลกรัม)
  height integer, -- ส่วนสูง ณ วันรับบริการ (เซนติเมตร)
  typeout character varying(1), -- สถานะผู้ป่วยเมื่อเสร็จสิ้นบริการ
  referouthosp character varying(5),
  sourcetype character varying(1), -- 1=Manual Keyin  2=Import DBF
  appeal_status integer,
  maininscl character varying(5), -- ประเภทสิทธิการรักษา
  subinscl character varying(5), -- ประเภทสิทธิย่อยการรักษา
  purchaseprovince character varying(4), -- จังหวัดที่ขึ้นทะเบียน
  location character varying(1), -- ที่ตั้งของที่อยู่ผู้ป่วยที่มารับบริการ
  servplace character varying(1), -- สถานที่รับบริการ
  causeout character varying(1), -- สาเหตุการส่งต่อผู้ป่วย
  paid_model character varying(1),
  d_update integer,
  edit_data integer,
  invalid_data integer,
  CONSTRAINT opbkk_service_pkey PRIMARY KEY (autoid),
  CONSTRAINT unique_opbkk_service UNIQUE (hcode, hn, person_id, dateopd, status_id)
)

CREATE TABLE opbkk_spdiag
(
  txid character varying(50) NOT NULL,
  diag_code character varying(5) NOT NULL,
  qty integer NOT NULL,
  totalprice double precision NOT NULL,
  status_id integer NOT NULL,
  last_update character varying(14) NOT NULL DEFAULT to_char(now(), 'YYYYMMDDHH24MISS'::text),
  user_update integer NOT NULL DEFAULT 0,
  clinic character varying(5),
  unitprice double precision,
  stdprice double precision,
  reimburse double precision,
  totalreimburse double precision,
  item_type character varying(1),
  price_ext double precision,
  CONSTRAINT unique_opbkk_spdiag UNIQUE (txid, diag_code, status_id)
)

select * from PBM_CMP

search_oprefer



select * from syscat.views where viewname='SEARCH_OPREFER'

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
    ltrim(rtrim(char(e.op_asgn_time, local))) as op_asgn_time,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.dr_cd) AS doctor,
    d.fn_pay_des,
    b.op_id_no,
    b.pb_pfx_des,
    b.op_name,
    b.op_sname,
    b.op_birth,
    case when b.op_sex='ชาย' then 1 else 2 end as op_sex,
    e.op_chief
     --f.pb_nsho_id--, sum(f.fn_paid_amt) as fn_paid_amt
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
    AND a.ar_cd='480389' --and a.OP_VT_DATE='2012-09-24'
    --AND d.fn_pay_cd2='U' --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no


select * from opm_pt

select * from opt_assign

drop view search_oprefer

CREATE view search_oprefer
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
    ltrim(rtrim(char(e.op_asgn_time, local))) as op_asgn_time,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.dr_cd) AS doctor,
    d.fn_pay_des,
    b.op_id_no,
    b.pb_pfx_des,
    b.op_name,
    b.op_sname,
    b.op_birth,
    case when b.op_sex='ชาย' then 1 else 2 end as op_sex,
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
    a.fn_doc_type='003'
    AND a.FN_PAY_STS<>'CANCEL'
    AND d.fn_pay_cd2='U' --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no

select * from PBM_SSO_HEAD

select count(*) from PBM_SSO_DETAIL where SERVICE_id=12

select * from PBM_SSO_DETAIL where  ssoid='6015600988795'

select DRUG_CODE, DRUG_NAME, QTY, PRICE from DRUG_OPREFER where pb_cmp_cd='1' and op_hn='2013104022' and op_vt_date='2013-12-02' and op_vt_no=56 and op_asgn_date='2013-12-02' and op_asgn_no=88

select * from syscat.views where viewname='CHA_OPREFER'

select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2013012821'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2013036123' and op_vt_date='2013-10-16'

CREATE view CHA_OPREFER
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_paid_amt,
        fn_disc_amt,
        fn_doc_date,
        fn_doc_no,
        fn_expopfer_cd
    ) AS
    
SELECT
    rd.pb_cmp_cd,
    rd.fn_doc_type,
    sum(rd.fn_paid_amt) AS fn_paid_amt,
    sum(rd.fn_disc_amt) AS fn_disc_amt,
    rd.fn_doc_date,
    rd.fn_doc_no,
    fc.fn_expopfer_cd
FROM fnt_recept_detail rd
LEFT JOIN
    fnm_code fc ON (fc.fn_cd=rd.fn_cd) --left join FNM_EXPEND_GRP_OPREFER fopref on (fopref.fn_expgrp_cd=fc.fn_expopfer_cd)
WHERE --rd.fn_doc_no='2012061273' and rd.fn_doc_type='003' and pb_cmp_cd='1' and
    --fc.fn_expopfer_cd<>'' and
    rd.PB_CMP_CD='1' and rd.FN_DOC_NO ='2013160330' and rd.fn_doc_type='003'
GROUP BY rd.pb_cmp_cd,
    rd.fn_doc_type,
    rd.fn_doc_date,
    rd.fn_doc_no,
    fc.fn_expopfer_cd
    
SELECT
    rd.pb_cmp_cd,
    rd.fn_doc_type,
    sum(rd.fn_paid_amt) AS fn_paid_amt,
    sum(rd.fn_disc_amt) AS fn_disc_amt,
    rd.fn_doc_date,
    rd.fn_doc_no,
    fc.fn_expopfer_cd
FROM fnt_recept_detail rd
LEFT JOIN
    fnm_code fc ON (fc.fn_cd=rd.fn_cd) --left join FNM_EXPEND_GRP_OPREFER fopref on (fopref.fn_expgrp_cd=fc.fn_expopfer_cd)
WHERE --rd.fn_doc_no='2012061273' and rd.fn_doc_type='003' and pb_cmp_cd='1' and
    --fc.fn_expopfer_cd<>'' and
    rd.PB_CMP_CD='1' and rd.FN_DOC_NO ='2013160330' and rd.fn_doc_type='003'
GROUP BY rd.pb_cmp_cd,
    rd.fn_doc_type,
    rd.fn_doc_date,
    rd.fn_doc_no,
    fc.fn_expopfer_cd
    
select * from V_CHADETAIL where pb_cmp_cd='1' and OP_ASGN_DATE='2013-10-16' and op_hn_local='2013012821'


select * from syscat.views where viewname='V_CHAD_F13_NEW'

select * from PHM_DRUG

CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd
    ) AS
    
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    x.dr_cd
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd
    
select * from fnt_op_keep  where pb_cmp_cd='1' and op_vt_date='2013-10-10'
    
drop view V_CHADETAIL
    
CREATE view V_CHADETAIL
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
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
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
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
    AND a.FN_DOC_NO=b.fn_doc_no)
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
    --AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U'
    AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
--    --AND
--    ( ------- -
--        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
--        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
--        OR F.PB_REQ_NO<>''
--    ) --AND F.OP_HN='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    f.PB_DEP_CD,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no



CREATE view V_CHAD_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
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
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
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
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    f.pb_req_cd AS itemcode--,
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
    AND c.fn_pay_cd2='U'
    AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    AND
    ( ------- -
        f.fn_ref_no<>'' --OR f.fn_ref_no is null
        OR f.pb_req_type<>''-- OR f.pb_req_type is null
        OR f.pb_req_no<>''
    ) --and f.op_hn='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no


select * from FNT_OP_KEEP

select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2010029021'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2010076333' and op_asgn_date='2013-10-26'

select * from FNM_PAY where fn_pay_des like '%UC%';
where fn_pay_cd='ฆ'

alter table FNM_PAY add pb_cmp_sts varchar(20) default 'IN';

alter table FNM_PAY add pb_cmp_sts varchar(20) default 'IN';

alter table FNM_PAY add pb_uc_sts varchar(20) default '';

update FNM_PAY


update FNM_PAY set pb_cmp_sts=''

select * from fnm_pay

select * from syscat.views where viewname='V_OOP_F13_NEW'

drop view V_CHACHT_F13_NEW

CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd--,
        --FN_DOC_TYPE,
        --pb_cmp_sts
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    x.dr_cd--,
    --a.FN_DOC_TYPE,
    --c.pb_cmp_sts
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U'
    --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd
    
drop view V_CHAD_F13_NEW
    
CREATE view V_CHAD_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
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
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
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
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    f.pb_req_cd AS itemcode--,
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
    AND c.fn_pay_cd2='U'
    --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    AND
    ( ------- -
        f.fn_ref_no<>'' --OR f.fn_ref_no is null
        OR f.pb_req_type<>''-- OR f.pb_req_type is null
        OR f.pb_req_no<>''
    ) --and f.op_hn='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
    
DROP view V_DRUG_F13_NEW

 CREATE view V_DRUG_F13_NEW
    (
        pb_cmp_cd,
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
        PH_DRUG_OPPP
    ) AS
SELECT
    a.pb_cmp_cd,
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
    q.PH_drug_oppp
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_NO=b.fn_doc_no)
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
GROUP BY a.pb_cmp_cd,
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
    

DROP view V_ODX_F13_NEW

CREATE view V_ODX_F13_NEW
    (
        pb_cmp_cd,
        op_asgn_date,
        op_asgn_no,
        op_hn_local, --ip_an,
        ICD10TYPE,
        ICD10_DIAG_CD,
        OP_ID_NO,
        LICNO,
        CLINIC,
        fn_pay_cd
    ) AS
SELECT DISTINCT
    a.pb_cmp_cd,
    a.op_asgn_date,
    a.op_asgn_no,
    c.op_hn_local, --'' AS ip_an,
    (
    CASE
        WHEN a.ICD10_TYPE = 1
        THEN '1'
        WHEN a.ICD10_TYPE = 2
        THEN '2'
        WHEN a.ICD10_TYPE = 3
        THEN '3'
        WHEN a.ICD10_TYPE = 4
        THEN '5'
        ELSE '4'
    END
    ) AS ICD10TYPE,
    a.ICD10_DIAG_CD,
    b.OP_ID_NO,
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) AS LICNO, --dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --'0'||dr_dep_no(f.pb_cmp_cd, f.icd10_dr_cd)||'2' as CLINIC,
    --'0011' AS CLINIC,
    fn_clinic_nhso(e.PB_DEP_CD) AS CLINIC,
    h.fn_pay_cd
FROM pbt_opd_icd10d a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON (c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=a.op_hn)
LEFT JOIN
    opt_assign e ON (e.pb_cmp_cd=a.pb_cmp_cd
    AND e.op_hn=a.op_hn
    AND e.op_vt_no=a.op_vt_no
    AND e.op_vt_date=a.op_vt_date
    AND e.op_asgn_no=a.op_asgn_no
    AND e.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    pbt_opd_icd10h f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.op_hn=a.op_hn
    AND f.op_vt_no=a.op_vt_no
    AND f.op_vt_date=a.op_vt_date
    AND f.op_asgn_no=a.op_asgn_no
    AND f.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    fnt_recept_head h ON (h.pb_cmp_cd=a.pb_cmp_cd
    AND h.op_hn=a.op_hn
    AND h.op_vt_no=a.op_vt_no
    AND h.op_vt_date=a.op_vt_date
    AND h.op_asgn_no=a.op_asgn_no
    AND h.op_asgn_date=a.op_asgn_date
    AND h.fn_pay_sts='')
LEFT JOIN
    fnm_pay g ON(g.fn_pay_cd=h.fn_pay_cd)
WHERE h.fn_pay_cd<>''
    AND g.fn_pay_cd2='U'
    --AND G.PB_CMP_sts=''
    AND f.op_hn<>''
    AND h.fn_doc_type='003'
    
DROP view V_OOP_F13_NEW
    
CREATE view V_OOP_F13_NEW
    (
        PB_CMP_CD,
        OP_HN_LOCAL,
        OP_ASGN_DATE,
        OP_DEP,
        OP_ASGN_NO,
        ICD9_DIAG_CD,
        OP_ID_NO,
        SERVPRICE,
        LICNO
    ) AS
SELECT
    a.PB_CMP_CD,
    f.OP_HN_LOCAL,
    a.OP_ASGN_DATE,
    fn_clinic_nhso(c.PB_DEP_CD) AS OP_DEP,
    a.OP_ASGN_NO,
    a.ICD9_DIAG_CD,
    b.OP_ID_NO,
    (GetORSumLab(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumService(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)+ GetORSumXRAY(a.pb_cmp_cd, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no)) AS SERVPRICE,
    a.ICD9_DR_CD AS LICNO
FROM PBT_OPD_ICD9 a
LEFT JOIN
    OPM_PT b ON (a.op_hn=b.op_hn)
LEFT JOIN
    OPM_PT_LOCAL f ON (a.OP_HN=f.op_hn
    AND a.PB_CMP_CD=f.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN c ON (a.PB_CMP_CD = c.PB_CMP_CD
    AND a.OP_VT_NO = c.OP_VT_NO
    AND a.OP_VT_DATE = c.OP_VT_DATE
    AND a.OP_ASGN_DATE = c.OP_ASGN_DATE
    AND a.OP_ASGN_NO = c.OP_ASGN_NO
    AND a.OP_HN = c.OP_HN)
LEFT JOIN
    fnt_recept_head d ON (d.pb_cmp_cd=a.pb_cmp_cd
    AND d.op_hn=a.op_hn
    AND d.op_vt_no=a.op_vt_no
    AND d.op_vt_date=a.op_vt_date
    AND d.op_asgn_no=a.op_asgn_no
    AND d.op_asgn_date=a.op_asgn_date
    AND d.fn_pay_sts='')
INNER JOIN
    fnm_pay f ON(f.FN_PAY_CD=d.fn_pay_cd)
WHERE f.FN_PAY_CD2='U'
  --F.PB_CMP_STS=''
    AND d.fn_doc_type='003'
    
select * from syscat.views where viewname='V_CHACHT_F13_NEW'

drop view V_CHACHT_F13_NEW

CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd--,
        --FN_DOC_TYPE,
        --pb_cmp_sts
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    x.dr_cd--,
    --a.FN_DOC_TYPE,
    --c.pb_cmp_sts
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_Type=b.FN_DOC_Type)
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd
    
select * from syscat.views where viewname='V_CHACHT_F13_NEW'

CREATE view V_CHACHT_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        fn_pay_cd,
        dr_cd--,
        --FN_DOC_TYPE,
        --pb_cmp_sts
    ) AS
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    x.dr_cd--,
    --a.FN_DOC_TYPE,
    --c.pb_cmp_sts
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_Type=b.FN_DOC_Type)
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    AND x.dr_cd<>'NODOC'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd
    
select * from syscat.views where viewname='V_CHAD_F13_NEW'

drop view V_CHAD_F13_NEW

CREATE view V_CHAD_F13_NEW
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        fn_changeitem_cd,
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
    s.op_hn_local,
    a.op_asgn_date,
    g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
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
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    f.pb_req_cd AS itemcode--,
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
    AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    AND
    ( ------- -
        f.fn_ref_no<>'' --OR f.fn_ref_no is null
        OR f.pb_req_type<>''-- OR f.pb_req_type is null
        OR f.pb_req_no<>''
    ) --and f.op_hn='1992005514'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_asgn_no,
    a.fn_pay_cd,
    a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no


select * from syscat.views where viewname='V_DRUG_F13_NEW'

drop view V_DRUG_F13_NEW

CREATE view V_DRUG_F13_NEW
    (
        pb_cmp_cd,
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
        PH_DRUG_OPPP
    ) AS
SELECT
    a.pb_cmp_cd,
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
    q.PH_drug_oppp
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
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --and f.pb_req_qty<>0
    --AND c.pb_cmp_sts=''
    AND f.pb_req_qty<>0
    AND f.pb_modu_cd='PHAR'
    AND g.fn_changeitem_cd='31'
GROUP BY a.pb_cmp_cd,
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
    
select * from syscat.views where viewname='V_ODX_F13_NEW'

drop view V_ODX_F13_NEW

CREATE view V_ODX_F13_NEW
    (
        pb_cmp_cd,
        op_asgn_date,
        op_asgn_no,
        op_hn_local, --ip_an,
        ICD10TYPE,
        ICD10_DIAG_CD,
        OP_ID_NO,
        LICNO,
        CLINIC,
        fn_pay_cd
    ) AS
SELECT DISTINCT
    a.pb_cmp_cd,
    a.op_asgn_date,
    a.op_asgn_no,
    c.op_hn_local, --'' AS ip_an,
    (
    CASE
        WHEN a.ICD10_TYPE = 1
        THEN '1'
        WHEN a.ICD10_TYPE = 2
        THEN '2'
        WHEN a.ICD10_TYPE = 3
        THEN '3'
        WHEN a.ICD10_TYPE = 4
        THEN '5'
        ELSE '4'
    END
    ) AS ICD10TYPE,
    a.ICD10_DIAG_CD,
    b.OP_ID_NO,
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) AS LICNO, --dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --'0'||dr_dep_no(f.pb_cmp_cd, f.icd10_dr_cd)||'2' as CLINIC,
    --'0011' AS CLINIC,
    fn_clinic_nhso(e.PB_DEP_CD) AS CLINIC,
    h.fn_pay_cd
FROM pbt_opd_icd10d a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON (c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=a.op_hn)
LEFT JOIN
    opt_assign e ON (e.pb_cmp_cd=a.pb_cmp_cd
    AND e.op_hn=a.op_hn
    AND e.op_vt_no=a.op_vt_no
    AND e.op_vt_date=a.op_vt_date
    AND e.op_asgn_no=a.op_asgn_no
    AND e.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    pbt_opd_icd10h f ON (f.pb_cmp_cd=a.pb_cmp_cd
    AND f.op_hn=a.op_hn
    AND f.op_vt_no=a.op_vt_no
    AND f.op_vt_date=a.op_vt_date
    AND f.op_asgn_no=a.op_asgn_no
    AND f.op_asgn_date=a.op_asgn_date)
LEFT JOIN
    fnt_recept_head h ON (h.pb_cmp_cd=a.pb_cmp_cd
    AND h.op_hn=a.op_hn
    AND h.op_vt_no=a.op_vt_no
    AND h.op_vt_date=a.op_vt_date
    AND h.op_asgn_no=a.op_asgn_no
    AND h.op_asgn_date=a.op_asgn_date
    AND h.fn_pay_sts='')
LEFT JOIN
    fnm_pay g ON(g.fn_pay_cd=h.fn_pay_cd)
WHERE h.fn_pay_cd<>''
    AND g.fn_pay_cd2='U' --AND G.PB_CMP_sts=''
    AND f.op_hn<>''
    AND h.fn_doc_type='003'
    
select * from syscat.views where viewname='V_OOP_F13_NEW'

drop view V_OOP_F13_NEW

select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2018019958';

select * from opt_assign where pb_cmp_cd='1' and op_hn='2018064712' and op_asgn_no=1056;

update opt_assign set op_asgn_time='16:05:45' where pb_cmp_cd='1' and op_hn='2018064712' and op_asgn_no=1056;