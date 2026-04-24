select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_an='2015000023'
             
select * from FNT_RECEPT_HEAD

select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-08-13'

select * from FNT_DETAIL_DEPOSIT

GHN: 2013115865

AN: 2015006680

select * from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2015006680' and fn_cd='110702'

update FNT_IP_KEEP set fn_amt=0  where pb_cmp_cd='1' and ip_an='2015006680' and fn_cd='110702'

select * from PBM_DEPART where pb_dep_cmp_cd='1' and pb_dep_cd='375'

select * from SVT_HEAD where pb_cmp_cd='1' and sv_req_no='2015067618';

select * from SVT_DETAIL where pb_cmp_cd='1' and sv_req_no='2015067618';

select * from SVT_DETAIL where pb_cmp_cd='1' and sv_req_no='2015067618' and sv_cd='OPD013';

update SVT_DETAIL set sv_pri=0 where pb_cmp_cd='1' and sv_req_no='2015067618' and sv_cd='OPD013';

select * from IPT_VITALSIGN where ip_cmp_cd='2' and (ip_measure_date='2015-08-13' or ip_measure_date='2015-08-12') and ip_an='2003000403'

select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-08-13'

01/09/2015 18:15:36

update IPT_VITALSIGN set ip_

select * from IPT_VITALSIGN where ip_cmp_cd='2' and (ip_measure_date='2015-08-06' or ip_measure_date='2015-08-13' or ip_measure_date='2015-08-12' or ip_measure_date='2015-08-11' or ip_measure_date='2015-08-14') and ip_an='2003000403'

select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-0' and ip_an='2015000170';
select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-08-14' and ip_an='2015000014';

select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-09-01' and ip_an='2015000170'

select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-09-01' and ip_an='2015000014';

01/09/2015 18:15:36

update IPT_VITALSIGN set ip_measure_datetime='2015-09-01 18:05:00' where id=172514 and ip_cmp_cd='2' and ip_measure_date='2015-09-01' and ip_an='2015000170'

select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-09-01' and ip_an='2015000170'

select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-09-01' and ip_an='2015000014';

select * from opm_pt_local where op_hn='2015067145' and pb_cmp_cd='2'

update IPT_VITALSIGN set ip_consciousness=null  where ip_cmp_cd='2'  and ip_measure_date='2015-08-14' and ip_an='2015000186'

update IPT_VITALSIGN set ip_status='', pb_user_create='', pb_user_last='', pb_user_now='', ip_consciousness='', ip_weight=null, ip_height=null  where ip_cmp_cd='2'  and ip_measure_date='2015-08-13' and ip_an='2003000403'

update IPT_VITALSIGN set ip_consciousness=null  where ip_cmp_cd='2'  and (ip_measure_date='2015-08-11' or ip_measure_date='2015-08-12')



select * from opt_visit  where pb_cmp_cd='1' and op_hn='2012100227' and op_vt_date='2015-08-14';

select * from OPT_ASSIGN  where pb_cmp_cd='1' and op_hn='2012100227' and op_vt_date='2015-08-14'

update opt_visit set  where pb_cmp_cd='1' and op_hn='2012100227'


select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-08-12'

select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-08-15' and ip_consciousness=''

select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-08-15' and ip_consciousness=''

select * from IPT_VITALSIGN where ip_cmp_cd='2' and ip_measure_date='2015-08-15' and ip_consciousness=''

insert into IPT_VITALSIGN(ip_cmp_cd, ip_an, op_hn, ip_measure_datetime, ip_measure_date, ip_consciousness)values('1', '2015000189', '2015077021', '2015-08-15 00:00:00', '2015-08-15', '')

select * from IPT_VITALSIGN  where ip_cmp_cd='1' and ip_measure_date='2015-08-15' and ip_consciousness is null


update IPT_VITALSIGN set ip_consciousness=null  where ip_cmp_cd='2'  and (ip_measure_date='2015-08-15' or ip_measure_date='2015-08-14' or ip_measure_date='2015-08-16')


select * from PBM_CMP where pb_nsho_id='15169'

select * from PBM_CMP where pb_nsho_id='15169'

update PBM_CMP set pb_nsho_id='40813' where pb_cmp_cd='4' -- pb_nsho_id='15169'

select * from syscat.views where viewname='V_DRUG_EXCEPT1'


CREATE view v_drug_except1
    (
        pb_cmp_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        FN_DOC_NO,
        FN_DOC_TYPE,
        OP_HN,
        op_hn_local,
        PTNAME,
        fn_pay_cd2,
        fn_cd,
        fn_pay,
        dr_cd,
        DR_Name,
        pay5per
    ) AS
SELECT
    c.pb_cmp_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    a.OP_HN,
    f.op_hn_local,
    g.pb_pfx_des||' '||g.op_name||'  '||g.op_sname AS PTNAME,
    e.fn_pay_cd2,
    a.fn_cd,
    sum(a.fn_pay) AS fn_pay,
    c.dr_cd,
    GETUSERDR(c.pb_cmp_cd, c.dr_cd) AS DR_Name,
    (sum(a.fn_pay)*5)/100 AS pay5per
FROM FNT_RECEPT_DETAIL_OPD a
LEFT JOIN
    FNT_OP_KEEP b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.OP_VT_NO=b.op_vt_no
    AND a.OP_HN=b.op_hn
    AND a.OP_VT_date=b.op_vt_date
    AND a.OP_asgn_NO=b.OP_asgn_NO
    AND a.OP_asgn_date=b.op_asgn_date
    AND b.recno=a.ref_rec_no)
LEFT JOIN
    OPT_ASSIGN c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_VT_NO=c.op_vt_no
    AND a.OP_HN=c.op_hn
    AND a.OP_VT_date=c.op_vt_date
    AND a.OP_asgn_NO=c.OP_asgn_NO
    AND a.OP_asgn_date=c.op_asgn_date)
LEFT JOIN
    opm_pt_local f ON a.pb_cmp_cd=f.pb_cmp_cd
    AND a.OP_HN=f.OP_HN
LEFT JOIN
    opm_pt g ON a.OP_HN=g.OP_HN ,
    phm_drug d,
    fnm_pay e
WHERE b.pb_req_cd= d.ph_drug_cd
    AND c.fn_pay_cd= e.fn_pay_cd
    AND a.fn_doc_type='001'
    AND b.pb_modu_cd='PHAR'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS='' --    AND a.pb_cmp_cd='1'
    --    AND c.op_asgn_date BETWEEN '2014-09-01' AND '2014-09-15'
GROUP BY c.pb_cmp_cd,
    c.dr_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    f.op_hn_local,
    a.OP_HN,
    g.pb_pfx_des,
    g.op_name,
    g.op_sname,
    e.fn_pay_cd2,
    a.fn_cd


select * from v_drug_except1 where pb_cmp_cd ='1' and OP_VT_DATE between '2015-08-01' and '2015-08-01' order by pb_cmp_cd, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no

select * from FNT_RECEPT_HEAD

select * from FNT_RECEPT_DETAIL_OPD

select * from FNM_pay

select * from OPT_ASSIGN

select * from PBM_DEPART

select * from syscat.views where viewname='V_DRUG_EXCEPT1'

CREATE view v_drug_except1_depart
    (
        pb_cmp_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        FN_DOC_NO,
        FN_DOC_TYPE,
        OP_HN,
        op_hn_local,
        PTNAME,
        fn_pay_cd2,
        fn_cd,
        fn_pay,
        dr_cd,
        DR_Name,
        pay5per,
        Depart
    ) AS
SELECT
    c.pb_cmp_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    a.OP_HN,
    f.op_hn_local,
    g.pb_pfx_des||' '||g.op_name||'  '||g.op_sname AS PTNAME,
    e.fn_pay_cd2,
    a.fn_cd,
    sum(a.fn_pay) AS fn_pay,
    c.dr_cd,
    GETUSERDR(c.pb_cmp_cd, c.dr_cd) AS DR_Name,
    (sum(a.fn_pay)*5)/100 AS pay5per,
    i.pb_dep_des as Depart
FROM FNT_RECEPT_DETAIL_OPD a
LEFT JOIN
    FNT_OP_KEEP b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.OP_VT_NO=b.op_vt_no
    AND a.OP_HN=b.op_hn
    AND a.OP_VT_date=b.op_vt_date
    AND a.OP_asgn_NO=b.OP_asgn_NO
    AND a.OP_asgn_date=b.op_asgn_date
    AND b.recno=a.ref_rec_no)
LEFT JOIN
    FNT_RECEPT_HEAD z ON(z.PB_CMP_CD=a.pb_cmp_cd and z.fn_doc_no=a.fn_doc_no and z.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    OPT_ASSIGN c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_VT_NO=c.op_vt_no
    AND a.OP_HN=c.op_hn
    AND a.OP_VT_date=c.op_vt_date
    AND a.OP_asgn_NO=c.OP_asgn_NO
    AND a.OP_asgn_date=c.op_asgn_date)
LEFT JOIN
    opm_pt_local f ON a.pb_cmp_cd=f.pb_cmp_cd
    AND a.OP_HN=f.OP_HN
LEFT JOIN
    opm_pt g ON a.OP_HN=g.OP_HN
left join pbm_depart i on(b.pb_dep_cmp_cd=i.pb_dep_cmp_cd and b.pb_dep_cd=i.pb_dep_cd),
    phm_drug d,
    fnm_pay e
WHERE b.pb_req_cd= d.ph_drug_cd
    AND c.fn_pay_cd= e.fn_pay_cd
    AND a.fn_doc_type='001'
    AND b.pb_modu_cd='PHAR'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS=''
--    and a.pb_cmp_cd ='1' and a.OP_VT_DATE between '2015-08-05' and '2015-08-05' --    AND a.pb_cmp_cd='1'
    --    AND c.op_asgn_date BETWEEN '2014-09-01' AND '2014-09-15'
GROUP BY c.pb_cmp_cd,
    c.dr_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    f.op_hn_local,
    a.OP_HN,
    g.pb_pfx_des,
    g.op_name,
    g.op_sname,
    e.fn_pay_cd2,
    a.fn_cd,
    i.pb_dep_des
--order by i.pb_dep_des, a.FN_DOC_NO
    
select * from FNT_OP_KEEP

CREATE view v_drug_except1
    (
        pb_cmp_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        FN_DOC_NO,
        FN_DOC_TYPE,
        OP_HN,
        op_hn_local,
        PTNAME,
        fn_pay_cd2,
        fn_cd,
        fn_pay,
        dr_cd,
        DR_Name,
        pay5per
    ) AS
    
    
SELECT --distinct
    c.pb_cmp_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    a.OP_HN,
    f.op_hn_local,
    g.pb_pfx_des||' '||g.op_name||'  '||g.op_sname AS PTNAME,
    e.fn_pay_cd2,
    a.fn_cd,
    --sum(a.fn_pay) AS fn_pay,
    a.fn_pay AS fn_pay,
    c.dr_cd,
    GETUSERDR(c.pb_cmp_cd, c.dr_cd) AS DR_Name,
    a.fn_pay*5/100 AS pay5per
    --u.pb_dep_des
FROM FNT_RECEPT_DETAIL_OPD a
LEFT JOIN
    FNT_OP_KEEP b ON(--a.PB_CMP_CD=b.pb_cmp_cd
    --AND a.OP_VT_NO=b.op_vt_no
    --AND a.OP_HN=b.op_hn
    --AND a.OP_VT_date=b.op_vt_date
    --AND a.OP_asgn_NO=b.OP_asgn_NO
    --AND a.OP_asgn_date=b.op_asgn_date
    --AND
    b.recno=a.ref_rec_no)
LEFT JOIN
    OPT_ASSIGN c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_VT_NO=c.op_vt_no
    AND a.OP_HN=c.op_hn
    AND a.OP_VT_date=c.op_vt_date
    AND a.OP_asgn_NO=c.OP_asgn_NO
    AND a.OP_asgn_date=c.op_asgn_date)
LEFT JOIN
    FNT_RECEPT_HEAD z ON(z.PB_CMP_CD=a.pb_cmp_cd
    AND z.OP_VT_NO=a.op_vt_no
    AND z.OP_HN=a.op_hn
    AND z.OP_VT_date=a.op_vt_date
    AND z.OP_asgn_NO=a.OP_asgn_NO
    AND z.OP_asgn_date=a.op_asgn_date)
LEFT JOIN
    opm_pt_local f ON (a.pb_cmp_cd=f.pb_cmp_cd AND a.OP_HN=f.OP_HN)
LEFT JOIN
    opm_pt g ON (a.OP_HN=g.OP_HN)
left join
    fnm_pay e on(e.fn_pay_cd=z.fn_pay_cd)
--left join
--    PBM_DEPART u on(a.pb_cmp_cd=u.pb_dep_cmp_cd and c.pb_dep_cd=u.pb_dep_cd)
    --phm_drug d
--    fnm_pay e
WHERE --b.pb_req_cd= d.ph_drug_cd
    --AND
    c.fn_pay_cd= e.fn_pay_cd
    AND a.fn_doc_type='001'
    AND b.pb_modu_cd='PHAR'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS=''
    and a.pb_cmp_cd ='1' and a.OP_VT_DATE between '2015-08-05' and '2015-08-05'
     --    AND a.pb_cmp_cd='1'
    --    AND c.op_asgn_date BETWEEN '2014-09-01' AND '2014-09-15'
order by g.pb_pfx_des, g.op_name, g.op_sname

GROUP BY c.pb_cmp_cd,
    c.dr_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    f.op_hn_local,
    a.OP_HN,
    g.pb_pfx_des,
    g.op_name,
    g.op_sname,
    e.fn_pay_cd2,
    a.fn_cd,
    a.fn_pay,
    u.pb_dep_des
order by g.pb_pfx_des, g.op_name, g.op_sname
--order by u.pb_dep_des

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2010077275' and op_vt_date='2015-07-23'

select * from PBM_CMP

select * from FNT_RECEPT_HEAD where pb_cmp_cd='10' and fn_doc_date='2015-08-11'  fn_doc_no--fn_doc_type='001'


select * from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2015006768' and fn_cd='110502' and recno=8454569

update FNT_IP_KEEP set fn_amt=8050 where pb_cmp_cd='1' and ip_an='2015006768' and fn_cd='110502'  and recno=8454569

select * from XRT_DETAIL where xr_req_no='2015027156' and xr_cd='CTS HD'

update XRT_DETAIL set xr_pri=8050 where xr_req_no='2015027156' and xr_cd='CTS HD'

select * from opt_assign where op_vt_no in (select op_vt_no from OPT_ASSIGN where pb_cmp_cd='1' and ad_sts='ADMIT' and op_vt_date='2015-02-10') and op_vt_date='2015-02-10' and pb_cmp_cd='1'

select * from opt_assign where pb_cmp_cd='1' and op_vt_no=987 and op_vt_date='2015-08-10'

select * from o

drop function f_isadmit

create function f_isadmit(iPB_CMP_CD varchar(20), iOP_HN varchar(20), iop_vt_no int, iop_vt_date date)
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare ret varchar(20) default '';
  select ret=ad_sts from opt_assign where pb_cmp_cd=iPB_CMP_CD and op_hn=iOP_HN and op_vt_no=iop_vt_no and op_vt_date=iop_vt_date and ad_sts='ADMIT' FETCH FIRST 1 ROWS ONLY;
  return ret;
end

select db2admin.f_isadmit('1', '2015004666', 493, '2015-02-10') as v from opm_pt where op_hn='2015004666'

select * from opm_pt where op_hn='2015004666'

select ad_sts from opt_assign where pb_cmp_cd='1' and op_hn='2015004666' and op_vt_no=493 and op_vt_date='2015-02-10' and ad_sts='ADMIT' FETCH FIRST 1 ROWS ONLY

select * from syscat.functions where funcschema='DB2ADMIN' and funcname='F_ISADMIT'

select * from opt_assign where pb_cmp_cd='1' and op_vt_no=987 and op_vt_date='2015-08-10'

select * from opt_assign where op_vt_no=670 and op_vt_date='2015-08-10'

select * from opt_assign where pb_cmp_cd='1' and op_vt_no=987 and op_vt_date='2015-08-10'

select * from opt_assign where op_vt_no=670 and op_vt_date='2015-08-10'

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2015006993'

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2015006660'   -- 2011006482

select * from opt_assign where pb_cmp_cd='1' and op_hn='2011006482' and op_vt_date='2015-08-09'

update opt_assign set op_asgn_fn_sts='' where pb_cmp_cd='1' and op_hn='2011006482' and op_vt_date='2015-08-09'

select * from IPT_VITALSIGN                                                             RESPIRATION


select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2008004483' and op_vt_date='2015-08-23'

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2008004483' and op_vt_date='2015-08-23'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='2015147095'


select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2009046221'

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2015007179'

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2009046221' and op_vt_date='2015-08-25';
select * from OPT_visit where pb_cmp_cd='1' and op_hn='2009046221' and op_vt_date='2015-08-25';

update OPT_ASSIGN set ad_sts='' where pb_cmp_cd='1' and op_hn='2009046221' and op_vt_date='2015-08-25'

update OPT_visit set op_vT_sts='' where pb_cmp_cd='1' and op_hn='2009046221' and op_vt_date='2015-08-24'

update OPT_visit set op_vT_sts='ADMIT' where pb_cmp_cd='1' and op_hn='2015076575' and op_vt_date='2015-08-24'

select * from OPT_visit where pb_cmp_cd='1' and op_hn='2015076575' and op_vt_date='2015-08-24';

update PBM_CTRL_DETAIL


update PBM_CTRL_DETAIL set pb_run_no=100001 where pb_run_cd in ('FN_RECEIVE', 'FN_INVT', 'FN_EXPENSES', 'TRANFER2IPD');

update PBM_CTRL_DETAIL set pb_run_no=100001 where pb_run_cd = 'DEPOSIT' and pb_cmp_cd='GLOBAL';

select * from  fnt_op_keep where pb_cmp_cd='1' and op_hn='2015082874' and op_vt_date='2015-09-02'

update fnt_op_keep set fn_amt=0 where pb_cmp_cd='1' and op_hn='2015082874' and op_vt_date='2015-09-02' and recno=29994043 -- fn_amt=19500
--2015007464