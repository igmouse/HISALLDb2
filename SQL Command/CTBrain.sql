select * from ipt_visit where ip_cmp_cd='1' and ip_an='2014008186'

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2014008186' and fn_cd='110502'

update fnt_ip_keep set fn_amt = 8050 where recno=7283764

select * from XRT_HEAD where pb_cmp_cd='1' and xr_req_no='2014031025' and xr_req_type='XRAY'

select * from XRT_DETAIL where pb_cmp_cd='1' and xr_req_no='2014031025' and xr_cd='CTS HD'

update XRT_DETAIL set xr_pri=8050 where pb_cmp_cd='1' and xr_req_no='2014031025' and xr_cd='CTS HD'

SELECT
    (
    CASE b.icd10_type
        WHEN 1
        THEN 'โรคหลัก'
        WHEN 2
        THEN 'โรคร่วม'
        WHEN 3
        THEN 'โรคแทรก'
        WHEN 4
        THEN 'โรคอื่นๆ'
        WHEN 5
        THEN 'สาเหตุการบาดเจ็บภายนอก'
    END
    ) AS ICD10Type,
    b.icd10_diag_cd,
    c.pb_icd10_des
FROM PBT_IPD_ICD10H a
LEFT JOIN
    PBT_IPD_ICD10D b ON (a.PB_CMP_CD=b.pb_cmp_cd
    AND b.ip_an=a.ip_an)
LEFT JOIN
    pbm_icd10 c ON (c.pb_icd10_cd=b.icd10_diag_cd)
WHERE a.pb_cmp_cd='1'
    AND a.ip_an='2004005516'
    
select * from syscat.functions where funcname like 'F_COM%'
    
select * from PBT_IPD_ICD10D

select * from PBT_IPD_ICD10D where pb_cmp_cd='2'

select * from PBM_ICD10

drop function F_ICD10_REPORT1

create function F_ICD10_REPORT1(ipb_cmp_cd varchar(20), iip_an varchar(20))
returns varchar(4000)
--LANGUAGE SQL
begin atomic
  DECLARE result varchar(4000) default '';
  FOR v_row AS SELECT b.pb_icd10_des FROM PBT_IPD_ICD10D a
    left join pbm_icd10 b on(a.ICD10_DIAG_CD=b.pb_icd10_cd)
    where a.PB_CMP_CD=ipb_cmp_cd and a.IP_AN=iip_an
  DO
    set result = result||', '||v_row.pb_icd10_des;
  END FOR;
  if (result='') then
    return '';
  end if;
  return substr(result, 2, length(result)-1);
end


select F_ICD10_REPORT1('2', '2014000056') from PBM_CMP where pb_cmp_cd='1'

select ID, LOCALHOSPITALNUMBER, HOSPITALNUMBER, SUBDEPARTMENT, PTNAME, CHRONICDISEASE, REQUESTDATE, SEARCHDATE, RECEIVINGDATE, RECEIVEDDATE, STATUS from v_RequestCard where CompanyCode='1' and STATUS='REQUEST' order by ID ASC

select ID, LOCALHOSPITALNUMBER, HOSPITALNUMBER, SUBDEPARTMENT, PTNAME, CHRONICDISEASE, REQUESTDATE, SEARCHDATE, RECEIVINGDATE, RECEIVEDDATE, STATUS from v_RequestCard where CompanyCode='1' and STATUS='SEARCH' order by ID ASC

select * from opt_assign where pb_cmp_cd='1' and op_vt_date='2014-11-12'


select * from PBT_OPD_ICD9

select * from

select pb_icd9_cd, pb_icd9_des from PBM_ICD9

select pb_icd9_cd, pb_icd9_des, count(pb_icd9_cd) from PBM_ICD9 group by pb_icd9_cd, pb_icd9_des having count(pb_icd9_cd)=1

select pb_icd9_cd, pb_icd9_des from PBM_ICD9 where pb_icd9_cd='016'

select * from DRM_PROCEDURE

select * from DRM_PROCEDURE group by pb_icd9_cd

select * from

select * from PBM_ICD9 where pb_icd9_cd='2764'

drop index IDX_DRMPROCEDURE1

insert into DRM_PROCEDURE(pb_cmp_cd, dr_cd, pb_proc_cd, pb_proc_des, pb_user_create, pb_user_last, pb_user_now)

select '1' as pb_cmp_cd, '341299' as dr_cd, rtrim(ltrim(pb_icd9_cd)) as pb_proc_cd, pb_icd9_des as pb_proc_des,
'341299' as pb_user_create, '341299' as pb_user_last, '341299' as pb_user_now from PBM_ICD9 group by pb_icd9_cd, pb_icd9_des having count(pb_icd9_cd)=1

select '1' as pb_cmp_cd, '341299' as dr_cd, rtrim(ltrim(pb_icd9_cd)) as pb_proc_cd, pb_icd9_des as pb_proc_des,
'341299' as pb_user_create, '341299' as pb_user_last, '341299' as pb_user_now from PBM_ICD9 group by pb_icd9_cd, pb_icd9_des having count(pb_icd9_cd)=1

order by pb_icd9_cd;

select * from EMM_EMPLOYEE where em_cd='380176'

select * from PBT_OPD_ICD9 where pb_cmp_cd='1'

select * from PBM_DEPART where pb_dep_cmp_cd='17'

select * from SCM_USER_DETAIL where pb_user='E530036'

select a.pb_reg_sts, a.dft_dep_cd from scm_user_detail a
inner join scm_user b on(a.pb_user=b.pb_user)
where a.pb_user='E530036' and b.pb_user_pwd='530036' and a.pb_cmp_cd='17'

select * from scm_user where pb_user='E530036'

select * from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2014009483'

select * from FNM_CODE where fn_cd='210000'

update FNT_IP_KEEP set fn_amt=0 where recno=7438651;


update FNT_IP_KEEP set fn_amt=0 where recno=7474294;

update FNT_IP_KEEP set fn_amt=0 where recno=7474833;

update FNT_IP_KEEP set fn_amt=0 where recno=7474835;

update FNT_IP_KEEP set fn_amt=0 where recno=7474836;

update FNT_IP_KEEP set fn_amt=0 where recno=7474843;


select * from syscat.views where viewschema='DB2ADMIN'--viewname='ASSIGNSLIP'

drop view AssignSlip

select * from syscat.functions where funcname='F_ALLERGY'--viewname='ASSIGNSLIP'

create function F_ALLERGY1(iop_hn varchar(20))
returns varchar(2000)
--LANGUAGE SQL
begin atomic
  DECLARE result varchar(2000) default '';
  FOR v_row AS SELECT ph_combname FROM PHM_ALLERGY where op_hn=iop_hn
  DO
    set result = result||', '||v_row.ph_combname;
  END FOR;
  if result='' then
    return '';
  end if;
  return substr(result, 2, length(result)-2);
end

select * from opm_pt

CREATE view AssignSlip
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
    FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 1) AS QRCode,
    b.op_sex,
    f_allergy1(a.op_hn) as ph_combname,
    b.op_id_no
FROM OPT_ASSIGN a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(a.PB_CMP_CD=c.PB_CMP_CD
    AND a.OP_HN=c.op_hn)
    
where a.pb_cmp_cd='1' and a.OP_HN='1992015159'


select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2013082128' and op_vt_date='2014-11-17' and fn_cd='110107'


select * from EMM_EMPLOYEE where em_cd='380253' and em_cmp_cd='1'

select * from pbm_cmp

select * from FNM_CODE where fn_cd='110107'


select * from PBM_DEPART

select * from scm_user_detail where dft_dep_cd='101'

select 'asd adfds' as Ages, a.* from VisitSlip a where a.pb_cmp_cd='1' and a.op_hn='00000155' and a.op_vt_date='2014-11-20 00:00:00' and a.op_vt_no=7 and a.op_asgn_date='2014-11-20 00:00:00' and a.op_asgn_no=7


select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='2014035898'  and fn_doc_type='002'

update FNT_RECEPT_HEAD set ar_cd='380773' where pb_cmp_cd='1' and fn_doc_no='2014035898'  and fn_doc_type='002'

select * from pht_othdreq

SELECT
    a.IP_AN,
    a.OP_HN,
    d.pb_pfx_des||' '||d.op_name||' '||d.op_sname AS PTfullname,
    a.FN_PAY_CD,
    e.FN_PAY_DES,
    e.fn_pay_cd2 ,
    CASE
        WHEN a.PH_DOC_TYPE='PAYOR'
        THEN '????'
        WHEN a.PH_DOC_TYPE='RETOR'
        THEN ''???''
    END AS PH_DOC_TYPE,
    a.PH_DOC_TYPE,
    b.fn_cd,
    c.fn_desthi,
    sum(
    CASE
        WHEN a.PH_DOC_TYPE=''PAYOR''
        THEN (b.ph_pay_qnty*b.ph_pri)
        ELSE 0
    END
    )-sum(
    CASE
        WHEN a.PH_DOC_TYPE=''RETOR''
        THEN (b.ph_RET_qnty*b.ph_pri)
        ELSE 0
    END
    ) sumpri ,
    sum(
    CASE
        WHEN a.PH_DOC_TYPE=''PAYOR''
        THEN (b.ph_pay_qnty)
        ELSE 0
    END
    )-sum(
    CASE
        WHEN a.PH_DOC_TYPE=''RETOR''
        THEN (b.ph_RET_qnty)
        ELSE 0
    END
    ) qnty ,
    b.ph_pri,
    b.ph_drug_cd,
    f.ph_tradname,
    a.pb_now
FROM (pht_othhreq a
LEFT JOIN
    opm_pt d ON a.OP_HN=d.OP_HN)
LEFT JOIN
    fnm_pay e ON a.FN_PAY_CD=e.FN_PAY_CD ,
    (pht_othdreq b
LEFT JOIN
    fnm_code c ON b.fn_cd=c.fn_cd)
LEFT JOIN
    phm_drug f ON b.ph_drug_cd =f.ph_drug_cd
WHERE a.PB_CMP_CD=b.PB_CMP_CD
    AND a.PB_DEP_CD=b.PB_DEP_CD
    AND a.PH_DOC_TYPE=b.PH_DOC_TYPE
    AND a.PH_DOC_NO=b.PH_DOC_NO
    AND a.req_CMP_CD=''1''
    AND
    (
        (
            a.PH_DOC_TYPE=''PAYOR''
        )
        OR
        (
            a.PH_DOC_TYPE='RETOR'
        )
    )
    AND a.Ip_AN='2014000060'
GROUP BY a.IP_AN,
    a.OP_HN,
    d.pb_pfx_des,
    d.op_name,
    d.op_sname,
    a.FN_PAY_CD,
    e.FN_PAY_DES,
    e.fn_pay_cd2,
    a.PH_DOC_TYPE,
    b.fn_cd,
    c.fn_desthi,
    b.ph_pri ,
    b.ph_drug_cd,
    f.ph_tradname
ORDER BY b.fn_cd,
    a.IP_AN,
    a.OP_HN,
    a.PH_DOC_TYPE,
    b.ph_drug_cd,
    a.pb_now

select * from V_OPCHRONIC_SHOW

select * from syscat.views where viewname='V_OPCHRONIC_SHOW'


select * from syscat.views where viewname='V_PBT_OPD_ICD10D'

CREATE view v_OPChronic_show
    (
        pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        op_id_no,
        pt_name,
        ICD10_DIAG_CD,
        op_asgn_date,
        icd10_dr_cd,
        DR_NAME
    ) AS
SELECT DISTINCT
    a.pb_cmp_cd,
    c.op_hn_local,
    a.op_vt_date,
    b.op_id_no,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS pt_name,
    ShowICD10old(a.ICD10_DIAG_CD) AS ICD10_DIAG_CD,
    a.op_asgn_date,
    DR_LIC_NO(a.pb_cmp_cd, d.icd10_dr_cd) AS icd10_dr_cd,
    GetUserDR(a.PB_CMP_CD, d.icd10_dr_cd) AS DR_NAME
FROM v_PBT_OPD_ICD10D a
LEFT JOIN
    PBT_OPD_ICD10H d ON(d.pb_cmp_cd=a.pb_cmp_cd
    AND d.op_vt_date=a.op_vt_date
    AND d.op_vt_no=a.op_vt_no
    AND d.op_asgn_date=a.op_asgn_date
    AND d.op_asgn_no=a.op_asgn_no
    AND d.op_hn=a.op_hn)
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=a.op_hn)
WHERE --a.pb_cmp_cd='1'
    --and a.op_vt_date between '2012-09-01' and '2012-09-30'
    --and
    (
        (
            a.icd10_diag_cd
        )
        like 'E10%' OR
        (
            a.icd10_diag_cd
        )
        like 'E11%' OR
        (
            a.icd10_diag_cd
        )
        like 'E12%' OR
        (
            a.icd10_diag_cd
        )
        like 'E13%' OR
        (
            a.icd10_diag_cd
        )
        like 'I10%' OR
        (
            a.icd10_diag_cd
        )
        like 'I11%' OR
        (
            a.icd10_diag_cd
        )
        like 'I12%' OR
        (
            a.icd10_diag_cd
        )
        like 'I13%' OR
        (
            a.icd10_diag_cd
        )
        like 'I14%' OR
        (
            a.icd10_diag_cd
        )
        like 'I15%' OR
        (
            a.icd10_diag_cd
        )
        like 'K73%' OR
        (
            a.icd10_diag_cd
        )
        like 'B18%' OR
        (
            a.icd10_diag_cd
        )
        like 'K74%' OR
        (
            a.icd10_diag_cd
        )
        like 'K73%' OR
        (
            a.icd10_diag_cd
        )
        like 'B18%' OR
        (
            a.icd10_diag_cd
        )
        like 'K74%' OR
        (
            a.icd10_diag_cd
        )
        like 'I50%' OR
        (
            a.icd10_diag_cd
        )
        like 'I69%' OR
        (
            a.icd10_diag_cd
        )
        like 'C%' OR
        (
            a.icd10_diag_cd
        )
        like 'B20%' OR
        (
            a.icd10_diag_cd
        )
        like 'B21%' OR
        (
            a.icd10_diag_cd
        )
        like 'B22%' OR
        (
            a.icd10_diag_cd
        )
        like 'B23%' OR
        (
            a.icd10_diag_cd
        )
        like 'B24%' OR
        (
            a.icd10_diag_cd
        )
        like 'J43%' OR
        (
            a.icd10_diag_cd
        )
        like 'N18%' OR
        (
            a.icd10_diag_cd
        )
        like 'G20%' OR
        (
            a.icd10_diag_cd
        )
        like 'G21%' OR
        (
            a.icd10_diag_cd
        )
        like 'G22%' OR
        (
            a.icd10_diag_cd
        )
        like 'G70%' OR
        (
            a.icd10_diag_cd
        )
        like 'E232%' OR
        (
            a.icd10_diag_cd
        )
        like 'N251%' OR
        (
            a.icd10_diag_cd
        )
        like 'G35%' OR
        (
            a.icd10_diag_cd
        )
        like 'E78%' OR
        (
            a.icd10_diag_cd
        )
        like 'M05%' OR
        (
            a.icd10_diag_cd
        )
        like 'M06%' OR
        (
            a.icd10_diag_cd
        )
        like 'H40%' OR
        (
            a.icd10_diag_cd
        )
        like 'H42%' OR
        (
            a.icd10_diag_cd
        )
        like 'N04%' OR
        (
            a.icd10_diag_cd
        )
        like 'M32%' OR
        (
            a.icd10_diag_cd
        )
        like 'D60%' OR
        (
            a.icd10_diag_cd
        )
        like 'D61%' OR
        (
            a.icd10_diag_cd
        )
        like 'D56%' OR
        (
            a.icd10_diag_cd
        )
        like 'D66%' OR
        (
            a.icd10_diag_cd
        )
        like 'L40%' OR
        (
            a.icd10_diag_cd
        )
        like 'L10%' OR
        (
            a.icd10_diag_cd
        )
        like 'L12%' OR
        (
            a.icd10_diag_cd
        )
        like 'L13%' OR
        (
            a.icd10_diag_cd
        )
        like 'D693%' OR
        (
            a.icd10_diag_cd
        )
        like 'E05%' OR
        (
            a.icd10_diag_cd
        )
        like 'F20%' OR
        (
            a.icd10_diag_cd
        )
        like 'F29%'
    )
    AND b.op_id_no<>''
    
    
select * from OPM_TYPE

select * from SCM_USER_DETAIL where pb_user like 'scan%'

select * from SCM_USER where pb_user like 'scan%'

update SCM_USER_DETAIL set pb_reg_sts='1' where pb_user like 'scan%'

select * from OPM_TYPE