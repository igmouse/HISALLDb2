select * from opt_assign;

drop view odx_f13;


create view odx_f13
    (
        pb_cmp_cd,
        op_asgn_date,
        op_asgn_no,
        op_hn_local,
        ip_an,
        ICD10TYPE,
        ICD10_DIAG_CD,
        OP_ID_NO,
        LICNO,
        CLINIC,
        fn_pay_cd
    ) as
select distinct
    a.pb_cmp_cd,
    a.op_asgn_date,
    a.op_asgn_no,
    c.op_hn_local,
    '' as ip_an,
    (
    case
        when a.ICD10_TYPE = 1
        then '1'
        when a.ICD10_TYPE = 2
        then '2'
        when a.ICD10_TYPE = 3
        then '3'
        when a.ICD10_TYPE = 4
        then '5'
        else '4'
    end
    ) as ICD10TYPE,
    a.ICD10_DIAG_CD,
    b.OP_ID_NO,
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --'0'||dr_dep_no(f.pb_cmp_cd, f.icd10_dr_cd)||'2' as CLINIC,
    '0011' as CLINIC,
    h.fn_pay_cd
from pbt_opd_icd10d a
left join
    opm_pt b on(b.op_hn=a.op_hn)
left join
    opm_pt_local c on (c.pb_cmp_cd=a.pb_cmp_cd
    and c.op_hn=a.op_hn)
left join
    opt_assign e on (e.pb_cmp_cd=a.pb_cmp_cd
    and e.op_hn=a.op_hn
    and e.op_vt_no=a.op_vt_no
    and e.op_vt_date=a.op_vt_date
    and e.op_asgn_no=a.op_asgn_no
    and e.op_asgn_date=a.op_asgn_date)
left join
    pbt_opd_icd10h f on (f.pb_cmp_cd=a.pb_cmp_cd
    and f.op_hn=a.op_hn
    and f.op_vt_no=a.op_vt_no
    and f.op_vt_date=a.op_vt_date
    and f.op_asgn_no=a.op_asgn_no
    and f.op_asgn_date=a.op_asgn_date)
left join
    fnt_recept_head h on (h.pb_cmp_cd=a.pb_cmp_cd
    and h.op_hn=a.op_hn
    and h.op_vt_no=a.op_vt_no
    and h.op_vt_date=a.op_vt_date
    and h.op_asgn_no=a.op_asgn_no
    and h.op_asgn_date=a.op_asgn_date
    and h.fn_pay_sts='')
where h.fn_pay_cd<>''
    and (e.op_asgn_fn_sts='LOCKED' or e.op_asgn_fn_sts<>'TRN')
union all
select distinct
    a.pb_cmp_cd,
    j.op_asgn_date,
    j.op_asgn_no,
    c.op_hn_local,
    a.ip_an,
    (
    case
        when a.ICD10_TYPE = 1
        then '1'
        when a.ICD10_TYPE = 2
        then '2'
        when a.ICD10_TYPE = 3
        then '3'
        when a.ICD10_TYPE = 4
        then '5'
        else '4'
    end
    ) as ICD10TYPE,
    a.ICD10_DIAG_CD,
    b.OP_ID_NO,
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --case when(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) is null) then ''
    --else REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', '') end
    --as LICNO,
    --REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', '') as LICNO,
    --rtrim(ltrim(REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', ''))) as LICNO,
    '1011' as CLINIC,
    h.fn_pay_cd
from pbt_ipd_icd10d a
left join
    ipt_visit j on(j.ip_cmp_cd=a.pb_cmp_cd
    and j.ip_an=a.ip_an)
left join
    opm_pt b on(b.op_hn=j.op_hn)
left join
    opm_pt_local c on (c.pb_cmp_cd=j.ip_cmp_cd
    and c.op_hn=j.op_hn)
left join
    opt_assign e on (e.pb_cmp_cd=j.ip_cmp_cd
    and e.op_hn=j.op_hn
    and e.op_vt_no=j.op_vt_no
    and e.op_vt_date=j.op_vt_date
    and e.op_asgn_no=j.op_asgn_no
    and e.op_asgn_date=j.op_asgn_date)
left join
    pbt_ipd_icd10h f on (f.pb_cmp_cd=a.pb_cmp_cd
    and f.ip_an=a.ip_an)
left join
    fnt_recept_head h on (h.pb_cmp_cd=j.ip_cmp_cd
    and h.ip_an=j.ip_an
    and h.fn_pay_sts='')
where h.fn_pay_cd<>''




select distinct
    a.pb_cmp_cd,
    a.op_asgn_date,
    a.op_asgn_no,
    c.op_hn_local,
    (
    case
        when a.ICD10_TYPE = 1
        then '1'
        when a.ICD10_TYPE = 2
        then '2'
        when a.ICD10_TYPE = 3
        then '3'
        when a.ICD10_TYPE = 4
        then '5'
        else '4'
    end
    ) as ICD10TYPE,
    a.ICD10_DIAG_CD,
    b.OP_ID_NO,
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --'0'||dr_dep_no(f.pb_cmp_cd, f.icd10_dr_cd)||'2' as CLINIC,
    '0011' as CLINIC,
    h.fn_pay_cd
from pbt_opd_icd10d a
left join
    opm_pt b on(b.op_hn=a.op_hn)
left join
    opm_pt_local c on (c.pb_cmp_cd=a.pb_cmp_cd
    and c.op_hn=a.op_hn)
left join
    opt_assign e on (e.pb_cmp_cd=a.pb_cmp_cd
    and e.op_hn=a.op_hn
    and e.op_vt_no=a.op_vt_no
    and e.op_vt_date=a.op_vt_date
    and e.op_asgn_no=a.op_asgn_no
    and e.op_asgn_date=a.op_asgn_date)
left join
    pbt_opd_icd10h f on (f.pb_cmp_cd=a.pb_cmp_cd
    and f.op_hn=a.op_hn
    and f.op_vt_no=a.op_vt_no
    and f.op_vt_date=a.op_vt_date
    and f.op_asgn_no=a.op_asgn_no
    and f.op_asgn_date=a.op_asgn_date)
left join
    fnt_recept_head h on (h.pb_cmp_cd=a.pb_cmp_cd
    and h.op_hn=a.op_hn
    and h.op_vt_no=a.op_vt_no
    and h.op_vt_date=a.op_vt_date
    and h.op_asgn_no=a.op_asgn_no
    and h.op_asgn_date=a.op_asgn_date
    and h.fn_pay_sts='')
where h.fn_pay_cd<>'' and e.op_asgn_fn_sts='LOCKED' and e.op_asgn_fn_sts<>'TRN'
union all
select distinct
    a.pb_cmp_cd,
    j.op_asgn_date,
    j.op_asgn_no,
    c.op_hn_local,
    (
    case
        when a.ICD10_TYPE = 1
        then '1'
        when a.ICD10_TYPE = 2
        then '2'
        when a.ICD10_TYPE = 3
        then '3'
        when a.ICD10_TYPE = 4
        then '5'
        else '4'
    end
    ) as ICD10TYPE,
    a.ICD10_DIAG_CD,
    b.OP_ID_NO,
    Repz(f.pb_cmp_cd, f.icd10_dr_cd) as LICNO, --case when(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd) is null) then ''
    --else REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', '') end
    --as LICNO,
    --REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', '') as LICNO,
    --rtrim(ltrim(REPLACE(dr_lic_no(f.pb_cmp_cd, f.icd10_dr_cd), '.', ''))) as LICNO,
    '1011' as CLINIC,
    h.fn_pay_cd
from pbt_ipd_icd10d a
left join
    ipt_visit j on(j.ip_cmp_cd=a.pb_cmp_cd
    and j.ip_an=a.ip_an)
left join
    opm_pt b on(b.op_hn=j.op_hn)
left join
    opm_pt_local c on (c.pb_cmp_cd=j.ip_cmp_cd
    and c.op_hn=j.op_hn)
left join
    opt_assign e on (e.pb_cmp_cd=j.ip_cmp_cd
    and e.op_hn=j.op_hn
    and e.op_vt_no=j.op_vt_no
    and e.op_vt_date=j.op_vt_date
    and e.op_asgn_no=j.op_asgn_no
    and e.op_asgn_date=j.op_asgn_date)
left join
    pbt_ipd_icd10h f on (f.pb_cmp_cd=a.pb_cmp_cd
    and f.ip_an=a.ip_an)
left join
    fnt_recept_head h on (h.pb_cmp_cd=j.ip_cmp_cd
    and h.ip_an=j.ip_an
    and h.fn_pay_sts='')
where h.fn_pay_cd<>'' and a.PB_CMP_CD ='1' " + sql_ + " ORDER BY OPT_ASSIGN.OP_ASGN_DATE, OPT_ASSIGN.OP_ASGN_NO ";




select
    *
from odx_f13 as OPT_ASSIGN
where OPT_ASSIGN.OP_ASGN_DATE BETWEEN '2011-12-01' AND '2011-12-01'
    AND OPT_ASSIGN.PB_CMP_CD ='1'
    AND
    (
        OPT_ASSIGN.FN_PAY_CD = 'Í' OR OPT_ASSIGN.FN_PAY_CD = 'Á' OR OPT_ASSIGN.FN_PAY_CD = 'À' OR OPT_ASSIGN.FN_PAY_CD = '¿' OR OPT_ASSIGN.FN_PAY_CD = '¾' OR OPT_ASSIGN.FN_PAY_CD = '»' OR OPT_ASSIGN.FN_PAY_CD = 'º' OR OPT_ASSIGN.FN_PAY_CD= '¹' OR OPT_ASSIGN.FN_PAY_CD = '¸' OR OPT_ASSIGN.FN_PAY_CD = '·' OR OPT_ASSIGN.FN_PAY_CD = '¶' OR OPT_ASSIGN.FN_PAY_CD = 'µ' OR OPT_ASSIGN.FN_PAY_CD = '´' OR OPT_ASSIGN.FN_PAY_CD = '³' OR OPT_ASSIGN.FN_PAY_CD = '²%' OR OPT_ASSIGN.FN_PAY_CD = '±' OR OPT_ASSIGN.FN_PAY_CD = '°' OR OPT_ASSIGN.FN_PAY_CD = '¯' OR OPT_ASSIGN.FN_PAY_CD = '­' OR OPT_ASSIGN.FN_PAY_CD = '«' OR OPT_ASSIGN.FN_PAY_CD = 'ª' OR OPT_ASSIGN.FN_PAY_CD = '©' OR OPT_ASSIGN.FN_PAY_CD = '¨' OR OPT_ASSIGN.FN_PAY_CD = '§' OR OPT_ASSIGN.FN_PAY_CD = '¦' OR OPT_ASSIGN.FN_PAY_CD = '¤' OR OPT_ASSIGN.FN_PAY_CD = '¢' OR OPT_ASSIGN.FN_PAY_CD = '¡¤' OR OPT_ASSIGN.FN_PAY_CD = '¡¢' OR OPT_ASSIGN.FN_PAY_CD = '¡¡' OR OPT_ASSIGN.FN_PAY_CD = '¡' OR OPT_ASSIGN.FN_PAY_CD = 'L' OR OPT_ASSIGN.FN_PAY_CD = 'K' OR OPT_ASSIGN.FN_PAY_CD = 'J' OR OPT_ASSIGN.FN_PAY_CD = 'F' OR OPT_ASSIGN.FN_PAY_CD = 'C' OR OPT_ASSIGN.FN_PAY_CD = 'B' OR OPT_ASSIGN.FN_PAY_CD = '18' OR OPT_ASSIGN.FN_PAY_CD = '17' OR OPT_ASSIGN.FN_PAY_CD = '16' OR OPT_ASSIGN.FN_PAY_CD = '15' OR OPT_ASSIGN.FN_PAY_CD = '14' OR OPT_ASSIGN.FN_PAY_CD = '12' OR OPT_ASSIGN.FN_PAY_CD = '13' OR OPT_ASSIGN.FN_PAY_CD = 'M' OR OPT_ASSIGN.FN_PAY_CD = 'N'
    )
ORDER BY OPT_ASSIGN.OP_ASGN_DATE,
    OPT_ASSIGN.OP_ASGN_NO
    
drop view F13_DRUG;
    
create view F13_DRUG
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
        FN_PAY_CD
    ) as
select
    a.PB_CMP_CD ,
    a.OP_ASGN_DATE ,
    a.OP_ASGN_NO ,
    f.OP_HN_LOCAL ,
    c.PH_DRUG_OPPP ,
    b.PH_DRUG_CD ,
    sum(
    case
        when b.PH_DOC_TYPE='PAYOPD'
        then b.PH_PAY_QNTY
        when b.PH_DOC_TYPE='RETOPD'
        then -b.PH_RET_QNTY
    end
    ) as PH_PAY_QNTY ,
    avg(
    case
        when b.PH_DOC_TYPE='PAYOPD'
        then b.PH_PRI
        when b.PH_DOC_TYPE='RETOPD'
        then b.PH_PRI
    end
    ) as PH_PRI ,
    c.PH_UNIT_DES ,
    c.PH_TRADNAME,
    d.FN_PAY_CD
from pht_ohreq a
left join
    opt_assign d on a.PB_CMP_CD=d.PB_CMP_CD
    and a.OP_VT_DATE=d.OP_VT_DATE
    and a.OP_VT_NO=d.OP_VT_NO
    and a.OP_ASGN_DATE=d.OP_ASGN_DATE
    and a.OP_ASGN_NO=d.OP_ASGN_NO
left join
    pbm_cmp e on(a.PB_CMP_CD=e.pb_cmp_cd)
left join
    opm_pt_local f on(a.OP_HN=f.op_hn) ,
    pht_odreq b,
    PHM_DRUG c
where a.PB_CMP_CD=b.PB_CMP_CD
    and a.PB_DEP_CD=b.PB_DEP_CD
    and a.PH_DOC_TYPE=b.PH_DOC_TYPE
    and a.PH_DOC_NO=b.PH_DOC_NO
    and b.PH_DRUG_CD=c.PH_DRUG_CD
    and c.PH_TYPE_CD in ('101')
    and a.PB_CMP_CD ='1' -- and a.OP_ASGN_DATE= '2012-02-01' and a.OP_ASGN_NO=24
group by a.PB_CMP_CD,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    f.OP_HN_LOCAL,
    c.PH_DRUG_OPPP,
    b.PH_DRUG_CD,
    c.PH_UNIT_DES,
    c.PH_TRADNAME,
    d.FN_PAY_CD
having sum(
    case
        when b.PH_DOC_TYPE='PAYOPD'
        then b.PH_PAY_QNTY
        when b.PH_DOC_TYPE='RETOPD'
        then -b.PH_RET_QNTY
    end
    )>0
    
select
    *
from F13_DRUG as OPT_ASSIGN
where OPT_ASSIGN.OP_ASGN_DATE BETWEEN '2011-12-01' AND '2011-12-01'
    AND
    (
        OPT_ASSIGN.FN_PAY_CD = 'Í' OR OPT_ASSIGN.FN_PAY_CD = 'Á' OR OPT_ASSIGN.FN_PAY_CD = 'À' OR OPT_ASSIGN.FN_PAY_CD = '¿' OR OPT_ASSIGN.FN_PAY_CD = '¾' OR OPT_ASSIGN.FN_PAY_CD = '»' OR OPT_ASSIGN.FN_PAY_CD = 'º' OR OPT_ASSIGN.FN_PAY_CD= '¹' OR OPT_ASSIGN.FN_PAY_CD = '¸' OR OPT_ASSIGN.FN_PAY_CD = '·' OR OPT_ASSIGN.FN_PAY_CD = '¶' OR OPT_ASSIGN.FN_PAY_CD = 'µ' OR OPT_ASSIGN.FN_PAY_CD = '´' OR OPT_ASSIGN.FN_PAY_CD = '³' OR OPT_ASSIGN.FN_PAY_CD = '²%' OR OPT_ASSIGN.FN_PAY_CD = '±' OR OPT_ASSIGN.FN_PAY_CD = '°' OR OPT_ASSIGN.FN_PAY_CD = '¯' OR OPT_ASSIGN.FN_PAY_CD = '­' OR OPT_ASSIGN.FN_PAY_CD = '«' OR OPT_ASSIGN.FN_PAY_CD = 'ª' OR OPT_ASSIGN.FN_PAY_CD = '©' OR OPT_ASSIGN.FN_PAY_CD = '¨' OR OPT_ASSIGN.FN_PAY_CD = '§' OR OPT_ASSIGN.FN_PAY_CD = '¦' OR OPT_ASSIGN.FN_PAY_CD = '¤' OR OPT_ASSIGN.FN_PAY_CD = '¢' OR OPT_ASSIGN.FN_PAY_CD = '¡¤' OR OPT_ASSIGN.FN_PAY_CD = '¡¢' OR OPT_ASSIGN.FN_PAY_CD = '¡¡' OR OPT_ASSIGN.FN_PAY_CD = '¡' OR OPT_ASSIGN.FN_PAY_CD = 'L' OR OPT_ASSIGN.FN_PAY_CD = 'K' OR OPT_ASSIGN.FN_PAY_CD = 'J' OR OPT_ASSIGN.FN_PAY_CD = 'F' OR OPT_ASSIGN.FN_PAY_CD = 'C' OR OPT_ASSIGN.FN_PAY_CD = 'B' OR OPT_ASSIGN.FN_PAY_CD = '18' OR OPT_ASSIGN.FN_PAY_CD = '17' OR OPT_ASSIGN.FN_PAY_CD = '16' OR OPT_ASSIGN.FN_PAY_CD = '15' OR OPT_ASSIGN.FN_PAY_CD = '14' OR OPT_ASSIGN.FN_PAY_CD = '12' OR OPT_ASSIGN.FN_PAY_CD = '13' OR OPT_ASSIGN.FN_PAY_CD = 'M' OR OPT_ASSIGN.FN_PAY_CD = 'N'
    )
ORDER BY OPT_ASSIGN.OP_ASGN_DATE,
    OPT_ASSIGN.OP_ASGN_NO
    
    
select * from opt_assign where pb_cmp_cd='1' and op_hn='2009039168' and op_vt_date='2011-12-01' and op_vt_no=32

select count(*) from opt_assign where pb_cmp_cd='50' and op_vt_date='2012-02-24' and ar_code='550053'

update opt_assign set ar_code='550054' where pb_cmp_cd='50' and op_vt_date='2012-02-24' and ar_code='550053'

update opt_assign set ar_code='550055' where pb_cmp_cd='50' and op_vt_date='2012-02-24' and ar_code='540272'