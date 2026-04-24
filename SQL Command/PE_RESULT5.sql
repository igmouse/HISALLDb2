SELECT
    PB_CMP_CD,
    OP_VT_DATE,
    OP_VT_NO,
    OP_HN,
    CASE
        WHEN OP_HEARTDISEASE = 0
        THEN 'False'
        WHEN OP_HEARTDISEASE = 1
        THEN 'True'
    END
    OP_HEARTDISEASE,
    CASE
        WHEN OP_HYPERTENSION = 0
        THEN 'False'
        WHEN OP_HYPERTENSION = 1
        THEN 'True'
    END
    OP_HYPERTENSION,
    CASE
        WHEN OP_THYROIDDISEASE = 0
        THEN 'False'
        WHEN OP_THYROIDDISEASE = 1
        THEN 'True'
    END
    OP_THYROIDDISEASE,
    CASE
        WHEN OP_HIGHFATDISEASE = 0
        THEN 'False'
        WHEN OP_HIGHFATDISEASE = 1
        THEN 'True'
    END
    OP_HIGHFATDISEASE,
    CASE
        WHEN OP_DIABETESDISEASE = 0
        THEN 'False'
        WHEN OP_DIABETESDISEASE = 1
        THEN 'True'
    END
    OP_DIABETESDISEASE,
    CASE
        WHEN OP_MIGRAIDISEASE = 0
        THEN 'False'
        WHEN OP_MIGRAIDISEASE = 1
        THEN 'True'
    END
    OP_MIGRAIDISEASE,
    CASE
        WHEN OP_GASTRITISDISEASE = 0
        THEN 'False'
        WHEN OP_GASTRITISDISEASE = 1
        THEN 'True'
    END
    OP_GASTRITISDISEASE,
    CASE
        WHEN OP_ASTHMADISEASE = 0
        THEN 'False'
        WHEN OP_ASTHMADISEASE = 1
        THEN 'True'
    END
    OP_ASTHMADISEASE,
    CASE
        WHEN OP_ALLERGYDISEASE = 0
        THEN 'False'
        WHEN OP_ALLERGYDISEASE = 1
        THEN 'True'
    END
    OP_ALLERGYDISEASE,
    CASE
        WHEN OP_SMOKING = 1
        THEN 'ไม่สูบ'
        WHEN OP_SMOKING = 2
        THEN 'บางครั้ง'
        WHEN OP_SMOKING = 3
        THEN 'สูบ'
    END
    OP_SMOKING,
    CASE
        WHEN CAST(OP_HANDFORCEMEASUREMENT_TEXT AS VARCHAR(100)) = ''
        THEN 'False'
        WHEN CAST(OP_HANDFORCEMEASUREMENT_TEXT AS VARCHAR(100)) <> ''
        THEN 'True'
    END
    OP_HANDFORCEMEASUREMENT,
    CASE
        WHEN OP_DRINKSPIRITS = 1
        THEN 'ไม่ดื่ม'
        WHEN OP_DRINKSPIRITS = 2
        THEN 'บางครั้ง'
        WHEN OP_DRINKSPIRITS = 3
        THEN 'ดื่ม'
    END
    OP_DRINKSPIRITS,
    CASE
        WHEN OP_PREGNANT = 1
        THEN 'ไม่ตั้งครรภ์'
        WHEN OP_PREGNANT = 2
        THEN 'ตั้งครรภ์'
    END
    OP_PREGNANT,
    OP_PREGNANT_VALUE,
    CASE
        WHEN OP_PRERIOD = 0
        THEN 'False'
        WHEN OP_PRERIOD = 1
        THEN 'True'
    END
    OP_PRERIOD,
    CASE
        WHEN OP_BLOODCOLLECTION = 0
        THEN 'False'
        WHEN OP_BLOODCOLLECTION = 1
        THEN 'True'
    END
    OP_BLOODCOLLECTION,
    CASE
        WHEN OP_NOXRAY = 0
        THEN 'False'
        WHEN OP_NOXRAY = 1
        THEN 'True'
    END
    OP_NOXRAY,
    CASE
        WHEN OP_NODOCTOR = 0
        THEN 'False'
        WHEN OP_NODOCTOR = 1
        THEN 'True'
    END
    OP_NODOCTOR,
    CASE
        WHEN OP_THALASSEMIADISEASE = 0
        THEN 'False'
        WHEN OP_THALASSEMIADISEASE = 1
        THEN 'True'
    END
    OP_THALASSEMIADISEASE,
    CASE
        WHEN OP_HEPATITISDISEASE = 0
        THEN 'False'
        WHEN OP_HEPATITISDISEASE = 1
        THEN 'True'
    END
    OP_HEPATITISDISEASE,
    CASE
        WHEN OP_GOUTDISEASE = 0
        THEN 'False'
        WHEN OP_GOUTDISEASE = 1
        THEN 'True'
    END
    OP_GOUTDISEASE,
    CASE
        WHEN OP_SLEDISEASE = 0
        THEN 'False'
        WHEN OP_SLEDISEASE = 1
        THEN 'True'
    END
    OP_SLEDISEASE,
    CASE
        WHEN OP_ANOTHER = 0
        THEN 'False'
        WHEN OP_ANOTHER = 1
        THEN 'True'
    END
    OP_ANOTHER,
    CASE
        WHEN OP_FOOD = 1
        THEN 'ทานอาหาร'
        WHEN OP_FOOD = 2
        THEN 'งดอาหาร'
    END
    OP_FOOD,
    OP_ANOTHER_TEXT,
    OP_HANDFORCEMEASUREMENT_TEXT
FROM CHT_DOCTOR1
WHERE PB_CMP_CD = '42'
    AND OP_VT_DATE = '2019-02-13'
    AND OP_VT_NO = 296
    
2019000442
    
SELECT * FROM CHT_DOCTOR2
WHERE PB_CMP_CD = '42'
    AND OP_VT_DATE = '2019-02-13'
   -- AND OP_VT_NO = 296
    ORDER BY OP_VT_NO
    
    
select * from opt_assign


select * from CHK_PHYSICAL_EXAM2





UPDATE CHK_DISEASE SET CH_DIS_HEART_BOOL = 'False', CH_DIS_HYPER_BOOL = 'False', CH_DIS_THYROID_BOOL = 'False', CH_DIS_CHOLES_BOOL = 'False', CH_DIS_DIABETES_BOOL = 'False', CH_DIS_MIGRAINE_BOOL = 'False', CH_DIS_GASTRITIS_BOOL = 'False', CH_DIS_ASTHMA_BOOL = 'False', CH_DIS_ALLERGY_BOOL = 'False', CH_DIS_SMOKE_BOOL = 'สูบ', CH_HAND_MUSCLE_BOOL = 'False', CH_HAND_MUSCLE_TEXT = '', CH_DIS_ALCOHOL_BOOL = 'ดื่ม', CH_DIS_PREGNANT_BOOL = 'ไม่ตั้งครรภ์', CH_DIS_PREGNANT_MONTH = '0', CH_DIS_MENSES_BOOL = 'False', CH_DIS_VENIPUNC_BOOL = 'False', CH_DIS_MEDI_DIA_BOOL = 'False', CH_DIS_XRAY_BOOL = 'False', CH_HAND_MUSCLE_TEXT = '', CH_DIS_OTHER_TEXT = '' WHERE PB_CMP_CD = '42' AND OP_VT_DATE = '2019-02-13' AND OP_VT_NO = 275 AND OP_ASGN_DATE = '2019-02-13' AND OP_ASGN_NO = 275





select * from syscat.views where viewname='SEARCH_OLD_HN_MTC5_1';


CREATE view search_old_hn_mtc5_1
    (
        pb_cmp_cd,
        pb_cmp_des, --op_vt_no,
        op_vt_date,
        op_hn_local,
        op_hn, --op_hn_show,
        --op_hn_local_show,
        op_id_no,
        ptname,
        pb_dep_des,
        op_sex,
        Address,
        op_tel,
        fn_pay_des,
        op_name,
        op_sname,
        op_passport_no,
        op_opd_card_date,
        op_opd_card_time,
        op_gen_id,
        disease_sts,
        card_sts,
        op_birth,
        op_birth_local,
        pb_now,
        op_card_sts,
        op_dep_cd,
        fn_pay_cd,
        pb_rec_des,
        ip_admit_an,
        ad_sts,
        ip_admit_datetime,
        ar_code,
        op_memo,
        op_opd_card_datetime,
        FN_PAY_CD3,
        SCAN_STS,
        ss,
        start_sso_date,
        end_sso_date
    ) AS
SELECT
    pt_local.pb_cmp_cd,
    (
    SELECT
        pbm_cmp.PB_CMP_DES
    FROM pbm_cmp
    WHERE pbm_cmp.PB_CMP_CD=pt_local.PB_CMP_CD
    ) AS PB_CMP_DES, --max(visit.op_vt_no) AS op_vt_no,
    --(select op_vt_no from opt_visit where
    --  (opt_visit.PB_CMP_CD=pt_local.PB_CMP_CD and opt_visit.OP_HN=pt_local.op_hn and opt_visit.op_vt_date=max(visit.op_vt_date))) as op_vt_no,
    --max(visit.op_vt_date) AS op_vt_date,
    (
    SELECT
        max(op_vt_date)
    FROM opt_visit
    WHERE opt_visit.PB_CMP_CD=pt_local.PB_CMP_CD
        AND opt_visit.OP_HN=pt_local.op_hn
    ) AS op_vt_date,
    pt_local.op_hn_local,
    pt.op_hn, --CONVERTHN(pt.op_hn) AS op_hn_show,
    --CONVERTHN(pt_local.op_hn_local) AS op_hn_local_show,
    pt.op_id_no,
    (pt.pb_pfx_des||' '||pt.op_name||' '||pt.op_sname) AS ptname,
    dep.pb_dep_des,
    pt.op_sex,
    (pt.op_addr||' '||dist.pb_dist_des||' '||ampr.pb_ampr_des||' '||prov.pb_prov_des||' '||pt.pb_post_cd ||' '||pt.op_tel) AS Address,
    pt.op_tel,
    pay.fn_pay_des,
    pt.op_name,
    pt.op_sname,
    pt.op_passport_no,
    CHAR(pt_local.op_opd_card_date, local) AS op_opd_card_date,
    pt_local.op_opd_card_time,
    pt_local.op_gen_id,
    (
    CASE
        WHEN pt.op_disease_sts='T'
        THEN 'โรคไต'
        WHEN pt.op_disease_sts='D'
        THEN 'โรคเรื้อรัง'
        ELSE ''
    END
    ) AS disease_sts,
    pt.op_card_sts AS card_sts,
    pt.op_birth,
    char(date(pt.op_birth), local) AS op_birth_local,
    pt_local.pb_now,
    pt_local.op_card_sts,
    pt_local.op_dep_cd,
    pay.fn_pay_cd,
    (
    CASE
        WHEN (pt.op_card_sts='' OR pt.op_card_sts is null)
        THEN rs.pb_rec_des
        ELSE 'เสียชิวีต'
    END
    ) AS pb_rec_des,
    pt_local.ip_admit_an,
    (
    CASE
        WHEN pt_local.ip_admit_an<>''
        THEN 'ADMIT'
        ELSE ''
    END
    ) AS ad_sts,
    CHAR(pt_local.ip_admit_date, local)||' '||CHAR(pt_local.ip_admit_time, local) AS ip_admit_datetime,
    pt.ar_code,
    CAST( pt_local.op_memo AS VARCHAR(3000)) AS op_memo,
    CHAR(pt_local.op_opd_card_date, local)||' '||CHAR(pt_local.op_opd_card_time, local) AS op_opd_card_datetime,
    (
    CASE
        WHEN pt_local.PB_RIGHT_CD=''
        THEN pt.FN_PAY_CD3
        ELSE pt_local.PB_RIGHT_CD
    END
    ) AS fn_pay_cd3,
    --f_cardsts(pt_local.pb_cmp_cd, pt_local.op_hn) AS SCAN_STS,
    (case when f_card_count2(pt_local.pb_cmp_cd, pt_local.op_hn)>0 then 'T' else 'F' end) as SCAN_STS,
    --'F' as SCAN_STS,
    CASE
        WHEN coalesce(sso_d.ssoid, '')=''
        THEN ''
        ELSE 'S'
    END AS ss,
    sso_d.servdte AS start_sso_date,
    sso_d.servdte1 AS end_sso_date
FROM opm_pt pt
LEFT JOIN
    opm_pt_local pt_local ON (pt.OP_HN=pt_local.op_hn) --LEFT JOIN
    --opm_pt pt ON(pt_local.op_hn=pt.op_hn)
    --LEFT JOIN
    --opt_visit visit ON(visit.op_hn=pt.op_hn and visit.pb_cmp_cd=pt_local.pb_cmp_cd)
    --LEFT JOIN
    --    opt_assign asgn ON(asgn.pb_cmp_cd=pt_local.pb_cmp_cd
    --    AND asgn.op_hn=pt.op_hn)
LEFT JOIN
    pbm_dist dist ON (dist.pb_dist_cd=pt.pb_dist_cd
    AND dist.pb_ampr_cd=pt.pb_ampr_cd
    AND dist.pb_prov_cd=pt.pb_prov_cd
    AND dist.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_ampr ampr ON (ampr.pb_ampr_cd=pt.pb_ampr_cd
    AND ampr.pb_prov_cd=pt.pb_prov_cd
    AND ampr.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_prov prov ON(prov.pb_prov_cd=pt.pb_prov_cd
    AND prov.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_ctry ctry ON(ctry.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_depart dep ON(dep.pb_dep_cd=pt_local.op_dep_cd
    AND dep.pb_dep_cmp_cd=pt_local.pb_cmp_cd)
LEFT JOIN
    pbm_record_status rs ON(rs.pb_rec_cd=pt_local.op_card_sts)
LEFT JOIN
    fnm_pay pay ON(pay.fn_pay_cd=pt_local.pb_right_cd)
LEFT JOIN
    pbm_sso_head sso_h ON(sso_h.Status='')
LEFT JOIN
    pbm_sso_detail sso_d ON(sso_d.service_id=sso_h.id
    AND sso_d.ssoid=pt.op_id_no)



select * from  opm_pt_local where op_card_sts='CANCEL';


CREATE view search_old_hn_mtc5_1
    (
        pb_cmp_cd,
        pb_cmp_des, --op_vt_no,
        op_vt_date,
        op_hn_local,
        op_hn, --op_hn_show,
        --op_hn_local_show,
        op_id_no,
        ptname,
        pb_dep_des,
        op_sex,
        Address,
        op_tel,
        fn_pay_des,
        op_name,
        op_sname,
        op_passport_no,
        op_opd_card_date,
        op_opd_card_time,
        op_gen_id,
        disease_sts,
        card_sts,
        op_birth,
        op_birth_local,
        pb_now,
        op_card_sts,
        op_dep_cd,
        fn_pay_cd,
        pb_rec_des,
        ip_admit_an,
        ad_sts,
        ip_admit_datetime,
        ar_code,
        op_memo,
        op_opd_card_datetime,
        FN_PAY_CD3,
        SCAN_STS,
        ss,
        start_sso_date,
        end_sso_date
    ) AS
SELECT
    pt_local.pb_cmp_cd,
    (
    SELECT
        pbm_cmp.PB_CMP_DES
    FROM pbm_cmp
    WHERE pbm_cmp.PB_CMP_CD=pt_local.PB_CMP_CD
    ) AS PB_CMP_DES, --max(visit.op_vt_no) AS op_vt_no,
    --(select op_vt_no from opt_visit where
    --  (opt_visit.PB_CMP_CD=pt_local.PB_CMP_CD and opt_visit.OP_HN=pt_local.op_hn and opt_visit.op_vt_date=max(visit.op_vt_date))) as op_vt_no,
    --max(visit.op_vt_date) AS op_vt_date,
    (
    SELECT
        max(op_vt_date)
    FROM opt_visit
    WHERE opt_visit.PB_CMP_CD=pt_local.PB_CMP_CD
        AND opt_visit.OP_HN=pt_local.op_hn
    ) AS op_vt_date,
    pt_local.op_hn_local,
    pt.op_hn, --CONVERTHN(pt.op_hn) AS op_hn_show,
    --CONVERTHN(pt_local.op_hn_local) AS op_hn_local_show,
    pt.op_id_no,
    (pt.pb_pfx_des||' '||pt.op_name||' '||pt.op_sname) AS ptname,
    dep.pb_dep_des,
    pt.op_sex,
    (pt.op_addr||' '||dist.pb_dist_des||' '||ampr.pb_ampr_des||' '||prov.pb_prov_des||' '||pt.pb_post_cd ||' '||pt.op_tel) AS Address,
    pt.op_tel,
    pay.fn_pay_des,
    pt.op_name,
    pt.op_sname,
    pt.op_passport_no,
    CHAR(pt_local.op_opd_card_date, local) AS op_opd_card_date,
    pt_local.op_opd_card_time,
    pt_local.op_gen_id,
    (
    CASE
        WHEN pt.op_disease_sts='T'
        THEN 'โรคไต'
        WHEN pt.op_disease_sts='D'
        THEN 'โรคเรื้อรัง'
        ELSE ''
    END
    ) AS disease_sts,
    pt.op_card_sts AS card_sts,
    pt.op_birth,
    char(date(pt.op_birth), local) AS op_birth_local,
    pt_local.pb_now,
    pt_local.op_card_sts,
    pt_local.op_dep_cd,
    pay.fn_pay_cd,
    (
    CASE
        if ()
        WHEN (pt.op_card_sts='' OR pt.op_card_sts is null)
        THEN rs.pb_rec_des
        ELSE 'เสียชิวีต'
    END
    ) AS pb_rec_des,
    pt_local.ip_admit_an,
    (
    CASE
        WHEN pt_local.ip_admit_an<>''
        THEN 'ADMIT'
        ELSE ''
    END
    ) AS ad_sts,
    CHAR(pt_local.ip_admit_date, local)||' '||CHAR(pt_local.ip_admit_time, local) AS ip_admit_datetime,
    pt.ar_code,
    CAST( pt_local.op_memo AS VARCHAR(3000)) AS op_memo,
    CHAR(pt_local.op_opd_card_date, local)||' '||CHAR(pt_local.op_opd_card_time, local) AS op_opd_card_datetime,
    (
    CASE
        WHEN pt_local.PB_RIGHT_CD=''
        THEN pt.FN_PAY_CD3
        ELSE pt_local.PB_RIGHT_CD
    END
    ) AS fn_pay_cd3,
    --f_cardsts(pt_local.pb_cmp_cd, pt_local.op_hn) AS SCAN_STS,
    (case when f_card_count2(pt_local.pb_cmp_cd, pt_local.op_hn)>0 then 'T' else 'F' end) as SCAN_STS,
    --'F' as SCAN_STS,
    CASE
        WHEN coalesce(sso_d.ssoid, '')=''
        THEN ''
        ELSE 'S'
    END AS ss,
    sso_d.servdte AS start_sso_date,
    sso_d.servdte1 AS end_sso_date
FROM opm_pt pt
LEFT JOIN
    opm_pt_local pt_local ON (pt.OP_HN=pt_local.op_hn) --LEFT JOIN
    --opm_pt pt ON(pt_local.op_hn=pt.op_hn)
    --LEFT JOIN
    --opt_visit visit ON(visit.op_hn=pt.op_hn and visit.pb_cmp_cd=pt_local.pb_cmp_cd)
    --LEFT JOIN
    --    opt_assign asgn ON(asgn.pb_cmp_cd=pt_local.pb_cmp_cd
    --    AND asgn.op_hn=pt.op_hn)
LEFT JOIN
    pbm_dist dist ON (dist.pb_dist_cd=pt.pb_dist_cd
    AND dist.pb_ampr_cd=pt.pb_ampr_cd
    AND dist.pb_prov_cd=pt.pb_prov_cd
    AND dist.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_ampr ampr ON (ampr.pb_ampr_cd=pt.pb_ampr_cd
    AND ampr.pb_prov_cd=pt.pb_prov_cd
    AND ampr.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_prov prov ON(prov.pb_prov_cd=pt.pb_prov_cd
    AND prov.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_ctry ctry ON(ctry.pb_ctry_cd=pt.pb_ctry_cd)
LEFT JOIN
    pbm_depart dep ON(dep.pb_dep_cd=pt_local.op_dep_cd
    AND dep.pb_dep_cmp_cd=pt_local.pb_cmp_cd)
LEFT JOIN
    pbm_record_status rs ON(rs.pb_rec_cd=pt_local.op_card_sts)
LEFT JOIN
    fnm_pay pay ON(pay.fn_pay_cd=pt_local.pb_right_cd)
LEFT JOIN
    pbm_sso_head sso_h ON(sso_h.Status='')
LEFT JOIN
    pbm_sso_detail sso_d ON(sso_d.service_id=sso_h.id
    AND sso_d.ssoid=pt.op_id_no)




select * from search_old_hn_mtc5_1 where 1=1 and  pb_cmp_cd='1' and  op_name like 'ธีรวุ%' --and op_sname like '%หัว%' order by op_hn, op_vt_date desc


select count(*) from opm_pt where op_card_sts='C';

update opm_pt set op_card_sts='' where op_card_sts='C';


select * from PBM_CTRL_DETAIL where pb_run_cd='VISIT'

select * fro

--update  PBM_CTRL_DETAIL set pb_run_no=1000 where pb_cmp_cd = '1' and pb_run_cd='ASSIGN';

--update  PBM_CTRL_DETAIL set pb_run_no=1000 where pb_cmp_cd = '1' and pb_run_cd='VISIT';


select * from fnt_op_keep where op_vt_date = '2019-05-13' and pb_cmp_cd  ='1'

select * from fnt_ip_keep where pb_bu_cd <> '' FETCH FIRST 10 ROW ONLY


select * from fnt_ip_keep where ip_an = '2019002928'

select * from syscat.views where viewname='FIN_OPD_IPD_BANLANCED1';

select * from fnt_op_keep

drop view fin_opd_ipd_banlanced1;

CREATE view fin_opd_ipd_banlanced1
    (
        PB_CMP_CD,
        op_hn,
        op_vt_no,
        op_vt_date,
        op_asgn_no,
        op_asgn_date,
        fn_cd,
        fn_trn_date,
        fn_trn_time,
        fn_balanced,
        pb_dep_cd,
        pb_dep_cmp_cd,
        dr_cd,
        df_cd,
        dr_cmp_cd,
        dr_wrk_type,
        df_amt,
        pb_modu_cd,
        pb_req_type,
        pb_req_no,
        pb_req_cd,
        PB_REQ_QTY,
        pb_bu_cd
    ) AS
SELECT
    a.PB_CMP_CD,
    a.op_hn,
    a.op_vt_no,
    a.op_vt_date,
    a.op_asgn_no,
    a.op_asgn_date,
    b.fn_cd,
    a.fn_trn_date,
    a.fn_trn_time,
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
        FROM fnt_recept_detail_opd
        WHERE ref_rec_no=a.recno
            AND fn_sts=''
        )
    )
    ) AS fn_balanced,
    a.pb_dep_cd,
    a.pb_dep_cmp_cd,
    a.dr_cd,
    a.df_cd,
    a.dr_cmp_cd,
    a.dr_wrk_type,
    a.df_amt,
    a.pb_modu_cd,
    a.pb_req_type,
    a.pb_req_no,
    a.pb_req_cd,
    a.PB_REQ_QTY,
    a.pb_bu_cd
FROM fnt_op_keep a
LEFT JOIN
    fnm_code b ON(b.fn_cd=a.fn_cd)
LEFT JOIN
    pbm_depart d ON(d.pb_dep_cd=a.pb_dep_cd
    AND d.pb_dep_cmp_cd=a.pb_dep_cmp_cd)
    
    
    
    
select * from pbm_token

--update pbm_token set pb_token = '3200100697898#1qqf426ytds755e7',pb_now = '3019-07-03 17:15:11'












6230080



select * from scm_user_detail where em_cd = '6131890'

select * from EMM_EMPLOYEE where em_cd = '6131890'

SELECT DISTINCT
    D.EM_CD CD,
    EMP.PB_PFX_DES||' '||EMP.EM_NAME||' '||EMP.EM_SNAME NAME
FROM SCM_USER_DETAIL D
INNER JOIN
    EMM_EMPLOYEE EMP ON D.EM_CD = EMP.EM_CD
    AND D.PB_CMP_CD = EMP.EM_CMP_CD
WHERE D.PB_CMP_CD = '16'
    AND D.PB_USER <> ''
    AND D.EM_CD NOT IN
    (
    SELECT
        PB_CARE_CD
    FROM IPM_CARE
    )
    AND UPPER(D.EM_CD) LIKE '613189%'
    
select * from pbm_depart order by pb_rec_no;
    
select * from pbm_depart where pb_dep_des like '%''%'

update pbm_depart set pb_dep_des='Virtual and HPP' where pb_rec_no=3259;



